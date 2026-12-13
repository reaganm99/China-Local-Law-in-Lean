import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第九条（节选）　公民、法人和其他组织有权举报违反中小学校、幼儿园规划建设的行为，规划和自然资源、住房和城乡建设、城市管理、教育等行政主管部门应当按部门职责及时受理并依法组织查处。
相邻行为分别核对权利与义务
-/
def check_0262f14c67f1_9 : Rule :=
  ⟨⟨"公民、法人和其他组织", .right, "举报违反中小学校、幼儿园规划建设的行为"⟩, ⟨"规划和自然资源、住房和城乡建设、城市管理、教育等行政主管部门", .duty, "按部门职责及时受理并依法组织查处"⟩⟩
theorem rule_0262f14c67f1_9 (a b : Evidence) :
    review check_0262f14c67f1_9 a b =
      (interpret check_0262f14c67f1_9.first.mode .yes, interpret check_0262f14c67f1_9.second.mode .yes) ↔
      (a.applies check_0262f14c67f1_9.first = .yes ∧ a.occurrence check_0262f14c67f1_9.first = .yes) ∧
      (b.applies check_0262f14c67f1_9.second = .yes ∧ b.occurrence check_0262f14c67f1_9.second = .yes) :=
  review_iff check_0262f14c67f1_9 a b
example : tests check_0262f14c67f1_9 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
