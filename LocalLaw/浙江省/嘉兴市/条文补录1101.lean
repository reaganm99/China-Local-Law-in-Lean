import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门、单位应当加强儿童发展各领域专业人才队伍建设，制定并实施人才培养和职业培训规划，建立人才激励机制，提升专业化、规范化水平。
并列四项任务
-/
def check_7c267787f2b9_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、单位", "加强儿童发展各领域专业人才队伍建设", "制定并实施人才培养和职业培训规划", ["建立人才激励机制", "提升专业化、规范化水平"]⟩
theorem rule_7c267787f2b9_6 (x : Record) :
    review check_7c267787f2b9_6 x = .missing ↔ gap check_7c267787f2b9_6 x :=
  missing_iff check_7c267787f2b9_6 x
example : tests check_7c267787f2b9_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当加强儿童友好城市建设宣传教育，提高儿童友好城市建设的公众知晓度和参与度。
并列两项任务
-/
def check_7c267787f2b9_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强儿童友好城市建设宣传教育", "提高儿童友好城市建设的公众知晓度和参与度", []⟩
theorem rule_7c267787f2b9_7 (x : Record) :
    review check_7c267787f2b9_7 x = .missing ↔ gap check_7c267787f2b9_7 x :=
  missing_iff check_7c267787f2b9_7 x
example : tests check_7c267787f2b9_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第十四条（节选）　市、县（市、区）人民政府应当完善学前教育保障机制，提高普及普惠水平；
并列两项任务
-/
def check_7c267787f2b9_14 : Rule := ⟨"市、县（市、区）人民政府", "完善学前教育保障机制", "提高普及普惠水平", []⟩
theorem rule_7c267787f2b9_14 (x : Record) :
    review check_7c267787f2b9_14 x = .missing ↔ gap check_7c267787f2b9_14 x :=
  missing_iff check_7c267787f2b9_14 x
example : tests check_7c267787f2b9_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第十六条（节选）　教育、卫生健康等部门应当加强儿童心理健康和精神卫生教育，建立儿童心理问题早期发现和及时干预机制，做好心理危机干预以及精神障碍早期识别、诊断和治疗等工作。
并列三项任务
-/
def check_7c267787f2b9_16 : Rule := ⟨"教育、卫生健康等部门", "加强儿童心理健康和精神卫生教育", "建立儿童心理问题早期发现和及时干预机制", ["做好心理危机干预以及精神障碍早期识别、诊断和治疗等工作"]⟩
theorem rule_7c267787f2b9_16 (x : Record) :
    review check_7c267787f2b9_16 x = .missing ↔ gap check_7c267787f2b9_16 x :=
  missing_iff check_7c267787f2b9_16 x
example : tests check_7c267787f2b9_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第十八条（节选）　市、县（市、区）人民政府应当推动流动儿童在居住地享有公平、便利、优质的基础教育、卫生健康、文化体育等基本公共服务，促进流动儿童融入当地生活。
并列两项任务
-/
def check_7c267787f2b9_18 : Rule := ⟨"市、县（市、区）人民政府", "推动流动儿童在居住地享有公平、便利、优质的基础教育、卫生健康、文化体育等基本公共服务", "促进流动儿童融入当地生活", []⟩
theorem rule_7c267787f2b9_18 (x : Record) :
    review check_7c267787f2b9_18 x = .missing ↔ gap check_7c267787f2b9_18 x :=
  missing_iff check_7c267787f2b9_18 x
example : tests check_7c267787f2b9_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第十九条（节选）　民政、卫生健康、残联等部门和组织应当推进儿童残疾预防、早期筛查和残疾儿童康复服务，推动儿童康复医疗机构规范化建设。
并列两项任务
-/
def check_7c267787f2b9_19 : Rule := ⟨"民政、卫生健康、残联等部门和组织", "推进儿童残疾预防、早期筛查和残疾儿童康复服务", "推动儿童康复医疗机构规范化建设", []⟩
theorem rule_7c267787f2b9_19 (x : Record) :
    review check_7c267787f2b9_19 x = .missing ↔ gap check_7c267787f2b9_19 x :=
  missing_iff check_7c267787f2b9_19 x
example : tests check_7c267787f2b9_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加强儿童友好空间建设，推进城市街区、社区、道路以及学校、医院、公园、公共图书馆、文化馆、博物馆、体育场所、绿地、公共交通等各类服务设施和场地适儿化改造，建设适合儿童的服务设施和标识标牌系统；
并列三项任务
-/
def check_7c267787f2b9_20 : Rule := ⟨"市、县（市、区）人民政府", "加强儿童友好空间建设", "推进城市街区、社区、道路以及学校、医院、公园、公共图书馆、文化馆、博物馆、体育场所、绿地、公共交通等各类服务设施和场地适儿化改造", ["建设适合儿童的服务设施和标识标牌系统"]⟩
theorem rule_7c267787f2b9_20 (x : Record) :
    review check_7c267787f2b9_20 x = .missing ↔ gap check_7c267787f2b9_20 x :=
  missing_iff check_7c267787f2b9_20 x
