import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第十七条（节选）　鼓励市场主体发起成立行业协会商会，规范各类行业协会商会发展。
政策表述与事项
-/
def check_1b25e04c884f_17 : Rule := ⟨"", [.encourage], .none, "市场主体发起成立行业协会商会，规范各类行业协会商会发展"⟩
theorem rule_1b25e04c884f_17 (e : Evidence) (cs : List Claim) :
    review check_1b25e04c884f_17 e cs = .matchesText ↔ applies check_1b25e04c884f_17 e cs :=
  matches_iff check_1b25e04c884f_17 e cs
example : tests check_1b25e04c884f_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第四十二条（节选）　引导市场主体与高校院所开展知识产权转化运用的深度合作，推广知识产权成果转化，促进和提高企业运用、管理和保护知识产权的能力。
政策表述与事项
-/
def check_1b25e04c884f_42 : Rule := ⟨"", [.guide], .none, "市场主体与高校院所开展知识产权转化运用的深度合作，推广知识产权成果转化，促进和提高企业运用、管理和保护知识产权的能力"⟩
theorem rule_1b25e04c884f_42 (e : Evidence) (cs : List Claim) :
    review check_1b25e04c884f_42 e cs = .matchesText ↔ applies check_1b25e04c884f_42 e cs :=
  matches_iff check_1b25e04c884f_42 e cs
example : tests check_1b25e04c884f_42 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第五十条（节选）　支持仲裁与公证、调解、法律查明等法律服务机构联动合作，提升涉外法律服务水平。
政策表述与事项
-/
def check_1b25e04c884f_50 : Rule := ⟨"", [.support], .none, "仲裁与公证、调解、法律查明等法律服务机构联动合作，提升涉外法律服务水平"⟩
theorem rule_1b25e04c884f_50 (e : Evidence) (cs : List Claim) :
    review check_1b25e04c884f_50 e cs = .matchesText ↔ applies check_1b25e04c884f_50 e cs :=
  matches_iff check_1b25e04c884f_50 e cs
example : tests check_1b25e04c884f_50 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第五十六条（节选）　鼓励和引导纠纷各方优先选择商事调解、商事仲裁等非诉讼途径化解纠纷。
政策表述与事项
-/
def check_1b25e04c884f_56 : Rule := ⟨"", [.encourage, .guide], .none, "纠纷各方优先选择商事调解、商事仲裁等非诉讼途径化解纠纷"⟩
theorem rule_1b25e04c884f_56 (e : Evidence) (cs : List Claim) :
    review check_1b25e04c884f_56 e cs = .matchesText ↔ applies check_1b25e04c884f_56 e cs :=
  matches_iff check_1b25e04c884f_56 e cs
example : tests check_1b25e04c884f_56 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第八条（节选）　鼓励相关行业协会、动物保护组织和其他社会组织依法参与文明养犬管理服务，制定相关行业规范，协助相关行政管理部门开展文明养犬管理活动。
政策表述与事项
-/
def check_f7977615917f_8 : Rule := ⟨"", [.encourage], .none, "相关行业协会、动物保护组织和其他社会组织依法参与文明养犬管理服务，制定相关行业规范，协助相关行政管理部门开展文明养犬管理活动"⟩
theorem rule_f7977615917f_8 (e : Evidence) (cs : List Claim) :
    review check_f7977615917f_8 e cs = .matchesText ↔ applies check_f7977615917f_8 e cs :=
  matches_iff check_f7977615917f_8 e cs
example : tests check_f7977615917f_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第九条（节选）　鼓励农村集体经济组织经依法民主决策，将一定比例的农村集体资产经营收益、因实施城中村改造所得的农村集体补偿费用，投入到本辖区整治提升和拆除新建项目，探索城中村改造实施成效与收益分配相关联的分配方式。
政策表述与事项
-/
def check_6f9e7ad19338_9 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织经依法民主决策，将一定比例的农村集体资产经营收益、因实施城中村改造所得的农村集体补偿费用，投入到本辖区整治提升和拆除新建项目，探索城中村改造实施成效与收益分配相关联的分配方式"⟩
theorem rule_6f9e7ad19338_9 (e : Evidence) (cs : List Claim) :
    review check_6f9e7ad19338_9 e cs = .matchesText ↔ applies check_6f9e7ad19338_9 e cs :=
  matches_iff check_6f9e7ad19338_9 e cs
example : tests check_6f9e7ad19338_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第三十二条（节选）　鼓励城市道路、公共场所的责任人在适当位置设置动物粪便收集设施，对动物粪便进行收集处置。
政策表述与事项
-/
def check_fa0e74f8f417_32 : Rule := ⟨"", [.encourage], .none, "城市道路、公共场所的责任人在适当位置设置动物粪便收集设施，对动物粪便进行收集处置"⟩
theorem rule_fa0e74f8f417_32 (e : Evidence) (cs : List Claim) :
    review check_fa0e74f8f417_32 e cs = .matchesText ↔ applies check_fa0e74f8f417_32 e cs :=
  matches_iff check_fa0e74f8f417_32 e cs
