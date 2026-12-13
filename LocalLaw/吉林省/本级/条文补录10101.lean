import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第九条（节选）　核心区禁止任何单位和个人进入。
单项禁止记录核对
-/
def check_a52e78b2d8da_9 : Rule :=
  ⟨"核心区", ["禁止任何单位和个人进入"]⟩
theorem rule_a52e78b2d8da_9 (e : Evidence) :
    (review check_a52e78b2d8da_9 e = .noneOccurred ↔
      check_a52e78b2d8da_9.prohibitions ≠ [] ∧ e.scope check_a52e78b2d8da_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a52e78b2d8da_9.prohibitions, e.occurred s = .no) ∧
    (review check_a52e78b2d8da_9 e = .prohibitedSeen ↔
      check_a52e78b2d8da_9.prohibitions ≠ [] ∧ e.scope check_a52e78b2d8da_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a52e78b2d8da_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_a52e78b2d8da_9 e
example : tests check_a52e78b2d8da_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第三条（节选）　由省人大常委会任免的国家机关工作人员，在省人大常委会依法任免之前，不得到职、离职，不得对外公布。
并列禁止记录核对
-/
def check_9dd387639822_3 : Rule :=
  ⟨"由省人大常委会任免的国家机关工作人员，在省人大常委会依法任免之前，", ["不得到职、离职", "不得对外公布"]⟩
theorem rule_9dd387639822_3 (e : Evidence) :
    (review check_9dd387639822_3 e = .noneOccurred ↔
      check_9dd387639822_3.prohibitions ≠ [] ∧ e.scope check_9dd387639822_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9dd387639822_3.prohibitions, e.occurred s = .no) ∧
    (review check_9dd387639822_3 e = .prohibitedSeen ↔
      check_9dd387639822_3.prohibitions ≠ [] ∧ e.scope check_9dd387639822_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9dd387639822_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_9dd387639822_3 e
example : tests check_9dd387639822_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第九条（节选）　没有证件的，禁止销售。
单项禁止记录核对
-/
def check_5659c0141131_9 : Rule :=
  ⟨"没有证件的，", ["禁止销售"]⟩
theorem rule_5659c0141131_9 (e : Evidence) :
    (review check_5659c0141131_9 e = .noneOccurred ↔
      check_5659c0141131_9.prohibitions ≠ [] ∧ e.scope check_5659c0141131_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5659c0141131_9.prohibitions, e.occurred s = .no) ∧
    (review check_5659c0141131_9 e = .prohibitedSeen ↔
      check_5659c0141131_9.prohibitions ≠ [] ∧ e.scope check_5659c0141131_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5659c0141131_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_5659c0141131_9 e
example : tests check_5659c0141131_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第四十一条（节选）　农民专业合作社不得擅自改变设施农业用地的土地用途。
单项禁止记录核对
-/
def check_9b3e29d2d188_41 : Rule :=
  ⟨"农民专业合作社", ["不得擅自改变设施农业用地的土地用途"]⟩
theorem rule_9b3e29d2d188_41 (e : Evidence) :
    (review check_9b3e29d2d188_41 e = .noneOccurred ↔
      check_9b3e29d2d188_41.prohibitions ≠ [] ∧ e.scope check_9b3e29d2d188_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9b3e29d2d188_41.prohibitions, e.occurred s = .no) ∧
    (review check_9b3e29d2d188_41 e = .prohibitedSeen ↔
      check_9b3e29d2d188_41.prohibitions ≠ [] ∧ e.scope check_9b3e29d2d188_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9b3e29d2d188_41.prohibitions, e.occurred s = .yes) :=
  outcomes check_9b3e29d2d188_41 e
example : tests check_9b3e29d2d188_41 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文节选
第八条（节选）　第一款规定的单位和个人不得收受、承诺收受或者通过他人收受贿赂，为经营者谋取交易机会或者竞争优势。
单项禁止记录核对
-/
def check_308f8be9c30e_8 : Rule :=
  ⟨"第一款规定的单位和个人", ["不得收受、承诺收受或者通过他人收受贿赂，为经营者谋取交易机会或者竞争优势"]⟩
theorem rule_308f8be9c30e_8 (e : Evidence) :
    (review check_308f8be9c30e_8 e = .noneOccurred ↔
      check_308f8be9c30e_8.prohibitions ≠ [] ∧ e.scope check_308f8be9c30e_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_308f8be9c30e_8.prohibitions, e.occurred s = .no) ∧
    (review check_308f8be9c30e_8 e = .prohibitedSeen ↔
      check_308f8be9c30e_8.prohibitions ≠ [] ∧ e.scope check_308f8be9c30e_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_308f8be9c30e_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_308f8be9c30e_8 e
example : tests check_308f8be9c30e_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文节选
第九条（节选）　经营者不得对其商品的性能、功能、质量、销售状况、用户评价、曾获荣誉、来源、成分、售前售后服务、制造方法、使用方法、执行标准、资格资质等作虚假或者引人误解的商业宣传，欺骗、误导消费者和其他经营者。
单项禁止记录核对
-/
def check_308f8be9c30e_9 : Rule :=
  ⟨"经营者", ["不得对其商品的性能、功能、质量、销售状况、用户评价、曾获荣誉、来源、成分、售前售后服务、制造方法、使用方法、执行标准、资格资质等作虚假或者引人误解的商业宣传，欺骗、误导消费者和其他经营者"]⟩
theorem rule_308f8be9c30e_9 (e : Evidence) :
    (review check_308f8be9c30e_9 e = .noneOccurred ↔
      check_308f8be9c30e_9.prohibitions ≠ [] ∧ e.scope check_308f8be9c30e_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_308f8be9c30e_9.prohibitions, e.occurred s = .no) ∧
    (review check_308f8be9c30e_9 e = .prohibitedSeen ↔
      check_308f8be9c30e_9.prohibitions ≠ [] ∧ e.scope check_308f8be9c30e_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_308f8be9c30e_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_308f8be9c30e_9 e
example : tests check_308f8be9c30e_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第四十四条（节选）　数据处理者不得以使用者不同意处理个人数据为由，拒绝向其提供相关核心功能或者服务。
单项禁止记录核对
-/
def check_d64efb7df639_44 : Rule :=
  ⟨"数据处理者", ["不得以使用者不同意处理个人数据为由，拒绝向其提供相关核心功能或者服务"]⟩
theorem rule_d64efb7df639_44 (e : Evidence) :
    (review check_d64efb7df639_44 e = .noneOccurred ↔
      check_d64efb7df639_44.prohibitions ≠ [] ∧ e.scope check_d64efb7df639_44.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d64efb7df639_44.prohibitions, e.occurred s = .no) ∧
    (review check_d64efb7df639_44 e = .prohibitedSeen ↔
      check_d64efb7df639_44.prohibitions ≠ [] ∧ e.scope check_d64efb7df639_44.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d64efb7df639_44.prohibitions, e.occurred s = .yes) :=
  outcomes check_d64efb7df639_44 e
example : tests check_d64efb7df639_44 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第十三条（节选）　各级农业技术推广机构的人员编制，按照国家人员编制有关规定由机构编制管理部门核定，专编专用，任何单位不得挤占。
单项禁止记录核对
-/
def check_d713a09afa9a_13 : Rule :=
  ⟨"各级农业技术推广机构的人员编制，按照国家人员编制有关规定由机构编制管理部门核定，专编专用，任何单位", ["不得挤占"]⟩
theorem rule_d713a09afa9a_13 (e : Evidence) :
    (review check_d713a09afa9a_13 e = .noneOccurred ↔
      check_d713a09afa9a_13.prohibitions ≠ [] ∧ e.scope check_d713a09afa9a_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d713a09afa9a_13.prohibitions, e.occurred s = .no) ∧
    (review check_d713a09afa9a_13 e = .prohibitedSeen ↔
      check_d713a09afa9a_13.prohibitions ≠ [] ∧ e.scope check_d713a09afa9a_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d713a09afa9a_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_d713a09afa9a_13 e
example : tests check_d713a09afa9a_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第十四条（节选）　学校在录取学生时，除国家规定的特殊专业外，不得以性别为由拒绝录取女性，不得提高或者变相提高女性的录取分数线，不得限制录取女性的比例。
并列禁止记录核对
-/
def check_f642563e0525_14 : Rule :=
  ⟨"学校在录取学生时，除国家规定的特殊专业外，", ["不得以性别为由拒绝录取女性", "不得提高或者变相提高女性的录取分数线", "不得限制录取女性的比例"]⟩
theorem rule_f642563e0525_14 (e : Evidence) :
    (review check_f642563e0525_14 e = .noneOccurred ↔
      check_f642563e0525_14.prohibitions ≠ [] ∧ e.scope check_f642563e0525_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f642563e0525_14.prohibitions, e.occurred s = .no) ∧
    (review check_f642563e0525_14 e = .prohibitedSeen ↔
      check_f642563e0525_14.prohibitions ≠ [] ∧ e.scope check_f642563e0525_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f642563e0525_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_f642563e0525_14 e
example : tests check_f642563e0525_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第三十五条（节选）　夫妻离婚后，男方不得以任何理由和形式侵犯女方的人身权利和财产权利。
单项禁止记录核对
-/
def check_f642563e0525_35 : Rule :=
  ⟨"夫妻离婚后，男方", ["不得以任何理由和形式侵犯女方的人身权利和财产权利"]⟩
theorem rule_f642563e0525_35 (e : Evidence) :
    (review check_f642563e0525_35 e = .noneOccurred ↔
      check_f642563e0525_35.prohibitions ≠ [] ∧ e.scope check_f642563e0525_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f642563e0525_35.prohibitions, e.occurred s = .no) ∧
    (review check_f642563e0525_35 e = .prohibitedSeen ↔
      check_f642563e0525_35.prohibitions ≠ [] ∧ e.scope check_f642563e0525_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f642563e0525_35.prohibitions, e.occurred s = .yes) :=
  outcomes check_f642563e0525_35 e
example : tests check_f642563e0525_35 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第五条（节选）　归侨、侨眷享有宪法和法律规定的公民的权利，并履行宪法和法律规定的公民的义务，任何组织或者个人不得歧视。
单项禁止记录核对
-/
def check_76896c41a232_5 : Rule :=
  ⟨"归侨、侨眷享有宪法和法律规定的公民的权利，并履行宪法和法律规定的公民的义务，任何组织或者个人", ["不得歧视"]⟩
theorem rule_76896c41a232_5 (e : Evidence) :
    (review check_76896c41a232_5 e = .noneOccurred ↔
      check_76896c41a232_5.prohibitions ≠ [] ∧ e.scope check_76896c41a232_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_76896c41a232_5.prohibitions, e.occurred s = .no) ∧
    (review check_76896c41a232_5 e = .prohibitedSeen ↔
      check_76896c41a232_5.prohibitions ≠ [] ∧ e.scope check_76896c41a232_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_76896c41a232_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_76896c41a232_5 e
example : tests check_76896c41a232_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第二十二条（节选）　矿山企业和个体采矿者不得录用未成年人从事井下劳动，不得分配女职工从事井下劳动。
并列禁止记录核对
-/
def check_6661b50fcd3a_22 : Rule :=
  ⟨"矿山企业和个体采矿者", ["不得录用未成年人从事井下劳动", "不得分配女职工从事井下劳动"]⟩
theorem rule_6661b50fcd3a_22 (e : Evidence) :
    (review check_6661b50fcd3a_22 e = .noneOccurred ↔
      check_6661b50fcd3a_22.prohibitions ≠ [] ∧ e.scope check_6661b50fcd3a_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6661b50fcd3a_22.prohibitions, e.occurred s = .no) ∧
    (review check_6661b50fcd3a_22 e = .prohibitedSeen ↔
      check_6661b50fcd3a_22.prohibitions ≠ [] ∧ e.scope check_6661b50fcd3a_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6661b50fcd3a_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_6661b50fcd3a_22 e
example : tests check_6661b50fcd3a_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第四十四条（节选）　罢免要求或者罢免建议经村民投票表决没有获得通过的，自表决之日起六个月内不得以相同理由再次对同一人提出罢免要求或者罢免建议。
单项禁止记录核对
-/
def check_7844bf58a150_44 : Rule :=
  ⟨"罢免要求或者罢免建议经村民投票表决没有获得通过的，自表决之日起六个月内", ["不得以相同理由再次对同一人提出罢免要求或者罢免建议"]⟩
theorem rule_7844bf58a150_44 (e : Evidence) :
    (review check_7844bf58a150_44 e = .noneOccurred ↔
      check_7844bf58a150_44.prohibitions ≠ [] ∧ e.scope check_7844bf58a150_44.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7844bf58a150_44.prohibitions, e.occurred s = .no) ∧
    (review check_7844bf58a150_44 e = .prohibitedSeen ↔
      check_7844bf58a150_44.prohibitions ≠ [] ∧ e.scope check_7844bf58a150_44.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7844bf58a150_44.prohibitions, e.occurred s = .yes) :=
  outcomes check_7844bf58a150_44 e
example : tests check_7844bf58a150_44 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第三十一条（节选）　在国家和省规定禁止使用粘土砖的区域内，不得在建筑工程及其附属设施中使用粘土砖。
并列禁止记录核对
-/
def check_c31abd5f85ef_31 : Rule :=
  ⟨"在国家和省规定", ["禁止使用粘土砖的区域内", "不得在建筑工程及其附属设施中使用粘土砖"]⟩
theorem rule_c31abd5f85ef_31 (e : Evidence) :
    (review check_c31abd5f85ef_31 e = .noneOccurred ↔
      check_c31abd5f85ef_31.prohibitions ≠ [] ∧ e.scope check_c31abd5f85ef_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c31abd5f85ef_31.prohibitions, e.occurred s = .no) ∧
    (review check_c31abd5f85ef_31 e = .prohibitedSeen ↔
      check_c31abd5f85ef_31.prohibitions ≠ [] ∧ e.scope check_c31abd5f85ef_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c31abd5f85ef_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_c31abd5f85ef_31 e
example : tests check_c31abd5f85ef_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第二十二条（节选）　经营者提供的商品不得短缺数量，不得将包装物的重量作为商品的计价依据，不得拒绝消费者对计量的复核要求。
并列禁止记录核对
-/
def check_e9cd50e8c94a_22 : Rule :=
  ⟨"经营者提供的商品", ["不得短缺数量", "不得将包装物的重量作为商品的计价依据", "不得拒绝消费者对计量的复核要求"]⟩
theorem rule_e9cd50e8c94a_22 (e : Evidence) :
    (review check_e9cd50e8c94a_22 e = .noneOccurred ↔
      check_e9cd50e8c94a_22.prohibitions ≠ [] ∧ e.scope check_e9cd50e8c94a_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e9cd50e8c94a_22.prohibitions, e.occurred s = .no) ∧
    (review check_e9cd50e8c94a_22 e = .prohibitedSeen ↔
      check_e9cd50e8c94a_22.prohibitions ≠ [] ∧ e.scope check_e9cd50e8c94a_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e9cd50e8c94a_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_e9cd50e8c94a_22 e
example : tests check_e9cd50e8c94a_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文节选
第十四条（节选）　生产、经营清真食品的企业和个人，其字号、招牌以及清真食品名称、包装和宣传材料、广告用语等，不得含有具有清真饮食习惯的民族禁忌的语言、文字或者图像。
单项禁止记录核对
-/
def check_218f4dce1bfa_14 : Rule :=
  ⟨"生产、经营清真食品的企业和个人，其字号、招牌以及清真食品名称、包装和宣传材料、广告用语等，", ["不得含有具有清真饮食习惯的民族禁忌的语言、文字或者图像"]⟩
theorem rule_218f4dce1bfa_14 (e : Evidence) :
    (review check_218f4dce1bfa_14 e = .noneOccurred ↔
      check_218f4dce1bfa_14.prohibitions ≠ [] ∧ e.scope check_218f4dce1bfa_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_218f4dce1bfa_14.prohibitions, e.occurred s = .no) ∧
    (review check_218f4dce1bfa_14 e = .prohibitedSeen ↔
      check_218f4dce1bfa_14.prohibitions ≠ [] ∧ e.scope check_218f4dce1bfa_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_218f4dce1bfa_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_218f4dce1bfa_14 e
example : tests check_218f4dce1bfa_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第二十条（节选）　使用罚没、扣押财物收据时，各栏、各项一次填写，印章齐全，不得涂改、挖补、撕毁。
单项禁止记录核对
-/
def check_f01f6b2c7517_20 : Rule :=
  ⟨"使用罚没、扣押财物收据时，各栏、各项一次填写，印章齐全，", ["不得涂改、挖补、撕毁"]⟩
theorem rule_f01f6b2c7517_20 (e : Evidence) :
    (review check_f01f6b2c7517_20 e = .noneOccurred ↔
      check_f01f6b2c7517_20.prohibitions ≠ [] ∧ e.scope check_f01f6b2c7517_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f01f6b2c7517_20.prohibitions, e.occurred s = .no) ∧
    (review check_f01f6b2c7517_20 e = .prohibitedSeen ↔
      check_f01f6b2c7517_20.prohibitions ≠ [] ∧ e.scope check_f01f6b2c7517_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f01f6b2c7517_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_f01f6b2c7517_20 e
example : tests check_f01f6b2c7517_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第二十条（节选）　任何单位和个人不得向电信业务经营者收取光纤通信设施进场费、接入费、协调费、分摊费等费用，不得设置不合理条件，阻挠或者妨碍电信业务经营者向用户提供公共通信服务。
并列禁止记录核对
-/
def check_f9868d94c22d_20 : Rule :=
  ⟨"任何单位和个人", ["不得向电信业务经营者收取光纤通信设施进场费、接入费、协调费、分摊费等费用", "不得设置不合理条件，阻挠或者妨碍电信业务经营者向用户提供公共通信服务"]⟩
theorem rule_f9868d94c22d_20 (e : Evidence) :
    (review check_f9868d94c22d_20 e = .noneOccurred ↔
      check_f9868d94c22d_20.prohibitions ≠ [] ∧ e.scope check_f9868d94c22d_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f9868d94c22d_20.prohibitions, e.occurred s = .no) ∧
    (review check_f9868d94c22d_20 e = .prohibitedSeen ↔
      check_f9868d94c22d_20.prohibitions ≠ [] ∧ e.scope check_f9868d94c22d_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f9868d94c22d_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_f9868d94c22d_20 e
example : tests check_f9868d94c22d_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第十六条（节选）　林木的采伐应按计划进行，严格执行限额管理制度，禁止超限额采伐。
单项禁止记录核对
-/
def check_97747815740f_16 : Rule :=
  ⟨"林木的采伐应按计划进行，严格执行限额管理制度，", ["禁止超限额采伐"]⟩
theorem rule_97747815740f_16 (e : Evidence) :
    (review check_97747815740f_16 e = .noneOccurred ↔
      check_97747815740f_16.prohibitions ≠ [] ∧ e.scope check_97747815740f_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_97747815740f_16.prohibitions, e.occurred s = .no) ∧
    (review check_97747815740f_16 e = .prohibitedSeen ↔
      check_97747815740f_16.prohibitions ≠ [] ∧ e.scope check_97747815740f_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_97747815740f_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_97747815740f_16 e
example : tests check_97747815740f_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第十七条（节选）　活动计划未经原批准单位同意，不得擅自改变。
单项禁止记录核对
-/
def check_9c86af92abd7_17 : Rule :=
  ⟨"活动计划未经原批准单位同意，", ["不得擅自改变"]⟩
theorem rule_9c86af92abd7_17 (e : Evidence) :
    (review check_9c86af92abd7_17 e = .noneOccurred ↔
      check_9c86af92abd7_17.prohibitions ≠ [] ∧ e.scope check_9c86af92abd7_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9c86af92abd7_17.prohibitions, e.occurred s = .no) ∧
    (review check_9c86af92abd7_17 e = .prohibitedSeen ↔
      check_9c86af92abd7_17.prohibitions ≠ [] ∧ e.scope check_9c86af92abd7_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9c86af92abd7_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_9c86af92abd7_17 e
example : tests check_9c86af92abd7_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
