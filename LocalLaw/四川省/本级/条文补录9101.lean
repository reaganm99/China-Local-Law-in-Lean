import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第九条（节选）　代表可以被推选或者应邀列席大会主席团会议、专门委员会会议，发表意见。
可选行为逐份记录核对
-/
def check_2b47bed82cb9_9 : Rule :=
  ⟨"代表", .permission, "被推选或者应邀列席大会主席团会议、专门委员会会议，发表意见"⟩
theorem rule_2b47bed82cb9_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_2b47bed82cb9_9 s allSeen xs = positive check_2b47bed82cb9_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2b47bed82cb9_9 x) ∧
    (review check_2b47bed82cb9_9 s allSeen xs = negative check_2b47bed82cb9_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2b47bed82cb9_9 xs = .no) :=
  ⟨positive_iff check_2b47bed82cb9_9 s allSeen xs, negative_iff check_2b47bed82cb9_9 s allSeen xs⟩
example : tests check_2b47bed82cb9_9 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第六条（节选）　工会、共产主义青年团以及其它社会团体应当在各自的职责范围内，做好妇女权益的保障工作。
义务履行逐份记录核对
-/
def check_b7a8eaecd83d_6 : Rule :=
  ⟨"工会、共产主义青年团以及其它社会团体", .duty, "在各自的职责范围内，做好妇女权益的保障工作"⟩
theorem rule_b7a8eaecd83d_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_b7a8eaecd83d_6 s allSeen xs = positive check_b7a8eaecd83d_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b7a8eaecd83d_6 x) ∧
    (review check_b7a8eaecd83d_6 s allSeen xs = negative check_b7a8eaecd83d_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b7a8eaecd83d_6 xs = .no) :=
  ⟨positive_iff check_b7a8eaecd83d_6 s allSeen xs, negative_iff check_b7a8eaecd83d_6 s allSeen xs⟩
example : tests check_b7a8eaecd83d_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第十五条（节选）　社区工会可以设专职或者兼职工会工作人员。
可选行为逐份记录核对
-/
def check_77dc3832dd4d_15 : Rule :=
  ⟨"社区工会", .permission, "设专职或者兼职工会工作人员"⟩
theorem rule_77dc3832dd4d_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_77dc3832dd4d_15 s allSeen xs = positive check_77dc3832dd4d_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_77dc3832dd4d_15 x) ∧
    (review check_77dc3832dd4d_15 s allSeen xs = negative check_77dc3832dd4d_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_77dc3832dd4d_15 xs = .no) :=
  ⟨positive_iff check_77dc3832dd4d_15 s allSeen xs, negative_iff check_77dc3832dd4d_15 s allSeen xs⟩
example : tests check_77dc3832dd4d_15 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第三条（节选）　教师应忠诚于人民的教育事业，为人师表。
义务履行逐份记录核对
-/
def check_76e25cb8a3bc_3 : Rule :=
  ⟨"教师", .duty, "忠诚于人民的教育事业，为人师表"⟩
theorem rule_76e25cb8a3bc_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_76e25cb8a3bc_3 s allSeen xs = positive check_76e25cb8a3bc_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76e25cb8a3bc_3 x) ∧
    (review check_76e25cb8a3bc_3 s allSeen xs = negative check_76e25cb8a3bc_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76e25cb8a3bc_3 xs = .no) :=
  ⟨positive_iff check_76e25cb8a3bc_3 s allSeen xs, negative_iff check_76e25cb8a3bc_3 s allSeen xs⟩
example : tests check_76e25cb8a3bc_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第六条（节选）　学校和其他教育机构应建立健全教职工代表大会制度，保障教师通过教职工代表大会参与本单位的民主管理和民主监督。
义务履行逐份记录核对
-/
def check_76e25cb8a3bc_6 : Rule :=
  ⟨"学校和其他教育机构", .duty, "建立健全教职工代表大会制度，保障教师通过教职工代表大会参与本单位的民主管理和民主监督"⟩
theorem rule_76e25cb8a3bc_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_76e25cb8a3bc_6 s allSeen xs = positive check_76e25cb8a3bc_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76e25cb8a3bc_6 x) ∧
    (review check_76e25cb8a3bc_6 s allSeen xs = negative check_76e25cb8a3bc_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76e25cb8a3bc_6 xs = .no) :=
  ⟨positive_iff check_76e25cb8a3bc_6 s allSeen xs, negative_iff check_76e25cb8a3bc_6 s allSeen xs⟩
example : tests check_76e25cb8a3bc_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第十四条（节选）　县级以上各级政府应结合本地实际，制定鼓励教师终身从事教育工作的具体办法。
义务履行逐份记录核对
-/
def check_76e25cb8a3bc_14 : Rule :=
  ⟨"县级以上各级政府", .duty, "结合本地实际，制定鼓励教师终身从事教育工作的具体办法"⟩
theorem rule_76e25cb8a3bc_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_76e25cb8a3bc_14 s allSeen xs = positive check_76e25cb8a3bc_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76e25cb8a3bc_14 x) ∧
    (review check_76e25cb8a3bc_14 s allSeen xs = negative check_76e25cb8a3bc_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76e25cb8a3bc_14 xs = .no) :=
  ⟨positive_iff check_76e25cb8a3bc_14 s allSeen xs, negative_iff check_76e25cb8a3bc_14 s allSeen xs⟩
example : tests check_76e25cb8a3bc_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第十六条（节选）　地方各级教育行政部门及学校应按照培训与使用相结合的原则制定教师培训规划和计划，安排教师参加进修培训。
义务履行逐份记录核对
-/
def check_76e25cb8a3bc_16 : Rule :=
  ⟨"地方各级教育行政部门及学校", .duty, "按照培训与使用相结合的原则制定教师培训规划和计划，安排教师参加进修培训"⟩
theorem rule_76e25cb8a3bc_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_76e25cb8a3bc_16 s allSeen xs = positive check_76e25cb8a3bc_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76e25cb8a3bc_16 x) ∧
    (review check_76e25cb8a3bc_16 s allSeen xs = negative check_76e25cb8a3bc_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76e25cb8a3bc_16 xs = .no) :=
  ⟨positive_iff check_76e25cb8a3bc_16 s allSeen xs, negative_iff check_76e25cb8a3bc_16 s allSeen xs⟩
example : tests check_76e25cb8a3bc_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第十七条（节选）　地方各级人民政府应制定鼓励优秀青年报考师范院校的办法。
义务履行逐份记录核对
-/
def check_76e25cb8a3bc_17 : Rule :=
  ⟨"地方各级人民政府", .duty, "制定鼓励优秀青年报考师范院校的办法"⟩
