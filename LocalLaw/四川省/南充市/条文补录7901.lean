import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第二十八条（节选）　市级承担红色资源保护传承指导工作的机构应当会同党史、档案等部门和党校、高等院校、哲学社会科学研究等机构，吸纳民间红色资源研究组织，构建红色资源研究交流平台，发挥南充将帅故里的独特红色资源优势，开展下列工作：（一）对朱德、张澜、罗瑞卿、张思德等革命先辈、英雄模范精神的研究阐释；（二）对川北行署、升钟水库等特色红色资源的发掘研究；（三）对改革开放和社会主义现代化建设新时期、中国特色社会主义新时代抗洪抢险、抗震救灾、脱贫攻坚、抗疫、改革创新等红色精神的挖掘提炼；（四）推动红色资源理论和应用研究纳入哲学社会科学研究规划项目；（五）其他有利于红色资源保护传承的研究交流工作。
逐项履行和适用性核对
-/
def check_fc50e20508c1_28 : Rule :=
  ⟨"市级承担红色资源保护传承指导工作的机构应当会同党史、档案等部门和党校、高等院校、哲学社会科学研究等机构，吸纳民间红色资源研究组织，构建红色资源研究交流平台，发挥南充将帅故里的独特红色资源优势，开展下列工作：", .joint, "对朱德、张澜、罗瑞卿、张思德等革命先辈、英雄模范精神的研究阐释", "对川北行署、升钟水库等特色红色资源的发掘研究", ["对改革开放和社会主义现代化建设新时期、中国特色社会主义新时代抗洪抢险、抗震救灾、脱贫攻坚、抗疫、改革创新等红色精神的挖掘提炼",
   "推动红色资源理论和应用研究纳入哲学社会科学研究规划项目",
   "其他有利于红色资源保护传承的研究交流工作"]⟩
theorem rule_fc50e20508c1_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fc50e20508c1_28 s xs = hit check_fc50e20508c1_28.mode ↔
      s = .yes ∧ xs.length = count check_fc50e20508c1_28 ∧ witness check_fc50e20508c1_28.mode ∈ xs :=
  hit_iff check_fc50e20508c1_28 s xs
example : tests check_fc50e20508c1_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
