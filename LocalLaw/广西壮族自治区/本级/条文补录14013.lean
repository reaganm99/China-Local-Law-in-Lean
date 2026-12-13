import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第十八条（节选）　任何单位和个人不得侵犯他人专利权，不得假冒专利，不得为侵犯他人专利权或者假冒专利提供制造、销售、使用等便利条件。
并列禁止记录核对
-/
def check_eff5ff5e8164_18 : Rule :=
  ⟨"任何单位和个人", ["不得侵犯他人专利权", "不得假冒专利", "不得为侵犯他人专利权或者假冒专利提供制造、销售、使用等便利条件"]⟩
theorem rule_eff5ff5e8164_18 (e : Evidence) :
    (review check_eff5ff5e8164_18 e = .noneOccurred ↔
      check_eff5ff5e8164_18.prohibitions ≠ [] ∧ e.scope check_eff5ff5e8164_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_eff5ff5e8164_18.prohibitions, e.occurred s = .no) ∧
    (review check_eff5ff5e8164_18 e = .prohibitedSeen ↔
      check_eff5ff5e8164_18.prohibitions ≠ [] ∧ e.scope check_eff5ff5e8164_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_eff5ff5e8164_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_eff5ff5e8164_18 e
example : tests check_eff5ff5e8164_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第四十五条（节选）　担任公司高级管理职务的人员和法律、法规规定不能担任或者兼任董事、监事的人员，不得担任职工董事、职工监事。
单项禁止记录核对
-/
def check_b25e711425e5_45 : Rule :=
  ⟨"担任公司高级管理职务的人员和法律、法规规定不能担任或者兼任董事、监事的人员，", ["不得担任职工董事、职工监事"]⟩
theorem rule_b25e711425e5_45 (e : Evidence) :
    (review check_b25e711425e5_45 e = .noneOccurred ↔
      check_b25e711425e5_45.prohibitions ≠ [] ∧ e.scope check_b25e711425e5_45.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b25e711425e5_45.prohibitions, e.occurred s = .no) ∧
    (review check_b25e711425e5_45 e = .prohibitedSeen ↔
      check_b25e711425e5_45.prohibitions ≠ [] ∧ e.scope check_b25e711425e5_45.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b25e711425e5_45.prohibitions, e.occurred s = .yes) :=
  outcomes check_b25e711425e5_45 e
example : tests check_b25e711425e5_45 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第十四条（节选）　在能够满足用水需求的规模化供水工程覆盖区域内,不得新建抽取地下水的经营性供水工程。
单项禁止记录核对
-/
def check_a762b80d8c52_14 : Rule :=
  ⟨"在能够满足用水需求的规模化供水工程覆盖区域内,", ["不得新建抽取地下水的经营性供水工程"]⟩
theorem rule_a762b80d8c52_14 (e : Evidence) :
    (review check_a762b80d8c52_14 e = .noneOccurred ↔
      check_a762b80d8c52_14.prohibitions ≠ [] ∧ e.scope check_a762b80d8c52_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a762b80d8c52_14.prohibitions, e.occurred s = .no) ∧
    (review check_a762b80d8c52_14 e = .prohibitedSeen ↔
      check_a762b80d8c52_14.prohibitions ≠ [] ∧ e.scope check_a762b80d8c52_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a762b80d8c52_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_a762b80d8c52_14 e
example : tests check_a762b80d8c52_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第二十八条（节选）　严格保护沙坝的自然性和海岸景观的完整性，禁止在沙坝上新建、扩建永久性建筑物。
单项禁止记录核对
-/
def check_a758dd9a3a8e_28 : Rule :=
  ⟨"严格保护沙坝的自然性和海岸景观的完整性，", ["禁止在沙坝上新建、扩建永久性建筑物"]⟩
theorem rule_a758dd9a3a8e_28 (e : Evidence) :
    (review check_a758dd9a3a8e_28 e = .noneOccurred ↔
      check_a758dd9a3a8e_28.prohibitions ≠ [] ∧ e.scope check_a758dd9a3a8e_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a758dd9a3a8e_28.prohibitions, e.occurred s = .no) ∧
    (review check_a758dd9a3a8e_28 e = .prohibitedSeen ↔
      check_a758dd9a3a8e_28.prohibitions ≠ [] ∧ e.scope check_a758dd9a3a8e_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a758dd9a3a8e_28.prohibitions, e.occurred s = .yes) :=
  outcomes check_a758dd9a3a8e_28 e
example : tests check_a758dd9a3a8e_28 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第二十三条（节选）　以非法手段取得的证据，不得作为认定案件事实的根据。
单项禁止记录核对
-/
def check_168518b7c9d2_23 : Rule :=
  ⟨"以非法手段取得的证据，", ["不得作为认定案件事实的根据"]⟩
theorem rule_168518b7c9d2_23 (e : Evidence) :
    (review check_168518b7c9d2_23 e = .noneOccurred ↔
      check_168518b7c9d2_23.prohibitions ≠ [] ∧ e.scope check_168518b7c9d2_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_168518b7c9d2_23.prohibitions, e.occurred s = .no) ∧
    (review check_168518b7c9d2_23 e = .prohibitedSeen ↔
      check_168518b7c9d2_23.prohibitions ≠ [] ∧ e.scope check_168518b7c9d2_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_168518b7c9d2_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_168518b7c9d2_23 e
example : tests check_168518b7c9d2_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第三十四条（节选）　巴马盘阳河流域生态环境保护范围内，未经县级以上人民政府有关主管部门批准，不得从事探矿、开发地下河资源的活动。
单项禁止记录核对
-/
def check_43f787d9297f_34 : Rule :=
  ⟨"巴马盘阳河流域生态环境保护范围内，未经县级以上人民政府有关主管部门批准，", ["不得从事探矿、开发地下河资源的活动"]⟩
theorem rule_43f787d9297f_34 (e : Evidence) :
    (review check_43f787d9297f_34 e = .noneOccurred ↔
      check_43f787d9297f_34.prohibitions ≠ [] ∧ e.scope check_43f787d9297f_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_43f787d9297f_34.prohibitions, e.occurred s = .no) ∧
    (review check_43f787d9297f_34 e = .prohibitedSeen ↔
      check_43f787d9297f_34.prohibitions ≠ [] ∧ e.scope check_43f787d9297f_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_43f787d9297f_34.prohibitions, e.occurred s = .yes) :=
  outcomes check_43f787d9297f_34 e
example : tests check_43f787d9297f_34 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第三十五条（节选）　任何单位和个人未经自治区人民政府文物行政部门批准，不得搭架临摹古代岩画、石窟造像、墓葬壁画和测绘古遗址、古建筑、纪念建筑等。
单项禁止记录核对
-/
def check_9a7551d8aa07_35 : Rule :=
  ⟨"任何单位和个人未经自治区人民政府文物行政部门批准，", ["不得搭架临摹古代岩画、石窟造像、墓葬壁画和测绘古遗址、古建筑、纪念建筑等"]⟩
theorem rule_9a7551d8aa07_35 (e : Evidence) :
    (review check_9a7551d8aa07_35 e = .noneOccurred ↔
      check_9a7551d8aa07_35.prohibitions ≠ [] ∧ e.scope check_9a7551d8aa07_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9a7551d8aa07_35.prohibitions, e.occurred s = .no) ∧
    (review check_9a7551d8aa07_35 e = .prohibitedSeen ↔
      check_9a7551d8aa07_35.prohibitions ≠ [] ∧ e.scope check_9a7551d8aa07_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9a7551d8aa07_35.prohibitions, e.occurred s = .yes) :=
  outcomes check_9a7551d8aa07_35 e
example : tests check_9a7551d8aa07_35 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第二十一条（节选）　对符合七日内无理由退货规定的，经营者不得以任何理由拒绝。
单项禁止记录核对
-/
def check_806d2f66e240_21 : Rule :=
  ⟨"对符合七日内无理由退货规定的，经营者", ["不得以任何理由拒绝"]⟩
theorem rule_806d2f66e240_21 (e : Evidence) :
    (review check_806d2f66e240_21 e = .noneOccurred ↔
      check_806d2f66e240_21.prohibitions ≠ [] ∧ e.scope check_806d2f66e240_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_806d2f66e240_21.prohibitions, e.occurred s = .no) ∧
    (review check_806d2f66e240_21 e = .prohibitedSeen ↔
      check_806d2f66e240_21.prohibitions ≠ [] ∧ e.scope check_806d2f66e240_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_806d2f66e240_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_806d2f66e240_21 e
example : tests check_806d2f66e240_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第二十四条（节选）　港口建设项目竣工验收按国家有关规定执行，未经验收合格的港口建设项目不得投入使用。
单项禁止记录核对
-/
def check_e68db408a5d3_24 : Rule :=
  ⟨"港口建设项目竣工验收按国家有关规定执行，未经验收合格的港口建设项目", ["不得投入使用"]⟩
theorem rule_e68db408a5d3_24 (e : Evidence) :
    (review check_e68db408a5d3_24 e = .noneOccurred ↔
      check_e68db408a5d3_24.prohibitions ≠ [] ∧ e.scope check_e68db408a5d3_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e68db408a5d3_24.prohibitions, e.occurred s = .no) ∧
    (review check_e68db408a5d3_24 e = .prohibitedSeen ↔
      check_e68db408a5d3_24.prohibitions ≠ [] ∧ e.scope check_e68db408a5d3_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e68db408a5d3_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_e68db408a5d3_24 e
example : tests check_e68db408a5d3_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第十九条（节选）　私营企业不得向员工收取押金和扣押居民身份证等有效证件，不得以其他非法方式强制保持或者解除劳动关系。
并列禁止记录核对
-/
def check_7a9b32ae00ee_19 : Rule :=
  ⟨"私营企业", ["不得向员工收取押金和扣押居民身份证等有效证件", "不得以其他非法方式强制保持或者解除劳动关系"]⟩
theorem rule_7a9b32ae00ee_19 (e : Evidence) :
    (review check_7a9b32ae00ee_19 e = .noneOccurred ↔
      check_7a9b32ae00ee_19.prohibitions ≠ [] ∧ e.scope check_7a9b32ae00ee_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7a9b32ae00ee_19.prohibitions, e.occurred s = .no) ∧
    (review check_7a9b32ae00ee_19 e = .prohibitedSeen ↔
      check_7a9b32ae00ee_19.prohibitions ≠ [] ∧ e.scope check_7a9b32ae00ee_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7a9b32ae00ee_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_7a9b32ae00ee_19 e
example : tests check_7a9b32ae00ee_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第三十条（节选）　税务机关对涉税专业服务机构从事涉税专业服务进行监管，不得强制、变相强制纳税人、扣缴义务人接受涉税专业服务或者指定、变相指定涉税专业服务机构。
单项禁止记录核对
-/
def check_7fee84fa050b_30 : Rule :=
  ⟨"税务机关对涉税专业服务机构从事涉税专业服务进行监管，", ["不得强制、变相强制纳税人、扣缴义务人接受涉税专业服务或者指定、变相指定涉税专业服务机构"]⟩
theorem rule_7fee84fa050b_30 (e : Evidence) :
    (review check_7fee84fa050b_30 e = .noneOccurred ↔
      check_7fee84fa050b_30.prohibitions ≠ [] ∧ e.scope check_7fee84fa050b_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7fee84fa050b_30.prohibitions, e.occurred s = .no) ∧
    (review check_7fee84fa050b_30 e = .prohibitedSeen ↔
      check_7fee84fa050b_30.prohibitions ≠ [] ∧ e.scope check_7fee84fa050b_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7fee84fa050b_30.prohibitions, e.occurred s = .yes) :=
  outcomes check_7fee84fa050b_30 e
example : tests check_7fee84fa050b_30 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第三十一条（节选）　税务机关及其工作人员为纳税人、扣缴义务人提供纳税服务不得收取费用，不得刁难纳税人、扣缴义务人，不得收受、索取纳税人、扣缴义务人财物或者谋取其他不正当利益。
并列禁止记录核对
-/
def check_7fee84fa050b_31 : Rule :=
  ⟨"税务机关及其工作人员为纳税人、扣缴义务人提供纳税服务", ["不得收取费用", "不得刁难纳税人、扣缴义务人", "不得收受、索取纳税人、扣缴义务人财物或者谋取其他不正当利益"]⟩
theorem rule_7fee84fa050b_31 (e : Evidence) :
    (review check_7fee84fa050b_31 e = .noneOccurred ↔
      check_7fee84fa050b_31.prohibitions ≠ [] ∧ e.scope check_7fee84fa050b_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7fee84fa050b_31.prohibitions, e.occurred s = .no) ∧
    (review check_7fee84fa050b_31 e = .prohibitedSeen ↔
      check_7fee84fa050b_31.prohibitions ≠ [] ∧ e.scope check_7fee84fa050b_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7fee84fa050b_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_7fee84fa050b_31 e
example : tests check_7fee84fa050b_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第三十六条（节选）　行人、非机动车、摩托车、残疾人专用车、拖拉机、履带车、三轮汽车、轮式专用机械车、全挂拖斗车，以及其他设计最高时速低于七十公里的车辆，不得进入高速公路。
单项禁止记录核对
-/
def check_a940fc36abe8_36 : Rule :=
  ⟨"行人、非机动车、摩托车、残疾人专用车、拖拉机、履带车、三轮汽车、轮式专用机械车、全挂拖斗车，以及其他设计最高时速低于七十公里的车辆，", ["不得进入高速公路"]⟩
theorem rule_a940fc36abe8_36 (e : Evidence) :
    (review check_a940fc36abe8_36 e = .noneOccurred ↔
      check_a940fc36abe8_36.prohibitions ≠ [] ∧ e.scope check_a940fc36abe8_36.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a940fc36abe8_36.prohibitions, e.occurred s = .no) ∧
    (review check_a940fc36abe8_36 e = .prohibitedSeen ↔
      check_a940fc36abe8_36.prohibitions ≠ [] ∧ e.scope check_a940fc36abe8_36.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a940fc36abe8_36.prohibitions, e.occurred s = .yes) :=
  outcomes check_a940fc36abe8_36 e
example : tests check_a940fc36abe8_36 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
