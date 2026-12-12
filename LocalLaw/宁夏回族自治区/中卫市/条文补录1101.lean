import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第二十二条（节选）　市、县（区）精神文明建设工作机构应当制定本行政区域公民文明公约，组织开展文明创建活动。
并列两项任务
-/
def check_3f5cbf1f075b_22 : Rule := ⟨"市、县（区）精神文明建设工作机构", "制定本行政区域公民文明公约", "组织开展文明创建活动", []⟩
theorem rule_3f5cbf1f075b_22 (x : Record) :
    review check_3f5cbf1f075b_22 x = .missing ↔ gap check_3f5cbf1f075b_22 x :=
  missing_iff check_3f5cbf1f075b_22 x
example : tests check_3f5cbf1f075b_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第二十七条（节选）　市、县（区）人民政府应当加强社会信用体系建设，健全守信联合激励和失信联合惩戒机制，提高全社会诚信意识和信用水平。
并列三项任务
-/
def check_3f5cbf1f075b_27 : Rule := ⟨"市、县（区）人民政府", "加强社会信用体系建设", "健全守信联合激励和失信联合惩戒机制", ["提高全社会诚信意识和信用水平"]⟩
theorem rule_3f5cbf1f075b_27 (x : Record) :
    review check_3f5cbf1f075b_27 x = .missing ↔ gap check_3f5cbf1f075b_27 x :=
  missing_iff check_3f5cbf1f075b_27 x
example : tests check_3f5cbf1f075b_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中卫市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
原文节选
第二十八条（节选）　公安机关、交通运输主管部门应当规范设置交通信号、标识，加强道路交通安全法律法规的宣传，依法维护交通秩序，提高公民的道路交通安全意识。
并列四项任务
-/
def check_3f5cbf1f075b_28 : Rule := ⟨"公安机关、交通运输主管部门", "规范设置交通信号、标识", "加强道路交通安全法律法规的宣传", ["依法维护交通秩序", "提高公民的道路交通安全意识"]⟩
theorem rule_3f5cbf1f075b_28 (x : Record) :
    review check_3f5cbf1f075b_28 x = .missing ↔ gap check_3f5cbf1f075b_28 x :=
  missing_iff check_3f5cbf1f075b_28 x
example : tests check_3f5cbf1f075b_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第十三条（节选）　市、县（区）人民政府应当建立灾害风险隐患排查机制、水沙调控和防洪调度机制，采取措施加快病险水库、淤地坝除险加固和提升改造，加强水工程联合调度，提高防御洪涝干旱等灾害的整体能力。
并列四项任务
-/
def check_0c516cd0c8c6_13 : Rule := ⟨"市、县（区）人民政府", "建立灾害风险隐患排查机制、水沙调控和防洪调度机制", "采取措施加快病险水库、淤地坝除险加固和提升改造", ["加强水工程联合调度", "提高防御洪涝干旱等灾害的整体能力"]⟩
theorem rule_0c516cd0c8c6_13 (x : Record) :
    review check_0c516cd0c8c6_13 x = .missing ↔ gap check_0c516cd0c8c6_13 x :=
  missing_iff check_0c516cd0c8c6_13 x
example : tests check_0c516cd0c8c6_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第八条（节选）　市、县（区）人民政府应当支持开展湿地保护的科学研究、技术开发、成果转化应用，提高湿地保护科技水平和管理能力。
并列两项任务
-/
def check_cbccb66906a4_8 : Rule := ⟨"市、县（区）人民政府", "支持开展湿地保护的科学研究、技术开发、成果转化应用", "提高湿地保护科技水平和管理能力", []⟩
theorem rule_cbccb66906a4_8 (x : Record) :
    review check_cbccb66906a4_8 x = .missing ↔ gap check_cbccb66906a4_8 x :=
  missing_iff check_cbccb66906a4_8 x
example : tests check_cbccb66906a4_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第二十五条（节选）　市、县（区）人民政府自然资源主管部门应当建立湿地资源管理档案及信息公开制度，发布湿地资源状况、监测评估、湿地名录等信息。
并列两项任务
-/
def check_cbccb66906a4_25 : Rule := ⟨"市、县（区）人民政府自然资源主管部门", "建立湿地资源管理档案及信息公开制度", "发布湿地资源状况、监测评估、湿地名录等信息", []⟩
theorem rule_cbccb66906a4_25 (x : Record) :
    review check_cbccb66906a4_25 x = .missing ↔ gap check_cbccb66906a4_25 x :=
  missing_iff check_cbccb66906a4_25 x
example : tests check_cbccb66906a4_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第二十八条（节选）　市、县（区）人民政府自然资源主管部门应当制定湿地保护应急预案，做好湿地保护突发事件的风险控制、应急准备、应急处置和事后恢复等工作。
并列两项任务
-/
def check_cbccb66906a4_28 : Rule := ⟨"市、县（区）人民政府自然资源主管部门", "制定湿地保护应急预案", "做好湿地保护突发事件的风险控制、应急准备、应急处置和事后恢复等工作", []⟩
theorem rule_cbccb66906a4_28 (x : Record) :
    review check_cbccb66906a4_28 x = .missing ↔ gap check_cbccb66906a4_28 x :=
  missing_iff check_cbccb66906a4_28 x
example : tests check_cbccb66906a4_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
