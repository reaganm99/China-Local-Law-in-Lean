import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第三条（节选）　本条例所称工资集体协商，是指职工方与企业方依法就企业内部工资分配制度、工资分配形式、工资收入水平、工资支付办法等劳动报酬事项进行平等协商、签订工资集体合同的行为。
工资协商与集体合同的适用分支
-/
-- 核对双方、范围内的报酬议题、按原文要求的协商和指定合同的签订。明示协商一致时另核该前提。
def wageNegotiation_4b1ba96c0783_3 (employeeSide enterpriseSide wages lawfulDiscussion signed : Bool) : Bool :=
  employeeSide && enterpriseSide && wages && lawfulDiscussion && signed
theorem rule_4b1ba96c0783_3 : wageNegotiation_4b1ba96c0783_3 true true true true true = true ∧ wageNegotiation_4b1ba96c0783_3 true true true true false = false := by decide
example : wageNegotiation_4b1ba96c0783_3 true true true true true = true := by decide
example : wageNegotiation_4b1ba96c0783_3 true true true true false = false := by decide
example : wageNegotiation_4b1ba96c0783_3 false true true true true = false := by decide

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第三条（节选）　集体合同是企业职工一方与企业就劳动报酬、工作时间、休息休假、劳动安全卫生、保险福利等事项通过平等协商订立的书面协议。
工资协商与集体合同的适用分支
-/
-- 核对签约双方、议题、平等协商和书面形式。
def collectiveAgreement_6b718a41a3f5_3 (employeeSide enterpriseSide coveredIssue equalNegotiation written : Bool) : Bool :=
  employeeSide && enterpriseSide && coveredIssue && equalNegotiation && written
theorem rule_6b718a41a3f5_3 : collectiveAgreement_6b718a41a3f5_3 true true true true true = true ∧ collectiveAgreement_6b718a41a3f5_3 true true true true false = false := by decide
example : collectiveAgreement_6b718a41a3f5_3 true true true true true = true := by decide
example : collectiveAgreement_6b718a41a3f5_3 true true true true false = false := by decide
example : collectiveAgreement_6b718a41a3f5_3 true true true false true = false := by decide

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第二十条（节选）　集体合同有效期内企业法定代表人或者双方协商代表的变更，不影响集体合同的效力。
工资协商与集体合同的适用分支
-/
-- 核实合同有效期间发生原文列举的变更且未仅以此改变合同效力。
def contractContinuity_6b718a41a3f5_20 (effective coveredChange changedSolelyForThatReason : Bool) : Bool :=
  effective && coveredChange && !changedSolelyForThatReason
theorem rule_6b718a41a3f5_20 : contractContinuity_6b718a41a3f5_20 true true false = true ∧ contractContinuity_6b718a41a3f5_20 true true true = false := by decide
example : contractContinuity_6b718a41a3f5_20 true true false = true := by decide
example : contractContinuity_6b718a41a3f5_20 true true true = false := by decide
example : contractContinuity_6b718a41a3f5_20 false true false = false := by decide

end LocalLaw.Supplement
