import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第三十条（节选）　市、县（区）人民政府应当对有关部门执行本条例情况进行监督，并将执行情况纳入政府目标管理和绩效考核内容。
同案两步履行核对
-/
def check_07ae270b0e0c_30 : Rule :=
  ⟨"市、县（区）人民政府应当", "对有关部门执行本条例情况进行监督", "并", "将执行情况纳入政府目标管理和绩效考核内容", .must⟩
theorem rule_07ae270b0e0c_30 (e : Evidence) :
    review check_07ae270b0e0c_30 e = .met ↔ complete check_07ae270b0e0c_30 e :=
  met_iff check_07ae270b0e0c_30 e
example : tests check_07ae270b0e0c_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第二十二条（节选）　露天停车场的场地、通道应当硬化、绿化或者透水铺装，并采取洒水、冲洗等防尘措施。
同案两步履行核对
-/
def check_c89daa6b24a1_22 : Rule :=
  ⟨"露天停车场的场地、通道应当", "硬化、绿化或者透水铺装", "并", "采取洒水、冲洗等防尘措施", .must⟩
theorem rule_c89daa6b24a1_22 (e : Evidence) :
    review check_c89daa6b24a1_22 e = .met ↔ complete check_c89daa6b24a1_22 e :=
  met_iff check_c89daa6b24a1_22 e
example : tests check_c89daa6b24a1_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
