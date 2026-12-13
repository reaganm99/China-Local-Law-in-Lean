import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第七条（节选）　个体工商户和私营企业有权以自有财产在国内外投资、入股办企业，可以与其他企业组建有限责任公司、股份有限公司、企业集团等。
同句分段核对权利与可选行为
-/
def check_0ba4a75d5e8c_7 : Rule :=
  ⟨⟨"个体工商户和私营企业", .right, "以自有财产在国内外投资、入股办企业"⟩, ⟨"", .option, "与其他企业组建有限责任公司、股份有限公司、企业集团等"⟩⟩
theorem rule_0ba4a75d5e8c_7 (a b : Evidence) :
    review check_0ba4a75d5e8c_7 a b =
      (interpret check_0ba4a75d5e8c_7.first.mode .yes, interpret check_0ba4a75d5e8c_7.second.mode .yes) ↔
      (a.applies check_0ba4a75d5e8c_7.first = .yes ∧ a.occurrence check_0ba4a75d5e8c_7.first = .yes) ∧
      (b.applies check_0ba4a75d5e8c_7.second = .yes ∧ b.occurrence check_0ba4a75d5e8c_7.second = .yes) :=
  review_iff check_0ba4a75d5e8c_7 a b
example : tests check_0ba4a75d5e8c_7 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第十一条（节选）　个体工商户和私营企业有权自主销售产品，任何行业、部门和地方政府不得对其采取封锁、限制和其他歧视性措施。
同句分段核对权利与禁止
-/
def check_0ba4a75d5e8c_11 : Rule :=
  ⟨⟨"个体工商户和私营企业", .right, "自主销售产品"⟩, ⟨"任何行业、部门和地方政府", .ban, "对其采取封锁、限制和其他歧视性措施"⟩⟩
theorem rule_0ba4a75d5e8c_11 (a b : Evidence) :
    review check_0ba4a75d5e8c_11 a b =
      (interpret check_0ba4a75d5e8c_11.first.mode .yes, interpret check_0ba4a75d5e8c_11.second.mode .yes) ↔
      (a.applies check_0ba4a75d5e8c_11.first = .yes ∧ a.occurrence check_0ba4a75d5e8c_11.first = .yes) ∧
      (b.applies check_0ba4a75d5e8c_11.second = .yes ∧ b.occurrence check_0ba4a75d5e8c_11.second = .yes) :=
  review_iff check_0ba4a75d5e8c_11 a b
example : tests check_0ba4a75d5e8c_11 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第十四条（节选）　省人大代表应当增强依法履行职责的主动性和责任心，学习和掌握执行代表职务应当具备的基本知识和专门知识，积极参加代表活动。
同句分段核对义务与义务
-/
def check_801d57c97d13_14 : Rule :=
  ⟨⟨"省人大代表", .duty, "增强依法履行职责的主动性和责任心"⟩, ⟨"学习和掌握执行代表职务", .duty, "具备的基本知识和专门知识，积极参加代表活动"⟩⟩
theorem rule_801d57c97d13_14 (a b : Evidence) :
    review check_801d57c97d13_14 a b =
      (interpret check_801d57c97d13_14.first.mode .yes, interpret check_801d57c97d13_14.second.mode .yes) ↔
      (a.applies check_801d57c97d13_14.first = .yes ∧ a.occurrence check_801d57c97d13_14.first = .yes) ∧
      (b.applies check_801d57c97d13_14.second = .yes ∧ b.occurrence check_801d57c97d13_14.second = .yes) :=
  review_iff check_801d57c97d13_14 a b
example : tests check_801d57c97d13_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第五十四条（节选）　补选省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长和本省出席全国人民代表大会代表的时候，候选人数可以多于应选人数，也可以同应选人数相等。
同句分段核对可选行为与可选行为
-/
def check_b8a7c30951b7_54 : Rule :=
  ⟨⟨"补选省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长和本省出席全国人民代表大会代表的时候，候选人数", .option, "多于应选人数"⟩, ⟨"也", .option, "同应选人数相等"⟩⟩
theorem rule_b8a7c30951b7_54 (a b : Evidence) :
    review check_b8a7c30951b7_54 a b =
      (interpret check_b8a7c30951b7_54.first.mode .yes, interpret check_b8a7c30951b7_54.second.mode .yes) ↔
      (a.applies check_b8a7c30951b7_54.first = .yes ∧ a.occurrence check_b8a7c30951b7_54.first = .yes) ∧
      (b.applies check_b8a7c30951b7_54.second = .yes ∧ b.occurrence check_b8a7c30951b7_54.second = .yes) :=
  review_iff check_b8a7c30951b7_54 a b
example : tests check_b8a7c30951b7_54 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第二十八条（节选）　工资专项集体合同期满前60日，企业方或者职工方均有权提出续订或者重新订立工资专项集体合同的要求，双方应当依法进行工资集体协商。
同句分段核对权利与义务
-/
def check_0cffaca70271_28 : Rule :=
  ⟨⟨"工资专项集体合同期满前60日，企业方或者职工方均", .right, "提出续订或者重新订立工资专项集体合同的要求"⟩, ⟨"双方", .duty, "依法进行工资集体协商"⟩⟩
