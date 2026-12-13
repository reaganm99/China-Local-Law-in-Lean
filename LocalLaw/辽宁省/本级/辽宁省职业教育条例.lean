import Std

/- 《辽宁省职业教育条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省职业教育条例»

/- 原文
第三条　职业教育必须坚持和加强中国共产党的全面领导，坚持社会主义办学方向，贯彻国家的教育方针，坚持服务学生全面发展和经济社会发展，以提升职业学校关键能力为基础，以深化产教融合为重点，以推动职普融通为关键，统筹职业教育、高等教育、继续教育协同创新，有效推进现代职业教育体系建设，切实提高职业教育的质量、适应性和吸引力，培养更多高素质技术技能人才、能工巧匠、大国工匠。
-/

/- 仅核对“以……为基础、以……为重点、以……为关键”三项定位，办学方针与其他要求另核。提升职业学校关键能力是基础，深化产教融合是重点，推动职普融通是关键。 -/
inductive Priority where
  | capacity | industryEducation | vocationalGeneral
  deriving DecidableEq

def threePriorities (foundation focus key : Priority) : Prop :=
  foundation = .capacity ∧ focus = .industryEducation ∧ key = .vocationalGeneral

theorem focus_and_key_cannot_swap (base : Priority) :
    ¬ threePriorities base .vocationalGeneral .industryEducation := by
  simp [threePriorities]

example : threePriorities .capacity .industryEducation .vocationalGeneral := ⟨rfl, rfl, rfl⟩
example : ¬ threePriorities .industryEducation .capacity .vocationalGeneral := by
  simp [threePriorities]

end LocalLaw.«辽宁省».«本级».«辽宁省职业教育条例»
