import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第十四条（节选）　市、县（区）人民政府应当统筹资源配置，完善社会力量参与城乡社区治理激励政策，建立健全城乡社区与社会工作者、社会组织、志愿者、社会慈善资源联动机制和购买服务机制，引导社会力量参与城乡社区治理。
并列四项任务
-/
def check_22bdd2e2cd33_14 : Rule := ⟨"市、县（区）人民政府", "统筹资源配置", "完善社会力量参与城乡社区治理激励政策", ["建立健全城乡社区与社会工作者、社会组织、志愿者、社会慈善资源联动机制和购买服务机制", "引导社会力量参与城乡社区治理"]⟩
theorem rule_22bdd2e2cd33_14 (x : Record) :
    review check_22bdd2e2cd33_14 x = .missing ↔ gap check_22bdd2e2cd33_14 x :=
  missing_iff check_22bdd2e2cd33_14 x
example : tests check_22bdd2e2cd33_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第十六条（节选）　市、县（区）人民政府应当指导支持城乡社区建立突发事件应急机制，保障应急物资，定期开展安全风险评估、应急演练等活动，提高对自然灾害、事故灾难、公共卫生事件、社会安全事件的预防和处置能力。
并列四项任务
-/
def check_22bdd2e2cd33_16 : Rule := ⟨"市、县（区）人民政府", "指导支持城乡社区建立突发事件应急机制", "保障应急物资", ["定期开展安全风险评估、应急演练等活动", "提高对自然灾害、事故灾难、公共卫生事件、社会安全事件的预防和处置能力"]⟩
theorem rule_22bdd2e2cd33_16 (x : Record) :
    review check_22bdd2e2cd33_16 x = .missing ↔ gap check_22bdd2e2cd33_16 x :=
  missing_iff check_22bdd2e2cd33_16 x
example : tests check_22bdd2e2cd33_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第十七条（节选）　市、县（区）人民政府及其相关部门应当加强法治和网络安全宣传教育，提高村（居）民法律意识、网络安全防范意识，引导和支持村（居）民理性表达诉求，依法维护权益。
并列四项任务
-/
def check_22bdd2e2cd33_17 : Rule := ⟨"市、县（区）人民政府及其相关部门", "加强法治和网络安全宣传教育", "提高村（居）民法律意识、网络安全防范意识", ["引导和支持村（居）民理性表达诉求", "依法维护权益"]⟩
theorem rule_22bdd2e2cd33_17 (x : Record) :
    review check_22bdd2e2cd33_17 x = .missing ↔ gap check_22bdd2e2cd33_17 x :=
  missing_iff check_22bdd2e2cd33_17 x
example : tests check_22bdd2e2cd33_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第二十五条（节选）　市、县（区）人民政府应当推动公共服务资源向城乡社区下沉，加强社会救助、养老、未成年人保护、医疗卫生、环境保护等公共服务平台建设，提高城乡社区公共服务供给能力。
并列三项任务
-/
def check_22bdd2e2cd33_25 : Rule := ⟨"市、县（区）人民政府", "推动公共服务资源向城乡社区下沉", "加强社会救助、养老、未成年人保护、医疗卫生、环境保护等公共服务平台建设", ["提高城乡社区公共服务供给能力"]⟩
theorem rule_22bdd2e2cd33_25 (x : Record) :
    review check_22bdd2e2cd33_25 x = .missing ↔ gap check_22bdd2e2cd33_25 x :=
  missing_iff check_22bdd2e2cd33_25 x
example : tests check_22bdd2e2cd33_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第十四条（节选）　市、县（区）人民政府应当加强农村绿化规划，提高农村绿化水平。
并列两项任务
-/
def check_97f37fe3d4c7_14 : Rule := ⟨"市、县（区）人民政府", "加强农村绿化规划", "提高农村绿化水平", []⟩
theorem rule_97f37fe3d4c7_14 (x : Record) :
    review check_97f37fe3d4c7_14 x = .missing ↔ gap check_97f37fe3d4c7_14 x :=
  missing_iff check_97f37fe3d4c7_14 x
