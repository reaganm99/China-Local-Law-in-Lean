import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第三十七条（节选）　违反本条例第十一条规定，擅自改变规划设计要求的，由市、县（市）、上街区城乡规划行政主管部门依照有关法律、法规规定予以处罚。
同版引条前件
-/
def check_5ff23682b654_37 : Rule :=
  ⟨⟨"5ff23682b654", 11, 0, 0⟩, "擅自改变规划设计要求的，由市、县（市）、上街区城乡规划行政主管部门依照有关法律、法规规定予以处罚"⟩
theorem rule_5ff23682b654_37 (e : Evidence) :
    review check_5ff23682b654_37 e = .triggerMatched ↔
      e.basis = check_5ff23682b654_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5ff23682b654_37.remainder = .yes :=
  trigger_iff check_5ff23682b654_37 e
example : tests check_5ff23682b654_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第三十九条（节选）　违反本条例第二十一条规定，发布虚假商品房销售广告的，由市、县（市）、上街区工商行政管理部门依照《中华人民共和国广告法》等有关法律、法规规定予以处罚。
同版引条前件
-/
def check_5ff23682b654_39 : Rule :=
  ⟨⟨"5ff23682b654", 21, 0, 0⟩, "发布虚假商品房销售广告的，由市、县（市）、上街区工商行政管理部门依照《中华人民共和国广告法》等有关法律、法规规定予以处罚"⟩
theorem rule_5ff23682b654_39 (e : Evidence) :
    review check_5ff23682b654_39 e = .triggerMatched ↔
      e.basis = check_5ff23682b654_39.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5ff23682b654_39.remainder = .yes :=
  trigger_iff check_5ff23682b654_39 e
example : tests check_5ff23682b654_39 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
