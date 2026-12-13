import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第五十一条（节选）　违反本条例第二十四条规定，由机场管理机构予以制止，拒不改正的，应当通知机场所在地县级以上人民政府城市管理、生态环境、市场监管等有关部门按照相关法律、法规规定予以处罚。
同版引条前件
-/
def check_a87929740bc3_51 : Rule :=
  ⟨⟨"a87929740bc3", 24, 0, 0⟩, "由机场管理机构予以制止，拒不改正的，应当通知机场所在地县级以上人民政府城市管理、生态环境、市场监管等有关部门按照相关法律、法规规定予以处罚"⟩
theorem rule_a87929740bc3_51 (e : Evidence) :
    review check_a87929740bc3_51 e = .triggerMatched ↔
      e.basis = check_a87929740bc3_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a87929740bc3_51.remainder = .yes :=
  trigger_iff check_a87929740bc3_51 e
example : tests check_a87929740bc3_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第五十二条（节选）　违反本条例第十条第四款规定，擅自转让或者改变划拨土地和配套建设的邮政营业场所、邮件处理场所用途的，由县级以上人民政府自然资源、住房城乡建设等相关部门依法处理。
同版引款前件
-/
def check_66dc5d6ff3a0_52 : Rule :=
  ⟨⟨"66dc5d6ff3a0", 10, 4, 0⟩, "擅自转让或者改变划拨土地和配套建设的邮政营业场所、邮件处理场所用途的，由县级以上人民政府自然资源、住房城乡建设等相关部门依法处理"⟩
theorem rule_66dc5d6ff3a0_52 (e : Evidence) :
    review check_66dc5d6ff3a0_52 e = .triggerMatched ↔
      e.basis = check_66dc5d6ff3a0_52.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_66dc5d6ff3a0_52.remainder = .yes :=
  trigger_iff check_66dc5d6ff3a0_52 e
example : tests check_66dc5d6ff3a0_52 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
