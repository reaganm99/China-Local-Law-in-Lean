import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《鹤岗市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd
原文节选
第十三条（节选）　建设单位应当遵守管理规定，保护公园广场景观及各类设施，采取有效的安全保障措施，设置安全警示标志。
并列四项任务
-/
def check_2908e4d3bf54_13 : Rule := ⟨"建设单位", "遵守管理规定", "保护公园广场景观及各类设施", ["采取有效的安全保障措施", "设置安全警示标志"]⟩
theorem rule_2908e4d3bf54_13 (x : Record) :
    review check_2908e4d3bf54_13 x = .missing ↔ gap check_2908e4d3bf54_13 x :=
  missing_iff check_2908e4d3bf54_13 x
example : tests check_2908e4d3bf54_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第四条（节选）　市、县（区）人民政府应当加强农村人居环境卫生管理的组织领导，建立农村人居环境卫生管理的分级负责工作机制。
并列两项任务
-/
def check_82cd2ca53bbc_4 : Rule := ⟨"市、县（区）人民政府", "加强农村人居环境卫生管理的组织领导", "建立农村人居环境卫生管理的分级负责工作机制", []⟩
theorem rule_82cd2ca53bbc_4 (x : Record) :
    review check_82cd2ca53bbc_4 x = .missing ↔ gap check_82cd2ca53bbc_4 x :=
  missing_iff check_82cd2ca53bbc_4 x
example : tests check_82cd2ca53bbc_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤岗市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579
原文节选
第七条（节选）　市、县（区）人民政府应急管理、消防救援、公安、住房和城乡建设等部门和机构应当建立协作机制，加强居民住宅区消防监督检查、火灾隐患核查、违法行为处罚、信息共享等方面的协作。
并列两项任务
-/
def check_c95a34ffa890_7 : Rule := ⟨"市、县（区）人民政府应急管理、消防救援、公安、住房和城乡建设等部门和机构", "建立协作机制", "加强居民住宅区消防监督检查、火灾隐患核查、违法行为处罚、信息共享等方面的协作", []⟩
theorem rule_c95a34ffa890_7 (x : Record) :
    review check_c95a34ffa890_7 x = .missing ↔ gap check_c95a34ffa890_7 x :=
  missing_iff check_c95a34ffa890_7 x
example : tests check_c95a34ffa890_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第六条（节选）　市、县（区）人民政府应当加强对建筑垃圾管理工作的领导，组织、协调、督促有关部门依法履行建筑垃圾监督管理职责。
并列两项任务
-/
def check_2c926536c027_6 : Rule := ⟨"市、县（区）人民政府", "加强对建筑垃圾管理工作的领导", "组织、协调、督促有关部门依法履行建筑垃圾监督管理职责", []⟩
theorem rule_2c926536c027_6 (x : Record) :
    review check_2c926536c027_6 x = .missing ↔ gap check_2c926536c027_6 x :=
  missing_iff check_2c926536c027_6 x
example : tests check_2c926536c027_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤岗市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29
原文节选
第十九条（节选）　市、县（区）人民政府应当组织市容环境卫生、住房和城乡建设、公安、交通运输、自然资源、生态环境等主管部门建立建筑垃圾管理联合执法机制，依法查处建筑垃圾相关违法行为。
并列两项任务
-/
def check_2c926536c027_19 : Rule := ⟨"市、县（区）人民政府", "组织市容环境卫生、住房和城乡建设、公安、交通运输、自然资源、生态环境等主管部门建立建筑垃圾管理联合执法机制", "依法查处建筑垃圾相关违法行为", []⟩
theorem rule_2c926536c027_19 (x : Record) :
    review check_2c926536c027_19 x = .missing ↔ gap check_2c926536c027_19 x :=
  missing_iff check_2c926536c027_19 x
example : tests check_2c926536c027_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第二十二条（节选）　河道上下游、左右岸、干支流有关各级人民政府及其有关部门应当加强河道管理的协调联动，建立河道相关信息共享机制。
并列两项任务
-/
def check_b1c99735ff53_22 : Rule := ⟨"河道上下游、左右岸、干支流有关各级人民政府及其有关部门", "加强河道管理的协调联动", "建立河道相关信息共享机制", []⟩
theorem rule_b1c99735ff53_22 (x : Record) :
    review check_b1c99735ff53_22 x = .missing ↔ gap check_b1c99735ff53_22 x :=
  missing_iff check_b1c99735ff53_22 x
example : tests check_b1c99735ff53_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤岗市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1
原文节选
第二十三条（节选）　市、县（区）人民政府应当建立河道日常保洁、养护等管理机制，明确责任单位，落实保洁、养护人员，组织开展日常河道管理保护工作。
并列四项任务
-/
def check_b1c99735ff53_23 : Rule := ⟨"市、县（区）人民政府", "建立河道日常保洁、养护等管理机制", "明确责任单位", ["落实保洁、养护人员", "组织开展日常河道管理保护工作"]⟩
theorem rule_b1c99735ff53_23 (x : Record) :
    review check_b1c99735ff53_23 x = .missing ↔ gap check_b1c99735ff53_23 x :=
  missing_iff check_b1c99735ff53_23 x
example : tests check_b1c99735ff53_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《鹤岗市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491
原文节选
第六条（节选）　市、县（区）人民政府有关部门应当开展餐厨垃圾管理相关法律法规及知识的宣传，引导市民节约资源、保护环境，依法履行餐厨垃圾源头减量义务。
并列三项任务
-/
def check_98797d239613_6 : Rule := ⟨"市、县（区）人民政府有关部门", "开展餐厨垃圾管理相关法律法规及知识的宣传", "引导市民节约资源、保护环境", ["依法履行餐厨垃圾源头减量义务"]⟩
theorem rule_98797d239613_6 (x : Record) :
    review check_98797d239613_6 x = .missing ↔ gap check_98797d239613_6 x :=
  missing_iff check_98797d239613_6 x
example : tests check_98797d239613_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