theorem rule_76e25cb8a3bc_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_76e25cb8a3bc_17 s allSeen xs = positive check_76e25cb8a3bc_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76e25cb8a3bc_17 x) ∧
    (review check_76e25cb8a3bc_17 s allSeen xs = negative check_76e25cb8a3bc_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76e25cb8a3bc_17 xs = .no) :=
  ⟨positive_iff check_76e25cb8a3bc_17 s allSeen xs, negative_iff check_76e25cb8a3bc_17 s allSeen xs⟩
example : tests check_76e25cb8a3bc_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第二十七条（节选）　各级人民政府应划拨专款和多渠道筹措住房建设资金，加快教师住房建设，使城镇教师住房平均水平高于当地城镇人均居住面积及成套率的平均水平。
义务履行逐份记录核对
-/
def check_76e25cb8a3bc_27 : Rule :=
  ⟨"各级人民政府", .duty, "划拨专款和多渠道筹措住房建设资金，加快教师住房建设，使城镇教师住房平均水平高于当地城镇人均居住面积及成套率的平均水平"⟩
theorem rule_76e25cb8a3bc_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_76e25cb8a3bc_27 s allSeen xs = positive check_76e25cb8a3bc_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76e25cb8a3bc_27 x) ∧
    (review check_76e25cb8a3bc_27 s allSeen xs = negative check_76e25cb8a3bc_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76e25cb8a3bc_27 xs = .no) :=
  ⟨positive_iff check_76e25cb8a3bc_27 s allSeen xs, negative_iff check_76e25cb8a3bc_27 s allSeen xs⟩
example : tests check_76e25cb8a3bc_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第三十九条（节选）　各级人民政府教育督导机构，应将执行《教师法》的情况作为对下级政府和学校进行督导评估的重要内容。
义务履行逐份记录核对
-/
def check_76e25cb8a3bc_39 : Rule :=
  ⟨"各级人民政府教育督导机构", .duty, "将执行《教师法》的情况作为对下级政府和学校进行督导评估的重要内容"⟩
theorem rule_76e25cb8a3bc_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_76e25cb8a3bc_39 s allSeen xs = positive check_76e25cb8a3bc_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_76e25cb8a3bc_39 x) ∧
    (review check_76e25cb8a3bc_39 s allSeen xs = negative check_76e25cb8a3bc_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_76e25cb8a3bc_39 xs = .no) :=
  ⟨positive_iff check_76e25cb8a3bc_39 s allSeen xs, negative_iff check_76e25cb8a3bc_39 s allSeen xs⟩
example : tests check_76e25cb8a3bc_39 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第三条（节选）　县级以上地方人民政府应把渔业生产纳入国民经济和社会发展计划；
义务履行逐份记录核对
-/
def check_9fa4ccb2e777_3 : Rule :=
  ⟨"县级以上地方人民政府", .duty, "把渔业生产纳入国民经济和社会发展计划"⟩
theorem rule_9fa4ccb2e777_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_9fa4ccb2e777_3 s allSeen xs = positive check_9fa4ccb2e777_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9fa4ccb2e777_3 x) ∧
    (review check_9fa4ccb2e777_3 s allSeen xs = negative check_9fa4ccb2e777_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9fa4ccb2e777_3 xs = .no) :=
  ⟨positive_iff check_9fa4ccb2e777_3 s allSeen xs, negative_iff check_9fa4ccb2e777_3 s allSeen xs⟩
example : tests check_9fa4ccb2e777_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第十八条（节选）　省人民政府应根据捕捞量低于渔业资源增长量的原则确定全省重要江河、湖泊的捕捞限额总量。
义务履行逐份记录核对
-/
def check_9fa4ccb2e777_18 : Rule :=
  ⟨"省人民政府", .duty, "根据捕捞量低于渔业资源增长量的原则确定全省重要江河、湖泊的捕捞限额总量"⟩
theorem rule_9fa4ccb2e777_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_9fa4ccb2e777_18 s allSeen xs = positive check_9fa4ccb2e777_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9fa4ccb2e777_18 x) ∧
    (review check_9fa4ccb2e777_18 s allSeen xs = negative check_9fa4ccb2e777_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9fa4ccb2e777_18 xs = .no) :=
  ⟨positive_iff check_9fa4ccb2e777_18 s allSeen xs, negative_iff check_9fa4ccb2e777_18 s allSeen xs⟩
example : tests check_9fa4ccb2e777_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第十九条（节选）　领取捕捞许可证的单位和个人应按规定到发证机关年审。
义务履行逐份记录核对
-/
def check_9fa4ccb2e777_19 : Rule :=
  ⟨"领取捕捞许可证的单位和个人", .duty, "按规定到发证机关年审"⟩
theorem rule_9fa4ccb2e777_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_9fa4ccb2e777_19 s allSeen xs = positive check_9fa4ccb2e777_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9fa4ccb2e777_19 x) ∧
    (review check_9fa4ccb2e777_19 s allSeen xs = negative check_9fa4ccb2e777_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9fa4ccb2e777_19 xs = .no) :=
  ⟨positive_iff check_9fa4ccb2e777_19 s allSeen xs, negative_iff check_9fa4ccb2e777_19 s allSeen xs⟩
example : tests check_9fa4ccb2e777_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第四条（节选）　各级人民政府应加强对本行政区域内矿山安全工作的领导，及时处理矿山安全工作重大事项，并督促有关部门和矿山企业执行矿山安全法律、法规。
义务履行逐份记录核对
-/
def check_c96271d04ce1_4 : Rule :=
  ⟨"各级人民政府", .duty, "加强对本行政区域内矿山安全工作的领导，及时处理矿山安全工作重大事项，并督促有关部门和矿山企业执行矿山安全法律、法规"⟩
theorem rule_c96271d04ce1_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_c96271d04ce1_4 s allSeen xs = positive check_c96271d04ce1_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c96271d04ce1_4 x) ∧
    (review check_c96271d04ce1_4 s allSeen xs = negative check_c96271d04ce1_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c96271d04ce1_4 xs = .no) :=
  ⟨positive_iff check_c96271d04ce1_4 s allSeen xs, negative_iff check_c96271d04ce1_4 s allSeen xs⟩
example : tests check_c96271d04ce1_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第十二条（节选）　矿山企业应加强对职工的安全教育和培训，并将教育、培训情况报矿山企业主管部门和劳动行政部门备案。
义务履行逐份记录核对
-/
def check_c96271d04ce1_12 : Rule :=
  ⟨"矿山企业", .duty, "加强对职工的安全教育和培训，并将教育、培训情况报矿山企业主管部门和劳动行政部门备案"⟩