example : tests check_7c267787f2b9_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第二十三条（节选）　市、县（市、区）人民政府有关部门应当完善和推广慢行交通体系，加强人行道、自行车道规划建设，优化校园周边步行线路和人行设施，完善城市公共交通场站、过街无障碍设施，保障儿童出行安全。
并列五项任务
-/
def check_7c267787f2b9_23 : Rule := ⟨"市、县（市、区）人民政府有关部门", "完善和推广慢行交通体系", "加强人行道、自行车道规划建设", ["优化校园周边步行线路和人行设施", "完善城市公共交通场站、过街无障碍设施", "保障儿童出行安全"]⟩
theorem rule_7c267787f2b9_23 (x : Record) :
    review check_7c267787f2b9_23 x = .missing ↔ gap check_7c267787f2b9_23 x :=
  missing_iff check_7c267787f2b9_23 x
example : tests check_7c267787f2b9_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当推动家庭教育指导服务中心和服务站点建设，健全家庭教育公共服务体系。
并列两项任务
-/
def check_7c267787f2b9_28 : Rule := ⟨"市、县（市、区）人民政府", "推动家庭教育指导服务中心和服务站点建设", "健全家庭教育公共服务体系", []⟩
theorem rule_7c267787f2b9_28 (x : Record) :
    review check_7c267787f2b9_28 x = .missing ↔ gap check_7c267787f2b9_28 x :=
  missing_iff check_7c267787f2b9_28 x
example : tests check_7c267787f2b9_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当推进儿童友好理念与本地产业深度融合，促进传统儿童产业转型升级，推动区域儿童产品产业培育和品牌提升，培育和引进儿童相关新产业、新业态、新模式。
并列四项任务
-/
def check_7c267787f2b9_29 : Rule := ⟨"市、县（市、区）人民政府", "推进儿童友好理念与本地产业深度融合", "促进传统儿童产业转型升级", ["推动区域儿童产品产业培育和品牌提升", "培育和引进儿童相关新产业、新业态、新模式"]⟩
theorem rule_7c267787f2b9_29 (x : Record) :
    review check_7c267787f2b9_29 x = .missing ↔ gap check_7c267787f2b9_29 x :=
  missing_iff check_7c267787f2b9_29 x
example : tests check_7c267787f2b9_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第三十一条（节选）　市、县（市、区）人民政府及其有关部门应当推动儿童公共文化体育设施建设，加强儿童公共文化体育服务供给。
并列两项任务
-/
def check_7c267787f2b9_31 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "推动儿童公共文化体育设施建设", "加强儿童公共文化体育服务供给", []⟩
theorem rule_7c267787f2b9_31 (x : Record) :
    review check_7c267787f2b9_31 x = .missing ↔ gap check_7c267787f2b9_31 x :=
  missing_iff check_7c267787f2b9_31 x
example : tests check_7c267787f2b9_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对全民健身工作的组织领导，制定全民健身实施计划，完善工作协调机制，建立与本地经济社会发展水平相适应的财政保障机制。
并列四项任务
-/
def check_fa5b38d0eb39_3 : Rule := ⟨"市、县（市、区）人民政府", "加强对全民健身工作的组织领导", "制定全民健身实施计划", ["完善工作协调机制", "建立与本地经济社会发展水平相适应的财政保障机制"]⟩
theorem rule_fa5b38d0eb39_3 (x : Record) :
    review check_fa5b38d0eb39_3 x = .missing ↔ gap check_fa5b38d0eb39_3 x :=
  missing_iff check_fa5b38d0eb39_3 x
example : tests check_fa5b38d0eb39_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第十七条（节选）　体育、教育主管部门应当整合青少年体育赛事，健全分学段、跨区域的青少年体育赛事体系。
并列两项任务
-/
def check_fa5b38d0eb39_17 : Rule := ⟨"体育、教育主管部门", "整合青少年体育赛事", "健全分学段、跨区域的青少年体育赛事体系", []⟩
theorem rule_fa5b38d0eb39_17 (x : Record) :
    review check_fa5b38d0eb39_17 x = .missing ↔ gap check_fa5b38d0eb39_17 x :=
  missing_iff check_fa5b38d0eb39_17 x
