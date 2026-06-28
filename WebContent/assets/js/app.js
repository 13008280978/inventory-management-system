function trimValue(id) {
    var el = document.getElementById(id);
    return el ? el.value.replace(/^\s+|\s+$/g, '') : '';
}

function validateLogin() {
    if (trimValue('username') === '') {
        alert('请输入用户名');
        return false;
    }
    if (trimValue('password') === '') {
        alert('请输入密码');
        return false;
    }
    return true;
}

function validateProduct() {
    if (trimValue('productNo') === '' || trimValue('name') === '' || trimValue('category') === '') {
        alert('商品编号、名称和类别不能为空');
        return false;
    }
    var price = trimValue('price');
    var stock = trimValue('stock');
    var safetyStock = trimValue('safetyStock');
    if (isNaN(price) || Number(price) < 0) {
        alert('单价必须是大于等于 0 的数字');
        return false;
    }
    if (!/^\d+$/.test(stock) || !/^\d+$/.test(safetyStock)) {
        alert('库存和安全库存必须是非负整数');
        return false;
    }
    return true;
}

function validateStock() {
    if (trimValue('productId') === '') {
        alert('请选择商品');
        return false;
    }
    if (!/^[1-9]\d*$/.test(trimValue('quantity'))) {
        alert('数量必须是正整数');
        return false;
    }
    return true;
}

function validateUser() {
    if (trimValue('newUsername') === '' || trimValue('newPassword') === '' || trimValue('realName') === '') {
        alert('用户名、密码和姓名不能为空');
        return false;
    }
    if (trimValue('newPassword').length < 6) {
        alert('密码长度至少 6 位');
        return false;
    }
    return true;
}

function confirmDelete(message) {
    return window.confirm(message || '确定执行该操作吗？');
}
