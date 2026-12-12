import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第二十一条（节选）　确需停业、歇业的，应当提前半年向所在地城市市容和环境卫生主管部门提交书面报告，经同意后方可停业、歇业。
事前手续条件分支
-/
def check_640436e9e365_21 : Rule := ⟨"确需停业、歇业的，应当提前半年向所在地城市市容和环境卫生主管部门提交书面报告，", .prerequisite, "同意", .consent, "停业、歇业"⟩
theorem rule_640436e9e365_21 (e : Evidence) :
    review check_640436e9e365_21 e = .satisfied ↔ completed check_640436e9e365_21 e :=
  completed_iff check_640436e9e365_21 e
example : tests check_640436e9e365_21 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第十九条（节选）　因特殊情况需要挖掘的，须经市、县（区）人民政府批准。
必经手续要求
-/
def check_cf855e6c3864_19 : Rule := ⟨"因特殊情况需要挖掘的，", .duty, "市、县（区）人民政府批准", .approval, ""⟩
theorem rule_cf855e6c3864_19 (e : Evidence) :
    review check_cf855e6c3864_19 e = .satisfied ↔ completed check_cf855e6c3864_19 e :=
  completed_iff check_cf855e6c3864_19 e
example : tests check_cf855e6c3864_19 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
