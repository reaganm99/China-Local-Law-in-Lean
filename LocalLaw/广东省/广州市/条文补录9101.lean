import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《广州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019304559eba6f6f
原文节选
第七条（节选）　学校和中小学生的父母或者其他监护人应当针对不同年龄段中小学生的身心发展特点开展珍爱生命教育、古今励志故事教育和经受压力、战胜挫折、自我情绪调节的能力训练。
义务履行逐份记录核对
-/
def check_bdab1d75184a_7 : Rule :=
  ⟨"学校和中小学生的父母或者其他监护人", .duty, "针对不同年龄段中小学生的身心发展特点开展珍爱生命教育、古今励志故事教育和经受压力、战胜挫折、自我情绪调节的能力训练"⟩
theorem rule_bdab1d75184a_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_bdab1d75184a_7 s allSeen xs = positive check_bdab1d75184a_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bdab1d75184a_7 x) ∧
    (review check_bdab1d75184a_7 s allSeen xs = negative check_bdab1d75184a_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bdab1d75184a_7 xs = .no) :=
  ⟨positive_iff check_bdab1d75184a_7 s allSeen xs, negative_iff check_bdab1d75184a_7 s allSeen xs⟩
example : tests check_bdab1d75184a_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第六十二条（节选）　市人民政府可以依据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_49c462488d24_62 : Rule :=
  ⟨"市人民政府", .permission, "依据本条例制定实施细则"⟩
theorem rule_49c462488d24_62 (s allSeen : Fact) (xs : List Entry) :
    (review check_49c462488d24_62 s allSeen xs = positive check_49c462488d24_62.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_49c462488d24_62 x) ∧
    (review check_49c462488d24_62 s allSeen xs = negative check_49c462488d24_62.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_49c462488d24_62 xs = .no) :=
  ⟨positive_iff check_49c462488d24_62 s allSeen xs, negative_iff check_49c462488d24_62 s allSeen xs⟩
example : tests check_49c462488d24_62 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第十三条（节选）　有关单位应当根据实际情况为图书室或者服务网点建设在场地、配套设施设备等方面提供必要支持。
义务履行逐份记录核对
-/
def check_c0555304d246_13 : Rule :=
  ⟨"有关单位", .duty, "根据实际情况为图书室或者服务网点建设在场地、配套设施设备等方面提供必要支持"⟩
theorem rule_c0555304d246_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_c0555304d246_13 s allSeen xs = positive check_c0555304d246_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c0555304d246_13 x) ∧
    (review check_c0555304d246_13 s allSeen xs = negative check_c0555304d246_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c0555304d246_13 xs = .no) :=
  ⟨positive_iff check_c0555304d246_13 s allSeen xs, negative_iff check_c0555304d246_13 s allSeen xs⟩
example : tests check_c0555304d246_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第二十七条（节选）　已建成的养老机构应当逐步提高护理型床位比例。
义务履行逐份记录核对
-/
def check_9082bdd79955_27 : Rule :=
  ⟨"已建成的养老机构", .duty, "逐步提高护理型床位比例"⟩
theorem rule_9082bdd79955_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_9082bdd79955_27 s allSeen xs = positive check_9082bdd79955_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9082bdd79955_27 x) ∧
    (review check_9082bdd79955_27 s allSeen xs = negative check_9082bdd79955_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9082bdd79955_27 xs = .no) :=
  ⟨positive_iff check_9082bdd79955_27 s allSeen xs, negative_iff check_9082bdd79955_27 s allSeen xs⟩
example : tests check_9082bdd79955_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第七十四条（节选）　市人民政府可以依据本条例制定实施细则。
可选行为逐份记录核对
-/
def check_2779f59e98d6_74 : Rule :=
  ⟨"市人民政府", .permission, "依据本条例制定实施细则"⟩
