import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第六条（节选）　传统村落所在地的村（居）民委员会应当做好下列工作：（一）将传统村落保护相关要求纳入村规民约、居民公约；（二）对有损毁危险的传统建筑进行登记，对已经坍塌、散落的传统建筑构件进行收集、保护，并及时向镇人民政府、街道办事处报告；（三）组织村（居）民开展乡村文化活动，弘扬优秀传统民风民俗；（四）对违反传统村落保护相关规定的行为进行劝阻，并及时向镇人民政府、街道办事处报告；（五）法律、法规规定的其他职责。
逐项履行和适用性核对
-/
def check_6bd8705c5241_6 : Rule :=
  ⟨"传统村落所在地的村（居）民委员会应当做好下列工作：", .joint, "将传统村落保护相关要求纳入村规民约、居民公约", "对有损毁危险的传统建筑进行登记，对已经坍塌、散落的传统建筑构件进行收集、保护，并及时向镇人民政府、街道办事处报告", ["组织村（居）民开展乡村文化活动，弘扬优秀传统民风民俗",
   "对违反传统村落保护相关规定的行为进行劝阻，并及时向镇人民政府、街道办事处报告",
   "法律、法规规定的其他职责"]⟩
theorem rule_6bd8705c5241_6 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6bd8705c5241_6 s xs = hit check_6bd8705c5241_6.mode ↔
      s = .yes ∧ xs.length = count check_6bd8705c5241_6 ∧ witness check_6bd8705c5241_6.mode ∈ xs :=
  hit_iff check_6bd8705c5241_6 s xs
example : tests check_6bd8705c5241_6 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第八条（节选）　县（市、区）人民政府确定分散式饮用水水源地保护范围，应当符合国家有关技术规范，并遵守下列规定：（一）河流型水源地取水口上游不小于1000米，下游不小于100米，两岸纵深不小于50米，但不超过集雨范围；（二）湖库型水源地取水口半径200米范围的区域，但不超过集雨范围；（三）水窖水源地保护范围是集水场地区域；（四）地下水水源地保护范围为取水口周边30米至50米范围。
逐项履行和适用性核对
-/
def check_a51a1a7c7a97_8 : Rule :=
  ⟨"县（市、区）人民政府确定分散式饮用水水源地保护范围，应当符合国家有关技术规范，并遵守下列规定：", .joint, "河流型水源地取水口上游不小于1000米，下游不小于100米，两岸纵深不小于50米，但不超过集雨范围", "湖库型水源地取水口半径200米范围的区域，但不超过集雨范围", ["水窖水源地保护范围是集水场地区域",
   "地下水水源地保护范围为取水口周边30米至50米范围"]⟩
theorem rule_a51a1a7c7a97_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a51a1a7c7a97_8 s xs = hit check_a51a1a7c7a97_8.mode ↔
      s = .yes ∧ xs.length = count check_a51a1a7c7a97_8 ∧ witness check_a51a1a7c7a97_8.mode ∈ xs :=
  hit_iff check_a51a1a7c7a97_8 s xs
example : tests check_a51a1a7c7a97_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
