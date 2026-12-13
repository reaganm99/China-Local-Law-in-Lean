import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第二十四条（节选）　省人民政府、省监察委员会、省高级人民法院或者省人民检察院应当在决议规定的期限内，将执行决议的情况向常务委员会报告。
义务履行逐份记录核对
-/
def check_0328901fc30f_24 : Rule :=
  ⟨"省人民政府、省监察委员会、省高级人民法院或者省人民检察院", .duty, "在决议规定的期限内，将执行决议的情况向常务委员会报告"⟩
theorem rule_0328901fc30f_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_0328901fc30f_24 s allSeen xs = positive check_0328901fc30f_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0328901fc30f_24 x) ∧
    (review check_0328901fc30f_24 s allSeen xs = negative check_0328901fc30f_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0328901fc30f_24 xs = .no) :=
  ⟨positive_iff check_0328901fc30f_24 s allSeen xs, negative_iff check_0328901fc30f_24 s allSeen xs⟩
example : tests check_0328901fc30f_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第十三条（节选）　国家机关、企业事业组织应当坚持开展广播体操、班前操、工间操等多种形式的体育活动，举办群众性体育比赛。
义务履行逐份记录核对
-/
def check_3c17d88d1e05_13 : Rule :=
  ⟨"国家机关、企业事业组织", .duty, "坚持开展广播体操、班前操、工间操等多种形式的体育活动，举办群众性体育比赛"⟩
theorem rule_3c17d88d1e05_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_3c17d88d1e05_13 s allSeen xs = positive check_3c17d88d1e05_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3c17d88d1e05_13 x) ∧
    (review check_3c17d88d1e05_13 s allSeen xs = negative check_3c17d88d1e05_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3c17d88d1e05_13 xs = .no) :=
  ⟨positive_iff check_3c17d88d1e05_13 s allSeen xs, negative_iff check_3c17d88d1e05_13 s allSeen xs⟩
example : tests check_3c17d88d1e05_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第三十三条（节选）　供热企业应当承担由其运营管理的相关管线和设施设备的维修、养护、更新责任。
义务履行逐份记录核对
-/
def check_a01acc47c94e_33 : Rule :=
  ⟨"供热企业", .duty, "承担由其运营管理的相关管线和设施设备的维修、养护、更新责任"⟩
theorem rule_a01acc47c94e_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_a01acc47c94e_33 s allSeen xs = positive check_a01acc47c94e_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a01acc47c94e_33 x) ∧
    (review check_a01acc47c94e_33 s allSeen xs = negative check_a01acc47c94e_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a01acc47c94e_33 xs = .no) :=
  ⟨positive_iff check_a01acc47c94e_33 s allSeen xs, negative_iff check_a01acc47c94e_33 s allSeen xs⟩
example : tests check_a01acc47c94e_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第七条（节选）　计划、财政、金融、税收、物资、商业、外贸、人事、物价、技术监督、工商、科技、教育等部门，应在各自职责范围内积极支持农业技术推广工作。
义务履行逐份记录核对
-/
def check_207bebde888f_7 : Rule :=
  ⟨"计划、财政、金融、税收、物资、商业、外贸、人事、物价、技术监督、工商、科技、教育等部门", .duty, "在各自职责范围内积极支持农业技术推广工作"⟩
theorem rule_207bebde888f_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_207bebde888f_7 s allSeen xs = positive check_207bebde888f_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_207bebde888f_7 x) ∧
    (review check_207bebde888f_7 s allSeen xs = negative check_207bebde888f_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_207bebde888f_7 xs = .no) :=
  ⟨positive_iff check_207bebde888f_7 s allSeen xs, negative_iff check_207bebde888f_7 s allSeen xs⟩
example : tests check_207bebde888f_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第二十九条（节选）　财政部门应安排适当周转金给予支持。
义务履行逐份记录核对
-/
def check_207bebde888f_29 : Rule :=
  ⟨"财政部门", .duty, "安排适当周转金给予支持"⟩
theorem rule_207bebde888f_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_207bebde888f_29 s allSeen xs = positive check_207bebde888f_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_207bebde888f_29 x) ∧
    (review check_207bebde888f_29 s allSeen xs = negative check_207bebde888f_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_207bebde888f_29 xs = .no) :=
  ⟨positive_iff check_207bebde888f_29 s allSeen xs, negative_iff check_207bebde888f_29 s allSeen xs⟩
