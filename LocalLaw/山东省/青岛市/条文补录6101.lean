import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第四十九条（节选）　本条例所称用人单位包括：（一）企业、个体经济组织、民办非企业单位；（二）国家机关、事业单位、社会团体；
列举前两项归类核对
-/
def check_fd76a97fb452_49 : Rule :=
  ⟨"本条例所称用人单位包括", .member, "企业、个体经济组织、民办非企业单位", "国家机关、事业单位、社会团体"⟩
theorem rule_fd76a97fb452_49 (e : Evidence) (i : Position) :
    review check_fd76a97fb452_49 e i = .listed ↔
    e.applies check_fd76a97fb452_49 i (words check_fd76a97fb452_49 i) = .yes ∧
    e.fact check_fd76a97fb452_49 i (words check_fd76a97fb452_49 i) = .yes :=
  positive_iff check_fd76a97fb452_49 e i
example : tests check_fd76a97fb452_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第十条（节选）　市和各区综合行政执法部门实施城市管理综合行政执法的范围包括：（一）依据市容环境卫生管理方面法律、法规、规章的规定，查处违反城市市容环境卫生管理规定的行为；（二）依据规划管理方面法律、法规、规章的规定，查处违反城镇规划管理规定的行为；
列举前两项归类核对
-/
def check_606dcbaa7d03_10 : Rule :=
  ⟨"市和各区综合行政执法部门实施城市管理综合行政执法的范围包括", .member, "依据市容环境卫生管理方面法律、法规、规章的规定，查处违反城市市容环境卫生管理规定的行为", "依据规划管理方面法律、法规、规章的规定，查处违反城镇规划管理规定的行为"⟩
theorem rule_606dcbaa7d03_10 (e : Evidence) (i : Position) :
    review check_606dcbaa7d03_10 e i = .listed ↔
    e.applies check_606dcbaa7d03_10 i (words check_606dcbaa7d03_10 i) = .yes ∧
    e.fact check_606dcbaa7d03_10 i (words check_606dcbaa7d03_10 i) = .yes :=
  positive_iff check_606dcbaa7d03_10 e i
example : tests check_606dcbaa7d03_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第八条（节选）　城市风貌的保护内容为体现本市地域特色和历史文化传承，具有生态、景观或者历史、文化、科学、艺术价值的自然风貌和人文风貌，主要包括：（一）由海岸线、海湾、海岛、海滩、礁石、岬角以及山体、河流、湖泊、丘陵地形、湿地、植被等构成的自然风貌；（二）反映本市历史文化传承的城区、街区、镇、村和建筑物、构筑物、街道、院落、名胜古迹等人文风貌。
列举前两项归类核对
-/
def check_f8e0212388ad_8 : Rule :=
  ⟨"城市风貌的保护内容为体现本市地域特色和历史文化传承，具有生态、景观或者历史、文化、科学、艺术价值的自然风貌和人文风貌，主要包括", .member, "由海岸线、海湾、海岛、海滩、礁石、岬角以及山体、河流、湖泊、丘陵地形、湿地、植被等构成的自然风貌", "反映本市历史文化传承的城区、街区、镇、村和建筑物、构筑物、街道、院落、名胜古迹等人文风貌"⟩
theorem rule_f8e0212388ad_8 (e : Evidence) (i : Position) :
    review check_f8e0212388ad_8 e i = .listed ↔
    e.applies check_f8e0212388ad_8 i (words check_f8e0212388ad_8 i) = .yes ∧
    e.fact check_f8e0212388ad_8 i (words check_f8e0212388ad_8 i) = .yes :=
  positive_iff check_f8e0212388ad_8 e i
example : tests check_f8e0212388ad_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第四十四条（节选）　镇人民政府、街道办事处应当按照职责对本辖区生产经营单位安全生产状况进行监督检查，并行使下列职权：（一）进入生产经营单位进行检查，调阅有关资料，向有关单位和人员了解情况；（二）对检查中发现的安全生产违法行为，当场予以纠正或者要求限期改正，采取必要的应急措施，并及时报告负有安全生产监督管理职责的部门；
列举前两项归类核对
-/
def check_95956739203e_44 : Rule :=
  ⟨"镇人民政府、街道办事处应当按照职责对本辖区生产经营单位安全生产状况进行监督检查，并行使下列职权", .member, "进入生产经营单位进行检查，调阅有关资料，向有关单位和人员了解情况", "对检查中发现的安全生产违法行为，当场予以纠正或者要求限期改正，采取必要的应急措施，并及时报告负有安全生产监督管理职责的部门"⟩
