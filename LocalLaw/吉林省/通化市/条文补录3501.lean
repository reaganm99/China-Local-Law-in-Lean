import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第十七条（节选）　热经营企业需要退出或者部分退出供热经营活动的，应当经市城市供热主管部门同意，
必经手续要求
-/
def check_46eb281add11_17 : Rule := ⟨"热经营企业需要退出或者部分退出供热经营活动的，", .duty, "市城市供热主管部门同意", .consent, ""⟩
theorem rule_46eb281add11_17 (e : Evidence) :
    review check_46eb281add11_17 e = .satisfied ↔ completed check_46eb281add11_17 e :=
  completed_iff check_46eb281add11_17 e
example : tests check_46eb281add11_17 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
