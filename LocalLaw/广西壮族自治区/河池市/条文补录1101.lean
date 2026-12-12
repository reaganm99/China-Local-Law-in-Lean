import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第三十一条（节选）　市、县（区）人民政府应当完善城中村排水排污设施建设，实行道路硬底化改造，开展路灯覆盖建设。
并列三项任务
-/
def check_95c5dd905a4d_31 : Rule := ⟨"市、县（区）人民政府", "完善城中村排水排污设施建设", "实行道路硬底化改造", ["开展路灯覆盖建设"]⟩
theorem rule_95c5dd905a4d_31 (x : Record) :
    review check_95c5dd905a4d_31 x = .missing ↔ gap check_95c5dd905a4d_31 x :=
  missing_iff check_95c5dd905a4d_31 x
example : tests check_95c5dd905a4d_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第七条（节选）　市、县（区）、乡（镇）人民政府、街道办事处及相关部门应当加强饮用水资源保护的宣传教育，普及法律法规知识，提高公众参与天然优质饮用水资源保护的意识和能力。
并列三项任务
-/
def check_74554da5cc20_7 : Rule := ⟨"市、县（区）、乡（镇）人民政府、街道办事处及相关部门", "加强饮用水资源保护的宣传教育", "普及法律法规知识", ["提高公众参与天然优质饮用水资源保护的意识和能力"]⟩
theorem rule_74554da5cc20_7 (x : Record) :
    review check_74554da5cc20_7 x = .missing ↔ gap check_74554da5cc20_7 x :=
  missing_iff check_74554da5cc20_7 x
example : tests check_74554da5cc20_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文节选
第十一条（节选）　市、县（区）人民政府应当制定秸秆综合利用工作方案，建立健全秸秆收集、贮存、运输、转化、利用体系，推进秸秆肥料化、饲料化、燃料化、原料化和基料化。
并列三项任务
-/
def check_fff945b99c09_11 : Rule := ⟨"市、县（区）人民政府", "制定秸秆综合利用工作方案", "建立健全秸秆收集、贮存、运输、转化、利用体系", ["推进秸秆肥料化、饲料化、燃料化、原料化和基料化"]⟩
theorem rule_fff945b99c09_11 (x : Record) :
    review check_fff945b99c09_11 x = .missing ↔ gap check_fff945b99c09_11 x :=
  missing_iff check_fff945b99c09_11 x
example : tests check_fff945b99c09_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文节选
第十七条（节选）　市、县（区）人民政府科技、农机等主管部门应当采取有效措施，支持秸秆综合利用科学技术研究、创新，推进秸秆综合利用机械便利化、小型化，推广秸秆全产业链高值化综合利用模式和新技术。
并列四项任务
-/
def check_fff945b99c09_17 : Rule := ⟨"市、县（区）人民政府科技、农机等主管部门", "采取有效措施", "支持秸秆综合利用科学技术研究、创新", ["推进秸秆综合利用机械便利化、小型化", "推广秸秆全产业链高值化综合利用模式和新技术"]⟩
theorem rule_fff945b99c09_17 (x : Record) :
    review check_fff945b99c09_17 x = .missing ↔ gap check_fff945b99c09_17 x :=
  missing_iff check_fff945b99c09_17 x
example : tests check_fff945b99c09_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文节选
第六条（节选）　县（区）人民政府应当开展调查工作，建立红色文化遗址调查档案。
并列两项任务
-/
def check_53e49207fe77_6 : Rule := ⟨"县（区）人民政府", "开展调查工作", "建立红色文化遗址调查档案", []⟩
theorem rule_53e49207fe77_6 (x : Record) :
    review check_53e49207fe77_6 x = .missing ↔ gap check_53e49207fe77_6 x :=
  missing_iff check_53e49207fe77_6 x
example : tests check_53e49207fe77_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
