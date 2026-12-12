import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处、村（居）民委员会应当组织开展出租房安全宣传教育活动，提高公众的安全意识。
并列两项任务
-/
def check_f4fe4f2bf951_9 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处、村（居）民委员会", "组织开展出租房安全宣传教育活动", "提高公众的安全意识", []⟩
theorem rule_f4fe4f2bf951_9 (x : Record) :
    review check_f4fe4f2bf951_9 x = .missing ↔ gap check_f4fe4f2bf951_9 x :=
  missing_iff check_f4fe4f2bf951_9 x
example : tests check_f4fe4f2bf951_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第七条（节选）　市、县（区）人民政府应当鼓励并支持市容环境卫生工作领域的科学技术研究，推广应用先进技术。
并列两项任务
-/
def check_c6fdfacb15a4_7 : Rule := ⟨"市、县（区）人民政府", "鼓励并支持市容环境卫生工作领域的科学技术研究", "推广应用先进技术", []⟩
theorem rule_c6fdfacb15a4_7 (x : Record) :
    review check_c6fdfacb15a4_7 x = .missing ↔ gap check_c6fdfacb15a4_7 x :=
  missing_iff check_c6fdfacb15a4_7 x
example : tests check_c6fdfacb15a4_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第十二条（节选）　市、县（区）人民政府应当健全市容和环境卫生工作联动与信息共享机制，运用精细化、智慧化管理方式，提高市容和环境卫生管理水平。
并列三项任务
-/
def check_c6fdfacb15a4_12 : Rule := ⟨"市、县（区）人民政府", "健全市容和环境卫生工作联动与信息共享机制", "运用精细化、智慧化管理方式", ["提高市容和环境卫生管理水平"]⟩
theorem rule_c6fdfacb15a4_12 (x : Record) :
    review check_c6fdfacb15a4_12 x = .missing ↔ gap check_c6fdfacb15a4_12 x :=
  missing_iff check_c6fdfacb15a4_12 x
example : tests check_c6fdfacb15a4_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第二十七条（节选）　市、县（区）人民政府应当依法制定共享车辆管理办法，明确本地政府和共享车辆运营企业之间的权利义务和责任。
并列两项任务
-/
def check_c6fdfacb15a4_27 : Rule := ⟨"市、县（区）人民政府", "依法制定共享车辆管理办法", "明确本地政府和共享车辆运营企业之间的权利义务和责任", []⟩
theorem rule_c6fdfacb15a4_27 (x : Record) :
    review check_c6fdfacb15a4_27 x = .missing ↔ gap check_c6fdfacb15a4_27 x :=
  missing_iff check_c6fdfacb15a4_27 x
example : tests check_c6fdfacb15a4_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对促进民宿发展工作的领导，制定完善促进民宿发展的政策措施，协调解决民宿发展中的重大事项和重大问题。
并列三项任务
-/
def check_1a0c1522651b_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对促进民宿发展工作的领导", "制定完善促进民宿发展的政策措施", ["协调解决民宿发展中的重大事项和重大问题"]⟩
theorem rule_1a0c1522651b_4 (x : Record) :
    review check_1a0c1522651b_4 x = .missing ↔ gap check_1a0c1522651b_4 x :=
  missing_iff check_1a0c1522651b_4 x
example : tests check_1a0c1522651b_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第二十九条（节选）　市、县（区）人民政府应当设立森林生态效益补偿基金，建立完善森林生态效益补偿制度。
并列两项任务
-/
def check_f5e18b26812c_29 : Rule := ⟨"市、县（区）人民政府", "设立森林生态效益补偿基金", "建立完善森林生态效益补偿制度", []⟩
theorem rule_f5e18b26812c_29 (x : Record) :
    review check_f5e18b26812c_29 x = .missing ↔ gap check_f5e18b26812c_29 x :=
  missing_iff check_f5e18b26812c_29 x
example : tests check_f5e18b26812c_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立红色文化资源保护利用工作联席会议机制，统筹红色文化资源保护利用工作，协调跨部门重大事项，研究解决保护利用工作中的重要问题，督促落实红色文化资源保护利用的重要工作。
并列五项任务
-/
def check_baf2b0814e43_6 : Rule := ⟨"市、县（市、区）人民政府", "建立红色文化资源保护利用工作联席会议机制", "统筹红色文化资源保护利用工作", ["协调跨部门重大事项", "研究解决保护利用工作中的重要问题", "督促落实红色文化资源保护利用的重要工作"]⟩
theorem rule_baf2b0814e43_6 (x : Record) :
    review check_baf2b0814e43_6 x = .missing ↔ gap check_baf2b0814e43_6 x :=
  missing_iff check_baf2b0814e43_6 x
