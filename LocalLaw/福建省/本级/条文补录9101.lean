import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第四十七条（节选）　已取得台湾地区执业资格的机构和人员，可以在实验区从事与资格相对应的专业服务活动。
可选行为逐份记录核对
-/
def check_f566009be44a_47 : Rule :=
  ⟨"已取得台湾地区执业资格的机构和人员", .permission, "在实验区从事与资格相对应的专业服务活动"⟩
theorem rule_f566009be44a_47 (s allSeen : Fact) (xs : List Entry) :
    (review check_f566009be44a_47 s allSeen xs = positive check_f566009be44a_47.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f566009be44a_47 x) ∧
    (review check_f566009be44a_47 s allSeen xs = negative check_f566009be44a_47.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f566009be44a_47 xs = .no) :=
  ⟨positive_iff check_f566009be44a_47 s allSeen xs, negative_iff check_f566009be44a_47 s allSeen xs⟩
example : tests check_f566009be44a_47 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第十四条（节选）　省人事行政部门应指导协调有关业务主管部门制订继续教育科目指南和编写教材的工作。
义务履行逐份记录核对
-/
def check_60835743f05b_14 : Rule :=
  ⟨"省人事行政部门", .duty, "指导协调有关业务主管部门制订继续教育科目指南和编写教材的工作"⟩
theorem rule_60835743f05b_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_60835743f05b_14 s allSeen xs = positive check_60835743f05b_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_60835743f05b_14 x) ∧
    (review check_60835743f05b_14 s allSeen xs = negative check_60835743f05b_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_60835743f05b_14 xs = .no) :=
  ⟨positive_iff check_60835743f05b_14 s allSeen xs, negative_iff check_60835743f05b_14 s allSeen xs⟩
example : tests check_60835743f05b_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第十七条（节选）　各部门应将对所属企业、事业单位继续教育的考核纳入领导任期目标责任制。
义务履行逐份记录核对
-/
def check_60835743f05b_17 : Rule :=
  ⟨"各部门", .duty, "将对所属企业、事业单位继续教育的考核纳入领导任期目标责任制"⟩
theorem rule_60835743f05b_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_60835743f05b_17 s allSeen xs = positive check_60835743f05b_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_60835743f05b_17 x) ∧
    (review check_60835743f05b_17 s allSeen xs = negative check_60835743f05b_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_60835743f05b_17 xs = .no) :=
  ⟨positive_iff check_60835743f05b_17 s allSeen xs, negative_iff check_60835743f05b_17 s allSeen xs⟩
example : tests check_60835743f05b_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第十六条（节选）　相关监管机构与当地教育行政部门应当加强协调。
义务履行逐份记录核对
-/
def check_6d460a97e7f6_16 : Rule :=
  ⟨"相关监管机构与当地教育行政部门", .duty, "加强协调"⟩
theorem rule_6d460a97e7f6_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_6d460a97e7f6_16 s allSeen xs = positive check_6d460a97e7f6_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6d460a97e7f6_16 x) ∧
    (review check_6d460a97e7f6_16 s allSeen xs = negative check_6d460a97e7f6_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6d460a97e7f6_16 xs = .no) :=
  ⟨positive_iff check_6d460a97e7f6_16 s allSeen xs, negative_iff check_6d460a97e7f6_16 s allSeen xs⟩
example : tests check_6d460a97e7f6_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第五十九条（节选）　农村中小金融机构应当主要为本地农业农村农民服务，当年新增可贷资金主要用于当地农业农村发展。
义务履行逐份记录核对
-/
def check_08a28d5b3716_59 : Rule :=
  ⟨"农村中小金融机构", .duty, "主要为本地农业农村农民服务，当年新增可贷资金主要用于当地农业农村发展"⟩
theorem rule_08a28d5b3716_59 (s allSeen : Fact) (xs : List Entry) :
    (review check_08a28d5b3716_59 s allSeen xs = positive check_08a28d5b3716_59.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_08a28d5b3716_59 x) ∧
    (review check_08a28d5b3716_59 s allSeen xs = negative check_08a28d5b3716_59.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_08a28d5b3716_59 xs = .no) :=
  ⟨positive_iff check_08a28d5b3716_59 s allSeen xs, negative_iff check_08a28d5b3716_59 s allSeen xs⟩
example : tests check_08a28d5b3716_59 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第二十八条（节选）　有关机关应当将调查处理情况报省人大常委会。
义务履行逐份记录核对
-/
def check_810702b3ed5d_28 : Rule :=
  ⟨"有关机关", .duty, "将调查处理情况报省人大常委会"⟩
theorem rule_810702b3ed5d_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_810702b3ed5d_28 s allSeen xs = positive check_810702b3ed5d_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_810702b3ed5d_28 x) ∧
    (review check_810702b3ed5d_28 s allSeen xs = negative check_810702b3ed5d_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_810702b3ed5d_28 xs = .no) :=
  ⟨positive_iff check_810702b3ed5d_28 s allSeen xs, negative_iff check_810702b3ed5d_28 s allSeen xs⟩
example : tests check_810702b3ed5d_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第十五条（节选）　财政、价格主管部门应监督价格调节基金的使用。
义务履行逐份记录核对
-/
def check_888be99381b8_15 : Rule :=
  ⟨"财政、价格主管部门", .duty, "监督价格调节基金的使用"⟩
