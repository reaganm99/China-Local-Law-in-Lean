import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第三十八条（节选）　政府采购不得以企业注册资本、资产总额、营业收入、从业人员、利润、纳税额等规模条件和财务指标作为供应商的资格要求或者评审因素，不得在企业股权结构、经营年限、注册地等方面对中小企业实行差别待遇或者歧视待遇。
并列禁止记录核对
-/
def check_34ba5e16deec_38 : Rule :=
  ⟨"政府采购", ["不得以企业注册资本、资产总额、营业收入、从业人员、利润、纳税额等规模条件和财务指标作为供应商的资格要求或者评审因素", "不得在企业股权结构、经营年限、注册地等方面对中小企业实行差别待遇或者歧视待遇"]⟩
theorem rule_34ba5e16deec_38 (e : Evidence) :
    (review check_34ba5e16deec_38 e = .noneOccurred ↔
      check_34ba5e16deec_38.prohibitions ≠ [] ∧ e.scope check_34ba5e16deec_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_34ba5e16deec_38.prohibitions, e.occurred s = .no) ∧
    (review check_34ba5e16deec_38 e = .prohibitedSeen ↔
      check_34ba5e16deec_38.prohibitions ≠ [] ∧ e.scope check_34ba5e16deec_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_34ba5e16deec_38.prohibitions, e.occurred s = .yes) :=
  outcomes check_34ba5e16deec_38 e
example : tests check_34ba5e16deec_38 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第二十三条（节选）　大学、中等专业和职业技术等各类学校的女毕业生，享有与男生平等的就业机会和权利，任何单位和个人不得歧视。
单项禁止记录核对
-/
def check_b7a8eaecd83d_23 : Rule :=
  ⟨"大学、中等专业和职业技术等各类学校的女毕业生，享有与男生平等的就业机会和权利，任何单位和个人", ["不得歧视"]⟩
