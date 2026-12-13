import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第六条（节选）　市、市辖区人民政府应设置精干的民族工作机构或配备专职民族工作干部；
义务履行逐份记录核对
-/
def check_ffe702c5e8ef_6 : Rule :=
  ⟨"市、市辖区人民政府", .duty, "设置精干的民族工作机构或配备专职民族工作干部"⟩
theorem rule_ffe702c5e8ef_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_ffe702c5e8ef_6 s allSeen xs = positive check_ffe702c5e8ef_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ffe702c5e8ef_6 x) ∧
    (review check_ffe702c5e8ef_6 s allSeen xs = negative check_ffe702c5e8ef_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ffe702c5e8ef_6 xs = .no) :=
  ⟨positive_iff check_ffe702c5e8ef_6 s allSeen xs, negative_iff check_ffe702c5e8ef_6 s allSeen xs⟩
example : tests check_ffe702c5e8ef_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第八条（节选）　市、市辖区人民政府应把发展城市少数民族的经济事业纳入城市经济发展总体规划，合理布局，全面安排。
义务履行逐份记录核对
-/
def check_ffe702c5e8ef_8 : Rule :=
  ⟨"市、市辖区人民政府", .duty, "把发展城市少数民族的经济事业纳入城市经济发展总体规划，合理布局，全面安排"⟩
theorem rule_ffe702c5e8ef_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_ffe702c5e8ef_8 s allSeen xs = positive check_ffe702c5e8ef_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ffe702c5e8ef_8 x) ∧
    (review check_ffe702c5e8ef_8 s allSeen xs = negative check_ffe702c5e8ef_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ffe702c5e8ef_8 xs = .no) :=
  ⟨positive_iff check_ffe702c5e8ef_8 s allSeen xs, negative_iff check_ffe702c5e8ef_8 s allSeen xs⟩
example : tests check_ffe702c5e8ef_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第十三条（节选）　金融部门应按贷款的政策和原则对民族企业优先安排贷款，在利率上按国家规定给予优惠。
义务履行逐份记录核对
-/
def check_ffe702c5e8ef_13 : Rule :=
  ⟨"金融部门", .duty, "按贷款的政策和原则对民族企业优先安排贷款，在利率上按国家规定给予优惠"⟩
theorem rule_ffe702c5e8ef_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_ffe702c5e8ef_13 s allSeen xs = positive check_ffe702c5e8ef_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ffe702c5e8ef_13 x) ∧
    (review check_ffe702c5e8ef_13 s allSeen xs = negative check_ffe702c5e8ef_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ffe702c5e8ef_13 xs = .no) :=
  ⟨positive_iff check_ffe702c5e8ef_13 s allSeen xs, negative_iff check_ffe702c5e8ef_13 s allSeen xs⟩
example : tests check_ffe702c5e8ef_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第十四条（节选）　各级人民政府应利用大专院校和科研单位的人才、技术和设备，帮助少数民族发展民族企业。
义务履行逐份记录核对
-/
def check_ffe702c5e8ef_14 : Rule :=
  ⟨"各级人民政府", .duty, "利用大专院校和科研单位的人才、技术和设备，帮助少数民族发展民族企业"⟩
theorem rule_ffe702c5e8ef_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_ffe702c5e8ef_14 s allSeen xs = positive check_ffe702c5e8ef_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ffe702c5e8ef_14 x) ∧
    (review check_ffe702c5e8ef_14 s allSeen xs = negative check_ffe702c5e8ef_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ffe702c5e8ef_14 xs = .no) :=
  ⟨positive_iff check_ffe702c5e8ef_14 s allSeen xs, negative_iff check_ffe702c5e8ef_14 s allSeen xs⟩
example : tests check_ffe702c5e8ef_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第二十条（节选）　各级教育行政部门应设民族教育管理机构或指定专人负责民族教育工作。
义务履行逐份记录核对
-/
def check_ffe702c5e8ef_20 : Rule :=
  ⟨"各级教育行政部门", .duty, "设民族教育管理机构或指定专人负责民族教育工作"⟩
