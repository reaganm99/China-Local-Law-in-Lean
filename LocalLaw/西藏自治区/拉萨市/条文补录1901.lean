import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第十三条（节选）　鼓励和支持高等学校、科研院所、职业学校、公共实训基地和各类职业技能培训机构创新人才培养模式，加强职业教育和培训，培养符合经济高质量发展需求的专业人才和产业工人。
政策表述与事项
-/
def check_d487ee24f5d7_13 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研院所、职业学校、公共实训基地和各类职业技能培训机构创新人才培养模式，加强职业教育和培训，培养符合经济高质量发展需求的专业人才和产业工人"⟩
theorem rule_d487ee24f5d7_13 (e : Evidence) (cs : List Claim) :
    review check_d487ee24f5d7_13 e cs = .matchesText ↔ applies check_d487ee24f5d7_13 e cs :=
  matches_iff check_d487ee24f5d7_13 e cs
example : tests check_d487ee24f5d7_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第六条（节选）　鼓励机场、车站、影剧院、商场、宾馆、商业街区、城市社区、广场、公园、风景名胜区等公共场所，为全域旅游宣传提供公益广告展位。
政策表述与事项
-/
def check_f15b0f499e32_6 : Rule := ⟨"", [.encourage], .none, "机场、车站、影剧院、商场、宾馆、商业街区、城市社区、广场、公园、风景名胜区等公共场所，为全域旅游宣传提供公益广告展位"⟩
theorem rule_f15b0f499e32_6 (e : Evidence) (cs : List Claim) :
    review check_f15b0f499e32_6 e cs = .matchesText ↔ applies check_f15b0f499e32_6 e cs :=
  matches_iff check_f15b0f499e32_6 e cs
example : tests check_f15b0f499e32_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第十五条（节选）　鼓励在符合资源利用、生态保护、文物安全和相关规划要求的前提下，依法利用荒山、荒坡、荒滩等开发旅游项目。
政策表述与事项
-/
def check_f15b0f499e32_15 : Rule := ⟨"", [.encourage], .none, "在符合资源利用、生态保护、文物安全和相关规划要求的前提下，依法利用荒山、荒坡、荒滩等开发旅游项目"⟩
theorem rule_f15b0f499e32_15 (e : Evidence) (cs : List Claim) :
    review check_f15b0f499e32_15 e cs = .matchesText ↔ applies check_f15b0f499e32_15 e cs :=
  matches_iff check_f15b0f499e32_15 e cs
example : tests check_f15b0f499e32_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第二十七条（节选）　鼓励古村落的村（居）民在古村落内居住，参与古村落内的生产经营活动，合理享有古村落保护开发收益；
政策表述与事项
-/
def check_726544264685_27 : Rule := ⟨"", [.encourage], .none, "古村落的村（居）民在古村落内居住，参与古村落内的生产经营活动，合理享有古村落保护开发收益"⟩
theorem rule_726544264685_27 (e : Evidence) (cs : List Claim) :
    review check_726544264685_27 e cs = .matchesText ↔ applies check_726544264685_27 e cs :=
  matches_iff check_726544264685_27 e cs
example : tests check_726544264685_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第三十六条（节选）　鼓励将二次供水设施移交城市公共供水单位管理，实行与城镇公共供水管网一体化、专业化运行维护。
政策表述与事项
-/
def check_5dca7e863091_36 : Rule := ⟨"", [.encourage], .none, "将二次供水设施移交城市公共供水单位管理，实行与城镇公共供水管网一体化、专业化运行维护"⟩
theorem rule_5dca7e863091_36 (e : Evidence) (cs : List Claim) :
    review check_5dca7e863091_36 e cs = .matchesText ↔ applies check_5dca7e863091_36 e cs :=
  matches_iff check_5dca7e863091_36 e cs
example : tests check_5dca7e863091_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第八条（节选）　鼓励社会资金进入市容环境卫生领域，逐步实现环境卫生设施建设和专业作业服务的市场化、社会化。
政策表述与事项
-/
def check_bd5b83cfad63_8 : Rule := ⟨"", [.encourage], .none, "社会资金进入市容环境卫生领域，逐步实现环境卫生设施建设和专业作业服务的市场化、社会化"⟩
theorem rule_bd5b83cfad63_8 (e : Evidence) (cs : List Claim) :
    review check_bd5b83cfad63_8 e cs = .matchesText ↔ applies check_bd5b83cfad63_8 e cs :=
  matches_iff check_bd5b83cfad63_8 e cs
