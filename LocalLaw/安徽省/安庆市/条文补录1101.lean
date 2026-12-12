import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第十条（节选）　市、县（市）、区人民政府应当推进依托重点旅游景区（景点）、旅游度假区、旅游休闲街区、特色旅游村、风景廊道等发展乡村民宿，支持乡村民宿集群配套设施建设，促进乡村民宿集群化发展。
并列三项任务
-/
def check_f379102c28b8_10 : Rule := ⟨"市、县（市）、区人民政府", "推进依托重点旅游景区（景点）、旅游度假区、旅游休闲街区、特色旅游村、风景廊道等发展乡村民宿", "支持乡村民宿集群配套设施建设", ["促进乡村民宿集群化发展"]⟩
theorem rule_f379102c28b8_10 (x : Record) :
    review check_f379102c28b8_10 x = .missing ↔ gap check_f379102c28b8_10 x :=
  missing_iff check_f379102c28b8_10 x
example : tests check_f379102c28b8_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安庆市乡村民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36
原文节选
第十二条（节选）　市、县（市）、区人民政府应当统筹文化和旅游发展、乡村振兴等相关资金，支持乡村民宿产业发展。
并列两项任务
-/
def check_f379102c28b8_12 : Rule := ⟨"市、县（市）、区人民政府", "统筹文化和旅游发展、乡村振兴等相关资金", "支持乡村民宿产业发展", []⟩
theorem rule_f379102c28b8_12 (x : Record) :
    review check_f379102c28b8_12 x = .missing ↔ gap check_f379102c28b8_12 x :=
  missing_iff check_f379102c28b8_12 x
example : tests check_f379102c28b8_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第七条（节选）　城市管理主管部门应当指导居民委员会、物业服务企业、业主委员会和居民履行城市管理义务，协助和监督城市管理活动。
并列两项任务
-/
def check_574d7433afa3_7 : Rule := ⟨"城市管理主管部门", "指导居民委员会、物业服务企业、业主委员会和居民履行城市管理义务", "协助和监督城市管理活动", []⟩
theorem rule_574d7433afa3_7 (x : Record) :
    review check_574d7433afa3_7 x = .missing ↔ gap check_574d7433afa3_7 x :=
  missing_iff check_574d7433afa3_7 x
example : tests check_574d7433afa3_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第二十九条（节选）　市、县人民政府及其城市管理相关部门应当制定相应的城市管理突发事件应急预案，开展必要的应急演练。
并列两项任务
-/
def check_574d7433afa3_29 : Rule := ⟨"市、县人民政府及其城市管理相关部门", "制定相应的城市管理突发事件应急预案", "开展必要的应急演练", []⟩
theorem rule_574d7433afa3_29 (x : Record) :
    review check_574d7433afa3_29 x = .missing ↔ gap check_574d7433afa3_29 x :=
  missing_iff check_574d7433afa3_29 x
example : tests check_574d7433afa3_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第二十五条（节选）　市、县（市、区）人民政府及有关部门应当加强村容村貌整治，改善农村人居环境。
并列两项任务
-/
def check_85609d084b91_25 : Rule := ⟨"市、县（市、区）人民政府及有关部门", "加强村容村貌整治", "改善农村人居环境", []⟩
theorem rule_85609d084b91_25 (x : Record) :
    review check_85609d084b91_25 x = .missing ↔ gap check_85609d084b91_25 x :=
  missing_iff check_85609d084b91_25 x
example : tests check_85609d084b91_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第三十一条（节选）　公安机关交通管理部门、交通运输部门应当加强交通安全宣传和交通管理，倡导文明出行。
并列两项任务
-/
def check_85609d084b91_31 : Rule := ⟨"公安机关交通管理部门、交通运输部门", "加强交通安全宣传和交通管理", "倡导文明出行", []⟩
theorem rule_85609d084b91_31 (x : Record) :
    review check_85609d084b91_31 x = .missing ↔ gap check_85609d084b91_31 x :=
  missing_iff check_85609d084b91_31 x
example : tests check_85609d084b91_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第三十六条（节选）　市、县（市、区）精神文明建设指导委员会及其他有关部门应当组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性创建活动，提升全民道德素质和社会文明程度。
并列两项任务
-/
def check_85609d084b91_36 : Rule := ⟨"市、县（市、区）精神文明建设指导委员会及其他有关部门", "组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等群众性创建活动", "提升全民道德素质和社会文明程度", []⟩
theorem rule_85609d084b91_36 (x : Record) :
    review check_85609d084b91_36 x = .missing ↔ gap check_85609d084b91_36 x :=
  missing_iff check_85609d084b91_36 x
example : tests check_85609d084b91_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第八条（节选）　市、县（市、区）人民政府应当组织发展改革、工业和信息化、公安、生态环境、交通运输、商务、应急管理、市场监管等有关部门建立联防联控工作机制，依法查处非法加油站（点）、非法油罐车。
并列两项任务
-/
def check_610e69c3c7a6_8 : Rule := ⟨"市、县（市、区）人民政府", "组织发展改革、工业和信息化、公安、生态环境、交通运输、商务、应急管理、市场监管等有关部门建立联防联控工作机制", "依法查处非法加油站（点）、非法油罐车", []⟩
theorem rule_610e69c3c7a6_8 (x : Record) :
    review check_610e69c3c7a6_8 x = .missing ↔ gap check_610e69c3c7a6_8 x :=
  missing_iff check_610e69c3c7a6_8 x
example : tests check_610e69c3c7a6_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第二十二条（节选）　工业和信息化、自然资源和规划、住房城乡建设、交通运输、农业农村、水利、林业、城市管理、重点工程等有关部门应当加强所管辖行业在用非道路移动机械的监督管理，并配合生态环境部门在非道路移动机械集中停放地、维修地、使用地对非道路移动机械的大气污染物排放状况进行监督抽测。
并列两项任务
-/
def check_610e69c3c7a6_22 : Rule := ⟨"工业和信息化、自然资源和规划、住房城乡建设、交通运输、农业农村、水利、林业、城市管理、重点工程等有关部门", "加强所管辖行业在用非道路移动机械的监督管理", "并配合生态环境部门在非道路移动机械集中停放地、维修地、使用地对非道路移动机械的大气污染物排放状况进行监督抽测", []⟩
theorem rule_610e69c3c7a6_22 (x : Record) :
    review check_610e69c3c7a6_22 x = .missing ↔ gap check_610e69c3c7a6_22 x :=
  missing_iff check_610e69c3c7a6_22 x
example : tests check_610e69c3c7a6_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