example : tests check_baf2b0814e43_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第十三条（节选）　市、雅鲁藏布江流域县（区）人民政府应当加强生态用水保障，组织水行政等有关部门确定流域重要支流和重要湖泊控制断面的生态流量、生态水位管控指标。
并列两项任务
-/
def check_bca12989c8dc_13 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "加强生态用水保障", "组织水行政等有关部门确定流域重要支流和重要湖泊控制断面的生态流量、生态水位管控指标", []⟩
theorem rule_bca12989c8dc_13 (x : Record) :
    review check_bca12989c8dc_13 x = .missing ↔ gap check_bca12989c8dc_13 x :=
  missing_iff check_bca12989c8dc_13 x
example : tests check_bca12989c8dc_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第十九条（节选）　市、雅鲁藏布江流域县（区）人民政府水行政等部门应当统筹协调辖区内河道清淤疏浚工作，推进雅鲁藏布江干流、支流水系连通、行洪畅通。
并列两项任务
-/
def check_bca12989c8dc_19 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府水行政等部门", "统筹协调辖区内河道清淤疏浚工作", "推进雅鲁藏布江干流、支流水系连通、行洪畅通", []⟩
theorem rule_bca12989c8dc_19 (x : Record) :
    review check_bca12989c8dc_19 x = .missing ↔ gap check_bca12989c8dc_19 x :=
  missing_iff check_bca12989c8dc_19 x
example : tests check_bca12989c8dc_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第二十八条（节选）　市、雅鲁藏布江流域县（区）人民政府生态环境等主管部门应当建立入河排污口的统计制度和档案制度，做好入河排污口登记、编码、标牌等管理工作，加强入河排污口日常监管。
并列三项任务
-/
def check_bca12989c8dc_28 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府生态环境等主管部门", "建立入河排污口的统计制度和档案制度", "做好入河排污口登记、编码、标牌等管理工作", ["加强入河排污口日常监管"]⟩
theorem rule_bca12989c8dc_28 (x : Record) :
    review check_bca12989c8dc_28 x = .missing ↔ gap check_bca12989c8dc_28 x :=
  missing_iff check_bca12989c8dc_28 x
example : tests check_bca12989c8dc_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第三十条（节选）　市、雅鲁藏布江流域县（区）人民政府应当组织有关部门采取控源截污、垃圾清理、生态修复等措施，加强污水治理，维护流域生态功能。
并列三项任务
-/
def check_bca12989c8dc_30 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "组织有关部门采取控源截污、垃圾清理、生态修复等措施", "加强污水治理", ["维护流域生态功能"]⟩
theorem rule_bca12989c8dc_30 (x : Record) :
    review check_bca12989c8dc_30 x = .missing ↔ gap check_bca12989c8dc_30 x :=
  missing_iff check_bca12989c8dc_30 x
example : tests check_bca12989c8dc_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第三十八条（节选）　市、雅鲁藏布江流域县（区）人民政府应当建立水环境风险防范体系，制定突发生态环境事件应急预案，加强对流域运输车辆、加油站、矿山、排污企业、环境基础设施等发生的突发生态环境事件的应急管理。
并列三项任务
-/
def check_bca12989c8dc_38 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "建立水环境风险防范体系", "制定突发生态环境事件应急预案", ["加强对流域运输车辆、加油站、矿山、排污企业、环境基础设施等发生的突发生态环境事件的应急管理"]⟩
theorem rule_bca12989c8dc_38 (x : Record) :
    review check_bca12989c8dc_38 x = .missing ↔ gap check_bca12989c8dc_38 x :=
  missing_iff check_bca12989c8dc_38 x
example : tests check_bca12989c8dc_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第三十九条（节选）　市、雅鲁藏布江流域县（区）人民政府应当调整产业结构，优化产业布局，发展绿色经济。
并列三项任务
-/
def check_bca12989c8dc_39 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "调整产业结构", "优化产业布局", ["发展绿色经济"]⟩
theorem rule_bca12989c8dc_39 (x : Record) :
    review check_bca12989c8dc_39 x = .missing ↔ gap check_bca12989c8dc_39 x :=
  missing_iff check_bca12989c8dc_39 x
example : tests check_bca12989c8dc_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第四十一条（节选）　市、雅鲁藏布江流域县（区）人民政府应当统筹推进绿色农业生产，鼓励和支持发展精细农业、设施农业、节水农业、循环农业，提高资源利用效率。
并列三项任务
-/
def check_bca12989c8dc_41 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", "统筹推进绿色农业生产", "鼓励和支持发展精细农业、设施农业、节水农业、循环农业", ["提高资源利用效率"]⟩
theorem rule_bca12989c8dc_41 (x : Record) :
    review check_bca12989c8dc_41 x = .missing ↔ gap check_bca12989c8dc_41 x :=
  missing_iff check_bca12989c8dc_41 x
example : tests check_bca12989c8dc_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