theorem rule_ffe702c5e8ef_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_ffe702c5e8ef_20 s allSeen xs = positive check_ffe702c5e8ef_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ffe702c5e8ef_20 x) ∧
    (review check_ffe702c5e8ef_20 s allSeen xs = negative check_ffe702c5e8ef_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ffe702c5e8ef_20 xs = .no) :=
  ⟨positive_iff check_ffe702c5e8ef_20 s allSeen xs, negative_iff check_ffe702c5e8ef_20 s allSeen xs⟩
example : tests check_ffe702c5e8ef_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第二十一条（节选）　师范院校和教师进修院校应招收一定比例的少数民族学生和教师。
义务履行逐份记录核对
-/
def check_ffe702c5e8ef_21 : Rule :=
  ⟨"师范院校和教师进修院校", .duty, "招收一定比例的少数民族学生和教师"⟩
theorem rule_ffe702c5e8ef_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_ffe702c5e8ef_21 s allSeen xs = positive check_ffe702c5e8ef_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ffe702c5e8ef_21 x) ∧
    (review check_ffe702c5e8ef_21 s allSeen xs = negative check_ffe702c5e8ef_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ffe702c5e8ef_21 xs = .no) :=
  ⟨positive_iff check_ffe702c5e8ef_21 s allSeen xs, negative_iff check_ffe702c5e8ef_21 s allSeen xs⟩
example : tests check_ffe702c5e8ef_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第二十四条（节选）　政府有关部门应给予支持。
义务履行逐份记录核对
-/
def check_ffe702c5e8ef_24 : Rule :=
  ⟨"政府有关部门", .duty, "给予支持"⟩
theorem rule_ffe702c5e8ef_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_ffe702c5e8ef_24 s allSeen xs = positive check_ffe702c5e8ef_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ffe702c5e8ef_24 x) ∧
    (review check_ffe702c5e8ef_24 s allSeen xs = negative check_ffe702c5e8ef_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ffe702c5e8ef_24 xs = .no) :=
  ⟨positive_iff check_ffe702c5e8ef_24 s allSeen xs, negative_iff check_ffe702c5e8ef_24 s allSeen xs⟩
example : tests check_ffe702c5e8ef_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第十五条（节选）　政府有关部门和办学单位应按编制配备小学和初级中等学校教师。
义务履行逐份记录核对
-/
def check_32b7abce4e02_15 : Rule :=
  ⟨"政府有关部门和办学单位", .duty, "按编制配备小学和初级中等学校教师"⟩
theorem rule_32b7abce4e02_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_32b7abce4e02_15 s allSeen xs = positive check_32b7abce4e02_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_32b7abce4e02_15 x) ∧
    (review check_32b7abce4e02_15 s allSeen xs = negative check_32b7abce4e02_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_32b7abce4e02_15 xs = .no) :=
  ⟨positive_iff check_32b7abce4e02_15 s allSeen xs, negative_iff check_32b7abce4e02_15 s allSeen xs⟩
example : tests check_32b7abce4e02_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第十九条（节选）　各级教育行政部门应通过多种途径有计划地培训教师，不断提高中小学教师队伍的素质。
义务履行逐份记录核对
-/
def check_32b7abce4e02_19 : Rule :=
  ⟨"各级教育行政部门", .duty, "通过多种途径有计划地培训教师，不断提高中小学教师队伍的素质"⟩
theorem rule_32b7abce4e02_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_32b7abce4e02_19 s allSeen xs = positive check_32b7abce4e02_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_32b7abce4e02_19 x) ∧
    (review check_32b7abce4e02_19 s allSeen xs = negative check_32b7abce4e02_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_32b7abce4e02_19 xs = .no) :=
  ⟨positive_iff check_32b7abce4e02_19 s allSeen xs, negative_iff check_32b7abce4e02_19 s allSeen xs⟩
example : tests check_32b7abce4e02_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第二十九条（节选）　各级人民政府应保证义务教育事业费和基本建设投资的需要。
义务履行逐份记录核对
-/
def check_32b7abce4e02_29 : Rule :=
  ⟨"各级人民政府", .duty, "保证义务教育事业费和基本建设投资的需要"⟩
theorem rule_32b7abce4e02_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_32b7abce4e02_29 s allSeen xs = positive check_32b7abce4e02_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_32b7abce4e02_29 x) ∧
    (review check_32b7abce4e02_29 s allSeen xs = negative check_32b7abce4e02_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_32b7abce4e02_29 xs = .no) :=
  ⟨positive_iff check_32b7abce4e02_29 s allSeen xs, negative_iff check_32b7abce4e02_29 s allSeen xs⟩
