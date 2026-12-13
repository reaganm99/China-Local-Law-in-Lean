import Std

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
国家库镜像公布日 2026-07-31，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国城市居民委员会组织法》办法»

/- 原文 · 第十五条
第十五条　选民名单应当在选举日的二十日前由居民选举委员会张榜公布。采取每户派代表或者居民代表选举方式的，应当同时公布户的代表或者新一届居民代表名单。
对名单有异议的，应当自名单公布之日起五日内向居民选举委员会提出申诉；居民选举委员会应当自收到申诉之日起三日内作出书面处理决定，并公布处理结果。
-/

/-- 1 号「自名单公布之日起五日内」、2 号「自收到申诉之日起三日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft15 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (5 - (elapsed : Int))
  | 2, false => some (3 - (elapsed : Int))
  | _, _ => none

theorem notOverdue15 (elapsed : Nat) :
    ((∃ r : Int, daysLeft15 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) ∧
    ((∃ r : Int, daysLeft15 2 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 3) := by
  refine ⟨?_, ?_⟩
  all_goals simp [daysLeft15] <;> omega

example : (daysLeft15 1 false 4, daysLeft15 1 false 5, daysLeft15 1 false 6, daysLeft15 1 true 5) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft15 2 false 2, daysLeft15 2 false 3, daysLeft15 2 false 4, daysLeft15 2 true 3) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国城市居民委员会组织法》办法»


/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
北京市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国城市居民委员会组织法》办法».Extra37

/- 原文
第三十七条　本市分级分类开展覆盖居民委员会成员以及其他社区工作者、居务监督委员会成员的教育培训，帮助提升政治素质、法治意识、政策水平和服务能力。
-/

/- 居民委员会及相关人员分级培训。市分级分类培训居委会成员、其他社区工作者及居务监督委员会成员 -/
def communityWorkerPublicTraining (municipalTraining tailoredByLevelAndCategory residentCommitteeMember communityWorker communityOversightMember : Bool) : Bool :=
  municipalTraining && tailoredByLevelAndCategory && (residentCommitteeMember || communityWorker || communityOversightMember)

theorem communityWorkerPublicTrainingBoundary :
    communityWorkerPublicTraining true true true true true = true ∧ communityWorkerPublicTraining true false true true true = false := by decide

example : communityWorkerPublicTraining true true true true true = true := by decide
example : communityWorkerPublicTraining true false true true true = false := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国城市居民委员会组织法》办法».Extra37
