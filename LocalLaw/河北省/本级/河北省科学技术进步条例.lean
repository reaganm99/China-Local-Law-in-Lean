import Std

/- 《河北省科学技术进步条例》
河北省人民代表大会常务委员会 · 索引公布日 2020-06-02，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
-/

namespace LocalLaw.«河北省».«本级».«河北省科学技术进步条例»

/- 原文
第六十八条　科学技术研究开发机构、高等院校和企业应当实施以增加知识价值为导向的分配制度，完善岗位绩效工资制，可以根据有关规定或者约定实行高层次人才年薪制、协议工资制和股权期权奖励。
-/

/- 高层次人才分配制度。适用机构可以根据有关规定或者约定实行条文列举的分配方式 -/
def compensationBasis (authorizedByRule agreed : Bool) : Bool :=
  authorizedByRule || agreed

theorem compensationBasisEither (r a : Bool) :
    compensationBasis r a = true ↔ r = true ∨ a = true := by
  cases r <;> cases a <;> decide

example : compensationBasis false true = true := by decide
example : compensationBasis false false = false := by decide

/- 原文
第七十四条　在开展自由探索和颠覆性技术创新活动中，对已经履行勤勉尽责义务、因技术路线选择失误或者不可预见原因导致难以完成预定目标的单位和项目负责人，有关部门按照规定予以免责。
科学技术人员承担探索性强、风险高的科学技术项目，对已经履行了勤勉尽责义务仍没有完成项目的，经确认后可以视为结题，不影响其继续承担科学技术项目。
-/

/- 科研项目结题。科学技术人员承担探索性强、风险高的项目，履行勤勉尽责义务仍未完成的，经确认后可以视为结题 -/
def deemedCompletion (exploratory highRisk diligent unfinished confirmed : Bool) : Bool :=
  exploratory && highRisk && diligent && unfinished && confirmed

theorem deemedCompletionConditions (e r d u c : Bool) :
    deemedCompletion e r d u c = true ↔
      e = true ∧ r = true ∧ d = true ∧ u = true ∧ c = true := by
  cases e <;> cases r <;> cases d <;> cases u <;> cases c <;> decide

example : deemedCompletion true true true true true = true := by decide
example : deemedCompletion true true true true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省科学技术进步条例»
