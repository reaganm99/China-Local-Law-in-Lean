import Std

/- 《抚州市养犬管理条例》
抚州市人民代表大会常务委员会 · 索引公布日 2022-04-18，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
-/

namespace LocalLaw.«江西省».«抚州市».«抚州市养犬管理条例»

/- 原文
第十条　本市按照重点管理区和一般管理区实行分区域养犬管理。
重点管理区是指市、县（区）城市建成区，以及市、县（区）人民政府划定并向社会公布的其他区域。
一般管理区是指重点管理区以外的区域。
-/

/- 第二、三款管理区分类。城市建成区或者由市、县（区）政府划定并公布的其他区域属于重点管理区 -/
def isPriorityArea (builtUp designated published : Bool) : Bool :=
  builtUp || (designated && published)

theorem designatedAreaNeedsPublication (published : Bool) :
    isPriorityArea false true published = published := by
  rfl

example : isPriorityArea true false false = true := by decide
example : isPriorityArea false true false = false := by decide

/- 原文
第二十四条　任何单位和个人发现走失犬、流浪犬、弃养犬、无主犬，可以将其送交犬只收留救助机构或者场所，或者报告所在地公安机关处理。
-/

/- 发现犬只后的送交和报告。发现走失犬、流浪犬、弃养犬、无主犬可以送交收留救助机构或场所，或者向所在地公安机关报告 -/
def followsListedHandling (foundListedDog deliveredToShelter reportedToLocalPolice : Bool) : Bool :=
  foundListedDog && (deliveredToShelter || reportedToLocalPolice)

theorem localReportWhenNotDelivered (reportedToLocalPolice : Bool) :
    followsListedHandling true false reportedToLocalPolice = reportedToLocalPolice := by
  rfl

example : followsListedHandling true true false = true := by decide
example : followsListedHandling true false false = false := by decide

end LocalLaw.«江西省».«抚州市».«抚州市养犬管理条例»


/- 《抚州市养犬管理条例》
抚州市人民代表大会常务委员会 · 索引公布日 2022-04-18，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
-/

namespace LocalLaw.«江西省».«抚州市».«抚州市养犬管理条例».Extra14

/- 原文
第十四条　本市实行犬只定期免疫接种狂犬病疫苗制度。
犬只出生满三个月的，养犬人应当定期为犬只免疫接种狂犬病疫苗。免疫有效期届满前三十日内，养犬人应当重新对犬只免疫接种狂犬病疫苗。免疫接种费用由养犬人承担。
-/

/- 仅第二款末句。免疫接种费用由养犬人承担。 -/
inductive CostBearer where
  | keeper | serviceProvider
  deriving DecidableEq

def costAllocatedAsRequired (bearer : CostBearer) : Bool :=
  match bearer with
  | .keeper => true
  | .serviceProvider => false

theorem keeper_bears_cost (bearer : CostBearer) :
    costAllocatedAsRequired bearer = true ↔ bearer = .keeper := by
  cases bearer <;> decide

example : costAllocatedAsRequired .keeper = true := rfl
example : costAllocatedAsRequired .serviceProvider = false := rfl

/- 原文
第二十六条　犬只收留救助机构或者场所应当建立犬只健康检查、防疫、绝育、领养以及病死犬只无害化处理等管理制度，对收留的犬只采取必要的免疫、绝育、治疗等措施，及时将相关信息录入养犬管理服务信息系统。
-/

/- 仅相关信息录入义务。犬只收留救助机构或者场所须及时将相关信息录入养犬管理服务信息系统。 -/
def informationDutyMet (entered timely : Bool) : Bool := entered && timely

theorem late_entry_insufficient (entered : Bool) :
    informationDutyMet entered false = false := by cases entered <;> rfl

example : informationDutyMet true true = true := rfl
example : informationDutyMet true false = false := rfl

end LocalLaw.«江西省».«抚州市».«抚州市养犬管理条例».Extra14