example : tests check_bd5b83cfad63_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第三十条（节选）　鼓励行业协会等社会组织、公共场所经营管理单位及其他企业事业单位根据本行业、本单位的特点，制定文明行为公约、守则。
政策表述与事项
-/
def check_4f8c9b50beff_30 : Rule := ⟨"", [.encourage], .none, "行业协会等社会组织、公共场所经营管理单位及其他企业事业单位根据本行业、本单位的特点，制定文明行为公约、守则"⟩
theorem rule_4f8c9b50beff_30 (e : Evidence) (cs : List Claim) :
    review check_4f8c9b50beff_30 e cs = .matchesText ↔ applies check_4f8c9b50beff_30 e cs :=
  matches_iff check_4f8c9b50beff_30 e cs
example : tests check_4f8c9b50beff_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第三十一条（节选）　鼓励在公共交通工具上采取播放音视频、张贴标语等方式，对文明行为规范进行宣传。
政策表述与事项
-/
def check_4f8c9b50beff_31 : Rule := ⟨"", [.encourage], .none, "在公共交通工具上采取播放音视频、张贴标语等方式，对文明行为规范进行宣传"⟩
theorem rule_4f8c9b50beff_31 (e : Evidence) (cs : List Claim) :
    review check_4f8c9b50beff_31 e cs = .matchesText ↔ applies check_4f8c9b50beff_31 e cs :=
  matches_iff check_4f8c9b50beff_31 e cs
example : tests check_4f8c9b50beff_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第二十六条（节选）　鼓励创新投融资机制和运行机制，吸引社会资本参与海绵城市投资、建设和海绵设施运行维护管理。
政策表述与事项
-/
def check_f4b7430b8971_26 : Rule := ⟨"", [.encourage], .none, "创新投融资机制和运行机制，吸引社会资本参与海绵城市投资、建设和海绵设施运行维护管理"⟩
theorem rule_f4b7430b8971_26 (e : Evidence) (cs : List Claim) :
    review check_f4b7430b8971_26 e cs = .matchesText ↔ applies check_f4b7430b8971_26 e cs :=
  matches_iff check_f4b7430b8971_26 e cs
example : tests check_f4b7430b8971_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第七条（节选）　引导热心公益事业、责任心强的业主通过法定程序成为业主代表、业主委员会委员，发挥带头作用，依法履行职责，实现业主自治和小区建设、社区治理的有机统一。
政策表述与事项
-/
def check_6ce3c5d2fad8_7 : Rule := ⟨"", [.guide], .none, "热心公益事业、责任心强的业主通过法定程序成为业主代表、业主委员会委员，发挥带头作用，依法履行职责，实现业主自治和小区建设、社区治理的有机统一"⟩
theorem rule_6ce3c5d2fad8_7 (e : Evidence) (cs : List Claim) :
    review check_6ce3c5d2fad8_7 e cs = .matchesText ↔ applies check_6ce3c5d2fad8_7 e cs :=
  matches_iff check_6ce3c5d2fad8_7 e cs
example : tests check_6ce3c5d2fad8_7 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第二十二条（节选）　鼓励单位和个人通过承包方式在宜林荒山荒地荒滩开展造林绿化，并依法享有林地、林木相关权利。
政策表述与事项
-/
def check_e4e2300e5ea0_22 : Rule := ⟨"", [.encourage], .none, "单位和个人通过承包方式在宜林荒山荒地荒滩开展造林绿化，并依法享有林地、林木相关权利"⟩
theorem rule_e4e2300e5ea0_22 (e : Evidence) (cs : List Claim) :
    review check_e4e2300e5ea0_22 e cs = .matchesText ↔ applies check_e4e2300e5ea0_22 e cs :=
  matches_iff check_e4e2300e5ea0_22 e cs
example : tests check_e4e2300e5ea0_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第八条（节选）　鼓励工会、共青团、妇联、工商联、残联等人民团体发挥自身优势，积极参与网格化服务管理。
政策表述与事项
-/
def check_03d3aea62d63_8 : Rule := ⟨"", [.encourage], .none, "工会、共青团、妇联、工商联、残联等人民团体发挥自身优势，积极参与网格化服务管理"⟩
theorem rule_03d3aea62d63_8 (e : Evidence) (cs : List Claim) :
    review check_03d3aea62d63_8 e cs = .matchesText ↔ applies check_03d3aea62d63_8 e cs :=
  matches_iff check_03d3aea62d63_8 e cs
example : tests check_03d3aea62d63_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
