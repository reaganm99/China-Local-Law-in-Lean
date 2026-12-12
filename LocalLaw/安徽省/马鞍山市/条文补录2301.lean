import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第二十六条（节选）　市、县（区）人民政府及有关部门应当依法编制权责清单和公共服务清单，优化完善政务服务事项目录清单和最小颗粒化事项实施清单，建立与权责清单和公共服务清单协调联动的动态调整机制，并向社会公开政务服务事项标准化工作流程和办事指南。
并列公开核对
-/
def check_1135e221887c_26 : Rule := ⟨"市、县（区）人民政府及有关部门", "依法编制权责清单和公共服务清单，优化完善政务服务事项目录清单和最小颗粒化事项实施清单，建立与权责清单和公共服务清单协调联动的动态调整机制", .audience "向社会", "公开政务服务事项标准化工作流程和办事指南"⟩
theorem rule_1135e221887c_26 (e : Evidence) :
    review check_1135e221887c_26 e = .met ↔ fulfilled check_1135e221887c_26 e :=
  met_iff check_1135e221887c_26 e
example : tests check_1135e221887c_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第三十三条（节选）　市、县（区）人民政府及有关部门应当依法编制监管事项目录清单，明确监管部门、事项、对象、措施、设定依据、流程、结果、层级等内容，实行动态管理并定期向社会公布。
并列时效核对
-/
def check_1135e221887c_33 : Rule := ⟨"市、县（区）人民政府及有关部门", "依法编制监管事项目录清单，明确监管部门、事项、对象、措施、设定依据、流程、结果、层级等内容，实行动态管理", .timing "定期", "向社会公布"⟩
theorem rule_1135e221887c_33 (e : Evidence) :
    review check_1135e221887c_33 e = .met ↔ fulfilled check_1135e221887c_33 e :=
  met_iff check_1135e221887c_33 e
example : tests check_1135e221887c_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《马鞍山市气象灾害防御规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
原文节选
第十六条（节选）　气象灾害应急处置工作结束后，市、县（区）人民政府应当组织有关部门对气象灾害造成的损失和可能存在的安全隐患进行调查、评估，制定恢复重建计划，并向上一级人民政府报告。
并列行为核对
-/
def check_b17968234f49_16 : Rule := ⟨"气象灾害应急处置工作结束后，市、县（区）人民政府", "组织有关部门对气象灾害造成的损失和可能存在的安全隐患进行调查、评估，制定恢复重建计划", .none, "向上一级人民政府报告"⟩
theorem rule_b17968234f49_16 (e : Evidence) :
    review check_b17968234f49_16 e = .met ↔ fulfilled check_b17968234f49_16 e :=
  met_iff check_b17968234f49_16 e
example : tests check_b17968234f49_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文节选
第十二条（节选）　车站、码头、影剧院、旅游场所、大型商场、体育场馆、养老机构和学校等场所应当按照规定配置自动体外除颤器等急救设备、设施，并配备掌握急救设备、设施使用知识、技能的人员进行使用和维护。
并列行为核对
-/
def check_c13008f716c7_12 : Rule := ⟨"车站、码头、影剧院、旅游场所、大型商场、体育场馆、养老机构和学校等场所", "按照规定配置自动体外除颤器等急救设备、设施", .none, "配备掌握急救设备、设施使用知识、技能的人员进行使用和维护"⟩
theorem rule_c13008f716c7_12 (e : Evidence) :
    review check_c13008f716c7_12 e = .met ↔ fulfilled check_c13008f716c7_12 e :=
  met_iff check_c13008f716c7_12 e
example : tests check_c13008f716c7_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