theorem rule_c96271d04ce1_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_c96271d04ce1_12 s allSeen xs = positive check_c96271d04ce1_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c96271d04ce1_12 x) ∧
    (review check_c96271d04ce1_12 s allSeen xs = negative check_c96271d04ce1_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c96271d04ce1_12 xs = .no) :=
  ⟨positive_iff check_c96271d04ce1_12 s allSeen xs, negative_iff check_c96271d04ce1_12 s allSeen xs⟩
example : tests check_c96271d04ce1_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第三条（节选）　生产者应建立健全产品质量管理制度，销售者应建立健全进货检查验收制度。
义务履行逐份记录核对
-/
def check_cbb4cd943c9c_3 : Rule :=
  ⟨"生产者", .duty, "建立健全产品质量管理制度，销售者应建立健全进货检查验收制度"⟩
theorem rule_cbb4cd943c9c_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_cbb4cd943c9c_3 s allSeen xs = positive check_cbb4cd943c9c_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cbb4cd943c9c_3 x) ∧
    (review check_cbb4cd943c9c_3 s allSeen xs = negative check_cbb4cd943c9c_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cbb4cd943c9c_3 xs = .no) :=
  ⟨positive_iff check_cbb4cd943c9c_3 s allSeen xs, negative_iff check_cbb4cd943c9c_3 s allSeen xs⟩
example : tests check_cbb4cd943c9c_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266268fe1063
原文节选
第十五条（节选）　常务委员会组成人员应当加强和改进调查研究，深入实际、深入基层、深入群众，努力掌握实情、找准问题；
义务履行逐份记录核对
-/
def check_33c9f98c0d95_15 : Rule :=
  ⟨"常务委员会组成人员", .duty, "加强和改进调查研究，深入实际、深入基层、深入群众，努力掌握实情、找准问题"⟩
theorem rule_33c9f98c0d95_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_33c9f98c0d95_15 s allSeen xs = positive check_33c9f98c0d95_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_33c9f98c0d95_15 x) ∧
    (review check_33c9f98c0d95_15 s allSeen xs = negative check_33c9f98c0d95_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_33c9f98c0d95_15 xs = .no) :=
  ⟨positive_iff check_33c9f98c0d95_15 s allSeen xs, negative_iff check_33c9f98c0d95_15 s allSeen xs⟩
example : tests check_33c9f98c0d95_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第五十条（节选）　常务委员会组成人员应当按表决器。
义务履行逐份记录核对
-/
def check_ccd1be703674_50 : Rule :=
  ⟨"常务委员会组成人员", .duty, "按表决器"⟩
theorem rule_ccd1be703674_50 (s allSeen : Fact) (xs : List Entry) :
    (review check_ccd1be703674_50 s allSeen xs = positive check_ccd1be703674_50.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ccd1be703674_50 x) ∧
    (review check_ccd1be703674_50 s allSeen xs = negative check_ccd1be703674_50.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ccd1be703674_50 xs = .no) :=
  ⟨positive_iff check_ccd1be703674_50 s allSeen xs, negative_iff check_ccd1be703674_50 s allSeen xs⟩
example : tests check_ccd1be703674_50 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第二十五条（节选）　财政、审计部门应加强对行政性、事业性收费收支情况的监督。
义务履行逐份记录核对
-/
def check_b18bf3acba7a_25 : Rule :=
  ⟨"财政、审计部门", .duty, "加强对行政性、事业性收费收支情况的监督"⟩
theorem rule_b18bf3acba7a_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_b18bf3acba7a_25 s allSeen xs = positive check_b18bf3acba7a_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b18bf3acba7a_25 x) ∧
    (review check_b18bf3acba7a_25 s allSeen xs = negative check_b18bf3acba7a_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b18bf3acba7a_25 xs = .no) :=
  ⟨positive_iff check_b18bf3acba7a_25 s allSeen xs, negative_iff check_b18bf3acba7a_25 s allSeen xs⟩
example : tests check_b18bf3acba7a_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第二十七条（节选）　计划、财政等综合部门应在各自职责范围内，采取宏观调控措施，保证市场价格总水平控制目标的实现。
义务履行逐份记录核对
-/
def check_b18bf3acba7a_27 : Rule :=
  ⟨"计划、财政等综合部门", .duty, "在各自职责范围内，采取宏观调控措施，保证市场价格总水平控制目标的实现"⟩
theorem rule_b18bf3acba7a_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_b18bf3acba7a_27 s allSeen xs = positive check_b18bf3acba7a_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b18bf3acba7a_27 x) ∧
    (review check_b18bf3acba7a_27 s allSeen xs = negative check_b18bf3acba7a_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b18bf3acba7a_27 xs = .no) :=
  ⟨positive_iff check_b18bf3acba7a_27 s allSeen xs, negative_iff check_b18bf3acba7a_27 s allSeen xs⟩
example : tests check_b18bf3acba7a_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第二十九条（节选）　县级以上人民政府应加强对各项价格调节基金和风险基金的管理。
义务履行逐份记录核对
-/
def check_b18bf3acba7a_29 : Rule :=
  ⟨"县级以上人民政府", .duty, "加强对各项价格调节基金和风险基金的管理"⟩
theorem rule_b18bf3acba7a_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_b18bf3acba7a_29 s allSeen xs = positive check_b18bf3acba7a_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b18bf3acba7a_29 x) ∧
    (review check_b18bf3acba7a_29 s allSeen xs = negative check_b18bf3acba7a_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b18bf3acba7a_29 xs = .no) :=
  ⟨positive_iff check_b18bf3acba7a_29 s allSeen xs, negative_iff check_b18bf3acba7a_29 s allSeen xs⟩
example : tests check_b18bf3acba7a_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第四条（节选）　机关、企事业单位和基层组织应当对见义勇为进行表彰和奖励。
义务履行逐份记录核对
-/
def check_4596a561c399_4 : Rule :=
  ⟨"机关、企事业单位和基层组织", .duty, "对见义勇为进行表彰和奖励"⟩
theorem rule_4596a561c399_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_4596a561c399_4 s allSeen xs = positive check_4596a561c399_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4596a561c399_4 x) ∧
    (review check_4596a561c399_4 s allSeen xs = negative check_4596a561c399_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4596a561c399_4 xs = .no) :=
  ⟨positive_iff check_4596a561c399_4 s allSeen xs, negative_iff check_4596a561c399_4 s allSeen xs⟩
