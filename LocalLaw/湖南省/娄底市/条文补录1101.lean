import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《娄底市促进先进材料产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强先进材料产业园区建设，优化资源配置，完善支持政策，建立产业服务平台，推动产业园区专业化、集约化、差异化、数字化、绿色化发展。
并列五项任务
-/
def check_ef897582b37c_3 : Rule := ⟨"市、县（市、区）人民政府", "加强先进材料产业园区建设", "优化资源配置", ["完善支持政策", "建立产业服务平台", "推动产业园区专业化、集约化、差异化、数字化、绿色化发展"]⟩
theorem rule_ef897582b37c_3 (x : Record) :
    review check_ef897582b37c_3 x = .missing ↔ gap check_ef897582b37c_3 x :=
  missing_iff check_ef897582b37c_3 x
example : tests check_ef897582b37c_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《娄底市促进先进材料产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749
原文节选
第四条（节选）　市、县（市、区）人民政府应当制定并适时优化先进材料产业招商引资政策，建立健全守信践诺和招商项目跟踪服务机制，加大先进材料产业链定向招商引资力度，促进先进材料产业集聚发展。
并列四项任务
-/
def check_ef897582b37c_4 : Rule := ⟨"市、县（市、区）人民政府", "制定并适时优化先进材料产业招商引资政策", "建立健全守信践诺和招商项目跟踪服务机制", ["加大先进材料产业链定向招商引资力度", "促进先进材料产业集聚发展"]⟩
theorem rule_ef897582b37c_4 (x : Record) :
    review check_ef897582b37c_4 x = .missing ↔ gap check_ef897582b37c_4 x :=
  missing_iff check_ef897582b37c_4 x
example : tests check_ef897582b37c_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《娄底市促进先进材料产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强先进材料产业人才需求预测，支持先进材料企业引进专业人才，支持高等学校、职业教育院校和各类职业技能培训机构根据先进材料产业发展需要培养专业人才。
并列三项任务
-/
def check_ef897582b37c_6 : Rule := ⟨"市、县（市、区）人民政府", "加强先进材料产业人才需求预测", "支持先进材料企业引进专业人才", ["支持高等学校、职业教育院校和各类职业技能培训机构根据先进材料产业发展需要培养专业人才"]⟩
theorem rule_ef897582b37c_6 (x : Record) :
    review check_ef897582b37c_6 x = .missing ↔ gap check_ef897582b37c_6 x :=
  missing_iff check_ef897582b37c_6 x
example : tests check_ef897582b37c_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《娄底市促进先进材料产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0aa321ed3749
原文节选
第八条（节选）　市、县（市、区）人民政府应当加强供水、供电、供气等公共服务的供给和监管，提升公共服务供给能力和服务质量。
并列两项任务
-/
def check_ef897582b37c_8 : Rule := ⟨"市、县（市、区）人民政府", "加强供水、供电、供气等公共服务的供给和监管", "提升公共服务供给能力和服务质量", []⟩
theorem rule_ef897582b37c_8 (x : Record) :
    review check_ef897582b37c_8 x = .missing ↔ gap check_ef897582b37c_8 x :=
  missing_iff check_ef897582b37c_8 x
example : tests check_ef897582b37c_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文节选
第七条（节选）　市、县（市、区）、乡镇人民政府应当采取控源截污、清淤疏浚、水系连通、生态修复、水体净化等措施消除黑臭水体，督促村级河（湖）长履行对水塘、溪流、沟渠等水体的管护责任。
并列两项任务
-/
def check_27f368b6d440_7 : Rule := ⟨"市、县（市、区）、乡镇人民政府", "采取控源截污、清淤疏浚、水系连通、生态修复、水体净化等措施消除黑臭水体", "督促村级河（湖）长履行对水塘、溪流、沟渠等水体的管护责任", []⟩
theorem rule_27f368b6d440_7 (x : Record) :
    review check_27f368b6d440_7 x = .missing ↔ gap check_27f368b6d440_7 x :=
  missing_iff check_27f368b6d440_7 x
example : tests check_27f368b6d440_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第二十六条（节选）　森林公园管理机构应当设置服务设施、游园导向等必备标识，加强公园服务信息平台的建设和管理，及时公布森林公园资源名录、旅游线路、游客容量、天气等信息；
并列三项任务
-/
def check_61a10b6a14ea_26 : Rule := ⟨"森林公园管理机构", "设置服务设施、游园导向等必备标识", "加强公园服务信息平台的建设和管理", ["及时公布森林公园资源名录、旅游线路、游客容量、天气等信息"]⟩
theorem rule_61a10b6a14ea_26 (x : Record) :
    review check_61a10b6a14ea_26 x = .missing ↔ gap check_61a10b6a14ea_26 x :=
  missing_iff check_61a10b6a14ea_26 x
