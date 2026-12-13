import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第二十一条（节选）　县级以上人民政府应当建立健全专业化、信息化的人力资源市场服务体系；
义务履行逐份记录核对
-/
def check_6375452b8989_21 : Rule :=
  ⟨"县级以上人民政府", .duty, "建立健全专业化、信息化的人力资源市场服务体系"⟩
theorem rule_6375452b8989_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_6375452b8989_21 s allSeen xs = positive check_6375452b8989_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6375452b8989_21 x) ∧
    (review check_6375452b8989_21 s allSeen xs = negative check_6375452b8989_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6375452b8989_21 xs = .no) :=
  ⟨positive_iff check_6375452b8989_21 s allSeen xs, negative_iff check_6375452b8989_21 s allSeen xs⟩
example : tests check_6375452b8989_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第三十二条（节选）　县级以上人民政府应当通过公建民营、合资合作等方式，支持社会力量运营政府投资建设的养老服务设施；
义务履行逐份记录核对
-/
def check_89febef5e369_32 : Rule :=
  ⟨"县级以上人民政府", .duty, "通过公建民营、合资合作等方式，支持社会力量运营政府投资建设的养老服务设施"⟩
theorem rule_89febef5e369_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_89febef5e369_32 s allSeen xs = positive check_89febef5e369_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_89febef5e369_32 x) ∧
    (review check_89febef5e369_32 s allSeen xs = negative check_89febef5e369_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_89febef5e369_32 xs = .no) :=
  ⟨positive_iff check_89febef5e369_32 s allSeen xs, negative_iff check_89febef5e369_32 s allSeen xs⟩
example : tests check_89febef5e369_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第八条（节选）　县级以上人民政府应当在不同的农业种植区域建立农业机械化示范基地；
义务履行逐份记录核对
-/
def check_7e82613b92be_8 : Rule :=
  ⟨"县级以上人民政府", .duty, "在不同的农业种植区域建立农业机械化示范基地"⟩
theorem rule_7e82613b92be_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_7e82613b92be_8 s allSeen xs = positive check_7e82613b92be_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7e82613b92be_8 x) ∧
    (review check_7e82613b92be_8 s allSeen xs = negative check_7e82613b92be_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7e82613b92be_8 xs = .no) :=
  ⟨positive_iff check_7e82613b92be_8 s allSeen xs, negative_iff check_7e82613b92be_8 s allSeen xs⟩
example : tests check_7e82613b92be_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第二十条（节选）　各级人民政府应当加强劳动力转移就业管理,做好转出地和转入地的信息沟通、政策协调、权益保障工作；
义务履行逐份记录核对
-/
def check_5f8ced0e476d_20 : Rule :=
  ⟨"各级人民政府", .duty, "加强劳动力转移就业管理,做好转出地和转入地的信息沟通、政策协调、权益保障工作"⟩
theorem rule_5f8ced0e476d_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_5f8ced0e476d_20 s allSeen xs = positive check_5f8ced0e476d_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5f8ced0e476d_20 x) ∧
    (review check_5f8ced0e476d_20 s allSeen xs = negative check_5f8ced0e476d_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5f8ced0e476d_20 xs = .no) :=
  ⟨positive_iff check_5f8ced0e476d_20 s allSeen xs, negative_iff check_5f8ced0e476d_20 s allSeen xs⟩
example : tests check_5f8ced0e476d_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第十九条（节选）　地下管线工程建设单位应当组织工程勘察、设计、施工、监理和管理等相关单位对地下管线工程进行竣工验收；
义务履行逐份记录核对
-/
def check_fbf0b50c0bdb_19 : Rule :=
  ⟨"地下管线工程建设单位", .duty, "组织工程勘察、设计、施工、监理和管理等相关单位对地下管线工程进行竣工验收"⟩
theorem rule_fbf0b50c0bdb_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_fbf0b50c0bdb_19 s allSeen xs = positive check_fbf0b50c0bdb_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fbf0b50c0bdb_19 x) ∧
    (review check_fbf0b50c0bdb_19 s allSeen xs = negative check_fbf0b50c0bdb_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fbf0b50c0bdb_19 xs = .no) :=
  ⟨positive_iff check_fbf0b50c0bdb_19 s allSeen xs, negative_iff check_fbf0b50c0bdb_19 s allSeen xs⟩
example : tests check_fbf0b50c0bdb_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16165b7f8f
原文节选
第十三条（节选）　农产品生产者应当及时清除、回收农用薄膜和农业投入品包装物；
义务履行逐份记录核对
-/
def check_06422e514f3a_13 : Rule :=
  ⟨"农产品生产者", .duty, "及时清除、回收农用薄膜和农业投入品包装物"⟩
theorem rule_06422e514f3a_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_06422e514f3a_13 s allSeen xs = positive check_06422e514f3a_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_06422e514f3a_13 x) ∧
    (review check_06422e514f3a_13 s allSeen xs = negative check_06422e514f3a_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_06422e514f3a_13 xs = .no) :=
  ⟨positive_iff check_06422e514f3a_13 s allSeen xs, negative_iff check_06422e514f3a_13 s allSeen xs⟩
example : tests check_06422e514f3a_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第三十条（节选）　县级以上人民政府应当组织和扶持盲文读物、盲人有声读物的编写和出版；
义务履行逐份记录核对
-/
def check_fba39083c630_30 : Rule :=
  ⟨"县级以上人民政府", .duty, "组织和扶持盲文读物、盲人有声读物的编写和出版"⟩
theorem rule_fba39083c630_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_fba39083c630_30 s allSeen xs = positive check_fba39083c630_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fba39083c630_30 x) ∧
    (review check_fba39083c630_30 s allSeen xs = negative check_fba39083c630_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fba39083c630_30 xs = .no) :=
  ⟨positive_iff check_fba39083c630_30 s allSeen xs, negative_iff check_fba39083c630_30 s allSeen xs⟩