theorem rule_888be99381b8_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_888be99381b8_15 s allSeen xs = positive check_888be99381b8_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_888be99381b8_15 x) ∧
    (review check_888be99381b8_15 s allSeen xs = negative check_888be99381b8_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_888be99381b8_15 xs = .no) :=
  ⟨positive_iff check_888be99381b8_15 s allSeen xs, negative_iff check_888be99381b8_15 s allSeen xs⟩
example : tests check_888be99381b8_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第二十三条（节选）　县级以上地方人民政府文旅、农业农村及其他有关行政管理部门，应当挖掘、整理、传播茶文化，开发推广茶文化旅游，加强茶文化对外宣传与交流。
义务履行逐份记录核对
-/
def check_f3dcf22360fa_23 : Rule :=
  ⟨"县级以上地方人民政府文旅、农业农村及其他有关行政管理部门", .duty, "挖掘、整理、传播茶文化，开发推广茶文化旅游，加强茶文化对外宣传与交流"⟩
theorem rule_f3dcf22360fa_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_f3dcf22360fa_23 s allSeen xs = positive check_f3dcf22360fa_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f3dcf22360fa_23 x) ∧
    (review check_f3dcf22360fa_23 s allSeen xs = negative check_f3dcf22360fa_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f3dcf22360fa_23 xs = .no) :=
  ⟨positive_iff check_f3dcf22360fa_23 s allSeen xs, negative_iff check_f3dcf22360fa_23 s allSeen xs⟩
example : tests check_f3dcf22360fa_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第十三条（节选）　台湾地区的职业院校可以受托管理本省职业学校或者普通高等学校的部分院系，并根据有关规定在专业设置、专业课程和教材使用、人事管理、教师评聘、收入分配等方面享有办学自主权。
可选行为逐份记录核对
-/
def check_52a10519b3e4_13 : Rule :=
  ⟨"台湾地区的职业院校", .permission, "受托管理本省职业学校或者普通高等学校的部分院系，并根据有关规定在专业设置、专业课程和教材使用、人事管理、教师评聘、收入分配等方面享有办学自主权"⟩
theorem rule_52a10519b3e4_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_52a10519b3e4_13 s allSeen xs = positive check_52a10519b3e4_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_52a10519b3e4_13 x) ∧
    (review check_52a10519b3e4_13 s allSeen xs = negative check_52a10519b3e4_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_52a10519b3e4_13 xs = .no) :=
  ⟨positive_iff check_52a10519b3e4_13 s allSeen xs, negative_iff check_52a10519b3e4_13 s allSeen xs⟩
example : tests check_52a10519b3e4_13 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《福建省保障企业职工民主参与权利规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805207446c9
原文节选
第二条（节选）　企业应当推行平等协商、集体合同制度，保障职工民主参与权利的实现，促进企业发展。
义务履行逐份记录核对
-/
def check_2adbb8a66a25_2 : Rule :=
  ⟨"企业", .duty, "推行平等协商、集体合同制度，保障职工民主参与权利的实现，促进企业发展"⟩
theorem rule_2adbb8a66a25_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_2adbb8a66a25_2 s allSeen xs = positive check_2adbb8a66a25_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2adbb8a66a25_2 x) ∧
    (review check_2adbb8a66a25_2 s allSeen xs = negative check_2adbb8a66a25_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2adbb8a66a25_2 xs = .no) :=
  ⟨positive_iff check_2adbb8a66a25_2 s allSeen xs, negative_iff check_2adbb8a66a25_2 s allSeen xs⟩
example : tests check_2adbb8a66a25_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第二十九条（节选）　城市、县人民政府应当在历史文化街区、名镇、名村和传统村落核心保护范围的主要出入口设置保护标志。
义务履行逐份记录核对
-/
def check_87beb5c038b7_29 : Rule :=
  ⟨"城市、县人民政府", .duty, "在历史文化街区、名镇、名村和传统村落核心保护范围的主要出入口设置保护标志"⟩
theorem rule_87beb5c038b7_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_87beb5c038b7_29 s allSeen xs = positive check_87beb5c038b7_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_87beb5c038b7_29 x) ∧
    (review check_87beb5c038b7_29 s allSeen xs = negative check_87beb5c038b7_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_87beb5c038b7_29 xs = .no) :=
  ⟨positive_iff check_87beb5c038b7_29 s allSeen xs, negative_iff check_87beb5c038b7_29 s allSeen xs⟩
example : tests check_87beb5c038b7_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第十七条（节选）　人大专门委员会、人大常委会工作机构可以单独或者联合召开审查会议，听取制定机关有关情况说明；
可选行为逐份记录核对
-/
def check_74d45ed4ac3e_17 : Rule :=
  ⟨"人大专门委员会、人大常委会工作机构", .permission, "单独或者联合召开审查会议，听取制定机关有关情况说明"⟩
theorem rule_74d45ed4ac3e_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_74d45ed4ac3e_17 s allSeen xs = positive check_74d45ed4ac3e_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_74d45ed4ac3e_17 x) ∧
    (review check_74d45ed4ac3e_17 s allSeen xs = negative check_74d45ed4ac3e_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_74d45ed4ac3e_17 xs = .no) :=
  ⟨positive_iff check_74d45ed4ac3e_17 s allSeen xs, negative_iff check_74d45ed4ac3e_17 s allSeen xs⟩
