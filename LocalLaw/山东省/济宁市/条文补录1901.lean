import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第十条（节选）　鼓励开展秸秆利用、垃圾发电等科学技术研究，推广先进技术，提高农村人居环境治理的科技化水平。
政策表述与事项
-/
def check_83908b107ac3_10 : Rule := ⟨"", [.encourage], .none, "开展秸秆利用、垃圾发电等科学技术研究，推广先进技术，提高农村人居环境治理的科技化水平"⟩
theorem rule_83908b107ac3_10 (e : Evidence) (cs : List Claim) :
    review check_83908b107ac3_10 e cs = .matchesText ↔ applies check_83908b107ac3_10 e cs :=
  matches_iff check_83908b107ac3_10 e cs
example : tests check_83908b107ac3_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第四十条（节选）　引导、鼓励村民根据农村特色和地域特点，建设与村庄整体风貌相协调的宜居住房。
政策表述与事项
-/
def check_83908b107ac3_40 : Rule := ⟨"", [.guide, .encourage], .none, "村民根据农村特色和地域特点，建设与村庄整体风貌相协调的宜居住房"⟩
theorem rule_83908b107ac3_40 (e : Evidence) (cs : List Claim) :
    review check_83908b107ac3_40 e cs = .matchesText ↔ applies check_83908b107ac3_40 e cs :=
  matches_iff check_83908b107ac3_40 e cs
example : tests check_83908b107ac3_40 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第四十六条（节选）　引导、鼓励村民通过栽植果蔬、花木等开展庭院绿化，整齐摆放生产工具、生活用品、农用物资等，保持庭院整洁、有序、美观。
政策表述与事项
-/
def check_83908b107ac3_46 : Rule := ⟨"", [.guide, .encourage], .none, "村民通过栽植果蔬、花木等开展庭院绿化，整齐摆放生产工具、生活用品、农用物资等，保持庭院整洁、有序、美观"⟩
theorem rule_83908b107ac3_46 (e : Evidence) (cs : List Claim) :
    review check_83908b107ac3_46 e cs = .matchesText ↔ applies check_83908b107ac3_46 e cs :=
  matches_iff check_83908b107ac3_46 e cs
example : tests check_83908b107ac3_46 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第二十二条（节选）　鼓励单位和个人利用大运河非物质文化遗产开发文化创意产品，建立展示和销售平台。
政策表述与事项
-/
def check_1f90e138c4ab_22 : Rule := ⟨"", [.encourage], .none, "单位和个人利用大运河非物质文化遗产开发文化创意产品，建立展示和销售平台"⟩
theorem rule_1f90e138c4ab_22 (e : Evidence) (cs : List Claim) :
    review check_1f90e138c4ab_22 e cs = .matchesText ↔ applies check_1f90e138c4ab_22 e cs :=
  matches_iff check_1f90e138c4ab_22 e cs
example : tests check_1f90e138c4ab_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第二十三条（节选）　鼓励、支持、引导以提供资金、技术、劳动力、智力成果等方式参与文明行为促进宣传。
政策表述与事项
-/
def check_cc49fe915bac_23 : Rule := ⟨"", [.encourage, .support, .guide], .none, "以提供资金、技术、劳动力、智力成果等方式参与文明行为促进宣传"⟩
theorem rule_cc49fe915bac_23 (e : Evidence) (cs : List Claim) :
    review check_cc49fe915bac_23 e cs = .matchesText ↔ applies check_cc49fe915bac_23 e cs :=
  matches_iff check_cc49fe915bac_23 e cs
example : tests check_cc49fe915bac_23 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第二十四条（节选）　鼓励开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动，为社会弱势群体提供帮助。
政策表述与事项
-/
def check_cc49fe915bac_24 : Rule := ⟨"", [.encourage], .none, "开展赈灾捐赠、扶贫、助残、救孤、济困以及助老、助学、助医等慈善公益活动，为社会弱势群体提供帮助"⟩
theorem rule_cc49fe915bac_24 (e : Evidence) (cs : List Claim) :
    review check_cc49fe915bac_24 e cs = .matchesText ↔ applies check_cc49fe915bac_24 e cs :=
  matches_iff check_cc49fe915bac_24 e cs