example : tests check_4596a561c399_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第九条（节选）　体育主管部门应当结合本地实际制定实施细则，推进全民健身活动的开展。
义务履行逐份记录核对
-/
def check_b9927828a38e_9 : Rule :=
  ⟨"体育主管部门", .duty, "结合本地实际制定实施细则，推进全民健身活动的开展"⟩
theorem rule_b9927828a38e_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_b9927828a38e_9 s allSeen xs = positive check_b9927828a38e_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b9927828a38e_9 x) ∧
    (review check_b9927828a38e_9 s allSeen xs = negative check_b9927828a38e_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b9927828a38e_9 xs = .no) :=
  ⟨positive_iff check_b9927828a38e_9 s allSeen xs, negative_iff check_b9927828a38e_9 s allSeen xs⟩
example : tests check_b9927828a38e_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第十三条（节选）　机关、企业事业单位、社会团体和其他组织应当举办形式多样、健康文明的群众性体育健身活动。
义务履行逐份记录核对
-/
def check_b9927828a38e_13 : Rule :=
  ⟨"机关、企业事业单位、社会团体和其他组织", .duty, "举办形式多样、健康文明的群众性体育健身活动"⟩
theorem rule_b9927828a38e_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_b9927828a38e_13 s allSeen xs = positive check_b9927828a38e_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b9927828a38e_13 x) ∧
    (review check_b9927828a38e_13 s allSeen xs = negative check_b9927828a38e_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b9927828a38e_13 xs = .no) :=
  ⟨positive_iff check_b9927828a38e_13 s allSeen xs, negative_iff check_b9927828a38e_13 s allSeen xs⟩
example : tests check_b9927828a38e_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第十四条（节选）　地方各级人民政府应根据全省农村机电提灌总体规划实施的需要，逐步增加对农村机电提灌建设的投入，引导和鼓励多层次、多渠道筹集农村机电提灌建设和发展的资金。
义务履行逐份记录核对
-/
def check_b6471b7a2ca4_14 : Rule :=
  ⟨"地方各级人民政府", .duty, "根据全省农村机电提灌总体规划实施的需要，逐步增加对农村机电提灌建设的投入，引导和鼓励多层次、多渠道筹集农村机电提灌建设和发展的资金"⟩
theorem rule_b6471b7a2ca4_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_b6471b7a2ca4_14 s allSeen xs = positive check_b6471b7a2ca4_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b6471b7a2ca4_14 x) ∧
    (review check_b6471b7a2ca4_14 s allSeen xs = negative check_b6471b7a2ca4_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b6471b7a2ca4_14 xs = .no) :=
  ⟨positive_iff check_b6471b7a2ca4_14 s allSeen xs, negative_iff check_b6471b7a2ca4_14 s allSeen xs⟩
example : tests check_b6471b7a2ca4_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第十六条（节选）　县级以上地方各级人民代表大会常务委员会应当在每年第一季度通过公报和门户网站向社会公布上一年度备案登记的规范性文件目录。
义务履行逐份记录核对
-/
def check_7247cfc6f78e_16 : Rule :=
  ⟨"县级以上地方各级人民代表大会常务委员会", .duty, "在每年第一季度通过公报和门户网站向社会公布上一年度备案登记的规范性文件目录"⟩
theorem rule_7247cfc6f78e_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_7247cfc6f78e_16 s allSeen xs = positive check_7247cfc6f78e_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7247cfc6f78e_16 x) ∧
    (review check_7247cfc6f78e_16 s allSeen xs = negative check_7247cfc6f78e_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7247cfc6f78e_16 xs = .no) :=
  ⟨positive_iff check_7247cfc6f78e_16 s allSeen xs, negative_iff check_7247cfc6f78e_16 s allSeen xs⟩
example : tests check_7247cfc6f78e_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第十四条（节选）　招标人应根据国家规定和招标项目情况对潜在投标人或投标人进行资格审查。
义务履行逐份记录核对
-/
def check_14484e8f536d_14 : Rule :=
  ⟨"招标人", .duty, "根据国家规定和招标项目情况对潜在投标人或投标人进行资格审查"⟩
theorem rule_14484e8f536d_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_14484e8f536d_14 s allSeen xs = positive check_14484e8f536d_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_14484e8f536d_14 x) ∧
    (review check_14484e8f536d_14 s allSeen xs = negative check_14484e8f536d_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_14484e8f536d_14 xs = .no) :=
  ⟨positive_iff check_14484e8f536d_14 s allSeen xs, negative_iff check_14484e8f536d_14 s allSeen xs⟩
example : tests check_14484e8f536d_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第三十二条（节选）　城市建成区内的大气污染严重企业，应当有计划地逐步搬迁、改造、转型退出或者依法关闭。
义务履行逐份记录核对
-/
def check_f8489137bad8_32 : Rule :=
  ⟨"城市建成区内的大气污染严重企业", .duty, "有计划地逐步搬迁、改造、转型退出或者依法关闭"⟩
theorem rule_f8489137bad8_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_f8489137bad8_32 s allSeen xs = positive check_f8489137bad8_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f8489137bad8_32 x) ∧
    (review check_f8489137bad8_32 s allSeen xs = negative check_f8489137bad8_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f8489137bad8_32 xs = .no) :=
  ⟨positive_iff check_f8489137bad8_32 s allSeen xs, negative_iff check_f8489137bad8_32 s allSeen xs⟩
example : tests check_f8489137bad8_32 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第十条（节选）　县级以上林业主管部门应根据总体设计编制实施方案，报上一级林业主管部门审批。
义务履行逐份记录核对
-/
def check_0b15e21c1158_10 : Rule :=
  ⟨"县级以上林业主管部门", .duty, "根据总体设计编制实施方案，报上一级林业主管部门审批"⟩
theorem rule_0b15e21c1158_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_0b15e21c1158_10 s allSeen xs = positive check_0b15e21c1158_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0b15e21c1158_10 x) ∧
    (review check_0b15e21c1158_10 s allSeen xs = negative check_0b15e21c1158_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0b15e21c1158_10 xs = .no) :=
  ⟨positive_iff check_0b15e21c1158_10 s allSeen xs, negative_iff check_0b15e21c1158_10 s allSeen xs⟩
example : tests check_0b15e21c1158_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第十五条（节选）　县级林业主管部门、国有森林经营单位和乡(镇)人民政府应当大力发展薪炭林。
义务履行逐份记录核对
-/
def check_0b15e21c1158_15 : Rule :=
  ⟨"县级林业主管部门、国有森林经营单位和乡(镇)人民政府", .duty, "大力发展薪炭林"⟩
