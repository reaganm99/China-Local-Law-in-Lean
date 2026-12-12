import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第十条（节选）　各级机关和有关部门、单位应当持续推进政务服务事项办理便利化，实行集成办、就近办、网上办等便利化方式。
并列两项任务
-/
def check_be9b4bb2d1ff_10 : Rule := ⟨"各级机关和有关部门、单位", "持续推进政务服务事项办理便利化", "实行集成办、就近办、网上办等便利化方式", []⟩
theorem rule_be9b4bb2d1ff_10 (x : Record) :
    review check_be9b4bb2d1ff_10 x = .missing ↔ gap check_be9b4bb2d1ff_10 x :=
  missing_iff check_be9b4bb2d1ff_10 x
example : tests check_be9b4bb2d1ff_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第十一条（节选）　市、县人民政府应当加强数字政府、数字社会建设，构建政务云网基础健全、数据要素汇聚共享、场景应用广泛支撑的标准规范体系和运维管理体系。
并列两项任务
-/
def check_be9b4bb2d1ff_11 : Rule := ⟨"市、县人民政府", "加强数字政府、数字社会建设", "构建政务云网基础健全、数据要素汇聚共享、场景应用广泛支撑的标准规范体系和运维管理体系", []⟩
theorem rule_be9b4bb2d1ff_11 (x : Record) :
    review check_be9b4bb2d1ff_11 x = .missing ↔ gap check_be9b4bb2d1ff_11 x :=
  missing_iff check_be9b4bb2d1ff_11 x
example : tests check_be9b4bb2d1ff_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第十八条（节选）　市、县人民政府及其有关部门应当推进数字经济创新发展，完善数字基础设施，推动数据要素高效利用与合理开发；
并列三项任务
-/
def check_be9b4bb2d1ff_18 : Rule := ⟨"市、县人民政府及其有关部门", "推进数字经济创新发展", "完善数字基础设施", ["推动数据要素高效利用与合理开发"]⟩
theorem rule_be9b4bb2d1ff_18 (x : Record) :
    review check_be9b4bb2d1ff_18 x = .missing ↔ gap check_be9b4bb2d1ff_18 x :=
  missing_iff check_be9b4bb2d1ff_18 x
example : tests check_be9b4bb2d1ff_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第七条（节选）　市、县人民政府及气象主管机构、其他有关主管部门和单位应当采取多种形式向社会宣传普及气象灾害防御知识，提高社会公众防御气象灾害意识和能力。
并列两项任务
-/
def check_8191661c3847_7 : Rule := ⟨"市、县人民政府及气象主管机构、其他有关主管部门和单位", "采取多种形式向社会宣传普及气象灾害防御知识", "提高社会公众防御气象灾害意识和能力", []⟩
theorem rule_8191661c3847_7 (x : Record) :
    review check_8191661c3847_7 x = .missing ↔ gap check_8191661c3847_7 x :=
  missing_iff check_8191661c3847_7 x
example : tests check_8191661c3847_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第二十二条（节选）　市、县人民政府以及气象、农业农村、林业和草原、文化旅游等主管部门应当发挥气候标志品牌、农产品品质认证作用，推动当地气候资源优势利用。
并列两项任务
-/
def check_8191661c3847_22 : Rule := ⟨"市、县人民政府以及气象、农业农村、林业和草原、文化旅游等主管部门", "发挥气候标志品牌、农产品品质认证作用", "推动当地气候资源优势利用", []⟩
theorem rule_8191661c3847_22 (x : Record) :
    review check_8191661c3847_22 x = .missing ↔ gap check_8191661c3847_22 x :=
  missing_iff check_8191661c3847_22 x
example : tests check_8191661c3847_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第二十三条（节选）　市、县人民政府应当采取节能减排、国土绿化、湿地保护、云水利用等生态环境保护措施，加强生态系统保护和修复，改善气候条件，保护气候资源。
并列四项任务
-/
def check_8191661c3847_23 : Rule := ⟨"市、县人民政府", "采取节能减排、国土绿化、湿地保护、云水利用等生态环境保护措施", "加强生态系统保护和修复", ["改善气候条件", "保护气候资源"]⟩
theorem rule_8191661c3847_23 (x : Record) :
    review check_8191661c3847_23 x = .missing ↔ gap check_8191661c3847_23 x :=
  missing_iff check_8191661c3847_23 x
example : tests check_8191661c3847_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜新市清洁取暖促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497
原文节选
第十条（节选）　市、县人民政府应当建立清洁化能源供应和保障机制，支持清洁化能源项目建设，建立固定的生物质等清洁化能源供应点，保障清洁化能源质量安全、价格稳定、供应及时。
并列四项任务
-/
def check_272fcc10bcc2_10 : Rule := ⟨"市、县人民政府", "建立清洁化能源供应和保障机制", "支持清洁化能源项目建设", ["建立固定的生物质等清洁化能源供应点", "保障清洁化能源质量安全、价格稳定、供应及时"]⟩
theorem rule_272fcc10bcc2_10 (x : Record) :
    review check_272fcc10bcc2_10 x = .missing ↔ gap check_272fcc10bcc2_10 x :=
  missing_iff check_272fcc10bcc2_10 x
example : tests check_272fcc10bcc2_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第十七条（节选）　市、细河流域县人民政府应当加强细河流域坡面和侵蚀沟治理工程建设，采取植树、种草、蓄水、拦沙、保土等预防保护、生态修复和综合治理措施。
并列两项任务
-/
def check_99b2301e1739_17 : Rule := ⟨"市、细河流域县人民政府", "加强细河流域坡面和侵蚀沟治理工程建设", "采取植树、种草、蓄水、拦沙、保土等预防保护、生态修复和综合治理措施", []⟩
theorem rule_99b2301e1739_17 (x : Record) :
    review check_99b2301e1739_17 x = .missing ↔ gap check_99b2301e1739_17 x :=
  missing_iff check_99b2301e1739_17 x
example : tests check_99b2301e1739_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第二十二条（节选）　细河流域县、乡镇人民政府应当推进农业节水措施，推广水肥一体化及喷灌、滴灌等农业节水技术，提高水资源利用效率。
并列三项任务
-/
def check_99b2301e1739_22 : Rule := ⟨"细河流域县、乡镇人民政府", "推进农业节水措施", "推广水肥一体化及喷灌、滴灌等农业节水技术", ["提高水资源利用效率"]⟩
theorem rule_99b2301e1739_22 (x : Record) :
    review check_99b2301e1739_22 x = .missing ↔ gap check_99b2301e1739_22 x :=
  missing_iff check_99b2301e1739_22 x
example : tests check_99b2301e1739_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第十五条（节选）　市、县水行政主管部门和农业农村行政主管部门应当加强水资源管理，推广节水技术，实施节水灌溉工程，提高水资源利用率。
并列四项任务
-/
def check_b8d03d69c54a_15 : Rule := ⟨"市、县水行政主管部门和农业农村行政主管部门", "加强水资源管理", "推广节水技术", ["实施节水灌溉工程", "提高水资源利用率"]⟩
theorem rule_b8d03d69c54a_15 (x : Record) :
    review check_b8d03d69c54a_15 x = .missing ↔ gap check_b8d03d69c54a_15 x :=
  missing_iff check_b8d03d69c54a_15 x
example : tests check_b8d03d69c54a_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