example : tests check_fa5b38d0eb39_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第十九条（节选）　市、县（市、区）人民政府应当制定和适时调整全民健身服务购买目录，确定购买服务的具体项目和内容。
并列两项任务
-/
def check_fa5b38d0eb39_19 : Rule := ⟨"市、县（市、区）人民政府", "制定和适时调整全民健身服务购买目录", "确定购买服务的具体项目和内容", []⟩
theorem rule_fa5b38d0eb39_19 (x : Record) :
    review check_fa5b38d0eb39_19 x = .missing ↔ gap check_fa5b38d0eb39_19 x :=
  missing_iff check_fa5b38d0eb39_19 x
example : tests check_fa5b38d0eb39_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第二十条（节选）　体育、民政主管部门应当鼓励和支持体育社会组织发展，规范群众性健身团队建设。
并列两项任务
-/
def check_fa5b38d0eb39_20 : Rule := ⟨"体育、民政主管部门", "鼓励和支持体育社会组织发展", "规范群众性健身团队建设", []⟩
theorem rule_fa5b38d0eb39_20 (x : Record) :
    review check_fa5b38d0eb39_20 x = .missing ↔ gap check_fa5b38d0eb39_20 x :=
  missing_iff check_fa5b38d0eb39_20 x
example : tests check_fa5b38d0eb39_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第二十二条（节选）　市场监督管理、商务、体育等主管部门应当加强对体育健身经营活动的监督管理，规范经营行为。
并列两项任务
-/
def check_fa5b38d0eb39_22 : Rule := ⟨"市场监督管理、商务、体育等主管部门", "加强对体育健身经营活动的监督管理", "规范经营行为", []⟩
theorem rule_fa5b38d0eb39_22 (x : Record) :
    review check_fa5b38d0eb39_22 x = .missing ↔ gap check_fa5b38d0eb39_22 x :=
  missing_iff check_fa5b38d0eb39_22 x
example : tests check_fa5b38d0eb39_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第十四条（节选）　文化、教育、体育等部门以及工会、共青团、妇联、文联等群团组织应当推进全民艺术普及，提高公民艺术素养。
并列两项任务
-/
def check_261dd8764af0_14 : Rule := ⟨"文化、教育、体育等部门以及工会、共青团、妇联、文联等群团组织", "推进全民艺术普及", "提高公民艺术素养", []⟩
theorem rule_261dd8764af0_14 (x : Record) :
    review check_261dd8764af0_14 x = .missing ↔ gap check_261dd8764af0_14 x :=
  missing_iff check_261dd8764af0_14 x
example : tests check_261dd8764af0_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市公共文化服务均衡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717
原文节选
第十九条（节选）　公共图书馆、文化馆、纪念馆、博物馆、美术馆等公共文化机构应当推动场馆数智化转型升级，拓展云上数字化服务、沉浸式交互体验等新型文化业态。
并列两项任务
-/
def check_261dd8764af0_19 : Rule := ⟨"公共图书馆、文化馆、纪念馆、博物馆、美术馆等公共文化机构", "推动场馆数智化转型升级", "拓展云上数字化服务、沉浸式交互体验等新型文化业态", []⟩
theorem rule_261dd8764af0_19 (x : Record) :
    review check_261dd8764af0_19 x = .missing ↔ gap check_261dd8764af0_19 x :=
  missing_iff check_261dd8764af0_19 x
example : tests check_261dd8764af0_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文节选
第十六条（节选）　市、县（市、区）建设主管部门应当运用数字化手段，加强绿化资源调查、监测和评价，提高绿化管理水平。
并列三项任务
-/
def check_410af4dcbffe_16 : Rule := ⟨"市、县（市、区）建设主管部门", "运用数字化手段", "加强绿化资源调查、监测和评价", ["提高绿化管理水平"]⟩
theorem rule_410af4dcbffe_16 (x : Record) :
    review check_410af4dcbffe_16 x = .missing ↔ gap check_410af4dcbffe_16 x :=
  missing_iff check_410af4dcbffe_16 x
example : tests check_410af4dcbffe_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855
原文节选
第十四条（节选）　市、县（市、区）人民政府应当建立志愿服务保障和激励机制，完善志愿服务积分管理、嘉许回馈等制度，维护志愿者和志愿服务组织的合法权益。
并列三项任务
-/
def check_93a09c89a283_14 : Rule := ⟨"市、县（市、区）人民政府", "建立志愿服务保障和激励机制", "完善志愿服务积分管理、嘉许回馈等制度", ["维护志愿者和志愿服务组织的合法权益"]⟩
theorem rule_93a09c89a283_14 (x : Record) :
    review check_93a09c89a283_14 x = .missing ↔ gap check_93a09c89a283_14 x :=
  missing_iff check_93a09c89a283_14 x