example : tests check_74d45ed4ac3e_17 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第三十三条（节选）　国家机关、事业单位、社会团体、公共场所管理单位以及国有企业，应当率先实施生活垃圾分类，建立健全本单位生活垃圾分类制度，明确内部管理岗位和职责。
义务履行逐份记录核对
-/
def check_d29a035b8004_33 : Rule :=
  ⟨"国家机关、事业单位、社会团体、公共场所管理单位以及国有企业", .duty, "率先实施生活垃圾分类，建立健全本单位生活垃圾分类制度，明确内部管理岗位和职责"⟩
theorem rule_d29a035b8004_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_d29a035b8004_33 s allSeen xs = positive check_d29a035b8004_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d29a035b8004_33 x) ∧
    (review check_d29a035b8004_33 s allSeen xs = negative check_d29a035b8004_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d29a035b8004_33 xs = .no) :=
  ⟨positive_iff check_d29a035b8004_33 s allSeen xs, negative_iff check_d29a035b8004_33 s allSeen xs⟩
example : tests check_d29a035b8004_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第三条（节选）　各市、县（区）人民政府应制定与当地经济和社会发展相协调的市容和环境卫生事业发展规划，并组织实施。
义务履行逐份记录核对
-/
def check_a67a2579b4a4_3 : Rule :=
  ⟨"各市、县（区）人民政府", .duty, "制定与当地经济和社会发展相协调的市容和环境卫生事业发展规划，并组织实施"⟩
theorem rule_a67a2579b4a4_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_a67a2579b4a4_3 s allSeen xs = positive check_a67a2579b4a4_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a67a2579b4a4_3 x) ∧
    (review check_a67a2579b4a4_3 s allSeen xs = negative check_a67a2579b4a4_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a67a2579b4a4_3 xs = .no) :=
  ⟨positive_iff check_a67a2579b4a4_3 s allSeen xs, negative_iff check_a67a2579b4a4_3 s allSeen xs⟩
example : tests check_a67a2579b4a4_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第十八条（节选）　城市人民政府应当有计划地发展煤气、液化气，改变燃料结构；
义务履行逐份记录核对
-/
def check_a67a2579b4a4_18 : Rule :=
  ⟨"城市人民政府", .duty, "有计划地发展煤气、液化气，改变燃料结构"⟩
theorem rule_a67a2579b4a4_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_a67a2579b4a4_18 s allSeen xs = positive check_a67a2579b4a4_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a67a2579b4a4_18 x) ∧
    (review check_a67a2579b4a4_18 s allSeen xs = negative check_a67a2579b4a4_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a67a2579b4a4_18 xs = .no) :=
  ⟨positive_iff check_a67a2579b4a4_18 s allSeen xs, negative_iff check_a67a2579b4a4_18 s allSeen xs⟩
example : tests check_a67a2579b4a4_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第二十九条（节选）　环境卫生设施的产权单位，应加强对设施的管理，并定期保洁、维修、更新，保持环境卫生设施的整洁完好和有效使用。
义务履行逐份记录核对
-/
def check_a67a2579b4a4_29 : Rule :=
  ⟨"环境卫生设施的产权单位", .duty, "加强对设施的管理，并定期保洁、维修、更新，保持环境卫生设施的整洁完好和有效使用"⟩
theorem rule_a67a2579b4a4_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_a67a2579b4a4_29 s allSeen xs = positive check_a67a2579b4a4_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a67a2579b4a4_29 x) ∧
    (review check_a67a2579b4a4_29 s allSeen xs = negative check_a67a2579b4a4_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a67a2579b4a4_29 xs = .no) :=
  ⟨positive_iff check_a67a2579b4a4_29 s allSeen xs, negative_iff check_a67a2579b4a4_29 s allSeen xs⟩
example : tests check_a67a2579b4a4_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文节选
第七条（节选）　各级人民政府应把社会保险事业纳入本地区国民经济与社会发展计划，保障离退休人员的生活随经济与社会发展不断得到改善。
义务履行逐份记录核对
-/
def check_ba140424a521_7 : Rule :=
  ⟨"各级人民政府", .duty, "把社会保险事业纳入本地区国民经济与社会发展计划，保障离退休人员的生活随经济与社会发展不断得到改善"⟩
theorem rule_ba140424a521_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_ba140424a521_7 s allSeen xs = positive check_ba140424a521_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ba140424a521_7 x) ∧
    (review check_ba140424a521_7 s allSeen xs = negative check_ba140424a521_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ba140424a521_7 xs = .no) :=
  ⟨positive_iff check_ba140424a521_7 s allSeen xs, negative_iff check_ba140424a521_7 s allSeen xs⟩
example : tests check_ba140424a521_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第十八条（节选）　工会、共青团、妇联和法学会等团体应当发挥各自的组织优势，培育发展调解组织和调解员队伍，参与多元化解纠纷工作。
义务履行逐份记录核对
-/
def check_9f21feb486e4_18 : Rule :=
  ⟨"工会、共青团、妇联和法学会等团体", .duty, "发挥各自的组织优势，培育发展调解组织和调解员队伍，参与多元化解纠纷工作"⟩
theorem rule_9f21feb486e4_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_9f21feb486e4_18 s allSeen xs = positive check_9f21feb486e4_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9f21feb486e4_18 x) ∧
    (review check_9f21feb486e4_18 s allSeen xs = negative check_9f21feb486e4_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9f21feb486e4_18 xs = .no) :=
  ⟨positive_iff check_9f21feb486e4_18 s allSeen xs, negative_iff check_9f21feb486e4_18 s allSeen xs⟩