theorem rule_2779f59e98d6_74 (s allSeen : Fact) (xs : List Entry) :
    (review check_2779f59e98d6_74 s allSeen xs = positive check_2779f59e98d6_74.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2779f59e98d6_74 x) ∧
    (review check_2779f59e98d6_74 s allSeen xs = negative check_2779f59e98d6_74.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2779f59e98d6_74 xs = .no) :=
  ⟨positive_iff check_2779f59e98d6_74 s allSeen xs, negative_iff check_2779f59e98d6_74 s allSeen xs⟩
example : tests check_2779f59e98d6_74 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第十三条（节选）　餐饮服务经营者可以在保证食品安全和质量的前提下将临近保质期的食品通过打折、特价、买赠等方式销售，或者捐赠给社会福利机构、慈善机构等公益性组织。
可选行为逐份记录核对
-/
def check_dda2d2695802_13 : Rule :=
  ⟨"餐饮服务经营者", .permission, "在保证食品安全和质量的前提下将临近保质期的食品通过打折、特价、买赠等方式销售，或者捐赠给社会福利机构、慈善机构等公益性组织"⟩
theorem rule_dda2d2695802_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_dda2d2695802_13 s allSeen xs = positive check_dda2d2695802_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dda2d2695802_13 x) ∧
    (review check_dda2d2695802_13 s allSeen xs = negative check_dda2d2695802_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dda2d2695802_13 xs = .no) :=
  ⟨positive_iff check_dda2d2695802_13 s allSeen xs, negative_iff check_dda2d2695802_13 s allSeen xs⟩
example : tests check_dda2d2695802_13 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第五条（节选）　各级工会、共产主义青年团、残疾人联合会等社会团体应当在各自工作范围内，做好维护妇女权益的工作。
义务履行逐份记录核对
-/
def check_9b8b8c0ce158_5 : Rule :=
  ⟨"各级工会、共产主义青年团、残疾人联合会等社会团体", .duty, "在各自工作范围内，做好维护妇女权益的工作"⟩
theorem rule_9b8b8c0ce158_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_9b8b8c0ce158_5 s allSeen xs = positive check_9b8b8c0ce158_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9b8b8c0ce158_5 x) ∧
    (review check_9b8b8c0ce158_5 s allSeen xs = negative check_9b8b8c0ce158_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9b8b8c0ce158_5 xs = .no) :=
  ⟨positive_iff check_9b8b8c0ce158_5 s allSeen xs, negative_iff check_9b8b8c0ce158_5 s allSeen xs⟩
example : tests check_9b8b8c0ce158_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第十七条（节选）　市或者区城市管理行政主管部门应当将市容环境卫生责任区的具体范围和责任要求书面告知责任人。
义务履行逐份记录核对
-/
def check_96bfb17d468d_17 : Rule :=
  ⟨"市或者区城市管理行政主管部门", .duty, "将市容环境卫生责任区的具体范围和责任要求书面告知责任人"⟩
theorem rule_96bfb17d468d_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_96bfb17d468d_17 s allSeen xs = positive check_96bfb17d468d_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_96bfb17d468d_17 x) ∧
    (review check_96bfb17d468d_17 s allSeen xs = negative check_96bfb17d468d_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_96bfb17d468d_17 xs = .no) :=
  ⟨positive_iff check_96bfb17d468d_17 s allSeen xs, negative_iff check_96bfb17d468d_17 s allSeen xs⟩
example : tests check_96bfb17d468d_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第二十一条（节选）　慈善组织应当向捐赠人颁发捐赠证书、荣誉徽标。
义务履行逐份记录核对
-/
def check_c057acaf272e_21 : Rule :=
  ⟨"慈善组织", .duty, "向捐赠人颁发捐赠证书、荣誉徽标"⟩
theorem rule_c057acaf272e_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_c057acaf272e_21 s allSeen xs = positive check_c057acaf272e_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c057acaf272e_21 x) ∧
    (review check_c057acaf272e_21 s allSeen xs = negative check_c057acaf272e_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c057acaf272e_21 xs = .no) :=
  ⟨positive_iff check_c057acaf272e_21 s allSeen xs, negative_iff check_c057acaf272e_21 s allSeen xs⟩
