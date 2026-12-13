import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第五条（节选）　市、县（市）人民政府应将校园校舍建设纳入城市和农村建设发展总体规划，编制本区域内的学校布局规划。
义务履行逐份记录核对
-/
def check_ee55bc2ed5d7_5 : Rule :=
  ⟨"市、县（市）人民政府", .duty, "将校园校舍建设纳入城市和农村建设发展总体规划，编制本区域内的学校布局规划"⟩
theorem rule_ee55bc2ed5d7_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_ee55bc2ed5d7_5 s allSeen xs = positive check_ee55bc2ed5d7_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ee55bc2ed5d7_5 x) ∧
    (review check_ee55bc2ed5d7_5 s allSeen xs = negative check_ee55bc2ed5d7_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ee55bc2ed5d7_5 xs = .no) :=
  ⟨positive_iff check_ee55bc2ed5d7_5 s allSeen xs, negative_iff check_ee55bc2ed5d7_5 s allSeen xs⟩
example : tests check_ee55bc2ed5d7_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第八条（节选）　规划部门应根据学校布局规划，按国家和省制定的校园、校舍建设标准，留足学校用地。
义务履行逐份记录核对
-/
def check_ee55bc2ed5d7_8 : Rule :=
  ⟨"规划部门", .duty, "根据学校布局规划，按国家和省制定的校园、校舍建设标准，留足学校用地"⟩
theorem rule_ee55bc2ed5d7_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_ee55bc2ed5d7_8 s allSeen xs = positive check_ee55bc2ed5d7_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ee55bc2ed5d7_8 x) ∧
    (review check_ee55bc2ed5d7_8 s allSeen xs = negative check_ee55bc2ed5d7_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ee55bc2ed5d7_8 xs = .no) :=
  ⟨positive_iff check_ee55bc2ed5d7_8 s allSeen xs, negative_iff check_ee55bc2ed5d7_8 s allSeen xs⟩
example : tests check_ee55bc2ed5d7_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第十四条（节选）　学校应根据有关规定，办理学校土地使用证和校舍房证；
义务履行逐份记录核对
-/
def check_ee55bc2ed5d7_14 : Rule :=
  ⟨"学校", .duty, "根据有关规定，办理学校土地使用证和校舍房证"⟩
theorem rule_ee55bc2ed5d7_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_ee55bc2ed5d7_14 s allSeen xs = positive check_ee55bc2ed5d7_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ee55bc2ed5d7_14 x) ∧
    (review check_ee55bc2ed5d7_14 s allSeen xs = negative check_ee55bc2ed5d7_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ee55bc2ed5d7_14 xs = .no) :=
  ⟨positive_iff check_ee55bc2ed5d7_14 s allSeen xs, negative_iff check_ee55bc2ed5d7_14 s allSeen xs⟩
example : tests check_ee55bc2ed5d7_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第十五条（节选）　学校应定期对校舍及附属设施进行检查维修，保持其完好。
义务履行逐份记录核对
-/
def check_ee55bc2ed5d7_15 : Rule :=
  ⟨"学校", .duty, "定期对校舍及附属设施进行检查维修，保持其完好"⟩
theorem rule_ee55bc2ed5d7_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_ee55bc2ed5d7_15 s allSeen xs = positive check_ee55bc2ed5d7_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ee55bc2ed5d7_15 x) ∧
    (review check_ee55bc2ed5d7_15 s allSeen xs = negative check_ee55bc2ed5d7_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ee55bc2ed5d7_15 xs = .no) :=
  ⟨positive_iff check_ee55bc2ed5d7_15 s allSeen xs, negative_iff check_ee55bc2ed5d7_15 s allSeen xs⟩
example : tests check_ee55bc2ed5d7_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第二十七条（节选）　市人民政府应在市人民代表大会会议举行前向市人民代表大会常务委员会提交国民经济和社会发展计划草案及其报告、全市和市级预算草案及其报告。
义务履行逐份记录核对
-/
def check_f5f90def05f0_27 : Rule :=
  ⟨"市人民政府", .duty, "在市人民代表大会会议举行前向市人民代表大会常务委员会提交国民经济和社会发展计划草案及其报告、全市和市级预算草案及其报告"⟩
theorem rule_f5f90def05f0_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_f5f90def05f0_27 s allSeen xs = positive check_f5f90def05f0_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f5f90def05f0_27 x) ∧
    (review check_f5f90def05f0_27 s allSeen xs = negative check_f5f90def05f0_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f5f90def05f0_27 xs = .no) :=
  ⟨positive_iff check_f5f90def05f0_27 s allSeen xs, negative_iff check_f5f90def05f0_27 s allSeen xs⟩
example : tests check_f5f90def05f0_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9
原文节选
第十三条（节选）　业主大会可以选举产生业主监督委员会，代表业主监督业主委员会工作。
可选行为逐份记录核对
-/
def check_8b1d0031dabf_13 : Rule :=
  ⟨"业主大会", .permission, "选举产生业主监督委员会，代表业主监督业主委员会工作"⟩
