import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第十五条（节选）　物业管理区域内的文体场所、会馆（所）应当优先为业主提供服务，未经业主大会同意，不得改变原有规划用途。
未办手续禁止分支
-/
def check_834934156f6d_15 : Rule := ⟨"物业管理区域内的文体场所、会馆（所）应当优先为业主提供服务，", .prohibition, "业主大会同意", .consent, "改变原有规划用途"⟩
theorem rule_834934156f6d_15 (e : Evidence) :
    review check_834934156f6d_15 e = .satisfied ↔ completed check_834934156f6d_15 e :=
  completed_iff check_834934156f6d_15 e
example : tests check_834934156f6d_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第十七条（节选）　在湿地公园进行观测、调查、教学实习、标本采集等教学科研活动，应当经市林业行政主管部门批准。
必经手续要求
-/
def check_09a088c37066_17 : Rule := ⟨"在湿地公园进行观测、调查、教学实习、标本采集等教学科研活动，", .duty, "市林业行政主管部门批准", .approval, ""⟩
theorem rule_09a088c37066_17 (e : Evidence) :
    review check_09a088c37066_17 e = .satisfied ↔ completed check_09a088c37066_17 e :=
  completed_iff check_09a088c37066_17 e
example : tests check_09a088c37066_17 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
