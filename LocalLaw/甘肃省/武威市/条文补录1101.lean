import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门应当鼓励和支持开展大气污染成因、治理技术和防治对策的研究，推广先进适用的大气污染防治技术和装备，推动技术成果转化应用。
并列三项任务
-/
def check_ded606e038a1_9 : Rule := ⟨"市、县（区）人民政府及其有关部门", "鼓励和支持开展大气污染成因、治理技术和防治对策的研究", "推广先进适用的大气污染防治技术和装备", ["推动技术成果转化应用"]⟩
theorem rule_ded606e038a1_9 (x : Record) :
    review check_ded606e038a1_9 x = .missing ↔ gap check_ded606e038a1_9 x :=
  missing_iff check_ded606e038a1_9 x
example : tests check_ded606e038a1_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第十三条（节选）　企业事业单位和其他生产经营者应当加强对生产设施和污染物处理设施的保养、检修，采取措施防止大气污染事故的发生。
并列两项任务
-/
def check_ded606e038a1_13 : Rule := ⟨"企业事业单位和其他生产经营者", "加强对生产设施和污染物处理设施的保养、检修", "采取措施防止大气污染事故的发生", []⟩
theorem rule_ded606e038a1_13 (x : Record) :
    review check_ded606e038a1_13 x = .missing ↔ gap check_ded606e038a1_13 x :=
  missing_iff check_ded606e038a1_13 x
example : tests check_ded606e038a1_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第二十三条（节选）　市、县（区）人民政府应当推进工业园区和产业集聚区实行集中供热，鼓励使用清洁燃料。
并列两项任务
-/
def check_ded606e038a1_23 : Rule := ⟨"市、县（区）人民政府", "推进工业园区和产业集聚区实行集中供热", "鼓励使用清洁燃料", []⟩
theorem rule_ded606e038a1_23 (x : Record) :
    review check_ded606e038a1_23 x = .missing ↔ gap check_ded606e038a1_23 x :=
  missing_iff check_ded606e038a1_23 x
example : tests check_ded606e038a1_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第二十七条（节选）　市、县（区）人民政府应当推动生态产业园区建设，鼓励和引导现有工业企业入驻产业园区。
并列两项任务
-/
def check_ded606e038a1_27 : Rule := ⟨"市、县（区）人民政府", "推动生态产业园区建设", "鼓励和引导现有工业企业入驻产业园区", []⟩
theorem rule_ded606e038a1_27 (x : Record) :
    review check_ded606e038a1_27 x = .missing ↔ gap check_ded606e038a1_27 x :=
  missing_iff check_ded606e038a1_27 x
example : tests check_ded606e038a1_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第二十一条（节选）　学校应当加强青少年文明行为习惯养成教育，开展文明行为教育和实践活动，提升学生文明素养。
并列三项任务
-/
def check_1b3c8297760d_21 : Rule := ⟨"学校", "加强青少年文明行为习惯养成教育", "开展文明行为教育和实践活动", ["提升学生文明素养"]⟩
theorem rule_1b3c8297760d_21 (x : Record) :
    review check_1b3c8297760d_21 x = .missing ↔ gap check_1b3c8297760d_21 x :=
  missing_iff check_1b3c8297760d_21 x
example : tests check_1b3c8297760d_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第二十七条（节选）　市、县（区）精神文明建设指导委员会相关成员单位应当建立不文明行为监督平台，鼓励支持公民利用多种方式监督举报身边的不文明现象和行为。
并列两项任务
-/
def check_1b3c8297760d_27 : Rule := ⟨"市、县（区）精神文明建设指导委员会相关成员单位", "建立不文明行为监督平台", "鼓励支持公民利用多种方式监督举报身边的不文明现象和行为", []⟩
theorem rule_1b3c8297760d_27 (x : Record) :
    review check_1b3c8297760d_27 x = .missing ↔ gap check_1b3c8297760d_27 x :=
  missing_iff check_1b3c8297760d_27 x
