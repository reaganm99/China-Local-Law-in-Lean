import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第二十五条（节选）　采（运）砂船舶、采砂机具不得在禁采区滞留，未取得河道采砂许可证的采（运）砂船舶、采砂机具不得在可采区滞留。
同句分段核对禁止与禁止
-/
def check_2438e3e147ed_25 : Rule :=
  ⟨⟨"采（运）砂船舶、采砂机具", .ban, "在禁采区滞留"⟩, ⟨"未取得河道采砂许可证的采（运）砂船舶、采砂机具", .ban, "在可采区滞留"⟩⟩
theorem rule_2438e3e147ed_25 (a b : Evidence) :
    review check_2438e3e147ed_25 a b =
      (interpret check_2438e3e147ed_25.first.mode .yes, interpret check_2438e3e147ed_25.second.mode .yes) ↔
      (a.applies check_2438e3e147ed_25.first = .yes ∧ a.occurrence check_2438e3e147ed_25.first = .yes) ∧
      (b.applies check_2438e3e147ed_25.second = .yes ∧ b.occurrence check_2438e3e147ed_25.second = .yes) :=
  review_iff check_2438e3e147ed_25 a b
example : tests check_2438e3e147ed_25 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
