import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第四十条（节选）　社会信用主体有权知晓自身社会信用信息的采集、归集、共享及使用、评价等情况，有权知晓自身信用报告或者信用状况以及相关信息的来源和变动理由。
同句分段核对权利与权利
-/
def check_5079ded6f420_40 : Rule :=
  ⟨⟨"社会信用主体", .right, "知晓自身社会信用信息的采集、归集、共享及使用、评价等情况"⟩, ⟨"", .right, "知晓自身信用报告或者信用状况以及相关信息的来源和变动理由"⟩⟩
theorem rule_5079ded6f420_40 (a b : Evidence) :
    review check_5079ded6f420_40 a b =
      (interpret check_5079ded6f420_40.first.mode .yes, interpret check_5079ded6f420_40.second.mode .yes) ↔
      (a.applies check_5079ded6f420_40.first = .yes ∧ a.occurrence check_5079ded6f420_40.first = .yes) ∧
      (b.applies check_5079ded6f420_40.second = .yes ∧ b.occurrence check_5079ded6f420_40.second = .yes) :=
  review_iff check_5079ded6f420_40 a b
example : tests check_5079ded6f420_40 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
