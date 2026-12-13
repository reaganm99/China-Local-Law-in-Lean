import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第四十五条（节选）　城市管理行政主管部门在执法活动中发现应当由相关行政管理部门处理的违法行为，应当及时移送相关行政管理部门处理。
同句分段核对义务与义务
-/
def check_9ddf1a8e5ec8_45 : Rule :=
  ⟨⟨"城市管理行政主管部门在执法活动中发现", .duty, "由相关行政管理部门处理的违法行为"⟩, ⟨"", .duty, "及时移送相关行政管理部门处理"⟩⟩
theorem rule_9ddf1a8e5ec8_45 (a b : Evidence) :
    review check_9ddf1a8e5ec8_45 a b =
      (interpret check_9ddf1a8e5ec8_45.first.mode .yes, interpret check_9ddf1a8e5ec8_45.second.mode .yes) ↔
      (a.applies check_9ddf1a8e5ec8_45.first = .yes ∧ a.occurrence check_9ddf1a8e5ec8_45.first = .yes) ∧
      (b.applies check_9ddf1a8e5ec8_45.second = .yes ∧ b.occurrence check_9ddf1a8e5ec8_45.second = .yes) :=
  review_iff check_9ddf1a8e5ec8_45 a b
example : tests check_9ddf1a8e5ec8_45 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
