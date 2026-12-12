import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第二十一条（节选）　农村公路建设项目竣工后，施工单位应当依照国家和省有关规定，向建设单位提交工程竣工图表、工程决算和工程总结，经验收合格后方可交付使用。
事前手续条件分支
-/
def check_ac3e881e7463_21 : Rule := ⟨"农村公路建设项目竣工后，施工单位应当依照国家和省有关规定，向建设单位提交工程竣工图表、工程决算和工程总结，", .prerequisite, "验收合格", .acceptance, "交付使用"⟩
theorem rule_ac3e881e7463_21 (e : Evidence) :
    review check_ac3e881e7463_21 e = .satisfied ↔ completed check_ac3e881e7463_21 e :=
  completed_iff check_ac3e881e7463_21 e
example : tests check_ac3e881e7463_21 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第二十四条（节选）　总体规划、控制性详细规划，重点或者大型建设项目的修建性详细规划，应当经本级城乡规划委员会审议通过。
必经手续要求
-/
def check_67ab0d795a1d_24 : Rule := ⟨"总体规划、控制性详细规划，重点或者大型建设项目的修建性详细规划，", .duty, "本级城乡规划委员会审议通过", .deliberation, ""⟩
theorem rule_67ab0d795a1d_24 (e : Evidence) :
    review check_67ab0d795a1d_24 e = .satisfied ↔ completed check_67ab0d795a1d_24 e :=
  completed_iff check_67ab0d795a1d_24 e
example : tests check_67ab0d795a1d_24 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
