import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第三十六条（节选）　建设单位、施工单位违反本条例第十一条第一项、第十二条第二项有关扬尘污染防治费预算、使用规定的，由住房、城乡建设、城市管理执法、交通运输等主管部门根据职责分工责令改正；
责令改正事项核对
-/
def check_9ac9a2dbc9d8_36 : Rule :=
  ⟨"建设单位、施工单位违反本条例第十一条第一项、第十二条第二项有关扬尘污染防治费预算、使用规定的", "住房、城乡建设、城市管理执法、交通运输等主管部门根据职责分工", "改正", .unspecified⟩
theorem rule_9ac9a2dbc9d8_36 (e : Evidence) :
    review check_9ac9a2dbc9d8_36 e = .matched ↔ confirmed check_9ac9a2dbc9d8_36 e :=
  matched_iff check_9ac9a2dbc9d8_36 e
example : tests check_9ac9a2dbc9d8_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第四十条（节选）　违反本条例第二十五条裸露土地扬尘污染防治规定的，由扬尘污染防治监督管理部门根据职责分工责令限期改正；
责令限期改正事项核对
-/
def check_9ac9a2dbc9d8_40 : Rule :=
  ⟨"违反本条例第二十五条裸露土地扬尘污染防治规定的", "扬尘污染防治监督管理部门根据职责分工", "改正", .deadline⟩
theorem rule_9ac9a2dbc9d8_40 (e : Evidence) :
    review check_9ac9a2dbc9d8_40 e = .matched ↔ confirmed check_9ac9a2dbc9d8_40 e :=
  matched_iff check_9ac9a2dbc9d8_40 e
example : tests check_9ac9a2dbc9d8_40 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