example : tests check_97f37fe3d4c7_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第五条（节选）　市、县（区、市）人民政府应当建立城市管理协调机制，协调解决重大问题。
并列两项任务
-/
def check_45e070625b82_5 : Rule := ⟨"市、县（区、市）人民政府", "建立城市管理协调机制", "协调解决重大问题", []⟩
theorem rule_45e070625b82_5 (x : Record) :
    review check_45e070625b82_5 x = .missing ↔ gap check_45e070625b82_5 x :=
  missing_iff check_45e070625b82_5 x
example : tests check_45e070625b82_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第三十条（节选）　市、县（区、市）人民政府应当加强建筑垃圾污染环境的防治，建立建筑垃圾分类处理制度。
并列两项任务
-/
def check_45e070625b82_30 : Rule := ⟨"市、县（区、市）人民政府", "加强建筑垃圾污染环境的防治", "建立建筑垃圾分类处理制度", []⟩
theorem rule_45e070625b82_30 (x : Record) :
    review check_45e070625b82_30 x = .missing ↔ gap check_45e070625b82_30 x :=
  missing_iff check_45e070625b82_30 x
example : tests check_45e070625b82_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第三十五条（节选）　市、县（区、市）人民政府商务主管部门应当统筹规划，合理安排再生资源的回收、分拣、打包网点，加强对再生资源回收经营的指导和监管。
并列三项任务
-/
def check_45e070625b82_35 : Rule := ⟨"市、县（区、市）人民政府商务主管部门", "统筹规划", "合理安排再生资源的回收、分拣、打包网点", ["加强对再生资源回收经营的指导和监管"]⟩
theorem rule_45e070625b82_35 (x : Record) :
    review check_45e070625b82_35 x = .missing ↔ gap check_45e070625b82_35 x :=
  missing_iff check_45e070625b82_35 x
example : tests check_45e070625b82_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第十五条（节选）　市、县（区、市）人民政府应当加强文化旅游资源数字化建设，推进人工智能、大数据、物联网等高新技术在文化创作、旅游产品开发、虚拟景区（点）建设等文化旅游领域的应用。
并列两项任务
-/
def check_1e7beb315855_15 : Rule := ⟨"市、县（区、市）人民政府", "加强文化旅游资源数字化建设", "推进人工智能、大数据、物联网等高新技术在文化创作、旅游产品开发、虚拟景区（点）建设等文化旅游领域的应用", []⟩
theorem rule_1e7beb315855_15 (x : Record) :
    review check_1e7beb315855_15 x = .missing ↔ gap check_1e7beb315855_15 x :=
  missing_iff check_1e7beb315855_15 x
example : tests check_1e7beb315855_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第二十六条（节选）　市、县（区、市）人民政府应当加强文化旅游交流合作，支持举办雅砻文化旅游节等文化旅游活动，促进文艺演出、文创产品和旅游商品展示交流。
并列三项任务
-/
def check_1e7beb315855_26 : Rule := ⟨"市、县（区、市）人民政府", "加强文化旅游交流合作", "支持举办雅砻文化旅游节等文化旅游活动", ["促进文艺演出、文创产品和旅游商品展示交流"]⟩
theorem rule_1e7beb315855_26 (x : Record) :
    review check_1e7beb315855_26 x = .missing ↔ gap check_1e7beb315855_26 x :=
  missing_iff check_1e7beb315855_26 x
example : tests check_1e7beb315855_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第二十七条（节选）　市、县（区、市）人民政府应当制定扶持政策，引导旅行社等市场主体创新经营模式，提高服务质量。
并列三项任务
-/
def check_1e7beb315855_27 : Rule := ⟨"市、县（区、市）人民政府", "制定扶持政策", "引导旅行社等市场主体创新经营模式", ["提高服务质量"]⟩
theorem rule_1e7beb315855_27 (x : Record) :
    review check_1e7beb315855_27 x = .missing ↔ gap check_1e7beb315855_27 x :=
  missing_iff check_1e7beb315855_27 x
