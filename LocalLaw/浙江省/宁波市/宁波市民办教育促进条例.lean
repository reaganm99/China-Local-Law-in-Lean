import Std

/- 《宁波市民办教育促进条例》
宁波市人民代表大会常务委员会 · 索引公布日 2006-10-26
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市民办教育促进条例»

/- 原文
第十四条　民办学校享有与同级同类公办学校同等的招生权，可以自主确定招生范围、标准和方式。
实施高级中等教育的民办学校在本区域内招收新生，应当列入当地教育行政部门招生计划，在招生计划执行过程中，经教育行政部门同意，可以对招生计划作适当调整。
-/

/- 实施高级中等教育的民办学校在本区域招收新生。招生须列入当地教育行政部门计划。计划执行中，经教育行政部门同意，可作适当调整。 -/
def planAdjustmentPermitted (listed executing approved appropriate : Bool) : Bool :=
  listed && executing && approved && appropriate

theorem planAdjustment_iff (listed executing approved appropriate : Bool) :
    planAdjustmentPermitted listed executing approved appropriate = true ↔
      listed = true ∧ executing = true ∧ approved = true ∧ appropriate = true := by
  cases listed <;> cases executing <;> cases approved <;> cases appropriate <;> decide

example : planAdjustmentPermitted true true true true = true := by decide
example : planAdjustmentPermitted true true false true = false := by decide
example : planAdjustmentPermitted true false true true = false := by decide

/- 原文
第二十条　民办学校的受教育者在升学、就业、社会优待、先进评选、医疗保险、助学贷款等方面，享有与同级同类公办学校受教育者同等的权利。
本省户籍在本市民办学校接受初级、高级中等教育的毕业生，可以在其就读学校所在地参加高级中等教育、高等教育入学考试。
在民办学校接受义务教育的学生，按照规定享受与公办学校同类学生同等标准的免除学杂费待遇。
-/

/- 民办学校毕业生在就读学校所在地参加指定入学考试。本省户籍的毕业生在本市民办学校接受初级或高级中等教育的，可以在学校所在地参加高级中等教育或高等教育入学考试。 -/
def localExamEligible (provinceResident cityPrivate graduate lowerSecondary upperSecondary
    atSchoolLocality : Bool) : Bool :=
  provinceResident && cityPrivate && graduate && (lowerSecondary || upperSecondary) &&
    atSchoolLocality

theorem localExamEligibility_iff (resident school graduate lower upper locality : Bool) :
    localExamEligible resident school graduate lower upper locality = true ↔
      resident = true ∧ school = true ∧ graduate = true ∧
        (lower = true ∨ upper = true) ∧ locality = true := by
  simp [localExamEligible, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : localExamEligible true true true true false true = true := by decide
example : localExamEligible true true true false true true = true := by decide
example : localExamEligible false true true true false true = false := by decide
example : localExamEligible true true true false false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市民办教育促进条例»


/- 《宁波市民办教育促进条例》
宁波市人民代表大会常务委员会 · 索引公布日 2006-10-26
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市民办教育促进条例».Extra19

/- 原文
第十九条　民办学校的教职工在资格认定、专业技术职务评定、业务培训、表彰奖励、教龄和工龄计算、社会活动等方面，依法享有与公办学校教职工同等的权利。
-/

/- 民办教职工同等权利。资格、职务、培训、奖励、教龄工龄和社会活动等方面，民办和公办教职工同等。 -/
inductive FacultyRightCategory where
  | qualification | professionalRank | training | recognition | teachingAndServiceYears | socialActivity
  | similar | unrelated
  deriving DecidableEq
def sameFacultyRights (privateSchoolEmployee : Bool) (category : FacultyRightCategory) : Bool :=
  privateSchoolEmployee && (category != .unrelated)
theorem privateFacultyTrainingEqualityIff (privateSchoolEmployee : Bool) :
    sameFacultyRights privateSchoolEmployee .training = true ↔ privateSchoolEmployee = true := by
  cases privateSchoolEmployee <;> decide
example : sameFacultyRights true .recognition = true := by decide
example : sameFacultyRights true .unrelated = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市民办教育促进条例».Extra19
