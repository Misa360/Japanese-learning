<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Quản lý khóa học" scope="request"/>
<jsp:include page="/WEB-INF/views/partials/admin_header.jsp"/>
<main class="jl-container jl-user-layout jl-admin-courses-page">
  <header class="jl-page-header jl-admin-courses-header"><div><span class="jl-admin-eyebrow">NỘI DUNG HỌC TẬP</span><h1>Quản lý khóa học</h1><p class="jl-muted">Tạo khóa học, cập nhật thông tin và quản lý bài học.</p></div><a class="jl-btn jl-btn-primary" href="${pageContext.request.contextPath}/admin/courses/new"><span aria-hidden="true">＋</span> Thêm khóa học</a></header>
  <div class="jl-table-wrap jl-admin-courses-table-wrap"><table class="jl-table jl-admin-courses-table"><thead><tr><th>Khóa học</th><th>Cấp độ</th><th>Giá</th><th>Trạng thái</th><th>Thao tác</th></tr></thead><tbody>
  <c:forEach var="item" items="${courses}"><tr>
    <td><strong><a href="${pageContext.request.contextPath}/admin/courses/${item.id}"><c:out value="${item.title}"/></a></strong><br><small class="jl-muted"><c:out value="${item.slug}"/></small></td>
    <td><c:out value="${item.levelCode}"/></td><td><c:choose><c:when test="${item.free}">Miễn phí</c:when><c:otherwise><c:out value="${item.unlockCoins}"/> xu</c:otherwise></c:choose></td>
    <td><c:choose><c:when test="${item.status == 'published'}"><span class="jl-admin-status jl-admin-status-published">Đã xuất bản</span></c:when><c:when test="${item.status == 'archived'}"><span class="jl-admin-status jl-admin-status-archived">Đã lưu trữ</span></c:when><c:otherwise><span class="jl-admin-status">Bản nháp</span></c:otherwise></c:choose></td>
    <td><div class="jl-admin-course-actions"><a class="jl-admin-action-link" href="${pageContext.request.contextPath}/admin/courses/${item.id}">Chi tiết</a><a class="jl-admin-action-link is-edit" href="${pageContext.request.contextPath}/admin/courses/${item.id}/edit">Sửa</a></div></td>
  </tr></c:forEach><c:if test="${empty courses}"><tr><td colspan="5" class="jl-admin-empty">Chưa có khóa học. Hãy tạo khóa học đầu tiên.</td></tr></c:if>
  </tbody></table></div>
</main>
<jsp:include page="/WEB-INF/views/partials/admin_footer.jsp"/>
