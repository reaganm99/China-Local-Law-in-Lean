import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第十五条（节选）　城乡社区、行政村和网格应当在辖区显著位置公示网格名称、网格管辖范围、网格员职责、网格员姓名和联系方式等信息，并及时更新。
同案两步履行核对
-/
def check_2e5a840703cc_15 : Rule :=
  ⟨"城乡社区、行政村和网格应当", "在辖区显著位置公示网格名称、网格管辖范围、网格员职责、网格员姓名和联系方式等信息", "并", "及时更新", .must⟩
theorem rule_2e5a840703cc_15 (e : Evidence) :
    review check_2e5a840703cc_15 e = .met ↔ complete check_2e5a840703cc_15 e :=
  met_iff check_2e5a840703cc_15 e
example : tests check_2e5a840703cc_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第二十条（节选）　首次业主大会会议应当通过业主大会议事规则、管理规约、业主委员会选举办法、业主委员会工作规则，并选举产生业主委员会委员和候补委员。
同案两步履行核对
-/
def check_1d5ed61d42c6_20 : Rule :=
  ⟨"首次业主大会会议应当", "通过业主大会议事规则、管理规约、业主委员会选举办法、业主委员会工作规则", "并", "选举产生业主委员会委员和候补委员", .must⟩
theorem rule_1d5ed61d42c6_20 (e : Evidence) :
    review check_1d5ed61d42c6_20 e = .met ↔ complete check_1d5ed61d42c6_20 e :=
  met_iff check_1d5ed61d42c6_20 e
example : tests check_1d5ed61d42c6_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
