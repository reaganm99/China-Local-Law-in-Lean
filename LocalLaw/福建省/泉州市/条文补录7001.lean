import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第二十七条（节选）　因特殊情况不能避开的，建设单位应当实施原址保护，并事先确定保护措施，报市自然资源和规划主管部门会同市文化旅游主管部门批准。
条件与规范方向核对
-/
def check_5233eeaf1b03_27 : Rule :=
  ⟨"因特殊情况不能避开", .condition, "建设单位", .duty, "实施原址保护，并事先确定保护措施，报市自然资源和规划主管部门会同市文化旅游主管部门批准"⟩
theorem rule_5233eeaf1b03_27 (e : Evidence) :
    (review check_5233eeaf1b03_27 e = .missing ∨ review check_5233eeaf1b03_27 e = .prohibited) ↔
    conflict check_5233eeaf1b03_27 e := conflict_iff check_5233eeaf1b03_27 e
example : tests check_5233eeaf1b03_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《泉州市砂石资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966744c925078e
原文节选
第十四条（节选）　对第十二条第一款规定的自用外剩余砂石数量较少，且施工现场不具备堆放条件的，处置单位可以将砂石组织转运至指定的地点集中堆放，并对自用外剩余砂石数量和来源等进行核查登记，统一纳入公共资源交易平台公开有偿化处置。
条件与规范方向核对
-/
def check_e959b7525f4b_14 : Rule :=
  ⟨"对第十二条第一款规定的自用外剩余砂石数量较少，且施工现场不具备堆放条件", .condition, "处置单位", .option, "将砂石组织转运至指定的地点集中堆放，并对自用外剩余砂石数量和来源等进行核查登记，统一纳入公共资源交易平台公开有偿化处置"⟩
theorem rule_e959b7525f4b_14 (e : Evidence) :
    (review check_e959b7525f4b_14 e = .missing ∨ review check_e959b7525f4b_14 e = .prohibited) ↔
    conflict check_e959b7525f4b_14 e := conflict_iff check_e959b7525f4b_14 e
example : tests check_e959b7525f4b_14 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
