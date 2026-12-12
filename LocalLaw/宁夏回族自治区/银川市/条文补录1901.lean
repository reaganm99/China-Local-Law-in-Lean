import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第二十二条（节选）　鼓励非公有制经济组织出口创汇，并依法取得自营进出口权。
政策表述与事项
-/
def check_00995239f6f3_22 : Rule := ⟨"", [.encourage], .none, "非公有制经济组织出口创汇，并依法取得自营进出口权"⟩
theorem rule_00995239f6f3_22 (e : Evidence) (cs : List Claim) :
    review check_00995239f6f3_22 e cs = .matchesText ↔ applies check_00995239f6f3_22 e cs :=
  matches_iff check_00995239f6f3_22 e cs
example : tests check_00995239f6f3_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第六条（节选）　倡导绿色出行、合理用车。
政策表述与事项
-/
def check_ed070bb04c60_6 : Rule := ⟨"", [.advocate], .none, "绿色出行、合理用车"⟩
theorem rule_ed070bb04c60_6 (e : Evidence) (cs : List Claim) :
    review check_ed070bb04c60_6 e cs = .matchesText ↔ applies check_ed070bb04c60_6 e cs :=
  matches_iff check_ed070bb04c60_6 e cs
example : tests check_ed070bb04c60_6 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第七条（节选）　鼓励国家机关、企业事业单位、社会团体、其他组织及个人参与建设全民健身设施，策划和举办全民健身活动，为全民健身产业提供市场化的产品和服务。
政策表述与事项
-/
def check_4e84499d2e10_7 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、社会团体、其他组织及个人参与建设全民健身设施，策划和举办全民健身活动，为全民健身产业提供市场化的产品和服务"⟩
theorem rule_4e84499d2e10_7 (e : Evidence) (cs : List Claim) :
    review check_4e84499d2e10_7 e cs = .matchesText ↔ applies check_4e84499d2e10_7 e cs :=
  matches_iff check_4e84499d2e10_7 e cs
example : tests check_4e84499d2e10_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第三十四条（节选）　鼓励具有全民健身专业技能和知识的人员参与全民健身活动，传授普及科学实用的全民健身知识、技能和方法。
政策表述与事项
-/
def check_4e84499d2e10_34 : Rule := ⟨"", [.encourage], .none, "具有全民健身专业技能和知识的人员参与全民健身活动，传授普及科学实用的全民健身知识、技能和方法"⟩
theorem rule_4e84499d2e10_34 (e : Evidence) (cs : List Claim) :
    review check_4e84499d2e10_34 e cs = .matchesText ↔ applies check_4e84499d2e10_34 e cs :=
  matches_iff check_4e84499d2e10_34 e cs
example : tests check_4e84499d2e10_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第三十八条（节选）　鼓励健身用品制造业、健身活动服务业的发展，培育和推广体育与文化、旅游、医疗、养老等相融合的健身休闲项目、旅游目的地、旅游精品线路等。
政策表述与事项
-/
def check_4e84499d2e10_38 : Rule := ⟨"", [.encourage], .none, "健身用品制造业、健身活动服务业的发展，培育和推广体育与文化、旅游、医疗、养老等相融合的健身休闲项目、旅游目的地、旅游精品线路等"⟩
theorem rule_4e84499d2e10_38 (e : Evidence) (cs : List Claim) :
    review check_4e84499d2e10_38 e cs = .matchesText ↔ applies check_4e84499d2e10_38 e cs :=
  matches_iff check_4e84499d2e10_38 e cs
example : tests check_4e84499d2e10_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第三十九条（节选）　鼓励保险机构创新健身保险产品和服务，开展健身公共服务险种业务。
政策表述与事项
-/
def check_4e84499d2e10_39 : Rule := ⟨"", [.encourage], .none, "保险机构创新健身保险产品和服务，开展健身公共服务险种业务"⟩
theorem rule_4e84499d2e10_39 (e : Evidence) (cs : List Claim) :
    review check_4e84499d2e10_39 e cs = .matchesText ↔ applies check_4e84499d2e10_39 e cs :=
  matches_iff check_4e84499d2e10_39 e cs
