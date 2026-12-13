import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第四十四条（节选）　地方性法规案在列入会议议程前，提案人有权撤回。
事项发生阶段核对
-/
def check_5754e60f6ea6_44 : Rule :=
  ⟨"地方性法规案在列入会议议程", .before, "提案人", .right, "撤回"⟩
theorem rule_5754e60f6ea6_44 (e : Evidence) :
    (review check_5754e60f6ea6_44 e = .missing ∨ review check_5754e60f6ea6_44 e = .prohibited) ↔
    conflict check_5754e60f6ea6_44 e := conflict_iff check_5754e60f6ea6_44 e
example : tests check_5754e60f6ea6_44 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .exercised, .wrongPhase, .wrongPhase] := by rfl

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第二十七条（节选）　农村村民住房竣工后，凭核实证明可以向不动产登记机构依法申请不动产登记。
事项发生阶段核对
-/
def check_b4cd5f3e43f3_27 : Rule :=
  ⟨"农村村民住房竣工", .after, "凭核实证明", .option, "向不动产登记机构依法申请不动产登记"⟩
theorem rule_b4cd5f3e43f3_27 (e : Evidence) :
    (review check_b4cd5f3e43f3_27 e = .missing ∨ review check_b4cd5f3e43f3_27 e = .prohibited) ↔
    conflict check_b4cd5f3e43f3_27 e := conflict_iff check_b4cd5f3e43f3_27 e
example : tests check_b4cd5f3e43f3_27 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

/- 《常德市西洞庭湖国际重要湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f
原文节选
第二十条（节选）　违反本条例和其他法律法规规定造成西洞庭湖国际重要湿地生态环境损害的，应当依法承担生态环境损害赔偿责任。
条件与规范方向核对
-/
def check_721238442bfd_20 : Rule :=
  ⟨"违反本条例和其他法律法规规定造成西洞庭湖国际重要湿地生态环境损害", .condition, "", .duty, "依法承担生态环境损害赔偿责任"⟩
theorem rule_721238442bfd_20 (e : Evidence) :
    (review check_721238442bfd_20 e = .missing ∨ review check_721238442bfd_20 e = .prohibited) ↔
    conflict check_721238442bfd_20 e := conflict_iff check_721238442bfd_20 e
example : tests check_721238442bfd_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