theorem rule_0b15e21c1158_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_0b15e21c1158_15 s allSeen xs = positive check_0b15e21c1158_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0b15e21c1158_15 x) ∧
    (review check_0b15e21c1158_15 s allSeen xs = negative check_0b15e21c1158_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0b15e21c1158_15 xs = .no) :=
  ⟨positive_iff check_0b15e21c1158_15 s allSeen xs, negative_iff check_0b15e21c1158_15 s allSeen xs⟩
example : tests check_0b15e21c1158_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第三十一条（节选）　森林经营单位、集体经济组织和个人，可以按照天然林保护规划因地制宜地开展种植、养殖、森林旅游等多种经营活动。
可选行为逐份记录核对
-/
def check_0b15e21c1158_31 : Rule :=
  ⟨"森林经营单位、集体经济组织和个人", .permission, "按照天然林保护规划因地制宜地开展种植、养殖、森林旅游等多种经营活动"⟩
theorem rule_0b15e21c1158_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_0b15e21c1158_31 s allSeen xs = positive check_0b15e21c1158_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0b15e21c1158_31 x) ∧
    (review check_0b15e21c1158_31 s allSeen xs = negative check_0b15e21c1158_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0b15e21c1158_31 xs = .no) :=
  ⟨positive_iff check_0b15e21c1158_31 s allSeen xs, negative_iff check_0b15e21c1158_31 s allSeen xs⟩
example : tests check_0b15e21c1158_31 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第三条（节选）　单位和职工应依法履行缴纳失业保险费的义务；
义务履行逐份记录核对
-/
def check_de1a15ab58c6_3 : Rule :=
  ⟨"单位和职工", .duty, "依法履行缴纳失业保险费的义务"⟩
theorem rule_de1a15ab58c6_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_de1a15ab58c6_3 s allSeen xs = positive check_de1a15ab58c6_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_de1a15ab58c6_3 x) ∧
    (review check_de1a15ab58c6_3 s allSeen xs = negative check_de1a15ab58c6_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_de1a15ab58c6_3 xs = .no) :=
  ⟨positive_iff check_de1a15ab58c6_3 s allSeen xs, negative_iff check_de1a15ab58c6_3 s allSeen xs⟩
example : tests check_de1a15ab58c6_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第四十四条（节选）　高等学校、职业院校和职业技能培训机构应当开设包括职业道德及行为规范、职业规划和就业创业指导等内容的课程，引导学生树立正确的就业创业观念，培养学生的创新思维和创业精神。
义务履行逐份记录核对
-/
def check_d6911ad3f3a7_44 : Rule :=
  ⟨"高等学校、职业院校和职业技能培训机构", .duty, "开设包括职业道德及行为规范、职业规划和就业创业指导等内容的课程，引导学生树立正确的就业创业观念，培养学生的创新思维和创业精神"⟩
theorem rule_d6911ad3f3a7_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_d6911ad3f3a7_44 s allSeen xs = positive check_d6911ad3f3a7_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d6911ad3f3a7_44 x) ∧
    (review check_d6911ad3f3a7_44 s allSeen xs = negative check_d6911ad3f3a7_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d6911ad3f3a7_44 xs = .no) :=
  ⟨positive_iff check_d6911ad3f3a7_44 s allSeen xs, negative_iff check_d6911ad3f3a7_44 s allSeen xs⟩
example : tests check_d6911ad3f3a7_44 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第四条（节选）　各级人民政府应重点支持农村广播电视事业的发展，扶持少数民族和边远贫困地区发展广播电视事业。
义务履行逐份记录核对
-/
def check_e334d9eded5e_4 : Rule :=
  ⟨"各级人民政府", .duty, "重点支持农村广播电视事业的发展，扶持少数民族和边远贫困地区发展广播电视事业"⟩
theorem rule_e334d9eded5e_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_e334d9eded5e_4 s allSeen xs = positive check_e334d9eded5e_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e334d9eded5e_4 x) ∧
    (review check_e334d9eded5e_4 s allSeen xs = negative check_e334d9eded5e_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e334d9eded5e_4 xs = .no) :=
  ⟨positive_iff check_e334d9eded5e_4 s allSeen xs, negative_iff check_e334d9eded5e_4 s allSeen xs⟩
example : tests check_e334d9eded5e_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第十五条（节选）　县级以上地方人民政府征兵办公室应当适时调整充实工作人员，开展征兵业务培训；
义务履行逐份记录核对
-/
def check_426e0aff018a_15 : Rule :=
  ⟨"县级以上地方人民政府征兵办公室", .duty, "适时调整充实工作人员，开展征兵业务培训"⟩
theorem rule_426e0aff018a_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_426e0aff018a_15 s allSeen xs = positive check_426e0aff018a_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_426e0aff018a_15 x) ∧
    (review check_426e0aff018a_15 s allSeen xs = negative check_426e0aff018a_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_426e0aff018a_15 xs = .no) :=
  ⟨positive_iff check_426e0aff018a_15 s allSeen xs, negative_iff check_426e0aff018a_15 s allSeen xs⟩
example : tests check_426e0aff018a_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d
原文节选
第五条（节选）　市（州）、县（市、区）人民政府应当根据科技创新中心建设规划，结合区域优势和产业特点，明确本行政区域内的重点任务和具体举措。
义务履行逐份记录核对
-/
def check_9d06f69eb09e_5 : Rule :=
  ⟨"市（州）、县（市、区）人民政府", .duty, "根据科技创新中心建设规划，结合区域优势和产业特点，明确本行政区域内的重点任务和具体举措"⟩
theorem rule_9d06f69eb09e_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_9d06f69eb09e_5 s allSeen xs = positive check_9d06f69eb09e_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9d06f69eb09e_5 x) ∧
    (review check_9d06f69eb09e_5 s allSeen xs = negative check_9d06f69eb09e_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9d06f69eb09e_5 xs = .no) :=
  ⟨positive_iff check_9d06f69eb09e_5 s allSeen xs, negative_iff check_9d06f69eb09e_5 s allSeen xs⟩
example : tests check_9d06f69eb09e_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第十六条（节选）　航空护林服务区的地方人民政府应当配合、支持航空护林工作。
义务履行逐份记录核对
-/
def check_b96fa3783d71_16 : Rule :=
  ⟨"航空护林服务区的地方人民政府", .duty, "配合、支持航空护林工作"⟩
theorem rule_b96fa3783d71_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_b96fa3783d71_16 s allSeen xs = positive check_b96fa3783d71_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b96fa3783d71_16 x) ∧
    (review check_b96fa3783d71_16 s allSeen xs = negative check_b96fa3783d71_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b96fa3783d71_16 xs = .no) :=
  ⟨positive_iff check_b96fa3783d71_16 s allSeen xs, negative_iff check_b96fa3783d71_16 s allSeen xs⟩
