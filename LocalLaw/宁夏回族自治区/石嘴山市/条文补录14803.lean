import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第三十五条（节选）　违反本条例规定，擅自设置地桩、地锁、链条、石墩等固定或者可移动障碍物侵占停车泊位的，由县（区）人民政府城市管理主管部门责令改正，
责令改正事项核对
-/
def check_7678dc79ca7b_35 : Rule :=
  ⟨"违反本条例规定，擅自设置地桩、地锁、链条、石墩等固定或者可移动障碍物侵占停车泊位的", "县（区）人民政府城市管理主管部门", "改正", .unspecified⟩
theorem rule_7678dc79ca7b_35 (e : Evidence) :
    review check_7678dc79ca7b_35 e = .matched ↔ confirmed check_7678dc79ca7b_35 e :=
  matched_iff check_7678dc79ca7b_35 e
example : tests check_7678dc79ca7b_35 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
