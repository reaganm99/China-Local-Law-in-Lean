import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第七条（节选）　金融管理机构对各金融机构的农业信贷投资工作，进行协调、管理和监督。
指定主体实际经办的核对
-/
def check_d4abce5eb44e_7 : Rule :=
  ⟨"金融管理机构", "金融管理机构", "对各金融机构的农业信贷投资工作，进行协调、管理和监督", .routine⟩
theorem rule_d4abce5eb44e_7 (e : Evidence) :
    completed check_d4abce5eb44e_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4abce5eb44e_7.scope = .yes ∧
    e.identity check_d4abce5eb44e_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4abce5eb44e_7.office check_d4abce5eb44e_7.task = .yes ∧
    e.recorded check_d4abce5eb44e_7.office check_d4abce5eb44e_7.task = .yes ∧ routeCheck check_d4abce5eb44e_7.route e = .yes :=
  completed_iff check_d4abce5eb44e_7 e
example : tests check_d4abce5eb44e_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第三十九条（节选）　市、县（市）、区人力资源社会保障行政部门对连续拖欠劳动者工资二个月以上或者累计拖欠达三个月以上的用人单位，实施重点监察，并按照规定向社会公布。
指定主体实际经办的核对
-/
def check_2dff372d98cb_39 : Rule :=
  ⟨"市、县（市）、区人力资源社会保障行政部门", "市、县（市）、区人力资源社会保障行政部门", "对连续拖欠劳动者工资二个月以上或者累计拖欠达三个月以上的用人单位，实施重点监察，并按照规定向社会公布", .routine⟩
theorem rule_2dff372d98cb_39 (e : Evidence) :
    completed check_2dff372d98cb_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_2dff372d98cb_39.scope = .yes ∧
    e.identity check_2dff372d98cb_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2dff372d98cb_39.office check_2dff372d98cb_39.task = .yes ∧
    e.recorded check_2dff372d98cb_39.office check_2dff372d98cb_39.task = .yes ∧ routeCheck check_2dff372d98cb_39.route e = .yes :=
  completed_iff check_2dff372d98cb_39 e
example : tests check_2dff372d98cb_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第二十七条（节选）　县（市）、上街区之间需要开通公共汽车客运线路的，由途经地人民政府协商确定。
指定主体实际经办的核对
-/
def check_30f08d120002_27 : Rule :=
  ⟨"县（市）、上街区之间需要开通公共汽车客运线路的，由", "途经地人民政府", "协商确定", .routine⟩
theorem rule_30f08d120002_27 (e : Evidence) :
    completed check_30f08d120002_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_30f08d120002_27.scope = .yes ∧
    e.identity check_30f08d120002_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_30f08d120002_27.office check_30f08d120002_27.task = .yes ∧
    e.recorded check_30f08d120002_27.office check_30f08d120002_27.task = .yes ∧ routeCheck check_30f08d120002_27.route e = .yes :=
  completed_iff check_30f08d120002_27 e
example : tests check_30f08d120002_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第二条（节选）　公有房屋产权人依法享有该房屋使用范围内的土地使用权。
指定主体实际经办的核对
-/
def check_412aa4014a8c_2 : Rule :=
  ⟨"公有房屋产权人", "公有房屋产权人", "依法享有该房屋使用范围内的土地使用权", .routine⟩
theorem rule_412aa4014a8c_2 (e : Evidence) :
    completed check_412aa4014a8c_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_412aa4014a8c_2.scope = .yes ∧
    e.identity check_412aa4014a8c_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_412aa4014a8c_2.office check_412aa4014a8c_2.task = .yes ∧
    e.recorded check_412aa4014a8c_2.office check_412aa4014a8c_2.task = .yes ∧ routeCheck check_412aa4014a8c_2.route e = .yes :=
  completed_iff check_412aa4014a8c_2 e
example : tests check_412aa4014a8c_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第十七条（节选）　市、县（市）、区总工会依法派出代表参加同级劳动争议仲裁委员会。
指定主体实际经办的核对
-/
def check_f4fa7755f77a_17 : Rule :=
  ⟨"市、县（市）、区总工会", "市、县（市）、区总工会", "依法派出代表参加同级劳动争议仲裁委员会", .routine⟩
theorem rule_f4fa7755f77a_17 (e : Evidence) :
    completed check_f4fa7755f77a_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_f4fa7755f77a_17.scope = .yes ∧
    e.identity check_f4fa7755f77a_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f4fa7755f77a_17.office check_f4fa7755f77a_17.task = .yes ∧
    e.recorded check_f4fa7755f77a_17.office check_f4fa7755f77a_17.task = .yes ∧ routeCheck check_f4fa7755f77a_17.route e = .yes :=
  completed_iff check_f4fa7755f77a_17 e
example : tests check_f4fa7755f77a_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第六条（节选）　市客运出租汽车管理机构依照本条例规定，具体负责客运出租汽车管理工作。
指定主体实际经办的核对
-/
def check_ab3eb89e0c19_6 : Rule :=
  ⟨"市客运出租汽车管理机构", "市客运出租汽车管理机构", "依照本条例规定，具体负责客运出租汽车管理工作", .routine⟩
theorem rule_ab3eb89e0c19_6 (e : Evidence) :
    completed check_ab3eb89e0c19_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_ab3eb89e0c19_6.scope = .yes ∧
    e.identity check_ab3eb89e0c19_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ab3eb89e0c19_6.office check_ab3eb89e0c19_6.task = .yes ∧
    e.recorded check_ab3eb89e0c19_6.office check_ab3eb89e0c19_6.task = .yes ∧ routeCheck check_ab3eb89e0c19_6.route e = .yes :=
  completed_iff check_ab3eb89e0c19_6 e
