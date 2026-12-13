import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第四十三条（节选）　公办学校教师不得从事或者组织学生参加有偿家教和有偿培训，不得到社会办学机构兼职兼课。
并列禁止记录核对
-/
def check_ff0a24b463c4_43 : Rule :=
  ⟨"公办学校教师", ["不得从事或者组织学生参加有偿家教和有偿培训", "不得到社会办学机构兼职兼课"]⟩
theorem rule_ff0a24b463c4_43 (e : Evidence) :
    (review check_ff0a24b463c4_43 e = .noneOccurred ↔
      check_ff0a24b463c4_43.prohibitions ≠ [] ∧ e.scope check_ff0a24b463c4_43.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ff0a24b463c4_43.prohibitions, e.occurred s = .no) ∧
    (review check_ff0a24b463c4_43 e = .prohibitedSeen ↔
      check_ff0a24b463c4_43.prohibitions ≠ [] ∧ e.scope check_ff0a24b463c4_43.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ff0a24b463c4_43.prohibitions, e.occurred s = .yes) :=
  outcomes check_ff0a24b463c4_43 e
example : tests check_ff0a24b463c4_43 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第二十九条（节选）　综合评标专家库的管理、使用单位及其工作人员，不得利用工作之便非法干预评标专家抽取活动或者获取、泄露评标专家信息，不得与招标人或者投标人串通谋取非法利益。
并列禁止记录核对
-/
def check_f89ec83c9176_29 : Rule :=
  ⟨"综合评标专家库的管理、使用单位及其工作人员，", ["不得利用工作之便非法干预评标专家抽取活动或者获取、泄露评标专家信息", "不得与招标人或者投标人串通谋取非法利益"]⟩
