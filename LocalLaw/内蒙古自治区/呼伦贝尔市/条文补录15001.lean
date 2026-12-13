import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文节选
第十条（节选）　利用樟子松资源应当采取有效保护措施，不得毁坏樟子松及其生存环境，并接受市人民政府林业和草原主管部门的监督管理。
同句分段核对义务与禁止
-/
def check_4df1c9f4b6f0_10 : Rule :=
  ⟨⟨"利用樟子松资源", .duty, "采取有效保护措施"⟩, ⟨"", .ban, "毁坏樟子松及其生存环境，并接受市人民政府林业和草原主管部门的监督管理"⟩⟩
theorem rule_4df1c9f4b6f0_10 (a b : Evidence) :
    review check_4df1c9f4b6f0_10 a b =
      (interpret check_4df1c9f4b6f0_10.first.mode .yes, interpret check_4df1c9f4b6f0_10.second.mode .yes) ↔
      (a.applies check_4df1c9f4b6f0_10.first = .yes ∧ a.occurrence check_4df1c9f4b6f0_10.first = .yes) ∧
      (b.applies check_4df1c9f4b6f0_10.second = .yes ∧ b.occurrence check_4df1c9f4b6f0_10.second = .yes) :=
  review_iff check_4df1c9f4b6f0_10 a b
example : tests check_4df1c9f4b6f0_10 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