theorem rule_b7a8eaecd83d_23 (e : Evidence) :
    (review check_b7a8eaecd83d_23 e = .noneOccurred ↔
      check_b7a8eaecd83d_23.prohibitions ≠ [] ∧ e.scope check_b7a8eaecd83d_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b7a8eaecd83d_23.prohibitions, e.occurred s = .no) ∧
    (review check_b7a8eaecd83d_23 e = .prohibitedSeen ↔
      check_b7a8eaecd83d_23.prohibitions ≠ [] ∧ e.scope check_b7a8eaecd83d_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b7a8eaecd83d_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_b7a8eaecd83d_23 e
example : tests check_b7a8eaecd83d_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第三条（节选）　工会的合法权益受国家保护，任何组织和个人不得侵犯。
单项禁止记录核对
-/
def check_77dc3832dd4d_3 : Rule :=
  ⟨"工会的合法权益受国家保护，任何组织和个人", ["不得侵犯"]⟩
theorem rule_77dc3832dd4d_3 (e : Evidence) :
    (review check_77dc3832dd4d_3 e = .noneOccurred ↔
      check_77dc3832dd4d_3.prohibitions ≠ [] ∧ e.scope check_77dc3832dd4d_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_77dc3832dd4d_3.prohibitions, e.occurred s = .no) ∧
    (review check_77dc3832dd4d_3 e = .prohibitedSeen ↔
      check_77dc3832dd4d_3.prohibitions ≠ [] ∧ e.scope check_77dc3832dd4d_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_77dc3832dd4d_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_77dc3832dd4d_3 e
example : tests check_77dc3832dd4d_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第四条（节选）　各级归国华侨联合会和归侨、侨眷依法成立的其他社会团体的合法权益受法律保护，其依法拥有的财产任何组织或者个人不得侵犯。
单项禁止记录核对
-/
def check_140b3322df49_4 : Rule :=
  ⟨"各级归国华侨联合会和归侨、侨眷依法成立的其他社会团体的合法权益受法律保护，其依法拥有的财产任何组织或者个人", ["不得侵犯"]⟩
theorem rule_140b3322df49_4 (e : Evidence) :
    (review check_140b3322df49_4 e = .noneOccurred ↔
      check_140b3322df49_4.prohibitions ≠ [] ∧ e.scope check_140b3322df49_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_140b3322df49_4.prohibitions, e.occurred s = .no) ∧
    (review check_140b3322df49_4 e = .prohibitedSeen ↔
      check_140b3322df49_4.prohibitions ≠ [] ∧ e.scope check_140b3322df49_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_140b3322df49_4.prohibitions, e.occurred s = .yes) :=
  outcomes check_140b3322df49_4 e
example : tests check_140b3322df49_4 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第十七条（节选）　从事垃圾、煤炭、工程渣土、沙石建材等散装物品运输的机动车，未采取封闭化运输的，禁止上道路行驶。
单项禁止记录核对
-/
def check_89eb25c392be_17 : Rule :=
  ⟨"从事垃圾、煤炭、工程渣土、沙石建材等散装物品运输的机动车，未采取封闭化运输的，", ["禁止上道路行驶"]⟩
theorem rule_89eb25c392be_17 (e : Evidence) :
    (review check_89eb25c392be_17 e = .noneOccurred ↔
      check_89eb25c392be_17.prohibitions ≠ [] ∧ e.scope check_89eb25c392be_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_89eb25c392be_17.prohibitions, e.occurred s = .no) ∧
    (review check_89eb25c392be_17 e = .prohibitedSeen ↔
      check_89eb25c392be_17.prohibitions ≠ [] ∧ e.scope check_89eb25c392be_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_89eb25c392be_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_89eb25c392be_17 e
example : tests check_89eb25c392be_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第八条（节选）　监督抽查未纳入计划的不得进行抽查。
单项禁止记录核对
-/
def check_cbb4cd943c9c_8 : Rule :=
  ⟨"监督抽查未纳入计划的", ["不得进行抽查"]⟩
theorem rule_cbb4cd943c9c_8 (e : Evidence) :
    (review check_cbb4cd943c9c_8 e = .noneOccurred ↔
      check_cbb4cd943c9c_8.prohibitions ≠ [] ∧ e.scope check_cbb4cd943c9c_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cbb4cd943c9c_8.prohibitions, e.occurred s = .no) ∧
    (review check_cbb4cd943c9c_8 e = .prohibitedSeen ↔
      check_cbb4cd943c9c_8.prohibitions ≠ [] ∧ e.scope check_cbb4cd943c9c_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cbb4cd943c9c_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_cbb4cd943c9c_8 e
example : tests check_cbb4cd943c9c_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第二十四条（节选）　生产、销售的产品不得掺杂、掺假，不得以假充真、以次充好，不得以不合格产品冒充合格产品。
并列禁止记录核对
-/
def check_cbb4cd943c9c_24 : Rule :=
  ⟨"生产、销售的产品", ["不得掺杂、掺假", "不得以假充真、以次充好", "不得以不合格产品冒充合格产品"]⟩
theorem rule_cbb4cd943c9c_24 (e : Evidence) :
    (review check_cbb4cd943c9c_24 e = .noneOccurred ↔
      check_cbb4cd943c9c_24.prohibitions ≠ [] ∧ e.scope check_cbb4cd943c9c_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cbb4cd943c9c_24.prohibitions, e.occurred s = .no) ∧
    (review check_cbb4cd943c9c_24 e = .prohibitedSeen ↔
      check_cbb4cd943c9c_24.prohibitions ≠ [] ∧ e.scope check_cbb4cd943c9c_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cbb4cd943c9c_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_cbb4cd943c9c_24 e
example : tests check_cbb4cd943c9c_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第六条（节选）　任何单位不得在法律、法规和国务院及省人民政府规定的收费项目、标准和范围之外，增设收费项目、提高收费标准、扩大收费范围和改变计费、收费方式。
单项禁止记录核对
-/
def check_7cfa0f38d60f_6 : Rule :=
  ⟨"任何单位", ["不得在法律、法规和国务院及省人民政府规定的收费项目、标准和范围之外，增设收费项目、提高收费标准、扩大收费范围和改变计费、收费方式"]⟩
theorem rule_7cfa0f38d60f_6 (e : Evidence) :
    (review check_7cfa0f38d60f_6 e = .noneOccurred ↔
      check_7cfa0f38d60f_6.prohibitions ≠ [] ∧ e.scope check_7cfa0f38d60f_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7cfa0f38d60f_6.prohibitions, e.occurred s = .no) ∧
    (review check_7cfa0f38d60f_6 e = .prohibitedSeen ↔
      check_7cfa0f38d60f_6.prohibitions ≠ [] ∧ e.scope check_7cfa0f38d60f_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7cfa0f38d60f_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_7cfa0f38d60f_6 e
example : tests check_7cfa0f38d60f_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第五条（节选）　市场主体的财产权利以及其他合法权益和企业经营者的人身权利、财产权利以及其他合法权益受法律保护，任何组织或者个人不得侵犯。
单项禁止记录核对
-/
def check_09cb5b8524e2_5 : Rule :=
  ⟨"市场主体的财产权利以及其他合法权益和企业经营者的人身权利、财产权利以及其他合法权益受法律保护，任何组织或者个人", ["不得侵犯"]⟩
theorem rule_09cb5b8524e2_5 (e : Evidence) :
    (review check_09cb5b8524e2_5 e = .noneOccurred ↔
      check_09cb5b8524e2_5.prohibitions ≠ [] ∧ e.scope check_09cb5b8524e2_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_09cb5b8524e2_5.prohibitions, e.occurred s = .no) ∧
    (review check_09cb5b8524e2_5 e = .prohibitedSeen ↔
      check_09cb5b8524e2_5.prohibitions ≠ [] ∧ e.scope check_09cb5b8524e2_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_09cb5b8524e2_5.prohibitions, e.occurred s = .yes) :=
  outcomes check_09cb5b8524e2_5 e
example : tests check_09cb5b8524e2_5 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第十四条（节选）　县级以上地方人民政府及其有关部门依法保障各类市场主体获得平等待遇，保障市场主体公平参与市场竞争，不得制定或者实施歧视性政策。
单项禁止记录核对
-/
def check_09cb5b8524e2_14 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门依法保障各类市场主体获得平等待遇，保障市场主体公平参与市场竞争，", ["不得制定或者实施歧视性政策"]⟩
theorem rule_09cb5b8524e2_14 (e : Evidence) :
    (review check_09cb5b8524e2_14 e = .noneOccurred ↔
      check_09cb5b8524e2_14.prohibitions ≠ [] ∧ e.scope check_09cb5b8524e2_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_09cb5b8524e2_14.prohibitions, e.occurred s = .no) ∧
    (review check_09cb5b8524e2_14 e = .prohibitedSeen ↔
      check_09cb5b8524e2_14.prohibitions ≠ [] ∧ e.scope check_09cb5b8524e2_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_09cb5b8524e2_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_09cb5b8524e2_14 e
example : tests check_09cb5b8524e2_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第三十七条（节选）　供销合作社的财产权益依法受到保护，任何部门、单位和个人不得平调、侵占、挪用其财产，不得将社有资产纳入地方政府融资平台或者为融资平台举债提供担保。
并列禁止记录核对
-/
def check_cb02cc99a150_37 : Rule :=
  ⟨"供销合作社的财产权益依法受到保护，任何部门、单位和个人", ["不得平调、侵占、挪用其财产", "不得将社有资产纳入地方政府融资平台或者为融资平台举债提供担保"]⟩
theorem rule_cb02cc99a150_37 (e : Evidence) :
    (review check_cb02cc99a150_37 e = .noneOccurred ↔
      check_cb02cc99a150_37.prohibitions ≠ [] ∧ e.scope check_cb02cc99a150_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cb02cc99a150_37.prohibitions, e.occurred s = .no) ∧
    (review check_cb02cc99a150_37 e = .prohibitedSeen ↔
      check_cb02cc99a150_37.prohibitions ≠ [] ∧ e.scope check_cb02cc99a150_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cb02cc99a150_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_cb02cc99a150_37 e
example : tests check_cb02cc99a150_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第十五条（节选）　通过审定、引种备案、登记和认定的品种，其包装标识和宣传广告不得更改品种名称。
单项禁止记录核对
-/
def check_8eec834cef52_15 : Rule :=
  ⟨"通过审定、引种备案、登记和认定的品种，其包装标识和宣传广告", ["不得更改品种名称"]⟩
theorem rule_8eec834cef52_15 (e : Evidence) :
    (review check_8eec834cef52_15 e = .noneOccurred ↔
      check_8eec834cef52_15.prohibitions ≠ [] ∧ e.scope check_8eec834cef52_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8eec834cef52_15.prohibitions, e.occurred s = .no) ∧
    (review check_8eec834cef52_15 e = .prohibitedSeen ↔
      check_8eec834cef52_15.prohibitions ≠ [] ∧ e.scope check_8eec834cef52_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8eec834cef52_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_8eec834cef52_15 e
example : tests check_8eec834cef52_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第三十一条（节选）　乡镇、村企业的建设用地使用权不得单独抵押。
单项禁止记录核对
-/
def check_54a20cbc41e7_31 : Rule :=
  ⟨"乡镇、村企业的建设用地使用权", ["不得单独抵押"]⟩
theorem rule_54a20cbc41e7_31 (e : Evidence) :
    (review check_54a20cbc41e7_31 e = .noneOccurred ↔
      check_54a20cbc41e7_31.prohibitions ≠ [] ∧ e.scope check_54a20cbc41e7_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_54a20cbc41e7_31.prohibitions, e.occurred s = .no) ∧
    (review check_54a20cbc41e7_31 e = .prohibitedSeen ↔
      check_54a20cbc41e7_31.prohibitions ≠ [] ∧ e.scope check_54a20cbc41e7_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_54a20cbc41e7_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_54a20cbc41e7_31 e
example : tests check_54a20cbc41e7_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第八条（节选）　所需工作经费按国家规定开支，不得从捐赠款中扣除。
单项禁止记录核对
-/
def check_98f9dab39c31_8 : Rule :=
  ⟨"所需工作经费按国家规定开支，", ["不得从捐赠款中扣除"]⟩
theorem rule_98f9dab39c31_8 (e : Evidence) :
    (review check_98f9dab39c31_8 e = .noneOccurred ↔
      check_98f9dab39c31_8.prohibitions ≠ [] ∧ e.scope check_98f9dab39c31_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_98f9dab39c31_8.prohibitions, e.occurred s = .no) ∧
    (review check_98f9dab39c31_8 e = .prohibitedSeen ↔
      check_98f9dab39c31_8.prohibitions ≠ [] ∧ e.scope check_98f9dab39c31_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_98f9dab39c31_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_98f9dab39c31_8 e
example : tests check_98f9dab39c31_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第二十一条（节选）　经营者不得编造、传播虚假信息或者误导性信息，损害竞争对手的商业信誉、商品声誉。
单项禁止记录核对
-/
def check_4b3d5bda42de_21 : Rule :=
  ⟨"经营者", ["不得编造、传播虚假信息或者误导性信息，损害竞争对手的商业信誉、商品声誉"]⟩
theorem rule_4b3d5bda42de_21 (e : Evidence) :
    (review check_4b3d5bda42de_21 e = .noneOccurred ↔
      check_4b3d5bda42de_21.prohibitions ≠ [] ∧ e.scope check_4b3d5bda42de_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4b3d5bda42de_21.prohibitions, e.occurred s = .no) ∧
    (review check_4b3d5bda42de_21 e = .prohibitedSeen ↔
      check_4b3d5bda42de_21.prohibitions ≠ [] ∧ e.scope check_4b3d5bda42de_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4b3d5bda42de_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_4b3d5bda42de_21 e
example : tests check_4b3d5bda42de_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第二十七条（节选）　国家下达的各类采伐限额不得相互挪用、挤占。
单项禁止记录核对
-/
def check_0b15e21c1158_27 : Rule :=
  ⟨"国家下达的各类采伐限额", ["不得相互挪用、挤占"]⟩
theorem rule_0b15e21c1158_27 (e : Evidence) :
    (review check_0b15e21c1158_27 e = .noneOccurred ↔
      check_0b15e21c1158_27.prohibitions ≠ [] ∧ e.scope check_0b15e21c1158_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0b15e21c1158_27.prohibitions, e.occurred s = .no) ∧
    (review check_0b15e21c1158_27 e = .prohibitedSeen ↔
      check_0b15e21c1158_27.prohibitions ≠ [] ∧ e.scope check_0b15e21c1158_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0b15e21c1158_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_0b15e21c1158_27 e
example : tests check_0b15e21c1158_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第五十四条（节选）　任何组织和个人不得非法销售、复制宗教出版物及印刷品，不得传播非法入境的宗教出版物及印刷品。
并列禁止记录核对
-/
def check_41b71eea06fb_54 : Rule :=
  ⟨"任何组织和个人", ["不得非法销售、复制宗教出版物及印刷品", "不得传播非法入境的宗教出版物及印刷品"]⟩
theorem rule_41b71eea06fb_54 (e : Evidence) :
    (review check_41b71eea06fb_54 e = .noneOccurred ↔
      check_41b71eea06fb_54.prohibitions ≠ [] ∧ e.scope check_41b71eea06fb_54.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_41b71eea06fb_54.prohibitions, e.occurred s = .no) ∧
    (review check_41b71eea06fb_54 e = .prohibitedSeen ↔
      check_41b71eea06fb_54.prohibitions ≠ [] ∧ e.scope check_41b71eea06fb_54.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_41b71eea06fb_54.prohibitions, e.occurred s = .yes) :=
  outcomes check_41b71eea06fb_54 e
example : tests check_41b71eea06fb_54 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第十四条（节选）　火化后的骨灰，倡导以深埋、播撒、植树、存放等方式安置，禁止将骨灰装棺埋葬。
单项禁止记录核对
-/
def check_9ebfc8ee6000_14 : Rule :=
  ⟨"火化后的骨灰，倡导以深埋、播撒、植树、存放等方式安置，", ["禁止将骨灰装棺埋葬"]⟩
theorem rule_9ebfc8ee6000_14 (e : Evidence) :
    (review check_9ebfc8ee6000_14 e = .noneOccurred ↔
      check_9ebfc8ee6000_14.prohibitions ≠ [] ∧ e.scope check_9ebfc8ee6000_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9ebfc8ee6000_14.prohibitions, e.occurred s = .no) ∧
    (review check_9ebfc8ee6000_14 e = .prohibitedSeen ↔
      check_9ebfc8ee6000_14.prohibitions ≠ [] ∧ e.scope check_9ebfc8ee6000_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9ebfc8ee6000_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_9ebfc8ee6000_14 e
example : tests check_9ebfc8ee6000_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第二十七条（节选）　殡葬服务人员应遵守职业道德，实行规范、文明服务，不得利用工作之便谋取私利、索要或收受他人财物，不得刁难死者亲属。
并列禁止记录核对
-/
def check_9ebfc8ee6000_27 : Rule :=
  ⟨"殡葬服务人员应遵守职业道德，实行规范、文明服务，", ["不得利用工作之便谋取私利、索要或收受他人财物", "不得刁难死者亲属"]⟩
theorem rule_9ebfc8ee6000_27 (e : Evidence) :
    (review check_9ebfc8ee6000_27 e = .noneOccurred ↔
      check_9ebfc8ee6000_27.prohibitions ≠ [] ∧ e.scope check_9ebfc8ee6000_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9ebfc8ee6000_27.prohibitions, e.occurred s = .no) ∧
    (review check_9ebfc8ee6000_27 e = .prohibitedSeen ↔
      check_9ebfc8ee6000_27.prohibitions ≠ [] ∧ e.scope check_9ebfc8ee6000_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9ebfc8ee6000_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_9ebfc8ee6000_27 e
example : tests check_9ebfc8ee6000_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第十四条（节选）　公民、法人或者其他组织不得利用自动售货机或者其他自动售货形式，销售或者变相销售烟草制品。
单项禁止记录核对
-/
def check_faf0861f09f6_14 : Rule :=
  ⟨"公民、法人或者其他组织", ["不得利用自动售货机或者其他自动售货形式，销售或者变相销售烟草制品"]⟩
theorem rule_faf0861f09f6_14 (e : Evidence) :
    (review check_faf0861f09f6_14 e = .noneOccurred ↔
      check_faf0861f09f6_14.prohibitions ≠ [] ∧ e.scope check_faf0861f09f6_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_faf0861f09f6_14.prohibitions, e.occurred s = .no) ∧
    (review check_faf0861f09f6_14 e = .prohibitedSeen ↔
      check_faf0861f09f6_14.prohibitions ≠ [] ∧ e.scope check_faf0861f09f6_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_faf0861f09f6_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_faf0861f09f6_14 e
example : tests check_faf0861f09f6_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第十七条（节选）　列入国土空间规划、燃气发展规划的燃气设施建设用地，未经批准不得改变土地使用性质以及用途。
单项禁止记录核对
-/
def check_ce5c5d4d2554_17 : Rule :=
  ⟨"列入国土空间规划、燃气发展规划的燃气设施建设用地，未经批准", ["不得改变土地使用性质以及用途"]⟩
theorem rule_ce5c5d4d2554_17 (e : Evidence) :
    (review check_ce5c5d4d2554_17 e = .noneOccurred ↔
      check_ce5c5d4d2554_17.prohibitions ≠ [] ∧ e.scope check_ce5c5d4d2554_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ce5c5d4d2554_17.prohibitions, e.occurred s = .no) ∧
    (review check_ce5c5d4d2554_17 e = .prohibitedSeen ↔
      check_ce5c5d4d2554_17.prohibitions ≠ [] ∧ e.scope check_ce5c5d4d2554_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ce5c5d4d2554_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_ce5c5d4d2554_17 e
example : tests check_ce5c5d4d2554_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第十七条（节选）　国家明确规定的统计制度、统计方法，各地方、各部门、各单位不得改变。
单项禁止记录核对
-/
def check_931a7814ace7_17 : Rule :=
  ⟨"国家明确规定的统计制度、统计方法，各地方、各部门、各单位", ["不得改变"]⟩
theorem rule_931a7814ace7_17 (e : Evidence) :
    (review check_931a7814ace7_17 e = .noneOccurred ↔
      check_931a7814ace7_17.prohibitions ≠ [] ∧ e.scope check_931a7814ace7_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_931a7814ace7_17.prohibitions, e.occurred s = .no) ∧
    (review check_931a7814ace7_17 e = .prohibitedSeen ↔
      check_931a7814ace7_17.prohibitions ≠ [] ∧ e.scope check_931a7814ace7_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_931a7814ace7_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_931a7814ace7_17 e
example : tests check_931a7814ace7_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第十六条（节选）　阆中古城核心保护区内，除实施阆中历史文化名城保护规划、阆中历史文化街区保护规划项目以及必要的基础设施和公共服务设施外，不得进行新建、扩建活动。
单项禁止记录核对
-/
def check_0ee331bcb530_16 : Rule :=
  ⟨"阆中古城核心保护区内，除实施阆中历史文化名城保护规划、阆中历史文化街区保护规划项目以及必要的基础设施和公共服务设施外，", ["不得进行新建、扩建活动"]⟩
theorem rule_0ee331bcb530_16 (e : Evidence) :
    (review check_0ee331bcb530_16 e = .noneOccurred ↔
      check_0ee331bcb530_16.prohibitions ≠ [] ∧ e.scope check_0ee331bcb530_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0ee331bcb530_16.prohibitions, e.occurred s = .no) ∧
    (review check_0ee331bcb530_16 e = .prohibitedSeen ↔
      check_0ee331bcb530_16.prohibitions ≠ [] ∧ e.scope check_0ee331bcb530_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0ee331bcb530_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_0ee331bcb530_16 e
example : tests check_0ee331bcb530_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第二十三条（节选）　新建、改建、扩建各类建设工程，不得对地震观测环境造成危害。
单项禁止记录核对
-/
def check_e6dde9287e30_23 : Rule :=
  ⟨"新建、改建、扩建各类建设工程，", ["不得对地震观测环境造成危害"]⟩
theorem rule_e6dde9287e30_23 (e : Evidence) :
    (review check_e6dde9287e30_23 e = .noneOccurred ↔
      check_e6dde9287e30_23.prohibitions ≠ [] ∧ e.scope check_e6dde9287e30_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e6dde9287e30_23.prohibitions, e.occurred s = .no) ∧
    (review check_e6dde9287e30_23 e = .prohibitedSeen ↔
      check_e6dde9287e30_23.prohibitions ≠ [] ∧ e.scope check_e6dde9287e30_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e6dde9287e30_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_e6dde9287e30_23 e
example : tests check_e6dde9287e30_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第五十二条（节选）　食品小作坊不得接受委托生产加工或者分装食品，不得生产加工食品添加剂。
并列禁止记录核对
-/
def check_d040942681ff_52 : Rule :=
  ⟨"食品小作坊", ["不得接受委托生产加工或者分装食品", "不得生产加工食品添加剂"]⟩
theorem rule_d040942681ff_52 (e : Evidence) :
    (review check_d040942681ff_52 e = .noneOccurred ↔
      check_d040942681ff_52.prohibitions ≠ [] ∧ e.scope check_d040942681ff_52.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d040942681ff_52.prohibitions, e.occurred s = .no) ∧
    (review check_d040942681ff_52 e = .prohibitedSeen ↔
      check_d040942681ff_52.prohibitions ≠ [] ∧ e.scope check_d040942681ff_52.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d040942681ff_52.prohibitions, e.occurred s = .yes) :=
  outcomes check_d040942681ff_52 e
example : tests check_d040942681ff_52 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
