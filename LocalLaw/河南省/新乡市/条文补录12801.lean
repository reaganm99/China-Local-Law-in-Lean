import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第十条（节选）　在卫辉市、辉县市、凤泉区下列区域范围内，禁止新建矿山项目：（一）南太行旅游度假区规划区范围内；（二）新乡市山水林田湖草一体化生态城规划区范围内；（三）特定生态保护红线范围内；（四）法律、法规规定的其他禁止开采区域。
列举禁令的行为命中
-/
def check_01f1c77c94f8_10 : Rule :=
  ⟨"在卫辉市、辉县市、凤泉区下列区域范围内，禁止新建矿山项目：", .prohibited, ["南太行旅游度假区规划区范围内", "新乡市山水林田湖草一体化生态城规划区范围内", "特定生态保护红线范围内", "法律、法规规定的其他禁止开采区域"]⟩
theorem rule_01f1c77c94f8_10 (e : Evidence) :
    confirmed check_01f1c77c94f8_10 e = true ↔ e.sameCase = true ∧ e.common check_01f1c77c94f8_10.head = .yes ∧
      (∃ s ∈ check_01f1c77c94f8_10.items, matched check_01f1c77c94f8_10 e s = true) ∧
      (requiresAll check_01f1c77c94f8_10.mode = true → ∀ s ∈ check_01f1c77c94f8_10.items, accounted check_01f1c77c94f8_10 e s = true) :=
  confirmed_iff check_01f1c77c94f8_10 e
set_option maxRecDepth 4096 in
example : tests check_01f1c77c94f8_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第十三条（节选）　倡导简约适度、绿色低碳的生活方式：（一）节约粮食，就餐消费时适量点餐；（二）低碳生活，优先使用可降解、可循环利用的产品；（三）绿色出行，优先选择步行、骑行或者乘坐公共交通工具出行；（四）移风易俗，节地生态安葬，采用敬献鲜花等方式文明祭祀；（五）积极参与全民健身、全民阅读等活动；（六）法律、法规倡导的其他文明行为。
列举事项的分项归属
-/
def check_7455332e5ef5_13 : Rule :=
  ⟨"倡导简约适度、绿色低碳的生活方式：", .candidate, ["节约粮食，就餐消费时适量点餐", "低碳生活，优先使用可降解、可循环利用的产品", "绿色出行，优先选择步行、骑行或者乘坐公共交通工具出行", "移风易俗，节地生态安葬，采用敬献鲜花等方式文明祭祀", "积极参与全民健身、全民阅读等活动", "法律、法规倡导的其他文明行为"]⟩
theorem rule_7455332e5ef5_13 (e : Evidence) :
    confirmed check_7455332e5ef5_13 e = true ↔ e.sameCase = true ∧ e.common check_7455332e5ef5_13.head = .yes ∧
      (∃ s ∈ check_7455332e5ef5_13.items, matched check_7455332e5ef5_13 e s = true) ∧
      (requiresAll check_7455332e5ef5_13.mode = true → ∀ s ∈ check_7455332e5ef5_13.items, accounted check_7455332e5ef5_13 e s = true) :=
  confirmed_iff check_7455332e5ef5_13 e
set_option maxRecDepth 4096 in
example : tests check_7455332e5ef5_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
