import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第三条（节选）　市和县、区人民政府应当加强对优化营商环境工作的组织领导，建立健全考核评价、工作激励等相关机制。
并列两项任务
-/
def check_6de6d2071930_3 : Rule := ⟨"市和县、区人民政府", "加强对优化营商环境工作的组织领导", "建立健全考核评价、工作激励等相关机制", []⟩
theorem rule_6de6d2071930_3 (x : Record) :
    review check_6de6d2071930_3 x = .missing ↔ gap check_6de6d2071930_3 x :=
  missing_iff check_6de6d2071930_3 x
example : tests check_6de6d2071930_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第七条（节选）　市和县、区人民政府及其有关部门应当健全市场主体培育、引进机制，制定并落实培育政策措施，促进市场主体发展壮大。
并列三项任务
-/
def check_6de6d2071930_7 : Rule := ⟨"市和县、区人民政府及其有关部门", "健全市场主体培育、引进机制", "制定并落实培育政策措施", ["促进市场主体发展壮大"]⟩
theorem rule_6de6d2071930_7 (x : Record) :
    review check_6de6d2071930_7 x = .missing ↔ gap check_6de6d2071930_7 x :=
  missing_iff check_6de6d2071930_7 x
example : tests check_6de6d2071930_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第八条（节选）　人力资源和社会保障部门应当优化人力资源管理服务，建立人力资源信息共享平台，促进人力资源合理流动和优化配置。
并列三项任务
-/
def check_6de6d2071930_8 : Rule := ⟨"人力资源和社会保障部门", "优化人力资源管理服务", "建立人力资源信息共享平台", ["促进人力资源合理流动和优化配置"]⟩
theorem rule_6de6d2071930_8 (x : Record) :
    review check_6de6d2071930_8 x = .missing ↔ gap check_6de6d2071930_8 x :=
  missing_iff check_6de6d2071930_8 x
example : tests check_6de6d2071930_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜陵市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd069bcd34f0
原文节选
第二十二条（节选）　行政执法部门应当完善行政裁量权基准制度，细化、量化行政裁量权基准，规范行使行政裁量权。
并列三项任务
-/
def check_6de6d2071930_22 : Rule := ⟨"行政执法部门", "完善行政裁量权基准制度", "细化、量化行政裁量权基准", ["规范行使行政裁量权"]⟩
theorem rule_6de6d2071930_22 (x : Record) :
    review check_6de6d2071930_22 x = .missing ↔ gap check_6de6d2071930_22 x :=
  missing_iff check_6de6d2071930_22 x
example : tests check_6de6d2071930_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第五条（节选）　市和县、区人民政府应当加强对养犬管理工作的领导，建立由公安、农业农村、城市管理行政执法、卫生健康、住房和城乡建设等部门参加的养犬管理工作协调机制，统筹协调养犬管理工作。
并列三项任务
-/
def check_50f446337642_5 : Rule := ⟨"市和县、区人民政府", "加强对养犬管理工作的领导", "建立由公安、农业农村、城市管理行政执法、卫生健康、住房和城乡建设等部门参加的养犬管理工作协调机制", ["统筹协调养犬管理工作"]⟩
theorem rule_50f446337642_5 (x : Record) :
    review check_50f446337642_5 x = .missing ↔ gap check_50f446337642_5 x :=
  missing_iff check_50f446337642_5 x
example : tests check_50f446337642_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第八条（节选）　居民委员会、村民委员会和业主委员会、物业服务企业应当协助相关部门开展依法养犬、文明养犬的宣传教育，引导、督促养犬人遵守养犬行为规范。
并列两项任务
-/
def check_50f446337642_8 : Rule := ⟨"居民委员会、村民委员会和业主委员会、物业服务企业", "协助相关部门开展依法养犬、文明养犬的宣传教育", "引导、督促养犬人遵守养犬行为规范", []⟩
theorem rule_50f446337642_8 (x : Record) :
    review check_50f446337642_8 x = .missing ↔ gap check_50f446337642_8 x :=
  missing_iff check_50f446337642_8 x