example : tests check_1b3c8297760d_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
原文节选
第八条（节选）　卫生健康主管部门应当组织制定采供血应急预案，建立应急献血队伍，保障应急用血需要。
并列三项任务
-/
def check_cffd34ff9a46_8 : Rule := ⟨"卫生健康主管部门", "组织制定采供血应急预案", "建立应急献血队伍", ["保障应急用血需要"]⟩
theorem rule_cffd34ff9a46_8 (x : Record) :
    review check_cffd34ff9a46_8 x = .missing ↔ gap check_cffd34ff9a46_8 x :=
  missing_iff check_cffd34ff9a46_8 x
example : tests check_cffd34ff9a46_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
原文节选
第十条（节选）　市、县（区）人民政府应当制定年度献血宣传计划，组织、协调、指导有关部门和单位开展献血宣传工作。
并列两项任务
-/
def check_cffd34ff9a46_10 : Rule := ⟨"市、县（区）人民政府", "制定年度献血宣传计划", "组织、协调、指导有关部门和单位开展献血宣传工作", []⟩
theorem rule_cffd34ff9a46_10 (x : Record) :
    review check_cffd34ff9a46_10 x = .missing ↔ gap check_cffd34ff9a46_10 x :=
  missing_iff check_cffd34ff9a46_10 x
example : tests check_cffd34ff9a46_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第四条（节选）　市、县（区）人民政府应当加强对本行政区域内电动车管理工作的领导，制定相关政策措施，建立健全工作协调机制，保障有关工作经费，督促有关部门依法履行监督管理职责。
并列五项任务
-/
def check_c4522fdc9e03_4 : Rule := ⟨"市、县（区）人民政府", "加强对本行政区域内电动车管理工作的领导", "制定相关政策措施", ["建立健全工作协调机制", "保障有关工作经费", "督促有关部门依法履行监督管理职责"]⟩
theorem rule_c4522fdc9e03_4 (x : Record) :
    review check_c4522fdc9e03_4 x = .missing ↔ gap check_c4522fdc9e03_4 x :=
  missing_iff check_c4522fdc9e03_4 x
example : tests check_c4522fdc9e03_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第三十二条（节选）　工业园区管理机构应当建立园区节水服务平台，鼓励企业间串联用水、分质用水及水资源梯级优化利用。
并列两项任务
-/
def check_4e54edfe860c_32 : Rule := ⟨"工业园区管理机构", "建立园区节水服务平台", "鼓励企业间串联用水、分质用水及水资源梯级优化利用", []⟩
theorem rule_4e54edfe860c_32 (x : Record) :
    review check_4e54edfe860c_32 x = .missing ↔ gap check_4e54edfe860c_32 x :=
  missing_iff check_4e54edfe860c_32 x
example : tests check_4e54edfe860c_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第三十三条（节选）　市、县（区）人民政府有关行政主管部门应当采取措施，提高高耗水工业企业准入标准，鼓励发展节水型企业，引导已建成高耗水工业企业进行节水技术改造。
并列四项任务
-/
def check_4e54edfe860c_33 : Rule := ⟨"市、县（区）人民政府有关行政主管部门", "采取措施", "提高高耗水工业企业准入标准", ["鼓励发展节水型企业", "引导已建成高耗水工业企业进行节水技术改造"]⟩
theorem rule_4e54edfe860c_33 (x : Record) :
    review check_4e54edfe860c_33 x = .missing ↔ gap check_4e54edfe860c_33 x :=
  missing_iff check_4e54edfe860c_33 x
example : tests check_4e54edfe860c_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第四十条（节选）　市、县（区）人民政府应当建立充分反映供水成本、市场供求关系、推进水资源集约节约利用的分类水价、分档水价等定价机制，实行有利于促进节约用水和水资源合理配置的水价政策。
并列两项任务
-/
def check_4e54edfe860c_40 : Rule := ⟨"市、县（区）人民政府", "建立充分反映供水成本、市场供求关系、推进水资源集约节约利用的分类水价、分档水价等定价机制", "实行有利于促进节约用水和水资源合理配置的水价政策", []⟩
theorem rule_4e54edfe860c_40 (x : Record) :
    review check_4e54edfe860c_40 x = .missing ↔ gap check_4e54edfe860c_40 x :=
  missing_iff check_4e54edfe860c_40 x
