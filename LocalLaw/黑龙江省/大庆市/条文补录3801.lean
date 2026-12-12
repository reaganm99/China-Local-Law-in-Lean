import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第四条（节选）　机动车停车场的规划、建设、经营和管理活动，应当遵循政府主导、社会参与、依法管理、规范经营、服务公众、绿色环保、节约资源的原则。
原则适用核对
-/
def check_ca3aba27e2bb_4 : Rule := ⟨"机动车停车场的规划、建设、经营和管理活动，", none, .principle, "政府主导、社会参与、依法管理、规范经营、服务公众、绿色环保、节约资源的原则",
    "政府主导、社会参与、依法管理、规范经营、服务公众、绿色环保、节约资源的原则", [], none⟩
theorem rule_ca3aba27e2bb_4 (e : Evidence) :
    review check_ca3aba27e2bb_4 e = .unmet ↔ gap check_ca3aba27e2bb_4 e :=
  gap_iff check_ca3aba27e2bb_4 e
example : tests check_ca3aba27e2bb_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第三条（节选）　海绵城市建设管理应当坚持生态为本、自然循环、全域谋划、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则。
原则适用核对
-/
def check_bf5663d9e07e_3 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态为本、自然循环、全域谋划、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则",
    "生态为本、自然循环、全域谋划、因地制宜、规划引领、统筹推进、政府引导、社会参与的原则", [], none⟩
theorem rule_bf5663d9e07e_3 (e : Evidence) :
    review check_bf5663d9e07e_3 e = .unmet ↔ gap check_bf5663d9e07e_3 e :=
  gap_iff check_bf5663d9e07e_3 e
example : tests check_bf5663d9e07e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第三条（节选）　物业管理应当坚持党委领导、政府主导、业主自治、多方参与、专业服务、行业自律的原则。
原则适用核对
-/
def check_cbae8a51b995_3 : Rule := ⟨"物业管理", none, .principle, "党委领导、政府主导、业主自治、多方参与、专业服务、行业自律的原则",
    "党委领导、政府主导、业主自治、多方参与、专业服务、行业自律的原则", [], none⟩
theorem rule_cbae8a51b995_3 (e : Evidence) :
    review check_cbae8a51b995_3 e = .unmet ↔ gap check_cbae8a51b995_3 e :=
  gap_iff check_cbae8a51b995_3 e
example : tests check_cbae8a51b995_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
