<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
  <title><c:out value="${empty pageTitle ? 'Trang chủ' : pageTitle}"/> | Riki Nihongo</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;500;600;700;800;900&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="${ctx}/assets/css/base.css?v=riki-20261118-v12">
  <link rel="stylesheet" href="${ctx}/assets/css/layout.css?v=riki-20261118-v13">
  <link rel="stylesheet" href="${ctx}/assets/css/components.css?v=riki-20261118-v14">
  <link rel="stylesheet" href="${ctx}/assets/css/learning.css?v=riki-20261118-v12">
  <link rel="stylesheet" href="${ctx}/assets/css/practice.css?v=riki-20261118-v12">

  <style>
    /* CSS nhúng chống cache cho Màn hình tải & Modal */
    .riki-loader-overlay {
      position: fixed !important;
      inset: 0 !important;
      z-index: 999999 !important;
      background-color: #e8f7f5 !important;
      background-image: radial-gradient(#aee0d9 2px, transparent 2px) !important;
      background-size: 24px 24px !important;
      display: none;
      align-items: center !important;
      justify-content: center !important;
      opacity: 0;
      pointer-events: none;
      transition: opacity 0.25s ease;
    }
    .riki-loader-overlay.is-active {
      display: flex !important;
      opacity: 1 !important;
      pointer-events: auto !important;
    }
    .riki-loader-box {
      display: flex !important;
      flex-direction: column !important;
      align-items: center !important;
      gap: 16px !important;
    }
    .riki-loader-cards {
      display: flex !important;
      gap: 16px !important;
      align-items: center !important;
    }
    .riki-loader-card {
      width: 68px !important;
      height: 82px !important;
      border: 3px solid #103a3f !important;
      border-radius: 18px !important;
      box-shadow: 3px 4px 0 #103a3f !important;
      font-family: 'Nunito', sans-serif !important;
      font-size: 2.2rem !important;
      font-weight: 900 !important;
      color: #103a3f !important;
      display: flex !important;
      align-items: center !important;
      justify-content: center !important;
      animation: rikiCardBounce 1.2s infinite ease-in-out !important;
    }
    .riki-loader-card.card-teal { background-color: #20c2b2 !important; animation-delay: 0s !important; }
    .riki-loader-card.card-yellow { background-color: #ffbe38 !important; animation-delay: 0.2s !important; }
    .riki-loader-card.card-coral { background-color: #ff766c !important; animation-delay: 0.4s !important; }
    @keyframes rikiCardBounce {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-16px); }
    }
    .riki-loader-text {
      font-size: 1.15rem !important;
      font-weight: 800 !important;
      color: #103a3f !important;
      letter-spacing: 0.5px !important;
    }
    .riki-loader-progress {
      width: 180px !important;
      height: 14px !important;
      background: #ffffff !important;
      border: 2px solid #103a3f !important;
      border-radius: 999px !important;
      overflow: hidden !important;
      position: relative !important;
    }
    .riki-loader-bar {
      height: 100% !important;
      background: #20c2b2 !important;
      border-radius: 999px !important;
      animation: rikiProgressSlide 1.5s infinite ease-in-out !important;
    }
    @keyframes rikiProgressSlide {
      0% { width: 15%; margin-left: 0; }
      50% { width: 55%; margin-left: 25%; }
      100% { width: 15%; margin-left: 85%; }
    }

    /* Modal Backdrop & Dialog */
    .riki-modal-backdrop {
      position: fixed !important;
      inset: 0 !important;
      z-index: 100000 !important;
      background: rgba(15, 23, 42, 0.6) !important;
      backdrop-filter: blur(3px) !important;
      display: none;
      align-items: center !important;
      justify-content: center !important;
    }
    .riki-modal-backdrop.is-active {
      display: flex !important;
    }
    .riki-sakura-svg {
      width: 62px !important;
      height: 62px !important;
      max-width: 62px !important;
      max-height: 62px !important;
    }
    .riki-sakura-mini {
      width: 38px !important;
      height: 38px !important;
    }

    /* Đảm bảo Dropdown Thông báo mở mượt mà khi bấm */
    .riki-notif-dropdown.is-open {
      display: block !important;
    }

    /* Toast nổi góc màn hình chuẩn Riki */
    .riki-floating-toast {
      position: fixed !important;
      bottom: 28px !important;
      right: 28px !important;
      background: #103a3f !important;
      color: #ffffff !important;
      padding: 12px 22px !important;
      border-radius: 14px !important;
      font-size: 0.92rem !important;
      font-weight: 800 !important;
      z-index: 999999 !important;
      box-shadow: 0 10px 25px rgba(0,0,0,0.2) !important;
      display: flex !important;
      align-items: center !important;
      gap: 8px !important;
      animation: rikiToastIn 0.25s ease-out !important;
      pointer-events: auto !important;
    }
    .riki-floating-toast.is-success {
      background: #0f766e !important;
      border: 2px solid #2bd3c7 !important;
    }
    @keyframes rikiToastIn {
      from { transform: translateY(16px); opacity: 0; }
      to { transform: translateY(0); opacity: 1; }
    }
  </style>
</head>
<body class="${not empty sessionScope.userId ? 'jl-authenticated-shell' : ''}">
<!-- Lớp phủ hiệu ứng vòng tròn đổi giao diện Sáng / Tối kiểu phóng to / thu nhỏ (Khớp Hình 3) -->
<div id="riki-theme-ripple" class="riki-theme-ripple-layer" aria-hidden="true"></div>

<!-- Màn hình tải chuyển trang (Loading Screen) phong cách Riki -->
<div id="riki-loader" class="riki-loader-overlay" aria-hidden="true" style="display:none;">
  <div class="riki-loader-box">
    <div class="riki-loader-cards">
      <div class="riki-loader-card card-teal">あ</div>
      <div class="riki-loader-card card-yellow">字</div>
      <div class="riki-loader-card card-coral">?</div>
    </div>
    <div class="riki-loader-text">Đang tải...</div>
    <div class="riki-loader-progress">
      <div class="riki-loader-bar"></div>
    </div>
  </div>
</div>
<jsp:include page="/WEB-INF/views/partials/navbar.jsp"/>