example : tests check_4e84499d2e10_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第四十条（节选）　鼓励和支持国家机关、企业事业单位、社会团体、其他组织或者具有精神卫生专业知识的人员基于公益目的，通过培训、讲座或者志愿服务等方式，为全民健身活动提供公益性的心理健康指导和服务。
政策表述与事项
-/
def check_4e84499d2e10_40 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位、社会团体、其他组织或者具有精神卫生专业知识的人员基于公益目的，通过培训、讲座或者志愿服务等方式，为全民健身活动提供公益性的心理健康指导和服务"⟩
theorem rule_4e84499d2e10_40 (e : Evidence) (cs : List Claim) :
    review check_4e84499d2e10_40 e cs = .matchesText ↔ applies check_4e84499d2e10_40 e cs :=
  matches_iff check_4e84499d2e10_40 e cs
example : tests check_4e84499d2e10_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第六条（节选）　鼓励国内外投资者依据国家有关规定，投资参与公园的建设和管理。
政策表述与事项
-/
def check_136b1c01fea5_6 : Rule := ⟨"", [.encourage], .none, "国内外投资者依据国家有关规定，投资参与公园的建设和管理"⟩
theorem rule_136b1c01fea5_6 (e : Evidence) (cs : List Claim) :
    review check_136b1c01fea5_6 e cs = .matchesText ↔ applies check_136b1c01fea5_6 e cs :=
  matches_iff check_136b1c01fea5_6 e cs
example : tests check_136b1c01fea5_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第五条（节选）　鼓励和支持在地下管线建设和管理中，推广应用新技术、新工艺、新设备和新材料。
政策表述与事项
-/
def check_42b2fb308f78_5 : Rule := ⟨"", [.encourage, .support], .none, "在地下管线建设和管理中，推广应用新技术、新工艺、新设备和新材料"⟩
theorem rule_42b2fb308f78_5 (e : Evidence) (cs : List Claim) :
    review check_42b2fb308f78_5 e cs = .matchesText ↔ applies check_42b2fb308f78_5 e cs :=
  matches_iff check_42b2fb308f78_5 e cs
example : tests check_42b2fb308f78_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第七条（节选）　鼓励支持城市供水、节水的科学研究和技术开发，引进和推广先进技术和设备，促进城市供水节水事业建设。
政策表述与事项
-/
def check_148f56f02fb0_7 : Rule := ⟨"", [.encourage, .support], .none, "城市供水、节水的科学研究和技术开发，引进和推广先进技术和设备，促进城市供水节水事业建设"⟩
theorem rule_148f56f02fb0_7 (e : Evidence) (cs : List Claim) :
    review check_148f56f02fb0_7 e cs = .matchesText ↔ applies check_148f56f02fb0_7 e cs :=
  matches_iff check_148f56f02fb0_7 e cs
example : tests check_148f56f02fb0_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第五条（节选）　鼓励农民自建住宅和农村集中连片建筑，使用建筑节能材料，采取建筑节能措施。
政策表述与事项
-/
def check_7a9044e63150_5 : Rule := ⟨"", [.encourage], .none, "农民自建住宅和农村集中连片建筑，使用建筑节能材料，采取建筑节能措施"⟩
theorem rule_7a9044e63150_5 (e : Evidence) (cs : List Claim) :
    review check_7a9044e63150_5 e cs = .matchesText ↔ applies check_7a9044e63150_5 e cs :=
  matches_iff check_7a9044e63150_5 e cs
