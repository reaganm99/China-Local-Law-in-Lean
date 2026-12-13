import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第三条（节选）　本条例所称山体，是指符合下列条件之一的山地和丘陵：（一）经地质作用形成，构建自然山水格局主要特征；（二）具有饮用水水源保护、防洪排涝、生态保护等功能；（三）承载城市重要历史文化记忆；（四）具有其他特殊生态、经济、社会或者文化价值确需保护。
择一事由和适用性核对
-/
def check_4fb45ad8b517_3 : Rule :=
  ⟨"本条例所称山体，是指符合下列条件之一的山地和丘陵：", .trigger, "经地质作用形成，构建自然山水格局主要特征", "具有饮用水水源保护、防洪排涝、生态保护等功能", ["承载城市重要历史文化记忆",
   "具有其他特殊生态、经济、社会或者文化价值确需保护"]⟩
theorem rule_4fb45ad8b517_3 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4fb45ad8b517_3 s xs = hit check_4fb45ad8b517_3.mode ↔
      s = .yes ∧ xs.length = count check_4fb45ad8b517_3 ∧ witness check_4fb45ad8b517_3.mode ∈ xs :=
  hit_iff check_4fb45ad8b517_3 s xs
example : tests check_4fb45ad8b517_3 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第四十二条（节选）　符合下列条件之一，确需在夜间进行产生环境噪声污染施工活动的，建设单位应当在施工作业前取得市、县级住房城乡建设主管部门出具的因特殊需要必须连续施工作业的证明：（一）因混凝土连续浇筑等生产工艺要求，需连续施工的；（二）因公共利益，新建、改建、扩建城市道路、供水、排水等市政基础设施，特殊情形下需连续施工的。
择一事由和适用性核对
-/
def check_873902405857_42 : Rule :=
  ⟨"符合下列条件之一，确需在夜间进行产生环境噪声污染施工活动的，建设单位应当在施工作业前取得市、县级住房城乡建设主管部门出具的因特殊需要必须连续施工作业的证明：", .trigger, "因混凝土连续浇筑等生产工艺要求，需连续施工的", "因公共利益，新建、改建、扩建城市道路、供水、排水等市政基础设施，特殊情形下需连续施工的", []⟩
theorem rule_873902405857_42 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_873902405857_42 s xs = hit check_873902405857_42.mode ↔
      s = .yes ∧ xs.length = count check_873902405857_42 ∧ witness check_873902405857_42.mode ∈ xs :=
  hit_iff check_873902405857_42 s xs
example : tests check_873902405857_42 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