theorem rule_0cffaca70271_28 (a b : Evidence) :
    review check_0cffaca70271_28 a b =
      (interpret check_0cffaca70271_28.first.mode .yes, interpret check_0cffaca70271_28.second.mode .yes) ↔
      (a.applies check_0cffaca70271_28.first = .yes ∧ a.occurrence check_0cffaca70271_28.first = .yes) ∧
      (b.applies check_0cffaca70271_28.second = .yes ∧ b.occurrence check_0cffaca70271_28.second = .yes) :=
  review_iff check_0cffaca70271_28 a b
example : tests check_0cffaca70271_28 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第十八条（节选）　职务科技成果完成人和参加人享有其科技成果实施转化的知情权，可以按照与单位的协议实施科技成果转化，并有权依照规定或者约定获得奖励、报酬。
同句分段核对可选行为与权利
-/
def check_063ba18f75c9_18 : Rule :=
  ⟨⟨"职务科技成果完成人和参加人享有其科技成果实施转化的知情权，", .option, "按照与单位的协议实施科技成果转化"⟩, ⟨"并", .right, "依照规定或者约定获得奖励、报酬"⟩⟩
theorem rule_063ba18f75c9_18 (a b : Evidence) :
    review check_063ba18f75c9_18 a b =
      (interpret check_063ba18f75c9_18.first.mode .yes, interpret check_063ba18f75c9_18.second.mode .yes) ↔
      (a.applies check_063ba18f75c9_18.first = .yes ∧ a.occurrence check_063ba18f75c9_18.first = .yes) ∧
      (b.applies check_063ba18f75c9_18.second = .yes ∧ b.occurrence check_063ba18f75c9_18.second = .yes) :=
  review_iff check_063ba18f75c9_18 a b
example : tests check_063ba18f75c9_18 =
    [.chosen, .notExercised, .unused, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .chosen] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第二十八条（节选）　户外广告、店名招牌、指示牌及其他户外设施应当保持外型美观、安全牢固和整洁完好，超过批准期限和闲置的应当及时拆除。
同句分段核对义务与义务
-/
def check_9374027db797_28 : Rule :=
  ⟨⟨"户外广告、店名招牌、指示牌及其他户外设施", .duty, "保持外型美观、安全牢固和整洁完好"⟩, ⟨"超过批准期限和闲置的", .duty, "及时拆除"⟩⟩
theorem rule_9374027db797_28 (a b : Evidence) :
    review check_9374027db797_28 a b =
      (interpret check_9374027db797_28.first.mode .yes, interpret check_9374027db797_28.second.mode .yes) ↔
      (a.applies check_9374027db797_28.first = .yes ∧ a.occurrence check_9374027db797_28.first = .yes) ∧
      (b.applies check_9374027db797_28.second = .yes ∧ b.occurrence check_9374027db797_28.second = .yes) :=
  review_iff check_9374027db797_28 a b
example : tests check_9374027db797_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第五十条（节选）　市、区人民政府应当在公共道路及公园、广场、商业区等重点公共建筑的人行道口、公交站候车区等区域配建无障碍设施，对已建成的没有无障碍设施的公共道路及各类公共建筑应当逐步改造。
同句分段核对义务与义务
-/
def check_9374027db797_50 : Rule :=
  ⟨⟨"市、区人民政府", .duty, "在公共道路及公园、广场、商业区等重点公共建筑的人行道口、公交站候车区等区域配建无障碍设施"⟩, ⟨"对已建成的没有无障碍设施的公共道路及各类公共建筑", .duty, "逐步改造"⟩⟩
theorem rule_9374027db797_50 (a b : Evidence) :
    review check_9374027db797_50 a b =
      (interpret check_9374027db797_50.first.mode .yes, interpret check_9374027db797_50.second.mode .yes) ↔
      (a.applies check_9374027db797_50.first = .yes ∧ a.occurrence check_9374027db797_50.first = .yes) ∧
      (b.applies check_9374027db797_50.second = .yes ∧ b.occurrence check_9374027db797_50.second = .yes) :=
  review_iff check_9374027db797_50 a b
example : tests check_9374027db797_50 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第二十四条（节选）　从事母婴保健技术服务的单位必须取得《母婴保健技术服务执业许可证》；个人必须取得母婴保健技术服务相应资格方可执业。
同句分段核对义务与义务
-/
def check_edad8907ec2f_24 : Rule :=
  ⟨⟨"从事母婴保健技术服务的单位", .duty, "取得《母婴保健技术服务执业许可证》"⟩, ⟨"个人", .duty, "取得母婴保健技术服务相应资格方可执业"⟩⟩
