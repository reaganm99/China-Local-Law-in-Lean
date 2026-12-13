import Std

/- 《石家庄市城市市容和环境卫生管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2021-04-07，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市城市市容和环境卫生管理条例»

/- 原文
第五十三条　市、县（市、区）城市管理部门应当加强执法监督，对本辖区内违反城市市容和环境卫生管理的行为，有权责成下级有关部门依法查处；也可以根据工作需要，对违法行为直接予以查处。
对同一时间、地点的违法行为，不得给予两次以上的罚款。
-/

/- 同一时间地点同一违法行为的罚款次数。同一违法行为在同一时间、同一地点最多受到一次罚款 -/
def sameViolationFineCount (count : Nat) : Prop :=
  count < 2

theorem sameViolationFineCount_iff_zero_or_one (count : Nat) :
    sameViolationFineCount count ↔ count = 0 ∨ count = 1 := by
  unfold sameViolationFineCount
  omega

example : sameViolationFineCount 1 := by
  unfold sameViolationFineCount
  decide
example : ¬ sameViolationFineCount 2 := by
  unfold sameViolationFineCount
  decide

/- 原文
第六十条　本条例规定的行政处罚，除明确规定由其他部门实施外，均由所在地县级以上人民政府城市管理部门实施。
本条例所规定的行政处罚权可以依法由乡镇、街道办事处行使。
-/

/- 行政处罚实施部门及基层依法行使。未明确指定其他部门时由所在地县级以上人民政府城市管理部门实施。乡镇和街道办事处可以依法行使处罚权 -/
inductive PenaltyActor where
  | territorialUrbanManagementAtCountyOrAbove
  | expresslyDesignatedOtherDepartment
  | townshipOrSubdistrict
  deriving DecidableEq

def penaltyAuthority (otherDepartmentDesignated lawfulGrassrootsExercise : Bool)
    (actor : PenaltyActor) : Prop :=
  match actor with
  | .territorialUrbanManagementAtCountyOrAbove => otherDepartmentDesignated = false
  | .expresslyDesignatedOtherDepartment => otherDepartmentDesignated = true
  | .townshipOrSubdistrict => lawfulGrassrootsExercise = true

theorem localPenaltyAuthority_iff_prescribedActors (lawfulGrassrootsExercise : Bool)
    (actor : PenaltyActor) :
    penaltyAuthority false lawfulGrassrootsExercise actor ↔
      actor = .territorialUrbanManagementAtCountyOrAbove ∨
        (actor = .townshipOrSubdistrict ∧ lawfulGrassrootsExercise = true) := by
  cases actor <;> simp [penaltyAuthority]

example : penaltyAuthority true false .expresslyDesignatedOtherDepartment := by
  unfold penaltyAuthority
  decide
example : ¬ penaltyAuthority true false .territorialUrbanManagementAtCountyOrAbove := by
  unfold penaltyAuthority
  decide
example : ¬ penaltyAuthority false false .townshipOrSubdistrict := by
  unfold penaltyAuthority
  decide

end LocalLaw.«河北省».«石家庄市».«石家庄市城市市容和环境卫生管理条例»


/- 《石家庄市城市市容和环境卫生管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2021-04-07，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市城市市容和环境卫生管理条例».Extra12

/- 原文
第十二条　城市市容和环境卫生责任区的责任要求:
保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为;
保持环境卫生整洁，无暴露垃圾、粪便、污水，无污迹，无渣土，按照规定扫雪铲冰;
保持环境卫生设施的整洁、完好；
建筑物退让道路红线范围内的路面无坑洼、破损。
-/

/- 责任区的市容卫生要求。责任区应保持市容环境整洁、设施整洁完好并确保建筑退让红线内路面完好 -/
def municipalSanitationZoneDuties (designatedResponsibilityArea orderlyAppearance cleanEnvironment maintainedSanitationFacilities soundSetbackPavement : Bool) : Bool :=
  designatedResponsibilityArea && orderlyAppearance && cleanEnvironment && maintainedSanitationFacilities && soundSetbackPavement

theorem municipalSanitationZoneDutiesBoundary :
    municipalSanitationZoneDuties true true true true true = true ∧ municipalSanitationZoneDuties true true true true false = false := by decide

example : municipalSanitationZoneDuties true true true true true = true := by decide
example : municipalSanitationZoneDuties true true true true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市城市市容和环境卫生管理条例».Extra12