example : tests check_c057acaf272e_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第六条（节选）　有关单位应当按照职责及时受理、依法处理、及时反馈。
义务履行逐份记录核对
-/
def check_f9097eda5949_6 : Rule :=
  ⟨"有关单位", .duty, "按照职责及时受理、依法处理、及时反馈"⟩
theorem rule_f9097eda5949_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_f9097eda5949_6 s allSeen xs = positive check_f9097eda5949_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f9097eda5949_6 x) ∧
    (review check_f9097eda5949_6 s allSeen xs = negative check_f9097eda5949_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f9097eda5949_6 xs = .no) :=
  ⟨positive_iff check_f9097eda5949_6 s allSeen xs, negative_iff check_f9097eda5949_6 s allSeen xs⟩
example : tests check_f9097eda5949_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广州市殡葬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfeefa07e4833
原文节选
第三条（节选）　市人民政府应将殡葬设施的建设纳入当地经济和社会发展规划，合理安排用地和资金，以适应殡葬改革的需要。
义务履行逐份记录核对
-/
def check_32b2fa54186e_3 : Rule :=
  ⟨"市人民政府", .duty, "将殡葬设施的建设纳入当地经济和社会发展规划，合理安排用地和资金，以适应殡葬改革的需要"⟩
theorem rule_32b2fa54186e_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_32b2fa54186e_3 s allSeen xs = positive check_32b2fa54186e_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_32b2fa54186e_3 x) ∧
    (review check_32b2fa54186e_3 s allSeen xs = negative check_32b2fa54186e_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_32b2fa54186e_3 xs = .no) :=
  ⟨positive_iff check_32b2fa54186e_3 s allSeen xs, negative_iff check_32b2fa54186e_3 s allSeen xs⟩
example : tests check_32b2fa54186e_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第二十八条（节选）　业主大会应当按照本条例第二十二条的规定进行表决。
义务履行逐份记录核对
-/
def check_0297df22a88d_28 : Rule :=
  ⟨"业主大会", .duty, "按照本条例第二十二条的规定进行表决"⟩
theorem rule_0297df22a88d_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_0297df22a88d_28 s allSeen xs = positive check_0297df22a88d_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0297df22a88d_28 x) ∧
    (review check_0297df22a88d_28 s allSeen xs = negative check_0297df22a88d_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0297df22a88d_28 xs = .no) :=
  ⟨positive_iff check_0297df22a88d_28 s allSeen xs, negative_iff check_0297df22a88d_28 s allSeen xs⟩
example : tests check_0297df22a88d_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第十八条（节选）　邮政企业应在营业场所设置明显标志，公布营业时间、经办业务种类和资费标准。
义务履行逐份记录核对
-/
def check_34af9452b85c_18 : Rule :=
  ⟨"邮政企业", .duty, "在营业场所设置明显标志，公布营业时间、经办业务种类和资费标准"⟩
theorem rule_34af9452b85c_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_34af9452b85c_18 s allSeen xs = positive check_34af9452b85c_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_34af9452b85c_18 x) ∧
    (review check_34af9452b85c_18 s allSeen xs = negative check_34af9452b85c_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_34af9452b85c_18 xs = .no) :=
  ⟨positive_iff check_34af9452b85c_18 s allSeen xs, negative_iff check_34af9452b85c_18 s allSeen xs⟩
example : tests check_34af9452b85c_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第十九条（节选）　邮政企业应按规定的投递方式、频次、时限、服务要求，迅速、准确投交邮件。
义务履行逐份记录核对
-/
def check_34af9452b85c_19 : Rule :=
  ⟨"邮政企业", .duty, "按规定的投递方式、频次、时限、服务要求，迅速、准确投交邮件"⟩
theorem rule_34af9452b85c_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_34af9452b85c_19 s allSeen xs = positive check_34af9452b85c_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_34af9452b85c_19 x) ∧
    (review check_34af9452b85c_19 s allSeen xs = negative check_34af9452b85c_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_34af9452b85c_19 xs = .no) :=
  ⟨positive_iff check_34af9452b85c_19 s allSeen xs, negative_iff check_34af9452b85c_19 s allSeen xs⟩
example : tests check_34af9452b85c_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
