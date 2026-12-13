import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第四十五条（节选）　代表大会补选省人民代表大会代表，常务委员会组成人员，市长、副市长，市监察委员会主任、市中级人民法院院长和市人民检察院检察长时，候选人人数可以多于应选人数，也可以与应选人数相等。
同句分段核对可选行为与可选行为
-/
def check_c1021ec9d121_45 : Rule :=
  ⟨⟨"代表大会补选省人民代表大会代表，常务委员会组成人员，市长、副市长，市监察委员会主任、市中级人民法院院长和市人民检察院检察长时，候选人人数", .option, "多于应选人数"⟩, ⟨"也", .option, "与应选人数相等"⟩⟩
theorem rule_c1021ec9d121_45 (a b : Evidence) :
    review check_c1021ec9d121_45 a b =
      (interpret check_c1021ec9d121_45.first.mode .yes, interpret check_c1021ec9d121_45.second.mode .yes) ↔
      (a.applies check_c1021ec9d121_45.first = .yes ∧ a.occurrence check_c1021ec9d121_45.first = .yes) ∧
      (b.applies check_c1021ec9d121_45.second = .yes ∧ b.occurrence check_c1021ec9d121_45.second = .yes) :=
  review_iff check_c1021ec9d121_45 a b
example : tests check_c1021ec9d121_45 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
