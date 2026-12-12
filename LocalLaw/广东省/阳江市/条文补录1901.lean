import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第二十一条（节选）　鼓励产业园区的管理运营单位设立园区服务站点，提供企业开办、项目建设、人才服务、知识产权保护等政策咨询和帮办代办服务。
政策表述与事项
-/
def check_04431e27f7f3_21 : Rule := ⟨"", [.encourage], .none, "产业园区的管理运营单位设立园区服务站点，提供企业开办、项目建设、人才服务、知识产权保护等政策咨询和帮办代办服务"⟩
theorem rule_04431e27f7f3_21 (e : Evidence) (cs : List Claim) :
    review check_04431e27f7f3_21 e cs = .matchesText ↔ applies check_04431e27f7f3_21 e cs :=
  matches_iff check_04431e27f7f3_21 e cs
example : tests check_04431e27f7f3_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第二十八条（节选）　鼓励用人单位在招聘时，在同等条件下优先录用和聘用道德模范、文明市民、优秀志愿者等先进人物。
政策表述与事项
-/
def check_f9df0532b0de_28 : Rule := ⟨"", [.encourage], .none, "用人单位在招聘时，在同等条件下优先录用和聘用道德模范、文明市民、优秀志愿者等先进人物"⟩
theorem rule_f9df0532b0de_28 (e : Evidence) (cs : List Claim) :
    review check_f9df0532b0de_28 e cs = .matchesText ↔ applies check_f9df0532b0de_28 e cs :=
  matches_iff check_f9df0532b0de_28 e cs
example : tests check_f9df0532b0de_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阳江市春砂仁保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951
原文节选
第十二条（节选）　鼓励和支持春砂仁生产加工企业、农民专业合作社对春砂仁进行深加工和综合利用，研发新型春砂仁产品，推进春砂仁产品多样化、特色化发展。
政策表述与事项
-/
def check_d2e7cee29fa4_12 : Rule := ⟨"", [.encourage, .support], .none, "春砂仁生产加工企业、农民专业合作社对春砂仁进行深加工和综合利用，研发新型春砂仁产品，推进春砂仁产品多样化、特色化发展"⟩
theorem rule_d2e7cee29fa4_12 (e : Evidence) (cs : List Claim) :
    review check_d2e7cee29fa4_12 e cs = .matchesText ↔ applies check_d2e7cee29fa4_12 e cs :=
  matches_iff check_d2e7cee29fa4_12 e cs
example : tests check_d2e7cee29fa4_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阳江市春砂仁保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b5f7ea56951
原文节选
第十七条（节选）　引导和支持春砂仁生产经营者通过申请注册商标、专利、植物新品种权和对企业品牌、产品注册域名等途径，依法保护产业发展过程中形成的技术成果。
政策表述与事项
-/
def check_d2e7cee29fa4_17 : Rule := ⟨"", [.guide, .support], .none, "春砂仁生产经营者通过申请注册商标、专利、植物新品种权和对企业品牌、产品注册域名等途径，依法保护产业发展过程中形成的技术成果"⟩
theorem rule_d2e7cee29fa4_17 (e : Evidence) (cs : List Claim) :
    review check_d2e7cee29fa4_17 e cs = .matchesText ↔ applies check_d2e7cee29fa4_17 e cs :=
  matches_iff check_d2e7cee29fa4_17 e cs
example : tests check_d2e7cee29fa4_17 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文节选
第十一条（节选）　鼓励利用石望铸钱遗址本体、文物及其研究成果，宣传石望铸钱遗址独特的历史文化价值。
政策表述与事项
-/
def check_e518e128b07e_11 : Rule := ⟨"", [.encourage], .none, "利用石望铸钱遗址本体、文物及其研究成果，宣传石望铸钱遗址独特的历史文化价值"⟩
theorem rule_e518e128b07e_11 (e : Evidence) (cs : List Claim) :
    review check_e518e128b07e_11 e cs = .matchesText ↔ applies check_e518e128b07e_11 e cs :=
  matches_iff check_e518e128b07e_11 e cs
example : tests check_e518e128b07e_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
