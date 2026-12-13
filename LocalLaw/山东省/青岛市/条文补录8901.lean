import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第四十七条（节选）　全民健身场地设施管理维护责任单位未按照本条例第十九条规定履行管理维护职责的，或者公共体育场地设施未按照本条例第二十条、第二十一条规定向公众开放的，由体育行政部门责令限期改正；
责令限期改正事项核对
-/
def check_ee8c890a4a03_47 : Rule :=
  ⟨"全民健身场地设施管理维护责任单位未按照本条例第十九条规定履行管理维护职责的，或者公共体育场地设施未按照本条例第二十条、第二十一条规定向公众开放的", "体育行政部门", "改正", .deadline⟩
theorem rule_ee8c890a4a03_47 (e : Evidence) :
    review check_ee8c890a4a03_47 e = .matched ↔ confirmed check_ee8c890a4a03_47 e :=
  matched_iff check_ee8c890a4a03_47 e
example : tests check_ee8c890a4a03_47 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第五十四条（节选）　职业学校不按照规定落实教师培训进修、实践锻炼制度的，由教育、人力资源社会保障部门责令限期改正；
责令限期改正事项核对
-/
def check_7b4a8b7eb0a5_54 : Rule :=
  ⟨"职业学校不按照规定落实教师培训进修、实践锻炼制度的", "教育、人力资源社会保障部门", "改正", .deadline⟩
theorem rule_7b4a8b7eb0a5_54 (e : Evidence) :
    review check_7b4a8b7eb0a5_54 e = .matched ↔ confirmed check_7b4a8b7eb0a5_54 e :=
  matched_iff check_7b4a8b7eb0a5_54 e
example : tests check_7b4a8b7eb0a5_54 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
