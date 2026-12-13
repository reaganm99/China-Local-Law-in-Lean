import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第三十八条（节选）　市、县（市、区）市容和环境卫生行政主管部门应当按照城市环境卫生专项规划、环境卫生设施设置标准和行业技术规范等，组织建设公共厕所、垃圾转运站、大件垃圾投放点以及生活垃圾、建筑垃圾消纳场所等环境卫生公共设施。
义务履行逐份记录核对
-/
def check_54cd20e80166_38 : Rule :=
  ⟨"市、县（市、区）市容和环境卫生行政主管部门", .duty, "按照城市环境卫生专项规划、环境卫生设施设置标准和行业技术规范等，组织建设公共厕所、垃圾转运站、大件垃圾投放点以及生活垃圾、建筑垃圾消纳场所等环境卫生公共设施"⟩
theorem rule_54cd20e80166_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_54cd20e80166_38 s allSeen xs = positive check_54cd20e80166_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_54cd20e80166_38 x) ∧
    (review check_54cd20e80166_38 s allSeen xs = negative check_54cd20e80166_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_54cd20e80166_38 xs = .no) :=
  ⟨positive_iff check_54cd20e80166_38 s allSeen xs, negative_iff check_54cd20e80166_38 s allSeen xs⟩
example : tests check_54cd20e80166_38 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
