import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第三十五条（节选）　常务委员会采取分组会议或者联组会议审议地方性法规案时，提案人应当派人听取意见，回答询问。
事项发生阶段核对
-/
def check_9f0735402250_35 : Rule :=
  ⟨"常务委员会采取分组会议或者联组会议审议地方性法规案", .during, "提案人", .duty, "派人听取意见，回答询问"⟩
theorem rule_9f0735402250_35 (e : Evidence) :
    (review check_9f0735402250_35 e = .missing ∨ review check_9f0735402250_35 e = .prohibited) ↔
    conflict check_9f0735402250_35 e := conflict_iff check_9f0735402250_35 e
example : tests check_9f0735402250_35 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第十八条（节选）　对安宁河流域已建小水电工程，不符合生态保护要求的，安宁河流域县级以上地方人民政府应当组织分类整改或者采取措施逐步退出。
条件与规范方向核对
-/
def check_bfeb50896226_18 : Rule :=
  ⟨"对安宁河流域已建小水电工程，不符合生态保护要求", .condition, "安宁河流域县级以上地方人民政府", .duty, "组织分类整改或者采取措施逐步退出"⟩
theorem rule_bfeb50896226_18 (e : Evidence) :
    (review check_bfeb50896226_18 e = .missing ∨ review check_bfeb50896226_18 e = .prohibited) ↔
    conflict check_bfeb50896226_18 e := conflict_iff check_bfeb50896226_18 e
example : tests check_bfeb50896226_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第四十一条（节选）　森林草原火灾扑灭后，火灾扑救队伍应当对火场进行全面检查，清理余火。
事项发生阶段核对
-/
def check_c23d817f35af_41 : Rule :=
  ⟨"森林草原火灾扑灭", .after, "火灾扑救队伍", .duty, "对火场进行全面检查，清理余火"⟩
theorem rule_c23d817f35af_41 (e : Evidence) :
    (review check_c23d817f35af_41 e = .missing ∨ review check_c23d817f35af_41 e = .prohibited) ↔
    conflict check_c23d817f35af_41 e := conflict_iff check_c23d817f35af_41 e
example : tests check_c23d817f35af_41 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

end LocalLaw.Supplement
