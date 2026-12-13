import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第三十三条（节选）　违反本条例第二十四条第一款规定，未依法免收残疾人相关费用的，由市、县（区）人民政府文化广电和旅游、体育、城市管理等行政主管部门根据职责分工责令限期改正；
责令限期改正事项核对
-/
def check_4df25df5a7c3_33 : Rule :=
  ⟨"违反本条例第二十四条第一款规定，未依法免收残疾人相关费用的", "市、县（区）人民政府文化广电和旅游、体育、城市管理等行政主管部门根据职责分工", "改正", .deadline⟩
theorem rule_4df25df5a7c3_33 (e : Evidence) :
    review check_4df25df5a7c3_33 e = .matched ↔ confirmed check_4df25df5a7c3_33 e :=
  matched_iff check_4df25df5a7c3_33 e
example : tests check_4df25df5a7c3_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
