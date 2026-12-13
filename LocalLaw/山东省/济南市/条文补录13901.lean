import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第六条（节选）　乡（镇）人民政府在县（市、区）人民政府确定的职责范围内，负责乡道、村道的建设、养护和管理工作。
指定主体实际经办的核对
-/
def check_52e8080f99df_6 : Rule :=
  ⟨"乡（镇）人民政府", "乡（镇）人民政府", "在县（市、区）人民政府确定的职责范围内，负责乡道、村道的建设、养护和管理工作", .routine⟩
theorem rule_52e8080f99df_6 (e : Evidence) :
    completed check_52e8080f99df_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_52e8080f99df_6.scope = .yes ∧
    e.identity check_52e8080f99df_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_52e8080f99df_6.office check_52e8080f99df_6.task = .yes ∧
    e.recorded check_52e8080f99df_6.office check_52e8080f99df_6.task = .yes ∧ routeCheck check_52e8080f99df_6.route e = .yes :=
  completed_iff check_52e8080f99df_6 e
example : tests check_52e8080f99df_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第五条（节选）　市人民政府依法确定的城市轨道交通经营单位具体负责城市轨道交通建设、运营管理工作。
指定主体实际经办的核对
-/
def check_43b306a64e48_5 : Rule :=
  ⟨"市人民政府", "市人民政府", "依法确定的城市轨道交通经营单位具体负责城市轨道交通建设、运营管理工作", .routine⟩
theorem rule_43b306a64e48_5 (e : Evidence) :
    completed check_43b306a64e48_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_43b306a64e48_5.scope = .yes ∧
    e.identity check_43b306a64e48_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_43b306a64e48_5.office check_43b306a64e48_5.task = .yes ∧
    e.recorded check_43b306a64e48_5.office check_43b306a64e48_5.task = .yes ∧ routeCheck check_43b306a64e48_5.route e = .yes :=
  completed_iff check_43b306a64e48_5 e
example : tests check_43b306a64e48_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第五条（节选）　生态环境主管部门对本行政区域大气污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_c779bbecc27a_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域大气污染防治工作实施统一监督管理", .routine⟩
theorem rule_c779bbecc27a_5 (e : Evidence) :
    completed check_c779bbecc27a_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_c779bbecc27a_5.scope = .yes ∧
    e.identity check_c779bbecc27a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c779bbecc27a_5.office check_c779bbecc27a_5.task = .yes ∧
    e.recorded check_c779bbecc27a_5.office check_c779bbecc27a_5.task = .yes ∧ routeCheck check_c779bbecc27a_5.route e = .yes :=
  completed_iff check_c779bbecc27a_5 e
example : tests check_c779bbecc27a_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第二十一条（节选）　市住房城乡建设部门负责本市扬尘污染防治综合协调工作，会同有关部门开展扬尘污染治理专项行动。
指定主体实际经办的核对
-/
def check_c779bbecc27a_21 : Rule :=
  ⟨"市住房城乡建设部门", "市住房城乡建设部门", "负责本市扬尘污染防治综合协调工作，会同有关部门开展扬尘污染治理专项行动", .routine⟩
theorem rule_c779bbecc27a_21 (e : Evidence) :
    completed check_c779bbecc27a_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_c779bbecc27a_21.scope = .yes ∧
    e.identity check_c779bbecc27a_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c779bbecc27a_21.office check_c779bbecc27a_21.task = .yes ∧
    e.recorded check_c779bbecc27a_21.office check_c779bbecc27a_21.task = .yes ∧ routeCheck check_c779bbecc27a_21.route e = .yes :=
  completed_iff check_c779bbecc27a_21 e
example : tests check_c779bbecc27a_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第三十五条（节选）　工会根据经费独立原则，开设独立账户，按照有关规定上解和使用经费，并依法接受监督。
指定主体实际经办的核对
-/
def check_8565113714bb_35 : Rule :=
  ⟨"工会", "工会", "根据经费独立原则，开设独立账户，按照有关规定上解和使用经费，并依法接受监督", .routine⟩
theorem rule_8565113714bb_35 (e : Evidence) :
    completed check_8565113714bb_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_8565113714bb_35.scope = .yes ∧
    e.identity check_8565113714bb_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8565113714bb_35.office check_8565113714bb_35.task = .yes ∧
    e.recorded check_8565113714bb_35.office check_8565113714bb_35.task = .yes ∧ routeCheck check_8565113714bb_35.route e = .yes :=
  completed_iff check_8565113714bb_35 e
