import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第二十六条（节选）　向市人民代表大会提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_3fd52927ae36_26 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_3fd52927ae36_26 (e : Evidence) :
    review check_3fd52927ae36_26 e = .met ↔ fulfilled check_3fd52927ae36_26 e :=
  met_iff check_3fd52927ae36_26 e
example : tests check_3fd52927ae36_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第三十八条（节选）　向常务委员会提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_3fd52927ae36_38 : Rule := ⟨"向常务委员会提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_3fd52927ae36_38 (e : Evidence) :
    review check_3fd52927ae36_38 e = .met ↔ fulfilled check_3fd52927ae36_38 e :=
  met_iff check_3fd52927ae36_38 e
example : tests check_3fd52927ae36_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第十七条（节选）　市、县（市）人民政府城乡规划主管部门应当组织同级住房城乡建设、文物主管部门编制市区、县（市）行政区域内历史风貌区保护规划，报本级人民政府批准并公布实施。
并列行为核对
-/
def check_0e2108622560_17 : Rule := ⟨"市、县（市）人民政府城乡规划主管部门", "组织同级住房城乡建设、文物主管部门编制市区、县（市）行政区域内历史风貌区保护规划，报本级人民政府批准", .none, "公布实施"⟩
theorem rule_0e2108622560_17 (e : Evidence) :
    review check_0e2108622560_17 e = .met ↔ fulfilled check_0e2108622560_17 e :=
  met_iff check_0e2108622560_17 e
example : tests check_0e2108622560_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第十八条（节选）　经依法批准挖掘城市道路的，应当按照规定设置围栏和警示标志，在许可施工期内施工且及时修整完毕，并按照规定通过道路验收。
并列行为核对
-/
def check_d5a316941c3b_18 : Rule := ⟨"经依法批准挖掘城市道路的，", "按照规定设置围栏和警示标志，在许可施工期内施工且及时修整完毕", .none, "按照规定通过道路验收"⟩
theorem rule_d5a316941c3b_18 (e : Evidence) :
    review check_d5a316941c3b_18 e = .met ↔ fulfilled check_d5a316941c3b_18 e :=
  met_iff check_d5a316941c3b_18 e
example : tests check_d5a316941c3b_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文节选
第三十一条（节选）　建筑工地施工区域出口应当采取地面硬化措施，并设置车辆清洗设施对出场车辆车身、车轮进行冲洗和清理，
并列行为核对
-/
def check_d5a316941c3b_31 : Rule := ⟨"建筑工地施工区域出口", "采取地面硬化措施", .none, "设置车辆清洗设施对出场车辆车身、车轮进行冲洗和清理"⟩
theorem rule_d5a316941c3b_31 (e : Evidence) :
    review check_d5a316941c3b_31 e = .met ↔ fulfilled check_d5a316941c3b_31 e :=
  met_iff check_d5a316941c3b_31 e
example : tests check_d5a316941c3b_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文节选
第十八条（节选）　市、区人民政府应当按照管辖权限依法确定责任单位，与责任单位签订山体保护责任书，明确其山体保护责任和义务，并向社会公布责任单位名录。
并列公开核对
-/
def check_9579775e6cac_18 : Rule := ⟨"市、区人民政府", "按照管辖权限依法确定责任单位，与责任单位签订山体保护责任书，明确其山体保护责任和义务", .audience "向社会", "公布责任单位名录"⟩
theorem rule_9579775e6cac_18 (e : Evidence) :
    review check_9579775e6cac_18 e = .met ↔ fulfilled check_9579775e6cac_18 e :=
  met_iff check_9579775e6cac_18 e
example : tests check_9579775e6cac_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第四十二条（节选）　国家机关、企业事业单位和其他组织等应当将文明行为规范纳入本单位职业规范要求，并将文明行为养成纳入本单位入职培训、岗位培训内容。
并列行为核对
-/
def check_a3288ac936e8_42 : Rule := ⟨"国家机关、企业事业单位和其他组织等", "将文明行为规范纳入本单位职业规范要求", .none, "将文明行为养成纳入本单位入职培训、岗位培训内容"⟩
theorem rule_a3288ac936e8_42 (e : Evidence) :
    review check_a3288ac936e8_42 e = .met ↔ fulfilled check_a3288ac936e8_42 e :=
  met_iff check_a3288ac936e8_42 e
example : tests check_a3288ac936e8_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第十二条（节选）　市、县（市、区）人民政府应当组织有关部门，根据有关法律法规、上一级人民政府的气象灾害防御规划和本地气象灾害风险区划，编制本行政区域的气象灾害防御规划，并将相关内容纳入国土空间规划。
并列行为核对
-/
def check_253c90111840_12 : Rule := ⟨"市、县（市、区）人民政府", "组织有关部门，根据有关法律法规、上一级人民政府的气象灾害防御规划和本地气象灾害风险区划，编制本行政区域的气象灾害防御规划", .none, "将相关内容纳入国土空间规划"⟩
theorem rule_253c90111840_12 (e : Evidence) :
    review check_253c90111840_12 e = .met ↔ fulfilled check_253c90111840_12 e :=
  met_iff check_253c90111840_12 e
example : tests check_253c90111840_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第十七条（节选）　市、县级人民政府应当做好海丝史迹原生态资源保护工作，逐步依法将海丝史迹周边第一重山范围内的林木林地纳入生态公益林管理，并对林木林地权利人依法给予公平、合理的补偿。
并列行为核对
-/
def check_a943fb54a33d_17 : Rule := ⟨"市、县级人民政府", "做好海丝史迹原生态资源保护工作，逐步依法将海丝史迹周边第一重山范围内的林木林地纳入生态公益林管理", .none, "对林木林地权利人依法给予公平、合理的补偿"⟩
theorem rule_a943fb54a33d_17 (e : Evidence) :
    review check_a943fb54a33d_17 e = .met ↔ fulfilled check_a943fb54a33d_17 e :=
  met_iff check_a943fb54a33d_17 e
example : tests check_a943fb54a33d_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
