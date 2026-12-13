import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第十条（节选）　建成五十年以上，符合下列条件之一的建（构）筑物，市、县（市）人民政府可以确定为历史建筑：（一）反映嫘祖文化、大禹文化、三国蜀汉文化、李白文化、文昌文化等优秀历史文化的；（二）反映羌族、白马藏族等民族文化特色的；（三）反映三线建设时期生产、科研和生活时代特点的；（四）建筑样式、结构、材料、施工工艺或者工程技术，反映地域建筑历史文化特点、艺术特色或者具有科学研究价值的；（五）与重要历史事件、革命活动、著名人物和重要组织机构有关，具有纪念意义的；（六）其他具有重要历史文化、建筑艺术、科学技术等价值的。
择一事由和适用性核对
-/
def check_08d775fd3901_10 : Rule :=
  ⟨"建成五十年以上，符合下列条件之一的建（构）筑物，市、县（市）人民政府可以确定为历史建筑：", .trigger, "反映嫘祖文化、大禹文化、三国蜀汉文化、李白文化、文昌文化等优秀历史文化的", "反映羌族、白马藏族等民族文化特色的", ["反映三线建设时期生产、科研和生活时代特点的",
   "建筑样式、结构、材料、施工工艺或者工程技术，反映地域建筑历史文化特点、艺术特色或者具有科学研究价值的",
   "与重要历史事件、革命活动、著名人物和重要组织机构有关，具有纪念意义的",
   "其他具有重要历史文化、建筑艺术、科学技术等价值的"]⟩
theorem rule_08d775fd3901_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_08d775fd3901_10 s xs = hit check_08d775fd3901_10.mode ↔
      s = .yes ∧ xs.length = count check_08d775fd3901_10 ∧ witness check_08d775fd3901_10.mode ∈ xs :=
  hit_iff check_08d775fd3901_10 s xs
example : tests check_08d775fd3901_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