example : tests check_207bebde888f_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第二十四条（节选）　省水行政主管部门、省南水北调工程建设管理机构应当相应调整水量调度方案。
义务履行逐份记录核对
-/
def check_fc34e37477a7_24 : Rule :=
  ⟨"省水行政主管部门、省南水北调工程建设管理机构", .duty, "相应调整水量调度方案"⟩
theorem rule_fc34e37477a7_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_fc34e37477a7_24 s allSeen xs = positive check_fc34e37477a7_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fc34e37477a7_24 x) ∧
    (review check_fc34e37477a7_24 s allSeen xs = negative check_fc34e37477a7_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fc34e37477a7_24 xs = .no) :=
  ⟨positive_iff check_fc34e37477a7_24 s allSeen xs, negative_iff check_fc34e37477a7_24 s allSeen xs⟩
example : tests check_fc34e37477a7_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第十五条（节选）　有关组织和单位可以自行组织编纂本条例第十三条、第十四条规定以外的志书、年鉴或者其他地情文献。
可选行为逐份记录核对
-/
def check_c0ce3d3cc229_15 : Rule :=
  ⟨"有关组织和单位", .permission, "自行组织编纂本条例第十三条、第十四条规定以外的志书、年鉴或者其他地情文献"⟩
theorem rule_c0ce3d3cc229_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_c0ce3d3cc229_15 s allSeen xs = positive check_c0ce3d3cc229_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c0ce3d3cc229_15 x) ∧
    (review check_c0ce3d3cc229_15 s allSeen xs = negative check_c0ce3d3cc229_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c0ce3d3cc229_15 xs = .no) :=
  ⟨positive_iff check_c0ce3d3cc229_15 s allSeen xs, negative_iff check_c0ce3d3cc229_15 s allSeen xs⟩
example : tests check_c0ce3d3cc229_15 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第九条（节选）　开发企业应当根据其资质等级承担相应的开发项目。
义务履行逐份记录核对
-/
def check_3bf4cc48da8f_9 : Rule :=
  ⟨"开发企业", .duty, "根据其资质等级承担相应的开发项目"⟩
theorem rule_3bf4cc48da8f_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_3bf4cc48da8f_9 s allSeen xs = positive check_3bf4cc48da8f_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3bf4cc48da8f_9 x) ∧
    (review check_3bf4cc48da8f_9 s allSeen xs = negative check_3bf4cc48da8f_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3bf4cc48da8f_9 xs = .no) :=
  ⟨positive_iff check_3bf4cc48da8f_9 s allSeen xs, negative_iff check_3bf4cc48da8f_9 s allSeen xs⟩
example : tests check_3bf4cc48da8f_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第四条（节选）　代表应当以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职。
义务履行逐份记录核对
-/
def check_23bea56af515_4 : Rule :=
  ⟨"代表", .duty, "以坚持好、完善好、运行好人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为各级人民代表大会及其常务委员会建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极履职"⟩
theorem rule_23bea56af515_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_23bea56af515_4 s allSeen xs = positive check_23bea56af515_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_23bea56af515_4 x) ∧
    (review check_23bea56af515_4 s allSeen xs = negative check_23bea56af515_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_23bea56af515_4 xs = .no) :=
  ⟨positive_iff check_23bea56af515_4 s allSeen xs, negative_iff check_23bea56af515_4 s allSeen xs⟩
example : tests check_23bea56af515_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第四十二条（节选）　县（市、区）人民政府或者街道办事处、乡镇人民政府应当为居民委员会成员以及其他社区工作者提供常态化培训，帮助其提升政治素质、法治意识、政策水平和服务能力。
义务履行逐份记录核对
-/
def check_4af06e34dada_42 : Rule :=
  ⟨"县（市、区）人民政府或者街道办事处、乡镇人民政府", .duty, "为居民委员会成员以及其他社区工作者提供常态化培训，帮助其提升政治素质、法治意识、政策水平和服务能力"⟩
theorem rule_4af06e34dada_42 (s allSeen : Fact) (xs : List Entry) :
    (review check_4af06e34dada_42 s allSeen xs = positive check_4af06e34dada_42.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4af06e34dada_42 x) ∧
    (review check_4af06e34dada_42 s allSeen xs = negative check_4af06e34dada_42.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4af06e34dada_42 xs = .no) :=
  ⟨positive_iff check_4af06e34dada_42 s allSeen xs, negative_iff check_4af06e34dada_42 s allSeen xs⟩
