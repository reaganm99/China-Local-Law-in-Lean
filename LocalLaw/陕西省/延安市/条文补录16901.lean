import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第十六条（节选）　革命旧址保护管理责任人应当履行下列责任：（一）做好革命旧址文物本体的日常养护；（二）定期组织开展日常巡查，检查革命旧址文物本体的安全状况，排查安防、消防隐患；有必要的，应开展持续的技术监测；
按共同前提逐项核对前两项归属
-/
def check_424ec1f04578_16 : Rule :=
  ⟨"革命旧址保护管理责任人应当履行下列责任", .member, "做好革命旧址文物本体的日常养护", "定期组织开展日常巡查，检查革命旧址文物本体的安全状况，排查安防、消防隐患；有必要的，应开展持续的技术监测"⟩
theorem rule_424ec1f04578_16 (e : Evidence) (i : Position) :
    review check_424ec1f04578_16 e i = .listed ↔
    e.applies check_424ec1f04578_16 i (words check_424ec1f04578_16 i) = .yes ∧
    e.fact check_424ec1f04578_16 i (words check_424ec1f04578_16 i) = .yes :=
  positive_iff check_424ec1f04578_16 e i
example : tests check_424ec1f04578_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
