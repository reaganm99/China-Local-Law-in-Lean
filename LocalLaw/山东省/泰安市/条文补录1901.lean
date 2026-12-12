import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第二十五条（节选）　鼓励和支持新建建筑采用绿色建材，大力发展装配式混凝土结构和钢结构建筑，推进新建商品住房全装修交付，有效预防和减少建筑工地扬尘。
政策表述与事项
-/
def check_0e8a7e200f7a_25 : Rule := ⟨"", [.encourage, .support], .none, "新建建筑采用绿色建材，大力发展装配式混凝土结构和钢结构建筑，推进新建商品住房全装修交付，有效预防和减少建筑工地扬尘"⟩
theorem rule_0e8a7e200f7a_25 (e : Evidence) (cs : List Claim) :
    review check_0e8a7e200f7a_25 e cs = .matchesText ↔ applies check_0e8a7e200f7a_25 e cs :=
  matches_iff check_0e8a7e200f7a_25 e cs
example : tests check_0e8a7e200f7a_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第九条（节选）　鼓励单位和个人通过开展研究、捐助资金、提供服务等方式，依法参与大汶口文化遗址保护。
政策表述与事项
-/
def check_99aad82d84eb_9 : Rule := ⟨"", [.encourage], .none, "单位和个人通过开展研究、捐助资金、提供服务等方式，依法参与大汶口文化遗址保护"⟩
theorem rule_99aad82d84eb_9 (e : Evidence) (cs : List Claim) :
    review check_99aad82d84eb_9 e cs = .matchesText ↔ applies check_99aad82d84eb_9 e cs :=
  matches_iff check_99aad82d84eb_9 e cs
example : tests check_99aad82d84eb_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第二十七条（节选）　鼓励开展与大汶口文化相关的文化交流、文艺创作、文化创意和旅游商品研发，在确保遗址安全的前提下，推进遗址活化利用与创意设计、旅游发展、乡村振兴有机融合。
政策表述与事项
-/
def check_99aad82d84eb_27 : Rule := ⟨"", [.encourage], .none, "开展与大汶口文化相关的文化交流、文艺创作、文化创意和旅游商品研发，在确保遗址安全的前提下，推进遗址活化利用与创意设计、旅游发展、乡村振兴有机融合"⟩
theorem rule_99aad82d84eb_27 (e : Evidence) (cs : List Claim) :
    review check_99aad82d84eb_27 e cs = .matchesText ↔ applies check_99aad82d84eb_27 e cs :=
  matches_iff check_99aad82d84eb_27 e cs
example : tests check_99aad82d84eb_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第二十三条（节选）　鼓励合理利用大运河文化遗产，培育壮大与大运河文化密切相关的创意设计服务、文化娱乐休闲服务、文化投资运营等文化产业，增强大运河文化遗产资源转化活力。
政策表述与事项
-/
def check_ac8b46ac042b_23 : Rule := ⟨"", [.encourage], .none, "合理利用大运河文化遗产，培育壮大与大运河文化密切相关的创意设计服务、文化娱乐休闲服务、文化投资运营等文化产业，增强大运河文化遗产资源转化活力"⟩
theorem rule_ac8b46ac042b_23 (e : Evidence) (cs : List Claim) :
    review check_ac8b46ac042b_23 e cs = .matchesText ↔ applies check_ac8b46ac042b_23 e cs :=
  matches_iff check_ac8b46ac042b_23 e cs
example : tests check_ac8b46ac042b_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第十四条（节选）　鼓励和支持社会力量提供居家和社区养老服务，建立开放、竞争、公平、有序的养老服务市场，发挥社会力量在居家和社区养老服务中的作用。
政策表述与事项
-/
def check_640fdb30557a_14 : Rule := ⟨"", [.encourage, .support], .none, "社会力量提供居家和社区养老服务，建立开放、竞争、公平、有序的养老服务市场，发挥社会力量在居家和社区养老服务中的作用"⟩
theorem rule_640fdb30557a_14 (e : Evidence) (cs : List Claim) :
    review check_640fdb30557a_14 e cs = .matchesText ↔ applies check_640fdb30557a_14 e cs :=
  matches_iff check_640fdb30557a_14 e cs
