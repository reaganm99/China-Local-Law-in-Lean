import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《东莞市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d626d3c031e1e
原文节选
第五十八条（节选）　人民法院应当优化破产流程，提高破产案件审判效率，完善执行与破产的信息交流和共享机制，推进执行与破产工作的有序衔接，探索建立重整识别、预重整等破产拯救机制，完善市场主体救治和退出机制。
并列六项任务
-/
def check_1b25e04c884f_58 : Rule := ⟨"人民法院", "优化破产流程", "提高破产案件审判效率", ["完善执行与破产的信息交流和共享机制", "推进执行与破产工作的有序衔接", "探索建立重整识别、预重整等破产拯救机制", "完善市场主体救治和退出机制"]⟩
theorem rule_1b25e04c884f_58 (x : Record) :
    review check_1b25e04c884f_58 x = .missing ↔ gap check_1b25e04c884f_58 x :=
  missing_iff check_1b25e04c884f_58 x
example : tests check_1b25e04c884f_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东莞市出租屋治安与消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72cbb7a222a
原文节选
第十一条（节选）　物业服务人应当配合公安机关、消防救援机构及镇人民政府（街道办事处），做好本物业管理区域内出租屋治安与消防安全管理工作。
并列两项任务
-/
def check_571dfc43995f_11 : Rule := ⟨"物业服务人", "配合公安机关、消防救援机构及镇人民政府（街道办事处）", "做好本物业管理区域内出租屋治安与消防安全管理工作", []⟩
theorem rule_571dfc43995f_11 (x : Record) :
    review check_571dfc43995f_11 x = .missing ↔ gap check_571dfc43995f_11 x :=
  missing_iff check_571dfc43995f_11 x
example : tests check_571dfc43995f_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东莞市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c736aaa18a3
原文节选
第七条（节选）　市人民政府、镇人民政府应当制定城中村改造资金平衡方案，统筹改造资金安排。
并列两项任务
-/
def check_6f9e7ad19338_7 : Rule := ⟨"市人民政府、镇人民政府", "制定城中村改造资金平衡方案", "统筹改造资金安排", []⟩
theorem rule_6f9e7ad19338_7 (x : Record) :
    review check_6f9e7ad19338_7 x = .missing ↔ gap check_6f9e7ad19338_7 x :=
  missing_iff check_6f9e7ad19338_7 x
example : tests check_6f9e7ad19338_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第四十条（节选）　市人民政府及其有关部门应当组织开展环境卫生作业人员困难帮扶、子女助学等关爱活动，改善其福利待遇。
并列两项任务
-/
def check_fa0e74f8f417_40 : Rule := ⟨"市人民政府及其有关部门", "组织开展环境卫生作业人员困难帮扶、子女助学等关爱活动", "改善其福利待遇", []⟩
theorem rule_fa0e74f8f417_40 (x : Record) :
    review check_fa0e74f8f417_40 x = .missing ↔ gap check_fa0e74f8f417_40 x :=
  missing_iff check_fa0e74f8f417_40 x
example : tests check_fa0e74f8f417_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第九条（节选）　自然资源主管部门应当建立节约集约用地制度，开展节约集约用地活动，组织制定节地标准体系和相关标准规范，鼓励采用节约集约用地新技术和新模式，促进土地利用效率的提高。
并列五项任务
-/
def check_01c1ef5b7e52_9 : Rule := ⟨"自然资源主管部门", "建立节约集约用地制度", "开展节约集约用地活动", ["组织制定节地标准体系和相关标准规范", "鼓励采用节约集约用地新技术和新模式", "促进土地利用效率的提高"]⟩
theorem rule_01c1ef5b7e52_9 (x : Record) :
    review check_01c1ef5b7e52_9 x = .missing ↔ gap check_01c1ef5b7e52_9 x :=
  missing_iff check_01c1ef5b7e52_9 x
example : tests check_01c1ef5b7e52_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第十九条（节选）　市人民政府应当健全耕地湿地森林河流湖泊休养生息制度，优化生态安全屏障体系，构建生态廊道和生物多样性保护网格，提升生态系统质量和稳定性。
并列四项任务
-/
def check_01c1ef5b7e52_19 : Rule := ⟨"市人民政府", "健全耕地湿地森林河流湖泊休养生息制度", "优化生态安全屏障体系", ["构建生态廊道和生物多样性保护网格", "提升生态系统质量和稳定性"]⟩
theorem rule_01c1ef5b7e52_19 (x : Record) :
    review check_01c1ef5b7e52_19 x = .missing ↔ gap check_01c1ef5b7e52_19 x :=
  missing_iff check_01c1ef5b7e52_19 x
example : tests check_01c1ef5b7e52_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第三十八条（节选）　重点用能单位应当建设能耗在线监测系统并上传监测数据到市级平台，加强能源管理、发掘节能潜力，提高能源管理水平和能源利用效率。
并列三项任务
-/
def check_01c1ef5b7e52_38 : Rule := ⟨"重点用能单位", "建设能耗在线监测系统并上传监测数据到市级平台", "加强能源管理、发掘节能潜力", ["提高能源管理水平和能源利用效率"]⟩
theorem rule_01c1ef5b7e52_38 (x : Record) :
    review check_01c1ef5b7e52_38 x = .missing ↔ gap check_01c1ef5b7e52_38 x :=
  missing_iff check_01c1ef5b7e52_38 x
example : tests check_01c1ef5b7e52_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第二十五条（节选）　市文化主管部门应当加强非物质文化遗产资源数据整合共享，建立向社会公众开放的非物质文化遗产展示数字化系统，宣传普及非物质文化遗产项目种类、传承保护等情况，提升社会化共享与利用水平。
并列四项任务
-/
def check_3dc571c50201_25 : Rule := ⟨"市文化主管部门", "加强非物质文化遗产资源数据整合共享", "建立向社会公众开放的非物质文化遗产展示数字化系统", ["宣传普及非物质文化遗产项目种类、传承保护等情况", "提升社会化共享与利用水平"]⟩
theorem rule_3dc571c50201_25 (x : Record) :
    review check_3dc571c50201_25 x = .missing ↔ gap check_3dc571c50201_25 x :=
  missing_iff check_3dc571c50201_25 x
example : tests check_3dc571c50201_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
