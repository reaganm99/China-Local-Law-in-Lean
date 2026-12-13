import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第三十五条（节选）　乡村环境整治和清洁应当符合下列规定：（一）乡村街道平整、干净，在道路和公共场所设置的各类清洁设施协调美观；（二）沿路建筑物和构筑物外形完整、清洁、美观；（三）乡村居民房前屋后净化、亮化、绿化、美化，无乱贴乱涂乱画乱挂乱倒乱停等现象。
逐项履行和适用性核对
-/
def check_d069bc92b48a_35 : Rule :=
  ⟨"乡村环境整治和清洁应当符合下列规定：", .joint, "乡村街道平整、干净，在道路和公共场所设置的各类清洁设施协调美观", "沿路建筑物和构筑物外形完整、清洁、美观", ["乡村居民房前屋后净化、亮化、绿化、美化，无乱贴乱涂乱画乱挂乱倒乱停等现象"]⟩
theorem rule_d069bc92b48a_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d069bc92b48a_35 s xs = hit check_d069bc92b48a_35.mode ↔
      s = .yes ∧ xs.length = count check_d069bc92b48a_35 ∧ witness check_d069bc92b48a_35.mode ∈ xs :=
  hit_iff check_d069bc92b48a_35 s xs
example : tests check_d069bc92b48a_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