example : tests check_cc49fe915bac_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第二十五条（节选）　鼓励实施与自身能力相符的见义勇为行为。
政策表述与事项
-/
def check_cc49fe915bac_25 : Rule := ⟨"", [.encourage], .none, "实施与自身能力相符的见义勇为行为"⟩
theorem rule_cc49fe915bac_25 (e : Evidence) (cs : List Claim) :
    review check_cc49fe915bac_25 e cs = .matchesText ↔ applies check_cc49fe915bac_25 e cs :=
  matches_iff check_cc49fe915bac_25 e cs
example : tests check_cc49fe915bac_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第三十一条（节选）　鼓励用人单位在招聘时，同等条件下优先录用、聘用道德模范、身边好人等先进模范。
政策表述与事项
-/
def check_cc49fe915bac_31 : Rule := ⟨"", [.encourage], .none, "用人单位在招聘时，同等条件下优先录用、聘用道德模范、身边好人等先进模范"⟩
theorem rule_cc49fe915bac_31 (e : Evidence) (cs : List Claim) :
    review check_cc49fe915bac_31 e cs = .matchesText ↔ applies check_cc49fe915bac_31 e cs :=
  matches_iff check_cc49fe915bac_31 e cs
example : tests check_cc49fe915bac_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第二十条（节选）　鼓励文物收藏单位加强馆藏文物数字化建设，推进文物资源数字化采集和展示利用。
政策表述与事项
-/
def check_7ab21dc29727_20 : Rule := ⟨"", [.encourage], .none, "文物收藏单位加强馆藏文物数字化建设，推进文物资源数字化采集和展示利用"⟩
theorem rule_7ab21dc29727_20 (e : Evidence) (cs : List Claim) :
    review check_7ab21dc29727_20 e cs = .matchesText ↔ applies check_7ab21dc29727_20 e cs :=
  matches_iff check_7ab21dc29727_20 e cs
example : tests check_7ab21dc29727_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第二十一条（节选）　鼓励和支持文物鉴定咨询服务机构向社会提供公益性文物鉴定、咨询等服务，普及文物保护和收藏鉴定知识。
政策表述与事项
-/
def check_7ab21dc29727_21 : Rule := ⟨"", [.encourage, .support], .none, "文物鉴定咨询服务机构向社会提供公益性文物鉴定、咨询等服务，普及文物保护和收藏鉴定知识"⟩
theorem rule_7ab21dc29727_21 (e : Evidence) (cs : List Claim) :
    review check_7ab21dc29727_21 e cs = .matchesText ↔ applies check_7ab21dc29727_21 e cs :=
  matches_iff check_7ab21dc29727_21 e cs
example : tests check_7ab21dc29727_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第二十九条（节选）　鼓励村民委员会、居民委员会成立群众性文物保护组织或者确定文物保护员，参与不可移动文物保护工作。
政策表述与事项
-/
def check_7ab21dc29727_29 : Rule := ⟨"", [.encourage], .none, "村民委员会、居民委员会成立群众性文物保护组织或者确定文物保护员，参与不可移动文物保护工作"⟩
theorem rule_7ab21dc29727_29 (e : Evidence) (cs : List Claim) :
    review check_7ab21dc29727_29 e cs = .matchesText ↔ applies check_7ab21dc29727_29 e cs :=
  matches_iff check_7ab21dc29727_29 e cs
example : tests check_7ab21dc29727_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第三十条（节选）　鼓励企业、高校、科研院所、社会组织建设行业云数据平台，汇集、分析、开发行业数据资源。
政策表述与事项
-/
def check_9749cb09df81_30 : Rule := ⟨"", [.encourage], .none, "企业、高校、科研院所、社会组织建设行业云数据平台，汇集、分析、开发行业数据资源"⟩
theorem rule_9749cb09df81_30 (e : Evidence) (cs : List Claim) :
    review check_9749cb09df81_30 e cs = .matchesText ↔ applies check_9749cb09df81_30 e cs :=
  matches_iff check_9749cb09df81_30 e cs
example : tests check_9749cb09df81_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第三十三条（节选）　鼓励医疗机构建设体检诊断查询、网络预约挂号、临床检验信息、远程医疗服务等系统，推广远程无线健康监测、远程保健护理等应用，提供面向各类群体的互联网信息服务。
政策表述与事项
-/
def check_9749cb09df81_33 : Rule := ⟨"", [.encourage], .none, "医疗机构建设体检诊断查询、网络预约挂号、临床检验信息、远程医疗服务等系统，推广远程无线健康监测、远程保健护理等应用，提供面向各类群体的互联网信息服务"⟩
theorem rule_9749cb09df81_33 (e : Evidence) (cs : List Claim) :
    review check_9749cb09df81_33 e cs = .matchesText ↔ applies check_9749cb09df81_33 e cs :=
  matches_iff check_9749cb09df81_33 e cs
