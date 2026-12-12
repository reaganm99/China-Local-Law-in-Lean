import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第二十九条（节选）　行政执法机关违法或者不当的行政执法行为严重侵害公共利益或者公民、法人和其他组织合法权益的，行政执法监督机关查处后应当依照有关规定将处理结果向社会公开。
明示办理依据核对
-/
def check_b08768e9fe3f_29 : Rule :=
  ⟨"行政执法机关违法或者不当的行政执法行为严重侵害公共利益或者公民、法人和其他组织合法权益的，行政执法监督机关查处后应当", false, "依照有关规定", "将处理结果向社会公开", .rules, false⟩
theorem rule_b08768e9fe3f_29 (e : Evidence) :
    review check_b08768e9fe3f_29 e = .met ↔ observed check_b08768e9fe3f_29 e :=
  met_iff check_b08768e9fe3f_29 e
example : tests check_b08768e9fe3f_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