theorem rule_8b1d0031dabf_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_8b1d0031dabf_13 s allSeen xs = positive check_8b1d0031dabf_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8b1d0031dabf_13 x) ∧
    (review check_8b1d0031dabf_13 s allSeen xs = negative check_8b1d0031dabf_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8b1d0031dabf_13 xs = .no) :=
  ⟨positive_iff check_8b1d0031dabf_13 s allSeen xs, negative_iff check_8b1d0031dabf_13 s allSeen xs⟩
example : tests check_8b1d0031dabf_13 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第七条（节选）　市交通行政管理部门、客运出租汽车管理机构及工作人员应当依法管理，秉公办事，依法维护经营者、乘客、用户和从业人员的合法权益。
义务履行逐份记录核对
-/
def check_0c7313950453_7 : Rule :=
  ⟨"市交通行政管理部门、客运出租汽车管理机构及工作人员", .duty, "依法管理，秉公办事，依法维护经营者、乘客、用户和从业人员的合法权益"⟩
theorem rule_0c7313950453_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_0c7313950453_7 s allSeen xs = positive check_0c7313950453_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0c7313950453_7 x) ∧
    (review check_0c7313950453_7 s allSeen xs = negative check_0c7313950453_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0c7313950453_7 xs = .no) :=
  ⟨positive_iff check_0c7313950453_7 s allSeen xs, negative_iff check_0c7313950453_7 s allSeen xs⟩
example : tests check_0c7313950453_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第十条（节选）　交通、铁路等部门应当创造条件，开设直通重点旅游景区、景点的旅游专线班车或者列车。
义务履行逐份记录核对
-/
def check_ef06595ad1cd_10 : Rule :=
  ⟨"交通、铁路等部门", .duty, "创造条件，开设直通重点旅游景区、景点的旅游专线班车或者列车"⟩
theorem rule_ef06595ad1cd_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_ef06595ad1cd_10 s allSeen xs = positive check_ef06595ad1cd_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ef06595ad1cd_10 x) ∧
    (review check_ef06595ad1cd_10 s allSeen xs = negative check_ef06595ad1cd_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ef06595ad1cd_10 xs = .no) :=
  ⟨positive_iff check_ef06595ad1cd_10 s allSeen xs, negative_iff check_ef06595ad1cd_10 s allSeen xs⟩
example : tests check_ef06595ad1cd_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市烟草专卖管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a
原文节选
第十三条（节选）　市、县（市）烟草专卖行政主管部门应加强烟草专卖市场的监督检查。
义务履行逐份记录核对
-/
def check_6625d9a90b9b_13 : Rule :=
  ⟨"市、县（市）烟草专卖行政主管部门", .duty, "加强烟草专卖市场的监督检查"⟩
theorem rule_6625d9a90b9b_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_6625d9a90b9b_13 s allSeen xs = positive check_6625d9a90b9b_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6625d9a90b9b_13 x) ∧
    (review check_6625d9a90b9b_13 s allSeen xs = negative check_6625d9a90b9b_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6625d9a90b9b_13 xs = .no) :=
  ⟨positive_iff check_6625d9a90b9b_13 s allSeen xs, negative_iff check_6625d9a90b9b_13 s allSeen xs⟩
example : tests check_6625d9a90b9b_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第二十条（节选）　机关和企业、事业单位应当为科协及所属科学技术团体开展的社会公益性活动和科学技术的宣传普及活动提供便利条件。
义务履行逐份记录核对
-/
def check_5f03ad9ae78d_20 : Rule :=
  ⟨"机关和企业、事业单位", .duty, "为科协及所属科学技术团体开展的社会公益性活动和科学技术的宣传普及活动提供便利条件"⟩
theorem rule_5f03ad9ae78d_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_5f03ad9ae78d_20 s allSeen xs = positive check_5f03ad9ae78d_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5f03ad9ae78d_20 x) ∧
    (review check_5f03ad9ae78d_20 s allSeen xs = negative check_5f03ad9ae78d_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5f03ad9ae78d_20 xs = .no) :=
  ⟨positive_iff check_5f03ad9ae78d_20 s allSeen xs, negative_iff check_5f03ad9ae78d_20 s allSeen xs⟩
example : tests check_5f03ad9ae78d_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第四条（节选）　各级人民政府应把绿化建设纳入国民经济和社会发展计划。
义务履行逐份记录核对
-/
def check_97a3e3e7b107_4 : Rule :=
  ⟨"各级人民政府", .duty, "把绿化建设纳入国民经济和社会发展计划"⟩
