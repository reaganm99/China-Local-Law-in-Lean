import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第十一条（节选）　原州区文物行政主管部门应当组织开展地方特色建筑工艺与材料的调查、记录，建立专项数据库。
并列两项任务
-/
def check_0f3af937d1a9_11 : Rule := ⟨"原州区文物行政主管部门", "组织开展地方特色建筑工艺与材料的调查、记录", "建立专项数据库", []⟩
theorem rule_0f3af937d1a9_11 (x : Record) :
    review check_0f3af937d1a9_11 x = .missing ↔ gap check_0f3af937d1a9_11 x :=
  missing_iff check_0f3af937d1a9_11 x
example : tests check_0f3af937d1a9_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第二十条（节选）　固原市、原州区人民政府文物行政主管部门应当加强与公安、生态环境、综合执法等部门的联系，建立多部门联动执法机制，加强信息共享，依法查处破坏固原古城遗址保护的违法行为。
并列四项任务
-/
def check_0f3af937d1a9_20 : Rule := ⟨"固原市、原州区人民政府文物行政主管部门", "加强与公安、生态环境、综合执法等部门的联系", "建立多部门联动执法机制", ["加强信息共享", "依法查处破坏固原古城遗址保护的违法行为"]⟩
theorem rule_0f3af937d1a9_20 (x : Record) :
    review check_0f3af937d1a9_20 x = .missing ↔ gap check_0f3af937d1a9_20 x :=
  missing_iff check_0f3af937d1a9_20 x
example : tests check_0f3af937d1a9_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第二十一条（节选）　原州区人民政府文物行政主管部门应当建立信息反馈渠道和监督机制，公布投诉、举报电话，鼓励公民、法人和其他组织进行监督。
并列三项任务
-/
def check_0f3af937d1a9_21 : Rule := ⟨"原州区人民政府文物行政主管部门", "建立信息反馈渠道和监督机制", "公布投诉、举报电话", ["鼓励公民、法人和其他组织进行监督"]⟩
theorem rule_0f3af937d1a9_21 (x : Record) :
    review check_0f3af937d1a9_21 x = .missing ↔ gap check_0f3af937d1a9_21 x :=
  missing_iff check_0f3af937d1a9_21 x
example : tests check_0f3af937d1a9_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第二十一条（节选）　市、县（区）人民政府应当加大对河道生态治理投入，组织推进小流域综合治理、坡耕地综合整治、湿地建设等重点工程，采取水土保持、绿化造林、生态修复等措施涵养水源，开展生态清洁流域建设。
并列四项任务
-/
def check_ffc351d45fd7_21 : Rule := ⟨"市、县（区）人民政府", "加大对河道生态治理投入", "组织推进小流域综合治理、坡耕地综合整治、湿地建设等重点工程", ["采取水土保持、绿化造林、生态修复等措施涵养水源", "开展生态清洁流域建设"]⟩
theorem rule_ffc351d45fd7_21 (x : Record) :
    review check_ffc351d45fd7_21 x = .missing ↔ gap check_ffc351d45fd7_21 x :=
  missing_iff check_ffc351d45fd7_21 x
example : tests check_ffc351d45fd7_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第十七条（节选）　市、县（区）人民政府及其有关部门应当加强文化场所、养老机构、垃圾处理、污水治理等公共服务设施、基础设施建设，加快完善公共服务体系。
并列两项任务
-/
def check_52b903b3ab1c_17 : Rule := ⟨"市、县（区）人民政府及其有关部门", "加强文化场所、养老机构、垃圾处理、污水治理等公共服务设施、基础设施建设", "加快完善公共服务体系", []⟩
theorem rule_52b903b3ab1c_17 (x : Record) :
    review check_52b903b3ab1c_17 x = .missing ↔ gap check_52b903b3ab1c_17 x :=
  missing_iff check_52b903b3ab1c_17 x
example : tests check_52b903b3ab1c_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第十八条（节选）　红色文化遗址所有人、使用人、管理人应当加强红色文化遗址的保护管理和日常维护，配合有关部门做好红色文化遗址修缮和利用工作。
并列两项任务
-/
def check_131dc940e8c6_18 : Rule := ⟨"红色文化遗址所有人、使用人、管理人", "加强红色文化遗址的保护管理和日常维护", "配合有关部门做好红色文化遗址修缮和利用工作", []⟩
theorem rule_131dc940e8c6_18 (x : Record) :
    review check_131dc940e8c6_18 x = .missing ↔ gap check_131dc940e8c6_18 x :=
  missing_iff check_131dc940e8c6_18 x
example : tests check_131dc940e8c6_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第三十条（节选）　市、县（区）人民政府应当加强红色文化遗址的基础设施建设和生态建设，保护红色文化遗址历史风貌，改善周边环境。
并列三项任务
-/
def check_131dc940e8c6_30 : Rule := ⟨"市、县（区）人民政府", "加强红色文化遗址的基础设施建设和生态建设", "保护红色文化遗址历史风貌", ["改善周边环境"]⟩
theorem rule_131dc940e8c6_30 (x : Record) :
    review check_131dc940e8c6_30 x = .missing ↔ gap check_131dc940e8c6_30 x :=
  missing_iff check_131dc940e8c6_30 x
example : tests check_131dc940e8c6_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
