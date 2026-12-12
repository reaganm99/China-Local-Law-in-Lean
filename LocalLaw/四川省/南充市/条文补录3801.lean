import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第四条（节选）　城镇环境卫生工作应当坚持统一领导、分级负责、属地管理、公众参与、社会监督的原则。
原则适用核对
-/
def check_421bb1e539e8_4 : Rule := ⟨"城镇环境卫生工作", none, .principle, "统一领导、分级负责、属地管理、公众参与、社会监督的原则",
    "统一领导、分级负责、属地管理、公众参与、社会监督的原则", [], none⟩
theorem rule_421bb1e539e8_4 (e : Evidence) :
    review check_421bb1e539e8_4 e = .unmet ↔ gap check_421bb1e539e8_4 e :=
  gap_iff check_421bb1e539e8_4 e
example : tests check_421bb1e539e8_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第三条（节选）　海绵城市建设管理应当坚持生态优先、规划引领、因地制宜、统筹建设、政府主导、社会参与的原则。
原则适用核对
-/
def check_5e3af66f11c0_3 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态优先、规划引领、因地制宜、统筹建设、政府主导、社会参与的原则",
    "生态优先、规划引领、因地制宜、统筹建设、政府主导、社会参与的原则", [], none⟩
theorem rule_5e3af66f11c0_3 (e : Evidence) :
    review check_5e3af66f11c0_3 e = .unmet ↔ gap check_5e3af66f11c0_3 e :=
  gap_iff check_5e3af66f11c0_3 e
example : tests check_5e3af66f11c0_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
