import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第六条（节选）　中小企业依法享有平等进入、自主经营的权利，其合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_6e5a65df1ffb_6 : Rule :=
  ⟨"中小企业依法享有平等进入、自主经营的权利，其合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_6e5a65df1ffb_6 (e : Evidence) :
    (review check_6e5a65df1ffb_6 e = .noneOccurred ↔
      check_6e5a65df1ffb_6.prohibitions ≠ [] ∧ e.scope check_6e5a65df1ffb_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6e5a65df1ffb_6.prohibitions, e.occurred s = .no) ∧
    (review check_6e5a65df1ffb_6 e = .prohibitedSeen ↔
      check_6e5a65df1ffb_6.prohibitions ≠ [] ∧ e.scope check_6e5a65df1ffb_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6e5a65df1ffb_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_6e5a65df1ffb_6 e
example : tests check_6e5a65df1ffb_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第二十三条（节选）　职工代表大会在其职权范围内依法决定的事项，非经职工代表大会同意不得变更。
单项禁止记录核对
-/
def check_fcd91a0acfee_23 : Rule :=
  ⟨"职工代表大会在其职权范围内依法决定的事项，非经职工代表大会同意", ["不得变更"]⟩
theorem rule_fcd91a0acfee_23 (e : Evidence) :
    (review check_fcd91a0acfee_23 e = .noneOccurred ↔
      check_fcd91a0acfee_23.prohibitions ≠ [] ∧ e.scope check_fcd91a0acfee_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fcd91a0acfee_23.prohibitions, e.occurred s = .no) ∧
    (review check_fcd91a0acfee_23 e = .prohibitedSeen ↔
      check_fcd91a0acfee_23.prohibitions ≠ [] ∧ e.scope check_fcd91a0acfee_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fcd91a0acfee_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_fcd91a0acfee_23 e
example : tests check_fcd91a0acfee_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第二十五条（节选）　在公路建筑控制区内，除公路保护需要和经许可的涉路工程设施、非公路标志外，禁止修建、扩建建筑物和地面构筑物。
单项禁止记录核对
-/
def check_2dc39b38b2df_25 : Rule :=
  ⟨"在公路建筑控制区内，除公路保护需要和经许可的涉路工程设施、非公路标志外，", ["禁止修建、扩建建筑物和地面构筑物"]⟩
theorem rule_2dc39b38b2df_25 (e : Evidence) :
    (review check_2dc39b38b2df_25 e = .noneOccurred ↔
      check_2dc39b38b2df_25.prohibitions ≠ [] ∧ e.scope check_2dc39b38b2df_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2dc39b38b2df_25.prohibitions, e.occurred s = .no) ∧
    (review check_2dc39b38b2df_25 e = .prohibitedSeen ↔
      check_2dc39b38b2df_25.prohibitions ≠ [] ∧ e.scope check_2dc39b38b2df_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2dc39b38b2df_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_2dc39b38b2df_25 e
example : tests check_2dc39b38b2df_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第四十七条（节选）　铁轮车、履带车和其他可能损害公路路面的机具，不得在村道上行驶。
单项禁止记录核对
-/
def check_c8ff79c0c7bf_47 : Rule :=
  ⟨"铁轮车、履带车和其他可能损害公路路面的机具，", ["不得在村道上行驶"]⟩
theorem rule_c8ff79c0c7bf_47 (e : Evidence) :
    (review check_c8ff79c0c7bf_47 e = .noneOccurred ↔
      check_c8ff79c0c7bf_47.prohibitions ≠ [] ∧ e.scope check_c8ff79c0c7bf_47.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c8ff79c0c7bf_47.prohibitions, e.occurred s = .no) ∧
    (review check_c8ff79c0c7bf_47 e = .prohibitedSeen ↔
      check_c8ff79c0c7bf_47.prohibitions ≠ [] ∧ e.scope check_c8ff79c0c7bf_47.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c8ff79c0c7bf_47.prohibitions, e.occurred s = .yes) :=
  outcomes check_c8ff79c0c7bf_47 e
example : tests check_c8ff79c0c7bf_47 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第十三条（节选）　华侨依法享有承包土地的各项权益，任何组织和个人不得侵犯。
单项禁止记录核对
-/
def check_bd37acf5fbc1_13 : Rule :=
  ⟨"华侨依法享有承包土地的各项权益，任何组织和个人", ["不得侵犯"]⟩
theorem rule_bd37acf5fbc1_13 (e : Evidence) :
    (review check_bd37acf5fbc1_13 e = .noneOccurred ↔
      check_bd37acf5fbc1_13.prohibitions ≠ [] ∧ e.scope check_bd37acf5fbc1_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bd37acf5fbc1_13.prohibitions, e.occurred s = .no) ∧
    (review check_bd37acf5fbc1_13 e = .prohibitedSeen ↔
      check_bd37acf5fbc1_13.prohibitions ≠ [] ∧ e.scope check_bd37acf5fbc1_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bd37acf5fbc1_13.prohibitions, e.occurred s = .yes) :=
  outcomes check_bd37acf5fbc1_13 e
example : tests check_bd37acf5fbc1_13 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第三十五条（节选）　南水北调工程受水区内地下水超采区禁止新增地下水取用水量。
单项禁止记录核对
-/
def check_fc34e37477a7_35 : Rule :=
  ⟨"南水北调工程受水区内地下水超采区", ["禁止新增地下水取用水量"]⟩
theorem rule_fc34e37477a7_35 (e : Evidence) :
    (review check_fc34e37477a7_35 e = .noneOccurred ↔
      check_fc34e37477a7_35.prohibitions ≠ [] ∧ e.scope check_fc34e37477a7_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fc34e37477a7_35.prohibitions, e.occurred s = .no) ∧
    (review check_fc34e37477a7_35 e = .prohibitedSeen ↔
      check_fc34e37477a7_35.prohibitions ≠ [] ∧ e.scope check_fc34e37477a7_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fc34e37477a7_35.prohibitions, e.occurred s = .yes) :=
  outcomes check_fc34e37477a7_35 e
example : tests check_fc34e37477a7_35 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第三条（节选）　消除对妇女一切形式的歧视，禁止排斥、限制妇女依法享有和行使各项权益。
单项禁止记录核对
-/
def check_4a21d4f72ac0_3 : Rule :=
  ⟨"消除对妇女一切形式的歧视，", ["禁止排斥、限制妇女依法享有和行使各项权益"]⟩
theorem rule_4a21d4f72ac0_3 (e : Evidence) :
    (review check_4a21d4f72ac0_3 e = .noneOccurred ↔
      check_4a21d4f72ac0_3.prohibitions ≠ [] ∧ e.scope check_4a21d4f72ac0_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4a21d4f72ac0_3.prohibitions, e.occurred s = .no) ∧
    (review check_4a21d4f72ac0_3 e = .prohibitedSeen ↔
      check_4a21d4f72ac0_3.prohibitions ≠ [] ∧ e.scope check_4a21d4f72ac0_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4a21d4f72ac0_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_4a21d4f72ac0_3 e
example : tests check_4a21d4f72ac0_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第四十一条（节选）　农民集体所有的土地的使用权不得出让、转让或者出租用于非农业建设。
单项禁止记录核对
-/
def check_feb9c044a4c4_41 : Rule :=
  ⟨"农民集体所有的土地的使用权", ["不得出让、转让或者出租用于非农业建设"]⟩
theorem rule_feb9c044a4c4_41 (e : Evidence) :
    (review check_feb9c044a4c4_41 e = .noneOccurred ↔
      check_feb9c044a4c4_41.prohibitions ≠ [] ∧ e.scope check_feb9c044a4c4_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_feb9c044a4c4_41.prohibitions, e.occurred s = .no) ∧
    (review check_feb9c044a4c4_41 e = .prohibitedSeen ↔
      check_feb9c044a4c4_41.prohibitions ≠ [] ∧ e.scope check_feb9c044a4c4_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_feb9c044a4c4_41.prohibitions, e.occurred s = .yes) :=
  outcomes check_feb9c044a4c4_41 e
example : tests check_feb9c044a4c4_41 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第二十二条（节选）　经人民法院或者仲裁机构确认无效的技术合同，不得予以认定登记。
单项禁止记录核对
-/
def check_65ecae6791f3_22 : Rule :=
  ⟨"经人民法院或者仲裁机构确认无效的技术合同，", ["不得予以认定登记"]⟩
theorem rule_65ecae6791f3_22 (e : Evidence) :
    (review check_65ecae6791f3_22 e = .noneOccurred ↔
      check_65ecae6791f3_22.prohibitions ≠ [] ∧ e.scope check_65ecae6791f3_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_65ecae6791f3_22.prohibitions, e.occurred s = .no) ∧
    (review check_65ecae6791f3_22 e = .prohibitedSeen ↔
      check_65ecae6791f3_22.prohibitions ≠ [] ∧ e.scope check_65ecae6791f3_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_65ecae6791f3_22.prohibitions, e.occurred s = .yes) :=
  outcomes check_65ecae6791f3_22 e
example : tests check_65ecae6791f3_22 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第四十二条（节选）　任何单位和个人不得假冒旅游经营者的注册商标、品牌、质量认证标志，或者冒用旅游经营者的名义从事旅游经营活动。
单项禁止记录核对
-/
def check_09bd5585ebde_42 : Rule :=
  ⟨"任何单位和个人", ["不得假冒旅游经营者的注册商标、品牌、质量认证标志，或者冒用旅游经营者的名义从事旅游经营活动"]⟩
theorem rule_09bd5585ebde_42 (e : Evidence) :
    (review check_09bd5585ebde_42 e = .noneOccurred ↔
      check_09bd5585ebde_42.prohibitions ≠ [] ∧ e.scope check_09bd5585ebde_42.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_09bd5585ebde_42.prohibitions, e.occurred s = .no) ∧
    (review check_09bd5585ebde_42 e = .prohibitedSeen ↔
      check_09bd5585ebde_42.prohibitions ≠ [] ∧ e.scope check_09bd5585ebde_42.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_09bd5585ebde_42.prohibitions, e.occurred s = .yes) :=
  outcomes check_09bd5585ebde_42 e
example : tests check_09bd5585ebde_42 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第三十一条（节选）　利用档案的单位和个人，未经档案馆、档案保存单位同意或者有关主管部门批准，不得公布档案。
单项禁止记录核对
-/
def check_053f8eff7652_31 : Rule :=
  ⟨"利用档案的单位和个人，未经档案馆、档案保存单位同意或者有关主管部门批准，", ["不得公布档案"]⟩
theorem rule_053f8eff7652_31 (e : Evidence) :
    (review check_053f8eff7652_31 e = .noneOccurred ↔
      check_053f8eff7652_31.prohibitions ≠ [] ∧ e.scope check_053f8eff7652_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_053f8eff7652_31.prohibitions, e.occurred s = .no) ∧
    (review check_053f8eff7652_31 e = .prohibitedSeen ↔
      check_053f8eff7652_31.prohibitions ≠ [] ∧ e.scope check_053f8eff7652_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_053f8eff7652_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_053f8eff7652_31 e
example : tests check_053f8eff7652_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第五十八条（节选）　核心保护区内除建设必要的水利、供水、航运和保护水源的项目外，不得新建、改建、扩建其他直接向水体排放污染物的项目。
单项禁止记录核对
-/
def check_8979e7549857_58 : Rule :=
  ⟨"核心保护区内除建设必要的水利、供水、航运和保护水源的项目外，", ["不得新建、改建、扩建其他直接向水体排放污染物的项目"]⟩
theorem rule_8979e7549857_58 (e : Evidence) :
    (review check_8979e7549857_58 e = .noneOccurred ↔
      check_8979e7549857_58.prohibitions ≠ [] ∧ e.scope check_8979e7549857_58.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8979e7549857_58.prohibitions, e.occurred s = .no) ∧
    (review check_8979e7549857_58 e = .prohibitedSeen ↔
      check_8979e7549857_58.prohibitions ≠ [] ∧ e.scope check_8979e7549857_58.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8979e7549857_58.prohibitions, e.occurred s = .yes) :=
  outcomes check_8979e7549857_58 e
example : tests check_8979e7549857_58 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第四条（节选）　任何组织或者个人不得歧视、侮辱、虐待精神障碍患者，不得非法限制精神障碍患者的人身自由。
并列禁止记录核对
-/
def check_2ea357cf28ea_4 : Rule :=
  ⟨"任何组织或者个人", ["不得歧视、侮辱、虐待精神障碍患者", "不得非法限制精神障碍患者的人身自由"]⟩
theorem rule_2ea357cf28ea_4 (e : Evidence) :
    (review check_2ea357cf28ea_4 e = .noneOccurred ↔
      check_2ea357cf28ea_4.prohibitions ≠ [] ∧ e.scope check_2ea357cf28ea_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2ea357cf28ea_4.prohibitions, e.occurred s = .no) ∧
    (review check_2ea357cf28ea_4 e = .prohibitedSeen ↔
      check_2ea357cf28ea_4.prohibitions ≠ [] ∧ e.scope check_2ea357cf28ea_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2ea357cf28ea_4.prohibitions, e.occurred s = .yes) :=
  outcomes check_2ea357cf28ea_4 e
example : tests check_2ea357cf28ea_4 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第十五条（节选）　已从滩区迁出的村镇和厂矿不得返迁。
单项禁止记录核对
-/
def check_538932b88f87_15 : Rule :=
  ⟨"已从滩区迁出的村镇和厂矿", ["不得返迁"]⟩
theorem rule_538932b88f87_15 (e : Evidence) :
    (review check_538932b88f87_15 e = .noneOccurred ↔
      check_538932b88f87_15.prohibitions ≠ [] ∧ e.scope check_538932b88f87_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_538932b88f87_15.prohibitions, e.occurred s = .no) ∧
    (review check_538932b88f87_15 e = .prohibitedSeen ↔
      check_538932b88f87_15.prohibitions ≠ [] ∧ e.scope check_538932b88f87_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_538932b88f87_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_538932b88f87_15 e
example : tests check_538932b88f87_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
