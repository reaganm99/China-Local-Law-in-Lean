import Std

/- 《吴忠市清水河流域协同保护条例》
吴忠市人民代表大会常务委员会 · 索引公布日 2025-10-09，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
-/

namespace LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市清水河流域协同保护条例»

/- 原文
第七条　清水河流域保护坚持山水林田湖草沙一体化保护和修复，统筹上下游、干支流、左右岸生态保护，协同推进水土保持和污染防治综合治理，实施生态环境修复工程和退耕还林（草）、水源涵养、林木抚育等生态治理措施，维护清水河流域生态功能稳定，改善生态环境质量。
-/

/- 流域生态保护统筹维度。统筹上下游、干支流与左右岸生态保护。 -/
def basinCoordination (upstreamDownstream mainTributaries bothBanks : Bool) : Bool :=
  upstreamDownstream && mainTributaries && bothBanks

theorem coordination_includes_both_banks : basinCoordination true true false = false := by decide

example : basinCoordination true true true = true := by decide
example : basinCoordination true false true = false := by decide

end LocalLaw.«宁夏回族自治区».«吴忠市».«吴忠市清水河流域协同保护条例»
