import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第二十一条（节选）　对压覆煤炭、煤层气资源的村庄进行规划时，乡（镇）人民政府（街道办事处）应当考虑搬迁及建设。
事项发生阶段核对
-/
def check_f1fafba5e8d3_21 : Rule :=
  ⟨"对压覆煤炭、煤层气资源的村庄进行规划", .during, "乡（镇）人民政府（街道办事处）", .duty, "考虑搬迁及建设"⟩
theorem rule_f1fafba5e8d3_21 (e : Evidence) :
    (review check_f1fafba5e8d3_21 e = .missing ∨ review check_f1fafba5e8d3_21 e = .prohibited) ↔
    conflict check_f1fafba5e8d3_21 e := conflict_iff check_f1fafba5e8d3_21 e
example : tests check_f1fafba5e8d3_21 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第十九条（节选）　因违法占用、开采、开垦、填埋、排污等活动，导致湿地破坏的，违法行为人应当负责修复。
条件与规范方向核对
-/
def check_2b42f313ba9f_19 : Rule :=
  ⟨"因违法占用、开采、开垦、填埋、排污等活动，导致湿地破坏", .condition, "违法行为人", .duty, "负责修复"⟩
theorem rule_2b42f313ba9f_19 (e : Evidence) :
    (review check_2b42f313ba9f_19 e = .missing ∨ review check_2b42f313ba9f_19 e = .prohibited) ↔
    conflict check_2b42f313ba9f_19 e := conflict_iff check_2b42f313ba9f_19 e
example : tests check_2b42f313ba9f_19 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第二十七条（节选）　物业管理区域内有共用部位、共用设施设备收益的，工作经费可以在共用部位、共用设施设备收益中列支。
条件与规范方向核对
-/
def check_c1de956f4ed7_27 : Rule :=
  ⟨"物业管理区域内有共用部位、共用设施设备收益", .condition, "工作经费", .option, "在共用部位、共用设施设备收益中列支"⟩
theorem rule_c1de956f4ed7_27 (e : Evidence) :
    (review check_c1de956f4ed7_27 e = .missing ∨ review check_c1de956f4ed7_27 e = .prohibited) ↔
    conflict check_c1de956f4ed7_27 e := conflict_iff check_c1de956f4ed7_27 e
example : tests check_c1de956f4ed7_27 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

end LocalLaw.Supplement
