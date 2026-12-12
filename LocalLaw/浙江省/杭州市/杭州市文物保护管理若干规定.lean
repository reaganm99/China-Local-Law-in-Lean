import Std

/- 《杭州市文物保护管理若干规定》
杭州市人民代表大会常务委员会 · 索引公布日 2004-06-16
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市文物保护管理若干规定»

/- 原文
第五条　文物保护点公布后，文物行政管理部门应在三年内组织完成其保护价值的鉴定工作，根据鉴定结果报市、县（市）人民政府公布为文物保护单位，或由文物行政管理部门公布撤销。
-/

/- 鉴定期限。文物保护点公布后，在三年内组织完成保护价值鉴定，以经过的整年数及额外天数表示历时 -/
def assessmentTimely (wholeYears extraDays : Nat) : Prop :=
  wholeYears < 3 ∨ (wholeYears = 3 ∧ extraDays = 0)

theorem assessmentAfterThreeYearsLate (extraDays : Nat) (h : 0 < extraDays) :
    ¬ assessmentTimely 3 extraDays := by
  simp [assessmentTimely, Nat.ne_of_gt h]

example : assessmentTimely 3 0 := by simp [assessmentTimely]
example : ¬ assessmentTimely 4 0 := by simp [assessmentTimely]

/- 原文
第十条　对批准迁移或拆除的文物保护单位，拆迁单位应在文物行政管理部门做好文字记录、测绘、照片、录像等资料工作后，方可拆迁作业。迁移、拆除及测绘等有关费用由建设单位承担。拆除的原建筑材料由所在地文物行政管理部门监督处理。
文物保护单位内使用单位和住户的搬迁安置，参照有关房屋拆迁的法规办理。
-/

/- 已获批准的迁移或拆除作业。文物行政管理部门完成文字记录、测绘、照片及录像等资料工作是开工作业的先决条件 -/
def workPrerequisites (approved records survey photos video : Bool) : Bool :=
  approved && records && survey && photos && video

theorem missingVideoBlocksWork (records survey photos : Bool) :
    workPrerequisites true records survey photos false = false := by
  simp [workPrerequisites]

example : workPrerequisites true true true true true = true := by decide
example : workPrerequisites true false true true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市文物保护管理若干规定»