theorem rule_95956739203e_44 (e : Evidence) (i : Position) :
    review check_95956739203e_44 e i = .listed ↔
    e.applies check_95956739203e_44 i (words check_95956739203e_44 i) = .yes ∧
    e.fact check_95956739203e_44 i (words check_95956739203e_44 i) = .yes :=
  positive_iff check_95956739203e_44 e i
example : tests check_95956739203e_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第六条（节选）　审计机关对预算执行情况和决算草案以及其他财政收支情况进行审计监督的主要内容包括：（一）预算收支的平衡情况；（二）预算收入依法征缴情况；
列举前两项归类核对
-/
def check_f4da8b1917eb_6 : Rule :=
  ⟨"审计机关对预算执行情况和决算草案以及其他财政收支情况进行审计监督的主要内容包括", .member, "预算收支的平衡情况", "预算收入依法征缴情况"⟩
theorem rule_f4da8b1917eb_6 (e : Evidence) (i : Position) :
    review check_f4da8b1917eb_6 e i = .listed ↔
    e.applies check_f4da8b1917eb_6 i (words check_f4da8b1917eb_6 i) = .yes ∧
    e.fact check_f4da8b1917eb_6 i (words check_f4da8b1917eb_6 i) = .yes :=
  positive_iff check_f4da8b1917eb_6 e i
example : tests check_f4da8b1917eb_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第十四条（节选）　审计机关对属于审计监督范围内的企业进行审计监督的主要内容包括：（一）资产、负债、所有者权益情况；（二）收入、成本、利润以及利润分配情况；
列举前两项归类核对
-/
def check_f4da8b1917eb_14 : Rule :=
  ⟨"审计机关对属于审计监督范围内的企业进行审计监督的主要内容包括", .member, "资产、负债、所有者权益情况", "收入、成本、利润以及利润分配情况"⟩
theorem rule_f4da8b1917eb_14 (e : Evidence) (i : Position) :
    review check_f4da8b1917eb_14 e i = .listed ↔
    e.applies check_f4da8b1917eb_14 i (words check_f4da8b1917eb_14 i) = .yes ∧
    e.fact check_f4da8b1917eb_14 i (words check_f4da8b1917eb_14 i) = .yes :=
  positive_iff check_f4da8b1917eb_14 e i
example : tests check_f4da8b1917eb_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第十五条（节选）　审计机关对属于审计监督范围内的金融机构进行审计监督的主要内容包括：（一）资产、负债、所有者权益情况；（二）损益情况，利润及其分配、使用情况；
列举前两项归类核对
-/
def check_f4da8b1917eb_15 : Rule :=
  ⟨"审计机关对属于审计监督范围内的金融机构进行审计监督的主要内容包括", .member, "资产、负债、所有者权益情况", "损益情况，利润及其分配、使用情况"⟩
theorem rule_f4da8b1917eb_15 (e : Evidence) (i : Position) :
    review check_f4da8b1917eb_15 e i = .listed ↔
    e.applies check_f4da8b1917eb_15 i (words check_f4da8b1917eb_15 i) = .yes ∧
    e.fact check_f4da8b1917eb_15 i (words check_f4da8b1917eb_15 i) = .yes :=
  positive_iff check_f4da8b1917eb_15 e i
example : tests check_f4da8b1917eb_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第十八条（节选）　审计机关对建设项目进行审计监督的主要内容包括：（一）履行基本建设程序情况；（二）项目建设管理制度制定和执行情况；
列举前两项归类核对
-/
def check_f4da8b1917eb_18 : Rule :=
  ⟨"审计机关对建设项目进行审计监督的主要内容包括", .member, "履行基本建设程序情况", "项目建设管理制度制定和执行情况"⟩
theorem rule_f4da8b1917eb_18 (e : Evidence) (i : Position) :
    review check_f4da8b1917eb_18 e i = .listed ↔
    e.applies check_f4da8b1917eb_18 i (words check_f4da8b1917eb_18 i) = .yes ∧
    e.fact check_f4da8b1917eb_18 i (words check_f4da8b1917eb_18 i) = .yes :=
  positive_iff check_f4da8b1917eb_18 e i