example : tests check_b96fa3783d71_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第四条（节选）　各级人民政府应加强对殡葬工作的领导，把殡葬工作列入国民经济和社会发展计划。
义务履行逐份记录核对
-/
def check_9ebfc8ee6000_4 : Rule :=
  ⟨"各级人民政府", .duty, "加强对殡葬工作的领导，把殡葬工作列入国民经济和社会发展计划"⟩
theorem rule_9ebfc8ee6000_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_9ebfc8ee6000_4 s allSeen xs = positive check_9ebfc8ee6000_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9ebfc8ee6000_4 x) ∧
    (review check_9ebfc8ee6000_4 s allSeen xs = negative check_9ebfc8ee6000_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9ebfc8ee6000_4 xs = .no) :=
  ⟨positive_iff check_9ebfc8ee6000_4 s allSeen xs, negative_iff check_9ebfc8ee6000_4 s allSeen xs⟩
example : tests check_9ebfc8ee6000_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第二十四条（节选）　各级人民政府应根据当地实际情况，合理布局、统筹规划，建立为火葬或土葬服务的殡仪馆、火葬场、殡葬服务站、公墓等殡葬服务设施。
义务履行逐份记录核对
-/
def check_9ebfc8ee6000_24 : Rule :=
  ⟨"各级人民政府", .duty, "根据当地实际情况，合理布局、统筹规划，建立为火葬或土葬服务的殡仪馆、火葬场、殡葬服务站、公墓等殡葬服务设施"⟩
theorem rule_9ebfc8ee6000_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_9ebfc8ee6000_24 s allSeen xs = positive check_9ebfc8ee6000_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9ebfc8ee6000_24 x) ∧
    (review check_9ebfc8ee6000_24 s allSeen xs = negative check_9ebfc8ee6000_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9ebfc8ee6000_24 xs = .no) :=
  ⟨positive_iff check_9ebfc8ee6000_24 s allSeen xs, negative_iff check_9ebfc8ee6000_24 s allSeen xs⟩
example : tests check_9ebfc8ee6000_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第四十三条（节选）　遇险地附近的船舶和人员应积极履行救助义务。
义务履行逐份记录核对
-/
def check_5395ba9b949f_43 : Rule :=
  ⟨"遇险地附近的船舶和人员", .duty, "积极履行救助义务"⟩
theorem rule_5395ba9b949f_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_5395ba9b949f_43 s allSeen xs = positive check_5395ba9b949f_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5395ba9b949f_43 x) ∧
    (review check_5395ba9b949f_43 s allSeen xs = negative check_5395ba9b949f_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5395ba9b949f_43 xs = .no) :=
  ⟨positive_iff check_5395ba9b949f_43 s allSeen xs, negative_iff check_5395ba9b949f_43 s allSeen xs⟩
example : tests check_5395ba9b949f_43 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第六十六条（节选）　省、自治州、县人民政府应当与云南省同级人民政府协同推进泸沽湖基础设施建设，提升泸沽湖对内对外基础设施互联互通水平；
义务履行逐份记录核对
-/
def check_1c156a77d699_66 : Rule :=
  ⟨"省、自治州、县人民政府", .duty, "与云南省同级人民政府协同推进泸沽湖基础设施建设，提升泸沽湖对内对外基础设施互联互通水平"⟩
theorem rule_1c156a77d699_66 (s allSeen : Fact) (xs : List Entry) :
    (review check_1c156a77d699_66 s allSeen xs = positive check_1c156a77d699_66.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1c156a77d699_66 x) ∧
    (review check_1c156a77d699_66 s allSeen xs = negative check_1c156a77d699_66.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1c156a77d699_66 xs = .no) :=
  ⟨positive_iff check_1c156a77d699_66 s allSeen xs, negative_iff check_1c156a77d699_66 s allSeen xs⟩
example : tests check_1c156a77d699_66 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第五十条（节选）　物业服务人应当具备为业主提供物业服务的能力，在一个物业服务区域实行独立核算制度。
义务履行逐份记录核对
-/
def check_c3961b007c34_50 : Rule :=
  ⟨"物业服务人", .duty, "具备为业主提供物业服务的能力，在一个物业服务区域实行独立核算制度"⟩
theorem rule_c3961b007c34_50 (s allSeen : Fact) (xs : List Entry) :
    (review check_c3961b007c34_50 s allSeen xs = positive check_c3961b007c34_50.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c3961b007c34_50 x) ∧
    (review check_c3961b007c34_50 s allSeen xs = negative check_c3961b007c34_50.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c3961b007c34_50 xs = .no) :=
  ⟨positive_iff check_c3961b007c34_50 s allSeen xs, negative_iff check_c3961b007c34_50 s allSeen xs⟩
example : tests check_c3961b007c34_50 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第九条（节选）　县级以上地方人民政府相关部门、新闻媒体以及电信业务经营者应当加强电信设施安全、电信电磁辐射等相关知识的宣传普及，增强全社会电信设施的保护意识。
义务履行逐份记录核对
-/
def check_6a83c535926b_9 : Rule :=
  ⟨"县级以上地方人民政府相关部门、新闻媒体以及电信业务经营者", .duty, "加强电信设施安全、电信电磁辐射等相关知识的宣传普及，增强全社会电信设施的保护意识"⟩
theorem rule_6a83c535926b_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_6a83c535926b_9 s allSeen xs = positive check_6a83c535926b_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6a83c535926b_9 x) ∧
    (review check_6a83c535926b_9 s allSeen xs = negative check_6a83c535926b_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6a83c535926b_9 xs = .no) :=
  ⟨positive_iff check_6a83c535926b_9 s allSeen xs, negative_iff check_6a83c535926b_9 s allSeen xs⟩
example : tests check_6a83c535926b_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第五条（节选）　国家机关、社会团体、企业事业单位、农村基层组织及其他组织应当以开展科普工作为重要责任，积极利用，开放相关场地、场所、设施和场馆等开展科普活动。
义务履行逐份记录核对
-/
def check_25cf2ed37aa3_5 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、农村基层组织及其他组织", .duty, "以开展科普工作为重要责任，积极利用，开放相关场地、场所、设施和场馆等开展科普活动"⟩
theorem rule_25cf2ed37aa3_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_25cf2ed37aa3_5 s allSeen xs = positive check_25cf2ed37aa3_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_25cf2ed37aa3_5 x) ∧
    (review check_25cf2ed37aa3_5 s allSeen xs = negative check_25cf2ed37aa3_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_25cf2ed37aa3_5 xs = .no) :=
  ⟨positive_iff check_25cf2ed37aa3_5 s allSeen xs, negative_iff check_25cf2ed37aa3_5 s allSeen xs⟩
