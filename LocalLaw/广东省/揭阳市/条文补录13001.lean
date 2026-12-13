import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第十一条（节选）　县级以上人民政府应当每半年向本级人民代表大会常务委员会报告重点流域水体治理达标情况、治理任务进度完成情况和履职问责情况，对流域发生的重大水环境事件应当及时向本级人民代表大会常务委员会报告，依法接受监督。
同句分段核对义务与义务
-/
def check_ff3fc6fe5f77_11 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "每半年向本级人民代表大会常务委员会报告重点流域水体治理达标情况、治理任务进度完成情况和履职问责情况"⟩, ⟨"对流域发生的重大水环境事件", .duty, "及时向本级人民代表大会常务委员会报告，依法接受监督"⟩⟩
theorem rule_ff3fc6fe5f77_11 (a b : Evidence) :
    review check_ff3fc6fe5f77_11 a b =
      (interpret check_ff3fc6fe5f77_11.first.mode .yes, interpret check_ff3fc6fe5f77_11.second.mode .yes) ↔
      (a.applies check_ff3fc6fe5f77_11.first = .yes ∧ a.occurrence check_ff3fc6fe5f77_11.first = .yes) ∧
      (b.applies check_ff3fc6fe5f77_11.second = .yes ∧ b.occurrence check_ff3fc6fe5f77_11.second = .yes) :=
  review_iff check_ff3fc6fe5f77_11 a b
example : tests check_ff3fc6fe5f77_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