example : tests check_1e7beb315855_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第二十八条（节选）　市、县（区、市）人民政府应当建立健全文化旅游人才培养激励工作机制，推动建设高素质文化旅游人才队伍，加强公共服务管理、旅游市场营销、文创产品开发等领域的人才引进。
并列三项任务
-/
def check_1e7beb315855_28 : Rule := ⟨"市、县（区、市）人民政府", "建立健全文化旅游人才培养激励工作机制", "推动建设高素质文化旅游人才队伍", ["加强公共服务管理、旅游市场营销、文创产品开发等领域的人才引进"]⟩
theorem rule_1e7beb315855_28 (x : Record) :
    review check_1e7beb315855_28 x = .missing ↔ gap check_1e7beb315855_28 x :=
  missing_iff check_1e7beb315855_28 x
example : tests check_1e7beb315855_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第二十六条（节选）　市、县（区）人民政府应当完善文明行为促进的相关工作机制，建立健全文明行为表彰奖励制度。
并列两项任务
-/
def check_7e072be06668_26 : Rule := ⟨"市、县（区）人民政府", "完善文明行为促进的相关工作机制", "建立健全文明行为表彰奖励制度", []⟩
theorem rule_7e072be06668_26 (x : Record) :
    review check_7e072be06668_26 x = .missing ↔ gap check_7e072be06668_26 x :=
  missing_iff check_7e072be06668_26 x
example : tests check_7e072be06668_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第二十九条（节选）　市、县（区）人民政府应当健全行政执法责任制，改进执法方式，规范执法行为，推进文明执法。
并列四项任务
-/
def check_7e072be06668_29 : Rule := ⟨"市、县（区）人民政府", "健全行政执法责任制", "改进执法方式", ["规范执法行为", "推进文明执法"]⟩
theorem rule_7e072be06668_29 (x : Record) :
    review check_7e072be06668_29 x = .missing ↔ gap check_7e072be06668_29 x :=
  missing_iff check_7e072be06668_29 x
example : tests check_7e072be06668_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第二十条（节选）　市、县人民政府应当加强羊卓雍错及主要入湖河流的综合治理，加强羊卓雍错生态保护和修复，改善羊卓雍错生态系统。
并列三项任务
-/
def check_0a781e34c219_20 : Rule := ⟨"市、县人民政府", "加强羊卓雍错及主要入湖河流的综合治理", "加强羊卓雍错生态保护和修复", ["改善羊卓雍错生态系统"]⟩
theorem rule_0a781e34c219_20 (x : Record) :
    review check_0a781e34c219_20 x = .missing ↔ gap check_0a781e34c219_20 x :=
  missing_iff check_0a781e34c219_20 x
example : tests check_0a781e34c219_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第十二条（节选）　市、雅鲁藏布江流域县（区）人民政府应当加强生态用水保障，组织水行政等有关部门科学确定流域干流、重要支流和重要湖泊控制断面的生态流量、生态水位管控指标。
并列两项任务
-/
def check_c45053ce1cc2_12 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "加强生态用水保障", "组织水行政等有关部门科学确定流域干流、重要支流和重要湖泊控制断面的生态流量、生态水位管控指标", []⟩
theorem rule_c45053ce1cc2_12 (x : Record) :
    review check_c45053ce1cc2_12 x = .missing ↔ gap check_c45053ce1cc2_12 x :=
  missing_iff check_c45053ce1cc2_12 x
example : tests check_c45053ce1cc2_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第十八条（节选）　市、雅鲁藏布江流域县（区）人民政府水行政等部门应当统筹协调辖区内河道清淤疏浚工作，推进雅鲁藏布江干支流水系连通、行洪畅通。
并列两项任务
-/
def check_c45053ce1cc2_18 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府水行政等部门", "统筹协调辖区内河道清淤疏浚工作", "推进雅鲁藏布江干支流水系连通、行洪畅通", []⟩
theorem rule_c45053ce1cc2_18 (x : Record) :
    review check_c45053ce1cc2_18 x = .missing ↔ gap check_c45053ce1cc2_18 x :=
  missing_iff check_c45053ce1cc2_18 x
