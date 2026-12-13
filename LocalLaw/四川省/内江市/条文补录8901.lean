import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第二十五条（节选）　违反本条例第二十条规定，海绵城市设施运行维护责任人未履行定期巡查、维修和养护责任，造成设施不能正常运行的，由有关部门按照职责分工责令限期改正，
责令限期改正事项核对
-/
def check_d9e259300634_25 : Rule :=
  ⟨"违反本条例第二十条规定，海绵城市设施运行维护责任人未履行定期巡查、维修和养护责任，造成设施不能正常运行的", "有关部门按照职责分工", "改正", .deadline⟩
theorem rule_d9e259300634_25 (e : Evidence) :
    review check_d9e259300634_25 e = .matched ↔ confirmed check_d9e259300634_25 e :=
  matched_iff check_d9e259300634_25 e
example : tests check_d9e259300634_25 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第二十六条（节选）　违反本条例第二十二条规定，擅自挖掘、拆改、侵占、损毁海绵城市设施的，由有关部门按照职责分工责令限期改正，
责令限期改正事项核对
-/
def check_d9e259300634_26 : Rule :=
  ⟨"违反本条例第二十二条规定，擅自挖掘、拆改、侵占、损毁海绵城市设施的", "有关部门按照职责分工", "改正", .deadline⟩
theorem rule_d9e259300634_26 (e : Evidence) :
    review check_d9e259300634_26 e = .matched ↔ confirmed check_d9e259300634_26 e :=
  matched_iff check_d9e259300634_26 e
example : tests check_d9e259300634_26 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement
