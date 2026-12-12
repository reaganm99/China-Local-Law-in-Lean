import Std

/- 《宁波市科技创新条例》
宁波市人民代表大会 · 索引公布日 2025-04-14，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市科技创新条例»

/- 原文
第三十九条　鼓励企业采取股权、期权、分红等方式，激励科学技术人员和经营管理人员开展科技创新活动；对在科技成果研发、转化中作出贡献的人员，企业可以按照约定给予科技成果入股后的股权、期权和分红激励。
支持高等学校、科研机构、企业建立和完善职务科技成果资产单列管理制度。成果完成单位可以对利用财政性资金和本单位资金形成的职务科技成果，赋予成果完成人、团队一定比例的科技成果所有权或者长期使用权。
-/

/- 职务科技成果权利赋予。第二款规定成果完成单位可以对利用财政性资金和本单位资金形成的职务科技成果，向成果完成人或团队赋予一定比例的所有权或者长期使用权。 -/
def article39GrantRoute (dutyResult fiscalFunding unitFunding isCompletionUnit isCompleterOrTeam : Bool) : Bool :=
  dutyResult && fiscalFunding && unitFunding && isCompletionUnit && isCompleterOrTeam

theorem article39_requires_unit_funding (dutyResult fiscalFunding isCompletionUnit isCompleterOrTeam : Bool)
    (h : article39GrantRoute dutyResult fiscalFunding false isCompletionUnit isCompleterOrTeam = true) : False := by
  simp [article39GrantRoute] at h

example : article39GrantRoute true true true true true = true := by decide
example : article39GrantRoute true true false true true = false := by decide
example : article39GrantRoute true true true true false = false := by decide

/- 原文
第四十八条　本市建立政府投入为引导、企业投入为主体、社会资本广泛参与的多层次、多元化科技投入体系，逐步提高全社会科学技术研究开发经费占地区生产总值的比重。
市和区（县、市）人民政府财政性科学技术资金投入的增长幅度应当高于同级财政经常性收入的增长幅度。财政性科学技术资金投入用途按照国家和省、市相关规定执行。
-/

/- 同级科技资金投入增长幅度。第二款要求财政性科学技术资金投入的增长幅度严格高于同级财政经常性收入的增长幅度。以相同单位的有符号整数示例表示增长幅度。 -/
def article48GrowthRequirement (scienceFundingGrowth recurringRevenueGrowth : Int) : Prop :=
  recurringRevenueGrowth < scienceFundingGrowth

theorem article48_equal_growth_fails (growth : Int) : ¬ article48GrowthRequirement growth growth := by
  exact Int.lt_irrefl growth

example : article48GrowthRequirement 7 5 := by
  unfold article48GrowthRequirement
  decide
example : ¬ article48GrowthRequirement 5 5 := by
  unfold article48GrowthRequirement
  decide
example : ¬ article48GrowthRequirement 4 5 := by
  unfold article48GrowthRequirement
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市科技创新条例»
