import Std

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612807eb3249ce
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国民族区域自治法》办法»

/- 原文
第十二条　自治县依法享受下列税收优惠：
（一）除国家禁止和限制的行业外，经省人民政府批准，减征或者免征属于地方分享部分的企业所得税；
（二）兴修农田水利设施，免征耕地占用税；
（三）用于农业生产的种植、养殖占地，免征土地使用税；
（四）因实施城市转型规划、安排国家建设项目需要搬迁转让原房地产的，免征土地增值税。
-/

/- 第十二条第一项。将自治县企业所得税地方分享部分的减征或免征建模为受省政府批准并排除国家禁止和限制行业的条件命题。 -/
def localIncomeTaxRelief (autonomousCounty localShare provincialApproval prohibited restricted : Bool) : Bool :=
  autonomousCounty && localShare && provincialApproval && !prohibited && !restricted

theorem approval_required_for_local_income_tax_relief
    (autonomousCounty localShare prohibited restricted : Bool) :
    localIncomeTaxRelief autonomousCounty localShare false prohibited restricted = false := by
  simp [localIncomeTaxRelief]

example : localIncomeTaxRelief true true true false false = true := by decide
example : localIncomeTaxRelief true true true false true = false := by decide

/- 原文
第二十八条　省、市的财政、卫生部门应当逐步加大对自治县公共卫生体系建设的资金投入和技术支持，帮助自治县健全城镇和农村卫生服务体系，完善医疗救助和新型农村合作医疗制度，预防和控制重大传染病和地方病，引导少数民族实行计划生育和优生优育。
保护、扶持和发展蒙医药等民族医药事业，培养少数民族医药专门人才。
-/

/- 第二十八条第一款资金投入部分。将省、市财政和卫生部门对自治县公共卫生体系建设逐步加大资金投入的职责按层级、部门和事项限定。 -/
inductive InvestmentLevel where
  | province | city | county
  deriving DecidableEq

inductive InvestmentDepartment where
  | finance | health | other
  deriving DecidableEq

def increasedFundingDuty (level : InvestmentLevel) (department : InvestmentDepartment)
    (forAutonomousCounty publicHealthSystemConstruction : Bool) : Bool :=
  (decide (level = .province) || decide (level = .city)) &&
  (decide (department = .finance) || decide (department = .health)) &&
  forAutonomousCounty && publicHealthSystemConstruction

theorem county_level_outside_investment_scope
    (department : InvestmentDepartment) (countyProject systemProject : Bool) :
    increasedFundingDuty .county department countyProject systemProject = false := by
  rfl

example : increasedFundingDuty .city .finance true true = true := by decide
example : increasedFundingDuty .province .health false true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国民族区域自治法》办法»
