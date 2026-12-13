import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第三十四条（节选）　县（区）人民政府及其有关部门、市级有关部门不得新建政务服务受理系统和网上办事大厅，已建系统应当与四川省一体化政务服务平台互联互通。
同句分段核对禁止与义务
-/
def check_e2b28ad575cd_34 : Rule :=
  ⟨⟨"县（区）人民政府及其有关部门、市级有关部门", .ban, "新建政务服务受理系统和网上办事大厅"⟩, ⟨"已建系统", .duty, "与四川省一体化政务服务平台互联互通"⟩⟩
theorem rule_e2b28ad575cd_34 (a b : Evidence) :
    review check_e2b28ad575cd_34 a b =
      (interpret check_e2b28ad575cd_34.first.mode .yes, interpret check_e2b28ad575cd_34.second.mode .yes) ↔
      (a.applies check_e2b28ad575cd_34.first = .yes ∧ a.occurrence check_e2b28ad575cd_34.first = .yes) ∧
      (b.applies check_e2b28ad575cd_34.second = .yes ∧ b.occurrence check_e2b28ad575cd_34.second = .yes) :=
  review_iff check_e2b28ad575cd_34 a b
example : tests check_e2b28ad575cd_34 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

end LocalLaw.Supplement