theorem rule_97a3e3e7b107_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_97a3e3e7b107_4 s allSeen xs = positive check_97a3e3e7b107_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_97a3e3e7b107_4 x) ∧
    (review check_97a3e3e7b107_4 s allSeen xs = negative check_97a3e3e7b107_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_97a3e3e7b107_4 xs = .no) :=
  ⟨positive_iff check_97a3e3e7b107_4 s allSeen xs, negative_iff check_97a3e3e7b107_4 s allSeen xs⟩
example : tests check_97a3e3e7b107_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第七条（节选）　各新闻单位应加强绿化宣传工作，提高全民绿化意识。
义务履行逐份记录核对
-/
def check_97a3e3e7b107_7 : Rule :=
  ⟨"各新闻单位", .duty, "加强绿化宣传工作，提高全民绿化意识"⟩
theorem rule_97a3e3e7b107_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_97a3e3e7b107_7 s allSeen xs = positive check_97a3e3e7b107_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_97a3e3e7b107_7 x) ∧
    (review check_97a3e3e7b107_7 s allSeen xs = negative check_97a3e3e7b107_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_97a3e3e7b107_7 xs = .no) :=
  ⟨positive_iff check_97a3e3e7b107_7 s allSeen xs, negative_iff check_97a3e3e7b107_7 s allSeen xs⟩
example : tests check_97a3e3e7b107_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第二十条（节选）　县级以上绿化委员会办公室应在3月12日前向植树单位下达义务植树通知单，确定履行义务地点、任务及质量要求。
义务履行逐份记录核对
-/
def check_97a3e3e7b107_20 : Rule :=
  ⟨"县级以上绿化委员会办公室", .duty, "在3月12日前向植树单位下达义务植树通知单，确定履行义务地点、任务及质量要求"⟩
theorem rule_97a3e3e7b107_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_97a3e3e7b107_20 s allSeen xs = positive check_97a3e3e7b107_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_97a3e3e7b107_20 x) ∧
    (review check_97a3e3e7b107_20 s allSeen xs = negative check_97a3e3e7b107_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_97a3e3e7b107_20 xs = .no) :=
  ⟨positive_iff check_97a3e3e7b107_20 s allSeen xs, negative_iff check_97a3e3e7b107_20 s allSeen xs⟩
example : tests check_97a3e3e7b107_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第二十九条（节选）　建设施工单位，应采取妥善措施保护现场绿地、树木和绿化设施。
义务履行逐份记录核对
-/
def check_97a3e3e7b107_29 : Rule :=
  ⟨"建设施工单位", .duty, "采取妥善措施保护现场绿地、树木和绿化设施"⟩
theorem rule_97a3e3e7b107_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_97a3e3e7b107_29 s allSeen xs = positive check_97a3e3e7b107_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_97a3e3e7b107_29 x) ∧
    (review check_97a3e3e7b107_29 s allSeen xs = negative check_97a3e3e7b107_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_97a3e3e7b107_29 xs = .no) :=
  ⟨positive_iff check_97a3e3e7b107_29 s allSeen xs, negative_iff check_97a3e3e7b107_29 s allSeen xs⟩
example : tests check_97a3e3e7b107_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第三条（节选）　各级人民政府应加强对防汛抗洪工作的统一领导。
义务履行逐份记录核对
-/
def check_79a6d7b4b86b_3 : Rule :=
  ⟨"各级人民政府", .duty, "加强对防汛抗洪工作的统一领导"⟩
theorem rule_79a6d7b4b86b_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_79a6d7b4b86b_3 s allSeen xs = positive check_79a6d7b4b86b_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_79a6d7b4b86b_3 x) ∧
    (review check_79a6d7b4b86b_3 s allSeen xs = negative check_79a6d7b4b86b_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_79a6d7b4b86b_3 xs = .no) :=
  ⟨positive_iff check_79a6d7b4b86b_3 s allSeen xs, negative_iff check_79a6d7b4b86b_3 s allSeen xs⟩
example : tests check_79a6d7b4b86b_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第七条（节选）　水库、闸坝等防洪工程管理单位，应根据工程规划设计、防御洪水方案和工程实际情况，制定汛期调度运用计划。
义务履行逐份记录核对
-/
def check_79a6d7b4b86b_7 : Rule :=
  ⟨"水库、闸坝等防洪工程管理单位", .duty, "根据工程规划设计、防御洪水方案和工程实际情况，制定汛期调度运用计划"⟩
theorem rule_79a6d7b4b86b_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_79a6d7b4b86b_7 s allSeen xs = positive check_79a6d7b4b86b_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_79a6d7b4b86b_7 x) ∧
    (review check_79a6d7b4b86b_7 s allSeen xs = negative check_79a6d7b4b86b_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_79a6d7b4b86b_7 xs = .no) :=
  ⟨positive_iff check_79a6d7b4b86b_7 s allSeen xs, negative_iff check_79a6d7b4b86b_7 s allSeen xs⟩
example : tests check_79a6d7b4b86b_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
