import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第二十条（节选）　影响原有管道、线路、交通等公共设施使用和安全需要修剪树木的，有关单位应当和绿化养护管理责任人协商，按照国家有关规定确定修剪方案后施工。
单类引用要求核对
-/
def check_0b0dd09056fd_20 : Rule :=
  ⟨"影响原有管道、线路、交通等公共设施使用和安全需要修剪树木的，有关单位应当和绿化养护管理责任人协商，", "按照国家有关规定", .national, none, "确定修剪方案后施工"⟩
theorem rule_0b0dd09056fd_20 (e : Evidence) :
    review check_0b0dd09056fd_20 e = .conforms ↔ aligned check_0b0dd09056fd_20 e :=
  aligned_iff check_0b0dd09056fd_20 e
example : tests check_0b0dd09056fd_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
