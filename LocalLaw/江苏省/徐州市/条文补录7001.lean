import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文节选
第二十五条（节选）　生产经营单位解散、破产的，清算组或者破产管理人在接管后应当依法履行安全生产责任。
条件与规范方向核对
-/
def check_5de143724a26_25 : Rule :=
  ⟨"生产经营单位解散、破产", .condition, "清算组或者破产管理人在接管后", .duty, "依法履行安全生产责任"⟩
theorem rule_5de143724a26_25 (e : Evidence) :
    (review check_5de143724a26_25 e = .missing ∨ review check_5de143724a26_25 e = .prohibited) ↔
    conflict check_5de143724a26_25 e := conflict_iff check_5de143724a26_25 e
example : tests check_5de143724a26_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第四十六条（节选）　市容环卫部门在查处违法占道经营行为时，对继续违法经营的，可以依法扣押其经营的物品和装盛器具，并要求当事人到指定地点接受调查处理。
条件与规范方向核对
-/
def check_8f2932b79cb1_46 : Rule :=
  ⟨"市容环卫部门在查处违法占道经营行为时，对继续违法经营", .condition, "", .option, "依法扣押其经营的物品和装盛器具，并要求当事人到指定地点接受调查处理"⟩
theorem rule_8f2932b79cb1_46 (e : Evidence) :
    (review check_8f2932b79cb1_46 e = .missing ∨ review check_8f2932b79cb1_46 e = .prohibited) ↔
    conflict check_8f2932b79cb1_46 e := conflict_iff check_8f2932b79cb1_46 e
example : tests check_8f2932b79cb1_46 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
