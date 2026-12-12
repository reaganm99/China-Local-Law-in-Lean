import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第二十四条（节选）　对其进行修缮，必须经县级人民政府文化行政管理部门同意。
必经手续要求
-/
def check_8cd18d6a2722_24 : Rule := ⟨"对其进行修缮，", .duty, "县级人民政府文化行政管理部门同意", .consent, ""⟩
theorem rule_8cd18d6a2722_24 (e : Evidence) :
    review check_8cd18d6a2722_24 e = .satisfied ↔ completed check_8cd18d6a2722_24 e :=
  completed_iff check_8cd18d6a2722_24 e
example : tests check_8cd18d6a2722_24 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