example : tests check_9f21feb486e4_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第四十八条（节选）　宗教团体、宗教院校、宗教活动场所、宗教教职人员应当厉行节约、反对浪费。
义务履行逐份记录核对
-/
def check_ac423f2b220e_48 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所、宗教教职人员", .duty, "厉行节约、反对浪费"⟩
theorem rule_ac423f2b220e_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_ac423f2b220e_48 s allSeen xs = positive check_ac423f2b220e_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ac423f2b220e_48 x) ∧
    (review check_ac423f2b220e_48 s allSeen xs = negative check_ac423f2b220e_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ac423f2b220e_48 xs = .no) :=
  ⟨positive_iff check_ac423f2b220e_48 s allSeen xs, negative_iff check_ac423f2b220e_48 s allSeen xs⟩
example : tests check_ac423f2b220e_48 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第九条（节选）　会计机构、会计人员应当根据经过审核的原始凭证及有关资料编制记账凭证。
义务履行逐份记录核对
-/
def check_f07590512103_9 : Rule :=
  ⟨"会计机构、会计人员", .duty, "根据经过审核的原始凭证及有关资料编制记账凭证"⟩
theorem rule_f07590512103_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_f07590512103_9 s allSeen xs = positive check_f07590512103_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f07590512103_9 x) ∧
    (review check_f07590512103_9 s allSeen xs = negative check_f07590512103_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f07590512103_9 xs = .no) :=
  ⟨positive_iff check_f07590512103_9 s allSeen xs, negative_iff check_f07590512103_9 s allSeen xs⟩
example : tests check_f07590512103_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第三十六条（节选）　县级以上的地方各级人民代表大会常务委员会和乡镇人民代表大会主席团应当对本级人民代表大会代表的建议、批评和意见的办理情况进行督促、检查。
义务履行逐份记录核对
-/
def check_79188b42c64e_36 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会和乡镇人民代表大会主席团", .duty, "对本级人民代表大会代表的建议、批评和意见的办理情况进行督促、检查"⟩
theorem rule_79188b42c64e_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_79188b42c64e_36 s allSeen xs = positive check_79188b42c64e_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_79188b42c64e_36 x) ∧
    (review check_79188b42c64e_36 s allSeen xs = negative check_79188b42c64e_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_79188b42c64e_36 xs = .no) :=
  ⟨positive_iff check_79188b42c64e_36 s allSeen xs, negative_iff check_79188b42c64e_36 s allSeen xs⟩
example : tests check_79188b42c64e_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第四条（节选）　农业技术推广机构的专业技术人员，应当具有中专以上有关专业学历或与岗位相当的职称。
义务履行逐份记录核对
-/
def check_80597f834cfb_4 : Rule :=
  ⟨"农业技术推广机构的专业技术人员", .duty, "具有中专以上有关专业学历或与岗位相当的职称"⟩
theorem rule_80597f834cfb_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_80597f834cfb_4 s allSeen xs = positive check_80597f834cfb_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_80597f834cfb_4 x) ∧
    (review check_80597f834cfb_4 s allSeen xs = negative check_80597f834cfb_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_80597f834cfb_4 xs = .no) :=
  ⟨positive_iff check_80597f834cfb_4 s allSeen xs, negative_iff check_80597f834cfb_4 s allSeen xs⟩
example : tests check_80597f834cfb_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第十三条（节选）　各级农业技术推广行政部门必须通过多种渠道筹集资金，增加农业技术推广的经费投入。
义务履行逐份记录核对
-/
def check_80597f834cfb_13 : Rule :=
  ⟨"各级农业技术推广行政部门", .duty, "通过多种渠道筹集资金，增加农业技术推广的经费投入"⟩
theorem rule_80597f834cfb_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_80597f834cfb_13 s allSeen xs = positive check_80597f834cfb_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_80597f834cfb_13 x) ∧
    (review check_80597f834cfb_13 s allSeen xs = negative check_80597f834cfb_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_80597f834cfb_13 xs = .no) :=
  ⟨positive_iff check_80597f834cfb_13 s allSeen xs, negative_iff check_80597f834cfb_13 s allSeen xs⟩
example : tests check_80597f834cfb_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第五十八条（节选）　本级人民政府、监察委员会、人民法院或者人民检察院应当在决议规定的期限内，向常务委员会报告决议的执行情况。
义务履行逐份记录核对
-/
def check_0b08bedcdc43_58 : Rule :=
  ⟨"本级人民政府、监察委员会、人民法院或者人民检察院", .duty, "在决议规定的期限内，向常务委员会报告决议的执行情况"⟩
theorem rule_0b08bedcdc43_58 (s allSeen : Fact) (xs : List Entry) :
    (review check_0b08bedcdc43_58 s allSeen xs = positive check_0b08bedcdc43_58.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0b08bedcdc43_58 x) ∧
    (review check_0b08bedcdc43_58 s allSeen xs = negative check_0b08bedcdc43_58.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0b08bedcdc43_58 xs = .no) :=
  ⟨positive_iff check_0b08bedcdc43_58 s allSeen xs, negative_iff check_0b08bedcdc43_58 s allSeen xs⟩
