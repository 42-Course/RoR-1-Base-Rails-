// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails

document.addEventListener("DOMContentLoaded", function () {
  var table = document.getElementById("quick-search-table");
  if (table && typeof jQuery !== "undefined" && jQuery.fn.DataTable) {
    jQuery("#quick-search-table").DataTable({
      pageLength: 25,
      order: [[0, "asc"]]
    });
  }
});