example : tests check_ab3eb89e0c19_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第二十六条（节选）　施工企业主要负责人对本单位安全生产工作全面负责。
指定主体实际经办的核对
-/
def check_679eae8673c3_26 : Rule :=
  ⟨"施工企业主要负责人", "施工企业主要负责人", "对本单位安全生产工作全面负责", .routine⟩
theorem rule_679eae8673c3_26 (e : Evidence) :
    completed check_679eae8673c3_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_679eae8673c3_26.scope = .yes ∧
    e.identity check_679eae8673c3_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_679eae8673c3_26.office check_679eae8673c3_26.task = .yes ∧
    e.recorded check_679eae8673c3_26.office check_679eae8673c3_26.task = .yes ∧ routeCheck check_679eae8673c3_26.route e = .yes :=
  completed_iff check_679eae8673c3_26 e
example : tests check_679eae8673c3_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第三十二条（节选）　审计机关依法对政府投资项目实行开工前审计、预（概）算执行情况审计和竣工决算审计。
指定主体实际经办的核对
-/
def check_e6eb2030c465_32 : Rule :=
  ⟨"审计机关", "审计机关", "依法对政府投资项目实行开工前审计、预（概）算执行情况审计和竣工决算审计", .routine⟩
theorem rule_e6eb2030c465_32 (e : Evidence) :
    completed check_e6eb2030c465_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_e6eb2030c465_32.scope = .yes ∧
    e.identity check_e6eb2030c465_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e6eb2030c465_32.office check_e6eb2030c465_32.task = .yes ∧
    e.recorded check_e6eb2030c465_32.office check_e6eb2030c465_32.task = .yes ∧ routeCheck check_e6eb2030c465_32.route e = .yes :=
  completed_iff check_e6eb2030c465_32 e
example : tests check_e6eb2030c465_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第五条（节选）　市、县（市、区）人民政府对教育督导工作成绩显着的单位和个人给予表彰和奖励。
指定主体实际经办的核对
-/
def check_e4da6c259e93_5 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "对教育督导工作成绩显着的单位和个人给予表彰和奖励", .routine⟩
theorem rule_e4da6c259e93_5 (e : Evidence) :
    completed check_e4da6c259e93_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e4da6c259e93_5.scope = .yes ∧
    e.identity check_e4da6c259e93_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e4da6c259e93_5.office check_e4da6c259e93_5.task = .yes ∧
    e.recorded check_e4da6c259e93_5.office check_e4da6c259e93_5.task = .yes ∧ routeCheck check_e4da6c259e93_5.route e = .yes :=
  completed_iff check_e4da6c259e93_5 e
example : tests check_e4da6c259e93_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第六条（节选）　市、县（市、区）精神文明建设指导委员会建立文明行为促进工作联席会议制度，研究、制定文明行为促进工作相关规定，明确任务分工，协调解决有关重大问题。
指定主体实际经办的核对
-/
def check_e743afd45c70_6 : Rule :=
  ⟨"市、县（市、区）精神文明建设指导委员会", "市、县（市、区）精神文明建设指导委员会", "建立文明行为促进工作联席会议制度，研究、制定文明行为促进工作相关规定，明确任务分工，协调解决有关重大问题", .routine⟩
theorem rule_e743afd45c70_6 (e : Evidence) :
    completed check_e743afd45c70_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_e743afd45c70_6.scope = .yes ∧
    e.identity check_e743afd45c70_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e743afd45c70_6.office check_e743afd45c70_6.task = .yes ∧
    e.recorded check_e743afd45c70_6.office check_e743afd45c70_6.task = .yes ∧ routeCheck check_e743afd45c70_6.route e = .yes :=
  completed_iff check_e743afd45c70_6 e
example : tests check_e743afd45c70_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第四十三条（节选）　业主自行管理的，由自行管理组织或者机构履行保管义务。
指定主体实际经办的核对
-/
def check_b41c2e8766ba_43 : Rule :=
  ⟨"业主自行管理的，由", "自行管理组织或者机构", "履行保管义务", .routine⟩
theorem rule_b41c2e8766ba_43 (e : Evidence) :
    completed check_b41c2e8766ba_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_b41c2e8766ba_43.scope = .yes ∧
    e.identity check_b41c2e8766ba_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b41c2e8766ba_43.office check_b41c2e8766ba_43.task = .yes ∧
    e.recorded check_b41c2e8766ba_43.office check_b41c2e8766ba_43.task = .yes ∧ routeCheck check_b41c2e8766ba_43.route e = .yes :=
  completed_iff check_b41c2e8766ba_43 e
example : tests check_b41c2e8766ba_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第三十三条（节选）　上级智慧城市运行管理机构对下级机构及责任部门的超时工单进行督办，督办情况纳入年度考核。
指定主体实际经办的核对
-/
def check_a143e5bd4fff_33 : Rule :=
  ⟨"上级智慧城市运行管理机构", "上级智慧城市运行管理机构", "对下级机构及责任部门的超时工单进行督办，督办情况纳入年度考核", .routine⟩
theorem rule_a143e5bd4fff_33 (e : Evidence) :
    completed check_a143e5bd4fff_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_a143e5bd4fff_33.scope = .yes ∧
    e.identity check_a143e5bd4fff_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a143e5bd4fff_33.office check_a143e5bd4fff_33.task = .yes ∧
    e.recorded check_a143e5bd4fff_33.office check_a143e5bd4fff_33.task = .yes ∧ routeCheck check_a143e5bd4fff_33.route e = .yes :=
  completed_iff check_a143e5bd4fff_33 e
example : tests check_a143e5bd4fff_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