example : tests check_32b7abce4e02_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第三十九条（节选）　大中型企业应单独或联合办中小学校。
义务履行逐份记录核对
-/
def check_32b7abce4e02_39 : Rule :=
  ⟨"大中型企业", .duty, "单独或联合办中小学校"⟩
theorem rule_32b7abce4e02_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_32b7abce4e02_39 s allSeen xs = positive check_32b7abce4e02_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_32b7abce4e02_39 x) ∧
    (review check_32b7abce4e02_39 s allSeen xs = negative check_32b7abce4e02_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_32b7abce4e02_39 xs = .no) :=
  ⟨positive_iff check_32b7abce4e02_39 s allSeen xs, negative_iff check_32b7abce4e02_39 s allSeen xs⟩
example : tests check_32b7abce4e02_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第二条（节选）　居民委员会应坚持四项基本原则，依法进行自治活动。
义务履行逐份记录核对
-/
def check_caba268d0afc_2 : Rule :=
  ⟨"居民委员会", .duty, "坚持四项基本原则，依法进行自治活动"⟩
theorem rule_caba268d0afc_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_caba268d0afc_2 s allSeen xs = positive check_caba268d0afc_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_caba268d0afc_2 x) ∧
    (review check_caba268d0afc_2 s allSeen xs = negative check_caba268d0afc_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_caba268d0afc_2 xs = .no) :=
  ⟨positive_iff check_caba268d0afc_2 s allSeen xs, negative_iff check_caba268d0afc_2 s allSeen xs⟩
example : tests check_caba268d0afc_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第十条（节选）　技术贸易机构应当执行技术市场的有关法律、法规；
义务履行逐份记录核对
-/
def check_67b1e7f64844_10 : Rule :=
  ⟨"技术贸易机构", .duty, "执行技术市场的有关法律、法规"⟩
theorem rule_67b1e7f64844_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_67b1e7f64844_10 s allSeen xs = positive check_67b1e7f64844_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_67b1e7f64844_10 x) ∧
    (review check_67b1e7f64844_10 s allSeen xs = negative check_67b1e7f64844_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_67b1e7f64844_10 xs = .no) :=
  ⟨positive_iff check_67b1e7f64844_10 s allSeen xs, negative_iff check_67b1e7f64844_10 s allSeen xs⟩
example : tests check_67b1e7f64844_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第二十条（节选）　一切考古发掘单位应及时向国家文化行政管理部门和省文物管理机构提出发掘情况报告；
义务履行逐份记录核对
-/
def check_68dcd8146f67_20 : Rule :=
  ⟨"一切考古发掘单位", .duty, "及时向国家文化行政管理部门和省文物管理机构提出发掘情况报告"⟩
theorem rule_68dcd8146f67_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_68dcd8146f67_20 s allSeen xs = positive check_68dcd8146f67_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_68dcd8146f67_20 x) ∧
    (review check_68dcd8146f67_20 s allSeen xs = negative check_68dcd8146f67_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_68dcd8146f67_20 xs = .no) :=
  ⟨positive_iff check_68dcd8146f67_20 s allSeen xs, negative_iff check_68dcd8146f67_20 s allSeen xs⟩
example : tests check_68dcd8146f67_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第二十七条（节选）　银行、冶炼厂、造纸厂以及废旧物资回收等部门，应与文物管理机构或文化管理部门负责拣选出掺杂在金银器和废旧物资中的文物，合理作价，移交给文物管理机构或文化管理部门处理；
义务履行逐份记录核对
-/
def check_68dcd8146f67_27 : Rule :=
  ⟨"银行、冶炼厂、造纸厂以及废旧物资回收等部门", .duty, "与文物管理机构或文化管理部门负责拣选出掺杂在金银器和废旧物资中的文物，合理作价，移交给文物管理机构或文化管理部门处理"⟩
theorem rule_68dcd8146f67_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_68dcd8146f67_27 s allSeen xs = positive check_68dcd8146f67_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_68dcd8146f67_27 x) ∧
    (review check_68dcd8146f67_27 s allSeen xs = negative check_68dcd8146f67_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_68dcd8146f67_27 xs = .no) :=
  ⟨positive_iff check_68dcd8146f67_27 s allSeen xs, negative_iff check_68dcd8146f67_27 s allSeen xs⟩