example : tests check_0b08bedcdc43_58 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第三条（节选）　本省行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位）和工会，应当遵守本办法。
义务履行逐份记录核对
-/
def check_e6a3cf3b0c02_3 : Rule :=
  ⟨"本省行政区域内的企业、事业单位、机关、社会组织（以下统称用人单位）和工会", .duty, "遵守本办法"⟩
theorem rule_e6a3cf3b0c02_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_e6a3cf3b0c02_3 s allSeen xs = positive check_e6a3cf3b0c02_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e6a3cf3b0c02_3 x) ∧
    (review check_e6a3cf3b0c02_3 s allSeen xs = negative check_e6a3cf3b0c02_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e6a3cf3b0c02_3 xs = .no) :=
  ⟨positive_iff check_e6a3cf3b0c02_3 s allSeen xs, negative_iff check_e6a3cf3b0c02_3 s allSeen xs⟩
example : tests check_e6a3cf3b0c02_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第三十一条（节选）　各级工会组织可以代表新就业形态劳动者、灵活就业劳动者与用人单位或者行业代表组织签订集体合同或者协议，推动制定、完善劳动标准。
可选行为逐份记录核对
-/
def check_e6a3cf3b0c02_31 : Rule :=
  ⟨"各级工会组织", .permission, "代表新就业形态劳动者、灵活就业劳动者与用人单位或者行业代表组织签订集体合同或者协议，推动制定、完善劳动标准"⟩
theorem rule_e6a3cf3b0c02_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_e6a3cf3b0c02_31 s allSeen xs = positive check_e6a3cf3b0c02_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e6a3cf3b0c02_31 x) ∧
    (review check_e6a3cf3b0c02_31 s allSeen xs = negative check_e6a3cf3b0c02_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e6a3cf3b0c02_31 xs = .no) :=
  ⟨positive_iff check_e6a3cf3b0c02_31 s allSeen xs, negative_iff check_e6a3cf3b0c02_31 s allSeen xs⟩
example : tests check_e6a3cf3b0c02_31 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第三十四条（节选）　工会可以组织或者派出代表就涉及劳动者劳动权益的问题进行调查。
可选行为逐份记录核对
-/
def check_e6a3cf3b0c02_34 : Rule :=
  ⟨"工会", .permission, "组织或者派出代表就涉及劳动者劳动权益的问题进行调查"⟩
theorem rule_e6a3cf3b0c02_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_e6a3cf3b0c02_34 s allSeen xs = positive check_e6a3cf3b0c02_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e6a3cf3b0c02_34 x) ∧
    (review check_e6a3cf3b0c02_34 s allSeen xs = negative check_e6a3cf3b0c02_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e6a3cf3b0c02_34 xs = .no) :=
  ⟨positive_iff check_e6a3cf3b0c02_34 s allSeen xs, negative_iff check_e6a3cf3b0c02_34 s allSeen xs⟩
example : tests check_e6a3cf3b0c02_34 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第九条（节选）　省教育、人事行政部门应当根据教师队伍特点和需要制订全省各级各类学校教师专业技术职务的岗位设置与结构比例的意见。
义务履行逐份记录核对
-/
def check_cff8c7c62e58_9 : Rule :=
  ⟨"省教育、人事行政部门", .duty, "根据教师队伍特点和需要制订全省各级各类学校教师专业技术职务的岗位设置与结构比例的意见"⟩
theorem rule_cff8c7c62e58_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_cff8c7c62e58_9 s allSeen xs = positive check_cff8c7c62e58_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cff8c7c62e58_9 x) ∧
    (review check_cff8c7c62e58_9 s allSeen xs = negative check_cff8c7c62e58_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cff8c7c62e58_9 xs = .no) :=
  ⟨positive_iff check_cff8c7c62e58_9 s allSeen xs, negative_iff check_cff8c7c62e58_9 s allSeen xs⟩
example : tests check_cff8c7c62e58_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第十一条（节选）　父母或者其他监护人应当主动与学校沟通未成年人的学习、生活和身心健康状况，配合学校做好未成年人教育工作。
义务履行逐份记录核对
-/
def check_a6192947366f_11 : Rule :=
  ⟨"父母或者其他监护人", .duty, "主动与学校沟通未成年人的学习、生活和身心健康状况，配合学校做好未成年人教育工作"⟩
theorem rule_a6192947366f_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_a6192947366f_11 s allSeen xs = positive check_a6192947366f_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a6192947366f_11 x) ∧
    (review check_a6192947366f_11 s allSeen xs = negative check_a6192947366f_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a6192947366f_11 xs = .no) :=
  ⟨positive_iff check_a6192947366f_11 s allSeen xs, negative_iff check_a6192947366f_11 s allSeen xs⟩
example : tests check_a6192947366f_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第九条（节选）　各级国家机关、事业单位、社会团体应当重视和加强少数民族干部和专业技术人才的培养、选拔和使用。
义务履行逐份记录核对
-/
def check_1c6b2fd5b196_9 : Rule :=
  ⟨"各级国家机关、事业单位、社会团体", .duty, "重视和加强少数民族干部和专业技术人才的培养、选拔和使用"⟩
