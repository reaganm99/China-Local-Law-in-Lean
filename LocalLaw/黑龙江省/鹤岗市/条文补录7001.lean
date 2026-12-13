import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第二十九条（节选）　地方性法规草案涉及两个以上部门权限的，提案人在提请审议前应当做好协调工作。
条件与规范方向核对
-/
def check_b2cfa1cf6481_29 : Rule :=
  ⟨"地方性法规草案涉及两个以上部门权限", .condition, "提案人在提请审议前", .duty, "做好协调工作"⟩
theorem rule_b2cfa1cf6481_29 (e : Evidence) :
    (review check_b2cfa1cf6481_29 e = .missing ∨ review check_b2cfa1cf6481_29 e = .prohibited) ↔
    conflict check_b2cfa1cf6481_29 e := conflict_iff check_b2cfa1cf6481_29 e
example : tests check_b2cfa1cf6481_29 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《鹤岗市嘟噜河湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bf09e8e8b7dae
原文节选
第十三条（节选）　违反本条例规定，造成湿地生态环境损害的，国家规定的机关或者法律规定的组织有权依法请求违法行为人承担修复责任、赔偿损失和有关费用。
条件与规范方向核对
-/
def check_8b0888674abe_13 : Rule :=
  ⟨"违反本条例规定，造成湿地生态环境损害", .condition, "国家规定的机关或者法律规定的组织", .right, "依法请求违法行为人承担修复责任、赔偿损失和有关费用"⟩
theorem rule_8b0888674abe_13 (e : Evidence) :
    (review check_8b0888674abe_13 e = .missing ∨ review check_8b0888674abe_13 e = .prohibited) ↔
    conflict check_8b0888674abe_13 e := conflict_iff check_8b0888674abe_13 e
example : tests check_8b0888674abe_13 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第六十四条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_f83da281729f_64 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_f83da281729f_64 (e : Evidence) :
    (review check_f83da281729f_64 e = .missing ∨ review check_f83da281729f_64 e = .prohibited) ↔
    conflict check_f83da281729f_64 e := conflict_iff check_f83da281729f_64 e
example : tests check_f83da281729f_64 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
