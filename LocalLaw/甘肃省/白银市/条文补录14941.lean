import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第十条（节选）　常务委员会法制工作机构根据各方面提出的立法事项建议，在常务委员会每届任期的最后一年拟订五年立法规划草案，向省人大常委会征求意见，提请下一届常务委员会主任会议通过后公布实施，并报省人大常委会备案。
明示公共机构与工作事项核对
-/
def check_e4ca6d605263_10 : Rule :=
  ⟨"常务委员会法制工作机构", "根据各方面提出的立法事项建议，在常务委员会每届任期的最后一年拟订五年立法规划草案，向省人大常委会征求意见，提请下一届常务委员会主任会议通过后公布实施，并报省人大常委会备案", .responsible⟩
theorem rule_e4ca6d605263_10 (e : Evidence) :
    review check_e4ca6d605263_10 e = finding check_e4ca6d605263_10.role true ↔ e.sameCase = true ∧
    e.identity check_e4ca6d605263_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e4ca6d605263_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e4ca6d605263_10.office check_e4ca6d605263_10.remit = .yes :=
  seen_iff check_e4ca6d605263_10 e
example : tests check_e4ca6d605263_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
原文节选
第六条（节选）　市、县（区）人民政府卫生健康主管部门负责组织实施本条例。
明示公共机构与工作事项核对
-/
def check_e01d2490cd33_6 : Rule :=
  ⟨"市、县（区）人民政府卫生健康主管部门", "负责组织实施本条例", .responsible⟩
theorem rule_e01d2490cd33_6 (e : Evidence) :
    review check_e01d2490cd33_6 e = finding check_e01d2490cd33_6.role true ↔ e.sameCase = true ∧
    e.identity check_e01d2490cd33_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e01d2490cd33_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e01d2490cd33_6.office check_e01d2490cd33_6.remit = .yes :=
  seen_iff check_e01d2490cd33_6 e
example : tests check_e01d2490cd33_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第四十二条（节选）　市人民政府有关部门会同三市（州）人民政府有关部门共建黄河文化研究基地、协同创新平台，开展黄河文化系统研究，推动合作交流、联合培养、联合攻关、成果共享与转化应用。
明示公共机构与工作事项核对
-/
def check_4f6fbe856662_42 : Rule :=
  ⟨"市人民政府有关部门", "会同三市（州）人民政府有关部门共建黄河文化研究基地、协同创新平台，开展黄河文化系统研究，推动合作交流、联合培养、联合攻关、成果共享与转化应用", .responsible⟩
theorem rule_4f6fbe856662_42 (e : Evidence) :
    review check_4f6fbe856662_42 e = finding check_4f6fbe856662_42.role true ↔ e.sameCase = true ∧
    e.identity check_4f6fbe856662_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4f6fbe856662_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4f6fbe856662_42.office check_4f6fbe856662_42.remit = .yes :=
  seen_iff check_4f6fbe856662_42 e
example : tests check_4f6fbe856662_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
