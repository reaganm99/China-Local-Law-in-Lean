import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第四十一条（节选）　本市实施下列措施，促进年轻一代民营企业家健康成长：（一）建立年轻一代民营企业家培养人才库；（二）开展理想信念、国情省情市情、能力提升等教育；（三）其他促进年轻一代民营企业家健康成长的措施。
连续编号分项核对·列举事项的分项归属
-/
def check_9fe79acee7f5_41 : Rule :=
  ⟨"本市实施下列措施，促进年轻一代民营企业家健康成长：", .candidate, ["建立年轻一代民营企业家培养人才库", "开展理想信念、国情省情市情、能力提升等教育", "其他促进年轻一代民营企业家健康成长的措施"]⟩
theorem rule_9fe79acee7f5_41 (e : Evidence) :
    confirmed check_9fe79acee7f5_41 e = true ↔ e.sameCase = true ∧ e.common check_9fe79acee7f5_41.head = .yes ∧
      (∃ s ∈ check_9fe79acee7f5_41.items, matched check_9fe79acee7f5_41 e s = true) ∧
      (requiresAll check_9fe79acee7f5_41.mode = true → ∀ s ∈ check_9fe79acee7f5_41.items, accounted check_9fe79acee7f5_41 e s = true) :=
  confirmed_iff check_9fe79acee7f5_41 e
set_option maxRecDepth 4096 in
example : tests check_9fe79acee7f5_41 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第十九条（节选）　具有本市户籍并居住在本市的老年人按照下列规定享受由政府提供的服务：（一）重点优抚对象家庭成员、人体器官捐献人家庭成员、最低生活保障家庭成员、最低生活保障边缘家庭成员中的重度失能失智老年人，每月可以享受不少于四十五小时的免费居家养老服务；中度失能失智老年人，每月可以享受不少于三十小时的免费居家养老服务；（二）赡养人死亡或者伤病残无力进行赡养的重度失能失智老年人，每月可以享受不少于四十五小时的免费居家养老服务；中度失能失智老年人，每月可以享受不少于三十小时的免费居家养老服务；（三）县级以上人民政府确定的其他居家养老服务。
连续编号分项核对·列举事项的分项归属
-/
def check_bbae76bc49ab_19 : Rule :=
  ⟨"具有本市户籍并居住在本市的老年人按照下列规定享受由政府提供的服务：", .candidate, ["重点优抚对象家庭成员、人体器官捐献人家庭成员、最低生活保障家庭成员、最低生活保障边缘家庭成员中的重度失能失智老年人，每月可以享受不少于四十五小时的免费居家养老服务；中度失能失智老年人，每月可以享受不少于三十小时的免费居家养老服务", "赡养人死亡或者伤病残无力进行赡养的重度失能失智老年人，每月可以享受不少于四十五小时的免费居家养老服务；中度失能失智老年人，每月可以享受不少于三十小时的免费居家养老服务", "县级以上人民政府确定的其他居家养老服务"]⟩
theorem rule_bbae76bc49ab_19 (e : Evidence) :
    confirmed check_bbae76bc49ab_19 e = true ↔ e.sameCase = true ∧ e.common check_bbae76bc49ab_19.head = .yes ∧
      (∃ s ∈ check_bbae76bc49ab_19.items, matched check_bbae76bc49ab_19 e s = true) ∧
      (requiresAll check_bbae76bc49ab_19.mode = true → ∀ s ∈ check_bbae76bc49ab_19.items, accounted check_bbae76bc49ab_19 e s = true) :=
  confirmed_iff check_bbae76bc49ab_19 e
set_option maxRecDepth 4096 in
example : tests check_bbae76bc49ab_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第三十一条（节选）　禁止从事下列危及城镇排水设施安全的活动：（一）擅自启闭城镇排水设施闸门；（二）从城镇排水设施内截流取水；（三）法律、法规、规章规定的其他禁止行为。
连续编号分项核对·列举禁令的行为命中
-/
def check_dc034aa30139_31 : Rule :=
  ⟨"禁止从事下列危及城镇排水设施安全的活动：", .prohibited, ["擅自启闭城镇排水设施闸门", "从城镇排水设施内截流取水", "法律、法规、规章规定的其他禁止行为"]⟩
