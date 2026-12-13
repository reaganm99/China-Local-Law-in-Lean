import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第五十三条（节选）　城乡容貌和环境卫生行政主管部门可以聘请人大代表、政协委员、专家学者，以及人民团体、行业协会、新闻媒体等有关人员作为城乡容貌和环境卫生监督员。
可选行为逐份记录核对
-/
def check_7431e7d7edf4_53 : Rule :=
  ⟨"城乡容貌和环境卫生行政主管部门", .permission, "聘请人大代表、政协委员、专家学者，以及人民团体、行业协会、新闻媒体等有关人员作为城乡容貌和环境卫生监督员"⟩
theorem rule_7431e7d7edf4_53 (s allSeen : Fact) (xs : List Entry) :
    (review check_7431e7d7edf4_53 s allSeen xs = positive check_7431e7d7edf4_53.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7431e7d7edf4_53 x) ∧
    (review check_7431e7d7edf4_53 s allSeen xs = negative check_7431e7d7edf4_53.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7431e7d7edf4_53 xs = .no) :=
  ⟨positive_iff check_7431e7d7edf4_53 s allSeen xs, negative_iff check_7431e7d7edf4_53 s allSeen xs⟩
example : tests check_7431e7d7edf4_53 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
