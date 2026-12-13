import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第二十八条（节选）　饮用水水源所在地的乡（镇）人民政府、街道办事处应当组织和指导村（居）民委员会开展饮用水水源巡查，发现问题应当及时采取有效措施并向有关主管部门报告。
同句分段核对义务与义务
-/
def check_e73df4ca2105_28 : Rule :=
  ⟨⟨"饮用水水源所在地的乡（镇）人民政府、街道办事处", .duty, "组织和指导村（居）民委员会开展饮用水水源巡查"⟩, ⟨"发现问题", .duty, "及时采取有效措施并向有关主管部门报告"⟩⟩
theorem rule_e73df4ca2105_28 (a b : Evidence) :
    review check_e73df4ca2105_28 a b =
      (interpret check_e73df4ca2105_28.first.mode .yes, interpret check_e73df4ca2105_28.second.mode .yes) ↔
      (a.applies check_e73df4ca2105_28.first = .yes ∧ a.occurrence check_e73df4ca2105_28.first = .yes) ∧
      (b.applies check_e73df4ca2105_28.second = .yes ∧ b.occurrence check_e73df4ca2105_28.second = .yes) :=
  review_iff check_e73df4ca2105_28 a b
example : tests check_e73df4ca2105_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