example : tests check_c45053ce1cc2_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第二十七条（节选）　市、雅鲁藏布江流域县（区）人民政府生态环境主管部门应当建立入河排污口的统计制度和档案制度，做好入河排污口登记、编码、标牌等管理工作，加强入河排污口日常监管。
并列三项任务
-/
def check_c45053ce1cc2_27 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府生态环境主管部门", "建立入河排污口的统计制度和档案制度", "做好入河排污口登记、编码、标牌等管理工作", ["加强入河排污口日常监管"]⟩
theorem rule_c45053ce1cc2_27 (x : Record) :
    review check_c45053ce1cc2_27 x = .missing ↔ gap check_c45053ce1cc2_27 x :=
  missing_iff check_c45053ce1cc2_27 x
example : tests check_c45053ce1cc2_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第二十九条（节选）　市、雅鲁藏布江流域县（区）人民政府应当组织有关部门采取控源截污、垃圾清理、生态修复等措施，加强污水治理，维护流域生态功能。
并列三项任务
-/
def check_c45053ce1cc2_29 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "组织有关部门采取控源截污、垃圾清理、生态修复等措施", "加强污水治理", ["维护流域生态功能"]⟩
theorem rule_c45053ce1cc2_29 (x : Record) :
    review check_c45053ce1cc2_29 x = .missing ↔ gap check_c45053ce1cc2_29 x :=
  missing_iff check_c45053ce1cc2_29 x
example : tests check_c45053ce1cc2_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第三十六条（节选）　市、雅鲁藏布江流域县（区）人民政府应当调整产业结构，优化产业布局，发展绿色经济。
并列三项任务
-/
def check_c45053ce1cc2_36 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "调整产业结构", "优化产业布局", ["发展绿色经济"]⟩
theorem rule_c45053ce1cc2_36 (x : Record) :
    review check_c45053ce1cc2_36 x = .missing ↔ gap check_c45053ce1cc2_36 x :=
  missing_iff check_c45053ce1cc2_36 x
example : tests check_c45053ce1cc2_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第三十八条（节选）　市、雅鲁藏布江流域县（区）人民政府应当统筹推进绿色农业生产，鼓励和支持发展生态农业、集约农业、精细农业、设施农业、节水农业、循环农业等，提高资源利用效率。
并列三项任务
-/
def check_c45053ce1cc2_38 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "统筹推进绿色农业生产", "鼓励和支持发展生态农业、集约农业、精细农业、设施农业、节水农业、循环农业等", ["提高资源利用效率"]⟩
theorem rule_c45053ce1cc2_38 (x : Record) :
    review check_c45053ce1cc2_38 x = .missing ↔ gap check_c45053ce1cc2_38 x :=
  missing_iff check_c45053ce1cc2_38 x
example : tests check_c45053ce1cc2_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第九条（节选）　市、县（区、市）人民政府及其有关部门和乡镇人民政府应当加强饮用水水源地保护宣传教育，普及相关法律法规和科学知识。
并列两项任务
-/
def check_aa2f5b14d9e3_9 : Rule := ⟨"市、县（区、市）人民政府及其有关部门和乡镇人民政府", "加强饮用水水源地保护宣传教育", "普及相关法律法规和科学知识", []⟩
theorem rule_aa2f5b14d9e3_9 (x : Record) :
    review check_aa2f5b14d9e3_9 x = .missing ↔ gap check_aa2f5b14d9e3_9 x :=
  missing_iff check_aa2f5b14d9e3_9 x
example : tests check_aa2f5b14d9e3_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第十八条（节选）　市、县（区、市）人民政府应当建立饮用水水源地联合保护工作机制，协调解决重大问题，开展联合执法、应急联动、信息共享等工作。
并列三项任务
-/
def check_aa2f5b14d9e3_18 : Rule := ⟨"市、县（区、市）人民政府", "建立饮用水水源地联合保护工作机制", "协调解决重大问题", ["开展联合执法、应急联动、信息共享等工作"]⟩
theorem rule_aa2f5b14d9e3_18 (x : Record) :
    review check_aa2f5b14d9e3_18 x = .missing ↔ gap check_aa2f5b14d9e3_18 x :=
  missing_iff check_aa2f5b14d9e3_18 x
example : tests check_aa2f5b14d9e3_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
