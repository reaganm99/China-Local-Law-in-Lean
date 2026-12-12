import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第六十一条（节选）　重要问题的答复，应当经主任会议同意。
必经手续要求
-/
def check_c1a3abfdb4f8_61 : Rule := ⟨"重要问题的答复，", .duty, "主任会议同意", .consent, ""⟩
theorem rule_c1a3abfdb4f8_61 (e : Evidence) :
    review check_c1a3abfdb4f8_61 e = .satisfied ↔ completed check_c1a3abfdb4f8_61 e :=
  completed_iff check_c1a3abfdb4f8_61 e
example : tests check_c1a3abfdb4f8_61 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第二十六条（节选）　红色文化遗址修缮维护方案应当经文化行政主管部门同意，
必经手续要求
-/
def check_131dc940e8c6_26 : Rule := ⟨"红色文化遗址修缮维护方案", .duty, "文化行政主管部门同意", .consent, ""⟩
theorem rule_131dc940e8c6_26 (e : Evidence) :
    review check_131dc940e8c6_26 e = .satisfied ↔ completed check_131dc940e8c6_26 e :=
  completed_iff check_131dc940e8c6_26 e
example : tests check_131dc940e8c6_26 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
