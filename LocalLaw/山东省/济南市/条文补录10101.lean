import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第十七条（节选）　任何单位和个人未经物价部门批准取得收费许可证，不得向接受农村成人教育的人员收取费用。
单项禁止记录核对
-/
def check_90ac9de26bfd_17 : Rule :=
  ⟨"任何单位和个人未经物价部门批准取得收费许可证，", ["不得向接受农村成人教育的人员收取费用"]⟩
theorem rule_90ac9de26bfd_17 (e : Evidence) :
    (review check_90ac9de26bfd_17 e = .noneOccurred ↔
      check_90ac9de26bfd_17.prohibitions ≠ [] ∧ e.scope check_90ac9de26bfd_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_90ac9de26bfd_17.prohibitions, e.occurred s = .no) ∧
    (review check_90ac9de26bfd_17 e = .prohibitedSeen ↔
      check_90ac9de26bfd_17.prohibitions ≠ [] ∧ e.scope check_90ac9de26bfd_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_90ac9de26bfd_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_90ac9de26bfd_17 e
example : tests check_90ac9de26bfd_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第五十条（节选）　临时建筑物、构筑物不得转让、出租、抵押或者擅自变更使用性质，不得办理房产交易和不动产登记手续。
并列禁止记录核对
-/
def check_e171b07aa5df_50 : Rule :=
  ⟨"临时建筑物、构筑物", ["不得转让、出租、抵押或者擅自变更使用性质", "不得办理房产交易和不动产登记手续"]⟩
theorem rule_e171b07aa5df_50 (e : Evidence) :
    (review check_e171b07aa5df_50 e = .noneOccurred ↔
      check_e171b07aa5df_50.prohibitions ≠ [] ∧ e.scope check_e171b07aa5df_50.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e171b07aa5df_50.prohibitions, e.occurred s = .no) ∧
    (review check_e171b07aa5df_50 e = .prohibitedSeen ↔
      check_e171b07aa5df_50.prohibitions ≠ [] ∧ e.scope check_e171b07aa5df_50.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e171b07aa5df_50.prohibitions, e.occurred s = .yes) :=
  outcomes check_e171b07aa5df_50 e
example : tests check_e171b07aa5df_50 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第三十二条（节选）　本市规定区域内，禁止新建、扩建水泥厂、粉磨站和混凝土搅拌站。
单项禁止记录核对
-/
def check_c779bbecc27a_32 : Rule :=
  ⟨"本市规定区域内，", ["禁止新建、扩建水泥厂、粉磨站和混凝土搅拌站"]⟩
theorem rule_c779bbecc27a_32 (e : Evidence) :
    (review check_c779bbecc27a_32 e = .noneOccurred ↔
      check_c779bbecc27a_32.prohibitions ≠ [] ∧ e.scope check_c779bbecc27a_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c779bbecc27a_32.prohibitions, e.occurred s = .no) ∧
    (review check_c779bbecc27a_32 e = .prohibitedSeen ↔
      check_c779bbecc27a_32.prohibitions ≠ [] ∧ e.scope check_c779bbecc27a_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c779bbecc27a_32.prohibitions, e.occurred s = .yes) :=
  outcomes check_c779bbecc27a_32 e
example : tests check_c779bbecc27a_32 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第十五条（节选）　用人单位在招聘和录用职工时，除国家规定不适合妇女从事的工种或者岗位外，不得以性别为由拒绝招聘、录用符合条件的女性或者提高对女性的录用标准。
单项禁止记录核对
-/
def check_579dbfe4c4c3_15 : Rule :=
  ⟨"用人单位在招聘和录用职工时，除国家规定不适合妇女从事的工种或者岗位外，", ["不得以性别为由拒绝招聘、录用符合条件的女性或者提高对女性的录用标准"]⟩
theorem rule_579dbfe4c4c3_15 (e : Evidence) :
    (review check_579dbfe4c4c3_15 e = .noneOccurred ↔
      check_579dbfe4c4c3_15.prohibitions ≠ [] ∧ e.scope check_579dbfe4c4c3_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_579dbfe4c4c3_15.prohibitions, e.occurred s = .no) ∧
    (review check_579dbfe4c4c3_15 e = .prohibitedSeen ↔
      check_579dbfe4c4c3_15.prohibitions ≠ [] ∧ e.scope check_579dbfe4c4c3_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_579dbfe4c4c3_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_579dbfe4c4c3_15 e
example : tests check_579dbfe4c4c3_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第十九条（节选）　对其林地范围内的林木除进行抚育和更新性质的采伐外，禁止其他方式的采伐。
单项禁止记录核对
-/
def check_600cb1eb0c98_19 : Rule :=
  ⟨"对其林地范围内的林木除进行抚育和更新性质的采伐外，", ["禁止其他方式的采伐"]⟩
theorem rule_600cb1eb0c98_19 (e : Evidence) :
    (review check_600cb1eb0c98_19 e = .noneOccurred ↔
      check_600cb1eb0c98_19.prohibitions ≠ [] ∧ e.scope check_600cb1eb0c98_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_600cb1eb0c98_19.prohibitions, e.occurred s = .no) ∧
    (review check_600cb1eb0c98_19 e = .prohibitedSeen ↔
      check_600cb1eb0c98_19.prohibitions ≠ [] ∧ e.scope check_600cb1eb0c98_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_600cb1eb0c98_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_600cb1eb0c98_19 e
example : tests check_600cb1eb0c98_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第十八条（节选）　以河道为界的区县在河道两岸外侧各三公里以内，以及跨区县的河道，未经有关各方达成协议或者上一级水行政主管部门批准，禁止单方面修建排水、阻水、引水、蓄水工程以及河道治理工程。
单项禁止记录核对
-/
def check_6699a2a37f4b_18 : Rule :=
  ⟨"以河道为界的区县在河道两岸外侧各三公里以内，以及跨区县的河道，未经有关各方达成协议或者上一级水行政主管部门批准，", ["禁止单方面修建排水、阻水、引水、蓄水工程以及河道治理工程"]⟩
theorem rule_6699a2a37f4b_18 (e : Evidence) :
    (review check_6699a2a37f4b_18 e = .noneOccurred ↔
      check_6699a2a37f4b_18.prohibitions ≠ [] ∧ e.scope check_6699a2a37f4b_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6699a2a37f4b_18.prohibitions, e.occurred s = .no) ∧
    (review check_6699a2a37f4b_18 e = .prohibitedSeen ↔
      check_6699a2a37f4b_18.prohibitions ≠ [] ∧ e.scope check_6699a2a37f4b_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6699a2a37f4b_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_6699a2a37f4b_18 e
example : tests check_6699a2a37f4b_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文节选
第十一条（节选）　任何单位或者个人不得生产、销售假冒伪劣烟草专卖品，不得销售无供货标识的烟草制品，不得为生产、销售假冒伪劣烟草专卖品提供场地、储存、运输等服务和条件。
并列禁止记录核对
-/
def check_9a2180065b06_11 : Rule :=
  ⟨"任何单位或者个人", ["不得生产、销售假冒伪劣烟草专卖品", "不得销售无供货标识的烟草制品", "不得为生产、销售假冒伪劣烟草专卖品提供场地、储存、运输等服务和条件"]⟩
theorem rule_9a2180065b06_11 (e : Evidence) :
    (review check_9a2180065b06_11 e = .noneOccurred ↔
      check_9a2180065b06_11.prohibitions ≠ [] ∧ e.scope check_9a2180065b06_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9a2180065b06_11.prohibitions, e.occurred s = .no) ∧
    (review check_9a2180065b06_11 e = .prohibitedSeen ↔
      check_9a2180065b06_11.prohibitions ≠ [] ∧ e.scope check_9a2180065b06_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9a2180065b06_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_9a2180065b06_11 e
example : tests check_9a2180065b06_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第二十条（节选）　从事矿产品经营的,在收购矿产品时,对符合入选品位和生产工艺要求的矿石,均应收购,不得收富弃贫,浪费矿产资源。
单项禁止记录核对
-/
def check_beff04350110_20 : Rule :=
  ⟨"从事矿产品经营的,在收购矿产品时,对符合入选品位和生产工艺要求的矿石,均应收购,", ["不得收富弃贫,浪费矿产资源"]⟩
theorem rule_beff04350110_20 (e : Evidence) :
    (review check_beff04350110_20 e = .noneOccurred ↔
      check_beff04350110_20.prohibitions ≠ [] ∧ e.scope check_beff04350110_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_beff04350110_20.prohibitions, e.occurred s = .no) ∧
    (review check_beff04350110_20 e = .prohibitedSeen ↔
      check_beff04350110_20.prohibitions ≠ [] ∧ e.scope check_beff04350110_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_beff04350110_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_beff04350110_20 e
example : tests check_beff04350110_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第七条（节选）　组织和个人在高新区投资的资产、收益等财产权利以及其他合法权益受法律保护，任何组织和个人不得非法占有和实施其他侵权行为。
单项禁止记录核对
-/
def check_83f3af86cb9d_7 : Rule :=
  ⟨"组织和个人在高新区投资的资产、收益等财产权利以及其他合法权益受法律保护，任何组织和个人", ["不得非法占有和实施其他侵权行为"]⟩
theorem rule_83f3af86cb9d_7 (e : Evidence) :
    (review check_83f3af86cb9d_7 e = .noneOccurred ↔
      check_83f3af86cb9d_7.prohibitions ≠ [] ∧ e.scope check_83f3af86cb9d_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_83f3af86cb9d_7.prohibitions, e.occurred s = .no) ∧
    (review check_83f3af86cb9d_7 e = .prohibitedSeen ↔
      check_83f3af86cb9d_7.prohibitions ≠ [] ∧ e.scope check_83f3af86cb9d_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_83f3af86cb9d_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_83f3af86cb9d_7 e
example : tests check_83f3af86cb9d_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第十九条（节选）　高新区的企业和其他市场主体不得以串通定价、划分市场、限制产量以及其他方式，排斥、限制正当的商业竞争。
单项禁止记录核对
-/
def check_83f3af86cb9d_19 : Rule :=
  ⟨"高新区的企业和其他市场主体", ["不得以串通定价、划分市场、限制产量以及其他方式，排斥、限制正当的商业竞争"]⟩
theorem rule_83f3af86cb9d_19 (e : Evidence) :
    (review check_83f3af86cb9d_19 e = .noneOccurred ↔
      check_83f3af86cb9d_19.prohibitions ≠ [] ∧ e.scope check_83f3af86cb9d_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_83f3af86cb9d_19.prohibitions, e.occurred s = .no) ∧
    (review check_83f3af86cb9d_19 e = .prohibitedSeen ↔
      check_83f3af86cb9d_19.prohibitions ≠ [] ∧ e.scope check_83f3af86cb9d_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_83f3af86cb9d_19.prohibitions, e.occurred s = .yes) :=
  outcomes check_83f3af86cb9d_19 e
example : tests check_83f3af86cb9d_19 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
