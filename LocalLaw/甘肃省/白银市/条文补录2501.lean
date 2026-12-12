import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第十五条（节选）　主任会议、市人民政府、市人民代表大会各专门委员会应当根据五年立法规划和年度立法计划组织起草法规草案。
行动与明示依据核对
-/
def check_e4ca6d605263_15 : Rule := ⟨"主任会议、市人民政府、市人民代表大会各专门委员会", .reference, "根据五年立法规划和年度立法计划", "组织起草法规草案"⟩
theorem rule_e4ca6d605263_15 (e : Evidence) :
    review check_e4ca6d605263_15 e = .met ↔ fulfilled check_e4ca6d605263_15 e :=
  met_iff check_e4ca6d605263_15 e
example : tests check_e4ca6d605263_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第六条（节选）　城市绿地建设应当逐步完善绿地系统布局和结构，
办理程度核对
-/
def check_096385870b5a_6 : Rule := ⟨"城市绿地建设", .quality, "逐步", "完善绿地系统布局和结构"⟩
theorem rule_096385870b5a_6 (e : Evidence) :
    review check_096385870b5a_6 e = .met ↔ fulfilled check_096385870b5a_6 e :=
  met_iff check_096385870b5a_6 e
example : tests check_096385870b5a_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第十三条（节选）　基本建设项目和旅游发展活动应当严格遵守文物保护法律法规，
办理程度核对
-/
def check_4f6fbe856662_13 : Rule := ⟨"基本建设项目和旅游发展活动", .quality, "严格", "遵守文物保护法律法规"⟩
theorem rule_4f6fbe856662_13 (e : Evidence) :
    review check_4f6fbe856662_13 e = .met ↔ fulfilled check_4f6fbe856662_13 e :=
  met_iff check_4f6fbe856662_13 e
example : tests check_4f6fbe856662_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