example : tests check_9749cb09df81_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第四十七条（节选）　鼓励、支持利用采煤塌陷地建设水质净化工程，发挥对水质的自然净化功能。
政策表述与事项
-/
def check_037a28b8c8f0_47 : Rule := ⟨"", [.encourage, .support], .none, "利用采煤塌陷地建设水质净化工程，发挥对水质的自然净化功能"⟩
theorem rule_037a28b8c8f0_47 (e : Evidence) (cs : List Claim) :
    review check_037a28b8c8f0_47 e cs = .matchesText ↔ applies check_037a28b8c8f0_47 e cs :=
  matches_iff check_037a28b8c8f0_47 e cs
example : tests check_037a28b8c8f0_47 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第三十二条（节选）　鼓励采用电气、燃气监控技术，提升对电气线路、燃气管路和设备运行状态的监测、预警和处置能力。
政策表述与事项
-/
def check_63a70e1be7d2_32 : Rule := ⟨"", [.encourage], .none, "采用电气、燃气监控技术，提升对电气线路、燃气管路和设备运行状态的监测、预警和处置能力"⟩
theorem rule_63a70e1be7d2_32 (e : Evidence) (cs : List Claim) :
    review check_63a70e1be7d2_32 e cs = .matchesText ↔ applies check_63a70e1be7d2_32 e cs :=
  matches_iff check_63a70e1be7d2_32 e cs
example : tests check_63a70e1be7d2_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第三十五条（节选）　鼓励保险公司参与消防工作，为投保单位提供火灾风险防范服务。
政策表述与事项
-/
def check_63a70e1be7d2_35 : Rule := ⟨"", [.encourage], .none, "保险公司参与消防工作，为投保单位提供火灾风险防范服务"⟩
theorem rule_63a70e1be7d2_35 (e : Evidence) (cs : List Claim) :
    review check_63a70e1be7d2_35 e cs = .matchesText ↔ applies check_63a70e1be7d2_35 e cs :=
  matches_iff check_63a70e1be7d2_35 e cs
example : tests check_63a70e1be7d2_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第二十三条（节选）　鼓励周边居民参与湿地保护和利用，实现共建共享。
政策表述与事项
-/
def check_868d250f2187_23 : Rule := ⟨"", [.encourage], .none, "周边居民参与湿地保护和利用，实现共建共享"⟩
theorem rule_868d250f2187_23 (e : Evidence) (cs : List Claim) :
    review check_868d250f2187_23 e cs = .matchesText ↔ applies check_868d250f2187_23 e cs :=
  matches_iff check_868d250f2187_23 e cs
example : tests check_868d250f2187_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市鱼台大米保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce
原文节选
第八条（节选）　鼓励和支持鱼台大米生产经营者构建线上线下相结合的现代营销体系，开展商业模式创新，拓宽销售渠道。
政策表述与事项
-/
def check_5592ea641fa4_8 : Rule := ⟨"", [.encourage, .support], .none, "鱼台大米生产经营者构建线上线下相结合的现代营销体系，开展商业模式创新，拓宽销售渠道"⟩
theorem rule_5592ea641fa4_8 (e : Evidence) (cs : List Claim) :
    review check_5592ea641fa4_8 e cs = .matchesText ↔ applies check_5592ea641fa4_8 e cs :=
  matches_iff check_5592ea641fa4_8 e cs
example : tests check_5592ea641fa4_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《济宁市鱼台大米保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce
原文节选
第十二条（节选）　鼓励和支持金融机构与鱼台大米生产经营者开展合作，开发有利于鱼台大米产业健康发展的产品和服务。
政策表述与事项
-/
def check_5592ea641fa4_12 : Rule := ⟨"", [.encourage, .support], .none, "金融机构与鱼台大米生产经营者开展合作，开发有利于鱼台大米产业健康发展的产品和服务"⟩
theorem rule_5592ea641fa4_12 (e : Evidence) (cs : List Claim) :
    review check_5592ea641fa4_12 e cs = .matchesText ↔ applies check_5592ea641fa4_12 e cs :=
  matches_iff check_5592ea641fa4_12 e cs
example : tests check_5592ea641fa4_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
