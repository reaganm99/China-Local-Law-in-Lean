import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第五十七条（节选）　设区的市、县级人民政府可以按照有关规定，通过采取政府购买服务方式，
可选办理依据核对
-/
def check_fc4f32a08667_57 : Rule :=
  ⟨"设区的市、县级人民政府可以", true, "按照有关规定", "通过采取政府购买服务方式", .rules, false⟩
theorem rule_fc4f32a08667_57 (e : Evidence) :
    review check_fc4f32a08667_57 e = .met ↔ observed check_fc4f32a08667_57 e :=
  met_iff check_fc4f32a08667_57 e
example : tests check_fc4f32a08667_57 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
