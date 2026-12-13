import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第十九条（节选）　经营者应当文明经营，自觉遵守下列文明行为规范：（一）热情服务、诚信经营、明码实价；（二）严格落实“门前三包”责任，保持门前整洁卫生；（三）依规入室经营，不得违规摆摊设点；（四）不得随意张贴小广告；（五）不得超标排放餐饮油烟和其他废气，不得制造超标噪声；（六）其他文明经营的行为规范。
逐项履行和适用性核对
-/
def check_a7368e6db50d_19 : Rule :=
  ⟨"经营者应当文明经营，自觉遵守下列文明行为规范：", .joint, "热情服务、诚信经营、明码实价", "严格落实“门前三包”责任，保持门前整洁卫生", ["依规入室经营，不得违规摆摊设点",
   "不得随意张贴小广告",
   "不得超标排放餐饮油烟和其他废气，不得制造超标噪声",
   "其他文明经营的行为规范"]⟩
theorem rule_a7368e6db50d_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a7368e6db50d_19 s xs = hit check_a7368e6db50d_19.mode ↔
      s = .yes ∧ xs.length = count check_a7368e6db50d_19 ∧ witness check_a7368e6db50d_19.mode ∈ xs :=
  hit_iff check_a7368e6db50d_19 s xs
example : tests check_a7368e6db50d_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
