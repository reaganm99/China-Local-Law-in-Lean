import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第二十二条（节选）　年度立法计划审议项目未按时或者不能提请常务委员会会议审议的，法规案提案人应当向主任会议作出书面报告，说明原因。
条件与规范方向核对
-/
def check_36c6976a8d08_22 : Rule :=
  ⟨"年度立法计划审议项目未按时或者不能提请常务委员会会议审议", .condition, "法规案提案人", .duty, "向主任会议作出书面报告，说明原因"⟩
theorem rule_36c6976a8d08_22 (e : Evidence) :
    (review check_36c6976a8d08_22 e = .missing ∨ review check_36c6976a8d08_22 e = .prohibited) ↔
    conflict check_36c6976a8d08_22 e := conflict_iff check_36c6976a8d08_22 e
example : tests check_36c6976a8d08_22 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第十七条（节选）　主任因故不能出席时，可以由主任或者主任会议委托一名副主任召集。
事项发生阶段核对
-/
def check_212099df0f53_17 : Rule :=
  ⟨"主任因故不能出席", .during, "", .option, "由主任或者主任会议委托一名副主任召集"⟩
theorem rule_212099df0f53_17 (e : Evidence) :
    (review check_212099df0f53_17 e = .missing ∨ review check_212099df0f53_17 e = .prohibited) ↔
    conflict check_212099df0f53_17 e := conflict_iff check_212099df0f53_17 e
example : tests check_212099df0f53_17 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .permitted, .wrongPhase] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第六十二条（节选）　代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
条件与规范方向核对
-/
def check_212099df0f53_62 : Rule :=
  ⟨"代表在大会全体会议上发言", .condition, "每人", .option, "发言两次，第一次不超过十分钟，第二次不超过五分钟"⟩
theorem rule_212099df0f53_62 (e : Evidence) :
    (review check_212099df0f53_62 e = .missing ∨ review check_212099df0f53_62 e = .prohibited) ↔
    conflict check_212099df0f53_62 e := conflict_iff check_212099df0f53_62 e
example : tests check_212099df0f53_62 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第八条（节选）　劳动保障监察机构超越管理权限对用人单位进行检查的，被检查单位有权拒绝。
条件与规范方向核对
-/
def check_2b221d147d5a_8 : Rule :=
  ⟨"劳动保障监察机构超越管理权限对用人单位进行检查", .condition, "被检查单位", .right, "拒绝"⟩
theorem rule_2b221d147d5a_8 (e : Evidence) :
    (review check_2b221d147d5a_8 e = .missing ∨ review check_2b221d147d5a_8 e = .prohibited) ↔
    conflict check_2b221d147d5a_8 e := conflict_iff check_2b221d147d5a_8 e
example : tests check_2b221d147d5a_8 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第四十二条（节选）　因特殊情况不能避开的，应当尽可能实施原址保护。
条件与规范方向核对
-/
def check_2028b2c6187d_42 : Rule :=
  ⟨"因特殊情况不能避开", .condition, "", .duty, "尽可能实施原址保护"⟩
theorem rule_2028b2c6187d_42 (e : Evidence) :
    (review check_2028b2c6187d_42 e = .missing ∨ review check_2028b2c6187d_42 e = .prohibited) ↔
    conflict check_2028b2c6187d_42 e := conflict_iff check_2028b2c6187d_42 e
example : tests check_2028b2c6187d_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第十四条（节选）　城市主次干道两侧道路红线外的建筑物前，应当根据需要和可能，选用透景、半透景的围墙、栅栏或者绿篱、花坛（池）、草坪等作为分界，美化环境。
事项发生阶段核对
-/
def check_9298c057eda6_14 : Rule :=
  ⟨"城市主次干道两侧道路红线外的建筑物", .before, "", .duty, "根据需要和可能，选用透景、半透景的围墙、栅栏或者绿篱、花坛（池）、草坪等作为分界，美化环境"⟩
theorem rule_9298c057eda6_14 (e : Evidence) :
    (review check_9298c057eda6_14 e = .missing ∨ review check_9298c057eda6_14 e = .prohibited) ↔
    conflict check_9298c057eda6_14 e := conflict_iff check_9298c057eda6_14 e
example : tests check_9298c057eda6_14 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第四十二条（节选）　排水设施发生故障进行抢修或维修作业时，沿线有关排水户应当服从城市市政设施管理机构的统一调度，采取限制排放量，调整排放时间等措施。
事项发生阶段核对
-/
def check_ab2ca66d99b5_42 : Rule :=
  ⟨"排水设施发生故障进行抢修或维修作业", .during, "沿线有关排水户", .duty, "服从城市市政设施管理机构的统一调度，采取限制排放量，调整排放时间等措施"⟩
theorem rule_ab2ca66d99b5_42 (e : Evidence) :
    (review check_ab2ca66d99b5_42 e = .missing ∨ review check_ab2ca66d99b5_42 e = .prohibited) ↔
    conflict check_ab2ca66d99b5_42 e := conflict_iff check_ab2ca66d99b5_42 e
example : tests check_ab2ca66d99b5_42 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第二十三条（节选）　消防车通道、消防车登高操作场地等进行挖掘施工的，工程结束后应当按照技术标准回填复原。
条件与规范方向核对
-/
def check_f8dcfaf8042b_23 : Rule :=
  ⟨"消防车通道、消防车登高操作场地等进行挖掘施工", .condition, "工程结束后", .duty, "按照技术标准回填复原"⟩
theorem rule_f8dcfaf8042b_23 (e : Evidence) :
    (review check_f8dcfaf8042b_23 e = .missing ∨ review check_f8dcfaf8042b_23 e = .prohibited) ↔
    conflict check_f8dcfaf8042b_23 e := conflict_iff check_f8dcfaf8042b_23 e
example : tests check_f8dcfaf8042b_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第四十六条（节选）　生产、进口、销售和使用含挥发性有机物的原材料和产品的，其挥发性有机物含量应当符合质量标准或者要求。
条件与规范方向核对
-/
def check_320925f3caed_46 : Rule :=
  ⟨"生产、进口、销售和使用含挥发性有机物的原材料和产品", .condition, "其挥发性有机物含量", .duty, "符合质量标准或者要求"⟩
theorem rule_320925f3caed_46 (e : Evidence) :
    (review check_320925f3caed_46 e = .missing ∨ review check_320925f3caed_46 e = .prohibited) ↔
    conflict check_320925f3caed_46 e := conflict_iff check_320925f3caed_46 e
example : tests check_320925f3caed_46 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
