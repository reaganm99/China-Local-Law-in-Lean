import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第六十一条（节选）　质询案的范围：（一）有关实施宪法、法律、行政法规和地方性法规方面的问题；（二）有关贯彻国家方针、政策方面的问题；（三）有关重大决策和工作方面的问题；（四）有关重大失职和渎职的问题；（五）其他需要质询的事项。
列举事项的分项归属
-/
def check_ba56b5dabdff_61 : Rule :=
  ⟨"质询案的范围：", .candidate, ["有关实施宪法、法律、行政法规和地方性法规方面的问题", "有关贯彻国家方针、政策方面的问题", "有关重大决策和工作方面的问题", "有关重大失职和渎职的问题", "其他需要质询的事项"]⟩
theorem rule_ba56b5dabdff_61 (e : Evidence) :
    confirmed check_ba56b5dabdff_61 e = true ↔ e.sameCase = true ∧ e.common check_ba56b5dabdff_61.head = .yes ∧
      (∃ s ∈ check_ba56b5dabdff_61.items, matched check_ba56b5dabdff_61 e s = true) ∧
      (requiresAll check_ba56b5dabdff_61.mode = true → ∀ s ∈ check_ba56b5dabdff_61.items, accounted check_ba56b5dabdff_61 e s = true) :=
  confirmed_iff check_ba56b5dabdff_61 e
set_option maxRecDepth 4096 in
example : tests check_ba56b5dabdff_61 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第二十六条（节选）　下列房屋不得出租：（一）属于违法建筑的；（二）不符合安全、防灾等工程建设强制性标准的；（三）违反规定改变房屋使用性质的；（四）法律、法规规定禁止出租的其他情形。
列举禁令的行为命中
-/
def check_264a0976f5e9_26 : Rule :=
  ⟨"下列房屋不得出租：", .prohibited, ["属于违法建筑的", "不符合安全、防灾等工程建设强制性标准的", "违反规定改变房屋使用性质的", "法律、法规规定禁止出租的其他情形"]⟩
theorem rule_264a0976f5e9_26 (e : Evidence) :
    confirmed check_264a0976f5e9_26 e = true ↔ e.sameCase = true ∧ e.common check_264a0976f5e9_26.head = .yes ∧
      (∃ s ∈ check_264a0976f5e9_26.items, matched check_264a0976f5e9_26 e s = true) ∧
      (requiresAll check_264a0976f5e9_26.mode = true → ∀ s ∈ check_264a0976f5e9_26.items, accounted check_264a0976f5e9_26 e s = true) :=
  confirmed_iff check_264a0976f5e9_26 e
set_option maxRecDepth 4096 in
example : tests check_264a0976f5e9_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第二十八条（节选）　城市公园管理，应达到下列要求：(一)环境卫生清新、整洁;(二)植物长势良好;(三)建筑物、构筑物外观完好、美观;(四)设施完备;(五)水体达到景观用水标准，并保持一定水位;(六)公共厕所布局合理，保持清洁;(七)冬季冰雪清理及时，主要道路广场无残冰积雪。
逐项要求的履行记录
-/
def check_0b4d06f02c98_28 : Rule :=
  ⟨"城市公园管理，应达到下列要求：", .duty, ["环境卫生清新、整洁", "植物长势良好", "建筑物、构筑物外观完好、美观", "设施完备", "水体达到景观用水标准，并保持一定水位", "公共厕所布局合理，保持清洁", "冬季冰雪清理及时，主要道路广场无残冰积雪"]⟩
theorem rule_0b4d06f02c98_28 (e : Evidence) :
    confirmed check_0b4d06f02c98_28 e = true ↔ e.sameCase = true ∧ e.common check_0b4d06f02c98_28.head = .yes ∧
      (∃ s ∈ check_0b4d06f02c98_28.items, matched check_0b4d06f02c98_28 e s = true) ∧
      (requiresAll check_0b4d06f02c98_28.mode = true → ∀ s ∈ check_0b4d06f02c98_28.items, accounted check_0b4d06f02c98_28 e s = true) :=
  confirmed_iff check_0b4d06f02c98_28 e
set_option maxRecDepth 4096 in
example : tests check_0b4d06f02c98_28 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第八条（节选）　对预算初步方案进行初步审查的主要内容：（一）预算编制是否体现科学的发展观，坚持以人为本，统筹兼顾，确保重点；是否符合全市经济社会各项事业发展的实际情况；（二）预算编制是否符合法律、法规的规定和国家的财政经济政策；（三）预算编制是否坚持量入为出、收支平衡的原则；（四）预算收入增长是否与本市经济增长相适应；（五）预算支出是否保证公共支出的合理需要；（六）预备费是否按规定比例设置；（七）为实现预算拟采取的措施是否积极可行；（八）其他重要事项。
列举事项的分项归属
-/
def check_977e3322a93b_8 : Rule :=
  ⟨"对预算初步方案进行初步审查的主要内容：", .candidate, ["预算编制是否体现科学的发展观，坚持以人为本，统筹兼顾，确保重点；是否符合全市经济社会各项事业发展的实际情况", "预算编制是否符合法律、法规的规定和国家的财政经济政策", "预算编制是否坚持量入为出、收支平衡的原则", "预算收入增长是否与本市经济增长相适应", "预算支出是否保证公共支出的合理需要", "预备费是否按规定比例设置", "为实现预算拟采取的措施是否积极可行", "其他重要事项"]⟩
theorem rule_977e3322a93b_8 (e : Evidence) :
    confirmed check_977e3322a93b_8 e = true ↔ e.sameCase = true ∧ e.common check_977e3322a93b_8.head = .yes ∧
      (∃ s ∈ check_977e3322a93b_8.items, matched check_977e3322a93b_8 e s = true) ∧
      (requiresAll check_977e3322a93b_8.mode = true → ∀ s ∈ check_977e3322a93b_8.items, accounted check_977e3322a93b_8 e s = true) :=
  confirmed_iff check_977e3322a93b_8 e
set_option maxRecDepth 4096 in
example : tests check_977e3322a93b_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
