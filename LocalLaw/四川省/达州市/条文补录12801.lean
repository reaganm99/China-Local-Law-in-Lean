import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第十一条（节选）　经村民会议或者村民代表会议讨论同意，具备下列两项以上条件的，可以申报为市级传统村落：（一）1949年10月1日以前建成，传统建筑集中连片分布，或者有较为完整的传统院落结构，或者传统建筑总量超过村落建筑总量三分之一以上，建筑主体结构及风貌基本保存完好，使用功能基本保存齐全，建筑的造型、结构、材料和装饰具有典型地域或者民族特色；（二）村落主体形成年代久远，村落选址、规划和建造具有较高的历史、科学、艺术价值，地形地貌、山川水系、街巷空间、格局形态等保存基本完整，清晰体现原有选址理念；（三）历史文化积淀较为深厚，拥有民族特色或者地域特色鲜明的非物质文化遗产资源，传承形势良好，至今仍活态延续，或者拥有比较丰富且较为集中的文物古迹。
列举事项的分项归属
-/
def check_d2db3588535e_11 : Rule :=
  ⟨"经村民会议或者村民代表会议讨论同意，具备下列两项以上条件的，可以申报为市级传统村落：", .candidate, ["1949年10月1日以前建成，传统建筑集中连片分布，或者有较为完整的传统院落结构，或者传统建筑总量超过村落建筑总量三分之一以上，建筑主体结构及风貌基本保存完好，使用功能基本保存齐全，建筑的造型、结构、材料和装饰具有典型地域或者民族特色", "村落主体形成年代久远，村落选址、规划和建造具有较高的历史、科学、艺术价值，地形地貌、山川水系、街巷空间、格局形态等保存基本完整，清晰体现原有选址理念", "历史文化积淀较为深厚，拥有民族特色或者地域特色鲜明的非物质文化遗产资源，传承形势良好，至今仍活态延续，或者拥有比较丰富且较为集中的文物古迹"]⟩
theorem rule_d2db3588535e_11 (e : Evidence) :
    confirmed check_d2db3588535e_11 e = true ↔ e.sameCase = true ∧ e.common check_d2db3588535e_11.head = .yes ∧
      (∃ s ∈ check_d2db3588535e_11.items, matched check_d2db3588535e_11 e s = true) ∧
      (requiresAll check_d2db3588535e_11.mode = true → ∀ s ∈ check_d2db3588535e_11.items, accounted check_d2db3588535e_11 e s = true) :=
  confirmed_iff check_d2db3588535e_11 e
set_option maxRecDepth 4096 in
example : tests check_d2db3588535e_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
