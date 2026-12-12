import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第十条（节选）　暴雨灾害预警与响应工作成绩贡献突出的单位和个人，按照国家有关规定及时给予表彰和奖励。
单类引用要求核对
-/
def check_4ea2c4fcaf04_10 : Rule :=
  ⟨"暴雨灾害预警与响应工作成绩贡献突出的单位和个人，", "按照国家有关规定", .national, none, "及时给予表彰和奖励"⟩
theorem rule_4ea2c4fcaf04_10 (e : Evidence) :
    review check_4ea2c4fcaf04_10 e = .conforms ↔ aligned check_4ea2c4fcaf04_10 e :=
  aligned_iff check_4ea2c4fcaf04_10 e
example : tests check_4ea2c4fcaf04_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