example : tests check_640fdb30557a_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第二十四条（节选）　支持单位和个人利用居住区附近相关场所与设施，开展嵌入式养老服务。
政策表述与事项
-/
def check_640fdb30557a_24 : Rule := ⟨"", [.support], .none, "单位和个人利用居住区附近相关场所与设施，开展嵌入式养老服务"⟩
theorem rule_640fdb30557a_24 (e : Evidence) (cs : List Claim) :
    review check_640fdb30557a_24 e cs = .matchesText ↔ applies check_640fdb30557a_24 e cs :=
  matches_iff check_640fdb30557a_24 e cs
example : tests check_640fdb30557a_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第十一条（节选）　鼓励国家机关、企业事业单位、人民团体、基层群众性自治组织、社会组织等成立志愿服务队伍，依法组织本单位、本系统、本行业的志愿者开展志愿服务活动。
政策表述与事项
-/
def check_bac16612ad55_11 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、人民团体、基层群众性自治组织、社会组织等成立志愿服务队伍，依法组织本单位、本系统、本行业的志愿者开展志愿服务活动"⟩
theorem rule_bac16612ad55_11 (e : Evidence) (cs : List Claim) :
    review check_bac16612ad55_11 e cs = .matchesText ↔ applies check_bac16612ad55_11 e cs :=
  matches_iff check_bac16612ad55_11 e cs
example : tests check_bac16612ad55_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第二十一条（节选）　鼓励保险机构与志愿服务组织合作，适当增加与志愿服务相关的保险项目，并为志愿者、志愿服务组织购买保险提供优惠。
政策表述与事项
-/
def check_bac16612ad55_21 : Rule := ⟨"", [.encourage], .none, "保险机构与志愿服务组织合作，适当增加与志愿服务相关的保险项目，并为志愿者、志愿服务组织购买保险提供优惠"⟩
theorem rule_bac16612ad55_21 (e : Evidence) (cs : List Claim) :
    review check_bac16612ad55_21 e cs = .matchesText ↔ applies check_bac16612ad55_21 e cs :=
  matches_iff check_bac16612ad55_21 e cs
example : tests check_bac16612ad55_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第二十七条（节选）　支持志愿服务组织通过承接公共服务项目、参加公益创业和公益创投、争取政府补贴与社会捐赠等途径，解决志愿服务运营成本问题。
政策表述与事项
-/
def check_bac16612ad55_27 : Rule := ⟨"", [.support], .none, "志愿服务组织通过承接公共服务项目、参加公益创业和公益创投、争取政府补贴与社会捐赠等途径，解决志愿服务运营成本问题"⟩
theorem rule_bac16612ad55_27 (e : Evidence) (cs : List Claim) :
    review check_bac16612ad55_27 e cs = .matchesText ↔ applies check_bac16612ad55_27 e cs :=
  matches_iff check_bac16612ad55_27 e cs
example : tests check_bac16612ad55_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第二十九条（节选）　鼓励无偿献血和自愿、无偿捐献人体组织和器官，维护捐献者意愿和尊严。
政策表述与事项
-/
def check_b547e52de0d2_29 : Rule := ⟨"", [.encourage], .none, "无偿献血和自愿、无偿捐献人体组织和器官，维护捐献者意愿和尊严"⟩
theorem rule_b547e52de0d2_29 (e : Evidence) (cs : List Claim) :
    review check_b547e52de0d2_29 e cs = .matchesText ↔ applies check_b547e52de0d2_29 e cs :=
  matches_iff check_b547e52de0d2_29 e cs