theorem rule_1c6b2fd5b196_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c6b2fd5b196_9 s allSeen xs = positive check_1c6b2fd5b196_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c6b2fd5b196_9 x) ∧
    (review check_1c6b2fd5b196_9 s allSeen xs = negative check_1c6b2fd5b196_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c6b2fd5b196_9 xs = .no) :=
  ⟨positive_iff check_1c6b2fd5b196_9 s allSeen xs, negative_iff check_1c6b2fd5b196_9 s allSeen xs⟩
example : tests check_1c6b2fd5b196_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第二十七条（节选）　各级人民政府应当扶持民族乡、民族村创办和改善各种文化、艺术、体育活动场所，实现民族村广播、电视全面覆盖；
义务履行逐份记录核对
-/
def check_1c6b2fd5b196_27 : Rule :=
  ⟨"各级人民政府", .duty, "扶持民族乡、民族村创办和改善各种文化、艺术、体育活动场所，实现民族村广播、电视全面覆盖"⟩
theorem rule_1c6b2fd5b196_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c6b2fd5b196_27 s allSeen xs = positive check_1c6b2fd5b196_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c6b2fd5b196_27 x) ∧
    (review check_1c6b2fd5b196_27 s allSeen xs = negative check_1c6b2fd5b196_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c6b2fd5b196_27 xs = .no) :=
  ⟨positive_iff check_1c6b2fd5b196_27 s allSeen xs, negative_iff check_1c6b2fd5b196_27 s allSeen xs⟩
example : tests check_1c6b2fd5b196_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第九条（节选）　县级以上地方总工会可以通过新闻媒体对侵害职工合法权益的重大事件及处置情况进行通报。
可选行为逐份记录核对
-/
def check_65c6174df4a3_9 : Rule :=
  ⟨"县级以上地方总工会", .permission, "通过新闻媒体对侵害职工合法权益的重大事件及处置情况进行通报"⟩
theorem rule_65c6174df4a3_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_65c6174df4a3_9 s allSeen xs = positive check_65c6174df4a3_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_65c6174df4a3_9 x) ∧
    (review check_65c6174df4a3_9 s allSeen xs = negative check_65c6174df4a3_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_65c6174df4a3_9 xs = .no) :=
  ⟨positive_iff check_65c6174df4a3_9 s allSeen xs, negative_iff check_65c6174df4a3_9 s allSeen xs⟩
example : tests check_65c6174df4a3_9 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第三十八条（节选）　公共文化场所、城乡社区、交通场站、广场公园、景区景点等场所的管理者或者经营者应当为开展志愿服务活动提供支持和帮助。
义务履行逐份记录核对
-/
def check_6a930fcade2b_38 : Rule :=
  ⟨"公共文化场所、城乡社区、交通场站、广场公园、景区景点等场所的管理者或者经营者", .duty, "为开展志愿服务活动提供支持和帮助"⟩
theorem rule_6a930fcade2b_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_6a930fcade2b_38 s allSeen xs = positive check_6a930fcade2b_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6a930fcade2b_38 x) ∧
    (review check_6a930fcade2b_38 s allSeen xs = negative check_6a930fcade2b_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6a930fcade2b_38 xs = .no) :=
  ⟨positive_iff check_6a930fcade2b_38 s allSeen xs, negative_iff check_6a930fcade2b_38 s allSeen xs⟩
example : tests check_6a930fcade2b_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第六十五条（节选）　司法机关和有关部门应当协同配合，推动解决刑满释放和接受社区矫正的未成年人在复学、升学、就业、生活保障等方面的问题，引导、帮助其回归社会。
义务履行逐份记录核对
-/
def check_db4030f7699c_65 : Rule :=
  ⟨"司法机关和有关部门", .duty, "协同配合，推动解决刑满释放和接受社区矫正的未成年人在复学、升学、就业、生活保障等方面的问题，引导、帮助其回归社会"⟩
theorem rule_db4030f7699c_65 (s allSeen : Fact) (xs : List Entry) :
    (review check_db4030f7699c_65 s allSeen xs = positive check_db4030f7699c_65.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_db4030f7699c_65 x) ∧
    (review check_db4030f7699c_65 s allSeen xs = negative check_db4030f7699c_65.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_db4030f7699c_65 xs = .no) :=
  ⟨positive_iff check_db4030f7699c_65 s allSeen xs, negative_iff check_db4030f7699c_65 s allSeen xs⟩
example : tests check_db4030f7699c_65 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第四十三条（节选）　省人民政府可以根据机关效能建设工作需要，制定本条例具体实施办法。
可选行为逐份记录核对
-/
def check_711703063382_43 : Rule :=
  ⟨"省人民政府", .permission, "根据机关效能建设工作需要，制定本条例具体实施办法"⟩
theorem rule_711703063382_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_711703063382_43 s allSeen xs = positive check_711703063382_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_711703063382_43 x) ∧
    (review check_711703063382_43 s allSeen xs = negative check_711703063382_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_711703063382_43 xs = .no) :=
  ⟨positive_iff check_711703063382_43 s allSeen xs, negative_iff check_711703063382_43 s allSeen xs⟩
example : tests check_711703063382_43 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第二十三条（节选）　工程建设相关主管部门应当对符合国家和省有关标准、规范的联合测绘成果予以认可。
义务履行逐份记录核对
-/
def check_5ca802163610_23 : Rule :=
  ⟨"工程建设相关主管部门", .duty, "对符合国家和省有关标准、规范的联合测绘成果予以认可"⟩
