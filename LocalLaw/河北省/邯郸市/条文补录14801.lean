import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《邯郸市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86
原文节选
第二十九条（节选）　单位自建自用的供水管道与城市公共管道连接，须经城市公共供水企业同意。
必经手续要求
-/
def check_fa176c358cbc_29 : Rule := ⟨"单位自建自用的供水管道与城市公共管道连接，", .duty, "城市公共供水企业同意", .consent, ""⟩
theorem rule_fa176c358cbc_29 (e : Evidence) :
    review check_fa176c358cbc_29 e = .satisfied ↔ completed check_fa176c358cbc_29 e :=
  completed_iff check_fa176c358cbc_29 e
example : tests check_fa176c358cbc_29 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