example : tests check_4af06e34dada_42 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第二条（节选）　本省行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位）和工会，应当遵守本办法。
义务履行逐份记录核对
-/
def check_b99f33e7e036_2 : Rule :=
  ⟨"本省行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位）和工会", .duty, "遵守本办法"⟩
theorem rule_b99f33e7e036_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_b99f33e7e036_2 s allSeen xs = positive check_b99f33e7e036_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b99f33e7e036_2 x) ∧
    (review check_b99f33e7e036_2 s allSeen xs = negative check_b99f33e7e036_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b99f33e7e036_2 xs = .no) :=
  ⟨positive_iff check_b99f33e7e036_2 s allSeen xs, negative_iff check_b99f33e7e036_2 s allSeen xs⟩
example : tests check_b99f33e7e036_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第十条（节选）　国家机关、社会团体、企业事业组织、村（居）民委员会，应当动员和组织本单位或者本居住区的适龄公民（含外来暂住人员）参加献血。
义务履行逐份记录核对
-/
def check_0a7041358959_10 : Rule :=
  ⟨"国家机关、社会团体、企业事业组织、村（居）民委员会", .duty, "动员和组织本单位或者本居住区的适龄公民（含外来暂住人员）参加献血"⟩
theorem rule_0a7041358959_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_0a7041358959_10 s allSeen xs = positive check_0a7041358959_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0a7041358959_10 x) ∧
    (review check_0a7041358959_10 s allSeen xs = negative check_0a7041358959_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0a7041358959_10 xs = .no) :=
  ⟨positive_iff check_0a7041358959_10 s allSeen xs, negative_iff check_0a7041358959_10 s allSeen xs⟩
example : tests check_0a7041358959_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第二十六条（节选）　儿童福利机构、未成年人救助保护机构应当对本机构安排的寄养家庭、接受救助保护的未成年人的父母或者其他监护人提供家庭教育指导。
义务履行逐份记录核对
-/
def check_472da91e071c_26 : Rule :=
  ⟨"儿童福利机构、未成年人救助保护机构", .duty, "对本机构安排的寄养家庭、接受救助保护的未成年人的父母或者其他监护人提供家庭教育指导"⟩
theorem rule_472da91e071c_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_472da91e071c_26 s allSeen xs = positive check_472da91e071c_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_472da91e071c_26 x) ∧
    (review check_472da91e071c_26 s allSeen xs = negative check_472da91e071c_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_472da91e071c_26 xs = .no) :=
  ⟨positive_iff check_472da91e071c_26 s allSeen xs, negative_iff check_472da91e071c_26 s allSeen xs⟩
example : tests check_472da91e071c_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第三十八条（节选）　婴幼儿照护服务机构、早期教育服务机构应当为未成年人的父母或者其他监护人提供科学养育指导等家庭教育指导服务。
义务履行逐份记录核对
-/
def check_472da91e071c_38 : Rule :=
  ⟨"婴幼儿照护服务机构、早期教育服务机构", .duty, "为未成年人的父母或者其他监护人提供科学养育指导等家庭教育指导服务"⟩
theorem rule_472da91e071c_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_472da91e071c_38 s allSeen xs = positive check_472da91e071c_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_472da91e071c_38 x) ∧
    (review check_472da91e071c_38 s allSeen xs = negative check_472da91e071c_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_472da91e071c_38 xs = .no) :=
  ⟨positive_iff check_472da91e071c_38 s allSeen xs, negative_iff check_472da91e071c_38 s allSeen xs⟩
example : tests check_472da91e071c_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第二十七条（节选）　建设单位与建设工程勘察、设计项目承包企业，应当参照国家和省推荐的合同示范文本，签订建设工程勘察、设计合同。
义务履行逐份记录核对
-/
def check_a1f0a083c243_27 : Rule :=
  ⟨"建设单位与建设工程勘察、设计项目承包企业", .duty, "参照国家和省推荐的合同示范文本，签订建设工程勘察、设计合同"⟩
theorem rule_a1f0a083c243_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_a1f0a083c243_27 s allSeen xs = positive check_a1f0a083c243_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a1f0a083c243_27 x) ∧
    (review check_a1f0a083c243_27 s allSeen xs = negative check_a1f0a083c243_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a1f0a083c243_27 xs = .no) :=
  ⟨positive_iff check_a1f0a083c243_27 s allSeen xs, negative_iff check_a1f0a083c243_27 s allSeen xs⟩
