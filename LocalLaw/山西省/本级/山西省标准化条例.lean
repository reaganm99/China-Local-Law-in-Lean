import Std

/- 《山西省标准化条例》
山西省人民代表大会常务委员会 · 索引公布日 2020-09-30，施行日 2020-12-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
-/

namespace LocalLaw.«山西省».«本级».«山西省标准化条例»

/- 原文
第七条　制定标准应当有利于科学合理利用资源，推广科学技术成果，增强产品的安全性、通用性、可替换性，提高经济效益、社会效益、生态效益，做到技术上先进、经济上合理。
-/

/- 制定标准的技术与经济要求。制定标准应当做到技术上先进、经济上合理 -/
def meetsTechnicalEconomicRequirements (technicallyAdvanced economicallyReasonable : Bool) : Bool :=
  technicallyAdvanced && economicallyReasonable

theorem technicalOrEconomicShortfall (advanced reasonable : Bool)
    (h : advanced = false ∨ reasonable = false) :
    meetsTechnicalEconomicRequirements advanced reasonable = false := by
  rcases h with h | h <;> simp [meetsTechnicalEconomicRequirements, h]

example : meetsTechnicalEconomicRequirements true true = true := by decide
example : meetsTechnicalEconomicRequirements true false = false := by decide

/- 原文
第十六条　企业可以根据生产经营活动的需要，自行制定或者与其他企业联合制定企业标准。
鼓励制定具有国内、国际先进水平的企业标准，引导企业将科技创新成果及时转化为企业标准。
实施企业标准"领跑者"制度，支持拥有自主创新技术、取得良好实施效益的先进企业标准成为本行业"领跑者"标准。
-/

/- 企业标准的领跑者支持。领跑者支持条款面向拥有自主创新技术、取得良好实施效益的先进企业标准 -/
def withinLeaderSupport (advanced independentlyInnovated goodImplementationResults : Bool) : Bool :=
  advanced && independentlyInnovated && goodImplementationResults

theorem leaderSupportRequiresAllFeatures (advanced innovative effective : Bool)
    (h : withinLeaderSupport advanced innovative effective = true) :
    advanced = true ∧ innovative = true ∧ effective = true := by
  simpa [withinLeaderSupport, Bool.and_eq_true, and_assoc] using h

example : withinLeaderSupport true true true = true := by decide
example : withinLeaderSupport true false true = false := by decide

end LocalLaw.«山西省».«本级».«山西省标准化条例»
