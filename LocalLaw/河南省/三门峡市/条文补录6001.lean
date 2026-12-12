import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第十五条（节选）　传统建筑、古路古桥、古井古寨、古树名木等应当保持原有的传统格局和历史风貌，不得改变与其相互依存的自然景观和环境。
同案履行及禁止核对
-/
def check_f9f1e2a64f0d_15 : Rule :=
  ⟨"传统建筑、古路古桥、古井古寨、古树名木等应当", "保持原有的传统格局和历史风貌", "不得", "改变与其相互依存的自然景观和环境", .mustNot⟩
theorem rule_f9f1e2a64f0d_15 (e : Evidence) :
    review check_f9f1e2a64f0d_15 e = .met ↔ complete check_f9f1e2a64f0d_15 e :=
  met_iff check_f9f1e2a64f0d_15 e
example : tests check_f9f1e2a64f0d_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第十二条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当保持大气污染防治设施的正常使用，不得擅自拆除、闲置。
同案履行及禁止核对
-/
def check_6706978b09b5_12 : Rule :=
  ⟨"向大气排放污染物的企业事业单位和其他生产经营者，应当", "保持大气污染防治设施的正常使用", "不得", "擅自拆除、闲置", .mustNot⟩
theorem rule_6706978b09b5_12 (e : Evidence) :
    review check_6706978b09b5_12 e = .met ↔ complete check_6706978b09b5_12 e :=
  met_iff check_6706978b09b5_12 e
example : tests check_6706978b09b5_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第三十三条（节选）　进入城市道路的货运机动车应当保持车体清洁，不得带泥、土等易扬尘物质行驶。
同案履行及禁止核对
-/
def check_6706978b09b5_33 : Rule :=
  ⟨"进入城市道路的货运机动车应当", "保持车体清洁", "不得", "带泥、土等易扬尘物质行驶", .mustNot⟩
theorem rule_6706978b09b5_33 (e : Evidence) :
    review check_6706978b09b5_33 e = .met ↔ complete check_6706978b09b5_33 e :=
  met_iff check_6706978b09b5_33 e
example : tests check_6706978b09b5_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第七条（节选）　山体权属单位、管理单位、承包人和使用人等应当履行保护山体的义务，接受所在地人民政府以及有关部门的监督管理。
并列行动分别核对
-/
def check_1f33dbecf7bf_7 : Rule :=
  ⟨"山体权属单位、管理单位、承包人和使用人等应当", "履行保护山体的义务", "", "接受所在地人民政府以及有关部门的监督管理", .must⟩
theorem rule_1f33dbecf7bf_7 (e : Evidence) :
    review check_1f33dbecf7bf_7 e = .met ↔ complete check_1f33dbecf7bf_7 e :=
  met_iff check_1f33dbecf7bf_7 e
example : tests check_1f33dbecf7bf_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