example : tests check_a1f0a083c243_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第十九条（节选）　技术合同认定登记机构不得从事或者参与技术交易活动。
禁止行为逐份记录核对
-/
def check_65ecae6791f3_19 : Rule :=
  ⟨"技术合同认定登记机构", .ban, "从事或者参与技术交易活动"⟩
theorem rule_65ecae6791f3_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_65ecae6791f3_19 s allSeen xs = positive check_65ecae6791f3_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_65ecae6791f3_19 x) ∧
    (review check_65ecae6791f3_19 s allSeen xs = negative check_65ecae6791f3_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_65ecae6791f3_19 xs = .no) :=
  ⟨positive_iff check_65ecae6791f3_19 s allSeen xs, negative_iff check_65ecae6791f3_19 s allSeen xs⟩
example : tests check_65ecae6791f3_19 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第二十五条（节选）　县级以上人民政府发展改革、科学技术、工业和信息化、数据管理等部门应当引导和激励企业、高等学校和科研机构等开发通用知识语料和特定语料资源，服务算法设计、模型开发训练、产品验证、场景应用等需求；
义务履行逐份记录核对
-/
def check_81e5af9cff7a_25 : Rule :=
  ⟨"县级以上人民政府发展改革、科学技术、工业和信息化、数据管理等部门", .duty, "引导和激励企业、高等学校和科研机构等开发通用知识语料和特定语料资源，服务算法设计、模型开发训练、产品验证、场景应用等需求"⟩
theorem rule_81e5af9cff7a_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_81e5af9cff7a_25 s allSeen xs = positive check_81e5af9cff7a_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_81e5af9cff7a_25 x) ∧
    (review check_81e5af9cff7a_25 s allSeen xs = negative check_81e5af9cff7a_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_81e5af9cff7a_25 xs = .no) :=
  ⟨positive_iff check_81e5af9cff7a_25 s allSeen xs, negative_iff check_81e5af9cff7a_25 s allSeen xs⟩
example : tests check_81e5af9cff7a_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第二十三条（节选）　省人民政府质量技术监督部门、旅游主管部门应当在服务质量、服务程序、设施设备、生态环保等方面制定标准，推动旅游经营者按照标准提高服务质量。
义务履行逐份记录核对
-/
def check_09bd5585ebde_23 : Rule :=
  ⟨"省人民政府质量技术监督部门、旅游主管部门", .duty, "在服务质量、服务程序、设施设备、生态环保等方面制定标准，推动旅游经营者按照标准提高服务质量"⟩
theorem rule_09bd5585ebde_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_09bd5585ebde_23 s allSeen xs = positive check_09bd5585ebde_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_09bd5585ebde_23 x) ∧
    (review check_09bd5585ebde_23 s allSeen xs = negative check_09bd5585ebde_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_09bd5585ebde_23 xs = .no) :=
  ⟨positive_iff check_09bd5585ebde_23 s allSeen xs, negative_iff check_09bd5585ebde_23 s allSeen xs⟩
example : tests check_09bd5585ebde_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第七条（节选）　无线电管理机构和有关部门应当加强无线电知识的宣传普及，增强公众依法使用无线电频谱资源和保护无线电电磁环境的意识。
义务履行逐份记录核对
-/
def check_64bbfdf49564_7 : Rule :=
  ⟨"无线电管理机构和有关部门", .duty, "加强无线电知识的宣传普及，增强公众依法使用无线电频谱资源和保护无线电电磁环境的意识"⟩
theorem rule_64bbfdf49564_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_64bbfdf49564_7 s allSeen xs = positive check_64bbfdf49564_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_64bbfdf49564_7 x) ∧
    (review check_64bbfdf49564_7 s allSeen xs = negative check_64bbfdf49564_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_64bbfdf49564_7 xs = .no) :=
  ⟨positive_iff check_64bbfdf49564_7 s allSeen xs, negative_iff check_64bbfdf49564_7 s allSeen xs⟩
