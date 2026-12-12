import Std

/- 《广西壮族自治区司法鉴定管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-09-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区司法鉴定管理条例»

/- 原文
第十二条　公民具备下列条件之一的，可以申请《司法鉴定人执业证》：
(一)具有与所申请从事的司法鉴定业务相关的高级专业技术职称；
(二)具有与所申请从事的司法鉴定业务相关专业执业资格或者高等院校相关专业本科以上学历，从事相关工作五年以上；
(三)具有与所申请从事的司法鉴定业务相关工作十年以上经历，具有较强的专业技能。
申请从事的司法鉴定业务，相关行业对执业资格有特别规定的，还应当符合行业规定。
-/

/- 公民申请司法鉴定人执业证的条件。三种资格路径择一，存在行业特别规定时还须符合该规定；各资历输入均对应所申请业务。 -/
def article12Qualified (seniorTitle professionalQualification relevantDegree : Bool)
    (years : Nat) (strongSkills specialRequirement meetsSpecialRequirement : Bool) : Bool :=
  (seniorTitle ||
    ((professionalQualification || relevantDegree) && decide (5 ≤ years)) ||
    (decide (10 ≤ years) && strongSkills)) &&
  (!specialRequirement || meetsSpecialRequirement)

theorem special_requirement_is_mandatory (title qualification degree : Bool)
    (years : Nat) (skills : Bool) :
    article12Qualified title qualification degree years skills true false = false := by
  simp [article12Qualified]

example : article12Qualified false true false 5 false false false = true := by decide
example : article12Qualified false true false 4 true false false = false := by decide
example : article12Qualified false false false 10 true true true = true := by decide
example : article12Qualified true false false 0 false true false = false := by decide

/- 原文
第二十七条　司法鉴定的收费项目和标准，执行国家有关规定；国家没有规定标准的，执行本自治区规定。没有国家和自治区规定标准的，司法鉴定机构应当与委托人在签订司法鉴定委托书时协商一致。
本自治区司法鉴定业务的收费管理办法、收费项目和标准，由自治区人民政府价格主管部门会同同级司法行政部门制定。
司法鉴定机构应当在办公场所显著位置公示收费项目、收费标准、收费方式。
-/

/- 司法鉴定收费标准的适用顺位。先执行国家规定；没有国家规定标准时执行自治区标准；两者均无时，在签订委托书时协商一致。 -/
inductive Article27FeeBasis where
  | national | autonomousRegion | agreementAtSigning
  deriving DecidableEq

def article27FeeBasis (nationalStandard regionalStandard : Bool) : Article27FeeBasis :=
  if nationalStandard then .national
  else if regionalStandard then .autonomousRegion
  else .agreementAtSigning

theorem national_standard_takes_priority (regionalStandard : Bool) :
    article27FeeBasis true regionalStandard = .national := rfl

example : article27FeeBasis false true = .autonomousRegion := by decide
example : article27FeeBasis false false = .agreementAtSigning := by decide
example : article27FeeBasis true true ≠ .autonomousRegion := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区司法鉴定管理条例»