theorem rule_5ca802163610_23 (s allSeen : Fact) (xs : List Entry) :
    (review check_5ca802163610_23 s allSeen xs = positive check_5ca802163610_23.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5ca802163610_23 x) ∧
    (review check_5ca802163610_23 s allSeen xs = negative check_5ca802163610_23.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5ca802163610_23 xs = .no) :=
  ⟨positive_iff check_5ca802163610_23 s allSeen xs, negative_iff check_5ca802163610_23 s allSeen xs⟩
example : tests check_5ca802163610_23 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第八条（节选）　电信、环保、无线电管理等有关部门和新闻媒体、电信业务经营者，应当加强电信设施安全、电信电磁辐射等相关知识的宣传普及，增强全社会电信设施保护意识。
义务履行逐份记录核对
-/
def check_fdf5f53d1ffe_8 : Rule :=
  ⟨"电信、环保、无线电管理等有关部门和新闻媒体、电信业务经营者", .duty, "加强电信设施安全、电信电磁辐射等相关知识的宣传普及，增强全社会电信设施保护意识"⟩
theorem rule_fdf5f53d1ffe_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_fdf5f53d1ffe_8 s allSeen xs = positive check_fdf5f53d1ffe_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fdf5f53d1ffe_8 x) ∧
    (review check_fdf5f53d1ffe_8 s allSeen xs = negative check_fdf5f53d1ffe_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fdf5f53d1ffe_8 xs = .no) :=
  ⟨positive_iff check_fdf5f53d1ffe_8 s allSeen xs, negative_iff check_fdf5f53d1ffe_8 s allSeen xs⟩
example : tests check_fdf5f53d1ffe_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第七条（节选）　县级以上地方人民政府电力行政主管部门、新闻媒体、电力企业应当加强电力设施保护和安全、节约、科学用电的宣传和普及，增强全社会电力设施保护和供用电秩序维护的意识。
义务履行逐份记录核对
-/
def check_e3195043a382_7 : Rule :=
  ⟨"县级以上地方人民政府电力行政主管部门、新闻媒体、电力企业", .duty, "加强电力设施保护和安全、节约、科学用电的宣传和普及，增强全社会电力设施保护和供用电秩序维护的意识"⟩
theorem rule_e3195043a382_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_e3195043a382_7 s allSeen xs = positive check_e3195043a382_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e3195043a382_7 x) ∧
    (review check_e3195043a382_7 s allSeen xs = negative check_e3195043a382_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e3195043a382_7 xs = .no) :=
  ⟨positive_iff check_e3195043a382_7 s allSeen xs, negative_iff check_e3195043a382_7 s allSeen xs⟩
example : tests check_e3195043a382_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第二十二条（节选）　所在地县级地质矿产主管部门应具体标定其矿区范围，并监督采矿权人埋设界桩或设置地面标志。
义务履行逐份记录核对
-/
def check_db10386e0afb_22 : Rule :=
  ⟨"所在地县级地质矿产主管部门", .duty, "具体标定其矿区范围，并监督采矿权人埋设界桩或设置地面标志"⟩
theorem rule_db10386e0afb_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_db10386e0afb_22 s allSeen xs = positive check_db10386e0afb_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_db10386e0afb_22 x) ∧
    (review check_db10386e0afb_22 s allSeen xs = negative check_db10386e0afb_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_db10386e0afb_22 xs = .no) :=
  ⟨positive_iff check_db10386e0afb_22 s allSeen xs, negative_iff check_db10386e0afb_22 s allSeen xs⟩
example : tests check_db10386e0afb_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第十条（节选）　工会、共青团、妇联等社会团体应当根据全省社会科学普及规划，结合各自工作对象的特点组织开展社会科学普及活动。
义务履行逐份记录核对
-/
def check_aa9f8bfcad5f_10 : Rule :=
  ⟨"工会、共青团、妇联等社会团体", .duty, "根据全省社会科学普及规划，结合各自工作对象的特点组织开展社会科学普及活动"⟩
theorem rule_aa9f8bfcad5f_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_aa9f8bfcad5f_10 s allSeen xs = positive check_aa9f8bfcad5f_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_aa9f8bfcad5f_10 x) ∧
    (review check_aa9f8bfcad5f_10 s allSeen xs = negative check_aa9f8bfcad5f_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_aa9f8bfcad5f_10 xs = .no) :=
  ⟨positive_iff check_aa9f8bfcad5f_10 s allSeen xs, negative_iff check_aa9f8bfcad5f_10 s allSeen xs⟩
example : tests check_aa9f8bfcad5f_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第十三条（节选）　社会科学研究机构、高等院校应当结合自身学科优势，组织社会科学普及宣传和社会科学普及作品创作，支持和保障从事社会科学教学、研究人员开展社会科学普及活动。
义务履行逐份记录核对
-/
def check_aa9f8bfcad5f_13 : Rule :=
  ⟨"社会科学研究机构、高等院校", .duty, "结合自身学科优势，组织社会科学普及宣传和社会科学普及作品创作，支持和保障从事社会科学教学、研究人员开展社会科学普及活动"⟩
theorem rule_aa9f8bfcad5f_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_aa9f8bfcad5f_13 s allSeen xs = positive check_aa9f8bfcad5f_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_aa9f8bfcad5f_13 x) ∧
    (review check_aa9f8bfcad5f_13 s allSeen xs = negative check_aa9f8bfcad5f_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_aa9f8bfcad5f_13 xs = .no) :=
  ⟨positive_iff check_aa9f8bfcad5f_13 s allSeen xs, negative_iff check_aa9f8bfcad5f_13 s allSeen xs⟩
