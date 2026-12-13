import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第四十三条（节选）　市人民代表大会补选市人民代表大会常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长和省人民代表大会代表时，候选人数可以多于应选人数，也可以同应选人数相等。
同句分段核对可选行为与可选行为
-/
def check_f0f6c9e5c15a_43 : Rule :=
  ⟨⟨"市人民代表大会补选市人民代表大会常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长和省人民代表大会代表时，候选人数", .option, "多于应选人数"⟩, ⟨"也", .option, "同应选人数相等"⟩⟩
theorem rule_f0f6c9e5c15a_43 (a b : Evidence) :
    review check_f0f6c9e5c15a_43 a b =
      (interpret check_f0f6c9e5c15a_43.first.mode .yes, interpret check_f0f6c9e5c15a_43.second.mode .yes) ↔
      (a.applies check_f0f6c9e5c15a_43.first = .yes ∧ a.occurrence check_f0f6c9e5c15a_43.first = .yes) ∧
      (b.applies check_f0f6c9e5c15a_43.second = .yes ∧ b.occurrence check_f0f6c9e5c15a_43.second = .yes) :=
  review_iff check_f0f6c9e5c15a_43 a b
example : tests check_f0f6c9e5c15a_43 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