example : tests check_93a09c89a283_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立综合协调机制，研究解决停车场规划、建设、使用和管理中的重大问题。
并列两项任务
-/
def check_b6589fee1801_4 : Rule := ⟨"市、县（市、区）人民政府", "建立综合协调机制", "研究解决停车场规划、建设、使用和管理中的重大问题", []⟩
theorem rule_b6589fee1801_4 (x : Record) :
    review check_b6589fee1801_4 x = .missing ↔ gap check_b6589fee1801_4 x :=
  missing_iff check_b6589fee1801_4 x
example : tests check_b6589fee1801_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第六条（节选）　市场监督管理、数据、金融等部门应当加强信息互通，提升科创类基金在准入、募资、投资、退出等环节的便利化程度。
并列两项任务
-/
def check_5af9795e48ed_6 : Rule := ⟨"市场监督管理、数据、金融等部门", "加强信息互通", "提升科创类基金在准入、募资、投资、退出等环节的便利化程度", []⟩
theorem rule_5af9795e48ed_6 (x : Record) :
    review check_5af9795e48ed_6 x = .missing ↔ gap check_5af9795e48ed_6 x :=
  missing_iff check_5af9795e48ed_6 x
example : tests check_5af9795e48ed_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立以尽职合规责任豁免为核心的容错机制，制定科创类引导基金运作管理尽职免责办法，明确尽职免责认定情形和流程。
并列三项任务
-/
def check_5af9795e48ed_8 : Rule := ⟨"市、县（市、区）人民政府", "建立以尽职合规责任豁免为核心的容错机制", "制定科创类引导基金运作管理尽职免责办法", ["明确尽职免责认定情形和流程"]⟩
theorem rule_5af9795e48ed_8 (x : Record) :
    review check_5af9795e48ed_8 x = .missing ↔ gap check_5af9795e48ed_8 x :=
  missing_iff check_5af9795e48ed_8 x
example : tests check_5af9795e48ed_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第十一条（节选）　市、县（市、区）人民政府应当推动政府性融资担保体系建设，建立健全资本金补充、绩效评价等机制，发挥政府性融资担保机构为科创企业融资增信作用。
并列三项任务
-/
def check_5af9795e48ed_11 : Rule := ⟨"市、县（市、区）人民政府", "推动政府性融资担保体系建设", "建立健全资本金补充、绩效评价等机制", ["发挥政府性融资担保机构为科创企业融资增信作用"]⟩
theorem rule_5af9795e48ed_11 (x : Record) :
    review check_5af9795e48ed_11 x = .missing ↔ gap check_5af9795e48ed_11 x :=
  missing_iff check_5af9795e48ed_11 x
example : tests check_5af9795e48ed_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第十六条（节选）　市、县（市、区）人民政府应当加强对科创金融人才的引进和培养，支持在嘉高校开设适应科创金融发展需要的专业课程。
并列两项任务
-/
def check_5af9795e48ed_16 : Rule := ⟨"市、县（市、区）人民政府", "加强对科创金融人才的引进和培养", "支持在嘉高校开设适应科创金融发展需要的专业课程", []⟩
theorem rule_5af9795e48ed_16 (x : Record) :
    review check_5af9795e48ed_16 x = .missing ↔ gap check_5af9795e48ed_16 x :=
  missing_iff check_5af9795e48ed_16 x
example : tests check_5af9795e48ed_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第十八条（节选）　地方金融工作部门应当推动金融机构严格落实金融风险防控主体责任，建立科创金融风险报告制度，加强风险信息披露和共享，建立健全科创企业风险监测预警机制，提升风险监测预警能力。
并列五项任务
-/
def check_5af9795e48ed_18 : Rule := ⟨"地方金融工作部门", "推动金融机构严格落实金融风险防控主体责任", "建立科创金融风险报告制度", ["加强风险信息披露和共享", "建立健全科创企业风险监测预警机制", "提升风险监测预警能力"]⟩
theorem rule_5af9795e48ed_18 (x : Record) :
    review check_5af9795e48ed_18 x = .missing ↔ gap check_5af9795e48ed_18 x :=
  missing_iff check_5af9795e48ed_18 x
example : tests check_5af9795e48ed_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《嘉兴市综合查一次若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8980cf46ca
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内综合查一次工作的组织领导和监督检查，协调解决综合查一次工作中的重大问题。
并列两项任务
-/
def check_67aa02b4bbb1_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对本行政区域内综合查一次工作的组织领导和监督检查", "协调解决综合查一次工作中的重大问题", []⟩
theorem rule_67aa02b4bbb1_4 (x : Record) :
    review check_67aa02b4bbb1_4 x = .missing ↔ gap check_67aa02b4bbb1_4 x :=
  missing_iff check_67aa02b4bbb1_4 x
example : tests check_67aa02b4bbb1_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
