using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using WebApplication1.Models;

namespace WebApplication1.Controllers
{
    public class BookStoreController : Controller
    {
        //
        // GET: /BookStore/
        ABCEntities db = new ABCEntities();

        public PartialViewResult DSMenu_ChuDe()
        {
            List<ChuDe> dsCD = db.ChuDe.Take(10).ToList();
            return PartialView(dsCD);
        }

        public PartialViewResult DSMenu_NXB()
        {
            List<NhaXuatBan> dsNXB = db.NhaXuatBan.Take(10).ToList();
            return PartialView(dsNXB);
        }


        public ActionResult Index()
        {
            List<Sach> dsSach = db.Sach.ToList();
            return View();
        }
        public ActionResult View1()
        {
            var model = db.Sach.ToList(); 
            return View(model);
        }
        public ActionResult DetailsSach(int id)
        {
            var sach = db.Sach.FirstOrDefault(s => s.MaSach == id);
            if (sach == null)
                return HttpNotFound();

            // Lấy danh sách cùng chủ đề (trừ chính nó)
            var cungChuDe = db.Sach.Where(s => s.MaChuDe == sach.MaChuDe && s.MaSach != id).ToList();

            // Lấy danh sách cùng nhà xuất bản (trừ chính nó)
            var cungNXB = db.Sach.Where(s => s.MaNXB == sach.MaNXB && s.MaSach != id).ToList();

            // Gửi qua ViewBag
            ViewBag.CungChuDe = cungChuDe;
            ViewBag.CungNXB = cungNXB;

            return View(sach);
        }
	}
}