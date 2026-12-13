import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第四十一条（节选）　城市管理部门和其他负有建筑垃圾监督管理职责的部门违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，由本级人民政府或者上级人民政府有关部门责令改正，
责令改正事项核对
-/
def check_48608b8dc31b_41 : Rule :=
  ⟨"城市管理部门和其他负有建筑垃圾监督管理职责的部门违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", "本级人民政府或者上级人民政府有关部门", "改正", .unspecified⟩
theorem rule_48608b8dc31b_41 (e : Evidence) :
    review check_48608b8dc31b_41 e = .matched ↔ confirmed check_48608b8dc31b_41 e :=
  matched_iff check_48608b8dc31b_41 e
example : tests check_48608b8dc31b_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
