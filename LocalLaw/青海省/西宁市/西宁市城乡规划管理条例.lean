import Std

/- 《西宁市城乡规划管理条例》
西宁市人民代表大会常务委员会 · 索引公布日 2021-05-12，施行日 2021-05-12
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市城乡规划管理条例»

/- 原文
第十四条　城市总体规划、镇总体规划、乡规划、村庄规划的修改，应当符合《中华人民共和国城乡规划法》和《青海省实施<中华人民共和国城乡规划法>办法》的有关规定，并按照规定的审批程序报批。
-/

/- 四类规划修改的合规和报批。修改须同时符合国家法、省实施办法并按规定审批程序报批 -/
def article14RevisionRequirements (nationalCompliance provincialCompliance submittedInProcedure : Bool) : Bool :=
  nationalCompliance && provincialCompliance && submittedInProcedure

theorem article14_missing_provincial_compliance (nationalCompliance submittedInProcedure : Bool) :
    article14RevisionRequirements nationalCompliance false submittedInProcedure = false := by
  cases nationalCompliance <;> rfl

example : article14RevisionRequirements true true true = true := rfl
example : article14RevisionRequirements true true false = false := rfl

end LocalLaw.«青海省».«西宁市».«西宁市城乡规划管理条例»
