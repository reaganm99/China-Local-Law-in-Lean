import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第六十条（节选）　对于试错成本较低的新技术、新产业、新业态、新模式，不得新设准入限制，采用包容审慎监管方式支持其规范健康发展。
单项禁止记录核对
-/
def check_614625c854e5_60 : Rule :=
  ⟨"对于试错成本较低的新技术、新产业、新业态、新模式，", ["不得新设准入限制，采用包容审慎监管方式支持其规范健康发展"]⟩
theorem rule_614625c854e5_60 (e : Evidence) :
    (review check_614625c854e5_60 e = .noneOccurred ↔
      check_614625c854e5_60.prohibitions ≠ [] ∧ e.scope check_614625c854e5_60.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_614625c854e5_60.prohibitions, e.occurred s = .no) ∧
    (review check_614625c854e5_60 e = .prohibitedSeen ↔
      check_614625c854e5_60.prohibitions ≠ [] ∧ e.scope check_614625c854e5_60.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_614625c854e5_60.prohibitions, e.occurred s = .yes) :=
  outcomes check_614625c854e5_60 e
example : tests check_614625c854e5_60 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第九条（节选）　经营者不得相互串通，操纵市场价格，损害其他经营者或者消费者的合法权益。
单项禁止记录核对
-/
def check_1a4f310e09fc_9 : Rule :=
  ⟨"经营者", ["不得相互串通，操纵市场价格，损害其他经营者或者消费者的合法权益"]⟩
