import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第二十一条（节选）　自治州、县（市）人民政府应当采取以下措施完善基础设施，降低市场主体经营成本：（一）编制多式联运发展专项规划，统筹推进铁路、公路、水运、航空基础设施无缝衔接，完善多式联运体系与物流园区配套；（二）支持鼓励使用节能运输车辆、标准化载具；（三）支持“互联网+货运”新业态发展，探索城市共同配送模式。
按项核对办理要求
-/
def check_d25c599932f0_21 : Rule :=
  ⟨"自治州、县（市）人民政府应当采取以下措施完善基础设施，降低市场主体经营成本：", .duty, ["编制多式联运发展专项规划，统筹推进铁路、公路、水运、航空基础设施无缝衔接，完善多式联运体系与物流园区配套", "支持鼓励使用节能运输车辆、标准化载具", "支持“互联网+货运”新业态发展，探索城市共同配送模式"]⟩
theorem rule_d25c599932f0_21 (i : Nat) (e : Evidence) :
    review check_d25c599932f0_21 i e = positive check_d25c599932f0_21.mode ↔
    e.scope check_d25c599932f0_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d25c599932f0_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d25c599932f0_21 i e
example : tests check_d25c599932f0_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第五十条（节选）　住房城乡建设或者其他城市市容和环境卫生主管部门以及有关行政执法部门在执法过程中，依法可以采取以下取证措施：（一）进入现场进行检查、勘查（验），要求相关单位和个人说明情况，提供有关资料；（二）查阅、调阅、复制、拍摄有关证据材料；（三）法律法规规定的其他取证措施。
按项核对可选方式
-/
def check_5fbb5c80a713_50 : Rule :=
  ⟨"住房城乡建设或者其他城市市容和环境卫生主管部门以及有关行政执法部门在执法过程中，依法可以采取以下取证措施：", .option, ["进入现场进行检查、勘查（验），要求相关单位和个人说明情况，提供有关资料", "查阅、调阅、复制、拍摄有关证据材料", "法律法规规定的其他取证措施"]⟩
theorem rule_5fbb5c80a713_50 (i : Nat) (e : Evidence) :
    review check_5fbb5c80a713_50 i e = positive check_5fbb5c80a713_50.mode ↔
    e.scope check_5fbb5c80a713_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5fbb5c80a713_50 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5fbb5c80a713_50 i e
example : tests check_5fbb5c80a713_50 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第十六条（节选）　驾驶电动自行车上道路行驶，应当遵守下列通行规定：（一）驾驶人年满十六周岁；（二）驾驶人和搭载人员按照规定佩戴安全头盔；（三）在非机动车道内行驶，未设置非机动车道的靠右行驶；（四）遵守交通信号灯、标志标线，服从交通管理；（五）法律、法规的其他通行规定。
按项核对办理要求
-/
def check_023a6a3a325c_16 : Rule :=
  ⟨"驾驶电动自行车上道路行驶，应当遵守下列通行规定：", .duty, ["驾驶人年满十六周岁", "驾驶人和搭载人员按照规定佩戴安全头盔", "在非机动车道内行驶，未设置非机动车道的靠右行驶", "遵守交通信号灯、标志标线，服从交通管理", "法律、法规的其他通行规定"]⟩
theorem rule_023a6a3a325c_16 (i : Nat) (e : Evidence) :
    review check_023a6a3a325c_16 i e = positive check_023a6a3a325c_16.mode ↔
    e.scope check_023a6a3a325c_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_023a6a3a325c_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_023a6a3a325c_16 i e
example : tests check_023a6a3a325c_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
