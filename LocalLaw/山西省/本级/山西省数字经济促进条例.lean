import Std

/- 《山西省数字经济促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2022-12-09，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
-/

namespace LocalLaw.«山西省».«本级».«山西省数字经济促进条例»

/- 原文
第四十条　省人民政府及政务信息管理部门应当统筹推进全省一体化在线政务服务平台等建设，推动"一网通办"政务服务、"一网协同"政府运行、"一网统管"省域治理。
鼓励和支持推进"多卡合一"、"多码合一"基本公共服务数字化应用，建立多元参与、功能完备的数字化生活网络。
-/

/- 省级一体化在线政务服务。对省人民政府及政务信息管理部门，检查平台建设和三项推进事项 -/
def onlineGovernanceComplete (platform services operations governance : Bool) : Bool :=
  platform && services && operations && governance

theorem onlineGovernanceRequiresAllThree (platform services operations governance : Bool)
    (h : onlineGovernanceComplete platform services operations governance = true) :
    services = true ∧ operations = true ∧ governance = true := by
  cases platform <;> cases services <;> cases operations <;> cases governance <;>
    simp_all [onlineGovernanceComplete]

example : onlineGovernanceComplete true true true true = true := by decide
example : onlineGovernanceComplete true true true false = false := by decide

/- 原文
第四十七条　数据资源开发利用应当遵守法律、法规，尊重社会公德和伦理，遵守商业道德和职业道德，诚实守信，履行数据安全保护义务，承担社会责任，不得危害国家安全、公共利益，不得损害个人、组织的合法权益。
-/

/- 数据资源开发利用的权益保护。仅检查公共利益及个人、组织合法权益受到侵害的情形 -/
def dataUsePassesRightsCheck (publicHarm individualHarm organizationHarm : Bool) : Bool :=
  !publicHarm && !individualHarm && !organizationHarm

theorem individualHarmFailsRightsCheck (publicHarm organizationHarm : Bool) :
    dataUsePassesRightsCheck publicHarm true organizationHarm = false := by
  simp [dataUsePassesRightsCheck]

example : dataUsePassesRightsCheck false false false = true := by decide
example : dataUsePassesRightsCheck false false true = false := by decide

end LocalLaw.«山西省».«本级».«山西省数字经济促进条例»