example : tests check_7a9044e63150_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
原文节选
第九条（节选）　鼓励和支持志愿者、志愿服务组织以及提供志愿服务的其他组织深入村（社区），就近就便开展政策理论宣讲、卫生健康养成、生态环境保护、就业创业指导和便民利民服务等志愿服务活动，推动志愿服务融入基层社会治理。
政策表述与事项
-/
def check_ce6b0e3ee5d8_9 : Rule := ⟨"", [.encourage, .support], .none, "志愿者、志愿服务组织以及提供志愿服务的其他组织深入村（社区），就近就便开展政策理论宣讲、卫生健康养成、生态环境保护、就业创业指导和便民利民服务等志愿服务活动，推动志愿服务融入基层社会治理"⟩
theorem rule_ce6b0e3ee5d8_9 (e : Evidence) (cs : List Claim) :
    review check_ce6b0e3ee5d8_9 e cs = .matchesText ↔ applies check_ce6b0e3ee5d8_9 e cs :=
  matches_iff check_ce6b0e3ee5d8_9 e cs
example : tests check_ce6b0e3ee5d8_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第十七条（节选）　鼓励和支持公民采取合法、适当的方式实施见义勇为行为，保护、奖励见义勇为人员。
政策表述与事项
-/
def check_c8cd96b0ebe2_17 : Rule := ⟨"", [.encourage, .support], .none, "公民采取合法、适当的方式实施见义勇为行为，保护、奖励见义勇为人员"⟩
theorem rule_c8cd96b0ebe2_17 (e : Evidence) (cs : List Claim) :
    review check_c8cd96b0ebe2_17 e cs = .matchesText ↔ applies check_c8cd96b0ebe2_17 e cs :=
  matches_iff check_c8cd96b0ebe2_17 e cs
example : tests check_c8cd96b0ebe2_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
原文节选
第二十条（节选）　鼓励和支持国家机关、企业事业单位、人民团体、社会组织为开展志愿服务提供场所和其他便利条件，设立爱心服务点；
政策表述与事项
-/
def check_c8cd96b0ebe2_20 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位、人民团体、社会组织为开展志愿服务提供场所和其他便利条件，设立爱心服务点"⟩
theorem rule_c8cd96b0ebe2_20 (e : Evidence) (cs : List Claim) :
    review check_c8cd96b0ebe2_20 e cs = .matchesText ↔ applies check_c8cd96b0ebe2_20 e cs :=
  matches_iff check_c8cd96b0ebe2_20 e cs
example : tests check_c8cd96b0ebe2_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第六条（节选）　鼓励单位和个人依法开展水资源开发、利用、节约、保护的技术研究、推广和应用，并保护其合法权益。
政策表述与事项
-/
def check_7a952116babf_6 : Rule := ⟨"", [.encourage], .none, "单位和个人依法开展水资源开发、利用、节约、保护的技术研究、推广和应用，并保护其合法权益"⟩
theorem rule_7a952116babf_6 (e : Evidence) (cs : List Claim) :
    review check_7a952116babf_6 e cs = .matchesText ↔ applies check_7a952116babf_6 e cs :=
  matches_iff check_7a952116babf_6 e cs
example : tests check_7a952116babf_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第八条（节选）　鼓励、支持燃气科学技术研究，推广使用安全、节能、高效、环保、智能的燃气新技术、新工艺、新材料和新产品，加强信息技术在燃气工作中的应用，发展智慧燃气。
政策表述与事项
-/
def check_874ad26f884a_8 : Rule := ⟨"", [.encourage, .support], .none, "燃气科学技术研究，推广使用安全、节能、高效、环保、智能的燃气新技术、新工艺、新材料和新产品，加强信息技术在燃气工作中的应用，发展智慧燃气"⟩
theorem rule_874ad26f884a_8 (e : Evidence) (cs : List Claim) :
    review check_874ad26f884a_8 e cs = .matchesText ↔ applies check_874ad26f884a_8 e cs :=
  matches_iff check_874ad26f884a_8 e cs
