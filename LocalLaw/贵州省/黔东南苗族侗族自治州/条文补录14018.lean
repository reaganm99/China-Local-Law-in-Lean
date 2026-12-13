import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第二十九条（节选）　村（居）民应当自觉维护家庭环境清洁，保持房前屋后干净卫生，不得有下列行为：（一）乱堆乱放杂物；（二）乱丢乱弃垃圾；（三）乱泼乱倒污水；（四）粪污明显暴露；（五）其它影响家庭环境卫生的行为。
逐项禁止与行为发生核对
-/
def check_1b92b0c33d88_29 : Rule :=
  ⟨"村（居）民应当自觉维护家庭环境清洁，保持房前屋后干净卫生，不得有下列行为：", .ban, "乱堆乱放杂物", "乱丢乱弃垃圾", ["乱泼乱倒污水",
   "粪污明显暴露",
   "其它影响家庭环境卫生的行为"]⟩
theorem rule_1b92b0c33d88_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1b92b0c33d88_29 s xs = hit check_1b92b0c33d88_29.mode ↔
      s = .yes ∧ xs.length = count check_1b92b0c33d88_29 ∧ witness check_1b92b0c33d88_29.mode ∈ xs :=
  hit_iff check_1b92b0c33d88_29 s xs
example : tests check_1b92b0c33d88_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