example : tests check_25cf2ed37aa3_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第三十六条（节选）　红十字会兴办的各类公益组织，应当按照成立宗旨从事人道主义工作，接受红十字会和政府有关部门的监督，接受红十字会委托的独立第三方机构审计。
义务履行逐份记录核对
-/
def check_1228c84fcc44_36 : Rule :=
  ⟨"红十字会兴办的各类公益组织", .duty, "按照成立宗旨从事人道主义工作，接受红十字会和政府有关部门的监督，接受红十字会委托的独立第三方机构审计"⟩
theorem rule_1228c84fcc44_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_1228c84fcc44_36 s allSeen xs = positive check_1228c84fcc44_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1228c84fcc44_36 x) ∧
    (review check_1228c84fcc44_36 s allSeen xs = negative check_1228c84fcc44_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1228c84fcc44_36 xs = .no) :=
  ⟨positive_iff check_1228c84fcc44_36 s allSeen xs, negative_iff check_1228c84fcc44_36 s allSeen xs⟩
example : tests check_1228c84fcc44_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第十九条（节选）　市、县绿化委员会应根据绿化规划下达义务植树任务，督促义务植树责任单位组织公民开展义务植树活动，并做好检查验收工作。
义务履行逐份记录核对
-/
def check_1da57659e7a6_19 : Rule :=
  ⟨"市、县绿化委员会", .duty, "根据绿化规划下达义务植树任务，督促义务植树责任单位组织公民开展义务植树活动，并做好检查验收工作"⟩
theorem rule_1da57659e7a6_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_1da57659e7a6_19 s allSeen xs = positive check_1da57659e7a6_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1da57659e7a6_19 x) ∧
    (review check_1da57659e7a6_19 s allSeen xs = negative check_1da57659e7a6_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1da57659e7a6_19 xs = .no) :=
  ⟨positive_iff check_1da57659e7a6_19 s allSeen xs, negative_iff check_1da57659e7a6_19 s allSeen xs⟩
example : tests check_1da57659e7a6_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第二十条（节选）　地方各级人民政府应鼓励单位和个人种植纪念树、营造纪念林或者以其他形式兴办绿化事业。
义务履行逐份记录核对
-/
def check_1da57659e7a6_20 : Rule :=
  ⟨"地方各级人民政府", .duty, "鼓励单位和个人种植纪念树、营造纪念林或者以其他形式兴办绿化事业"⟩
theorem rule_1da57659e7a6_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_1da57659e7a6_20 s allSeen xs = positive check_1da57659e7a6_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1da57659e7a6_20 x) ∧
    (review check_1da57659e7a6_20 s allSeen xs = negative check_1da57659e7a6_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1da57659e7a6_20 xs = .no) :=
  ⟨positive_iff check_1da57659e7a6_20 s allSeen xs, negative_iff check_1da57659e7a6_20 s allSeen xs⟩
example : tests check_1da57659e7a6_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第三十八条（节选）　审计机关和林业主管部门应当加强监督。
义务履行逐份记录核对
-/
def check_1da57659e7a6_38 : Rule :=
  ⟨"审计机关和林业主管部门", .duty, "加强监督"⟩
theorem rule_1da57659e7a6_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_1da57659e7a6_38 s allSeen xs = positive check_1da57659e7a6_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1da57659e7a6_38 x) ∧
    (review check_1da57659e7a6_38 s allSeen xs = negative check_1da57659e7a6_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1da57659e7a6_38 xs = .no) :=
  ⟨positive_iff check_1da57659e7a6_38 s allSeen xs, negative_iff check_1da57659e7a6_38 s allSeen xs⟩
example : tests check_1da57659e7a6_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第八条（节选）　女职工代表应当占适当的比例。
义务履行逐份记录核对
-/
def check_74559b725473_8 : Rule :=
  ⟨"女职工代表", .duty, "占适当的比例"⟩
theorem rule_74559b725473_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_74559b725473_8 s allSeen xs = positive check_74559b725473_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_74559b725473_8 x) ∧
    (review check_74559b725473_8 s allSeen xs = negative check_74559b725473_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_74559b725473_8 xs = .no) :=
  ⟨positive_iff check_74559b725473_8 s allSeen xs, negative_iff check_74559b725473_8 s allSeen xs⟩
example : tests check_74559b725473_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第三十六条（节选）　电磁辐射设施、设备的使用和运营单位应当采取有效的距离控制、屏蔽等防治措施，确保对周围电磁环境敏感目标的电磁环境影响符合国家标准。
义务履行逐份记录核对
-/
def check_a693e8884dc3_36 : Rule :=
  ⟨"电磁辐射设施、设备的使用和运营单位", .duty, "采取有效的距离控制、屏蔽等防治措施，确保对周围电磁环境敏感目标的电磁环境影响符合国家标准"⟩
theorem rule_a693e8884dc3_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_a693e8884dc3_36 s allSeen xs = positive check_a693e8884dc3_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a693e8884dc3_36 x) ∧
    (review check_a693e8884dc3_36 s allSeen xs = negative check_a693e8884dc3_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a693e8884dc3_36 xs = .no) :=
  ⟨positive_iff check_a693e8884dc3_36 s allSeen xs, negative_iff check_a693e8884dc3_36 s allSeen xs⟩
example : tests check_a693e8884dc3_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7bf7c47474
原文节选
第十六条（节选）　采集国家重点保护野生植物的单位和个人，应当按照采集证规定的种类、数量、部位、地点、期限和方法等进行采集。
义务履行逐份记录核对
-/
def check_8672e15a2269_16 : Rule :=
  ⟨"采集国家重点保护野生植物的单位和个人", .duty, "按照采集证规定的种类、数量、部位、地点、期限和方法等进行采集"⟩
theorem rule_8672e15a2269_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_8672e15a2269_16 s allSeen xs = positive check_8672e15a2269_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8672e15a2269_16 x) ∧
    (review check_8672e15a2269_16 s allSeen xs = negative check_8672e15a2269_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8672e15a2269_16 xs = .no) :=
  ⟨positive_iff check_8672e15a2269_16 s allSeen xs, negative_iff check_8672e15a2269_16 s allSeen xs⟩