example : tests check_8565113714bb_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第五条（节选）　市工业和信息化部门负责牵头推进、协调、督促全市数字经济发展工作，制定并实施数字经济发展规划和政策措施，推进数字产业化发展、工业数字化转型、数字技术应用和信息基础设施建设。
指定主体实际经办的核对
-/
def check_bc4d8377eac5_5 : Rule :=
  ⟨"市工业和信息化部门", "市工业和信息化部门", "负责牵头推进、协调、督促全市数字经济发展工作，制定并实施数字经济发展规划和政策措施，推进数字产业化发展、工业数字化转型、数字技术应用和信息基础设施建设", .routine⟩
theorem rule_bc4d8377eac5_5 (e : Evidence) :
    completed check_bc4d8377eac5_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc4d8377eac5_5.scope = .yes ∧
    e.identity check_bc4d8377eac5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc4d8377eac5_5.office check_bc4d8377eac5_5.task = .yes ∧
    e.recorded check_bc4d8377eac5_5.office check_bc4d8377eac5_5.task = .yes ∧ routeCheck check_bc4d8377eac5_5.route e = .yes :=
  completed_iff check_bc4d8377eac5_5 e
example : tests check_bc4d8377eac5_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第三条（节选）　养犬管理实行养犬人自律、政府依法管理、基层组织参与、社会公众监督相结合的原则。
指定主体实际经办的核对
-/
def check_d8558067ceb3_3 : Rule :=
  ⟨"养犬管理实行养犬人自律、政府", "养犬管理实行养犬人自律、政府", "依法管理、基层组织参与、社会公众监督相结合的原则", .routine⟩
theorem rule_d8558067ceb3_3 (e : Evidence) :
    completed check_d8558067ceb3_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_d8558067ceb3_3.scope = .yes ∧
    e.identity check_d8558067ceb3_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d8558067ceb3_3.office check_d8558067ceb3_3.task = .yes ∧
    e.recorded check_d8558067ceb3_3.office check_d8558067ceb3_3.task = .yes ∧ routeCheck check_d8558067ceb3_3.route e = .yes :=
  completed_iff check_d8558067ceb3_3 e
example : tests check_d8558067ceb3_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第五条（节选）　生态环境主管部门对本行政区域机动车和非道路移动机械排气污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_e93ddb2ef599_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域机动车和非道路移动机械排气污染防治工作实施统一监督管理", .routine⟩
theorem rule_e93ddb2ef599_5 (e : Evidence) :
    completed check_e93ddb2ef599_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e93ddb2ef599_5.scope = .yes ∧
    e.identity check_e93ddb2ef599_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e93ddb2ef599_5.office check_e93ddb2ef599_5.task = .yes ∧
    e.recorded check_e93ddb2ef599_5.office check_e93ddb2ef599_5.task = .yes ∧ routeCheck check_e93ddb2ef599_5.route e = .yes :=
  completed_iff check_e93ddb2ef599_5 e
example : tests check_e93ddb2ef599_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第十九条（节选）　各相关部门按照分工履行职责，落实河湖长制有关工作。
指定主体实际经办的核对
-/
def check_6699a2a37f4b_19 : Rule :=
  ⟨"各相关部门", "各相关部门", "按照分工履行职责，落实河湖长制有关工作", .routine⟩
theorem rule_6699a2a37f4b_19 (e : Evidence) :
    completed check_6699a2a37f4b_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_6699a2a37f4b_19.scope = .yes ∧
    e.identity check_6699a2a37f4b_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6699a2a37f4b_19.office check_6699a2a37f4b_19.task = .yes ∧
    e.recorded check_6699a2a37f4b_19.office check_6699a2a37f4b_19.task = .yes ∧ routeCheck check_6699a2a37f4b_19.route e = .yes :=
  completed_iff check_6699a2a37f4b_19 e
example : tests check_6699a2a37f4b_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第二十二条（节选）　河道管理范围由市、区县水行政主管部门会同自然资源和规划等有关部门报县级以上人民政府划定，并向社会公布。
指定主体共同办理的核对
-/
def check_6699a2a37f4b_22 : Rule :=
  ⟨"河道管理范围由", "市、区县水行政主管部门", "会同自然资源和规划等有关部门报县级以上人民政府划定，并向社会公布", .coordination⟩