example : tests check_874ad26f884a_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第二十一条（节选）　鼓励开展果蔬生产基地、农贸市场、超市产生的菜帮菜叶、瓜果皮核等厨余垃圾深加工成符合国家标准的有机肥等资源化再利用行为。
政策表述与事项
-/
def check_2ca310dfe2c6_21 : Rule := ⟨"", [.encourage], .none, "开展果蔬生产基地、农贸市场、超市产生的菜帮菜叶、瓜果皮核等厨余垃圾深加工成符合国家标准的有机肥等资源化再利用行为"⟩
theorem rule_2ca310dfe2c6_21 (e : Evidence) (cs : List Claim) :
    review check_2ca310dfe2c6_21 e cs = .matchesText ↔ applies check_2ca310dfe2c6_21 e cs :=
  matches_iff check_2ca310dfe2c6_21 e cs
example : tests check_2ca310dfe2c6_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第七条（节选）　鼓励采用先进技术和科学管理措施，建立电梯远程监测系统，对电梯运行情况及应急处置实施远程监测。
政策表述与事项
-/
def check_5d1210f9f77a_7 : Rule := ⟨"", [.encourage], .none, "采用先进技术和科学管理措施，建立电梯远程监测系统，对电梯运行情况及应急处置实施远程监测"⟩
theorem rule_5d1210f9f77a_7 (e : Evidence) (cs : List Claim) :
    review check_5d1210f9f77a_7 e cs = .matchesText ↔ applies check_5d1210f9f77a_7 e cs :=
  matches_iff check_5d1210f9f77a_7 e cs
example : tests check_5d1210f9f77a_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第二十三条（节选）　鼓励和支持高等院校、科研机构以及有关专家学者开展西夏学、考古学、历史学等领域的相关研究，加强国内外交流合作，为西夏陵阐释提供理论、学术支撑。
政策表述与事项
-/
def check_0214f6837fd9_23 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研机构以及有关专家学者开展西夏学、考古学、历史学等领域的相关研究，加强国内外交流合作，为西夏陵阐释提供理论、学术支撑"⟩
theorem rule_0214f6837fd9_23 (e : Evidence) (cs : List Claim) :
    review check_0214f6837fd9_23 e cs = .matchesText ↔ applies check_0214f6837fd9_23 e cs :=
  matches_iff check_0214f6837fd9_23 e cs
example : tests check_0214f6837fd9_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第二十四条（节选）　鼓励和支持依托西夏陵独特的文化资源，深入挖掘遗产价值，依法开展相关的文艺创作、文化演艺、文创产品开发等，推动西夏陵品牌建设和文化创意等产业融合发展。
政策表述与事项
-/
def check_0214f6837fd9_24 : Rule := ⟨"", [.encourage, .support], .none, "依托西夏陵独特的文化资源，深入挖掘遗产价值，依法开展相关的文艺创作、文化演艺、文创产品开发等，推动西夏陵品牌建设和文化创意等产业融合发展"⟩
theorem rule_0214f6837fd9_24 (e : Evidence) (cs : List Claim) :
    review check_0214f6837fd9_24 e cs = .matchesText ↔ applies check_0214f6837fd9_24 e cs :=
  matches_iff check_0214f6837fd9_24 e cs
example : tests check_0214f6837fd9_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第二十八条（节选）　鼓励和引导西夏陵缓冲区（建设控制地带）内的社区和村庄，发展与西夏陵世界文化遗产价值相协调的文化旅游、特色民宿、体育休闲等业态。
政策表述与事项
-/
def check_0214f6837fd9_28 : Rule := ⟨"", [.encourage, .guide], .none, "西夏陵缓冲区（建设控制地带）内的社区和村庄，发展与西夏陵世界文化遗产价值相协调的文化旅游、特色民宿、体育休闲等业态"⟩
theorem rule_0214f6837fd9_28 (e : Evidence) (cs : List Claim) :
    review check_0214f6837fd9_28 e cs = .matchesText ↔ applies check_0214f6837fd9_28 e cs :=
  matches_iff check_0214f6837fd9_28 e cs
example : tests check_0214f6837fd9_28 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
