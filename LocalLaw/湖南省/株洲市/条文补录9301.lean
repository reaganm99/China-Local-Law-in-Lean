import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第十四条（节选）　符合下列条件之一的工业遗存，可以依法认定为工业遗产：（一）反映企业在相应时期内具有稀缺性、唯一性，在县域以上区域内具有较大影响的；（二）某一时期在县域以上区域同行业内具有代表性或者先进性的；（三）与重要历史进程、历史事件、历史人物有关或者承载民族认同感、地域归属感，具有明显集体记忆和情感联系的；（四）反映轨道交通、航空、冶炼、冶金、化工、烟花鞭炮、陶瓷、建材、纺织等株洲特色工业文明发展历程的；（五）具有时代特征和工业风貌特色，代表性建筑本体尚存、建筑格局完整或者建筑技术领先的；（六）具有较高价值的生产工艺流程、手工技能、原料配方、经营管理模式；（七）商标、商号在县域以上区域内著名的；（八）为株洲工业发展作出突出贡献的杰出人物的旧居、相关实物及相关事迹资料；（九）其他可以认定为工业遗产的。
按项核对择一事由
-/
def check_3914d4ff0e53_14 : Rule :=
  ⟨"符合下列条件之一的工业遗存，可以依法认定为工业遗产：", .trigger, ["反映企业在相应时期内具有稀缺性、唯一性，在县域以上区域内具有较大影响的", "某一时期在县域以上区域同行业内具有代表性或者先进性的", "与重要历史进程、历史事件、历史人物有关或者承载民族认同感、地域归属感，具有明显集体记忆和情感联系的", "反映轨道交通、航空、冶炼、冶金、化工、烟花鞭炮、陶瓷、建材、纺织等株洲特色工业文明发展历程的", "具有时代特征和工业风貌特色，代表性建筑本体尚存、建筑格局完整或者建筑技术领先的", "具有较高价值的生产工艺流程、手工技能、原料配方、经营管理模式", "商标、商号在县域以上区域内著名的", "为株洲工业发展作出突出贡献的杰出人物的旧居、相关实物及相关事迹资料", "其他可以认定为工业遗产的"]⟩
theorem rule_3914d4ff0e53_14 (i : Nat) (e : Evidence) :
    review check_3914d4ff0e53_14 i e = positive check_3914d4ff0e53_14.mode ↔
    e.scope check_3914d4ff0e53_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3914d4ff0e53_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3914d4ff0e53_14 i e
example : tests check_3914d4ff0e53_14 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第三条（节选）　海绵城市建设应当立足构建良好的山水城关系，保护自然地形地貌和自然水系，逐步实现以下目标：（一）雨水年径流总量控制率符合规划确定的指标要求；（二）城市排水防涝设施完善，消除城市易涝点；（三）雨水、污水实现分流，雨水径流污染得到有效控制，消除城市黑臭水体；（四）城市河湖、湿地、坑塘、沟渠等水体得到保护和恢复，水环境质量明显改善，汇入湘江的水质达标。
按项核对办理要求
-/
def check_7d8ce92a3769_3 : Rule :=
  ⟨"海绵城市建设应当立足构建良好的山水城关系，保护自然地形地貌和自然水系，逐步实现以下目标：", .duty, ["雨水年径流总量控制率符合规划确定的指标要求", "城市排水防涝设施完善，消除城市易涝点", "雨水、污水实现分流，雨水径流污染得到有效控制，消除城市黑臭水体", "城市河湖、湿地、坑塘、沟渠等水体得到保护和恢复，水环境质量明显改善，汇入湘江的水质达标"]⟩
theorem rule_7d8ce92a3769_3 (i : Nat) (e : Evidence) :
    review check_7d8ce92a3769_3 i e = positive check_7d8ce92a3769_3.mode ↔
    e.scope check_7d8ce92a3769_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7d8ce92a3769_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7d8ce92a3769_3 i e
example : tests check_7d8ce92a3769_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