example : tests check_fa0e74f8f417_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第五条（节选）　鼓励建筑垃圾处置行业协会制定自律规范并督促成员单位加强建筑垃圾处置管理，接受市城市管理综合执法部门的业务指导和监督管理。
政策表述与事项
-/
def check_cc5fd54fd3b5_5 : Rule := ⟨"", [.encourage], .none, "建筑垃圾处置行业协会制定自律规范并督促成员单位加强建筑垃圾处置管理，接受市城市管理综合执法部门的业务指导和监督管理"⟩
theorem rule_cc5fd54fd3b5_5 (e : Evidence) (cs : List Claim) :
    review check_cc5fd54fd3b5_5 e cs = .matchesText ↔ applies check_cc5fd54fd3b5_5 e cs :=
  matches_iff check_cc5fd54fd3b5_5 e cs
example : tests check_cc5fd54fd3b5_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第二十一条（节选）　鼓励非财政资金投资的工程项目在保证工程质量的前提下，优先使用建筑垃圾综合利用产品。
政策表述与事项
-/
def check_cc5fd54fd3b5_21 : Rule := ⟨"", [.encourage], .none, "非财政资金投资的工程项目在保证工程质量的前提下，优先使用建筑垃圾综合利用产品"⟩
theorem rule_cc5fd54fd3b5_21 (e : Evidence) (cs : List Claim) :
    review check_cc5fd54fd3b5_21 e cs = .matchesText ↔ applies check_cc5fd54fd3b5_21 e cs :=
  matches_iff check_cc5fd54fd3b5_21 e cs
example : tests check_cc5fd54fd3b5_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第十六条（节选）　鼓励油库和加油站在确保安全生产的前提下，开展夜间装卸油作业。
政策表述与事项
-/
def check_f323c20a92b8_16 : Rule := ⟨"", [.encourage], .none, "油库和加油站在确保安全生产的前提下，开展夜间装卸油作业"⟩
theorem rule_f323c20a92b8_16 (e : Evidence) (cs : List Claim) :
    review check_f323c20a92b8_16 e cs = .matchesText ↔ applies check_f323c20a92b8_16 e cs :=
  matches_iff check_f323c20a92b8_16 e cs
example : tests check_f323c20a92b8_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东莞市挥发性有机物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd83562c86968
原文节选
第二十二条（节选）　鼓励市政工程、各类建构筑物建设、家庭装修使用低挥发性有机物含量产品，减少挥发性有机物排放。
政策表述与事项
-/
def check_f323c20a92b8_22 : Rule := ⟨"", [.encourage], .none, "市政工程、各类建构筑物建设、家庭装修使用低挥发性有机物含量产品，减少挥发性有机物排放"⟩
theorem rule_f323c20a92b8_22 (e : Evidence) (cs : List Claim) :
    review check_f323c20a92b8_22 e cs = .matchesText ↔ applies check_f323c20a92b8_22 e cs :=
  matches_iff check_f323c20a92b8_22 e cs
example : tests check_f323c20a92b8_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第四条（节选）　鼓励公民、法人和其他组织参与生态文明建设，并保障其享有知情权、参与权和监督权。
政策表述与事项
-/
def check_01c1ef5b7e52_4 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织参与生态文明建设，并保障其享有知情权、参与权和监督权"⟩
theorem rule_01c1ef5b7e52_4 (e : Evidence) (cs : List Claim) :
    review check_01c1ef5b7e52_4 e cs = .matchesText ↔ applies check_01c1ef5b7e52_4 e cs :=
  matches_iff check_01c1ef5b7e52_4 e cs
example : tests check_01c1ef5b7e52_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第十五条（节选）　倡导企业事业单位建立绿色采购制度。
政策表述与事项
-/
def check_01c1ef5b7e52_15 : Rule := ⟨"", [.advocate], .none, "企业事业单位建立绿色采购制度"⟩
theorem rule_01c1ef5b7e52_15 (e : Evidence) (cs : List Claim) :
    review check_01c1ef5b7e52_15 e cs = .matchesText ↔ applies check_01c1ef5b7e52_15 e cs :=
  matches_iff check_01c1ef5b7e52_15 e cs
example : tests check_01c1ef5b7e52_15 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第十六条（节选）　鼓励引导消费者购买和使用节能节水再生产品，不使用或者减少使用一次性用品。
政策表述与事项
-/
def check_01c1ef5b7e52_16 : Rule := ⟨"", [.encourage, .guide], .none, "消费者购买和使用节能节水再生产品，不使用或者减少使用一次性用品"⟩
theorem rule_01c1ef5b7e52_16 (e : Evidence) (cs : List Claim) :
    review check_01c1ef5b7e52_16 e cs = .matchesText ↔ applies check_01c1ef5b7e52_16 e cs :=
  matches_iff check_01c1ef5b7e52_16 e cs
example : tests check_01c1ef5b7e52_16 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第四十二条（节选）　市人民政府支持环保专业基地实行排污许可重点管理的企业事业单位和其他生产经营者等采取第三方治理的形式，加强防治污染设施的运营管理并实施污染治理。
政策表述与事项
-/
def check_01c1ef5b7e52_42 : Rule := ⟨"市人民政府", [.support], .none, "环保专业基地实行排污许可重点管理的企业事业单位和其他生产经营者等采取第三方治理的形式，加强防治污染设施的运营管理并实施污染治理"⟩
theorem rule_01c1ef5b7e52_42 (e : Evidence) (cs : List Claim) :
    review check_01c1ef5b7e52_42 e cs = .matchesText ↔ applies check_01c1ef5b7e52_42 e cs :=
  matches_iff check_01c1ef5b7e52_42 e cs
example : tests check_01c1ef5b7e52_42 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
