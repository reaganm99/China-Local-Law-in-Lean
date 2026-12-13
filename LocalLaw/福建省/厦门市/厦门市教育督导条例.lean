import Std

/- 《厦门市教育督导条例》
厦门市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f44e313465
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市教育督导条例»

/- 原文
第四条　教育督导范围是中等及中等以下教育。
-/

/- 教育督导层级。督导范围包括中等教育及以下教育 -/
inductive EducationLevel where
  | belowSecondary
  | secondary
  | aboveSecondary

def educationInspectionCovers : EducationLevel → Bool
  | .belowSecondary | .secondary => true
  | .aboveSecondary => false

theorem secondaryEducationIsCovered : educationInspectionCovers .secondary = true := rfl

example : educationInspectionCovers .belowSecondary = true := rfl
example : educationInspectionCovers .aboveSecondary = false := rfl

/- 原文
第十一条　教育督导分综合督导、专项督导和随机督导。
综合督导是指教育督导机构对被督导单位的教育工作情况进行全面督导、评估。
专项督导是指教育督导机构对被督导单位的教育工作进行的单项或者多项督导检查。
随机督导是指教育督导机构不定期到一个地区、一个部门或者一所学校进行的随机检查和调查研究活动。
-/

/- 教育督导分类。督导机构实施全面督导评估、单项或多项督导检查，以及对地区、部门或学校不定期进行的随机检查和调查研究 -/
inductive RandomInspectionTarget where
  | region
  | department
  | school
  | other
  deriving DecidableEq

inductive EducationInspection where
  | comprehensive (allWork supervision evaluation : Bool)
  | special (items : Nat) (supervision check : Bool)
  | random (target : RandomInspectionTarget) (unscheduled randomCheck research : Bool)

def qualifiesAsEducationInspection (agency : Bool) (activity : EducationInspection) : Bool :=
  agency && (match activity with
    | .comprehensive allWork supervision evaluation => allWork && supervision && evaluation
    | .special items supervision check => decide (0 < items) && supervision && check
    | .random target unscheduled randomCheck research =>
        decide (target ≠ .other) && unscheduled && randomCheck && research)

theorem randomSchoolInspectionQualifies :
    qualifiesAsEducationInspection true (.random .school true true true) = true := rfl

example : qualifiesAsEducationInspection true (.special 2 true true) = true := rfl
example : qualifiesAsEducationInspection true (.special 0 true true) = false := rfl
example : qualifiesAsEducationInspection true (.comprehensive true true true) = true := rfl
example : qualifiesAsEducationInspection true (.random .region false true true) = false := rfl

/- 原文
第十五条　督学应当持督学证执行公务，在督导活动中应当做到客观公正，廉洁自律，并为被督导单位提供指导、服务和帮助。
-/

/- 督学履职要求。履职须持督学证，督导活动中应客观公正、廉洁自律，并提供指导、服务和帮助 -/
def inspectorDuties (certificate objective impartial clean disciplined guidance service help : Bool) :
    Bool :=
  certificate && objective && impartial && clean && disciplined && guidance && service && help

theorem certificateIsRequired (objective impartial clean disciplined guidance service help : Bool) :
    inspectorDuties false objective impartial clean disciplined guidance service help = false := rfl

example : inspectorDuties true true true true true true true true = true := rfl
example : inspectorDuties true true true true true true false true = false := rfl

end LocalLaw.«福建省».«厦门市».«厦门市教育督导条例»
