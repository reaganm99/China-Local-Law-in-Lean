import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第十八条（节选）　双方协商代表在任期内，除法律、法规和规章的规定外，企业不得解除其劳动合同或者降低其工资、奖金、津贴、补贴、社会保险等福利待遇，不得在晋级、晋职等方面予以限制。
并列禁止记录核对
-/
def check_872e9c994410_18 : Rule :=
  ⟨"双方协商代表在任期内，除法律、法规和规章的规定外，企业", ["不得解除其劳动合同或者降低其工资、奖金、津贴、补贴、社会保险等福利待遇", "不得在晋级、晋职等方面予以限制"]⟩
theorem rule_872e9c994410_18 (e : Evidence) :
    (review check_872e9c994410_18 e = .noneOccurred ↔
      check_872e9c994410_18.prohibitions ≠ [] ∧ e.scope check_872e9c994410_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_872e9c994410_18.prohibitions, e.occurred s = .no) ∧
    (review check_872e9c994410_18 e = .prohibitedSeen ↔
      check_872e9c994410_18.prohibitions ≠ [] ∧ e.scope check_872e9c994410_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_872e9c994410_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_872e9c994410_18 e
example : tests check_872e9c994410_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第二十五条（节选）　企业不得以保守商业秘密等理由，拒绝、隐瞒或者拖延。
单项禁止记录核对
-/
def check_872e9c994410_25 : Rule :=
  ⟨"企业", ["不得以保守商业秘密等理由，拒绝、隐瞒或者拖延"]⟩
theorem rule_872e9c994410_25 (e : Evidence) :
    (review check_872e9c994410_25 e = .noneOccurred ↔
      check_872e9c994410_25.prohibitions ≠ [] ∧ e.scope check_872e9c994410_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_872e9c994410_25.prohibitions, e.occurred s = .no) ∧
    (review check_872e9c994410_25 e = .prohibitedSeen ↔
      check_872e9c994410_25.prohibitions ≠ [] ∧ e.scope check_872e9c994410_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_872e9c994410_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_872e9c994410_25 e
example : tests check_872e9c994410_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第九条（节选）　职工代表大会在其职权范围内审议通过的事项具有约束力，非经职工代表大会同意不得变更或者撤销。
单项禁止记录核对
-/
def check_4b53a8c74d37_9 : Rule :=
  ⟨"职工代表大会在其职权范围内审议通过的事项具有约束力，非经职工代表大会同意", ["不得变更或者撤销"]⟩
theorem rule_4b53a8c74d37_9 (e : Evidence) :
    (review check_4b53a8c74d37_9 e = .noneOccurred ↔
      check_4b53a8c74d37_9.prohibitions ≠ [] ∧ e.scope check_4b53a8c74d37_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4b53a8c74d37_9.prohibitions, e.occurred s = .no) ∧
    (review check_4b53a8c74d37_9 e = .prohibitedSeen ↔
      check_4b53a8c74d37_9.prohibitions ≠ [] ∧ e.scope check_4b53a8c74d37_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4b53a8c74d37_9.prohibitions, e.occurred s = .yes) :=
  outcomes check_4b53a8c74d37_9 e
example : tests check_4b53a8c74d37_9 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第八条（节选）　依法平等保护各类市场主体，禁止颁布、施行歧视市场主体的政策措施，禁止在市场准入、融资信贷、招标投标、政府采购等领域设置不合理的限制或者排斥条件，保障各类市场主体平等参与市场竞争。
并列禁止记录核对
-/
def check_40647c718fb4_8 : Rule :=
  ⟨"依法平等保护各类市场主体，", ["禁止颁布、施行歧视市场主体的政策措施", "禁止在市场准入、融资信贷、招标投标、政府采购等领域设置不合理的限制或者排斥条件，保障各类市场主体平等参与市场竞争"]⟩
theorem rule_40647c718fb4_8 (e : Evidence) :
    (review check_40647c718fb4_8 e = .noneOccurred ↔
      check_40647c718fb4_8.prohibitions ≠ [] ∧ e.scope check_40647c718fb4_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_40647c718fb4_8.prohibitions, e.occurred s = .no) ∧
    (review check_40647c718fb4_8 e = .prohibitedSeen ↔
      check_40647c718fb4_8.prohibitions ≠ [] ∧ e.scope check_40647c718fb4_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_40647c718fb4_8.prohibitions, e.occurred s = .yes) :=
  outcomes check_40647c718fb4_8 e
example : tests check_40647c718fb4_8 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第十六条（节选）　经营者不得在明知或者应知其他经营者实施混淆行为的情况下，为其提供仓储、运输、邮寄、印刷、隐匿、经营场所等便利条件。
单项禁止记录核对
-/
def check_88c94f584724_16 : Rule :=
  ⟨"经营者", ["不得在明知或者应知其他经营者实施混淆行为的情况下，为其提供仓储、运输、邮寄、印刷、隐匿、经营场所等便利条件"]⟩
theorem rule_88c94f584724_16 (e : Evidence) :
    (review check_88c94f584724_16 e = .noneOccurred ↔
      check_88c94f584724_16.prohibitions ≠ [] ∧ e.scope check_88c94f584724_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_88c94f584724_16.prohibitions, e.occurred s = .no) ∧
    (review check_88c94f584724_16 e = .prohibitedSeen ↔
      check_88c94f584724_16.prohibitions ≠ [] ∧ e.scope check_88c94f584724_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_88c94f584724_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_88c94f584724_16 e
example : tests check_88c94f584724_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第三条（节选）　集体资产受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_5695f3c00412_3 : Rule :=
  ⟨"集体资产受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_5695f3c00412_3 (e : Evidence) :
    (review check_5695f3c00412_3 e = .noneOccurred ↔
      check_5695f3c00412_3.prohibitions ≠ [] ∧ e.scope check_5695f3c00412_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5695f3c00412_3.prohibitions, e.occurred s = .no) ∧
    (review check_5695f3c00412_3 e = .prohibitedSeen ↔
      check_5695f3c00412_3.prohibitions ≠ [] ∧ e.scope check_5695f3c00412_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5695f3c00412_3.prohibitions, e.occurred s = .yes) :=
  outcomes check_5695f3c00412_3 e
example : tests check_5695f3c00412_3 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第三十七条（节选）　鉴定机构、鉴定人不得编造、传播虚假信息或者误导性信息，损害其他鉴定机构、鉴定人信誉、声誉，不得对自身进行虚假或者引人误解的宣传，以及采用财物或者其他手段进行贿赂等不正当竞争手段招揽业务。
并列禁止记录核对
-/
def check_bd4bf52e716e_37 : Rule :=
  ⟨"鉴定机构、鉴定人", ["不得编造、传播虚假信息或者误导性信息，损害其他鉴定机构、鉴定人信誉、声誉", "不得对自身进行虚假或者引人误解的宣传，以及采用财物或者其他手段进行贿赂等不正当竞争手段招揽业务"]⟩
theorem rule_bd4bf52e716e_37 (e : Evidence) :
    (review check_bd4bf52e716e_37 e = .noneOccurred ↔
      check_bd4bf52e716e_37.prohibitions ≠ [] ∧ e.scope check_bd4bf52e716e_37.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bd4bf52e716e_37.prohibitions, e.occurred s = .no) ∧
    (review check_bd4bf52e716e_37 e = .prohibitedSeen ↔
      check_bd4bf52e716e_37.prohibitions ≠ [] ∧ e.scope check_bd4bf52e716e_37.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bd4bf52e716e_37.prohibitions, e.occurred s = .yes) :=
  outcomes check_bd4bf52e716e_37 e
example : tests check_bd4bf52e716e_37 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第三十一条（节选）　行车时，井巷中禁止行人。
单项禁止记录核对
-/
def check_8b7aaf407bf8_31 : Rule :=
  ⟨"行车时，井巷中", ["禁止行人"]⟩
theorem rule_8b7aaf407bf8_31 (e : Evidence) :
    (review check_8b7aaf407bf8_31 e = .noneOccurred ↔
      check_8b7aaf407bf8_31.prohibitions ≠ [] ∧ e.scope check_8b7aaf407bf8_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8b7aaf407bf8_31.prohibitions, e.occurred s = .no) ∧
    (review check_8b7aaf407bf8_31 e = .prohibitedSeen ↔
      check_8b7aaf407bf8_31.prohibitions ≠ [] ∧ e.scope check_8b7aaf407bf8_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8b7aaf407bf8_31.prohibitions, e.occurred s = .yes) :=
  outcomes check_8b7aaf407bf8_31 e
example : tests check_8b7aaf407bf8_31 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《辽宁省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
原文节选
第七条（节选）　文化市场经营者的合法权益受法律保护，任何单位和个人不得侵犯。
单项禁止记录核对
-/
def check_808fd3eea8c1_7 : Rule :=
  ⟨"文化市场经营者的合法权益受法律保护，任何单位和个人", ["不得侵犯"]⟩
theorem rule_808fd3eea8c1_7 (e : Evidence) :
    (review check_808fd3eea8c1_7 e = .noneOccurred ↔
      check_808fd3eea8c1_7.prohibitions ≠ [] ∧ e.scope check_808fd3eea8c1_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_808fd3eea8c1_7.prohibitions, e.occurred s = .no) ∧
    (review check_808fd3eea8c1_7 e = .prohibitedSeen ↔
      check_808fd3eea8c1_7.prohibitions ≠ [] ∧ e.scope check_808fd3eea8c1_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_808fd3eea8c1_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_808fd3eea8c1_7 e
example : tests check_808fd3eea8c1_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第十八条（节选）　任何人不得在学校、托幼园所的教室、寝室、活动室、食堂和其他未成年人集中活动的室内吸烟。
单项禁止记录核对
-/
def check_e67428e3329d_18 : Rule :=
  ⟨"任何人", ["不得在学校、托幼园所的教室、寝室、活动室、食堂和其他未成年人集中活动的室内吸烟"]⟩
theorem rule_e67428e3329d_18 (e : Evidence) :
    (review check_e67428e3329d_18 e = .noneOccurred ↔
      check_e67428e3329d_18.prohibitions ≠ [] ∧ e.scope check_e67428e3329d_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e67428e3329d_18.prohibitions, e.occurred s = .no) ∧
    (review check_e67428e3329d_18 e = .prohibitedSeen ↔
      check_e67428e3329d_18.prohibitions ≠ [] ∧ e.scope check_e67428e3329d_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e67428e3329d_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_e67428e3329d_18 e
example : tests check_e67428e3329d_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第十二条（节选）　用人单位招用人员，不得向被招用人员收取或者变相收取抵押金、保证金、培训费、手续费等，不得扣押被招用人员的居民身份证、暂住证、毕业证、职业资格证等。
并列禁止记录核对
-/
def check_8c9a21e0286c_12 : Rule :=
  ⟨"用人单位招用人员，", ["不得向被招用人员收取或者变相收取抵押金、保证金、培训费、手续费等", "不得扣押被招用人员的居民身份证、暂住证、毕业证、职业资格证等"]⟩
theorem rule_8c9a21e0286c_12 (e : Evidence) :
    (review check_8c9a21e0286c_12 e = .noneOccurred ↔
      check_8c9a21e0286c_12.prohibitions ≠ [] ∧ e.scope check_8c9a21e0286c_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8c9a21e0286c_12.prohibitions, e.occurred s = .no) ∧
    (review check_8c9a21e0286c_12 e = .prohibitedSeen ↔
      check_8c9a21e0286c_12.prohibitions ≠ [] ∧ e.scope check_8c9a21e0286c_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8c9a21e0286c_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_8c9a21e0286c_12 e
example : tests check_8c9a21e0286c_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第十五条（节选）　任何部门不得各自为政，各行其是。
单项禁止记录核对
-/
def check_0fb4fa168b77_15 : Rule :=
  ⟨"任何部门", ["不得各自为政，各行其是"]⟩
theorem rule_0fb4fa168b77_15 (e : Evidence) :
    (review check_0fb4fa168b77_15 e = .noneOccurred ↔
      check_0fb4fa168b77_15.prohibitions ≠ [] ∧ e.scope check_0fb4fa168b77_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0fb4fa168b77_15.prohibitions, e.occurred s = .no) ∧
    (review check_0fb4fa168b77_15 e = .prohibitedSeen ↔
      check_0fb4fa168b77_15.prohibitions ≠ [] ∧ e.scope check_0fb4fa168b77_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0fb4fa168b77_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_0fb4fa168b77_15 e
example : tests check_0fb4fa168b77_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
原文节选
第十七条（节选）　危岩险石要妥善处理，险峰峭壁应设警牌，严禁攀登，确保游人安全。
单项禁止记录核对
-/
def check_0fb4fa168b77_17 : Rule :=
  ⟨"危岩险石要妥善处理，险峰峭壁应设警牌，", ["严禁攀登，确保游人安全"]⟩
theorem rule_0fb4fa168b77_17 (e : Evidence) :
    (review check_0fb4fa168b77_17 e = .noneOccurred ↔
      check_0fb4fa168b77_17.prohibitions ≠ [] ∧ e.scope check_0fb4fa168b77_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0fb4fa168b77_17.prohibitions, e.occurred s = .no) ∧
    (review check_0fb4fa168b77_17 e = .prohibitedSeen ↔
      check_0fb4fa168b77_17.prohibitions ≠ [] ∧ e.scope check_0fb4fa168b77_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0fb4fa168b77_17.prohibitions, e.occurred s = .yes) :=
  outcomes check_0fb4fa168b77_17 e
example : tests check_0fb4fa168b77_17 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
