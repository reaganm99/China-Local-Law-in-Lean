import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第二十三条（节选）　公民应当自觉维护城区公共环境卫生，不得有下列影响公共环境卫生的行为：（一）在公共场所随地吐痰、便溺；（二）乱扔瓜果皮、口香糖、纸屑、烟蒂、包装物、废旧塑料制品等废弃物；（三）乱倒垃圾、污水、粪便；（四）在道路、建筑物等设施上乱涂、乱贴、乱画；（五）从建筑物、车内向外抛物；（六）在道路、居民区或者其他公共区域焚烧、抛撒丧葬祭奠等物品；（七）其他污染、破坏城区公共环境卫生的行为。
逐项禁止与行为发生核对
-/
def check_5dcd7165284e_23 : Rule :=
  ⟨"公民应当自觉维护城区公共环境卫生，不得有下列影响公共环境卫生的行为：", .ban, "在公共场所随地吐痰、便溺", "乱扔瓜果皮、口香糖、纸屑、烟蒂、包装物、废旧塑料制品等废弃物", ["乱倒垃圾、污水、粪便",
   "在道路、建筑物等设施上乱涂、乱贴、乱画",
   "从建筑物、车内向外抛物",
   "在道路、居民区或者其他公共区域焚烧、抛撒丧葬祭奠等物品",
   "其他污染、破坏城区公共环境卫生的行为"]⟩
theorem rule_5dcd7165284e_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5dcd7165284e_23 s xs = hit check_5dcd7165284e_23.mode ↔
      s = .yes ∧ xs.length = count check_5dcd7165284e_23 ∧ witness check_5dcd7165284e_23.mode ∈ xs :=
  hit_iff check_5dcd7165284e_23 s xs
example : tests check_5dcd7165284e_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
