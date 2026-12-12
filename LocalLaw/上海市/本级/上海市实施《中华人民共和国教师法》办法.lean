import Std

/- 《上海市实施《中华人民共和国教师法》办法》
上海市人民代表大会常务委员会 · 索引公布日 1997-11-03
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
-/

namespace LocalLaw.«上海市».«上海市实施《中华人民共和国教师法》办法»

/- 原文
第十一条　高等师范学校应当加强对学生的思想教育和职业道德教育，培养合格人才，充实教师队伍。本市对高等师范学校的毕业生实行任教服务期制度。
本市鼓励非师范高等学校的毕业生到中小学校任教。非师范高等学校毕业生到中小学校任教连续工作满五年的，由市和区县教育行政部门参照高等师范学校毕业生在校期间专业奖学金标准，发给一次性奖励金。
-/

/- 非师范高校毕业生到中小学校任教的一次性奖励。非师范高校毕业生在中小学校连续任教满五年，由市和区县教育行政部门按规定发给一次性奖励金。 -/
def teachingReward (nonNormalGraduate primaryOrSecondary : Bool)
    (continuousYears : Nat) : Prop :=
  nonNormalGraduate = true ∧ primaryOrSecondary = true ∧ 5 ≤ continuousYears

theorem reward_of_five_continuous_years (years : Nat) (h : 5 ≤ years) :
    teachingReward true true years :=
  ⟨rfl, rfl, h⟩

example : teachingReward true true 5 := by unfold teachingReward; decide
example : ¬ teachingReward true true 4 := by unfold teachingReward; decide
example : ¬ teachingReward true false 8 := by unfold teachingReward; decide

/- 原文
第十二条　各级人民政府和有关行政部门应当对优秀教师给予表彰和奖励。对发展教育事业作出重大贡献的教师，由市人民政府授予"上海市教育功臣"的称号。
对从事教育工作满三十年（女教师满二十五年）的教师，在其退休时，由市教育行政部门授予终身从事教育荣誉证书。
各级人民政府应当支持和鼓励社会组织或者个人向依法成立的奖励教师的基金组织捐助资金，对教师进行奖励。
-/

/- 退休时授予终身从事教育荣誉证书。教师退休时，教育工作满三十年，或者作为女教师教育工作满二十五年，由市教育行政部门授予证书。 -/
def lifetimeEducationCertificate (retiring woman : Bool)
    (educationYears : Nat) : Prop :=
  retiring = true ∧ (30 ≤ educationYears ∨ (woman = true ∧ 25 ≤ educationYears))

theorem certificate_at_retirement_for_woman (years : Nat) (h : 25 ≤ years) :
    lifetimeEducationCertificate true true years :=
  ⟨rfl, Or.inr ⟨rfl, h⟩⟩

example : lifetimeEducationCertificate true true 25 := by
  unfold lifetimeEducationCertificate
  decide

example : ¬ lifetimeEducationCertificate true false 29 := by
  unfold lifetimeEducationCertificate
  decide

example : ¬ lifetimeEducationCertificate false true 30 := by
  unfold lifetimeEducationCertificate
  decide

end LocalLaw.«上海市».«上海市实施《中华人民共和国教师法》办法»
