import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《雅安市城区公共停车场管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a
原文节选
第十八条（节选）　市、县（区）人民政府应当建立智慧化城市停车信息综合管理服务平台，收集并实时向社会公布公共停车场分布位置、使用状况、收费标准、泊位数量和余量等信息，推动公共停车场管理智能化、信息化建设。
并列三项任务
-/
def check_27469e382ad1_18 : Rule := ⟨"市、县（区）人民政府", "建立智慧化城市停车信息综合管理服务平台", "收集并实时向社会公布公共停车场分布位置、使用状况、收费标准、泊位数量和余量等信息", ["推动公共停车场管理智能化、信息化建设"]⟩
theorem rule_27469e382ad1_18 (x : Record) :
    review check_27469e382ad1_18 x = .missing ↔ gap check_27469e382ad1_18 x :=
  missing_iff check_27469e382ad1_18 x
example : tests check_27469e382ad1_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第八条（节选）　市、县（区）人民政府应当加强对红军长征遗址、纪念馆、博物馆等爱国主义教育基地以及革命纪念设施的保护、建设、管理和使用，组织开展爱国主义、民族团结和革命传统等教育活动。
并列两项任务
-/
def check_b9cd9e1204d7_8 : Rule := ⟨"市、县（区）人民政府", "加强对红军长征遗址、纪念馆、博物馆等爱国主义教育基地以及革命纪念设施的保护、建设、管理和使用", "组织开展爱国主义、民族团结和革命传统等教育活动", []⟩
theorem rule_b9cd9e1204d7_8 (x : Record) :
    review check_b9cd9e1204d7_8 x = .missing ↔ gap check_b9cd9e1204d7_8 x :=
  missing_iff check_b9cd9e1204d7_8 x
example : tests check_b9cd9e1204d7_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第二十一条（节选）　国家机关、公共事业单位以及其他从事公共事务管理的组织应当开展具有行业特色的文明行为促进活动，建立高效的投诉处理机制。
并列两项任务
-/
def check_b9cd9e1204d7_21 : Rule := ⟨"国家机关、公共事业单位以及其他从事公共事务管理的组织", "开展具有行业特色的文明行为促进活动", "建立高效的投诉处理机制", []⟩
theorem rule_b9cd9e1204d7_21 (x : Record) :
    review check_b9cd9e1204d7_21 x = .missing ↔ gap check_b9cd9e1204d7_21 x :=
  missing_iff check_b9cd9e1204d7_21 x
example : tests check_b9cd9e1204d7_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第十八条（节选）　市、县（区）人民政府应当加强基地绿色（有机）农产品品牌培育，支持基地内的农业生产主体参加各类农产品展示展销和品牌宣传活动，扩大品牌知名度和影响力。
并列三项任务
-/
def check_93b4615cd526_18 : Rule := ⟨"市、县（区）人民政府", "加强基地绿色（有机）农产品品牌培育", "支持基地内的农业生产主体参加各类农产品展示展销和品牌宣传活动", ["扩大品牌知名度和影响力"]⟩
theorem rule_93b4615cd526_18 (x : Record) :
    review check_93b4615cd526_18 x = .missing ↔ gap check_93b4615cd526_18 x :=
  missing_iff check_93b4615cd526_18 x
example : tests check_93b4615cd526_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第十九条（节选）　市、县（区）人民政府应当建立绿色（有机）农产品可追溯体系，提高基地农产品质量，促进绿色农业健康发展。
并列三项任务
-/
def check_93b4615cd526_19 : Rule := ⟨"市、县（区）人民政府", "建立绿色（有机）农产品可追溯体系", "提高基地农产品质量", ["促进绿色农业健康发展"]⟩
theorem rule_93b4615cd526_19 (x : Record) :
    review check_93b4615cd526_19 x = .missing ↔ gap check_93b4615cd526_19 x :=
  missing_iff check_93b4615cd526_19 x
example : tests check_93b4615cd526_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《雅安市绿色（有机）农产品基地保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f
原文节选
第二十一条（节选）　市、县（区）人民政府农业农村主管部门应当公布举报电话，接受单位和个人举报、投诉，并及时处理。
并列三项任务
-/
def check_93b4615cd526_21 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", "公布举报电话", "接受单位和个人举报、投诉", ["并及时处理"]⟩
theorem rule_93b4615cd526_21 (x : Record) :
    review check_93b4615cd526_21 x = .missing ↔ gap check_93b4615cd526_21 x :=
  missing_iff check_93b4615cd526_21 x
example : tests check_93b4615cd526_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
原文节选
第六条（节选）　市、县（区）人民政府应当制定突发事件总体应急预案，组织制定自然灾害专项应急预案；
并列两项任务
-/
def check_fadea460627b_6 : Rule := ⟨"市、县（区）人民政府", "制定突发事件总体应急预案", "组织制定自然灾害专项应急预案", []⟩
theorem rule_fadea460627b_6 (x : Record) :
    review check_fadea460627b_6 x = .missing ↔ gap check_fadea460627b_6 x :=
  missing_iff check_fadea460627b_6 x
example : tests check_fadea460627b_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第十八条（节选）　市、县（区）人民政府应当加强蒙顶山野生茶树、蒙山群体种、科研选育的茶树单株等茶树种质资源保护，加强茶树种质资源保护区（地）、种质资源库（圃）建设，推动建立国家级茶树种质资源库。
并列三项任务
-/
def check_38cd5cd7c107_18 : Rule := ⟨"市、县（区）人民政府", "加强蒙顶山野生茶树、蒙山群体种、科研选育的茶树单株等茶树种质资源保护", "加强茶树种质资源保护区（地）、种质资源库（圃）建设", ["推动建立国家级茶树种质资源库"]⟩
theorem rule_38cd5cd7c107_18 (x : Record) :
    review check_38cd5cd7c107_18 x = .missing ↔ gap check_38cd5cd7c107_18 x :=
  missing_iff check_38cd5cd7c107_18 x
example : tests check_38cd5cd7c107_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第二十条（节选）　市、县（区）人民政府应当加强蒙顶山茶品牌保护，推进蒙顶山茶的国际互认、品牌评价体系建设等。
并列两项任务
-/
def check_38cd5cd7c107_20 : Rule := ⟨"市、县（区）人民政府", "加强蒙顶山茶品牌保护", "推进蒙顶山茶的国际互认、品牌评价体系建设等", []⟩
theorem rule_38cd5cd7c107_20 (x : Record) :
    review check_38cd5cd7c107_20 x = .missing ↔ gap check_38cd5cd7c107_20 x :=
  missing_iff check_38cd5cd7c107_20 x
example : tests check_38cd5cd7c107_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第三十二条（节选）　县（区）人民政府应当推进农村垃圾就地分类、资源化利用和处理，建立农村有机废弃物收集、转化、利用网络体系；
并列两项任务
-/
def check_8eb83104e554_32 : Rule := ⟨"县（区）人民政府", "推进农村垃圾就地分类、资源化利用和处理", "建立农村有机废弃物收集、转化、利用网络体系", []⟩
theorem rule_8eb83104e554_32 (x : Record) :
    review check_8eb83104e554_32 x = .missing ↔ gap check_8eb83104e554_32 x :=
  missing_iff check_8eb83104e554_32 x
example : tests check_8eb83104e554_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
