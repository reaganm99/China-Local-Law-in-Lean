import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第四十九条（节选）　智能网联汽车以及功能型无人车有以下情形之一的，由工业和信息化主管部门责令暂停该车辆或者同型号车辆的应用活动，并限期整改：（一）未按照要求放置车辆识别标牌的；（二）发生三次以上一般道路交通违法行为，或者发生不按照交通信号指示通行、违反标志标线指示、逆向行驶等严重道路交通违法行为的；（三）发生道路交通事故并承担同等及以上责任的。
择一事由和适用性核对
-/
def check_f34818534d4b_49 : Rule :=
  ⟨"智能网联汽车以及功能型无人车有以下情形之一的，由工业和信息化主管部门责令暂停该车辆或者同型号车辆的应用活动，并限期整改：", .trigger, "未按照要求放置车辆识别标牌的", "发生三次以上一般道路交通违法行为，或者发生不按照交通信号指示通行、违反标志标线指示、逆向行驶等严重道路交通违法行为的", ["发生道路交通事故并承担同等及以上责任的"]⟩
theorem rule_f34818534d4b_49 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f34818534d4b_49 s xs = hit check_f34818534d4b_49.mode ↔
      s = .yes ∧ xs.length = count check_f34818534d4b_49 ∧ witness check_f34818534d4b_49.mode ∈ xs :=
  hit_iff check_f34818534d4b_49 s xs
example : tests check_f34818534d4b_49 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
