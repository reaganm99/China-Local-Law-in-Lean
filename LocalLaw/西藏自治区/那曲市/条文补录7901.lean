import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第六十条（节选）　地方性法规有以下情形之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规公布施行后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_ad4a4313dbf9_60 : Rule :=
  ⟨"地方性法规有以下情形之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规公布施行后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_ad4a4313dbf9_60 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ad4a4313dbf9_60 s xs = hit check_ad4a4313dbf9_60.mode ↔
      s = .yes ∧ xs.length = count check_ad4a4313dbf9_60 ∧ witness check_ad4a4313dbf9_60.mode ∈ xs :=
  hit_iff check_ad4a4313dbf9_60 s xs
example : tests check_ad4a4313dbf9_60 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第十九条（节选）　采集人员应当按照采集证上载明的时间、区域、方式等采集，并遵守下列规定：（一）遵守采集地公序良俗；（二）在指定地点搭建帐篷和停放交通工具；（三）科学采集那曲冬虫夏草，做到随挖随填；（四）及时妥善处理生产、生活垃圾，防止污染环境；（五）法律法规的其他规定。
逐项履行和适用性核对
-/
def check_5972f075a288_19 : Rule :=
  ⟨"采集人员应当按照采集证上载明的时间、区域、方式等采集，并遵守下列规定：", .joint, "遵守采集地公序良俗", "在指定地点搭建帐篷和停放交通工具", ["科学采集那曲冬虫夏草，做到随挖随填",
   "及时妥善处理生产、生活垃圾，防止污染环境",
   "法律法规的其他规定"]⟩
theorem rule_5972f075a288_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5972f075a288_19 s xs = hit check_5972f075a288_19.mode ↔
      s = .yes ∧ xs.length = count check_5972f075a288_19 ∧ witness check_5972f075a288_19.mode ∈ xs :=
  hit_iff check_5972f075a288_19 s xs
example : tests check_5972f075a288_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
