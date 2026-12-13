import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第六十一条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件与规范方向核对
-/
def check_7088bbed4a44_61 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团会议上发言", .condition, "每人", .option, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_7088bbed4a44_61 (e : Evidence) :
    (review check_7088bbed4a44_61 e = .missing ∨ review check_7088bbed4a44_61 e = .prohibited) ↔
    conflict check_7088bbed4a44_61 e := conflict_iff check_7088bbed4a44_61 e
example : tests check_7088bbed4a44_61 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第三十条（节选）　因特殊情况不能避开的，应当尽可能实施原址保护。
条件与规范方向核对
-/
def check_606fdc3be4c2_30 : Rule :=
  ⟨"因特殊情况不能避开", .condition, "", .duty, "尽可能实施原址保护"⟩
theorem rule_606fdc3be4c2_30 (e : Evidence) :
    (review check_606fdc3be4c2_30 e = .missing ∨ review check_606fdc3be4c2_30 e = .prohibited) ↔
    conflict check_606fdc3be4c2_30 e := conflict_iff check_606fdc3be4c2_30 e
example : tests check_606fdc3be4c2_30 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第三十七条（节选）　公民、非文物单位使用国有文物保护单位以及代表性纪念建筑的，使用权人应当与旅游和文化行政主管部门签订保护使用责任书，负责建筑物的管理、维护和修复，接受旅游和文化行政主管部门的检查、监督和指导。
条件与规范方向核对
-/
def check_606fdc3be4c2_37 : Rule :=
  ⟨"公民、非文物单位使用国有文物保护单位以及代表性纪念建筑", .condition, "使用权人", .duty, "与旅游和文化行政主管部门签订保护使用责任书，负责建筑物的管理、维护和修复，接受旅游和文化行政主管部门的检查、监督和指导"⟩
theorem rule_606fdc3be4c2_37 (e : Evidence) :
    (review check_606fdc3be4c2_37 e = .missing ∨ review check_606fdc3be4c2_37 e = .prohibited) ↔
    conflict check_606fdc3be4c2_37 e := conflict_iff check_606fdc3be4c2_37 e
example : tests check_606fdc3be4c2_37 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第三十二条（节选）　因特殊情况需要挖掘的，应当经市城市管理部门审查后报市人民政府批准。
条件与规范方向核对
-/
def check_49e1a0e23cd7_32 : Rule :=
  ⟨"因特殊情况需要挖掘", .condition, "", .duty, "经市城市管理部门审查后报市人民政府批准"⟩
theorem rule_49e1a0e23cd7_32 (e : Evidence) :
    (review check_49e1a0e23cd7_32 e = .missing ∨ review check_49e1a0e23cd7_32 e = .prohibited) ↔
    conflict check_49e1a0e23cd7_32 e := conflict_iff check_49e1a0e23cd7_32 e
example : tests check_49e1a0e23cd7_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第四十五条（节选）　在城市桥涵上设置广告、悬挂物等辅助物的，应当提供相应的风载、荷载试验报告及原设计单位或者具有相应资质的城市桥涵检测评估机构的技术安全意见，报经市城市管理部门同意。
条件与规范方向核对
-/
def check_49e1a0e23cd7_45 : Rule :=
  ⟨"在城市桥涵上设置广告、悬挂物等辅助物", .condition, "", .duty, "提供相应的风载、荷载试验报告及原设计单位或者具有相应资质的城市桥涵检测评估机构的技术安全意见，报经市城市管理部门同意"⟩
theorem rule_49e1a0e23cd7_45 (e : Evidence) :
    (review check_49e1a0e23cd7_45 e = .missing ∨ review check_49e1a0e23cd7_45 e = .prohibited) ↔
    conflict check_49e1a0e23cd7_45 e := conflict_iff check_49e1a0e23cd7_45 e
example : tests check_49e1a0e23cd7_45 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第三十一条（节选）　对利用财政性资金或者国有资本设立的探索性强、不确定性高的科技项目，能够充分证明承担项目的单位和科技人员已经履行了勤勉尽责义务仍未能形成预期科技成果的，经立项主管部门组织专家论证后，可以允许该项目结题，不影响相关单位和个人再次申请利用财政性资金或者国有资本设立的科技项目。
事项发生阶段核对
-/
def check_199af14e04bf_31 : Rule :=
  ⟨"对利用财政性资金或者国有资本设立的探索性强、不确定性高的科技项目，能够充分证明承担项目的单位和科技人员已经履行了勤勉尽责义务仍未能形成预期科技成果的，经立项主管部门组织专家论证", .after, "", .option, "允许该项目结题，不影响相关单位和个人再次申请利用财政性资金或者国有资本设立的科技项目"⟩
theorem rule_199af14e04bf_31 (e : Evidence) :
    (review check_199af14e04bf_31 e = .missing ∨ review check_199af14e04bf_31 e = .prohibited) ↔
    conflict check_199af14e04bf_31 e := conflict_iff check_199af14e04bf_31 e
example : tests check_199af14e04bf_31 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .permitted] := by rfl

end LocalLaw.Supplement
