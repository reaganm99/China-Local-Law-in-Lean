import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第四十九条（节选）　对复议决定不服的，可以自收到复议决定书之日起十五日内向人民法院提起诉讼；
条件与规范方向核对
-/
def check_3d6bc906a97c_49 : Rule :=
  ⟨"对复议决定不服", .condition, "", .option, "自收到复议决定书之日起十五日内向人民法院提起诉讼"⟩
theorem rule_3d6bc906a97c_49 (e : Evidence) :
    (review check_3d6bc906a97c_49 e = .missing ∨ review check_3d6bc906a97c_49 e = .prohibited) ↔
    conflict check_3d6bc906a97c_49 e := conflict_iff check_3d6bc906a97c_49 e
example : tests check_3d6bc906a97c_49 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第二十九条（节选）　侵犯归侨、侨眷合法权益的，被侵害人有权要求侨务工作部门或者其他有关部门、单位依法处理；
条件与规范方向核对
-/
def check_a65552261a7d_29 : Rule :=
  ⟨"侵犯归侨、侨眷合法权益", .condition, "被侵害人", .right, "要求侨务工作部门或者其他有关部门、单位依法处理"⟩
theorem rule_a65552261a7d_29 (e : Evidence) :
    (review check_a65552261a7d_29 e = .missing ∨ review check_a65552261a7d_29 e = .prohibited) ↔
    conflict check_a65552261a7d_29 e := conflict_iff check_a65552261a7d_29 e
example : tests check_a65552261a7d_29 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第二十九条（节选）　水工程出现重大险情或者造成灾害时，当地人民政府应当立即组织抢修，抢险救灾。
事项发生阶段核对
-/
def check_1c7120a31bcb_29 : Rule :=
  ⟨"水工程出现重大险情或者造成灾害", .during, "当地人民政府", .duty, "立即组织抢修，抢险救灾"⟩
theorem rule_1c7120a31bcb_29 (e : Evidence) :
    (review check_1c7120a31bcb_29 e = .missing ∨ review check_1c7120a31bcb_29 e = .prohibited) ↔
    conflict check_1c7120a31bcb_29 e := conflict_iff check_1c7120a31bcb_29 e
example : tests check_1c7120a31bcb_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
