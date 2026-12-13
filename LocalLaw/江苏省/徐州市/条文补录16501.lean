import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第四十四条（节选）　任何单位和个人不得在园区保护范围内修建不符合文物保护和英雄烈士纪念设施保护法律、法规以及相关保护规划要求的建筑物、构筑物，不得在园区保护范围内修建与淮海战役无关的纪念设施。
并列分句核对禁止与禁止
-/
def check_735915ceab09_44 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "在园区保护范围内修建不符合文物保护和英雄烈士纪念设施保护法律、法规以及相关保护规划要求的建筑物、构筑物"⟩, ⟨"", .ban, "在园区保护范围内修建与淮海战役无关的纪念设施"⟩⟩
theorem rule_735915ceab09_44 (a b : Evidence) :
    review check_735915ceab09_44 a b =
      (interpret check_735915ceab09_44.first.mode .yes, interpret check_735915ceab09_44.second.mode .yes) ↔
      (a.applies check_735915ceab09_44.first = .yes ∧ a.occurrence check_735915ceab09_44.first = .yes) ∧
      (b.applies check_735915ceab09_44.second = .yes ∧ b.occurrence check_735915ceab09_44.second = .yes) :=
  review_iff check_735915ceab09_44 a b
example : tests check_735915ceab09_44 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
