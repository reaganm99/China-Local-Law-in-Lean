import Std

/- 按个别地方条款列明的前提核对。代表人数只指本次协商两方或本选区的代表，
   不作全体总人数推断。协商一方用 true、另一方用 false 区分。合同效力只核首席代表
   变动本身能否作为变更或解除的理由，其他独立事由另核。报告次数只计同一年度双方首席代表
   就该合同履行情况向指定大会作出的报告。选举事项限同一登记周期与对应地方的对象，
   资格限制、外部证明、实际行使能力和选举委员会确认须分别核实，不推断个人状况。 -/
namespace LocalLaw.Supplement

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第二十七条（节选）　协商会议由协商双方首席代表轮流主持，首次会议由提出协商要约一方的首席代表主持。
协商会议主持的次序
-/
-- 从首次会议开始按零基序号计算，主持者须是该方首席代表。
def nextChair_89b834292f78_27 (offerSide : Bool) (index : Nat) : Bool :=
  if index % 2 = 0 then offerSide else !offerSide
theorem rule_89b834292f78_27 (offer : Bool) : nextChair_89b834292f78_27 offer 0 = offer := by simp [nextChair_89b834292f78_27]
example : nextChair_89b834292f78_27 true 1 = false := by decide
example : nextChair_89b834292f78_27 false 1 = true := by decide
example : nextChair_89b834292f78_27 false 2 = false := by decide

end LocalLaw.Supplement