example : tests check_8672e15a2269_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第十八条（节选）　承包、租赁、购买宜林荒山的使用权造林的单位和个人，应在县级林业行政主管部门的技术指导下，在合同约定的期限内完成造林任务。
义务履行逐份记录核对
-/
def check_e5ac3e7d973e_18 : Rule :=
  ⟨"承包、租赁、购买宜林荒山的使用权造林的单位和个人", .duty, "在县级林业行政主管部门的技术指导下，在合同约定的期限内完成造林任务"⟩
theorem rule_e5ac3e7d973e_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_e5ac3e7d973e_18 s allSeen xs = positive check_e5ac3e7d973e_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e5ac3e7d973e_18 x) ∧
    (review check_e5ac3e7d973e_18 s allSeen xs = negative check_e5ac3e7d973e_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e5ac3e7d973e_18 xs = .no) :=
  ⟨positive_iff check_e5ac3e7d973e_18 s allSeen xs, negative_iff check_e5ac3e7d973e_18 s allSeen xs⟩
example : tests check_e5ac3e7d973e_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第七条（节选）　南充市人民政府、阆中市人民政府应当分别将古城保护经费列入预算。
义务履行逐份记录核对
-/
def check_0ee331bcb530_7 : Rule :=
  ⟨"南充市人民政府、阆中市人民政府", .duty, "分别将古城保护经费列入预算"⟩
theorem rule_0ee331bcb530_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_0ee331bcb530_7 s allSeen xs = positive check_0ee331bcb530_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0ee331bcb530_7 x) ∧
    (review check_0ee331bcb530_7 s allSeen xs = negative check_0ee331bcb530_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0ee331bcb530_7 xs = .no) :=
  ⟨positive_iff check_0ee331bcb530_7 s allSeen xs, negative_iff check_0ee331bcb530_7 s allSeen xs⟩
example : tests check_0ee331bcb530_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第十九条（节选）　市（州）、县（市、区）人民政府可以从本级代表性项目名录中选择项目，向上一级人民政府文化主管部门推荐列入上一级代表性项目名录。
可选行为逐份记录核对
-/
def check_250e377c926c_19 : Rule :=
  ⟨"市（州）、县（市、区）人民政府", .permission, "从本级代表性项目名录中选择项目，向上一级人民政府文化主管部门推荐列入上一级代表性项目名录"⟩
theorem rule_250e377c926c_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_250e377c926c_19 s allSeen xs = positive check_250e377c926c_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_250e377c926c_19 x) ∧
    (review check_250e377c926c_19 s allSeen xs = negative check_250e377c926c_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_250e377c926c_19 xs = .no) :=
  ⟨positive_iff check_250e377c926c_19 s allSeen xs, negative_iff check_250e377c926c_19 s allSeen xs⟩
example : tests check_250e377c926c_19 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第三十三条（节选）　教育、人力资源社会保障等部门可以采取助学、奖学或者给予职业培训补贴等方式，资助传承人带徒授艺。
可选行为逐份记录核对
-/
def check_250e377c926c_33 : Rule :=
  ⟨"教育、人力资源社会保障等部门", .permission, "采取助学、奖学或者给予职业培训补贴等方式，资助传承人带徒授艺"⟩
theorem rule_250e377c926c_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_250e377c926c_33 s allSeen xs = positive check_250e377c926c_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_250e377c926c_33 x) ∧
    (review check_250e377c926c_33 s allSeen xs = negative check_250e377c926c_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_250e377c926c_33 xs = .no) :=
  ⟨positive_iff check_250e377c926c_33 s allSeen xs, negative_iff check_250e377c926c_33 s allSeen xs⟩
example : tests check_250e377c926c_33 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第二十五条（节选）　县级以上地方人民代表大会有关专门委员会或者常务委员会有关工作机构，应当跟踪了解政府债务管理情况以及财政专项资金、重点支出、重大投资项目资金等重点资金的安排、使用和绩效情况。
义务履行逐份记录核对
-/
def check_d224da2c6165_25 : Rule :=
  ⟨"县级以上地方人民代表大会有关专门委员会或者常务委员会有关工作机构", .duty, "跟踪了解政府债务管理情况以及财政专项资金、重点支出、重大投资项目资金等重点资金的安排、使用和绩效情况"⟩
theorem rule_d224da2c6165_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_d224da2c6165_25 s allSeen xs = positive check_d224da2c6165_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d224da2c6165_25 x) ∧
    (review check_d224da2c6165_25 s allSeen xs = negative check_d224da2c6165_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d224da2c6165_25 xs = .no) :=
  ⟨positive_iff check_d224da2c6165_25 s allSeen xs, negative_iff check_d224da2c6165_25 s allSeen xs⟩
example : tests check_d224da2c6165_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第三十四条（节选）　县级以上地方人民代表大会有关专门委员会或者常务委员会有关工作机构，应当结合本级人民代表大会常务委员会组成人员的审议意见，向本级人民代表大会常务委员会提出关于预算调整方案的审查结果报告或者审查意见。
义务履行逐份记录核对
-/
def check_d224da2c6165_34 : Rule :=
  ⟨"县级以上地方人民代表大会有关专门委员会或者常务委员会有关工作机构", .duty, "结合本级人民代表大会常务委员会组成人员的审议意见，向本级人民代表大会常务委员会提出关于预算调整方案的审查结果报告或者审查意见"⟩
theorem rule_d224da2c6165_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_d224da2c6165_34 s allSeen xs = positive check_d224da2c6165_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d224da2c6165_34 x) ∧
    (review check_d224da2c6165_34 s allSeen xs = negative check_d224da2c6165_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d224da2c6165_34 xs = .no) :=
  ⟨positive_iff check_d224da2c6165_34 s allSeen xs, negative_iff check_d224da2c6165_34 s allSeen xs⟩
example : tests check_d224da2c6165_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第三十六条（节选）　本级人民政府应当在每年六月至九月期间，将上一年度本级决算草案及其报告提请本级人民代表大会常务委员会审查和批准。
义务履行逐份记录核对
-/
def check_d224da2c6165_36 : Rule :=
  ⟨"本级人民政府", .duty, "在每年六月至九月期间，将上一年度本级决算草案及其报告提请本级人民代表大会常务委员会审查和批准"⟩
theorem rule_d224da2c6165_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_d224da2c6165_36 s allSeen xs = positive check_d224da2c6165_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d224da2c6165_36 x) ∧
    (review check_d224da2c6165_36 s allSeen xs = negative check_d224da2c6165_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d224da2c6165_36 xs = .no) :=
  ⟨positive_iff check_d224da2c6165_36 s allSeen xs, negative_iff check_d224da2c6165_36 s allSeen xs⟩
example : tests check_d224da2c6165_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
