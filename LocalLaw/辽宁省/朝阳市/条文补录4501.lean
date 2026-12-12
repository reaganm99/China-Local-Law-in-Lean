import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第五条（节选）　市、县住房和城乡建设行政主管部门应当会同自然资源等部门，根据国民经济和社会发展规划、国土空间规划等，编制本行政区域的房地产开发年度计划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_40da93d32d88_5 : Rule := ⟨"市、县住房和城乡建设行政主管部门应当会同自然资源等部门，根据国民经济和社会发展规划、国土空间规划等，编制本行政区域的房地产开发年度计划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_40da93d32d88_5 (e : Evidence) : review check_40da93d32d88_5 e = .met ↔ inOrder check_40da93d32d88_5 e :=
  ordered_iff check_40da93d32d88_5 e
example : tests check_40da93d32d88_5 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第二十七条（节选）　市发展改革部门应当会同其他行业主管部门，依法编制、更新本市失信惩戒措施补充清单，经广泛征求专家学者以及社会各界意见，报市人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_a432044acb04_27 : Rule := ⟨"市发展改革部门应当会同其他行业主管部门，依法编制、更新本市失信惩戒措施补充清单，经广泛征求专家学者以及社会各界意见，", "报", "市人民政府", .approval, .publicNotice, none⟩
theorem rule_a432044acb04_27 (e : Evidence) : review check_a432044acb04_27 e = .met ↔ inOrder check_a432044acb04_27 e :=
  ordered_iff check_a432044acb04_27 e
example : tests check_a432044acb04_27 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
