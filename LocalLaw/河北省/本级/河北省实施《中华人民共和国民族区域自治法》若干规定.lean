import Std

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612877441d3535
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国民族区域自治法》若干规定»

/- 原文
第七条　上级人民政府及其有关部门在职责范围内比照国家西部大开发的有关政策对自治县予以扶持。优先发展当地特色产业，并在项目立项、配套资金和技术服务等方面给予支持。
-/

/- 职责范围内的发展扶持。上级政府及其有关部门在职责范围内，应比照西部大开发政策扶持自治县，优先发展当地特色产业并支持项目立项、配套资金和技术服务。 -/
def developmentSupport (withinRemit followsWesternPolicy prioritizesLocalIndustry
    projectSupport fundingSupport technologySupport : Bool) : Bool :=
  !withinRemit || (followsWesternPolicy && prioritizesLocalIndustry &&
    projectSupport && fundingSupport && technologySupport)

theorem omittingSupportWithinRemitFails
    (policy priority project funding technology : Bool)
    (missing : policy = false ∨ priority = false ∨ project = false ∨
      funding = false ∨ technology = false) :
    developmentSupport true policy priority project funding technology = false := by
  rcases missing with h | h | h | h | h <;> simp [developmentSupport, h]

example : developmentSupport true true true true true true = true := by decide
example : developmentSupport true true true true false true = false := by decide

/- 原文
第十六条　在自治县征收的建设项目的耕地开垦费，应当优先安排用于自治县的土地开发整理项目；在自治县征收的新增建设用地有偿使用费，除上缴中央财政部分外返还自治县，专项用于基本农田的建设和保护、土地整理、耕地开发等支出。
上级人民政府及其有关部门在制定和修改土地利用总体规划时，应当对分配给自治县的建设用地指标给予照顾。
-/

/- 建设用地两类费用的用途约束。耕地开垦费优先安排给自治县土地开发整理项目；新增建设用地有偿使用费扣除上缴中央财政部分后，应返还自治县并专项用于本条所列土地用途。 -/
def landFeeAllocation (reclamationPriority : Bool) (nonCentralShare returned : Nat)
    (dedicatedLandUse : Bool) : Prop :=
  reclamationPriority = true ∧ returned = nonCentralShare ∧ dedicatedLandUse = true

theorem landFeeReturnShortfallFails
    {priority dedicated : Bool} {nonCentralShare returned : Nat}
    (shortfall : returned < nonCentralShare) :
    ¬ landFeeAllocation priority nonCentralShare returned dedicated := by
  intro compliant
  exact (Nat.ne_of_lt shortfall) compliant.2.1

example : landFeeAllocation true 100 100 true := by unfold landFeeAllocation; decide
example : ¬ landFeeAllocation true 100 80 true := by unfold landFeeAllocation; decide
example : ¬ landFeeAllocation true 100 100 false := by unfold landFeeAllocation; decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国民族区域自治法》若干规定»
