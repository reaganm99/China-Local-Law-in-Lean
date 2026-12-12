import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第二十六条（节选）　专门委员会之间对法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_97552dd6ac9a_26 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_97552dd6ac9a_26 (f : Key → Fact) :
    evaluate check_97552dd6ac9a_26 f = .opposed ↔ Opposed check_97552dd6ac9a_26 f :=
  opposed_iff _ _
example : probes check_97552dd6ac9a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第三十二条（节选）　发改、住建、交通运输、农业、林业、文化、体育等主管部门安排专项资金时，应当对与全域旅游相关联的项目依法予以支持。
阶段义务
-/
def check_3511dabcf897_32 : Clause := .duty "发改、住建、交通运输、农业、林业、文化、体育等主管部门安排专项资金时" "" "对与全域旅游相关联的项目依法予以支持"
theorem rule_3511dabcf897_32 (f : Key → Fact) :
    evaluate check_3511dabcf897_32 f = .opposed ↔ Opposed check_3511dabcf897_32 f :=
  opposed_iff _ _
example : probes check_3511dabcf897_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第十五条（节选）　乡(镇)人民政府在办理农村村民建房许可手续时，应当在正文及其附图、附件上明确建房户、建房位置、用地面积、建筑面积、建筑高度、四至范围、建筑朝向、建筑风格等要求。
阶段义务
-/
def check_0116f0dbdeb8_15 : Clause := .duty "乡(镇)人民政府在办理农村村民建房许可手续时" "" "在正文及其附图、附件上明确建房户、建房位置、用地面积、建筑面积、建筑高度、四至范围、建筑朝向、建筑风格等要求"
theorem rule_0116f0dbdeb8_15 (f : Key → Fact) :
    evaluate check_0116f0dbdeb8_15 f = .opposed ↔ Opposed check_0116f0dbdeb8_15 f :=
  opposed_iff _ _
example : probes check_0116f0dbdeb8_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第十五条（节选）　住房和城乡建设部门依据自然资源部门的建设工程规划设计方案审查意见开展相关审批时，不得擅自改变建筑风貌要素。
阶段禁止
-/
def check_bad13381ab3a_15 : Clause := .ban "住房和城乡建设部门依据自然资源部门的建设工程规划设计方案审查意见开展相关审批时" "" "擅自改变建筑风貌要素"
theorem rule_bad13381ab3a_15 (f : Key → Fact) :
    evaluate check_bad13381ab3a_15 f = .opposed ↔ Opposed check_bad13381ab3a_15 f :=
  opposed_iff _ _
example : probes check_bad13381ab3a_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第二十一条（节选）　房屋竣工验收合格后，不得擅自改变建筑风貌。
阶段禁止
-/
def check_bad13381ab3a_21 : Clause := .ban "房屋竣工验收合格后" "" "擅自改变建筑风貌"
theorem rule_bad13381ab3a_21 (f : Key → Fact) :
    evaluate check_bad13381ab3a_21 f = .opposed ↔ Opposed check_bad13381ab3a_21 f :=
  opposed_iff _ _
example : probes check_bad13381ab3a_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第十四条（节选）　居住区附属绿化工程竣工验收合格后，建设单位应当在居住区的显著位置公示绿地平面图。
阶段义务
-/
def check_2a96f01a021d_14 : Clause := .duty "居住区附属绿化工程竣工验收合格后" "建设单位" "在居住区的显著位置公示绿地平面图"
theorem rule_2a96f01a021d_14 (f : Key → Fact) :
    evaluate check_2a96f01a021d_14 f = .opposed ↔ Opposed check_2a96f01a021d_14 f :=
  opposed_iff _ _
example : probes check_2a96f01a021d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文节选
第十四条（节选）　未经许可，任何单位和个人不得设置。
批准或同意等前提
-/
def check_e14654e20914_14 : Clause := .ban "未经许可" "任何单位和个人" "设置"
theorem rule_e14654e20914_14 (f : Key → Fact) :
    evaluate check_e14654e20914_14 f = .opposed ↔ Opposed check_e14654e20914_14 f :=
  opposed_iff _ _
example : probes check_e14654e20914_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文节选
第三十八条（节选）　爱国卫生义务监督员在进行协助监督检查时，应当出示证件。
阶段义务
-/
def check_ee65727510aa_38 : Clause := .duty "爱国卫生义务监督员在进行协助监督检查时" "" "出示证件"
theorem rule_ee65727510aa_38 (f : Key → Fact) :
    evaluate check_ee65727510aa_38 f = .opposed ↔ Opposed check_ee65727510aa_38 f :=
  opposed_iff _ _
example : probes check_ee65727510aa_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张家界市生活垃圾分类管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8db2407a60
原文节选
第七条（节选）　本市在组织文明单位、文明村镇、文明社区（小区）、文明家庭等创建活动时，应当将生活垃圾分类管理相关情况纳入评选标准。
阶段义务
-/
def check_c0c05191171b_7 : Clause := .duty "本市在组织文明单位、文明村镇、文明社区（小区）、文明家庭等创建活动时" "" "将生活垃圾分类管理相关情况纳入评选标准"
theorem rule_c0c05191171b_7 (f : Key → Fact) :
    evaluate check_c0c05191171b_7 f = .opposed ↔ Opposed check_c0c05191171b_7 f :=
  opposed_iff _ _
example : probes check_c0c05191171b_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