example : tests check_b547e52de0d2_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第三十四条（节选）　鼓励国家机关、企业事业单位、人民团体、社会组织等单位、组织利用本单位场所、设施设立爱心服务点，为户外工作人员以及其他需要帮助的人员提供便利服务。
政策表述与事项
-/
def check_b547e52de0d2_34 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、人民团体、社会组织等单位、组织利用本单位场所、设施设立爱心服务点，为户外工作人员以及其他需要帮助的人员提供便利服务"⟩
theorem rule_b547e52de0d2_34 (e : Evidence) (cs : List Claim) :
    review check_b547e52de0d2_34 e cs = .matchesText ↔ applies check_b547e52de0d2_34 e cs :=
  matches_iff check_b547e52de0d2_34 e cs
example : tests check_b547e52de0d2_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第十二条（节选）　鼓励具有生态主导力、核心竞争力的企业牵头组建产业链、产业集群上下游企业共同体，协同开展技术创新和产业化协作。
政策表述与事项
-/
def check_54774c10cd03_12 : Rule := ⟨"", [.encourage], .none, "具有生态主导力、核心竞争力的企业牵头组建产业链、产业集群上下游企业共同体，协同开展技术创新和产业化协作"⟩
theorem rule_54774c10cd03_12 (e : Evidence) (cs : List Claim) :
    review check_54774c10cd03_12 e cs = .matchesText ↔ applies check_54774c10cd03_12 e cs :=
  matches_iff check_54774c10cd03_12 e cs
example : tests check_54774c10cd03_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第二十一条（节选）　鼓励和支持用水单位进行节水改造，推广使用节水技术、工艺和设备，推行合同节水管理模式。
政策表述与事项
-/
def check_f8bb4b746ed3_21 : Rule := ⟨"", [.encourage, .support], .none, "用水单位进行节水改造，推广使用节水技术、工艺和设备，推行合同节水管理模式"⟩
theorem rule_f8bb4b746ed3_21 (e : Evidence) (cs : List Claim) :
    review check_f8bb4b746ed3_21 e cs = .matchesText ↔ applies check_f8bb4b746ed3_21 e cs :=
  matches_iff check_f8bb4b746ed3_21 e cs
example : tests check_f8bb4b746ed3_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第十七条（节选）　鼓励、引导农业生产经营者通过互联网、人工智能、大数据、北斗卫星导航系统等赋能汶阳田农业生产，提升汶阳田农业生产效率。
政策表述与事项
-/
def check_cc68abffa4dd_17 : Rule := ⟨"", [.encourage, .guide], .none, "农业生产经营者通过互联网、人工智能、大数据、北斗卫星导航系统等赋能汶阳田农业生产，提升汶阳田农业生产效率"⟩
theorem rule_cc68abffa4dd_17 (e : Evidence) (cs : List Claim) :
    review check_cc68abffa4dd_17 e cs = .matchesText ↔ applies check_cc68abffa4dd_17 e cs :=
  matches_iff check_cc68abffa4dd_17 e cs
example : tests check_cc68abffa4dd_17 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第六条（节选）　鼓励和支持生活垃圾处理科技创新，推动生活垃圾分类管理相关新技术、新工艺的引进、研发与应用。
政策表述与事项
-/
def check_0b36fc171dda_6 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾处理科技创新，推动生活垃圾分类管理相关新技术、新工艺的引进、研发与应用"⟩
theorem rule_0b36fc171dda_6 (e : Evidence) (cs : List Claim) :
    review check_0b36fc171dda_6 e cs = .matchesText ↔ applies check_0b36fc171dda_6 e cs :=
  matches_iff check_0b36fc171dda_6 e cs
example : tests check_0b36fc171dda_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第二十五条（节选）　鼓励商场、超市、便利店等经营者在其经营场所内设立可回收物便民回收点，提供便民回收服务。
政策表述与事项
-/
def check_0b36fc171dda_25 : Rule := ⟨"", [.encourage], .none, "商场、超市、便利店等经营者在其经营场所内设立可回收物便民回收点，提供便民回收服务"⟩
theorem rule_0b36fc171dda_25 (e : Evidence) (cs : List Claim) :
    review check_0b36fc171dda_25 e cs = .matchesText ↔ applies check_0b36fc171dda_25 e cs :=
  matches_iff check_0b36fc171dda_25 e cs
example : tests check_0b36fc171dda_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
