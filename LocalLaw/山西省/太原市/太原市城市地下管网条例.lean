import Std

/- 《太原市城市地下管网条例》
太原市人民代表大会常务委员会 · 施行日 2016-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
-/

namespace LocalLaw.«山西省».«太原市».«太原市城市地下管网条例»

/- 原文
第二十三条　新建、改建、扩建道路需要迁移、改建地下管线的，道路建设单位应当通知有关地下管线产权单位或者管理单位，告知迁移或者改建的设计要求，由地下管线产权单位或者管理单位负责迁移或者改建，并与道路工程同步施工建设。迁移或者改建地下管线所需费用由道路建设单位给予补偿。
新建、改建、扩建道路施工过程中，因场地条件或者地下空间占用等原因，需要变动地下管线平面位置、标高和规格的，应当按照原审批程序办理变更手续后，方可组织施工。
-/

/- 道路工程迁改补偿。抽取道路新建、改建或扩建时确需迁改的补偿责任 -/
inductive RoadProjectKind where
  | newConstruction | reconstruction | expansion | other

def owesRelocationCompensation : RoadProjectKind → Bool → Bool
  | .newConstruction, needsRelocation
  | .reconstruction, needsRelocation
  | .expansion, needsRelocation => needsRelocation
  | .other, _ => false

theorem roadProjectOwesRelocationCompensation (kind : RoadProjectKind)
    (covered : kind ≠ .other) :
    owesRelocationCompensation kind true = true := by
  cases kind <;> simp_all [owesRelocationCompensation]

example : owesRelocationCompensation .expansion true = true := by decide
example : owesRelocationCompensation .expansion false = false := by decide
example : owesRelocationCompensation .other true = false := by decide

/- 原文
第五十五条　地下管网建设单位、产权单位或者管理单位向市城乡建设档案管理机构移交的工程档案应当真实、准确、完整。
-/

/- 移交工程档案的质量。以真实、准确及完整三项条件判断移交的工程档案是否符合本条 -/
def compliantArchive (authentic accurate complete : Bool) : Bool :=
  authentic && accurate && complete

theorem incompleteArchiveFails (authentic accurate : Bool) :
    compliantArchive authentic accurate false = false := by
  simp [compliantArchive]

example : compliantArchive true true true = true := by decide
example : compliantArchive true true false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市城市地下管网条例»
