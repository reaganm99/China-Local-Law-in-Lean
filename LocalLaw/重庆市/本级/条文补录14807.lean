import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第十八条（节选）　因科学研究等特殊需要，在禁渔区、禁渔期捕捞，或者使用禁用的渔具和捕捞方法进行捕捞，或者捕捞禁止捕捞的渔业资源品种的，必须经市人民政府渔业行政主管部门批准。
必经手续要求
-/
def check_d8770e9b5b00_18 : Rule := ⟨"因科学研究等特殊需要，在禁渔区、禁渔期捕捞，或者使用禁用的渔具和捕捞方法进行捕捞，或者捕捞禁止捕捞的渔业资源品种的，", .duty, "市人民政府渔业行政主管部门批准", .approval, ""⟩
theorem rule_d8770e9b5b00_18 (e : Evidence) :
    review check_d8770e9b5b00_18 e = .satisfied ↔ completed check_d8770e9b5b00_18 e :=
  completed_iff check_d8770e9b5b00_18 e
example : tests check_d8770e9b5b00_18 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
