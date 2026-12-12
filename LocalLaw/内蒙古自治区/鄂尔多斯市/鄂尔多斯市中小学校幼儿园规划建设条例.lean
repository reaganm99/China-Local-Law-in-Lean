import Std

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2025-10-14，施行日 2025-10-14
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市中小学校幼儿园规划建设条例»

/- 原文
第十二条　对规划预留的中小学校、幼儿园建设用地，任何组织和个人不得擅自变更用地性质或者改变用途。
因国家重点工程建设、公共利益等原因确需调整建设用地性质或者用途的，应当征求教育主管部门同意，并按照不少于原规划中小学校、幼儿园建设用地有效面积的土地予以置换。置换的中小学校、幼儿园建设用地应当符合国家和自治区的相关规定。
-/

/- 预留建设用地调整。确需因公共利益等原因调整的，须取得教育主管部门同意，并以符合相关规定且有效面积不少于原规划面积的土地置换 -/
def article12AdjustmentConditions
    (necessaryForPublicReasons educationConsent replacementMeetsRules : Bool)
    (originalEffectiveArea replacementEffectiveArea : Nat) : Bool :=
  necessaryForPublicReasons && educationConsent && replacementMeetsRules &&
    decide (originalEffectiveArea ≤ replacementEffectiveArea)

theorem article12_insufficientReplacementArea
    (needed consent meetsRules : Bool) (original replacement : Nat)
    (h : replacement < original) :
    article12AdjustmentConditions needed consent meetsRules original replacement = false := by
  have hArea : ¬ original ≤ replacement := Nat.not_le_of_gt h
  simp [article12AdjustmentConditions, hArea]

example : article12AdjustmentConditions true true true 100 100 = true := by decide
example : article12AdjustmentConditions true false true 100 110 = false := by decide
example : article12AdjustmentConditions true true true 100 99 = false := by decide

/- 原文
第二十一条　新建居民住宅区规划建设的中小学校、幼儿园应当与居民住宅区同步规划、同步设计、同步建设、同步验收、同步交付使用。
分期开发建设的居民住宅区规划建设的中小学校、幼儿园应当与首期开发建设的居民住宅区同步规划、同步设计、同步建设、同步验收、同步交付使用。
-/

/- 新建居民住宅区配套学校和幼儿园建设。规划、设计、建设、验收和交付使用五个环节均须同步，分期开发以首期为准 -/
structure Article21Stages where
  planning : Bool
  design : Bool
  construction : Bool
  acceptance : Bool
  delivery : Bool

def article21AllStagesSynchronous (stages : Article21Stages) : Bool :=
  stages.planning && stages.design && stages.construction && stages.acceptance && stages.delivery

def article21Synchronous (phased : Bool) (whole firstPhase : Article21Stages) : Bool :=
  article21AllStagesSynchronous (if phased then firstPhase else whole)

theorem article21_phasedUsesFirstPhase (whole firstPhase : Article21Stages) :
    article21Synchronous true whole firstPhase = article21AllStagesSynchronous firstPhase := by
  rfl

example : article21Synchronous true ⟨true, true, true, true, false⟩
    ⟨true, true, true, true, true⟩ = true := by decide
example : article21Synchronous true ⟨true, true, true, true, true⟩
    ⟨true, true, true, true, false⟩ = false := by decide

/- 原文
第二十五条　配套建设的中小学校竣工备案后，合同约定移交教育主管部门管理使用的，应当及时移交。
配套建设的幼儿园竣工备案后，应当及时移交教育主管部门管理使用。
-/

/- 配套学校和幼儿园竣工备案后的移交。幼儿园备案后须及时移交教育主管部门，学校备案后有合同约定移交时须及时移交 -/
inductive Article25Facility where
  | school
  | kindergarten

def article25TransferRequired (facility : Article25Facility)
    (completionFiled contractRequiresTransfer : Bool) : Bool :=
  completionFiled && (match facility with
    | .school => contractRequiresTransfer
    | .kindergarten => true)

theorem article25_filedKindergartenRequiresTransfer (contractRequiresTransfer : Bool) :
    article25TransferRequired .kindergarten true contractRequiresTransfer = true := by
  rfl

example : article25TransferRequired .school true true = true := by decide
example : article25TransferRequired .school true false = false := by decide
example : article25TransferRequired .kindergarten false true = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市中小学校幼儿园规划建设条例»
