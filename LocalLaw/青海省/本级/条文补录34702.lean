import Std

/- 按个别地方条款列明的前提核对。代表人数只指本次协商两方或本选区的代表，
   不作全体总人数推断。协商一方用 true、另一方用 false 区分。合同效力只核首席代表
   变动本身能否作为变更或解除的理由，其他独立事由另核。报告次数只计同一年度双方首席代表
   就该合同履行情况向指定大会作出的报告。选举事项限同一登记周期与对应地方的对象，
   资格限制、外部证明、实际行使能力和选举委员会确认须分别核实，不推断个人状况。 -/
namespace LocalLaw.Supplement

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第二十九条（节选）　精神病患者不能行使选举权的，经选举委员会确认，不列入选民名单。
选民名单调整的依据和确认
-/
def notListed_3f133be2ef77_29 (covered unable confirmed : Bool) : Bool :=
  covered && unable && confirmed
theorem rule_3f133be2ef77_29 (c u : Bool) : notListed_3f133be2ef77_29 c u false = false := by simp [notListed_3f133be2ef77_29]
example : notListed_3f133be2ef77_29 true true true = true := by decide
example : notListed_3f133be2ef77_29 true false true = false := by decide
example : notListed_3f133be2ef77_29 true true false = false := by decide

end LocalLaw.Supplement
