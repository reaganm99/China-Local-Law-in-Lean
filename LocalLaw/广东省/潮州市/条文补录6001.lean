import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第十九条（节选）　在城市道路行驶的交通运输工具，应当保持外形完好、车身整洁，不得带泥行驶污染环境。
同案履行及禁止核对
-/
def check_33d3ab6c70fc_19 : Rule :=
  ⟨"在城市道路行驶的交通运输工具，应当", "保持外形完好、车身整洁", "不得", "带泥行驶污染环境", .mustNot⟩
theorem rule_33d3ab6c70fc_19 (e : Evidence) :
    review check_33d3ab6c70fc_19 e = .met ↔ complete check_33d3ab6c70fc_19 e :=
  met_iff check_33d3ab6c70fc_19 e
example : tests check_33d3ab6c70fc_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第十一条（节选）　道路和管线铺设施工应当符合本条例第十条的规定要求，并根据施工作业方式采取有效的防尘措施。
同案两步履行核对
-/
def check_d550d5eb17b2_11 : Rule :=
  ⟨"道路和管线铺设施工应当", "符合本条例第十条的规定要求", "并", "根据施工作业方式采取有效的防尘措施", .must⟩
theorem rule_d550d5eb17b2_11 (e : Evidence) :
    review check_d550d5eb17b2_11 e = .met ↔ complete check_d550d5eb17b2_11 e :=
  met_iff check_d550d5eb17b2_11 e
example : tests check_d550d5eb17b2_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第二十四条（节选）　在韩江流域内航行、停泊或者进行相关作业的船舶，应当配备防污设备和器材，并保持良好的技术状态。
同案两步履行核对
-/
def check_2c098f55f5e7_24 : Rule :=
  ⟨"在韩江流域内航行、停泊或者进行相关作业的船舶，应当", "配备防污设备和器材", "并", "保持良好的技术状态", .must⟩
theorem rule_2c098f55f5e7_24 (e : Evidence) :
    review check_2c098f55f5e7_24 e = .met ↔ complete check_2c098f55f5e7_24 e :=
  met_iff check_2c098f55f5e7_24 e
example : tests check_2c098f55f5e7_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
