import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第八条（节选）　国家机关、人民团体、社会团体、企业事业单位、基层群众性自治组织以及其他社会组织等矛盾纠纷多元化解责任主体应当按照各自职责，根据地域、领域矛盾纠纷特点，
明示办理依据核对
-/
def check_ddd6bba47abd_8 : Rule :=
  ⟨"国家机关、人民团体、社会团体、企业事业单位、基层群众性自治组织以及其他社会组织等矛盾纠纷多元化解责任主体应当", false, "按照各自职责", "根据地域、领域矛盾纠纷特点", .division, false⟩
theorem rule_ddd6bba47abd_8 (e : Evidence) :
    review check_ddd6bba47abd_8 e = .met ↔ observed check_ddd6bba47abd_8 e :=
  met_iff check_ddd6bba47abd_8 e
example : tests check_ddd6bba47abd_8 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
