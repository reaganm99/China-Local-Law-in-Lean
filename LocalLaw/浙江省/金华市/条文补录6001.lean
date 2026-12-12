import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文节选
第六条（节选）　金华双龙风景名胜区规划是金华双龙风景名胜区建设、保护、利用和管理的依据，任何单位和个人应当严格执行，不得擅自修改。
同案履行及禁止核对
-/
def check_acbe2022b5f8_6 : Rule :=
  ⟨"金华双龙风景名胜区规划是金华双龙风景名胜区建设、保护、利用和管理的依据，任何单位和个人应当", "严格执行", "不得", "擅自修改", .mustNot⟩
theorem rule_acbe2022b5f8_6 (e : Evidence) :
    review check_acbe2022b5f8_6 e = .met ↔ complete check_acbe2022b5f8_6 e :=
  met_iff check_acbe2022b5f8_6 e
example : tests check_acbe2022b5f8_6 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第二十一条（节选）　传统建筑、河塘水系、古桥古井古道、古树名木等应当保持原有的传统格局和风貌，不得改变与其相互依存的自然景观和环境。
同案履行及禁止核对
-/
def check_caf39de3900f_21 : Rule :=
  ⟨"传统建筑、河塘水系、古桥古井古道、古树名木等应当", "保持原有的传统格局和风貌", "不得", "改变与其相互依存的自然景观和环境", .mustNot⟩
theorem rule_caf39de3900f_21 (e : Evidence) :
    review check_caf39de3900f_21 e = .met ↔ complete check_caf39de3900f_21 e :=
  met_iff check_caf39de3900f_21 e
example : tests check_caf39de3900f_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第二十六条（节选）　物业管理用房应当是地面以上的非居住房屋，并位于住宅小区中心区域或者出入口附近。
同案两步履行核对
-/
def check_9d30557dfcb1_26 : Rule :=
  ⟨"物业管理用房应当", "是地面以上的非居住房屋", "并", "位于住宅小区中心区域或者出入口附近", .must⟩
theorem rule_9d30557dfcb1_26 (e : Evidence) :
    review check_9d30557dfcb1_26 e = .met ↔ complete check_9d30557dfcb1_26 e :=
  met_iff check_9d30557dfcb1_26 e
example : tests check_9d30557dfcb1_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