example : tests check_f4da8b1917eb_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第二十五条（节选）　审计机关进行经济责任审计的主要内容包括：（一）遵守法律、法规和财经纪律，贯彻执行上级有关经济工作的方针政策和决策部署情况；（二）制定、执行重大经济决策情况和目标责任完成情况；
列举前两项归类核对
-/
def check_f4da8b1917eb_25 : Rule :=
  ⟨"审计机关进行经济责任审计的主要内容包括", .member, "遵守法律、法规和财经纪律，贯彻执行上级有关经济工作的方针政策和决策部署情况", "制定、执行重大经济决策情况和目标责任完成情况"⟩
theorem rule_f4da8b1917eb_25 (e : Evidence) (i : Position) :
    review check_f4da8b1917eb_25 e i = .listed ↔
    e.applies check_f4da8b1917eb_25 i (words check_f4da8b1917eb_25 i) = .yes ∧
    e.fact check_f4da8b1917eb_25 i (words check_f4da8b1917eb_25 i) = .yes :=
  positive_iff check_f4da8b1917eb_25 e i
example : tests check_f4da8b1917eb_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第二十八条（节选）　审计机关进行绩效审计监督的主要内容包括：（一）执行国家有关法律、法规情况；（二）绩效目标设定情况；
列举前两项归类核对
-/
def check_f4da8b1917eb_28 : Rule :=
  ⟨"审计机关进行绩效审计监督的主要内容包括", .member, "执行国家有关法律、法规情况", "绩效目标设定情况"⟩
theorem rule_f4da8b1917eb_28 (e : Evidence) (i : Position) :
    review check_f4da8b1917eb_28 e i = .listed ↔
    e.applies check_f4da8b1917eb_28 i (words check_f4da8b1917eb_28 i) = .yes ∧
    e.fact check_f4da8b1917eb_28 i (words check_f4da8b1917eb_28 i) = .yes :=
  positive_iff check_f4da8b1917eb_28 e i
example : tests check_f4da8b1917eb_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第十七条（节选）　教育督导机构对本级人民政府有关部门和下级人民政府实施的教育督导，包括下列事项：（一）贯彻执行教育法律、法规、规章和国家教育方针政策情况；（二）教育事业优先发展保障、教育相关规划的部署与落实、教育现代化推进情况；
列举前两项归类核对
-/
def check_b1ab4f580d0f_17 : Rule :=
  ⟨"教育督导机构对本级人民政府有关部门和下级人民政府实施的教育督导，包括下列事项", .member, "贯彻执行教育法律、法规、规章和国家教育方针政策情况", "教育事业优先发展保障、教育相关规划的部署与落实、教育现代化推进情况"⟩
theorem rule_b1ab4f580d0f_17 (e : Evidence) (i : Position) :
    review check_b1ab4f580d0f_17 e i = .listed ↔
    e.applies check_b1ab4f580d0f_17 i (words check_b1ab4f580d0f_17 i) = .yes ∧
    e.fact check_b1ab4f580d0f_17 i (words check_b1ab4f580d0f_17 i) = .yes :=
  positive_iff check_b1ab4f580d0f_17 e i
example : tests check_b1ab4f580d0f_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第十八条（节选）　教育督导机构对学校实施的教育督导，包括下列事项：（一）党的建设、共青团建设、少先队建设等工作情况；（二）依法依规办学情况；
列举前两项归类核对
-/
def check_b1ab4f580d0f_18 : Rule :=
  ⟨"教育督导机构对学校实施的教育督导，包括下列事项", .member, "党的建设、共青团建设、少先队建设等工作情况", "依法依规办学情况"⟩
theorem rule_b1ab4f580d0f_18 (e : Evidence) (i : Position) :
    review check_b1ab4f580d0f_18 e i = .listed ↔
    e.applies check_b1ab4f580d0f_18 i (words check_b1ab4f580d0f_18 i) = .yes ∧
    e.fact check_b1ab4f580d0f_18 i (words check_b1ab4f580d0f_18 i) = .yes :=
  positive_iff check_b1ab4f580d0f_18 e i
example : tests check_b1ab4f580d0f_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