example : tests check_61a10b6a14ea_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当加强诚信体系建设，建立文明行为记录制度。
并列两项任务
-/
def check_b0d5e4261d63_25 : Rule := ⟨"市、县（市、区）人民政府", "加强诚信体系建设", "建立文明行为记录制度", []⟩
theorem rule_b0d5e4261d63_25 (x : Record) :
    review check_b0d5e4261d63_25 x = .missing ↔ gap check_b0d5e4261d63_25 x :=
  missing_iff check_b0d5e4261d63_25 x
example : tests check_b0d5e4261d63_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《娄底市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890100ebb72178
原文节选
第十四条（节选）　市场监管部门应当加强对停车收费行为的监督检查，维护机动车停放者的合法权益。
并列两项任务
-/
def check_a03aa7bff4ff_14 : Rule := ⟨"市场监管部门", "加强对停车收费行为的监督检查", "维护机动车停放者的合法权益", []⟩
theorem rule_a03aa7bff4ff_14 (x : Record) :
    review check_a03aa7bff4ff_14 x = .missing ↔ gap check_a03aa7bff4ff_14 x :=
  missing_iff check_a03aa7bff4ff_14 x
example : tests check_a03aa7bff4ff_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第七条（节选）　市、资江流域县（市）人民政府及其有关部门应当组织、引导、支持企业事业单位、社会组织、志愿者等社会力量，参与资江流域生态环境保护和修复、资源合理利用、促进绿色发展等活动。
并列两项任务
-/
def check_38abec50d712_7 : Rule := ⟨"市、资江流域县（市）人民政府及其有关部门", "组织、引导、支持企业事业单位、社会组织、志愿者等社会力量", "参与资江流域生态环境保护和修复、资源合理利用、促进绿色发展等活动", []⟩
theorem rule_38abec50d712_7 (x : Record) :
    review check_38abec50d712_7 x = .missing ↔ gap check_38abec50d712_7 x :=
  missing_iff check_38abec50d712_7 x
example : tests check_38abec50d712_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第十四条（节选）　市、资江流域县（市）人民政府应当组织有关部门采取控源截污、垃圾清理、生态修复等措施加强黑臭水体治理，维护资江流域生态功能。
并列两项任务
-/
def check_38abec50d712_14 : Rule := ⟨"市、资江流域县（市）人民政府", "组织有关部门采取控源截污、垃圾清理、生态修复等措施加强黑臭水体治理", "维护资江流域生态功能", []⟩
theorem rule_38abec50d712_14 (x : Record) :
    review check_38abec50d712_14 x = .missing ↔ gap check_38abec50d712_14 x :=
  missing_iff check_38abec50d712_14 x
example : tests check_38abec50d712_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第三十条（节选）　市、资江流域县（市）人民政府水行政等主管部门应当优化流域水资源配置，统筹协调辖区内河道清淤疏浚工作，推进资江干支流水系连通。
并列三项任务
-/
def check_38abec50d712_30 : Rule := ⟨"市、资江流域县（市）人民政府水行政等主管部门", "优化流域水资源配置", "统筹协调辖区内河道清淤疏浚工作", ["推进资江干支流水系连通"]⟩
theorem rule_38abec50d712_30 (x : Record) :
    review check_38abec50d712_30 x = .missing ↔ gap check_38abec50d712_30 x :=
  missing_iff check_38abec50d712_30 x
example : tests check_38abec50d712_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第三十四条（节选）　市、资江流域县（市）人民政府应当支持、引导绿色低碳技术研发推广，发展绿色低碳经济。
并列两项任务
-/
def check_38abec50d712_34 : Rule := ⟨"市、资江流域县（市）人民政府", "支持、引导绿色低碳技术研发推广", "发展绿色低碳经济", []⟩
theorem rule_38abec50d712_34 (x : Record) :
    review check_38abec50d712_34 x = .missing ↔ gap check_38abec50d712_34 x :=
  missing_iff check_38abec50d712_34 x
example : tests check_38abec50d712_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第三十五条（节选）　市、资江流域县（市）人民政府应当统筹推进农业绿色生产，加强农业环境突出问题治理，提高资源利用效率。
并列三项任务
-/
def check_38abec50d712_35 : Rule := ⟨"市、资江流域县（市）人民政府", "统筹推进农业绿色生产", "加强农业环境突出问题治理", ["提高资源利用效率"]⟩
theorem rule_38abec50d712_35 (x : Record) :
    review check_38abec50d712_35 x = .missing ↔ gap check_38abec50d712_35 x :=
  missing_iff check_38abec50d712_35 x
example : tests check_38abec50d712_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
