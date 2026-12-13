import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《黄山市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91
原文节选
第十八条（节选）　单位和个人在松林地及周边实施工程作业，如有使用木质材料承载、包装、铺垫、支撑、加固设施设备等情形的，应当事先将施工方案及木质材料使用情况报送当地林检机构审查备案，
条件与行为同案核对
-/
def check_664bf67f0ee1_18 : Rule :=
  ⟨"单位和个人在松林地及周边实施工程作业，如有使用木质材料承载、包装、铺垫、支撑、加固设施设备等情形", .condition, .duty, "事先将施工方案及木质材料使用情况报送当地林检机构审查备案"⟩
theorem rule_664bf67f0ee1_18 (e : Evidence) :
    review check_664bf67f0ee1_18 e = present check_664bf67f0ee1_18.mode ↔ matched check_664bf67f0ee1_18 e :=
  present_iff check_664bf67f0ee1_18 e
example : tests check_664bf67f0ee1_18 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
