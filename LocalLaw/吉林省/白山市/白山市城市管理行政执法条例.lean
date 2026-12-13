import Std

/- 《白山市城市管理行政执法条例》
白山市人民代表大会常务委员会 · 索引公布日 2019-12-06，施行日 2020-02-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
-/

namespace LocalLaw.«吉林省».«白山市».«白山市城市管理行政执法条例»

/- 原文
第七条　由城市管理行政执法部门依法行使的相对集中行政处罚权，相关行政主管部门不再行使。
-/

/- 全文。限制相关行政主管部门继续行使已经由城市管理行政执法部门依法相对集中行使的行政处罚权 -/
def Art7MustStop (lawfullyConcentrated relatedDepartment : Bool) : Bool :=
  lawfullyConcentrated && relatedDepartment

theorem relatedDepartmentMustStop (lawfullyConcentrated : Bool)
    (h : lawfullyConcentrated = true) : Art7MustStop lawfullyConcentrated true = true := by
  simp [Art7MustStop, h]

example : Art7MustStop true true = true := by decide
example : Art7MustStop false true = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市城市管理行政执法条例»