theorem rule_1a4f310e09fc_9 (e : Evidence) :
    (review check_1a4f310e09fc_9 e = .noneOccurred ↔
      check_1a4f310e09fc_9.prohibitions ≠ [] ∧ e.scope check_1a4f310e09fc_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1a4f310e09fc_9.prohibitions, e.occurred s = .no) ∧
    (review check_1a4f310e09fc_9 e = .prohibitedSeen ↔
      check_1a4f310e09fc_9.prohibitions ≠ [] ∧ e.scope check_1a4f310e09fc_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1a4f310e09fc_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_1a4f310e09fc_9 e
example : tests check_1a4f310e09fc_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第十五条（节选）　〔决议效力〕职工代表大会或者职工大会在职权范围内依法做出的决议、决定和通过的事项，对企业负责人和职工具有约束力，非经职工代表大会或者职工大会同意不得变更或者撤销。
单项禁止记录核对
-/
def check_e69b71c6de7d_15 : Rule :=
  ⟨"〔决议效力〕职工代表大会或者职工大会在职权范围内依法做出的决议、决定和通过的事项，对企业负责人和职工具有约束力，非经职工代表大会或者职工大会同意", ["不得变更或者撤销"]⟩
theorem rule_e69b71c6de7d_15 (e : Evidence) :
    (review check_e69b71c6de7d_15 e = .noneOccurred ↔
      check_e69b71c6de7d_15.prohibitions ≠ [] ∧ e.scope check_e69b71c6de7d_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e69b71c6de7d_15.prohibitions, e.occurred s = .no) ∧
    (review check_e69b71c6de7d_15 e = .prohibitedSeen ↔
      check_e69b71c6de7d_15.prohibitions ≠ [] ∧ e.scope check_e69b71c6de7d_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e69b71c6de7d_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_e69b71c6de7d_15 e
example : tests check_e69b71c6de7d_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第十七条（节选）　对难以更新的地下水，除法律、法规规定的情形外，禁止开采。
单项禁止记录核对
-/
def check_5cbe3c1717c0_17 : Rule :=
  ⟨"对难以更新的地下水，除法律、法规规定的情形外，", ["禁止开采"]⟩
theorem rule_5cbe3c1717c0_17 (e : Evidence) :
    (review check_5cbe3c1717c0_17 e = .noneOccurred ↔
      check_5cbe3c1717c0_17.prohibitions ≠ [] ∧ e.scope check_5cbe3c1717c0_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5cbe3c1717c0_17.prohibitions, e.occurred s = .no) ∧
    (review check_5cbe3c1717c0_17 e = .prohibitedSeen ↔
      check_5cbe3c1717c0_17.prohibitions ≠ [] ∧ e.scope check_5cbe3c1717c0_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5cbe3c1717c0_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_5cbe3c1717c0_17 e
example : tests check_5cbe3c1717c0_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第二十二条（节选）　宽度不足15米或者单向通行的城市车行道路，不得双侧设置道路停车泊位。
单项禁止记录核对
-/
def check_36bb073df22f_22 : Rule :=
  ⟨"宽度不足15米或者单向通行的城市车行道路，", ["不得双侧设置道路停车泊位"]⟩
theorem rule_36bb073df22f_22 (e : Evidence) :
    (review check_36bb073df22f_22 e = .noneOccurred ↔
      check_36bb073df22f_22.prohibitions ≠ [] ∧ e.scope check_36bb073df22f_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_36bb073df22f_22.prohibitions, e.occurred s = .no) ∧
    (review check_36bb073df22f_22 e = .prohibitedSeen ↔
      check_36bb073df22f_22.prohibitions ≠ [] ∧ e.scope check_36bb073df22f_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_36bb073df22f_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_36bb073df22f_22 e
example : tests check_36bb073df22f_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第三十八条（节选）　环境卫生作业单位承揽的作业项目不得转包。
单项禁止记录核对
-/
def check_2e08932e9c88_38 : Rule :=
  ⟨"环境卫生作业单位承揽的作业项目", ["不得转包"]⟩
theorem rule_2e08932e9c88_38 (e : Evidence) :
    (review check_2e08932e9c88_38 e = .noneOccurred ↔
      check_2e08932e9c88_38.prohibitions ≠ [] ∧ e.scope check_2e08932e9c88_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2e08932e9c88_38.prohibitions, e.occurred s = .no) ∧
    (review check_2e08932e9c88_38 e = .prohibitedSeen ↔
      check_2e08932e9c88_38.prohibitions ≠ [] ∧ e.scope check_2e08932e9c88_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2e08932e9c88_38.prohibitions, e.occurred s = .yes) :=
  outcomes check_2e08932e9c88_38 e
example : tests check_2e08932e9c88_38 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第二十七条（节选）　房地产抵押期间，抵押人未取得抵押权人的书面同意，不得将已抵押的房屋转让或者翻建、改建、扩建、改变用途。
单项禁止记录核对
-/
def check_08a127f5685d_27 : Rule :=
  ⟨"房地产抵押期间，抵押人未取得抵押权人的书面同意，", ["不得将已抵押的房屋转让或者翻建、改建、扩建、改变用途"]⟩
theorem rule_08a127f5685d_27 (e : Evidence) :
    (review check_08a127f5685d_27 e = .noneOccurred ↔
      check_08a127f5685d_27.prohibitions ≠ [] ∧ e.scope check_08a127f5685d_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_08a127f5685d_27.prohibitions, e.occurred s = .no) ∧
    (review check_08a127f5685d_27 e = .prohibitedSeen ↔
      check_08a127f5685d_27.prohibitions ≠ [] ∧ e.scope check_08a127f5685d_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_08a127f5685d_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_08a127f5685d_27 e
example : tests check_08a127f5685d_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第三十四条（节选）　男女双方对夫妻共同财产和共同债务享有知情权，一方需要了解财产、债务状况，另一方不得隐瞒。
单项禁止记录核对
-/
def check_14f4b20b85f3_34 : Rule :=
  ⟨"男女双方对夫妻共同财产和共同债务享有知情权，一方需要了解财产、债务状况，另一方", ["不得隐瞒"]⟩
theorem rule_14f4b20b85f3_34 (e : Evidence) :
    (review check_14f4b20b85f3_34 e = .noneOccurred ↔
      check_14f4b20b85f3_34.prohibitions ≠ [] ∧ e.scope check_14f4b20b85f3_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_14f4b20b85f3_34.prohibitions, e.occurred s = .no) ∧
    (review check_14f4b20b85f3_34 e = .prohibitedSeen ↔
      check_14f4b20b85f3_34.prohibitions ≠ [] ∧ e.scope check_14f4b20b85f3_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_14f4b20b85f3_34.prohibitions, e.occurred s = .yes) :=
  outcomes check_14f4b20b85f3_34 e
example : tests check_14f4b20b85f3_34 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第三条（节选）　归侨、侨眷享有宪法和法律规定的公民的权利，并履行宪法和法律规定的公民的义务，任何单位或者个人对归侨、侨眷不得歧视。
单项禁止记录核对
-/
def check_00cac4a9806e_3 : Rule :=
  ⟨"归侨、侨眷享有宪法和法律规定的公民的权利，并履行宪法和法律规定的公民的义务，任何单位或者个人对归侨、侨眷", ["不得歧视"]⟩
theorem rule_00cac4a9806e_3 (e : Evidence) :
    (review check_00cac4a9806e_3 e = .noneOccurred ↔
      check_00cac4a9806e_3.prohibitions ≠ [] ∧ e.scope check_00cac4a9806e_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_00cac4a9806e_3.prohibitions, e.occurred s = .no) ∧
    (review check_00cac4a9806e_3 e = .prohibitedSeen ↔
      check_00cac4a9806e_3.prohibitions ≠ [] ∧ e.scope check_00cac4a9806e_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_00cac4a9806e_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_00cac4a9806e_3 e
example : tests check_00cac4a9806e_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第十八条（节选）　归侨、侨眷职工申请出境定居，符合出入境管理规定的，所在单位和有关部门不得阻挠。
单项禁止记录核对
-/
def check_00cac4a9806e_18 : Rule :=
  ⟨"归侨、侨眷职工申请出境定居，符合出入境管理规定的，所在单位和有关部门", ["不得阻挠"]⟩
theorem rule_00cac4a9806e_18 (e : Evidence) :
    (review check_00cac4a9806e_18 e = .noneOccurred ↔
      check_00cac4a9806e_18.prohibitions ≠ [] ∧ e.scope check_00cac4a9806e_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_00cac4a9806e_18.prohibitions, e.occurred s = .no) ∧
    (review check_00cac4a9806e_18 e = .prohibitedSeen ↔
      check_00cac4a9806e_18.prohibitions ≠ [] ∧ e.scope check_00cac4a9806e_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_00cac4a9806e_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_00cac4a9806e_18 e
example : tests check_00cac4a9806e_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第四十七条（节选）　评标委员会不得向投标人提出带有暗示性或者诱导性的问题，或者向其明确投标文件中的遗漏和错误。
单项禁止记录核对
-/
def check_cea0dbc5abea_47 : Rule :=
  ⟨"评标委员会", ["不得向投标人提出带有暗示性或者诱导性的问题，或者向其明确投标文件中的遗漏和错误"]⟩
theorem rule_cea0dbc5abea_47 (e : Evidence) :
    (review check_cea0dbc5abea_47 e = .noneOccurred ↔
      check_cea0dbc5abea_47.prohibitions ≠ [] ∧ e.scope check_cea0dbc5abea_47.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cea0dbc5abea_47.prohibitions, e.occurred s = .no) ∧
    (review check_cea0dbc5abea_47 e = .prohibitedSeen ↔
      check_cea0dbc5abea_47.prohibitions ≠ [] ∧ e.scope check_cea0dbc5abea_47.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cea0dbc5abea_47.prohibitions, e.occurred s = .yes) :=
  outcomes check_cea0dbc5abea_47 e
example : tests check_cea0dbc5abea_47 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第五十三条（节选）　招标人不得向中标人提出压低报价、增加工作量、缩短工期或者其他违背中标人意愿的要求，以此作为发出中标通知书和签订合同的条件。
单项禁止记录核对
-/
def check_cea0dbc5abea_53 : Rule :=
  ⟨"招标人", ["不得向中标人提出压低报价、增加工作量、缩短工期或者其他违背中标人意愿的要求，以此作为发出中标通知书和签订合同的条件"]⟩
theorem rule_cea0dbc5abea_53 (e : Evidence) :
    (review check_cea0dbc5abea_53 e = .noneOccurred ↔
      check_cea0dbc5abea_53.prohibitions ≠ [] ∧ e.scope check_cea0dbc5abea_53.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cea0dbc5abea_53.prohibitions, e.occurred s = .no) ∧
    (review check_cea0dbc5abea_53 e = .prohibitedSeen ↔
      check_cea0dbc5abea_53.prohibitions ≠ [] ∧ e.scope check_cea0dbc5abea_53.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cea0dbc5abea_53.prohibitions, e.occurred s = .yes) :=
  outcomes check_cea0dbc5abea_53 e
example : tests check_cea0dbc5abea_53 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第四十五条（节选）　民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_5824505e4a11_45 : Rule :=
  ⟨"民营经济组织及其经营者的人身权利、财产权利以及经营自主权等合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_5824505e4a11_45 (e : Evidence) :
    (review check_5824505e4a11_45 e = .noneOccurred ↔
      check_5824505e4a11_45.prohibitions ≠ [] ∧ e.scope check_5824505e4a11_45.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5824505e4a11_45.prohibitions, e.occurred s = .no) ∧
    (review check_5824505e4a11_45 e = .prohibitedSeen ↔
      check_5824505e4a11_45.prohibitions ≠ [] ∧ e.scope check_5824505e4a11_45.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5824505e4a11_45.prohibitions, e.occurred s = .yes) :=
  outcomes check_5824505e4a11_45 e
example : tests check_5824505e4a11_45 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第二十二条（节选）　建设单位不得将建设工程的地基基础分部、主体结构分部和屋面工程分部发包给不同的施工单位，不得将建设工程中的一项检测业务拆分委托不同的检测单位，不得压缩合同约定的工期。
并列禁止记录核对
-/
def check_942a65b11222_22 : Rule :=
  ⟨"建设单位", ["不得将建设工程的地基基础分部、主体结构分部和屋面工程分部发包给不同的施工单位", "不得将建设工程中的一项检测业务拆分委托不同的检测单位", "不得压缩合同约定的工期"]⟩
theorem rule_942a65b11222_22 (e : Evidence) :
    (review check_942a65b11222_22 e = .noneOccurred ↔
      check_942a65b11222_22.prohibitions ≠ [] ∧ e.scope check_942a65b11222_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_942a65b11222_22.prohibitions, e.occurred s = .no) ∧
    (review check_942a65b11222_22 e = .prohibitedSeen ↔
      check_942a65b11222_22.prohibitions ≠ [] ∧ e.scope check_942a65b11222_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_942a65b11222_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_942a65b11222_22 e
example : tests check_942a65b11222_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第四十一条（节选）　旅行社组织、接待旅游者，不得指定具体购物场所，不得安排另行付费旅游项目。
并列禁止记录核对
-/
def check_115f71d614de_41 : Rule :=
  ⟨"旅行社组织、接待旅游者，", ["不得指定具体购物场所", "不得安排另行付费旅游项目"]⟩
theorem rule_115f71d614de_41 (e : Evidence) :
    (review check_115f71d614de_41 e = .noneOccurred ↔
      check_115f71d614de_41.prohibitions ≠ [] ∧ e.scope check_115f71d614de_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_115f71d614de_41.prohibitions, e.occurred s = .no) ∧
    (review check_115f71d614de_41 e = .prohibitedSeen ↔
      check_115f71d614de_41.prohibitions ≠ [] ∧ e.scope check_115f71d614de_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_115f71d614de_41.prohibitions, e.occurred s = .yes) :=
  outcomes check_115f71d614de_41 e
example : tests check_115f71d614de_41 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第十九条（节选）　召集提名或者预选村民委员会主任、副主任、委员候选人的村民会议、村民小组会议，不设委托投票和流动票箱，同时被提名两种以上职务的候选人，所得选票不得相加计算。
单项禁止记录核对
-/
def check_9aa1d2537adf_19 : Rule :=
  ⟨"召集提名或者预选村民委员会主任、副主任、委员候选人的村民会议、村民小组会议，不设委托投票和流动票箱，同时被提名两种以上职务的候选人，所得选票", ["不得相加计算"]⟩
theorem rule_9aa1d2537adf_19 (e : Evidence) :
    (review check_9aa1d2537adf_19 e = .noneOccurred ↔
      check_9aa1d2537adf_19.prohibitions ≠ [] ∧ e.scope check_9aa1d2537adf_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9aa1d2537adf_19.prohibitions, e.occurred s = .no) ∧
    (review check_9aa1d2537adf_19 e = .prohibitedSeen ↔
      check_9aa1d2537adf_19.prohibitions ≠ [] ∧ e.scope check_9aa1d2537adf_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9aa1d2537adf_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_9aa1d2537adf_19 e
example : tests check_9aa1d2537adf_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第二十三条（节选）　经营者提供商品不得短缺数量，不得将包装物的重量作为商品的计价依据，不得拒绝消费者对计量复核的要求。
并列禁止记录核对
-/
def check_79513a30ca8f_23 : Rule :=
  ⟨"经营者提供商品", ["不得短缺数量", "不得将包装物的重量作为商品的计价依据", "不得拒绝消费者对计量复核的要求"]⟩
theorem rule_79513a30ca8f_23 (e : Evidence) :
    (review check_79513a30ca8f_23 e = .noneOccurred ↔
      check_79513a30ca8f_23.prohibitions ≠ [] ∧ e.scope check_79513a30ca8f_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_79513a30ca8f_23.prohibitions, e.occurred s = .no) ∧
    (review check_79513a30ca8f_23 e = .prohibitedSeen ↔
      check_79513a30ca8f_23.prohibitions ≠ [] ∧ e.scope check_79513a30ca8f_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_79513a30ca8f_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_79513a30ca8f_23 e
example : tests check_79513a30ca8f_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第四十一条（节选）　机动车经营者销售机动车时，不得搭售汽车附件，以及强制消费者向指定的保险人投保或者接受指定的装饰装潢服务。
单项禁止记录核对
-/
def check_79513a30ca8f_41 : Rule :=
  ⟨"机动车经营者销售机动车时，", ["不得搭售汽车附件，以及强制消费者向指定的保险人投保或者接受指定的装饰装潢服务"]⟩
theorem rule_79513a30ca8f_41 (e : Evidence) :
    (review check_79513a30ca8f_41 e = .noneOccurred ↔
      check_79513a30ca8f_41.prohibitions ≠ [] ∧ e.scope check_79513a30ca8f_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_79513a30ca8f_41.prohibitions, e.occurred s = .no) ∧
    (review check_79513a30ca8f_41 e = .prohibitedSeen ↔
      check_79513a30ca8f_41.prohibitions ≠ [] ∧ e.scope check_79513a30ca8f_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_79513a30ca8f_41.prohibitions, e.occurred s = .yes) :=
  outcomes check_79513a30ca8f_41 e
example : tests check_79513a30ca8f_41 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