example : tests check_64bbfdf49564_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、红十字会等群团组织应当发挥各自优势，依法做好残疾预防和残疾人康复相关工作。
义务履行逐份记录核对
-/
def check_3fb46c567450_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、红十字会等群团组织", .duty, "发挥各自优势，依法做好残疾预防和残疾人康复相关工作"⟩
theorem rule_3fb46c567450_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_3fb46c567450_6 s allSeen xs = positive check_3fb46c567450_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3fb46c567450_6 x) ∧
    (review check_3fb46c567450_6 s allSeen xs = negative check_3fb46c567450_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3fb46c567450_6 xs = .no) :=
  ⟨positive_iff check_3fb46c567450_6 s allSeen xs, negative_iff check_3fb46c567450_6 s allSeen xs⟩
example : tests check_3fb46c567450_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第八条（节选）　工会应当发挥在企业民主管理中的作用，推动完善企业工资集体协商制度，促进构建和谐劳动关系。
义务履行逐份记录核对
-/
def check_84990a8038d7_8 : Rule :=
  ⟨"工会", .duty, "发挥在企业民主管理中的作用，推动完善企业工资集体协商制度，促进构建和谐劳动关系"⟩
theorem rule_84990a8038d7_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_84990a8038d7_8 s allSeen xs = positive check_84990a8038d7_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_84990a8038d7_8 x) ∧
    (review check_84990a8038d7_8 s allSeen xs = negative check_84990a8038d7_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_84990a8038d7_8 xs = .no) :=
  ⟨positive_iff check_84990a8038d7_8 s allSeen xs, negative_iff check_84990a8038d7_8 s allSeen xs⟩
example : tests check_84990a8038d7_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第六条（节选）　省、设区的市和县（市）人民政府海洋行政主管部门应当会同有关部门，依据上一级海洋功能区划，编制本行政区毗邻海域的海洋功能区划。
义务履行逐份记录核对
-/
def check_26f07fd0c6c7_6 : Rule :=
  ⟨"省、设区的市和县（市）人民政府海洋行政主管部门", .duty, "会同有关部门，依据上一级海洋功能区划，编制本行政区毗邻海域的海洋功能区划"⟩
theorem rule_26f07fd0c6c7_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_26f07fd0c6c7_6 s allSeen xs = positive check_26f07fd0c6c7_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_26f07fd0c6c7_6 x) ∧
    (review check_26f07fd0c6c7_6 s allSeen xs = negative check_26f07fd0c6c7_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_26f07fd0c6c7_6 xs = .no) :=
  ⟨positive_iff check_26f07fd0c6c7_6 s allSeen xs, negative_iff check_26f07fd0c6c7_6 s allSeen xs⟩
example : tests check_26f07fd0c6c7_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第十八条（节选）　省政府应当按照本条例第十五条规定的内容报告预算执行情况。
义务履行逐份记录核对
-/
def check_effea198ecce_18 : Rule :=
  ⟨"省政府", .duty, "按照本条例第十五条规定的内容报告预算执行情况"⟩
theorem rule_effea198ecce_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_effea198ecce_18 s allSeen xs = positive check_effea198ecce_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_effea198ecce_18 x) ∧
    (review check_effea198ecce_18 s allSeen xs = negative check_effea198ecce_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_effea198ecce_18 xs = .no) :=
  ⟨positive_iff check_effea198ecce_18 s allSeen xs, negative_iff check_effea198ecce_18 s allSeen xs⟩
example : tests check_effea198ecce_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第三十七条（节选）　省和设区的市公共信用信息机构应当向信用主体提供自身社会信用信息免费查询服务。
义务履行逐份记录核对
-/
def check_f9a29fdd18d4_37 : Rule :=
  ⟨"省和设区的市公共信用信息机构", .duty, "向信用主体提供自身社会信用信息免费查询服务"⟩
theorem rule_f9a29fdd18d4_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_f9a29fdd18d4_37 s allSeen xs = positive check_f9a29fdd18d4_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f9a29fdd18d4_37 x) ∧
    (review check_f9a29fdd18d4_37 s allSeen xs = negative check_f9a29fdd18d4_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f9a29fdd18d4_37 xs = .no) :=
  ⟨positive_iff check_f9a29fdd18d4_37 s allSeen xs, negative_iff check_f9a29fdd18d4_37 s allSeen xs⟩
example : tests check_f9a29fdd18d4_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第二十九条（节选）　各级人民政府应当鼓励和扶持社会科学普及产业发展；
义务履行逐份记录核对
-/
def check_43925676c8d7_29 : Rule :=
  ⟨"各级人民政府", .duty, "鼓励和扶持社会科学普及产业发展"⟩