example : tests check_fba39083c630_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第十九条（节选）　县级以上人民政府征兵办公室应当对辖区征兵体检站设置情况进行检查验收，达不到规定条件的限期整改；
义务履行逐份记录核对
-/
def check_2e6d9f9fe35d_19 : Rule :=
  ⟨"县级以上人民政府征兵办公室", .duty, "对辖区征兵体检站设置情况进行检查验收，达不到规定条件的限期整改"⟩
theorem rule_2e6d9f9fe35d_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_2e6d9f9fe35d_19 s allSeen xs = positive check_2e6d9f9fe35d_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2e6d9f9fe35d_19 x) ∧
    (review check_2e6d9f9fe35d_19 s allSeen xs = negative check_2e6d9f9fe35d_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2e6d9f9fe35d_19 xs = .no) :=
  ⟨positive_iff check_2e6d9f9fe35d_19 s allSeen xs, negative_iff check_2e6d9f9fe35d_19 s allSeen xs⟩
example : tests check_2e6d9f9fe35d_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁夏回族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ff5a46551d7
原文节选
第十一条（节选）　执收单位不得多收或者擅自缓收、减收、免收非税收入；
禁止行为逐份记录核对
-/
def check_fbc7bc9088fc_11 : Rule :=
  ⟨"执收单位", .ban, "多收或者擅自缓收、减收、免收非税收入"⟩
theorem rule_fbc7bc9088fc_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_fbc7bc9088fc_11 s allSeen xs = positive check_fbc7bc9088fc_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fbc7bc9088fc_11 x) ∧
    (review check_fbc7bc9088fc_11 s allSeen xs = negative check_fbc7bc9088fc_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fbc7bc9088fc_11 xs = .no) :=
  ⟨positive_iff check_fbc7bc9088fc_11 s allSeen xs, negative_iff check_fbc7bc9088fc_11 s allSeen xs⟩
example : tests check_fbc7bc9088fc_11 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第五十七条（节选）　县级以上人民政府应当加强基础保障，建设标准化、规范化行政复议接待室、审理室、听证室、档案室等场所；
义务履行逐份记录核对
-/
def check_df8f935d28cb_57 : Rule :=
  ⟨"县级以上人民政府", .duty, "加强基础保障，建设标准化、规范化行政复议接待室、审理室、听证室、档案室等场所"⟩
theorem rule_df8f935d28cb_57 (s allSeen : Fact) (xs : List Entry) :
    (review check_df8f935d28cb_57 s allSeen xs = positive check_df8f935d28cb_57.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_df8f935d28cb_57 x) ∧
    (review check_df8f935d28cb_57 s allSeen xs = negative check_df8f935d28cb_57.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_df8f935d28cb_57 xs = .no) :=
  ⟨positive_iff check_df8f935d28cb_57 s allSeen xs, negative_iff check_df8f935d28cb_57 s allSeen xs⟩
example : tests check_df8f935d28cb_57 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第三十条（节选）　道路旅客运输站（场）经营者应当为客运经营者的车辆合理安排班次和发车时间，公平对待使用站（场）的客运经营者；
义务履行逐份记录核对
-/
def check_3e211e1dfab8_30 : Rule :=
  ⟨"道路旅客运输站（场）经营者", .duty, "为客运经营者的车辆合理安排班次和发车时间，公平对待使用站（场）的客运经营者"⟩
theorem rule_3e211e1dfab8_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_3e211e1dfab8_30 s allSeen xs = positive check_3e211e1dfab8_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3e211e1dfab8_30 x) ∧
    (review check_3e211e1dfab8_30 s allSeen xs = negative check_3e211e1dfab8_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3e211e1dfab8_30 xs = .no) :=
  ⟨positive_iff check_3e211e1dfab8_30 s allSeen xs, negative_iff check_3e211e1dfab8_30 s allSeen xs⟩
example : tests check_3e211e1dfab8_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第三十五条（节选）　机动车驾驶员培训机构应当按照国家规定的培训标准、教学大纲进行培训，如实填写培训记录，保证培训质量；
义务履行逐份记录核对
-/
def check_3e211e1dfab8_35 : Rule :=
  ⟨"机动车驾驶员培训机构", .duty, "按照国家规定的培训标准、教学大纲进行培训，如实填写培训记录，保证培训质量"⟩
theorem rule_3e211e1dfab8_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_3e211e1dfab8_35 s allSeen xs = positive check_3e211e1dfab8_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3e211e1dfab8_35 x) ∧
    (review check_3e211e1dfab8_35 s allSeen xs = negative check_3e211e1dfab8_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3e211e1dfab8_35 xs = .no) :=
  ⟨positive_iff check_3e211e1dfab8_35 s allSeen xs, negative_iff check_3e211e1dfab8_35 s allSeen xs⟩
example : tests check_3e211e1dfab8_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第七条（节选）　县级以上人民政府应当鼓励和支持防沙治沙技术推广工作；
义务履行逐份记录核对
-/
def check_e821804081ee_7 : Rule :=
  ⟨"县级以上人民政府", .duty, "鼓励和支持防沙治沙技术推广工作"⟩
theorem rule_e821804081ee_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_e821804081ee_7 s allSeen xs = positive check_e821804081ee_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e821804081ee_7 x) ∧
    (review check_e821804081ee_7 s allSeen xs = negative check_e821804081ee_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e821804081ee_7 xs = .no) :=
  ⟨positive_iff check_e821804081ee_7 s allSeen xs, negative_iff check_e821804081ee_7 s allSeen xs⟩
example : tests check_e821804081ee_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
