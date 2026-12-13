import Std

/- 《河北省民营经济促进条例》
河北省人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
-/

namespace LocalLaw.«河北省».«本级».«河北省民营经济促进条例»

/- 原文
第二十一条　县级以上人民政府应当发挥政府投资基金的引导作用，合理确定存续期，发挥基金跨周期和逆周期调节作用，在需要长期布局的领域，可以采取接续投资方式。支持政府投资基金投资民营企业，鼓励投向种子期、初创期科技型民营企业。建立健全容错机制，完善免责认定标准和流程。
鼓励行业骨干企业、科研院所、创新创业平台机构等参与创业投资，培育市场化、规范化创业投资机构，引导投向原创性引领性科技创新项目。
-/

/- 政府投资基金的接续投资方式。在需要长期布局的领域，政府投资基金可以采取接续投资方式。 -/
def followOnInvestmentCovered (governmentInvestmentFund longTermDeployment : Bool) :
    Bool :=
  governmentInvestmentFund && longTermDeployment

theorem long_term_field_permits_follow_on_investment :
    followOnInvestmentCovered true true = true := by decide

example : followOnInvestmentCovered true true = true := by decide
example : followOnInvestmentCovered true false = false := by decide
example : followOnInvestmentCovered false true = false := by decide

/- 原文
第四十四条　各级人民政府及有关部门应当按照鼓励创新的原则，对新技术、新产业、新业态、新模式等实行包容审慎监管，针对其性质、特点分类制定和实行相应的监管规则和标准，留足发展空间，同时确保质量和安全，不得简单化予以禁止或者不予监管。
-/

/- 新兴领域包容审慎监管的两类禁止做法。针对新技术、新产业、新业态、新模式等实行包容审慎监管，不得简单化予以禁止，也不得不予监管。 -/
def prohibitedRegulatoryApproach
    (coveredEmergingSector simplisticBan noOversight : Bool) : Bool :=
  coveredEmergingSector && (simplisticBan || noOversight)

theorem no_oversight_is_prohibited_in_covered_sector (simplisticBan : Bool) :
    prohibitedRegulatoryApproach true simplisticBan true = true := by
  simp [prohibitedRegulatoryApproach]

example : prohibitedRegulatoryApproach true true false = true := by decide
example : prohibitedRegulatoryApproach true false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省民营经济促进条例»