theorem rule_dc034aa30139_31 (e : Evidence) :
    confirmed check_dc034aa30139_31 e = true ↔ e.sameCase = true ∧ e.common check_dc034aa30139_31.head = .yes ∧
      (∃ s ∈ check_dc034aa30139_31.items, matched check_dc034aa30139_31 e s = true) ∧
      (requiresAll check_dc034aa30139_31.mode = true → ∀ s ∈ check_dc034aa30139_31.items, accounted check_dc034aa30139_31 e s = true) :=
  confirmed_iff check_dc034aa30139_31 e
set_option maxRecDepth 4096 in
example : tests check_dc034aa30139_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《温州市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce3cd5b409bc
原文节选
第九条（节选）　荣誉市民享有下列礼遇：（一）应邀参加本市重要会议、重大活动；（二）在温州客运口岸出入境时，主管部门根据有关单位的申请依法给予通关的便利；（三）在医疗保障、子女教育、公共服务等方面享受本市规定的相关待遇；（四）本市规定的其他礼遇。
连续编号分项核对·列举事项的分项归属
-/
def check_3539a86ca16b_9 : Rule :=
  ⟨"荣誉市民享有下列礼遇：", .candidate, ["应邀参加本市重要会议、重大活动", "在温州客运口岸出入境时，主管部门根据有关单位的申请依法给予通关的便利", "在医疗保障、子女教育、公共服务等方面享受本市规定的相关待遇", "本市规定的其他礼遇"]⟩
theorem rule_3539a86ca16b_9 (e : Evidence) :
    confirmed check_3539a86ca16b_9 e = true ↔ e.sameCase = true ∧ e.common check_3539a86ca16b_9.head = .yes ∧
      (∃ s ∈ check_3539a86ca16b_9.items, matched check_3539a86ca16b_9 e s = true) ∧
      (requiresAll check_3539a86ca16b_9.mode = true → ∀ s ∈ check_3539a86ca16b_9.items, accounted check_3539a86ca16b_9 e s = true) :=
  confirmed_iff check_3539a86ca16b_9 e
set_option maxRecDepth 4096 in
example : tests check_3539a86ca16b_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第三十九条（节选）　轨道交通控制保护区应当按照下列标准设立：（一）地下车站和隧道结构外边线外侧五十米内；（二）地面车站和地面线路、高架车站和高架线路结构外边线外侧三十米内；（三）变电站、出入口、通风亭（井）、冷却塔、控制中心、直升电梯等建（构）筑物的结构外边线和车辆段（停车场）用地范围外侧十米内；（四）过海、过江隧道和桥梁的结构外边线外侧一百米内。
连续编号分项核对·列举事项的分项归属
-/
def check_c206b574bfef_39 : Rule :=
  ⟨"轨道交通控制保护区应当按照下列标准设立：", .candidate, ["地下车站和隧道结构外边线外侧五十米内", "地面车站和地面线路、高架车站和高架线路结构外边线外侧三十米内", "变电站、出入口、通风亭（井）、冷却塔、控制中心、直升电梯等建（构）筑物的结构外边线和车辆段（停车场）用地范围外侧十米内", "过海、过江隧道和桥梁的结构外边线外侧一百米内"]⟩
theorem rule_c206b574bfef_39 (e : Evidence) :
    confirmed check_c206b574bfef_39 e = true ↔ e.sameCase = true ∧ e.common check_c206b574bfef_39.head = .yes ∧
      (∃ s ∈ check_c206b574bfef_39.items, matched check_c206b574bfef_39 e s = true) ∧
      (requiresAll check_c206b574bfef_39.mode = true → ∀ s ∈ check_c206b574bfef_39.items, accounted check_c206b574bfef_39 e s = true) :=
  confirmed_iff check_c206b574bfef_39 e
set_option maxRecDepth 4096 in
example : tests check_c206b574bfef_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
