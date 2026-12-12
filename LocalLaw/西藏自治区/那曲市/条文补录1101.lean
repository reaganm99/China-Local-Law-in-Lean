import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第四十二条（节选）　市、县（区）人民政府应当加强对清除冰雪工作的组织领导，建立社会动员机制，落实清除冰雪责任制。
并列三项任务
-/
def check_758078a36296_42 : Rule := ⟨"市、县（区）人民政府", "加强对清除冰雪工作的组织领导", "建立社会动员机制", ["落实清除冰雪责任制"]⟩
theorem rule_758078a36296_42 (x : Record) :
    review check_758078a36296_42 x = .missing ↔ gap check_758078a36296_42 x :=
  missing_iff check_758078a36296_42 x
example : tests check_758078a36296_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第四十六条（节选）　市、县（区）人民政府市容和环境卫生主管部门及其他环境卫生设施产权单位应当加强对环境卫生设施的日常管理与维护，保障环境卫生设施完好、有效。
并列两项任务
-/
def check_758078a36296_46 : Rule := ⟨"市、县（区）人民政府市容和环境卫生主管部门及其他环境卫生设施产权单位", "加强对环境卫生设施的日常管理与维护", "保障环境卫生设施完好、有效", []⟩
theorem rule_758078a36296_46 (x : Record) :
    review check_758078a36296_46 x = .missing ↔ gap check_758078a36296_46 x :=
  missing_iff check_758078a36296_46 x
example : tests check_758078a36296_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第二十二条（节选）　市、县（区）人民政府应当制定文明行为促进工作措施，建设完善相关公共服务设施，明确部门职责分工，建立考评机制。
并列四项任务
-/
def check_ab5c970de08e_22 : Rule := ⟨"市、县（区）人民政府", "制定文明行为促进工作措施", "建设完善相关公共服务设施", ["明确部门职责分工", "建立考评机制"]⟩
theorem rule_ab5c970de08e_22 (x : Record) :
    review check_ab5c970de08e_22 x = .missing ↔ gap check_ab5c970de08e_22 x :=
  missing_iff check_ab5c970de08e_22 x
example : tests check_ab5c970de08e_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第二十八条（节选）　市、县（区）人民政府应当加强那曲冬虫夏草管理、监督，统筹开展那曲冬虫夏草体系化管理，鼓励支持专业化市场运作，完善安全生产基础设施，构建线上线下监管制度。
并列五项任务
-/
def check_5972f075a288_28 : Rule := ⟨"市、县（区）人民政府", "加强那曲冬虫夏草管理、监督", "统筹开展那曲冬虫夏草体系化管理", ["鼓励支持专业化市场运作", "完善安全生产基础设施", "构建线上线下监管制度"]⟩
theorem rule_5972f075a288_28 (x : Record) :
    review check_5972f075a288_28 x = .missing ↔ gap check_5972f075a288_28 x :=
  missing_iff check_5972f075a288_28 x
example : tests check_5972f075a288_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第八条（节选）　市、县（区）人民政府及其有关部门应当组织开展饮用水水源地保护的宣传教育，普及相关法律、法规和科学知识，提高公众参与保护的意识和能力。
并列三项任务
-/
def check_fad54f77c27e_8 : Rule := ⟨"市、县（区）人民政府及其有关部门", "组织开展饮用水水源地保护的宣传教育", "普及相关法律、法规和科学知识", ["提高公众参与保护的意识和能力"]⟩
theorem rule_fad54f77c27e_8 (x : Record) :
    review check_fad54f77c27e_8 x = .missing ↔ gap check_fad54f77c27e_8 x :=
  missing_iff check_fad54f77c27e_8 x
example : tests check_fad54f77c27e_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第九条（节选）　生态环境主管部门和其他负有保护职责的部门应当公布举报方式，接受举报并及时处理；
并列两项任务
-/
def check_fad54f77c27e_9 : Rule := ⟨"生态环境主管部门和其他负有保护职责的部门", "公布举报方式", "接受举报并及时处理", []⟩
theorem rule_fad54f77c27e_9 (x : Record) :
    review check_fad54f77c27e_9 x = .missing ↔ gap check_fad54f77c27e_9 x :=
  missing_iff check_fad54f77c27e_9 x
example : tests check_fad54f77c27e_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第二十七条（节选）　市、县（区）人民政府应当加大饮用水水源地保护的科技投入，鼓励和支持高等院校、科研机构开展高寒地区水源保护、冻融期水质变化规律、水源涵养等关键技术研究。
并列两项任务
-/
def check_fad54f77c27e_27 : Rule := ⟨"市、县（区）人民政府", "加大饮用水水源地保护的科技投入", "鼓励和支持高等院校、科研机构开展高寒地区水源保护、冻融期水质变化规律、水源涵养等关键技术研究", []⟩
theorem rule_fad54f77c27e_27 (x : Record) :
    review check_fad54f77c27e_27 x = .missing ↔ gap check_fad54f77c27e_27 x :=
  missing_iff check_fad54f77c27e_27 x
example : tests check_fad54f77c27e_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