example : tests check_50f446337642_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第二十四条（节选）　市和县、区精神文明建设工作机构应当组织开展道德模范、身边好人等先进人物推选活动，引导公民参与新时代文明实践活动。
并列两项任务
-/
def check_96e99a09e514_24 : Rule := ⟨"市和县、区精神文明建设工作机构", "组织开展道德模范、身边好人等先进人物推选活动", "引导公民参与新时代文明实践活动", []⟩
theorem rule_96e99a09e514_24 (x : Record) :
    review check_96e99a09e514_24 x = .missing ↔ gap check_96e99a09e514_24 x :=
  missing_iff check_96e99a09e514_24 x
example : tests check_96e99a09e514_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第七条（节选）　市和县、区人民政府及其有关部门应当开展加装电梯的政策和典型宣传工作，提升社会知晓度和参与度。
并列两项任务
-/
def check_39a349172ede_7 : Rule := ⟨"市和县、区人民政府及其有关部门", "开展加装电梯的政策和典型宣传工作", "提升社会知晓度和参与度", []⟩
theorem rule_39a349172ede_7 (x : Record) :
    review check_39a349172ede_7 x = .missing ↔ gap check_39a349172ede_7 x :=
  missing_iff check_39a349172ede_7 x
example : tests check_39a349172ede_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第八条（节选）　市住房和城乡建设部门应当制定加装电梯费用分摊、低层住户出入便利与优待等指导性意见，提供既有多层住宅加装电梯协议示范文本。
并列两项任务
-/
def check_39a349172ede_8 : Rule := ⟨"市住房和城乡建设部门", "制定加装电梯费用分摊、低层住户出入便利与优待等指导性意见", "提供既有多层住宅加装电梯协议示范文本", []⟩
theorem rule_39a349172ede_8 (x : Record) :
    review check_39a349172ede_8 x = .missing ↔ gap check_39a349172ede_8 x :=
  missing_iff check_39a349172ede_8 x
example : tests check_39a349172ede_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜陵市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd827f0055315
原文节选
第五条（节选）　市和县、区人民政府及其有关部门应当加强机动车和非道路移动机械排气污染防治有关法律法规的宣传教育，倡导市民选择公共交通、新能源车、自行车、步行等方式绿色出行。
并列两项任务
-/
def check_d9ed3b481b33_5 : Rule := ⟨"市和县、区人民政府及其有关部门", "加强机动车和非道路移动机械排气污染防治有关法律法规的宣传教育", "倡导市民选择公共交通、新能源车、自行车、步行等方式绿色出行", []⟩
theorem rule_d9ed3b481b33_5 (x : Record) :
    review check_d9ed3b481b33_5 x = .missing ↔ gap check_d9ed3b481b33_5 x :=
  missing_iff check_d9ed3b481b33_5 x
example : tests check_d9ed3b481b33_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文节选
第三条（节选）　市和县、区人民政府应当加强餐厨垃圾管理工作的领导，建立健全餐厨垃圾管理工作协调机制，加强和统筹餐厨垃圾收运处置能力建设，保障经费投入。
并列四项任务
-/
def check_0a50ec50996c_3 : Rule := ⟨"市和县、区人民政府", "加强餐厨垃圾管理工作的领导", "建立健全餐厨垃圾管理工作协调机制", ["加强和统筹餐厨垃圾收运处置能力建设", "保障经费投入"]⟩
theorem rule_0a50ec50996c_3 (x : Record) :
    review check_0a50ec50996c_3 x = .missing ↔ gap check_0a50ec50996c_3 x :=
  missing_iff check_0a50ec50996c_3 x
example : tests check_0a50ec50996c_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铜陵市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d6ff3095b3b
原文节选
第十五条（节选）　市和县、区人民政府应当建立城市管理、公安、生态环境、市场监督管理等相关部门联合执法机制，依法查处餐厨垃圾投放、收集、运输、处置中的违法行为。
并列两项任务
-/
def check_0a50ec50996c_15 : Rule := ⟨"市和县、区人民政府", "建立城市管理、公安、生态环境、市场监督管理等相关部门联合执法机制", "依法查处餐厨垃圾投放、收集、运输、处置中的违法行为", []⟩
theorem rule_0a50ec50996c_15 (x : Record) :
    review check_0a50ec50996c_15 x = .missing ↔ gap check_0a50ec50996c_15 x :=
  missing_iff check_0a50ec50996c_15 x
example : tests check_0a50ec50996c_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
