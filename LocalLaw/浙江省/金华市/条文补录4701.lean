import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第三条（节选）　市、县（市、区）人民政府应当尊重和强化企业科技创新主体地位，建立统筹协调联动机制，强化跨区域协同创新，推进教育科技人才体制机制改革，促进科技创新和产业创新深度融合发展。
层级履行核对
-/
def check_c1dca7bc2f89_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "尊重和强化企业科技创新主体地位，建立统筹协调联动机制，强化跨区域协同创新，推进教育科技人才体制机制改革，促进科技创新和产业创新深度融合发展"⟩
theorem rule_c1dca7bc2f89_3 (e : Evidence) :
    review check_c1dca7bc2f89_3 e = .differentLevel ↔
    (e check_c1dca7bc2f89_3).area = .yes ∧ ∃ k, (e check_c1dca7bc2f89_3).category = some k ∧
      k ∉ check_c1dca7bc2f89_3.named := other_level_iff check_c1dca7bc2f89_3 e
example : tests check_c1dca7bc2f89_3 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第五条（节选）　市、县（市、区）人民政府应当培育具有科学素养、高水平战略和创新意识的科技型企业家队伍，弘扬科学家精神、企业家精神和工匠精神，对做出重要贡献的企业家、科学技术人员给予褒扬激励，激发全社会创业创新创造活力。
层级履行核对
-/
def check_c1dca7bc2f89_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "培育具有科学素养、高水平战略和创新意识的科技型企业家队伍，弘扬科学家精神、企业家精神和工匠精神，对做出重要贡献的企业家、科学技术人员给予褒扬激励，激发全社会创业创新创造活力"⟩
theorem rule_c1dca7bc2f89_5 (e : Evidence) :
    review check_c1dca7bc2f89_5 e = .differentLevel ↔
    (e check_c1dca7bc2f89_5).area = .yes ∧ ∃ k, (e check_c1dca7bc2f89_5).category = some k ∧
      k ∉ check_c1dca7bc2f89_5.named := other_level_iff check_c1dca7bc2f89_5 e
example : tests check_c1dca7bc2f89_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第七条（节选）　市、县（市、区）人民政府应当科学统筹布局科创平台，支持财政性资金或者国有资本与国内外高等学校、科研院所、企业等合作或者单独设立与地方产业发展相融合的科创平台，鼓励企业和其他社会力量设立科创平台。
层级履行核对
-/
def check_c1dca7bc2f89_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "科学统筹布局科创平台，支持财政性资金或者国有资本与国内外高等学校、科研院所、企业等合作或者单独设立与地方产业发展相融合的科创平台，鼓励企业和其他社会力量设立科创平台"⟩
theorem rule_c1dca7bc2f89_7 (e : Evidence) :
    review check_c1dca7bc2f89_7 e = .differentLevel ↔
    (e check_c1dca7bc2f89_7).area = .yes ∧ ∃ k, (e check_c1dca7bc2f89_7).category = some k ∧
      k ∉ check_c1dca7bc2f89_7.named := other_level_iff check_c1dca7bc2f89_7 e
example : tests check_c1dca7bc2f89_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第二十条（节选）　县（市、区）人民政府应当在传统村落主要出入口设置传统村落保护标志牌，对传统建筑设置醒目保护标识牌。
层级履行核对
-/
def check_caf39de3900f_20 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "在传统村落主要出入口设置传统村落保护标志牌，对传统建筑设置醒目保护标识牌"⟩
theorem rule_caf39de3900f_20 (e : Evidence) :
    review check_caf39de3900f_20 e = .differentLevel ↔
    (e check_caf39de3900f_20).area = .yes ∧ ∃ k, (e check_caf39de3900f_20).category = some k ∧
      k ∉ check_caf39de3900f_20.named := other_level_iff check_caf39de3900f_20 e
example : tests check_caf39de3900f_20 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第二十一条（节选）　县（市、区）人民政府可以依法划定禁止露天烧烤食品的时段和区域。
层级权限核对
-/
def check_ff0cf2901f4f_21 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .power, "依法划定禁止露天烧烤食品的时段和区域"⟩
theorem rule_ff0cf2901f4f_21 (e : Evidence) :
    review check_ff0cf2901f4f_21 e = .differentLevel ↔
    (e check_ff0cf2901f4f_21).area = .yes ∧ ∃ k, (e check_ff0cf2901f4f_21).category = some k ∧
      k ∉ check_ff0cf2901f4f_21.named := other_level_iff check_ff0cf2901f4f_21 e
example : tests check_ff0cf2901f4f_21 =
    [.differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第十九条（节选）　市、县（市、区）人民政府应当加强老年学校和老年活动中心建设，建立和完善老年教育网络，合理设置适宜老年人的文体娱乐活动场所，并向老年人免费或者优惠开放。
层级履行核对
-/
def check_1c4d12b4644d_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强老年学校和老年活动中心建设，建立和完善老年教育网络，合理设置适宜老年人的文体娱乐活动场所，并向老年人免费或者优惠开放"⟩
theorem rule_1c4d12b4644d_19 (e : Evidence) :
    review check_1c4d12b4644d_19 e = .differentLevel ↔
    (e check_1c4d12b4644d_19).area = .yes ∧ ∃ k, (e check_1c4d12b4644d_19).category = some k ∧
      k ∉ check_1c4d12b4644d_19.named := other_level_iff check_1c4d12b4644d_19 e
example : tests check_1c4d12b4644d_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第十五条（节选）　市、县（市）人民政府应当依托一体化智能化公共数据平台，建立海绵城市数字化管控系统，实行海绵城市设施建设运营维护全过程监管。
层级履行核对
-/
def check_bc4afa78558e_15 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "依托一体化智能化公共数据平台，建立海绵城市数字化管控系统，实行海绵城市设施建设运营维护全过程监管"⟩
theorem rule_bc4afa78558e_15 (e : Evidence) :
    review check_bc4afa78558e_15 e = .differentLevel ↔
    (e check_bc4afa78558e_15).area = .yes ∧ ∃ k, (e check_bc4afa78558e_15).category = some k ∧
      k ∉ check_bc4afa78558e_15.named := other_level_iff check_bc4afa78558e_15 e
example : tests check_bc4afa78558e_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第十八条（节选）　市、县（市、区）人民政府应当科学规划、合理布局，统筹建设集养殖屠宰、生产加工、冷链物流等功能于一体的火腿产业园区，支持发展融合产品展示、文化体验、旅游观光等功能的火腿产业形态，保障产业项目合理用地需求。
层级履行核对
-/
def check_35b2ebe6b803_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "科学规划、合理布局，统筹建设集养殖屠宰、生产加工、冷链物流等功能于一体的火腿产业园区，支持发展融合产品展示、文化体验、旅游观光等功能的火腿产业形态，保障产业项目合理用地需求"⟩
theorem rule_35b2ebe6b803_18 (e : Evidence) :
    review check_35b2ebe6b803_18 e = .differentLevel ↔
    (e check_35b2ebe6b803_18).area = .yes ∧ ∃ k, (e check_35b2ebe6b803_18).category = some k ∧
      k ∉ check_35b2ebe6b803_18.named := other_level_iff check_35b2ebe6b803_18 e
example : tests check_35b2ebe6b803_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
