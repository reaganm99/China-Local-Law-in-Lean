import Std

/- 《内蒙古自治区土壤污染防治条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区土壤污染防治条例»

/- 原文
第十三条　生产、使用、贮存、运输、回收、处置、排放有毒有害物质的单位和个人，应当采取有效措施，防止有毒有害物质渗漏、流失、扬散，避免土壤受到污染。
-/

/- 有毒有害物质相关活动的防污染措施。从事规定的有毒有害物质相关活动的单位或个人，应采取有效措施防止渗漏、流失和扬散。 -/
inductive Handling where
  | production | use | storage | transport | recovery | disposal | emission | other

def listedHandling : Handling → Bool
  | .other => false
  | _ => true

def satisfiesHandlingRule (activity : Handling) (hazardous leakControl lossControl dispersionControl : Bool) : Bool :=
  !(listedHandling activity && hazardous) || (leakControl && lossControl && dispersionControl)

theorem regulatedHandlingRequiresAllProtections (activity : Handling)
    (leakControl lossControl dispersionControl : Bool) (listed : listedHandling activity = true)
    (h : satisfiesHandlingRule activity true leakControl lossControl dispersionControl = true) :
    leakControl = true ∧ lossControl = true ∧ dispersionControl = true := by
  simp [satisfiesHandlingRule, listed, Bool.and_eq_true] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

example : satisfiesHandlingRule .storage true true true true = true := by decide
example : satisfiesHandlingRule .transport true true false true = false := by decide
example : satisfiesHandlingRule .other true false false false = true := by decide

/- 原文
第三十三条　对安全利用类和严格管控类农用地地块进行源头管控，阻断或者减少相关污染物和其他有毒有害物质进入地块。
对安全利用类农用地地块以及周边地区采取环境准入限制，严格控制新建、改建、扩建可能造成农用地土壤污染的项目，国家规定的重点区域重点行业排放重金属污染物的建设项目全面执行重金属重点污染物特别排放限值；已经建成的，应当督促责任人采用新技术、新工艺，减少对农用地土壤的污染。
-/

/- 不同管控类别的农用地地块。安全利用类和严格管控类均实施源头管控，条文另对安全利用类地块及周边地区规定环境准入限制。 -/
inductive ParcelClass where
  | safeUse | strictControl | other

def requiresSourceControl : ParcelClass → Bool
  | .safeUse | .strictControl => true
  | .other => false

def requiresAdmissionRestriction : ParcelClass → Bool
  | .safeUse => true
  | _ => false

theorem admissionRestrictionImpliesSourceControl (category : ParcelClass)
    (h : requiresAdmissionRestriction category = true) :
    requiresSourceControl category = true := by
  cases category <;> simp_all [requiresAdmissionRestriction, requiresSourceControl]

example : requiresAdmissionRestriction .safeUse = true := by decide
example : requiresSourceControl .strictControl = true := by decide
example : requiresAdmissionRestriction .strictControl = false := by decide
example : requiresSourceControl .other = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区土壤污染防治条例»