theorem rule_f89ec83c9176_29 (e : Evidence) :
    (review check_f89ec83c9176_29 e = .noneOccurred ↔
      check_f89ec83c9176_29.prohibitions ≠ [] ∧ e.scope check_f89ec83c9176_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f89ec83c9176_29.prohibitions, e.occurred s = .no) ∧
    (review check_f89ec83c9176_29 e = .prohibitedSeen ↔
      check_f89ec83c9176_29.prohibitions ≠ [] ∧ e.scope check_f89ec83c9176_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f89ec83c9176_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_f89ec83c9176_29 e
example : tests check_f89ec83c9176_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第二十九条（节选）　从事货物装载活动的经营者不得超限装载货物，不得为无号牌或者无车辆行驶证、营运证的货运车辆装载货物。
并列禁止记录核对
-/
def check_90ef4a6a5fc5_29 : Rule :=
  ⟨"从事货物装载活动的经营者", ["不得超限装载货物", "不得为无号牌或者无车辆行驶证、营运证的货运车辆装载货物"]⟩
theorem rule_90ef4a6a5fc5_29 (e : Evidence) :
    (review check_90ef4a6a5fc5_29 e = .noneOccurred ↔
      check_90ef4a6a5fc5_29.prohibitions ≠ [] ∧ e.scope check_90ef4a6a5fc5_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_90ef4a6a5fc5_29.prohibitions, e.occurred s = .no) ∧
    (review check_90ef4a6a5fc5_29 e = .prohibitedSeen ↔
      check_90ef4a6a5fc5_29.prohibitions ≠ [] ∧ e.scope check_90ef4a6a5fc5_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_90ef4a6a5fc5_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_90ef4a6a5fc5_29 e
example : tests check_90ef4a6a5fc5_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《湖北省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805de2c478b
原文节选
第三十条（节选）　农村公路建设不得损害农民利益，不得采用强制手段向单位和个人集资。
并列禁止记录核对
-/
def check_d1ff492bedb4_30 : Rule :=
  ⟨"农村公路建设", ["不得损害农民利益", "不得采用强制手段向单位和个人集资"]⟩
theorem rule_d1ff492bedb4_30 (e : Evidence) :
    (review check_d1ff492bedb4_30 e = .noneOccurred ↔
      check_d1ff492bedb4_30.prohibitions ≠ [] ∧ e.scope check_d1ff492bedb4_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d1ff492bedb4_30.prohibitions, e.occurred s = .no) ∧
    (review check_d1ff492bedb4_30 e = .prohibitedSeen ↔
      check_d1ff492bedb4_30.prohibitions ≠ [] ∧ e.scope check_d1ff492bedb4_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d1ff492bedb4_30.prohibitions, e.occurred s = .yes) :=
  outcomes check_d1ff492bedb4_30 e
example : tests check_d1ff492bedb4_30 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第三十九条（节选）　农民集体所有的土地的使用权不得出让、转让或者出租用于非农业建设。
单项禁止记录核对
-/
def check_4631bcea6ac5_39 : Rule :=
  ⟨"农民集体所有的土地的使用权", ["不得出让、转让或者出租用于非农业建设"]⟩
theorem rule_4631bcea6ac5_39 (e : Evidence) :
    (review check_4631bcea6ac5_39 e = .noneOccurred ↔
      check_4631bcea6ac5_39.prohibitions ≠ [] ∧ e.scope check_4631bcea6ac5_39.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4631bcea6ac5_39.prohibitions, e.occurred s = .no) ∧
    (review check_4631bcea6ac5_39 e = .prohibitedSeen ↔
      check_4631bcea6ac5_39.prohibitions ≠ [] ∧ e.scope check_4631bcea6ac5_39.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4631bcea6ac5_39.prohibitions, e.occurred s = .yes) :=
  outcomes check_4631bcea6ac5_39 e
example : tests check_4631bcea6ac5_39 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第三十六条（节选）　土壤污染控制区内禁止新建、改建、扩建与土壤污染控制或者修复无关的建筑物、设施，以及其他可能损害公众健康和生活环境的土地利用行为。
单项禁止记录核对
-/
def check_b306c911ce54_36 : Rule :=
  ⟨"土壤污染控制区内", ["禁止新建、改建、扩建与土壤污染控制或者修复无关的建筑物、设施，以及其他可能损害公众健康和生活环境的土地利用行为"]⟩
theorem rule_b306c911ce54_36 (e : Evidence) :
    (review check_b306c911ce54_36 e = .noneOccurred ↔
      check_b306c911ce54_36.prohibitions ≠ [] ∧ e.scope check_b306c911ce54_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b306c911ce54_36.prohibitions, e.occurred s = .no) ∧
    (review check_b306c911ce54_36 e = .prohibitedSeen ↔
      check_b306c911ce54_36.prohibitions ≠ [] ∧ e.scope check_b306c911ce54_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b306c911ce54_36.prohibitions, e.occurred s = .yes) :=
  outcomes check_b306c911ce54_36 e
example : tests check_b306c911ce54_36 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第五十三条（节选）　宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房不得转让、抵押或者作为实物投资。
单项禁止记录核对
-/
def check_eb60720ae008_53 : Rule :=
  ⟨"宗教活动场所用于宗教活动的房屋、构筑物及其附属的宗教教职人员生活用房", ["不得转让、抵押或者作为实物投资"]⟩
theorem rule_eb60720ae008_53 (e : Evidence) :
    (review check_eb60720ae008_53 e = .noneOccurred ↔
      check_eb60720ae008_53.prohibitions ≠ [] ∧ e.scope check_eb60720ae008_53.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_eb60720ae008_53.prohibitions, e.occurred s = .no) ∧
    (review check_eb60720ae008_53 e = .prohibitedSeen ↔
      check_eb60720ae008_53.prohibitions ≠ [] ∧ e.scope check_eb60720ae008_53.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_eb60720ae008_53.prohibitions, e.occurred s = .yes) :=
  outcomes check_eb60720ae008_53 e
example : tests check_eb60720ae008_53 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第六条（节选）　广告内容应真实、合法，符合社会主义精神文明建设的要求，不得欺骗和误导消费者。
单项禁止记录核对
-/
def check_926344260f0c_6 : Rule :=
  ⟨"广告内容应真实、合法，符合社会主义精神文明建设的要求，", ["不得欺骗和误导消费者"]⟩
theorem rule_926344260f0c_6 (e : Evidence) :
    (review check_926344260f0c_6 e = .noneOccurred ↔
      check_926344260f0c_6.prohibitions ≠ [] ∧ e.scope check_926344260f0c_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_926344260f0c_6.prohibitions, e.occurred s = .no) ∧
    (review check_926344260f0c_6 e = .prohibitedSeen ↔
      check_926344260f0c_6.prohibitions ≠ [] ∧ e.scope check_926344260f0c_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_926344260f0c_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_926344260f0c_6 e
example : tests check_926344260f0c_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第五条（节选）　民族自治地方财政因此而增加的收入，作为民族自治地方经济建设和社会发展的自有资金留用，不得抵减上级补贴。
单项禁止记录核对
-/
def check_b8a9cbb76102_5 : Rule :=
  ⟨"民族自治地方财政因此而增加的收入，作为民族自治地方经济建设和社会发展的自有资金留用，", ["不得抵减上级补贴"]⟩
theorem rule_b8a9cbb76102_5 (e : Evidence) :
    (review check_b8a9cbb76102_5 e = .noneOccurred ↔
      check_b8a9cbb76102_5.prohibitions ≠ [] ∧ e.scope check_b8a9cbb76102_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b8a9cbb76102_5.prohibitions, e.occurred s = .no) ∧
    (review check_b8a9cbb76102_5 e = .prohibitedSeen ↔
      check_b8a9cbb76102_5.prohibitions ≠ [] ∧ e.scope check_b8a9cbb76102_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b8a9cbb76102_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_b8a9cbb76102_5 e
example : tests check_b8a9cbb76102_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第二十条（节选）　颁发职业资格证书除工本费外，不得收取其他费用。
单项禁止记录核对
-/
def check_f1126cabf11c_20 : Rule :=
  ⟨"颁发职业资格证书除工本费外，", ["不得收取其他费用"]⟩
theorem rule_f1126cabf11c_20 (e : Evidence) :
    (review check_f1126cabf11c_20 e = .noneOccurred ↔
      check_f1126cabf11c_20.prohibitions ≠ [] ∧ e.scope check_f1126cabf11c_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f1126cabf11c_20.prohibitions, e.occurred s = .no) ∧
    (review check_f1126cabf11c_20 e = .prohibitedSeen ↔
      check_f1126cabf11c_20.prohibitions ≠ [] ∧ e.scope check_f1126cabf11c_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f1126cabf11c_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_f1126cabf11c_20 e
example : tests check_f1126cabf11c_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第三十三条（节选）　农村劳动者进城就业享有与城镇劳动者平等的劳动权利，任何组织、个人不得对农村劳动者进城就业设置歧视性限制，不得对农村劳动者有就业歧视行为。
并列禁止记录核对
-/
def check_436973e351c5_33 : Rule :=
  ⟨"农村劳动者进城就业享有与城镇劳动者平等的劳动权利，任何组织、个人", ["不得对农村劳动者进城就业设置歧视性限制", "不得对农村劳动者有就业歧视行为"]⟩
theorem rule_436973e351c5_33 (e : Evidence) :
    (review check_436973e351c5_33 e = .noneOccurred ↔
      check_436973e351c5_33.prohibitions ≠ [] ∧ e.scope check_436973e351c5_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_436973e351c5_33.prohibitions, e.occurred s = .no) ∧
    (review check_436973e351c5_33 e = .prohibitedSeen ↔
      check_436973e351c5_33.prohibitions ≠ [] ∧ e.scope check_436973e351c5_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_436973e351c5_33.prohibitions, e.occurred s = .yes) :=
  outcomes check_436973e351c5_33 e
example : tests check_436973e351c5_33 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《湖北省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d40b077de5
原文节选
第二十六条（节选）　旅游者的合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_f1ee77ccddae_26 : Rule :=
  ⟨"旅游者的合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_f1ee77ccddae_26 (e : Evidence) :
    (review check_f1ee77ccddae_26 e = .noneOccurred ↔
      check_f1ee77ccddae_26.prohibitions ≠ [] ∧ e.scope check_f1ee77ccddae_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f1ee77ccddae_26.prohibitions, e.occurred s = .no) ∧
    (review check_f1ee77ccddae_26 e = .prohibitedSeen ↔
      check_f1ee77ccddae_26.prohibitions ≠ [] ∧ e.scope check_f1ee77ccddae_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f1ee77ccddae_26.prohibitions, e.occurred s = .yes) :=
  outcomes check_f1ee77ccddae_26 e
example : tests check_f1ee77ccddae_26 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第十七条（节选）　经批准的水功能区划是水资源保护与开发利用、水污染防治和水环境综合治理的重要依据，未经法定程序不得修改。
单项禁止记录核对
-/
def check_11584eabb1f8_17 : Rule :=
  ⟨"经批准的水功能区划是水资源保护与开发利用、水污染防治和水环境综合治理的重要依据，未经法定程序", ["不得修改"]⟩
theorem rule_11584eabb1f8_17 (e : Evidence) :
    (review check_11584eabb1f8_17 e = .noneOccurred ↔
      check_11584eabb1f8_17.prohibitions ≠ [] ∧ e.scope check_11584eabb1f8_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_11584eabb1f8_17.prohibitions, e.occurred s = .no) ∧
    (review check_11584eabb1f8_17 e = .prohibitedSeen ↔
      check_11584eabb1f8_17.prohibitions ≠ [] ∧ e.scope check_11584eabb1f8_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_11584eabb1f8_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_11584eabb1f8_17 e
example : tests check_11584eabb1f8_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第二十九条（节选）　清江流域禁止生产、销售和使用含磷的洗衣粉、洗涤剂、清洁剂等洗涤用品。
单项禁止记录核对
-/
def check_c29499afb362_29 : Rule :=
  ⟨"清江流域", ["禁止生产、销售和使用含磷的洗衣粉、洗涤剂、清洁剂等洗涤用品"]⟩
theorem rule_c29499afb362_29 (e : Evidence) :
    (review check_c29499afb362_29 e = .noneOccurred ↔
      check_c29499afb362_29.prohibitions ≠ [] ∧ e.scope check_c29499afb362_29.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c29499afb362_29.prohibitions, e.occurred s = .no) ∧
    (review check_c29499afb362_29 e = .prohibitedSeen ↔
      check_c29499afb362_29.prohibitions ≠ [] ∧ e.scope check_c29499afb362_29.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c29499afb362_29.prohibitions, e.occurred s = .yes) :=
  outcomes check_c29499afb362_29 e
example : tests check_c29499afb362_29 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第三十四条（节选）　信用服务机构、行业协会、其他企业事业单位和组织不得将个人信用信息采集与其他服务捆绑，强迫或者变相强迫信用主体同意。
单项禁止记录核对
-/
def check_6b9207781be9_34 : Rule :=
  ⟨"信用服务机构、行业协会、其他企业事业单位和组织", ["不得将个人信用信息采集与其他服务捆绑，强迫或者变相强迫信用主体同意"]⟩
theorem rule_6b9207781be9_34 (e : Evidence) :
    (review check_6b9207781be9_34 e = .noneOccurred ↔
      check_6b9207781be9_34.prohibitions ≠ [] ∧ e.scope check_6b9207781be9_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6b9207781be9_34.prohibitions, e.occurred s = .no) ∧
    (review check_6b9207781be9_34 e = .prohibitedSeen ↔
      check_6b9207781be9_34.prohibitions ≠ [] ∧ e.scope check_6b9207781be9_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6b9207781be9_34.prohibitions, e.occurred s = .yes) :=
  outcomes check_6b9207781be9_34 e
example : tests check_6b9207781be9_34 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
