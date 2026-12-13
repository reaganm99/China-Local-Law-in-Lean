import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第十八条（节选）　列席人员因健康等特殊原因不能列席市人民代表大会会议的，会前应当向常务委员会书面请假；
条件与规范方向核对
-/
def check_7867c84ff0fc_18 : Rule :=
  ⟨"列席人员因健康等特殊原因不能列席市人民代表大会会议", .condition, "会前", .duty, "向常务委员会书面请假"⟩
theorem rule_7867c84ff0fc_18 (e : Evidence) :
    (review check_7867c84ff0fc_18 e = .missing ∨ review check_7867c84ff0fc_18 e = .prohibited) ↔
    conflict check_7867c84ff0fc_18 e := conflict_iff check_7867c84ff0fc_18 e
example : tests check_7867c84ff0fc_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第五十七条（节选）　市人民代表大会代表在市人民代表大会全体会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_7867c84ff0fc_57 : Rule :=
  ⟨"市人民代表大会代表在市人民代表大会全体会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十分钟，第二次不超过五分钟"⟩
theorem rule_7867c84ff0fc_57 (e : Evidence) :
    (review check_7867c84ff0fc_57 e = .missing ∨ review check_7867c84ff0fc_57 e = .prohibited) ↔
    conflict check_7867c84ff0fc_57 e := conflict_iff check_7867c84ff0fc_57 e
example : tests check_7867c84ff0fc_57 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第五十八条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_7867c84ff0fc_58 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_7867c84ff0fc_58 (e : Evidence) :
    (review check_7867c84ff0fc_58 e = .missing ∨ review check_7867c84ff0fc_58 e = .prohibited) ↔
    conflict check_7867c84ff0fc_58 e := conflict_iff check_7867c84ff0fc_58 e
example : tests check_7867c84ff0fc_58 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
原文节选
第三十三条（节选）　城市管理行政执法部门在查处违反本条例行为时，确需市自然资源主管部门对违法事实或性质进行认定的，市自然资源主管部门应当予以配合；
条件与规范方向核对
-/
def check_19c1c03c1a7a_33 : Rule :=
  ⟨"城市管理行政执法部门在查处违反本条例行为时，确需市自然资源主管部门对违法事实或性质进行认定", .condition, "市自然资源主管部门", .duty, "予以配合"⟩
theorem rule_19c1c03c1a7a_33 (e : Evidence) :
    (review check_19c1c03c1a7a_33 e = .missing ∨ review check_19c1c03c1a7a_33 e = .prohibited) ↔
    conflict check_19c1c03c1a7a_33 e := conflict_iff check_19c1c03c1a7a_33 e
example : tests check_19c1c03c1a7a_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
