import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第六十八条（节选）　向市人民代表大会及常务委员会提出的地方性法规案，在列入会议议程前，提案人有权撤回。
事项发生阶段核对
-/
def check_ceb1fe453721_68 : Rule :=
  ⟨"向市人民代表大会及常务委员会提出的地方性法规案，在列入会议议程", .before, "提案人", .right, "撤回"⟩
theorem rule_ceb1fe453721_68 (e : Evidence) :
    (review check_ceb1fe453721_68 e = .missing ∨ review check_ceb1fe453721_68 e = .prohibited) ↔
    conflict check_ceb1fe453721_68 e := conflict_iff check_ceb1fe453721_68 e
example : tests check_ceb1fe453721_68 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .exercised, .wrongPhase, .wrongPhase] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第六十二条（节选）　代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_62d3c5eccecc_62 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十分钟，第二次不超过五分钟"⟩
theorem rule_62d3c5eccecc_62 (e : Evidence) :
    (review check_62d3c5eccecc_62 e = .missing ∨ review check_62d3c5eccecc_62 e = .prohibited) ↔
    conflict check_62d3c5eccecc_62 e := conflict_iff check_62d3c5eccecc_62 e
example : tests check_62d3c5eccecc_62 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第六十三条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_62d3c5eccecc_63 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_62d3c5eccecc_63 (e : Evidence) :
    (review check_62d3c5eccecc_63 e = .missing ∨ review check_62d3c5eccecc_63 e = .prohibited) ↔
    conflict check_62d3c5eccecc_63 e := conflict_iff check_62d3c5eccecc_63 e
example : tests check_62d3c5eccecc_63 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第十六条（节选）　经过转运站转运的，应当密闭存放，及时清运；
条件与规范方向核对
-/
def check_78f27b9850b9_16 : Rule :=
  ⟨"经过转运站转运", .condition, "", .duty, "密闭存放，及时清运"⟩
theorem rule_78f27b9850b9_16 (e : Evidence) :
    (review check_78f27b9850b9_16 e = .missing ∨ review check_78f27b9850b9_16 e = .prohibited) ↔
    conflict check_78f27b9850b9_16 e := conflict_iff check_78f27b9850b9_16 e
example : tests check_78f27b9850b9_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第五十五条（节选）　逾期不改正的，可以拆除。
条件与规范方向核对
-/
def check_afed4ad3c930_55 : Rule :=
  ⟨"逾期不改正", .condition, "", .option, "拆除"⟩
theorem rule_afed4ad3c930_55 (e : Evidence) :
    (review check_afed4ad3c930_55 e = .missing ∨ review check_afed4ad3c930_55 e = .prohibited) ↔
    conflict check_afed4ad3c930_55 e := conflict_iff check_afed4ad3c930_55 e
example : tests check_afed4ad3c930_55 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第二十条（节选）　进入自然保护区内的核心区或者缓冲区从事科研、教学、考察、参观、拍摄影视片等影响自然保护区管护活动的，应当向自然保护区管理机构提出申请，按照审批程序报批后方可进入。
条件与规范方向核对
-/
def check_402e035083e1_20 : Rule :=
  ⟨"进入自然保护区内的核心区或者缓冲区从事科研、教学、考察、参观、拍摄影视片等影响自然保护区管护活动", .condition, "", .duty, "向自然保护区管理机构提出申请，按照审批程序报批后方可进入"⟩
theorem rule_402e035083e1_20 (e : Evidence) :
    (review check_402e035083e1_20 e = .missing ∨ review check_402e035083e1_20 e = .prohibited) ↔
    conflict check_402e035083e1_20 e := conflict_iff check_402e035083e1_20 e
example : tests check_402e035083e1_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