example : tests check_4e54edfe860c_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第四十一条（节选）　市、县（区）人民政府应当建立水权交易制度，鼓励地区间、行业间、用水户间按照国家有关规定进行水权交易。
并列两项任务
-/
def check_4e54edfe860c_41 : Rule := ⟨"市、县（区）人民政府", "建立水权交易制度", "鼓励地区间、行业间、用水户间按照国家有关规定进行水权交易", []⟩
theorem rule_4e54edfe860c_41 (x : Record) :
    review check_4e54edfe860c_41 x = .missing ↔ gap check_4e54edfe860c_41 x :=
  missing_iff check_4e54edfe860c_41 x
example : tests check_4e54edfe860c_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第四十三条（节选）　市、县（区）人民政府应当培育和发展节水产业，加强节水科学技术推广体系建设，推广使用先进适用的节水技术和产品。
并列三项任务
-/
def check_4e54edfe860c_43 : Rule := ⟨"市、县（区）人民政府", "培育和发展节水产业", "加强节水科学技术推广体系建设", ["推广使用先进适用的节水技术和产品"]⟩
theorem rule_4e54edfe860c_43 (x : Record) :
    review check_4e54edfe860c_43 x = .missing ↔ gap check_4e54edfe860c_43 x :=
  missing_iff check_4e54edfe860c_43 x
example : tests check_4e54edfe860c_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第四十四条（节选）　市、县（区）人民政府应当制定优惠政策，支持农业、林草业、畜牧业等领域推广高效节水技术。
并列两项任务
-/
def check_4e54edfe860c_44 : Rule := ⟨"市、县（区）人民政府", "制定优惠政策", "支持农业、林草业、畜牧业等领域推广高效节水技术", []⟩
theorem rule_4e54edfe860c_44 (x : Record) :
    review check_4e54edfe860c_44 x = .missing ↔ gap check_4e54edfe860c_44 x :=
  missing_iff check_4e54edfe860c_44 x
example : tests check_4e54edfe860c_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第七条（节选）　市、县（区）人民政府应当鼓励和支持防沙治沙科技创新，研究、引进和推广新技术、新模式，加快培养防沙治沙专业技术人才。
并列三项任务
-/
def check_39c0eee88c4c_7 : Rule := ⟨"市、县（区）人民政府", "鼓励和支持防沙治沙科技创新", "研究、引进和推广新技术、新模式", ["加快培养防沙治沙专业技术人才"]⟩
theorem rule_39c0eee88c4c_7 (x : Record) :
    review check_39c0eee88c4c_7 x = .missing ↔ gap check_39c0eee88c4c_7 x :=
  missing_iff check_39c0eee88c4c_7 x
example : tests check_39c0eee88c4c_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第十九条（节选）　市、县（区）人民政府应当加强水资源管理，推广节水技术，实施节水灌溉工程，提高水资源利用率。
并列四项任务
-/
def check_39c0eee88c4c_19 : Rule := ⟨"市、县（区）人民政府", "加强水资源管理", "推广节水技术", ["实施节水灌溉工程", "提高水资源利用率"]⟩
theorem rule_39c0eee88c4c_19 (x : Record) :
    review check_39c0eee88c4c_19 x = .missing ↔ gap check_39c0eee88c4c_19 x :=
  missing_iff check_39c0eee88c4c_19 x
example : tests check_39c0eee88c4c_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《武威市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5
原文节选
第二十三条（节选）　市、县（区）人民政府应当加强防沙治沙工程的组织实施和监管，加快防沙治沙示范区建设。
并列两项任务
-/
def check_39c0eee88c4c_23 : Rule := ⟨"市、县（区）人民政府", "加强防沙治沙工程的组织实施和监管", "加快防沙治沙示范区建设", []⟩
theorem rule_39c0eee88c4c_23 (x : Record) :
    review check_39c0eee88c4c_23 x = .missing ↔ gap check_39c0eee88c4c_23 x :=
  missing_iff check_39c0eee88c4c_23 x
example : tests check_39c0eee88c4c_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
