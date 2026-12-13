import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第四十八条（节选）　不符合的，由交通运输主管部门责令整改，经整改后仍不符合的，交通运输主管部门应当重新选择该线路运营企业。
条件与规范方向核对
-/
def check_3ef4a50c3a1c_48 : Rule :=
  ⟨"不符合的，由交通运输主管部门责令整改，经整改后仍不符合", .condition, "交通运输主管部门", .duty, "重新选择该线路运营企业"⟩
theorem rule_3ef4a50c3a1c_48 (e : Evidence) :
    (review check_3ef4a50c3a1c_48 e = .missing ∨ review check_3ef4a50c3a1c_48 e = .prohibited) ↔
    conflict check_3ef4a50c3a1c_48 e := conflict_iff check_3ef4a50c3a1c_48 e
example : tests check_3ef4a50c3a1c_48 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第十八条（节选）　提请市人民代表大会或者常务委员会会议审议的法规案，在提请审议前，提案人应当对法规草案中有关执法主体的职责和权限划分做好协调工作；
事项发生阶段核对
-/
def check_738e59bdae18_18 : Rule :=
  ⟨"提请市人民代表大会或者常务委员会会议审议的法规案，在提请审议", .before, "提案人", .duty, "对法规草案中有关执法主体的职责和权限划分做好协调工作"⟩
theorem rule_738e59bdae18_18 (e : Evidence) :
    (review check_738e59bdae18_18 e = .missing ∨ review check_738e59bdae18_18 e = .prohibited) ↔
    conflict check_738e59bdae18_18 e := conflict_iff check_738e59bdae18_18 e
example : tests check_738e59bdae18_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

end LocalLaw.Supplement
