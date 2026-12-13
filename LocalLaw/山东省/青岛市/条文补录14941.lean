import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第十六条（节选）　价格主管部门根据实际情况给予价格监测定点单位适当经济补助，并根据价格监测定点单位的需要，无偿为其提供所监测商品和服务的相关价格资料。
明示公共机构与工作事项核对
-/
def check_daec50664faf_16 : Rule :=
  ⟨"价格主管部门", "根据实际情况给予价格监测定点单位适当经济补助，并根据价格监测定点单位的需要，无偿为其提供所监测商品和服务的相关价格资料", .responsible⟩
theorem rule_daec50664faf_16 (e : Evidence) :
    review check_daec50664faf_16 e = finding check_daec50664faf_16.role true ↔ e.sameCase = true ∧
    e.identity check_daec50664faf_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_daec50664faf_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_daec50664faf_16.office check_daec50664faf_16.remit = .yes :=
  seen_iff check_daec50664faf_16 e
example : tests check_daec50664faf_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第二十七条（节选）　审计机关对审计管辖范围内财政资金、政府性基金、国有资产、社会保险基金等的管理、使用的经济性、效率性和效果性，依法进行审计监督。
明示公共机构与工作事项核对
-/
def check_f4da8b1917eb_27 : Rule :=
  ⟨"审计机关", "对审计管辖范围内财政资金、政府性基金、国有资产、社会保险基金等的管理、使用的经济性、效率性和效果性，依法进行审计监督", .responsible⟩
theorem rule_f4da8b1917eb_27 (e : Evidence) :
    review check_f4da8b1917eb_27 e = finding check_f4da8b1917eb_27.role true ↔ e.sameCase = true ∧
    e.identity check_f4da8b1917eb_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f4da8b1917eb_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f4da8b1917eb_27.office check_f4da8b1917eb_27.remit = .yes :=
  seen_iff check_f4da8b1917eb_27 e
example : tests check_f4da8b1917eb_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第三十二条（节选）　公安机关依法查处出租汽车行业治安管理和道路交通安全违法行为。
明示公共机构与工作事项核对
-/
def check_ad6801cd932a_32 : Rule :=
  ⟨"公安机关", "依法查处出租汽车行业治安管理和道路交通安全违法行为", .responsible⟩
theorem rule_ad6801cd932a_32 (e : Evidence) :
    review check_ad6801cd932a_32 e = finding check_ad6801cd932a_32.role true ↔ e.sameCase = true ∧
    e.identity check_ad6801cd932a_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ad6801cd932a_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ad6801cd932a_32.office check_ad6801cd932a_32.remit = .yes :=
  seen_iff check_ad6801cd932a_32 e
example : tests check_ad6801cd932a_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第七条（节选）　轨道交通沿线区（市）人民政府负责与轨道交通相关的土地和房屋征收工作，按照轨道交通规划和工程进度保障建设用地条件，做好与轨道交通相关的社会稳定工作，协助做好轨道交通设施安全管理和应急事件处置等，并确定专门机构负责日常工作。
明示公共机构与工作事项核对
-/
def check_b80a31a8a63a_7 : Rule :=
  ⟨"轨道交通沿线区（市）人民政府", "负责与轨道交通相关的土地和房屋征收工作，按照轨道交通规划和工程进度保障建设用地条件，做好与轨道交通相关的社会稳定工作，协助做好轨道交通设施安全管理和应急事件处置等，并确定专门机构负责日常工作", .responsible⟩
theorem rule_b80a31a8a63a_7 (e : Evidence) :
    review check_b80a31a8a63a_7 e = finding check_b80a31a8a63a_7.role true ↔ e.sameCase = true ∧
    e.identity check_b80a31a8a63a_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b80a31a8a63a_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b80a31a8a63a_7.office check_b80a31a8a63a_7.remit = .yes :=
  seen_iff check_b80a31a8a63a_7 e
example : tests check_b80a31a8a63a_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