theorem rule_edad8907ec2f_24 (a b : Evidence) :
    review check_edad8907ec2f_24 a b =
      (interpret check_edad8907ec2f_24.first.mode .yes, interpret check_edad8907ec2f_24.second.mode .yes) ↔
      (a.applies check_edad8907ec2f_24.first = .yes ∧ a.occurrence check_edad8907ec2f_24.first = .yes) ∧
      (b.applies check_edad8907ec2f_24.second = .yes ∧ b.occurrence check_edad8907ec2f_24.second = .yes) :=
  review_iff check_edad8907ec2f_24 a b
example : tests check_edad8907ec2f_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第二十七条（节选）　县级以上人民政府及其有关行政部门应当从资金、人才、项目等方面支持民族乡的科技进步事业，在民族乡安排的资金应当高于非民族乡。
同句分段核对义务与义务
-/
def check_31b103bfedbe_27 : Rule :=
  ⟨⟨"县级以上人民政府及其有关行政部门", .duty, "从资金、人才、项目等方面支持民族乡的科技进步事业"⟩, ⟨"在民族乡安排的资金", .duty, "高于非民族乡"⟩⟩
theorem rule_31b103bfedbe_27 (a b : Evidence) :
    review check_31b103bfedbe_27 a b =
      (interpret check_31b103bfedbe_27.first.mode .yes, interpret check_31b103bfedbe_27.second.mode .yes) ↔
      (a.applies check_31b103bfedbe_27.first = .yes ∧ a.occurrence check_31b103bfedbe_27.first = .yes) ∧
      (b.applies check_31b103bfedbe_27.second = .yes ∧ b.occurrence check_31b103bfedbe_27.second = .yes) :=
  review_iff check_31b103bfedbe_27 a b
example : tests check_31b103bfedbe_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第二十一条（节选）　强制拆除公告可以在违法建筑及其周围张贴，也可以通过当地新闻媒体发布。
同句分段核对可选行为与可选行为
-/
def check_4ed51133e6c5_21 : Rule :=
  ⟨⟨"强制拆除公告", .option, "在违法建筑及其周围张贴"⟩, ⟨"也", .option, "通过当地新闻媒体发布"⟩⟩
theorem rule_4ed51133e6c5_21 (a b : Evidence) :
    review check_4ed51133e6c5_21 a b =
      (interpret check_4ed51133e6c5_21.first.mode .yes, interpret check_4ed51133e6c5_21.second.mode .yes) ↔
      (a.applies check_4ed51133e6c5_21.first = .yes ∧ a.occurrence check_4ed51133e6c5_21.first = .yes) ∧
      (b.applies check_4ed51133e6c5_21.second = .yes ∧ b.occurrence check_4ed51133e6c5_21.second = .yes) :=
  review_iff check_4ed51133e6c5_21 a b
example : tests check_4ed51133e6c5_21 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第四十七条（节选）　行人在人行道上行走遇有障碍无法通行的，在确保安全的前提下，可以借用相邻车行道通行，过往车辆应当避让。
同句分段核对可选行为与义务
-/
def check_3448b42a8954_47 : Rule :=
  ⟨⟨"行人在人行道上行走遇有障碍无法通行的，在确保安全的前提下，", .option, "借用相邻车行道通行"⟩, ⟨"过往车辆", .duty, "避让"⟩⟩
theorem rule_3448b42a8954_47 (a b : Evidence) :
    review check_3448b42a8954_47 a b =
      (interpret check_3448b42a8954_47.first.mode .yes, interpret check_3448b42a8954_47.second.mode .yes) ↔
      (a.applies check_3448b42a8954_47.first = .yes ∧ a.occurrence check_3448b42a8954_47.first = .yes) ∧
      (b.applies check_3448b42a8954_47.second = .yes ∧ b.occurrence check_3448b42a8954_47.second = .yes) :=
  review_iff check_3448b42a8954_47 a b
example : tests check_3448b42a8954_47 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第十三条（节选）　县级以上人民政府野生植物保护主管部门和其他有关单位对生长受到威胁的国家重点保护野生植物和省重点保护野生植物应当采取拯救措施，必要时应当采取建立野生植物繁育基地、种质资源库、迁地保护和野外回归等措施。
同句分段核对义务与义务
-/
def check_e51433ff7a1e_13 : Rule :=
  ⟨⟨"县级以上人民政府野生植物保护主管部门和其他有关单位对生长受到威胁的国家重点保护野生植物和省重点保护野生植物", .duty, "采取拯救措施"⟩, ⟨"必要时", .duty, "采取建立野生植物繁育基地、种质资源库、迁地保护和野外回归等措施"⟩⟩
theorem rule_e51433ff7a1e_13 (a b : Evidence) :
    review check_e51433ff7a1e_13 a b =
      (interpret check_e51433ff7a1e_13.first.mode .yes, interpret check_e51433ff7a1e_13.second.mode .yes) ↔
      (a.applies check_e51433ff7a1e_13.first = .yes ∧ a.occurrence check_e51433ff7a1e_13.first = .yes) ∧
      (b.applies check_e51433ff7a1e_13.second = .yes ∧ b.occurrence check_e51433ff7a1e_13.second = .yes) :=
  review_iff check_e51433ff7a1e_13 a b
example : tests check_e51433ff7a1e_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
