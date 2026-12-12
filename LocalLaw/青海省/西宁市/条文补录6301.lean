import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第十三条（节选）　新建住宅建设项目竣工验收之日起三个月内，建设单位应当按照有关规定将物业管理区域内的供水、供电、供气、供热、通讯等设施设备向相关专业经营单位移交。
明示办理依据核对
-/
def check_0e50ab69a8e7_13 : Rule :=
  ⟨"新建住宅建设项目竣工验收之日起三个月内，建设单位应当", false, "按照有关规定", "将物业管理区域内的供水、供电、供气、供热、通讯等设施设备向相关专业经营单位移交", .rules, false⟩
theorem rule_0e50ab69a8e7_13 (e : Evidence) :
    review check_0e50ab69a8e7_13 e = .met ↔ observed check_0e50ab69a8e7_13 e :=
  met_iff check_0e50ab69a8e7_13 e
example : tests check_0e50ab69a8e7_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
