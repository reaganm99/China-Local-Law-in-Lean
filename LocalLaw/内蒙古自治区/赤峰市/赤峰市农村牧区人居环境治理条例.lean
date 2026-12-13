import Std

/- 《赤峰市农村牧区人居环境治理条例》
赤峰市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市农村牧区人居环境治理条例»

/- 原文
第十六条　农村牧区生活垃圾清理分类实行责任人制度，责任人负责责任区域内垃圾的清理和分类：
（一）农牧民住所以及院落周围，居住者或者使用者为责任人；
（二）嘎查村范围内的道路、河道、沟渠、地头、林地等公共区域，嘎查村民委员会或者居民委员会为责任人；
（三）集市、农贸市场，管理者为责任人；
（四）商店、旅游、餐饮、娱乐等经营场所，经营者为责任人；
（五）公园、广场、公共绿地等公共场所，管理者为责任人；
（六）单位办公和生产场所，单位为责任人；
（七）施工现场，施工单位为责任人。
依照前款规定不能确定责任人的，由苏木乡镇人民政府或者街道办事处予以确定。
-/

/- 集市和农贸市场责任及兜底。对集市和农贸市场由管理者负责，按列举规则无法确定时由苏木乡镇人民政府或街道办事处确定 -/
inductive MarketResponsibility where
  | manager (id : Nat)
  | designate
  deriving DecidableEq

def marketResponsibility (manager : Option Nat) : MarketResponsibility :=
  match manager with
  | some id => .manager id
  | none => .designate

theorem marketResponsibilityFallback (manager : Option Nat) :
    marketResponsibility manager = .designate ↔ manager = none := by
  cases manager <;> simp [marketResponsibility]

example : marketResponsibility none = .designate := by rfl
example : marketResponsibility (some 1) ≠ .designate := by unfold marketResponsibility; decide

/- 原文
第十七条　农村牧区生活垃圾按照下列要求分类投放、分类收集、分类处置：
（一）堆肥垃圾应当投放到设在庭院内的户用堆肥池，或者投放到村组集中堆肥池，用于堆肥还田；
（二）燃料垃圾应当定点存放，用作生活燃料；
（三）填坑垃圾应当运到村组指定地点，用于铺路垫坑；
（四）可回收垃圾可以自行售卖，或者投放到对应垃圾收集容器，由保洁员收集，由相关企业回收利用；
（五）有害垃圾应当妥善存放，由所在地苏木乡镇人民政府或者街道办事处委托专业单位单独收运到相关危险废物处理场所处置。
鼓励通过积分兑奖、星级评定等形式，促进村民、驻村单位等开展生活垃圾分类减量。
-/

/- 可回收垃圾投放与处置。可回收垃圾可以自行售卖，或投放到对应容器并由保洁员收集、相关企业回收利用 -/
def recyclableRoute (sold correctContainer collected recycled : Bool) : Bool :=
  sold || (correctContainer && collected && recycled)

theorem containerNeedsCollectionAndRecycling (collected recycled : Bool) :
    recyclableRoute false true collected recycled = (collected && recycled) := by
  rfl

example : recyclableRoute true false false false = true := by decide
example : recyclableRoute false true true false = false := by decide

end LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市农村牧区人居环境治理条例»
