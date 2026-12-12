import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第八条（节选）　任何组织和个人都有依法保护仰韶文化遗址的义务，有权劝阻、举报损害仰韶文化遗址的行为。
组织及个人监督权核对
-/
def check_249386732b22_8 : Rule := ⟨.organization, "任何组织和个人都有依法保护仰韶文化遗址的义务，", "劝阻、举报损害仰韶文化遗址的行为",
    .dissuade, [.report], none⟩
theorem rule_249386732b22_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_249386732b22_8 e h a = .listed ↔ covered check_249386732b22_8 e h a :=
  covered_iff check_249386732b22_8 e h a
example : tests check_249386732b22_8 =
    [.listed, .unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第十条（节选）　任何单位和个人都有享受整洁优美卫生环境的权利，同时负有保护环境卫生的义务，对破坏环境卫生的行为有权劝阻和举报。
单位及个人监督权核对
-/
def check_82213b7c4ea9_10 : Rule := ⟨.unit, "任何单位和个人都有享受整洁优美卫生环境的权利，同时负有保护环境卫生的义务，对破坏环境卫生的行为", "劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_82213b7c4ea9_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_82213b7c4ea9_10 e h a = .listed ↔ covered check_82213b7c4ea9_10 e h a :=
  covered_iff check_82213b7c4ea9_10 e h a
example : tests check_82213b7c4ea9_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第十条（节选）　任何单位和个人都有依法保护白天鹅及其栖息地的义务，并有权对危害白天鹅及其栖息地的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_2667b19caf67_10 : Rule := ⟨.unit, "任何单位和个人都有依法保护白天鹅及其栖息地的义务，并", "对危害白天鹅及其栖息地的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_2667b19caf67_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_2667b19caf67_10 e h a = .listed ↔ covered check_2667b19caf67_10 e h a :=
  covered_iff check_2667b19caf67_10 e h a
example : tests check_2667b19caf67_10 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第十条（节选）　任何单位和个人都有依法保护小秦岭保护区自然资源和自然环境的义务，并有权对破坏、侵占等行为进行检举、控告。
单位及个人监督权核对
-/
def check_c3e40b26f7a9_10 : Rule := ⟨.unit, "任何单位和个人都有依法保护小秦岭保护区自然资源和自然环境的义务，并", "对破坏、侵占等行为进行检举、控告",
    .denounce, [.accuse], none⟩
theorem rule_c3e40b26f7a9_10 (e : Evidence) (h : Holder) (a : Act) :
    review check_c3e40b26f7a9_10 e h a = .listed ↔ covered check_c3e40b26f7a9_10 e h a :=
  covered_iff check_c3e40b26f7a9_10 e h a
example : tests check_c3e40b26f7a9_10 =
    [.unlistedHolder, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