theorem rule_6699a2a37f4b_22 (e : Evidence) :
    completed check_6699a2a37f4b_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_6699a2a37f4b_22.scope = .yes ∧
    e.identity check_6699a2a37f4b_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6699a2a37f4b_22.office check_6699a2a37f4b_22.task = .yes ∧
    e.recorded check_6699a2a37f4b_22.office check_6699a2a37f4b_22.task = .yes ∧ routeCheck check_6699a2a37f4b_22.route e = .yes :=
  completed_iff check_6699a2a37f4b_22 e
example : tests check_6699a2a37f4b_22 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《济南市献血管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c
原文节选
第三条（节选）　市人民政府统一领导、规划全市献血工作，制定和下达年度献血计划，保证献血工作经费，组织、协调有关部门共同做好献血工作。
指定主体实际经办的核对
-/
def check_f680082836e5_3 : Rule :=
  ⟨"市人民政府", "市人民政府", "统一领导、规划全市献血工作，制定和下达年度献血计划，保证献血工作经费，组织、协调有关部门共同做好献血工作", .routine⟩
theorem rule_f680082836e5_3 (e : Evidence) :
    completed check_f680082836e5_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_f680082836e5_3.scope = .yes ∧
    e.identity check_f680082836e5_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f680082836e5_3.office check_f680082836e5_3.task = .yes ∧
    e.recorded check_f680082836e5_3.office check_f680082836e5_3.task = .yes ∧ routeCheck check_f680082836e5_3.route e = .yes :=
  completed_iff check_f680082836e5_3 e
example : tests check_f680082836e5_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第五十五条（节选）　电力行政主管部门依法监督电力市场，及时检查电力设施建设、发电量计划执行和电网统一调配情况，并采取相应措施，保护市场公平竞争。
指定主体实际经办的核对
-/
def check_65a54c721f6f_55 : Rule :=
  ⟨"电力行政主管部门", "电力行政主管部门", "依法监督电力市场，及时检查电力设施建设、发电量计划执行和电网统一调配情况，并采取相应措施，保护市场公平竞争", .routine⟩
theorem rule_65a54c721f6f_55 (e : Evidence) :
    completed check_65a54c721f6f_55 e = true ↔ e.sameMatter = true ∧ e.conditions check_65a54c721f6f_55.scope = .yes ∧
    e.identity check_65a54c721f6f_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_65a54c721f6f_55.office check_65a54c721f6f_55.task = .yes ∧
    e.recorded check_65a54c721f6f_55.office check_65a54c721f6f_55.task = .yes ∧ routeCheck check_65a54c721f6f_55.route e = .yes :=
  completed_iff check_65a54c721f6f_55 e
example : tests check_65a54c721f6f_55 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《济南市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169760bec805e96
原文节选
第十二条（节选）　举报奖励办法由市人民政府制定并公布。
指定主体实际经办的核对
-/
def check_ce7f697be9e7_12 : Rule :=
  ⟨"举报奖励办法由", "市人民政府", "制定并公布", .routine⟩
theorem rule_ce7f697be9e7_12 (e : Evidence) :
    completed check_ce7f697be9e7_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_ce7f697be9e7_12.scope = .yes ∧
    e.identity check_ce7f697be9e7_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ce7f697be9e7_12.office check_ce7f697be9e7_12.task = .yes ∧
    e.recorded check_ce7f697be9e7_12.office check_ce7f697be9e7_12.task = .yes ∧ routeCheck check_ce7f697be9e7_12.route e = .yes :=
  completed_iff check_ce7f697be9e7_12 e
example : tests check_ce7f697be9e7_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文节选
第三十条（节选）　市人民政府设立济南市科技进步奖、济南市科技星火奖，奖励取得重大科学技术成果的组织和个人。
指定主体实际经办的核对
-/
def check_a73b39daba73_30 : Rule :=
  ⟨"市人民政府", "市人民政府", "设立济南市科技进步奖、济南市科技星火奖，奖励取得重大科学技术成果的组织和个人", .routine⟩
theorem rule_a73b39daba73_30 (e : Evidence) :
    completed check_a73b39daba73_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_a73b39daba73_30.scope = .yes ∧
    e.identity check_a73b39daba73_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a73b39daba73_30.office check_a73b39daba73_30.task = .yes ∧
    e.recorded check_a73b39daba73_30.office check_a73b39daba73_30.task = .yes ∧ routeCheck check_a73b39daba73_30.route e = .yes :=
  completed_iff check_a73b39daba73_30 e
example : tests check_a73b39daba73_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