example : tests check_aa9f8bfcad5f_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853b3a21349
原文节选
第三条（节选）　企业应当为工会开展活动提供必要的物质条件和时间保证。
义务履行逐份记录核对
-/
def check_1c002fee1a01_3 : Rule :=
  ⟨"企业", .duty, "为工会开展活动提供必要的物质条件和时间保证"⟩
theorem rule_1c002fee1a01_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c002fee1a01_3 s allSeen xs = positive check_1c002fee1a01_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c002fee1a01_3 x) ∧
    (review check_1c002fee1a01_3 s allSeen xs = negative check_1c002fee1a01_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c002fee1a01_3 xs = .no) :=
  ⟨positive_iff check_1c002fee1a01_3 s allSeen xs, negative_iff check_1c002fee1a01_3 s allSeen xs⟩
example : tests check_1c002fee1a01_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853b3a21349
原文节选
第五条（节选）　私营企业工会可以在地方总工会指导下组成区域性或者行业性的私营企业工会联合会。
可选行为逐份记录核对
-/
def check_1c002fee1a01_5 : Rule :=
  ⟨"私营企业工会", .permission, "在地方总工会指导下组成区域性或者行业性的私营企业工会联合会"⟩
theorem rule_1c002fee1a01_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c002fee1a01_5 s allSeen xs = positive check_1c002fee1a01_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c002fee1a01_5 x) ∧
    (review check_1c002fee1a01_5 s allSeen xs = negative check_1c002fee1a01_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c002fee1a01_5 xs = .no) :=
  ⟨positive_iff check_1c002fee1a01_5 s allSeen xs, negative_iff check_1c002fee1a01_5 s allSeen xs⟩
example : tests check_1c002fee1a01_5 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《福建省私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853b3a21349
原文节选
第七条（节选）　私营企业工会联合会或者联合基层工会可以与相对应的企业签订区域性或者行业性的集体合同。
可选行为逐份记录核对
-/
def check_1c002fee1a01_7 : Rule :=
  ⟨"私营企业工会联合会或者联合基层工会", .permission, "与相对应的企业签订区域性或者行业性的集体合同"⟩
theorem rule_1c002fee1a01_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c002fee1a01_7 s allSeen xs = positive check_1c002fee1a01_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c002fee1a01_7 x) ∧
    (review check_1c002fee1a01_7 s allSeen xs = negative check_1c002fee1a01_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c002fee1a01_7 xs = .no) :=
  ⟨positive_iff check_1c002fee1a01_7 s allSeen xs, negative_iff check_1c002fee1a01_7 s allSeen xs⟩
example : tests check_1c002fee1a01_7 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第二十五条（节选）　出租汽车客运经营者应当在车籍所在地交通运输主管部门规定的区域内经营；
义务履行逐份记录核对
-/
def check_5a4237eca946_25 : Rule :=
  ⟨"出租汽车客运经营者", .duty, "在车籍所在地交通运输主管部门规定的区域内经营"⟩
theorem rule_5a4237eca946_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_5a4237eca946_25 s allSeen xs = positive check_5a4237eca946_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5a4237eca946_25 x) ∧
    (review check_5a4237eca946_25 s allSeen xs = negative check_5a4237eca946_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5a4237eca946_25 xs = .no) :=
  ⟨positive_iff check_5a4237eca946_25 s allSeen xs, negative_iff check_5a4237eca946_25 s allSeen xs⟩
example : tests check_5a4237eca946_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第八条（节选）　学校应当建立健全与未成年学生的父母或者其他监护人的联系沟通机制。
义务履行逐份记录核对
-/
def check_9e5c80193a1b_8 : Rule :=
  ⟨"学校", .duty, "建立健全与未成年学生的父母或者其他监护人的联系沟通机制"⟩
theorem rule_9e5c80193a1b_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_9e5c80193a1b_8 s allSeen xs = positive check_9e5c80193a1b_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9e5c80193a1b_8 x) ∧
    (review check_9e5c80193a1b_8 s allSeen xs = negative check_9e5c80193a1b_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9e5c80193a1b_8 xs = .no) :=
  ⟨positive_iff check_9e5c80193a1b_8 s allSeen xs, negative_iff check_9e5c80193a1b_8 s allSeen xs⟩
example : tests check_9e5c80193a1b_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第二十二条（节选）　执行机关应当创设远程视频等多种探视途径，为父母或者其他监护人提供探视便利条件。
义务履行逐份记录核对
-/
def check_9e5c80193a1b_22 : Rule :=
  ⟨"执行机关", .duty, "创设远程视频等多种探视途径，为父母或者其他监护人提供探视便利条件"⟩
theorem rule_9e5c80193a1b_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_9e5c80193a1b_22 s allSeen xs = positive check_9e5c80193a1b_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9e5c80193a1b_22 x) ∧
    (review check_9e5c80193a1b_22 s allSeen xs = negative check_9e5c80193a1b_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9e5c80193a1b_22 xs = .no) :=
  ⟨positive_iff check_9e5c80193a1b_22 s allSeen xs, negative_iff check_9e5c80193a1b_22 s allSeen xs⟩
example : tests check_9e5c80193a1b_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
