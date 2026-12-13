import Std

/- 按个别地方条款列明的前提核对。代表人数只指本次协商两方或本选区的代表，
   不作全体总人数推断。协商一方用 true、另一方用 false 区分。合同效力只核首席代表
   变动本身能否作为变更或解除的理由，其他独立事由另核。报告次数只计同一年度双方首席代表
   就该合同履行情况向指定大会作出的报告。选举事项限同一登记周期与对应地方的对象，
   资格限制、外部证明、实际行使能力和选举委员会确认须分别核实，不推断个人状况。 -/
namespace LocalLaw.Supplement

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第二十七条（节选）　根据医疗机构证明，经选举委员会确认不能行使选举权利的精神病患者及智障人员等不列入选民名单。
选民名单调整的依据和确认
-/
def notListed_b609e7393bec_27 (covered unable confirmed evidence : Bool) : Bool :=
  covered && unable && confirmed && evidence
theorem rule_b609e7393bec_27 (c u : Bool) : notListed_b609e7393bec_27 c u false true = false := by simp [notListed_b609e7393bec_27]
example : notListed_b609e7393bec_27 true true true true = true := by decide
example : notListed_b609e7393bec_27 true false true true = false := by decide
example : notListed_b609e7393bec_27 true true false true = false := by decide
example : notListed_b609e7393bec_27 true true true false = false := by decide

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第二十八条（节选）　对死亡和依照法律被剥夺政治权利的人，从选民名单上除名。
选民名单调整的依据和确认
-/
def removeFromList_b609e7393bec_28 (listed deathConfirmed lawfullyDeprived : Bool) : Bool :=
  listed && (deathConfirmed || lawfullyDeprived)
theorem rule_b609e7393bec_28 (d p : Bool) : removeFromList_b609e7393bec_28 false d p = false := rfl
example : removeFromList_b609e7393bec_28 true true false = true := by decide
example : removeFromList_b609e7393bec_28 true false true = true := by decide
example : removeFromList_b609e7393bec_28 true false false = false := by decide

end LocalLaw.Supplement