theorem rule_43925676c8d7_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_43925676c8d7_29 s allSeen xs = positive check_43925676c8d7_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_43925676c8d7_29 x) ∧
    (review check_43925676c8d7_29 s allSeen xs = negative check_43925676c8d7_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_43925676c8d7_29 xs = .no) :=
  ⟨positive_iff check_43925676c8d7_29 s allSeen xs, negative_iff check_43925676c8d7_29 s allSeen xs⟩
example : tests check_43925676c8d7_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第五十条（节选）　省人民政府农业农村、林业主管部门应当在统一的政府信息发布平台上发布种业发展规划、扶持政策、品种审定、登记与备案、生产经营许可、技术推广、监督管理等信息。
义务履行逐份记录核对
-/
def check_d9e5e12fe0d8_50 : Rule :=
  ⟨"省人民政府农业农村、林业主管部门", .duty, "在统一的政府信息发布平台上发布种业发展规划、扶持政策、品种审定、登记与备案、生产经营许可、技术推广、监督管理等信息"⟩
theorem rule_d9e5e12fe0d8_50 (s allSeen : Fact) (xs : List Entry) :
    (review check_d9e5e12fe0d8_50 s allSeen xs = positive check_d9e5e12fe0d8_50.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d9e5e12fe0d8_50 x) ∧
    (review check_d9e5e12fe0d8_50 s allSeen xs = negative check_d9e5e12fe0d8_50.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d9e5e12fe0d8_50 xs = .no) :=
  ⟨positive_iff check_d9e5e12fe0d8_50 s allSeen xs, negative_iff check_d9e5e12fe0d8_50 s allSeen xs⟩
example : tests check_d9e5e12fe0d8_50 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第九条（节选）　团体会员单位应当有专人负责红十字会工作。
义务履行逐份记录核对
-/
def check_4a2b9f1a077d_9 : Rule :=
  ⟨"团体会员单位", .duty, "有专人负责红十字会工作"⟩
theorem rule_4a2b9f1a077d_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_4a2b9f1a077d_9 s allSeen xs = positive check_4a2b9f1a077d_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4a2b9f1a077d_9 x) ∧
    (review check_4a2b9f1a077d_9 s allSeen xs = negative check_4a2b9f1a077d_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4a2b9f1a077d_9 xs = .no) :=
  ⟨positive_iff check_4a2b9f1a077d_9 s allSeen xs, negative_iff check_4a2b9f1a077d_9 s allSeen xs⟩
example : tests check_4a2b9f1a077d_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第五条（节选）　县级人民政府统计机构应设专职统计检查员；
义务履行逐份记录核对
-/
def check_4a8782d81a4a_5 : Rule :=
  ⟨"县级人民政府统计机构", .duty, "设专职统计检查员"⟩
theorem rule_4a8782d81a4a_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_4a8782d81a4a_5 s allSeen xs = positive check_4a8782d81a4a_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4a8782d81a4a_5 x) ∧
    (review check_4a8782d81a4a_5 s allSeen xs = negative check_4a8782d81a4a_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4a8782d81a4a_5 xs = .no) :=
  ⟨positive_iff check_4a8782d81a4a_5 s allSeen xs, negative_iff check_4a8782d81a4a_5 s allSeen xs⟩
example : tests check_4a8782d81a4a_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第四十七条（节选）　省人民政府发展改革、大数据等部门和金融监督管理部门应当提升绿色金融服务数字化水平，通过省一体化大数据平台等渠道采集、整合绿色金融相关信息，为金融机构开展绿色金融和转型金融服务提供支撑。
义务履行逐份记录核对
-/
def check_74e2876335f4_47 : Rule :=
  ⟨"省人民政府发展改革、大数据等部门和金融监督管理部门", .duty, "提升绿色金融服务数字化水平，通过省一体化大数据平台等渠道采集、整合绿色金融相关信息，为金融机构开展绿色金融和转型金融服务提供支撑"⟩
theorem rule_74e2876335f4_47 (s allSeen : Fact) (xs : List Entry) :
    (review check_74e2876335f4_47 s allSeen xs = positive check_74e2876335f4_47.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_74e2876335f4_47 x) ∧
    (review check_74e2876335f4_47 s allSeen xs = negative check_74e2876335f4_47.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_74e2876335f4_47 xs = .no) :=
  ⟨positive_iff check_74e2876335f4_47 s allSeen xs, negative_iff check_74e2876335f4_47 s allSeen xs⟩
