import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第四条（节选）　城市供水用水应当统一规划、统一建设和统一管理，遵循开发与保护水源相结合、保障供水与水质安全相结合、计划用水与节约用水相结合的原则，
协同原则与两端核对
-/
def check_8f7c494d0a49_4 : Rule :=
  ⟨"城市供水用水应当统一规划、统一建设和统一管理，遵循", "开发", "保护水源", .combine⟩
theorem rule_8f7c494d0a49_4 (e : Evidence) :
    review check_8f7c494d0a49_4 e = .matched ↔ confirmed check_8f7c494d0a49_4 e :=
  matched_iff check_8f7c494d0a49_4 e
example : tests check_8f7c494d0a49_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第二十条（节选）　地震灾害预防坚持工程性预防措施和非工程性预防措施相结合的原则。
协同原则与两端核对
-/
def check_514c960d3cd1_20 : Rule :=
  ⟨"地震灾害预防坚持", "工程性预防措施", "非工程性预防措施", .combine⟩
theorem rule_514c960d3cd1_20 (e : Evidence) :
    review check_514c960d3cd1_20 e = .matched ↔ confirmed check_514c960d3cd1_20 e :=
  matched_iff check_514c960d3cd1_20 e
example : tests check_514c960d3cd1_20 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
