import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第三条（节选）　本条例所称非物质文化遗产，是指菏泽各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所，包括：（一）传统口头文学以及作为其载体的语言；（二）传统美术、书法、音乐、舞蹈、戏剧、曲艺和杂技；（三）传统技艺、医药和历法；（四）传统礼仪、节庆等民俗活动；（五）传统体育和游艺；（六）其他非物质文化遗产。
连续编号分项核对·列举事项的分项归属
-/
def check_051a3892848a_3 : Rule :=
  ⟨"本条例所称非物质文化遗产，是指菏泽各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所，包括：", .candidate, ["传统口头文学以及作为其载体的语言", "传统美术、书法、音乐、舞蹈、戏剧、曲艺和杂技", "传统技艺、医药和历法", "传统礼仪、节庆等民俗活动", "传统体育和游艺", "其他非物质文化遗产"]⟩
theorem rule_051a3892848a_3 (e : Evidence) :
    confirmed check_051a3892848a_3 e = true ↔ e.sameCase = true ∧ e.common check_051a3892848a_3.head = .yes ∧
      (∃ s ∈ check_051a3892848a_3.items, matched check_051a3892848a_3 e s = true) ∧
      (requiresAll check_051a3892848a_3.mode = true → ∀ s ∈ check_051a3892848a_3.items, accounted check_051a3892848a_3 e s = true) :=
  confirmed_iff check_051a3892848a_3 e
set_option maxRecDepth 4096 in
example : tests check_051a3892848a_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《菏泽市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00
原文节选
第二十一条（节选）　市、县区人民政府依照有关法律、法规的规定可以对下列单位、公民、法人和其他组织给予表彰：（一）从事非物质文化遗产抢救、挖掘、收集、整理、教学、宣传、出版、研究工作成绩显著的；（二）将个人收藏的重要非物质文化遗产资料或者实物捐赠给政府的；（三）对传承非物质文化遗产做出突出贡献的；（四）积极检举、揭发、制止破坏非物质文化遗产行为的；（五）其他应当给予表彰的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_051a3892848a_21 : Rule :=
  ⟨"市、县区人民政府依照有关法律、法规的规定可以对下列单位、公民、法人和其他组织给予表彰：", .candidate, ["从事非物质文化遗产抢救、挖掘、收集、整理、教学、宣传、出版、研究工作成绩显著的", "将个人收藏的重要非物质文化遗产资料或者实物捐赠给政府的", "对传承非物质文化遗产做出突出贡献的", "积极检举、揭发、制止破坏非物质文化遗产行为的", "其他应当给予表彰的情形"]⟩
theorem rule_051a3892848a_21 (e : Evidence) :
    confirmed check_051a3892848a_21 e = true ↔ e.sameCase = true ∧ e.common check_051a3892848a_21.head = .yes ∧
      (∃ s ∈ check_051a3892848a_21.items, matched check_051a3892848a_21 e s = true) ∧
      (requiresAll check_051a3892848a_21.mode = true → ∀ s ∈ check_051a3892848a_21.items, accounted check_051a3892848a_21 e s = true) :=
  confirmed_iff check_051a3892848a_21 e
set_option maxRecDepth 4096 in
example : tests check_051a3892848a_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
