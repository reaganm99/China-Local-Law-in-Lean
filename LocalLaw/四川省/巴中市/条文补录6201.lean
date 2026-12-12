import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第十七条（节选）　城市道路两侧及隔离带上种植的树木或者其他植物，设置的广告牌、指示牌、管线等，遮挡交通信号灯、交通标志标牌、交通监控设施，妨碍交通安全视距，或者影响道路通行的，管理养护单位应当及时排除妨碍。
履行时间限定核对
-/
def check_489506208185_17 : Rule :=
  ⟨"城市道路两侧及隔离带上种植的树木或者其他植物，设置的广告牌、指示牌、管线等，遮挡交通信号灯、交通标志标牌、交通监控设施，妨碍交通安全视距，或者影响道路通行的，管理养护单位应当", "排除妨碍", .timely, none⟩
theorem rule_489506208185_17 (e : Evidence) :
    review check_489506208185_17 e = .met ↔ fulfilled check_489506208185_17 e :=
  met_iff check_489506208185_17 e
example : tests check_489506208185_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
