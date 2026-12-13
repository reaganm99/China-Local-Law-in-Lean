import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第九条（节选）　国家和自治区扶贫开发工作重点旗县(市、区)，应当设立专门的扶贫开发工作机构，重点贫困苏木乡镇应当配备扶贫开发专职工作人员。
同句分段核对义务与义务
-/
def check_c79355125bd7_9 : Rule :=
  ⟨⟨"国家和自治区扶贫开发工作重点旗县(市、区)，", .duty, "设立专门的扶贫开发工作机构"⟩, ⟨"重点贫困苏木乡镇", .duty, "配备扶贫开发专职工作人员"⟩⟩
theorem rule_c79355125bd7_9 (a b : Evidence) :
    review check_c79355125bd7_9 a b =
      (interpret check_c79355125bd7_9.first.mode .yes, interpret check_c79355125bd7_9.second.mode .yes) ↔
      (a.applies check_c79355125bd7_9.first = .yes ∧ a.occurrence check_c79355125bd7_9.first = .yes) ∧
      (b.applies check_c79355125bd7_9.second = .yes ∧ b.occurrence check_c79355125bd7_9.second = .yes) :=
  review_iff check_c79355125bd7_9 a b
example : tests check_c79355125bd7_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
