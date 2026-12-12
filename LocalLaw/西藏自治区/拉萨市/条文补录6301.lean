import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第十四条（节选）　根据经济社会发展、国家政策调整、上位法变动以及代表议案和建议等，立法规划和年度立法计划可以按照程序进行调整。
可选办理依据核对
-/
def check_44fe35306cd6_14 : Rule :=
  ⟨"根据经济社会发展、国家政策调整、上位法变动以及代表议案和建议等，立法规划和年度立法计划可以", true, "按照程序", "进行调整", .process, false⟩
theorem rule_44fe35306cd6_14 (e : Evidence) :
    review check_44fe35306cd6_14 e = .met ↔ observed check_44fe35306cd6_14 e :=
  met_iff check_44fe35306cd6_14 e
example : tests check_44fe35306cd6_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