example : tests check_68dcd8146f67_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第二十七条（节选）　民族乡上一级地方人民政府应采取调派、聘任、轮换等办法，组织教师、医生、文化艺术人员等到民族乡工作，加快发展民族乡社会事业。
义务履行逐份记录核对
-/
def check_8d80eb2d91e9_27 : Rule :=
  ⟨"民族乡上一级地方人民政府", .duty, "采取调派、聘任、轮换等办法，组织教师、医生、文化艺术人员等到民族乡工作，加快发展民族乡社会事业"⟩
theorem rule_8d80eb2d91e9_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_8d80eb2d91e9_27 s allSeen xs = positive check_8d80eb2d91e9_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8d80eb2d91e9_27 x) ∧
    (review check_8d80eb2d91e9_27 s allSeen xs = negative check_8d80eb2d91e9_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8d80eb2d91e9_27 xs = .no) :=
  ⟨positive_iff check_8d80eb2d91e9_27 s allSeen xs, negative_iff check_8d80eb2d91e9_27 s allSeen xs⟩
example : tests check_8d80eb2d91e9_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第二十九条（节选）　民族乡上一级地方人民政府应根据当地实际情况，在有关的中学、职业中学设立民族班或单设民族职业学校，并保证民族乡有一定数量的少数民族学生入学。
义务履行逐份记录核对
-/
def check_8d80eb2d91e9_29 : Rule :=
  ⟨"民族乡上一级地方人民政府", .duty, "根据当地实际情况，在有关的中学、职业中学设立民族班或单设民族职业学校，并保证民族乡有一定数量的少数民族学生入学"⟩
theorem rule_8d80eb2d91e9_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_8d80eb2d91e9_29 s allSeen xs = positive check_8d80eb2d91e9_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8d80eb2d91e9_29 x) ∧
    (review check_8d80eb2d91e9_29 s allSeen xs = negative check_8d80eb2d91e9_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8d80eb2d91e9_29 xs = .no) :=
  ⟨positive_iff check_8d80eb2d91e9_29 s allSeen xs, negative_iff check_8d80eb2d91e9_29 s allSeen xs⟩
example : tests check_8d80eb2d91e9_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第十七条（节选）　各级人民政府应将学术交流、科学技术普及场馆等设施建设纳入当地城乡建设规划，保障现有设施发挥作用。
义务履行逐份记录核对
-/
def check_c65493e8105c_17 : Rule :=
  ⟨"各级人民政府", .duty, "将学术交流、科学技术普及场馆等设施建设纳入当地城乡建设规划，保障现有设施发挥作用"⟩
theorem rule_c65493e8105c_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_c65493e8105c_17 s allSeen xs = positive check_c65493e8105c_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c65493e8105c_17 x) ∧
    (review check_c65493e8105c_17 s allSeen xs = negative check_c65493e8105c_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c65493e8105c_17 xs = .no) :=
  ⟨positive_iff check_c65493e8105c_17 s allSeen xs, negative_iff check_c65493e8105c_17 s allSeen xs⟩
example : tests check_c65493e8105c_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第二十七条（节选）　职业学校、职业培训机构应当建立专职、兼职教师队伍，聘请工程技术人员、高级技术工人、技师和高级技师、特殊技能人员担任职业学校专职或者兼职教师；
义务履行逐份记录核对
-/
def check_98b9df1fa250_27 : Rule :=
  ⟨"职业学校、职业培训机构", .duty, "建立专职、兼职教师队伍，聘请工程技术人员、高级技术工人、技师和高级技师、特殊技能人员担任职业学校专职或者兼职教师"⟩
theorem rule_98b9df1fa250_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_98b9df1fa250_27 s allSeen xs = positive check_98b9df1fa250_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_98b9df1fa250_27 x) ∧
    (review check_98b9df1fa250_27 s allSeen xs = negative check_98b9df1fa250_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_98b9df1fa250_27 xs = .no) :=
  ⟨positive_iff check_98b9df1fa250_27 s allSeen xs, negative_iff check_98b9df1fa250_27 s allSeen xs⟩
example : tests check_98b9df1fa250_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
