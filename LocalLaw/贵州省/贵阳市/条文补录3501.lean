import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第二十六条（节选）　因特殊情况确需在城市桥涵保护区域内从事打桩、顶进、架设管道设施的单位和个人，在取得施工许可证前应当经市政设施管理部门同意，
必经手续要求
-/
def check_4af20b95db40_26 : Rule := ⟨"因特殊情况确需在城市桥涵保护区域内从事打桩、顶进、架设管道设施的单位和个人，在取得施工许可证前", .duty, "市政设施管理部门同意", .consent, ""⟩
theorem rule_4af20b95db40_26 (e : Evidence) :
    review check_4af20b95db40_26 e = .satisfied ↔ completed check_4af20b95db40_26 e :=
  completed_iff check_4af20b95db40_26 e
example : tests check_4af20b95db40_26 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第三十四条（节选）　确因工程建设等特殊原因需要改动、拆除、迁移照明设施或者接用、切断道路照明电源的，应当经市政设施管理部门批准，
必经手续要求
-/
def check_4af20b95db40_34 : Rule := ⟨"确因工程建设等特殊原因需要改动、拆除、迁移照明设施或者接用、切断道路照明电源的，", .duty, "市政设施管理部门批准", .approval, ""⟩
theorem rule_4af20b95db40_34 (e : Evidence) :
    review check_4af20b95db40_34 e = .satisfied ↔ completed check_4af20b95db40_34 e :=
  completed_iff check_4af20b95db40_34 e
example : tests check_4af20b95db40_34 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第二十六条（节选）　在湿地公园内开展公益活动，应当经湿地公园管理机构同意；
必经手续要求
-/
def check_c73f9a51d1e1_26 : Rule := ⟨"在湿地公园内开展公益活动，", .duty, "湿地公园管理机构同意", .consent, ""⟩
theorem rule_c73f9a51d1e1_26 (e : Evidence) :
    review check_c73f9a51d1e1_26 e = .satisfied ↔ completed check_c73f9a51d1e1_26 e :=
  completed_iff check_c73f9a51d1e1_26 e
example : tests check_c73f9a51d1e1_26 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
