import Std

/- 《梅州市优化营商环境条例》
梅州市人民代表大会常务委员会 · 索引公布日 2025-01-23，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市优化营商环境条例»

/- 原文
第一条　为了持续优化营商环境，保护经营主体合法权益，激发经营主体活力，推动经济高质量发展，根据《优化营商环境条例》等法律、法规，以经营主体需求为导向，结合实际制定本条例。
-/

/- 制定目的。立法目的包括保护经营主体合法权益及激发经营主体活力。 -/
def includesBusinessProtectionAndVitality (protectsRights encouragesVitality : Bool) : Bool :=
  protectsRights && encouragesVitality

theorem includesBusinessProtectionAndVitality_when_both_goals_present :
    includesBusinessProtectionAndVitality true true = true := by decide

example : includesBusinessProtectionAndVitality true true = true := by decide
example : includesBusinessProtectionAndVitality true false = false := by decide

/- 原文
第八条　市、县级人民政府及其有关部门应当压缩政务服务事项的办理时限，承诺的办理时限一般要比规定时限缩短百分之五十以上，能即时办理的事项应当第一时间办理，办理时限应当向社会公开。
无法按照第一款规定压缩办理时限的，应当由政务服务事项承办部门依法说明理由，由市、县级人民政府编制并公布不压缩办事时限事项清单。
-/

/- 一般承诺时限。以同一时间单位的自然数表示时限，承诺办理时限一般至多为规定时限的一半。 -/
def meetsOrdinaryReduction (prescribed promised : Nat) : Bool :=
  decide (2 * promised ≤ prescribed)

theorem five_days_halves_ten : meetsOrdinaryReduction 10 5 = true := by decide

example : meetsOrdinaryReduction 9 4 = true := by decide
example : meetsOrdinaryReduction 9 5 = false := by decide

/- 原文
第十九条　市、县级人民政府及其有关部门应当完善创新创业激励政策，支持建设重点实验室等科技创新平台，鼓励创办科技企业孵化器、众创空间和科技金融服务等机构，为初创期科技企业和科技成果转化项目提供孵化场地、创业辅导、投融资对接、技术对接、研究开发与管理咨询等服务。
-/

/- 创新创业扶持。市、县级政府及其有关部门应完善创新创业激励政策并支持建设科技创新平台。 -/
def providesPolicyAndPlatformSupport (improvesIncentives supportsPlatforms : Bool) : Bool :=
  improvesIncentives && supportsPlatforms

theorem providesPolicyAndPlatformSupport_when_both_duties_met :
    providesPolicyAndPlatformSupport true true = true := by decide

example : providesPolicyAndPlatformSupport true true = true := by decide
example : providesPolicyAndPlatformSupport true false = false := by decide

end LocalLaw.«广东省».«梅州市».«梅州市优化营商环境条例»
