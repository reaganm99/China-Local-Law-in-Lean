import Std

/- 《德阳市社区治理条例》
德阳市人民代表大会常务委员会 · 索引公布日 2025-10-21，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24a6af02564d
-/

namespace LocalLaw.«四川省».«德阳市».«德阳市社区治理条例»

/- 原文
第十四条　市、县（市、区）人民政府应当推进社会治安综合治理中心规范化建设，完善社会治安风险防控体系，推动治安防控力量下沉，建设平安和谐社区。
发挥社区工作者、人民调解员和志愿者作用，引入社会工作者、法律工作者和心理咨询师等专业力量，预防和化解家庭、邻里、物业等矛盾纠纷。
依托12345政务服务便民热线，完善民生呼叫响应机制，推进居民合理诉求和社区治理共性问题及时有效解决。
-/

/- 依托12345热线的民生呼叫响应。依托12345政务服务便民热线完善民生呼叫响应机制，推进居民合理诉求和社区治理共性问题及时有效解决。 -/
def hotlineResolutionTarget (via12345 reasonableResidentRequest sharedGovernanceProblem : Bool) : Bool :=
  via12345 && (reasonableResidentRequest || sharedGovernanceProblem)

theorem hotlineResolutionTarget_iff (via12345 reasonableResidentRequest sharedGovernanceProblem : Bool) :
    hotlineResolutionTarget via12345 reasonableResidentRequest sharedGovernanceProblem = true ↔ via12345 = true ∧ (reasonableResidentRequest = true ∨ sharedGovernanceProblem = true) := by
  simp [hotlineResolutionTarget, Bool.and_eq_true, Bool.or_eq_true]

example : hotlineResolutionTarget true true true = true := by decide
example : hotlineResolutionTarget false true true = false := by decide

end LocalLaw.«四川省».«德阳市».«德阳市社区治理条例»
