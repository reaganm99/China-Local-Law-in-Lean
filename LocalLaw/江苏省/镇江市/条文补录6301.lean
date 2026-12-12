import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第十四条（节选）　电梯所有权人应当按照有关规定明确电梯使用单位，
明示办理依据核对
-/
def check_e68a25aa4d11_14 : Rule :=
  ⟨"电梯所有权人应当", false, "按照有关规定", "明确电梯使用单位", .rules, false⟩
theorem rule_e68a25aa4d11_14 (e : Evidence) :
    review check_e68a25aa4d11_14 e = .met ↔ observed check_e68a25aa4d11_14 e :=
  met_iff check_e68a25aa4d11_14 e
example : tests check_e68a25aa4d11_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
