import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第七条（节选）　县级以上人民政府市容环境卫生主管部门按照各自职责依法查处违反餐厨垃圾管理规定的行为。
职责分工事项
-/
def check_bbb4d94bbf9f_7 : Rule := ⟨.allocated, "县级以上人民政府市容环境卫生主管部门", "依法查处违反餐厨垃圾管理规定的行为"⟩
theorem rule_bbb4d94bbf9f_7 (x : Record) :
    assess check_bbb4d94bbf9f_7 x = .missing ↔
      x.inScope check_bbb4d94bbf9f_7.office check_bbb4d94bbf9f_7.matter = .yes ∧
      allocation check_bbb4d94bbf9f_7 x = .yes ∧ x.performed check_bbb4d94bbf9f_7.office check_bbb4d94bbf9f_7.matter = .no :=
  missing_iff _ _
example : tests check_bbb4d94bbf9f_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
