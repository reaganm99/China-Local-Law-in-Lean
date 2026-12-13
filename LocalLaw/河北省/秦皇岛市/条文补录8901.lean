import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第三十三条（节选）　违反本条例第二十四条规定，破坏沿海防护林生长环境的，由市、县（区）林业、生态环境、水等行政主管部门责令停止违法行为，
责令停止事项核对
-/
def check_ca4279ab4aa8_33 : Rule :=
  ⟨"违反本条例第二十四条规定，破坏沿海防护林生长环境的", "市、县（区）林业、生态环境、水等行政主管部门", "停止违法行为", .unspecified⟩
theorem rule_ca4279ab4aa8_33 (e : Evidence) :
    review check_ca4279ab4aa8_33 e = .matched ↔ confirmed check_ca4279ab4aa8_33 e :=
  matched_iff check_ca4279ab4aa8_33 e
example : tests check_ca4279ab4aa8_33 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第七十六条（节选）　专业经营单位违反本条例规定，拒不承担维修、养护和管理责任的，由县（区）主管部门或者专业监管部门责令限期改正；
责令限期改正事项核对
-/
def check_a896823fe225_76 : Rule :=
  ⟨"专业经营单位违反本条例规定，拒不承担维修、养护和管理责任的", "县（区）主管部门或者专业监管部门", "改正", .deadline⟩
theorem rule_a896823fe225_76 (e : Evidence) :
    review check_a896823fe225_76 e = .matched ↔ confirmed check_a896823fe225_76 e :=
  matched_iff check_a896823fe225_76 e
example : tests check_a896823fe225_76 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