example : tests check_74e2876335f4_47 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第四十一条（节选）　高等学校、中等职业学校和职业培训机构应当积极创造条件，设置与养老服务、养老产业等相关的专业或者培训项目，培养养老服务与管理专业人才。
义务履行逐份记录核对
-/
def check_e3e16226b9ab_41 : Rule :=
  ⟨"高等学校、中等职业学校和职业培训机构", .duty, "积极创造条件，设置与养老服务、养老产业等相关的专业或者培训项目，培养养老服务与管理专业人才"⟩
theorem rule_e3e16226b9ab_41 (s allSeen : Fact) (xs : List Entry) :
    (review check_e3e16226b9ab_41 s allSeen xs = positive check_e3e16226b9ab_41.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e3e16226b9ab_41 x) ∧
    (review check_e3e16226b9ab_41 s allSeen xs = negative check_e3e16226b9ab_41.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e3e16226b9ab_41 xs = .no) :=
  ⟨positive_iff check_e3e16226b9ab_41 s allSeen xs, negative_iff check_e3e16226b9ab_41 s allSeen xs⟩
example : tests check_e3e16226b9ab_41 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第十九条（节选）　城市人民政府应当在财政政策、资金安排、城市规划、用地保障、设施建设、交通管理等方面支持城市公共交通优先发展，确保城市公共交通在城市交通中的主导地位，鼓励社会公众选择城市公共交通出行。
义务履行逐份记录核对
-/
def check_9086c9792e3b_19 : Rule :=
  ⟨"城市人民政府", .duty, "在财政政策、资金安排、城市规划、用地保障、设施建设、交通管理等方面支持城市公共交通优先发展，确保城市公共交通在城市交通中的主导地位，鼓励社会公众选择城市公共交通出行"⟩
theorem rule_9086c9792e3b_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_9086c9792e3b_19 s allSeen xs = positive check_9086c9792e3b_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9086c9792e3b_19 x) ∧
    (review check_9086c9792e3b_19 s allSeen xs = negative check_9086c9792e3b_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9086c9792e3b_19 xs = .no) :=
  ⟨positive_iff check_9086c9792e3b_19 s allSeen xs, negative_iff check_9086c9792e3b_19 s allSeen xs⟩
example : tests check_9086c9792e3b_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第三十三条（节选）　黄河流域县级以上人民政府应当根据本行政区域取用水总量控制指标，统筹考虑经济社会发展用水需求、节水标准和产业政策，制定本行政区域农业、工业、生活以及河道外生态等用水量控制指标。
义务履行逐份记录核对
-/
def check_74cfe4940d55_33 : Rule :=
  ⟨"黄河流域县级以上人民政府", .duty, "根据本行政区域取用水总量控制指标，统筹考虑经济社会发展用水需求、节水标准和产业政策，制定本行政区域农业、工业、生活以及河道外生态等用水量控制指标"⟩
theorem rule_74cfe4940d55_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_74cfe4940d55_33 s allSeen xs = positive check_74cfe4940d55_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_74cfe4940d55_33 x) ∧
    (review check_74cfe4940d55_33 s allSeen xs = negative check_74cfe4940d55_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_74cfe4940d55_33 xs = .no) :=
  ⟨positive_iff check_74cfe4940d55_33 s allSeen xs, negative_iff check_74cfe4940d55_33 s allSeen xs⟩
example : tests check_74cfe4940d55_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第十九条（节选）　齐长城所在地的县（市、区）人民政府及其文物主管部门应当对本行政区域内易受人为、自然因素干扰破坏的齐长城点段，设置必要的保护设施。
义务履行逐份记录核对
-/
def check_9b110b0239be_19 : Rule :=
  ⟨"齐长城所在地的县（市、区）人民政府及其文物主管部门", .duty, "对本行政区域内易受人为、自然因素干扰破坏的齐长城点段，设置必要的保护设施"⟩
theorem rule_9b110b0239be_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_9b110b0239be_19 s allSeen xs = positive check_9b110b0239be_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9b110b0239be_19 x) ∧
    (review check_9b110b0239be_19 s allSeen xs = negative check_9b110b0239be_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9b110b0239be_19 xs = .no) :=
  ⟨positive_iff check_9b110b0239be_19 s allSeen xs, negative_iff check_9b110b0239be_19 s allSeen xs⟩
example : tests check_9b110b0239be_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
