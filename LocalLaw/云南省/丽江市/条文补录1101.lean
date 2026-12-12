import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第三十三条（节选）　旅游经营者、旅游从业人员应当加强对旅游者生活垃圾分类知识的宣传，引导旅游者正确分类投放生活垃圾。
并列两项任务
-/
def check_8aaffd0a314c_33 : Rule := ⟨"旅游经营者、旅游从业人员", "加强对旅游者生活垃圾分类知识的宣传", "引导旅游者正确分类投放生活垃圾", []⟩
theorem rule_8aaffd0a314c_33 (x : Record) :
    review check_8aaffd0a314c_33 x = .missing ↔ gap check_8aaffd0a314c_33 x :=
  missing_iff check_8aaffd0a314c_33 x
example : tests check_8aaffd0a314c_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第十条（节选）　县（区）、乡（镇）人民政府、街道办事处和城市管理相关部门应当建立辖区违法占地、违章建设等日常巡查和执法责任制度，及时制止和查处城市规划区内的违法建设等行为。
并列两项任务
-/
def check_66e083786c55_10 : Rule := ⟨"县（区）、乡（镇）人民政府、街道办事处和城市管理相关部门", "建立辖区违法占地、违章建设等日常巡查和执法责任制度", "及时制止和查处城市规划区内的违法建设等行为", []⟩
theorem rule_66e083786c55_10 (x : Record) :
    review check_66e083786c55_10 x = .missing ↔ gap check_66e083786c55_10 x :=
  missing_iff check_66e083786c55_10 x
example : tests check_66e083786c55_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第二十一条（节选）　市、县（区）人民政府及其有关行政主管部门应当加强市容环境卫生管理，统筹城乡垃圾收集处理。
并列两项任务
-/
def check_66e083786c55_21 : Rule := ⟨"市、县（区）人民政府及其有关行政主管部门", "加强市容环境卫生管理", "统筹城乡垃圾收集处理", []⟩
theorem rule_66e083786c55_21 (x : Record) :
    review check_66e083786c55_21 x = .missing ↔ gap check_66e083786c55_21 x :=
  missing_iff check_66e083786c55_21 x
example : tests check_66e083786c55_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第十九条（节选）　市、县（区）人民政府及其有关部门应当建立健全文明促进工作目标责任制、考核制度等工作制度和机制，配备相应工作力量，组织开展文明实践活动，提升全社会的文明意识，促进全社会文明行为习惯的养成。
并列五项任务
-/
def check_7e89b130f6b0_19 : Rule := ⟨"市、县（区）人民政府及其有关部门", "建立健全文明促进工作目标责任制、考核制度等工作制度和机制", "配备相应工作力量", ["组织开展文明实践活动", "提升全社会的文明意识", "促进全社会文明行为习惯的养成"]⟩
theorem rule_7e89b130f6b0_19 (x : Record) :
    review check_7e89b130f6b0_19 x = .missing ↔ gap check_7e89b130f6b0_19 x :=
  missing_iff check_7e89b130f6b0_19 x
example : tests check_7e89b130f6b0_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第二十七条（节选）　市、县（区）人民政府旅游主管部门应当加强行业监管，规范旅行社、导游、景点景区经营管理单位经营服务行为。
并列两项任务
-/
def check_7e89b130f6b0_27 : Rule := ⟨"市、县（区）人民政府旅游主管部门", "加强行业监管", "规范旅行社、导游、景点景区经营管理单位经营服务行为", []⟩
theorem rule_7e89b130f6b0_27 (x : Record) :
    review check_7e89b130f6b0_27 x = .missing ↔ gap check_7e89b130f6b0_27 x :=
  missing_iff check_7e89b130f6b0_27 x
example : tests check_7e89b130f6b0_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第十二条（节选）　市、县（区）人民政府应当支持依法合理利用丽江市已经纳入国家级、省级非物质文化遗产的传统美术、舞蹈、音乐、技艺、医药、文化保护区和民俗、民间文学等发展旅游项目，促进文化与旅游业融合发展。
并列两项任务
-/
def check_d62a4ddcdbe3_12 : Rule := ⟨"市、县（区）人民政府", "支持依法合理利用丽江市已经纳入国家级、省级非物质文化遗产的传统美术、舞蹈、音乐、技艺、医药、文化保护区和民俗、民间文学等发展旅游项目", "促进文化与旅游业融合发展", []⟩
theorem rule_d62a4ddcdbe3_12 (x : Record) :
    review check_d62a4ddcdbe3_12 x = .missing ↔ gap check_d62a4ddcdbe3_12 x :=
  missing_iff check_d62a4ddcdbe3_12 x
example : tests check_d62a4ddcdbe3_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第十四条（节选）　市、县（区）、乡（镇）人民政府应当推动乡村旅游与乡村振兴有机结合，建设特色旅游村镇、田园综合体，引导乡村旅游转型升级。
并列三项任务
-/
def check_d62a4ddcdbe3_14 : Rule := ⟨"市、县（区）、乡（镇）人民政府", "推动乡村旅游与乡村振兴有机结合", "建设特色旅游村镇、田园综合体", ["引导乡村旅游转型升级"]⟩
theorem rule_d62a4ddcdbe3_14 (x : Record) :
    review check_d62a4ddcdbe3_14 x = .missing ↔ gap check_d62a4ddcdbe3_14 x :=
  missing_iff check_d62a4ddcdbe3_14 x
example : tests check_d62a4ddcdbe3_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第十五条（节选）　市、县（区）人民政府应当加强漾弓江流域城镇污水集中处理设施及配套管网建设和改造，并保障其正常运行，提高污水收集处理能力。
并列三项任务
-/
def check_05e1837b6982_15 : Rule := ⟨"市、县（区）人民政府", "加强漾弓江流域城镇污水集中处理设施及配套管网建设和改造", "并保障其正常运行", ["提高污水收集处理能力"]⟩
theorem rule_05e1837b6982_15 (x : Record) :
    review check_05e1837b6982_15 x = .missing ↔ gap check_05e1837b6982_15 x :=
  missing_iff check_05e1837b6982_15 x
example : tests check_05e1837b6982_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第十一条（节选）　市、县（区）人民政府应当公布本行政区域内在用、备用集中式饮用水水源地的名称以及保护区范围，实行名录管理。
并列两项任务
-/
def check_c3ea6ddcb00c_11 : Rule := ⟨"市、县（区）人民政府", "公布本行政区域内在用、备用集中式饮用水水源地的名称以及保护区范围", "实行名录管理", []⟩
theorem rule_c3ea6ddcb00c_11 (x : Record) :
    review check_c3ea6ddcb00c_11 x = .missing ↔ gap check_c3ea6ddcb00c_11 x :=
  missing_iff check_c3ea6ddcb00c_11 x
example : tests check_c3ea6ddcb00c_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第二十三条（节选）　市、县（区）人民政府林业和草原主管部门应当加强保护区以及有关流域水土保持林、水源涵养林、人工湿地建设，维护水体的自净能力，保障饮用水水源安全。
并列三项任务
-/
def check_c3ea6ddcb00c_23 : Rule := ⟨"市、县（区）人民政府林业和草原主管部门", "加强保护区以及有关流域水土保持林、水源涵养林、人工湿地建设", "维护水体的自净能力", ["保障饮用水水源安全"]⟩
theorem rule_c3ea6ddcb00c_23 (x : Record) :
    review check_c3ea6ddcb00c_23 x = .missing ↔ gap check_c3ea6ddcb00c_23 x :=
  missing_iff check_c3ea6ddcb00c_23 x
example : tests check_c3ea6ddcb00c_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
