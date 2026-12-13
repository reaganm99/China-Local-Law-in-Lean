import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第十五条（节选）　（五）在教学楼进行教学活动和晚自习时，应当合理安排学生疏散时间和楼道上下顺序，同时安排人员巡查，防止拥挤踩踏；
同一事项的主体范围与履行义务
-/
def check_16bc05201aec_15 : Rule :=
  ⟨"（五）在教学楼进行教学活动和晚自习时", "依原条核实的行为主体或事项", "合理", "安排学生疏散时间和楼道上下顺序，同时安排人员巡查，防止拥挤踩踏", .duty⟩
theorem rule_16bc05201aec_15 (e : Evidence) :
    review check_16bc05201aec_15 e = outcome check_16bc05201aec_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_16bc05201aec_15.context = .yes ∧ e.party check_16bc05201aec_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16bc05201aec_15.action = .yes ∧ qualification check_16bc05201aec_15 e = .yes :=
  review_iff check_16bc05201aec_15 e
example : tests check_16bc05201aec_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第三十三条（节选）　（二）封航，禁止锚（停）泊；
同一事项的主体范围与禁止行为
-/
def check_44737141bb83_33 : Rule :=
  ⟨"（二）封航", "依原条核实的行为主体或事项", "", "锚（停）泊", .ban⟩
theorem rule_44737141bb83_33 (e : Evidence) :
    review check_44737141bb83_33 e = outcome check_44737141bb83_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_44737141bb83_33.context = .yes ∧ e.party check_44737141bb83_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_44737141bb83_33.action = .yes ∧ qualification check_44737141bb83_33 e = .yes :=
  review_iff check_44737141bb83_33 e
example : tests check_44737141bb83_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第十八条（节选）　（三）对建筑消防设施每年至少进行一次全面检测，确保完好有效，检测记录应当完整准确，存档备查；
同一事项的主体范围与履行义务
-/
def check_af7a4912421b_18 : Rule :=
  ⟨"（三）对建筑消防设施每年至少进行一次全面检测，确保完好有效", "检测记录", "", "完整准确，存档备查", .duty⟩
theorem rule_af7a4912421b_18 (e : Evidence) :
    review check_af7a4912421b_18 e = outcome check_af7a4912421b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_af7a4912421b_18.context = .yes ∧ e.party check_af7a4912421b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af7a4912421b_18.action = .yes ∧ qualification check_af7a4912421b_18 e = .yes :=
  review_iff check_af7a4912421b_18 e
example : tests check_af7a4912421b_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第七十二条（节选）　公安派出所在日常消防监督检查中，发现存在严重威胁公共安全的火灾隐患，应当在责令改正的同时，书面报告乡（镇）人民政府或者街道办事处和消防救援机构。
同一事项的主体范围与履行义务
-/
def check_af7a4912421b_72 : Rule :=
  ⟨"公安派出所在日常消防监督检查中，发现存在严重威胁公共安全的火灾隐患", "依原条核实的行为主体或事项", "", "在责令改正的同时，书面报告乡（镇）人民政府或者街道办事处和消防救援机构", .duty⟩
theorem rule_af7a4912421b_72 (e : Evidence) :
    review check_af7a4912421b_72 e = outcome check_af7a4912421b_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_af7a4912421b_72.context = .yes ∧ e.party check_af7a4912421b_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af7a4912421b_72.action = .yes ∧ qualification check_af7a4912421b_72 e = .yes :=
  review_iff check_af7a4912421b_72 e
example : tests check_af7a4912421b_72 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第三十八条（节选）　道路危险货物运输车辆应当悬挂危险货物运输标志，按照国家标准配备安全防护、环境保护和消防设施设备，并随车配备押运人员。
同一事项的主体范围与履行义务
-/
def check_27675f8628bd_38 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "道路危险货物运输车辆", "", "悬挂危险货物运输标志，按照国家标准配备安全防护、环境保护和消防设施设备，并随车配备押运人员", .duty⟩
theorem rule_27675f8628bd_38 (e : Evidence) :
    review check_27675f8628bd_38 e = outcome check_27675f8628bd_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_27675f8628bd_38.context = .yes ∧ e.party check_27675f8628bd_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27675f8628bd_38.action = .yes ∧ qualification check_27675f8628bd_38 e = .yes :=
  review_iff check_27675f8628bd_38 e
example : tests check_27675f8628bd_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第十三条（节选）　国务院和省人民政府确定的地震重点监视防御区内的县级以上人民政府负责管理地震工作的部门或者机构，应当加强地震监测工作，制定短期与临震预报方案，建立震情跟踪会商制度，提高地震监测预报能力。
同一事项的主体范围与履行义务
-/
def check_ee0c0e3e8790_13 : Rule :=
  ⟨"国务院和省人民政府确定的地震重点监视防御区内的县级以上人民政府负责管理地震工作的部门或者机构", "依原条核实的行为主体或事项", "", "加强地震监测工作，制定短期与临震预报方案，建立震情跟踪会商制度，提高地震监测预报能力", .duty⟩
theorem rule_ee0c0e3e8790_13 (e : Evidence) :
    review check_ee0c0e3e8790_13 e = outcome check_ee0c0e3e8790_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee0c0e3e8790_13.context = .yes ∧ e.party check_ee0c0e3e8790_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee0c0e3e8790_13.action = .yes ∧ qualification check_ee0c0e3e8790_13 e = .yes :=
  review_iff check_ee0c0e3e8790_13 e
example : tests check_ee0c0e3e8790_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
