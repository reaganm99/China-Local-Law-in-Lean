import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第七条（节选）　传统村落所在地村民委员会应当做好下列工作：（一）参与传统村落保护发展规划的编制与实施；（二）将传统村落保护发展规划的保护要求纳入村规民约；（三）对有损毁危险的传统建筑进行登记，对已经坍塌、散落的传统建筑构件进行收集、保护，并及时向乡镇人民政府、街道办事处报告；（四）协助做好消防安全工作；（五）劝阻、制止违反传统村落保护规定的行为，并及时向乡镇人民政府、街道办事处报告；（六）做好传统村落保护的其他工作。
连续编号分项核对·逐项要求的履行记录
-/
def check_1cb0576e86c9_7 : Rule :=
  ⟨"传统村落所在地村民委员会应当做好下列工作：", .duty, ["参与传统村落保护发展规划的编制与实施", "将传统村落保护发展规划的保护要求纳入村规民约", "对有损毁危险的传统建筑进行登记，对已经坍塌、散落的传统建筑构件进行收集、保护，并及时向乡镇人民政府、街道办事处报告", "协助做好消防安全工作", "劝阻、制止违反传统村落保护规定的行为，并及时向乡镇人民政府、街道办事处报告", "做好传统村落保护的其他工作"]⟩
theorem rule_1cb0576e86c9_7 (e : Evidence) :
    confirmed check_1cb0576e86c9_7 e = true ↔ e.sameCase = true ∧ e.common check_1cb0576e86c9_7.head = .yes ∧
      (∃ s ∈ check_1cb0576e86c9_7.items, matched check_1cb0576e86c9_7 e s = true) ∧
      (requiresAll check_1cb0576e86c9_7.mode = true → ∀ s ∈ check_1cb0576e86c9_7.items, accounted check_1cb0576e86c9_7 e s = true) :=
  confirmed_iff check_1cb0576e86c9_7 e
set_option maxRecDepth 4096 in
example : tests check_1cb0576e86c9_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第二十七条（节选）　政务服务中心、便民服务中心应当结合本地实际，为申请人提供以下便利服务：（一）提供自助、预约、合理延时等服务；（二）为军人、老年人、残疾人等特殊群体提供绿色通道等服务；（三）为确实行动不便的群众提供上门服务。
连续编号分项核对·逐项要求的履行记录
-/
def check_2ddb49be5c22_27 : Rule :=
  ⟨"政务服务中心、便民服务中心应当结合本地实际，为申请人提供以下便利服务：", .duty, ["提供自助、预约、合理延时等服务", "为军人、老年人、残疾人等特殊群体提供绿色通道等服务", "为确实行动不便的群众提供上门服务"]⟩
theorem rule_2ddb49be5c22_27 (e : Evidence) :
    confirmed check_2ddb49be5c22_27 e = true ↔ e.sameCase = true ∧ e.common check_2ddb49be5c22_27.head = .yes ∧
      (∃ s ∈ check_2ddb49be5c22_27.items, matched check_2ddb49be5c22_27 e s = true) ∧
      (requiresAll check_2ddb49be5c22_27.mode = true → ∀ s ∈ check_2ddb49be5c22_27.items, accounted check_2ddb49be5c22_27 e s = true) :=
  confirmed_iff check_2ddb49be5c22_27 e
set_option maxRecDepth 4096 in
example : tests check_2ddb49be5c22_27 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第九条（节选）　公民应当文明出行，自觉遵守下列规定：（一）驾驶机动车不得违规变道、不得加塞，低速通过扬尘、积水路段；机动车驾驶人、乘坐人下车时，注意观察车辆侧后方通行状况，避免妨碍他人通行；（二）非机动车不加装遮阳篷（伞）；电动自行车驾驶人、乘坐人应当佩戴安全头盔；（三）文明规范使用共享交通工具，不得故意破坏，不得私自占用；（四）行人横过道路时不翻越交通护栏，不在行车道内停留、嬉戏或者进行其他妨碍交通安全的活动；（五）驾驶机动车、非机动车或者行人横过道路时，不浏览手机等电子设备；（六）规范有序停放车辆，不占用机动车道、非机动车道、人行道、应急车道、公交站点等；（七）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_7455332e5ef5_9 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列规定：", .duty, ["驾驶机动车不得违规变道、不得加塞，低速通过扬尘、积水路段；机动车驾驶人、乘坐人下车时，注意观察车辆侧后方通行状况，避免妨碍他人通行", "非机动车不加装遮阳篷（伞）；电动自行车驾驶人、乘坐人应当佩戴安全头盔", "文明规范使用共享交通工具，不得故意破坏，不得私自占用", "行人横过道路时不翻越交通护栏，不在行车道内停留、嬉戏或者进行其他妨碍交通安全的活动", "驾驶机动车、非机动车或者行人横过道路时，不浏览手机等电子设备", "规范有序停放车辆，不占用机动车道、非机动车道、人行道、应急车道、公交站点等", "法律、法规的其他规定"]⟩
theorem rule_7455332e5ef5_9 (e : Evidence) :
    confirmed check_7455332e5ef5_9 e = true ↔ e.sameCase = true ∧ e.common check_7455332e5ef5_9.head = .yes ∧
      (∃ s ∈ check_7455332e5ef5_9.items, matched check_7455332e5ef5_9 e s = true) ∧
      (requiresAll check_7455332e5ef5_9.mode = true → ∀ s ∈ check_7455332e5ef5_9.items, accounted check_7455332e5ef5_9 e s = true) :=
  confirmed_iff check_7455332e5ef5_9 e
set_option maxRecDepth 4096 in
example : tests check_7455332e5ef5_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
