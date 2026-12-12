import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第十五条（节选）　中小学校、幼儿园合并、分立、置换、搬迁等需要对用地进行处置的，按照现有教育资产总量不减少的原则，由教育主管部门会同资源规划、发展改革、财政等有关部门提出方案，报请本级人民政府批准后实施。
报批后单项程序核对
-/
def check_07ae270b0e0c_15 : Rule := ⟨"中小学校、幼儿园合并、分立、置换、搬迁等需要对用地进行处置的，按照现有教育资产总量不减少的原则，由教育主管部门会同资源规划、发展改革、财政等有关部门提出方案，", "报请", "本级人民政府", .approval, .implement, none⟩
theorem rule_07ae270b0e0c_15 (e : Evidence) : review check_07ae270b0e0c_15 e = .met ↔ inOrder check_07ae270b0e0c_15 e :=
  ordered_iff check_07ae270b0e0c_15 e
example : tests check_07ae270b0e0c_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第二十二条（节选）　市、县（区）水行政主管部门应当对河湖淤积情况定期进行监测，并根据监测情况制定清淤疏浚年度计划，报经本级人民政府批准后实施。
报批后单项程序核对
-/
def check_f8defeea56dd_22 : Rule := ⟨"市、县（区）水行政主管部门应当对河湖淤积情况定期进行监测，并根据监测情况制定清淤疏浚年度计划，", "报经", "本级人民政府", .approval, .implement, none⟩
theorem rule_f8defeea56dd_22 (e : Evidence) : review check_f8defeea56dd_22 e = .met ↔ inOrder check_f8defeea56dd_22 e :=
  ordered_iff check_f8defeea56dd_22 e
example : tests check_f8defeea56dd_22 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
