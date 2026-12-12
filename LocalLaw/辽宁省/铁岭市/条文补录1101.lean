import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第四条（节选）　街道办事处、乡（镇）人民政府应当协助有关部门做好本辖区内的机动车停车管理工作，指导业主大会、业主委员会和物业服务企业开展居住区停车自治和停车资源利用等工作。
并列两项任务
-/
def check_b2fa615ae99b_4 : Rule := ⟨"街道办事处、乡（镇）人民政府", "协助有关部门做好本辖区内的机动车停车管理工作", "指导业主大会、业主委员会和物业服务企业开展居住区停车自治和停车资源利用等工作", []⟩
theorem rule_b2fa615ae99b_4 (x : Record) :
    review check_b2fa615ae99b_4 x = .missing ↔ gap check_b2fa615ae99b_4 x :=
  missing_iff check_b2fa615ae99b_4 x
example : tests check_b2fa615ae99b_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加大对促进文明行为活动建设需要的基础设施的投入，加强其规划、建设和管理。
并列两项任务
-/
def check_e609d94b809c_26 : Rule := ⟨"市、县（市、区）人民政府", "加大对促进文明行为活动建设需要的基础设施的投入", "加强其规划、建设和管理", []⟩
theorem rule_e609d94b809c_26 (x : Record) :
    review check_e609d94b809c_26 x = .missing ↔ gap check_e609d94b809c_26 x :=
  missing_iff check_e609d94b809c_26 x
example : tests check_e609d94b809c_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当加大新能源产业发展政策扶持力度，鼓励、引导各类经营主体依法投资新能源开发利用、新能源基础设施建设等，依法保护新能源开发利用者的合法权益；
并列三项任务
-/
def check_4799a4c8793f_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加大新能源产业发展政策扶持力度", "鼓励、引导各类经营主体依法投资新能源开发利用、新能源基础设施建设等", ["依法保护新能源开发利用者的合法权益"]⟩
theorem rule_4799a4c8793f_6 (x : Record) :
    review check_4799a4c8793f_6 x = .missing ↔ gap check_4799a4c8793f_6 x :=
  missing_iff check_4799a4c8793f_6 x
example : tests check_4799a4c8793f_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当加强新能源相关法律、法规和政策的宣传，普及低碳发展、能源节约、绿色消费等相关知识，引导全社会树立绿色低碳的生产生活理念。
并列三项任务
-/
def check_4799a4c8793f_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强新能源相关法律、法规和政策的宣传", "普及低碳发展、能源节约、绿色消费等相关知识", ["引导全社会树立绿色低碳的生产生活理念"]⟩
theorem rule_4799a4c8793f_7 (x : Record) :
    review check_4799a4c8793f_7 x = .missing ↔ gap check_4799a4c8793f_7 x :=
  missing_iff check_4799a4c8793f_7 x
example : tests check_4799a4c8793f_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关部门应当鼓励组建新能源产业链上下游企业共同体、联合体，开展协同设计、协同制造、协同供应和协同运营，推动新能源产业链上下游企业协同发展。
并列三项任务
-/
def check_4799a4c8793f_14 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "鼓励组建新能源产业链上下游企业共同体、联合体", "开展协同设计、协同制造、协同供应和协同运营", ["推动新能源产业链上下游企业协同发展"]⟩
theorem rule_4799a4c8793f_14 (x : Record) :
    review check_4799a4c8793f_14 x = .missing ↔ gap check_4799a4c8793f_14 x :=
  missing_iff check_4799a4c8793f_14 x
example : tests check_4799a4c8793f_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第十八条（节选）　市人民政府及其有关部门应当鼓励发展新能源电解水制氢，推动制氢关键核心技术研发；
并列两项任务
-/
def check_4799a4c8793f_18 : Rule := ⟨"市人民政府及其有关部门", "鼓励发展新能源电解水制氢", "推动制氢关键核心技术研发", []⟩
theorem rule_4799a4c8793f_18 (x : Record) :
    review check_4799a4c8793f_18 x = .missing ↔ gap check_4799a4c8793f_18 x :=
  missing_iff check_4799a4c8793f_18 x
example : tests check_4799a4c8793f_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铁岭市新能源发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当健全新能源电力消纳保障机制，鼓励工业园区、企业、大型公共建筑等开展发供用高比例新能源试点，提升新能源电力消费占比；
并列三项任务
-/
def check_4799a4c8793f_21 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "健全新能源电力消纳保障机制", "鼓励工业园区、企业、大型公共建筑等开展发供用高比例新能源试点", ["提升新能源电力消费占比"]⟩
theorem rule_4799a4c8793f_21 (x : Record) :
    review check_4799a4c8793f_21 x = .missing ↔ gap check_4799a4c8793f_21 x :=
  missing_iff check_4799a4c8793f_21 x
example : tests check_4799a4c8793f_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第七条（节选）　市、县（市、区）人民政府、有关部门应当采取多种形式，宣传普及气象灾害防御法律、法规和科学知识，提高社会气象灾害防御意识和应对能力。
并列三项任务
-/
def check_fb081004fcea_7 : Rule := ⟨"市、县（市、区）人民政府、有关部门", "采取多种形式", "宣传普及气象灾害防御法律、法规和科学知识", ["提高社会气象灾害防御意识和应对能力"]⟩
theorem rule_fb081004fcea_7 (x : Record) :
    review check_fb081004fcea_7 x = .missing ↔ gap check_fb081004fcea_7 x :=
  missing_iff check_fb081004fcea_7 x
example : tests check_fb081004fcea_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第十五条（节选）　通信部门应当建立重大气象灾害预警信息发布绿色通道，提升发布能力。
并列两项任务
-/
def check_fb081004fcea_15 : Rule := ⟨"通信部门", "建立重大气象灾害预警信息发布绿色通道", "提升发布能力", []⟩
theorem rule_fb081004fcea_15 (x : Record) :
    review check_fb081004fcea_15 x = .missing ↔ gap check_fb081004fcea_15 x :=
  missing_iff check_fb081004fcea_15 x
example : tests check_fb081004fcea_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《铁岭市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对畜禽养殖污染防治工作的组织领导，采取有效措施，加大资金投入，引导和支持畜禽养殖污染防治和废弃物综合利用；
并列四项任务
-/
def check_94e0c61a0ba0_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对畜禽养殖污染防治工作的组织领导", "采取有效措施", ["加大资金投入", "引导和支持畜禽养殖污染防治和废弃物综合利用"]⟩
theorem rule_94e0c61a0ba0_4 (x : Record) :
    review check_94e0c61a0ba0_4 x = .missing ↔ gap check_94e0c61a0ba0_4 x :=
  missing_iff check_94e0c61a0ba0_4 x
example : tests check_94e0c61a0ba0_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
