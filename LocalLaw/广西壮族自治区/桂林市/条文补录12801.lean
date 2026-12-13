import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第二十二条（节选）　下列区域不得携带犬只进入：（一）禁止养犬区；（二）体育场馆、博物馆、展览馆、科技馆、美术馆、青少年宫、图书馆、影剧院、游乐场、歌舞厅等公共文化体育和娱乐场所；（三）学生上学、放学高峰期幼儿园、中小学校门口；（四）候车（机、船）室，小型出租汽车以外的公共交通工具；（五）法律、法规规定的其他公共区域。
列举禁令的行为命中
-/
def check_01e2342ef382_22 : Rule :=
  ⟨"下列区域不得携带犬只进入：", .prohibited, ["禁止养犬区", "体育场馆、博物馆、展览馆、科技馆、美术馆、青少年宫、图书馆、影剧院、游乐场、歌舞厅等公共文化体育和娱乐场所", "学生上学、放学高峰期幼儿园、中小学校门口", "候车（机、船）室，小型出租汽车以外的公共交通工具", "法律、法规规定的其他公共区域"]⟩
theorem rule_01e2342ef382_22 (e : Evidence) :
    confirmed check_01e2342ef382_22 e = true ↔ e.sameCase = true ∧ e.common check_01e2342ef382_22.head = .yes ∧
      (∃ s ∈ check_01e2342ef382_22.items, matched check_01e2342ef382_22 e s = true) ∧
      (requiresAll check_01e2342ef382_22.mode = true → ∀ s ∈ check_01e2342ef382_22.items, accounted check_01e2342ef382_22 e s = true) :=
  confirmed_iff check_01e2342ef382_22 e
set_option maxRecDepth 4096 in
example : tests check_01e2342ef382_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
