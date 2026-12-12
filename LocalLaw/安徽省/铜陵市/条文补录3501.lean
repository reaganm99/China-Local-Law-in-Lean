import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第二十一条（节选）　对工业遗产无法实施原址保护，必须迁移异地保护或者拆除的，应当经市人民政府批准。
必经手续要求
-/
def check_6215f8bd69db_21 : Rule := ⟨"对工业遗产无法实施原址保护，必须迁移异地保护或者拆除的，", .duty, "市人民政府批准", .approval, ""⟩
theorem rule_6215f8bd69db_21 (e : Evidence) :
    review check_6215f8bd69db_21 e = .satisfied ↔ completed check_6215f8bd69db_21 e :=
  completed_iff check_6215f8bd69db_21 e
example : tests check_6215f8bd69db_21 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
