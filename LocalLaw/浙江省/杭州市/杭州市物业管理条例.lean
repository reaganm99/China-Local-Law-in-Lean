import Std

/- 《杭州市物业管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-04-01，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市物业管理条例»

/- 原文
第十七条　专有部分面积按照不动产登记簿记载的面积计算；尚未进行不动产登记的，按照房产测绘机构的实测面积计算；尚未进行实测的，按照房屋买卖合同记载的面积计算。
业主人数按照专有部分的数量计算，一个专有部分按照一人计算，但建设单位尚未出售和虽已出售但尚未交付使用的部分，以及同一买受人拥有一个以上专有部分的，按照一人计算。
-/

/- 第十七条第一款的专有部分面积。依登记簿、实测、房屋买卖合同的顺序取面积。若三个依据均缺失，模型返回无面积 -/
def exclusiveArea (registered measured contract : Option Nat) : Option Nat :=
  match registered, measured with
  | some area, _ => some area
  | none, some area => some area
  | none, none => contract

theorem registeredAreaControls (area : Nat) (measured contract : Option Nat) :
    exclusiveArea (some area) measured contract = some area := rfl

example : exclusiveArea none (some 82) (some 80) = some 82 := rfl
example : exclusiveArea none none (some 80) = some 80 := rfl
example : exclusiveArea none none none = none := rfl

/- 原文
第二十三条　首次业主大会会议的筹备经费由建设单位按照物业总建筑面积每平方米一点二元且总额不低于六万元的标准承担。建设单位应当在竣工验收备案前向街道办事处、乡镇人民政府交存筹备经费。
筹备经费使用后有结余的，结余部分可以按照业主大会的决定用于物业管理的相关事项。
-/

/- 第二十三条第一款的筹备经费金额。以分为金额单位，对整数平方米总建筑面积按每平方米120分计费，最低6000000分 -/
def preparationFunding (totalSquareMeters : Nat) : Nat :=
  max (totalSquareMeters * 120) 6000000

theorem preparationFundingFloor (area : Nat) (h : area ≤ 50000) :
    preparationFunding area = 6000000 := by
  unfold preparationFunding
  apply Nat.max_eq_right
  omega

example : preparationFunding 49999 = 6000000 := by decide
example : preparationFunding 50001 = 6000120 := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市物业管理条例»


/- 《杭州市物业管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-04-01，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市物业管理条例».Extra76

/- 原文
第七十六条　发展和改革、经济和信息化、城乡建设、民政、财政、规划和自然资源、市场监督管理、应急管理、公安、城市管理、生态环境、人民防空和消防救援等部门应当按照各自职责，做好物业管理活动的监督管理工作。
-/

/- 全文。列举部门按职责监管物业管理活动。 -/
def propertyDepartmentOversight76 (listedDepartment withinAssignedDuties propertyManagementActivity : Bool) : Bool := listedDepartment && withinAssignedDuties && propertyManagementActivity
theorem propertyDepartmentOversight76Positive : propertyDepartmentOversight76 true true true = true := rfl
example : propertyDepartmentOversight76 true true true = true := rfl
example : propertyDepartmentOversight76 true false true = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市物业管理条例».Extra76
