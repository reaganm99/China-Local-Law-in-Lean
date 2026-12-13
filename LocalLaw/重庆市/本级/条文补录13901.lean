import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第五条（节选）　上级人民政府对下级人民政府、各级人民政府对所属有关部门实行人口与计划生育目标管理责任制。
指定主体实际经办的核对
-/
def check_300e74380f35_5 : Rule :=
  ⟨"上级人民政府", "上级人民政府", "对下级人民政府、各级人民政府对所属有关部门实行人口与计划生育目标管理责任制", .routine⟩
theorem rule_300e74380f35_5 (e : Evidence) :
    completed check_300e74380f35_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_300e74380f35_5.scope = .yes ∧
    e.identity check_300e74380f35_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_300e74380f35_5.office check_300e74380f35_5.task = .yes ∧
    e.recorded check_300e74380f35_5.office check_300e74380f35_5.task = .yes ∧ routeCheck check_300e74380f35_5.route e = .yes :=
  completed_iff check_300e74380f35_5 e
example : tests check_300e74380f35_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第八条（节选）　信访工作联席会议对本行政区域内国家机关信访工作进行统筹协调、检查指导，研究处理信访突出问题。
指定主体实际经办的核对
-/
def check_1c2cf33144fc_8 : Rule :=
  ⟨"信访工作联席会议", "信访工作联席会议", "对本行政区域内国家机关信访工作进行统筹协调、检查指导，研究处理信访突出问题", .routine⟩
theorem rule_1c2cf33144fc_8 (e : Evidence) :
    completed check_1c2cf33144fc_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_1c2cf33144fc_8.scope = .yes ∧
    e.identity check_1c2cf33144fc_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1c2cf33144fc_8.office check_1c2cf33144fc_8.task = .yes ∧
    e.recorded check_1c2cf33144fc_8.office check_1c2cf33144fc_8.task = .yes ∧ routeCheck check_1c2cf33144fc_8.route e = .yes :=
  completed_iff check_1c2cf33144fc_8 e
example : tests check_1c2cf33144fc_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第十七条（节选）　（二）属于公共开放式场地，由城市管理部门依法决定。
指定主体实际经办的核对
-/
def check_6771ebc2688f_17 : Rule :=
  ⟨"（二）属于公共开放式场地，由", "城市管理部门", "依法决定", .routine⟩
theorem rule_6771ebc2688f_17 (e : Evidence) :
    completed check_6771ebc2688f_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_6771ebc2688f_17.scope = .yes ∧
    e.identity check_6771ebc2688f_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6771ebc2688f_17.office check_6771ebc2688f_17.task = .yes ∧
    e.recorded check_6771ebc2688f_17.office check_6771ebc2688f_17.task = .yes ∧ routeCheck check_6771ebc2688f_17.route e = .yes :=
  completed_iff check_6771ebc2688f_17 e
example : tests check_6771ebc2688f_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第四十五条（节选）　利用机动车在城市道路非规划地段从事占道经营活动的，由城市管理部门依法处理。
指定主体实际经办的核对
-/
def check_6771ebc2688f_45 : Rule :=
  ⟨"利用机动车在城市道路非规划地段从事占道经营活动的，由", "城市管理部门", "依法处理", .routine⟩
theorem rule_6771ebc2688f_45 (e : Evidence) :
    completed check_6771ebc2688f_45 e = true ↔ e.sameMatter = true ∧ e.conditions check_6771ebc2688f_45.scope = .yes ∧
    e.identity check_6771ebc2688f_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6771ebc2688f_45.office check_6771ebc2688f_45.task = .yes ∧
    e.recorded check_6771ebc2688f_45.office check_6771ebc2688f_45.task = .yes ∧ routeCheck check_6771ebc2688f_45.route e = .yes :=
  completed_iff check_6771ebc2688f_45 e
example : tests check_6771ebc2688f_45 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第五十五条（节选）　民政部门会同人力社保部门建立健全养老服务人员激励与评价机制，加强先进事迹宣传，形成对养老服务职业的广泛社会认同。
指定主体共同办理的核对
-/
def check_d1e863f783fb_55 : Rule :=
  ⟨"民政部门", "民政部门", "会同人力社保部门建立健全养老服务人员激励与评价机制，加强先进事迹宣传，形成对养老服务职业的广泛社会认同", .coordination⟩
theorem rule_d1e863f783fb_55 (e : Evidence) :
    completed check_d1e863f783fb_55 e = true ↔ e.sameMatter = true ∧ e.conditions check_d1e863f783fb_55.scope = .yes ∧
    e.identity check_d1e863f783fb_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d1e863f783fb_55.office check_d1e863f783fb_55.task = .yes ∧
    e.recorded check_d1e863f783fb_55.office check_d1e863f783fb_55.task = .yes ∧ routeCheck check_d1e863f783fb_55.route e = .yes :=
  completed_iff check_d1e863f783fb_55 e
example : tests check_d1e863f783fb_55 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第八条（节选）　人大常委会根据本级监察委员会主任的提名，任免监察委员会副主任、委员。
指定主体实际经办的核对
-/
def check_d247b3f1c772_8 : Rule :=
  ⟨"人大常委会", "人大常委会", "根据本级监察委员会主任的提名，任免监察委员会副主任、委员", .routine⟩
theorem rule_d247b3f1c772_8 (e : Evidence) :
    completed check_d247b3f1c772_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_d247b3f1c772_8.scope = .yes ∧
    e.identity check_d247b3f1c772_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d247b3f1c772_8.office check_d247b3f1c772_8.task = .yes ∧
    e.recorded check_d247b3f1c772_8.office check_d247b3f1c772_8.task = .yes ∧ routeCheck check_d247b3f1c772_8.route e = .yes :=
  completed_iff check_d247b3f1c772_8 e
example : tests check_d247b3f1c772_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第十二条（节选）　人大常委会将本级人民政府的工作部门、派出机构等所有属于人大常委会监督对象的国家机关以及法律、法规授权的组织制定的行政规范性文件逐步纳入备案审查范围。
指定主体实际经办的核对
-/
def check_db50c4654fe3_12 : Rule :=
  ⟨"人大常委会将本级人民政府的工作部门、派出机构等所有属于人大常委会", "人大常委会将本级人民政府的工作部门、派出机构等所有属于人大常委会", "监督对象的国家机关以及法律、法规授权的组织制定的行政规范性文件逐步纳入备案审查范围", .routine⟩
theorem rule_db50c4654fe3_12 (e : Evidence) :
    completed check_db50c4654fe3_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_db50c4654fe3_12.scope = .yes ∧
    e.identity check_db50c4654fe3_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_db50c4654fe3_12.office check_db50c4654fe3_12.task = .yes ∧
    e.recorded check_db50c4654fe3_12.office check_db50c4654fe3_12.task = .yes ∧ routeCheck check_db50c4654fe3_12.route e = .yes :=
  completed_iff check_db50c4654fe3_12 e
example : tests check_db50c4654fe3_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第八条（节选）　教育考试机构对符合国家教育考试条件的报考人员核发准考证。
指定主体实际经办的核对
-/
def check_dcc49163d979_8 : Rule :=
  ⟨"教育考试机构", "教育考试机构", "对符合国家教育考试条件的报考人员核发准考证", .routine⟩
theorem rule_dcc49163d979_8 (e : Evidence) :
    completed check_dcc49163d979_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_dcc49163d979_8.scope = .yes ∧
    e.identity check_dcc49163d979_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dcc49163d979_8.office check_dcc49163d979_8.task = .yes ∧
    e.recorded check_dcc49163d979_8.office check_dcc49163d979_8.task = .yes ∧ routeCheck check_dcc49163d979_8.route e = .yes :=
  completed_iff check_dcc49163d979_8 e
example : tests check_dcc49163d979_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第三十五条（节选）　市人民政府及有关部门会同国务院金融管理部门在渝机构支持银行、证券、保险、期货、基金等金融机构和地方金融组织规范发展，鼓励境内外金融机构在本市设立功能性总部、分支机构、专业子公司和专营机构，培育具有国际竞争力和行业影响力的金融机构组织体系。
指定主体共同办理的核对
-/
def check_c676c9272f7e_35 : Rule :=
  ⟨"市人民政府及有关部门", "市人民政府及有关部门", "会同国务院金融管理部门在渝机构支持银行、证券、保险、期货、基金等金融机构和地方金融组织规范发展，鼓励境内外金融机构在本市设立功能性总部、分支机构、专业子公司和专营机构，培育具有国际竞争力和行业影响力的金融机构组织体系", .coordination⟩
theorem rule_c676c9272f7e_35 (e : Evidence) :
    completed check_c676c9272f7e_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_c676c9272f7e_35.scope = .yes ∧
    e.identity check_c676c9272f7e_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c676c9272f7e_35.office check_c676c9272f7e_35.task = .yes ∧
    e.recorded check_c676c9272f7e_35.office check_c676c9272f7e_35.task = .yes ∧ routeCheck check_c676c9272f7e_35.route e = .yes :=
  completed_iff check_c676c9272f7e_35 e
example : tests check_c676c9272f7e_35 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第十四条（节选）　市、区县（自治县）规划自然资源主管部门会同本级住房城乡建设、城市管理、交通、水利等部门，结合地质环境状况，组织开展本行政区域内的地质灾害调查评价。
指定主体共同办理的核对
-/
def check_f7dc296989df_14 : Rule :=
  ⟨"市、区县（自治县）规划自然资源主管部门", "市、区县（自治县）规划自然资源主管部门", "会同本级住房城乡建设、城市管理、交通、水利等部门，结合地质环境状况，组织开展本行政区域内的地质灾害调查评价", .coordination⟩
theorem rule_f7dc296989df_14 (e : Evidence) :
    completed check_f7dc296989df_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_f7dc296989df_14.scope = .yes ∧
    e.identity check_f7dc296989df_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f7dc296989df_14.office check_f7dc296989df_14.task = .yes ∧
    e.recorded check_f7dc296989df_14.office check_f7dc296989df_14.task = .yes ∧ routeCheck check_f7dc296989df_14.route e = .yes :=
  completed_iff check_f7dc296989df_14 e
example : tests check_f7dc296989df_14 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第九条（节选）　企业和民办非企业单位按照本单位工资总额的百分之二缴纳失业保险费，职工按照本人工资的百分之一缴纳失业保险费。
指定主体实际经办的核对
-/
def check_e06597f54209_9 : Rule :=
  ⟨"企业和民办非企业单位", "企业和民办非企业单位", "按照本单位工资总额的百分之二缴纳失业保险费，职工按照本人工资的百分之一缴纳失业保险费", .routine⟩
theorem rule_e06597f54209_9 (e : Evidence) :
    completed check_e06597f54209_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_e06597f54209_9.scope = .yes ∧
    e.identity check_e06597f54209_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e06597f54209_9.office check_e06597f54209_9.task = .yes ∧
    e.recorded check_e06597f54209_9.office check_e06597f54209_9.task = .yes ∧ routeCheck check_e06597f54209_9.route e = .yes :=
  completed_iff check_e06597f54209_9 e
example : tests check_e06597f54209_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第二十三条（节选）　失业保险金由户口所在区县（自治县）失业保险经办机构按月发放。
指定主体实际经办的核对
-/
def check_e06597f54209_23 : Rule :=
  ⟨"失业保险金由", "户口所在区县（自治县）失业保险经办机构", "按月发放", .routine⟩
theorem rule_e06597f54209_23 (e : Evidence) :
    completed check_e06597f54209_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_e06597f54209_23.scope = .yes ∧
    e.identity check_e06597f54209_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e06597f54209_23.office check_e06597f54209_23.task = .yes ∧
    e.recorded check_e06597f54209_23.office check_e06597f54209_23.task = .yes ∧ routeCheck check_e06597f54209_23.route e = .yes :=
  completed_iff check_e06597f54209_23 e
example : tests check_e06597f54209_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第七条（节选）　对新兴行业、领域的安全生产监督管理职责不明确的，由市、区县（自治县）人民政府按照业务相近的原则确定监督管理部门。
指定主体实际经办的核对
-/
def check_a76a38920ba6_7 : Rule :=
  ⟨"对新兴行业、领域的安全生产监督管理职责不明确的，由", "市、区县（自治县）人民政府", "按照业务相近的原则确定监督管理部门", .routine⟩
theorem rule_a76a38920ba6_7 (e : Evidence) :
    completed check_a76a38920ba6_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_a76a38920ba6_7.scope = .yes ∧
    e.identity check_a76a38920ba6_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a76a38920ba6_7.office check_a76a38920ba6_7.task = .yes ∧
    e.recorded check_a76a38920ba6_7.office check_a76a38920ba6_7.task = .yes ∧ routeCheck check_a76a38920ba6_7.route e = .yes :=
  completed_iff check_a76a38920ba6_7 e
example : tests check_a76a38920ba6_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第十二条（节选）　区县（自治县）人民代表大会常务委员会或者选举委员会根据工作需要，可在街道和较大的机关、企业事业等单位设立选举工作指导小组及其办公室，作为派出机构，负责指导辖区内的选举工作。
指定主体实际经办的核对
-/
def check_2a1150c521ab_12 : Rule :=
  ⟨"区县（自治县）人民代表大会常务委员会或者选举委员会", "区县（自治县）人民代表大会常务委员会或者选举委员会", "根据工作需要，可在街道和较大的机关、企业事业等单位设立选举工作指导小组及其办公室，作为派出机构，负责指导辖区内的选举工作", .routine⟩
theorem rule_2a1150c521ab_12 (e : Evidence) :
    completed check_2a1150c521ab_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_2a1150c521ab_12.scope = .yes ∧
    e.identity check_2a1150c521ab_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2a1150c521ab_12.office check_2a1150c521ab_12.task = .yes ∧
    e.recorded check_2a1150c521ab_12.office check_2a1150c521ab_12.task = .yes ∧ routeCheck check_2a1150c521ab_12.route e = .yes :=
  completed_iff check_2a1150c521ab_12 e
example : tests check_2a1150c521ab_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第二十六条（节选）　各级财政部门对国家农业技术推广机构必要的仪器设备购置、农技推广人员工作和生活条件的改善，要给予资金上的保证。
指定主体实际经办的核对
-/
def check_103868b70616_26 : Rule :=
  ⟨"各级财政部门", "各级财政部门", "对国家农业技术推广机构必要的仪器设备购置、农技推广人员工作和生活条件的改善，要给予资金上的保证", .routine⟩
theorem rule_103868b70616_26 (e : Evidence) :
    completed check_103868b70616_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_103868b70616_26.scope = .yes ∧
    e.identity check_103868b70616_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_103868b70616_26.office check_103868b70616_26.task = .yes ∧
    e.recorded check_103868b70616_26.office check_103868b70616_26.task = .yes ∧ routeCheck check_103868b70616_26.route e = .yes :=
  completed_iff check_103868b70616_26 e
example : tests check_103868b70616_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第四条（节选）　人大常委会在本行政区域内保证宪法、法律、法规和上级人民代表大会及其常务委员会决议的遵守和执行，维护国家法治统一、尊严、权威。
指定主体实际经办的核对
-/
def check_5da8a2c44507_4 : Rule :=
  ⟨"人大常委会", "人大常委会", "在本行政区域内保证宪法、法律、法规和上级人民代表大会及其常务委员会决议的遵守和执行，维护国家法治统一、尊严、权威", .routine⟩
theorem rule_5da8a2c44507_4 (e : Evidence) :
    completed check_5da8a2c44507_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_5da8a2c44507_4.scope = .yes ∧
    e.identity check_5da8a2c44507_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5da8a2c44507_4.office check_5da8a2c44507_4.task = .yes ∧
    e.recorded check_5da8a2c44507_4.office check_5da8a2c44507_4.task = .yes ∧ routeCheck check_5da8a2c44507_4.route e = .yes :=
  completed_iff check_5da8a2c44507_4 e
example : tests check_5da8a2c44507_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第三十七条（节选）　人大常委会开展规范性文件备案审查工作，实行有件必备、有备必审、有错必纠，提高备案审查能力和质量，保证党中央决策部署贯彻落实，保障宪法和法律、法规实施，保护公民、法人和其他组织的合法权益，维护国家法治统一。
指定主体实际经办的核对
-/
def check_5da8a2c44507_37 : Rule :=
  ⟨"人大常委会", "人大常委会", "开展规范性文件备案审查工作，实行有件必备、有备必审、有错必纠，提高备案审查能力和质量，保证党中央决策部署贯彻落实，保障宪法和法律、法规实施，保护公民、法人和其他组织的合法权益，维护国家法治统一", .routine⟩
theorem rule_5da8a2c44507_37 (e : Evidence) :
    completed check_5da8a2c44507_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_5da8a2c44507_37.scope = .yes ∧
    e.identity check_5da8a2c44507_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5da8a2c44507_37.office check_5da8a2c44507_37.task = .yes ∧
    e.recorded check_5da8a2c44507_37.office check_5da8a2c44507_37.task = .yes ∧ routeCheck check_5da8a2c44507_37.route e = .yes :=
  completed_iff check_5da8a2c44507_37 e
example : tests check_5da8a2c44507_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第三条（节选）　市教育行政部门主管本市的教师工作。
指定主体实际经办的核对
-/
def check_24fccb016346_3 : Rule :=
  ⟨"市教育行政部门", "市教育行政部门", "主管本市的教师工作", .routine⟩
theorem rule_24fccb016346_3 (e : Evidence) :
    completed check_24fccb016346_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_24fccb016346_3.scope = .yes ∧
    e.identity check_24fccb016346_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_24fccb016346_3.office check_24fccb016346_3.task = .yes ∧
    e.recorded check_24fccb016346_3.office check_24fccb016346_3.task = .yes ∧ routeCheck check_24fccb016346_3.route e = .yes :=
  completed_iff check_24fccb016346_3 e
example : tests check_24fccb016346_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第三十七条（节选）　市卫生行政部门依法对区县（自治县）卫生行政部门管理的母婴保健工作进行检查和监督。
指定主体实际经办的核对
-/
def check_e957d3c4857e_37 : Rule :=
  ⟨"市卫生行政部门", "市卫生行政部门", "依法对区县（自治县）卫生行政部门管理的母婴保健工作进行检查和监督", .routine⟩
theorem rule_e957d3c4857e_37 (e : Evidence) :
    completed check_e957d3c4857e_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_e957d3c4857e_37.scope = .yes ∧
    e.identity check_e957d3c4857e_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e957d3c4857e_37.office check_e957d3c4857e_37.task = .yes ∧
    e.recorded check_e957d3c4857e_37.office check_e957d3c4857e_37.task = .yes ∧ routeCheck check_e957d3c4857e_37.route e = .yes :=
  completed_iff check_e957d3c4857e_37 e
example : tests check_e957d3c4857e_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第七条（节选）　市、区县（自治县）人民代表大会及其常务委员会在本行政区域内保证本办法的实施，保障居民依法行使自治权利。
指定主体实际经办的核对
-/
def check_5dc78122069b_7 : Rule :=
  ⟨"市、区县（自治县）人民代表大会及其常务委员会", "市、区县（自治县）人民代表大会及其常务委员会", "在本行政区域内保证本办法的实施，保障居民依法行使自治权利", .routine⟩
theorem rule_5dc78122069b_7 (e : Evidence) :
    completed check_5dc78122069b_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_5dc78122069b_7.scope = .yes ∧
    e.identity check_5dc78122069b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5dc78122069b_7.office check_5dc78122069b_7.task = .yes ∧
    e.recorded check_5dc78122069b_7.office check_5dc78122069b_7.task = .yes ∧ routeCheck check_5dc78122069b_7.route e = .yes :=
  completed_iff check_5dc78122069b_7 e
example : tests check_5dc78122069b_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第十六条（节选）　户籍不在本社区，在本社区工作六个月以上的社区工作者，本人申请参加选举的，由居民选举委员会确认并进行登记。
指定主体实际经办的核对
-/
def check_5dc78122069b_16 : Rule :=
  ⟨"户籍不在本社区，在本社区工作六个月以上的社区工作者，本人申请参加选举的，由", "居民选举委员会", "确认并进行登记", .routine⟩
theorem rule_5dc78122069b_16 (e : Evidence) :
    completed check_5dc78122069b_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_5dc78122069b_16.scope = .yes ∧
    e.identity check_5dc78122069b_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5dc78122069b_16.office check_5dc78122069b_16.task = .yes ∧
    e.recorded check_5dc78122069b_16.office check_5dc78122069b_16.task = .yes ∧ routeCheck check_5dc78122069b_16.route e = .yes :=
  completed_iff check_5dc78122069b_16 e
example : tests check_5dc78122069b_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第三十二条（节选）　建筑工程质量实行企业保证、社会监理、政府监督、用户评价相结合的质量管理体制。
指定主体实际经办的核对
-/
def check_9502480e74c6_32 : Rule :=
  ⟨"建筑工程质量实行企业保证、社会监理、政府", "建筑工程质量实行企业保证、社会监理、政府", "监督、用户评价相结合的质量管理体制", .routine⟩
theorem rule_9502480e74c6_32 (e : Evidence) :
    completed check_9502480e74c6_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_9502480e74c6_32.scope = .yes ∧
    e.identity check_9502480e74c6_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9502480e74c6_32.office check_9502480e74c6_32.task = .yes ∧
    e.recorded check_9502480e74c6_32.office check_9502480e74c6_32.task = .yes ∧ routeCheck check_9502480e74c6_32.route e = .yes :=
  completed_iff check_9502480e74c6_32 e
example : tests check_9502480e74c6_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第十三条（节选）　各级人民政府对被拐卖的妇女、儿童，负有解救职责。
指定主体实际经办的核对
-/
def check_bf225a005086_13 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对被拐卖的妇女、儿童，负有解救职责", .routine⟩
theorem rule_bf225a005086_13 (e : Evidence) :
    completed check_bf225a005086_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_bf225a005086_13.scope = .yes ∧
    e.identity check_bf225a005086_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bf225a005086_13.office check_bf225a005086_13.task = .yes ∧
    e.recorded check_bf225a005086_13.office check_bf225a005086_13.task = .yes ∧ routeCheck check_bf225a005086_13.route e = .yes :=
  completed_iff check_bf225a005086_13 e
example : tests check_bf225a005086_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第二十七条（节选）　本条例规定的发给个人的奖励费由支付单位按照劳务报酬所得或特许权使用费所得依法代扣、代交个人所得税。
指定主体实际经办的核对
-/
def check_a3e27370ee86_27 : Rule :=
  ⟨"本条例规定的发给个人的奖励费由", "支付单位", "按照劳务报酬所得或特许权使用费所得依法代扣、代交个人所得税", .routine⟩
theorem rule_a3e27370ee86_27 (e : Evidence) :
    completed check_a3e27370ee86_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_a3e27370ee86_27.scope = .yes ∧
    e.identity check_a3e27370ee86_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a3e27370ee86_27.office check_a3e27370ee86_27.task = .yes ∧
    e.recorded check_a3e27370ee86_27.office check_a3e27370ee86_27.task = .yes ∧ routeCheck check_a3e27370ee86_27.route e = .yes :=
  completed_iff check_a3e27370ee86_27 e
example : tests check_a3e27370ee86_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第三条（节选）　市、区县（自治县）人民政府设立教育督导委员会，负责统筹、协调、指导本行政区域的教育督导工作，审议教育督导工作的重大事项，协调解决教育督导工作中的重大问题。
指定主体实际经办的核对
-/
def check_c2f43f6bf354_3 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "设立教育督导委员会，负责统筹、协调、指导本行政区域的教育督导工作，审议教育督导工作的重大事项，协调解决教育督导工作中的重大问题", .routine⟩
theorem rule_c2f43f6bf354_3 (e : Evidence) :
    completed check_c2f43f6bf354_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_c2f43f6bf354_3.scope = .yes ∧
    e.identity check_c2f43f6bf354_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c2f43f6bf354_3.office check_c2f43f6bf354_3.task = .yes ∧
    e.recorded check_c2f43f6bf354_3.office check_c2f43f6bf354_3.task = .yes ∧ routeCheck check_c2f43f6bf354_3.route e = .yes :=
  completed_iff check_c2f43f6bf354_3 e
example : tests check_c2f43f6bf354_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第五条（节选）　区县（自治县）标准化行政主管部门统一管理本行政区域内的标准化工作，负责对本行政区域内标准的组织实施情况进行监督指导。
指定主体实际经办的核对
-/
def check_3439c55e06f6_5 : Rule :=
  ⟨"区县（自治县）标准化行政主管部门", "区县（自治县）标准化行政主管部门", "统一管理本行政区域内的标准化工作，负责对本行政区域内标准的组织实施情况进行监督指导", .routine⟩
theorem rule_3439c55e06f6_5 (e : Evidence) :
    completed check_3439c55e06f6_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_3439c55e06f6_5.scope = .yes ∧
    e.identity check_3439c55e06f6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3439c55e06f6_5.office check_3439c55e06f6_5.task = .yes ∧
    e.recorded check_3439c55e06f6_5.office check_3439c55e06f6_5.task = .yes ∧ routeCheck check_3439c55e06f6_5.route e = .yes :=
  completed_iff check_3439c55e06f6_5 e
example : tests check_3439c55e06f6_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第六条（节选）　市、区县（自治县）人民政府对在气象灾害防御工作中做出突出贡献的组织和个人，给予表彰和奖励。
指定主体实际经办的核对
-/
def check_655ed2704514_6 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "对在气象灾害防御工作中做出突出贡献的组织和个人，给予表彰和奖励", .routine⟩
theorem rule_655ed2704514_6 (e : Evidence) :
    completed check_655ed2704514_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_655ed2704514_6.scope = .yes ∧
    e.identity check_655ed2704514_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_655ed2704514_6.office check_655ed2704514_6.task = .yes ∧
    e.recorded check_655ed2704514_6.office check_655ed2704514_6.task = .yes ∧ routeCheck check_655ed2704514_6.route e = .yes :=
  completed_iff check_655ed2704514_6 e
example : tests check_655ed2704514_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第八条（节选）　无堤防的河道管理范围，由市人民政府依据国家防洪标准规定。
指定主体实际经办的核对
-/
def check_d67616795869_8 : Rule :=
  ⟨"无堤防的河道管理范围，由", "市人民政府", "依据国家防洪标准规定", .routine⟩
theorem rule_d67616795869_8 (e : Evidence) :
    completed check_d67616795869_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_d67616795869_8.scope = .yes ∧
    e.identity check_d67616795869_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d67616795869_8.office check_d67616795869_8.task = .yes ∧
    e.recorded check_d67616795869_8.office check_d67616795869_8.task = .yes ∧ routeCheck check_d67616795869_8.route e = .yes :=
  completed_iff check_d67616795869_8 e
example : tests check_d67616795869_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市河长制条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017674285dae7a57
原文节选
第十条（节选）　市、区县（自治县）河长办公室成员由河长制责任单位和牵头单位的负责人担任。
指定主体实际经办的核对
-/
def check_f39c581669da_10 : Rule :=
  ⟨"市、区县（自治县）河长办公室成员由", "河长制责任单位和牵头单位的负责人", "担任", .routine⟩
theorem rule_f39c581669da_10 (e : Evidence) :
    completed check_f39c581669da_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_f39c581669da_10.scope = .yes ∧
    e.identity check_f39c581669da_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f39c581669da_10.office check_f39c581669da_10.task = .yes ∧
    e.recorded check_f39c581669da_10.office check_f39c581669da_10.task = .yes ∧ routeCheck check_f39c581669da_10.route e = .yes :=
  completed_iff check_f39c581669da_10 e
example : tests check_f39c581669da_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文节选
第五条（节选）　城市建成区的具体范围，由区人民政府确定并向社会公布。
指定主体实际经办的核对
-/
def check_2ec2ddb23cfc_5 : Rule :=
  ⟨"城市建成区的具体范围，由", "区人民政府", "确定并向社会公布", .routine⟩
theorem rule_2ec2ddb23cfc_5 (e : Evidence) :
    completed check_2ec2ddb23cfc_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_2ec2ddb23cfc_5.scope = .yes ∧
    e.identity check_2ec2ddb23cfc_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2ec2ddb23cfc_5.office check_2ec2ddb23cfc_5.task = .yes ∧
    e.recorded check_2ec2ddb23cfc_5.office check_2ec2ddb23cfc_5.task = .yes ∧ routeCheck check_2ec2ddb23cfc_5.route e = .yes :=
  completed_iff check_2ec2ddb23cfc_5 e
example : tests check_2ec2ddb23cfc_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第二十九条（节选）　费用核销的具体办法，由市卫生计生行政部门会同市人力社保部门另行制定。
指定主体共同办理的核对
-/
def check_fb96d22bf72a_29 : Rule :=
  ⟨"费用核销的具体办法，由", "市卫生计生行政部门", "会同市人力社保部门另行制定", .coordination⟩
theorem rule_fb96d22bf72a_29 (e : Evidence) :
    completed check_fb96d22bf72a_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_fb96d22bf72a_29.scope = .yes ∧
    e.identity check_fb96d22bf72a_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fb96d22bf72a_29.office check_fb96d22bf72a_29.task = .yes ∧
    e.recorded check_fb96d22bf72a_29.office check_fb96d22bf72a_29.task = .yes ∧ routeCheck check_fb96d22bf72a_29.route e = .yes :=
  completed_iff check_fb96d22bf72a_29 e
example : tests check_fb96d22bf72a_29 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第十九条（节选）　法人和非法人组织公共信用信息的归集以统一社会信用代码作为关联匹配的唯一标识。
指定主体实际经办的核对
-/
def check_380fb232551f_19 : Rule :=
  ⟨"法人和非法人", "法人和非法人", "组织公共信用信息的归集以统一社会信用代码作为关联匹配的唯一标识", .routine⟩
theorem rule_380fb232551f_19 (e : Evidence) :
    completed check_380fb232551f_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_380fb232551f_19.scope = .yes ∧
    e.identity check_380fb232551f_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_380fb232551f_19.office check_380fb232551f_19.task = .yes ∧
    e.recorded check_380fb232551f_19.office check_380fb232551f_19.task = .yes ∧ routeCheck check_380fb232551f_19.route e = .yes :=
  completed_iff check_380fb232551f_19 e
example : tests check_380fb232551f_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第五条（节选）　市、区县（自治县）人民政府有关部门依法组织、管理本部门职责范围内的统计工作，实施统计调查，统计业务接受本级人民政府统计机构的指导。
指定主体实际经办的核对
-/
def check_842985b7e795_5 : Rule :=
  ⟨"市、区县（自治县）人民政府有关部门", "市、区县（自治县）人民政府有关部门", "依法组织、管理本部门职责范围内的统计工作，实施统计调查，统计业务接受本级人民政府统计机构的指导", .routine⟩
theorem rule_842985b7e795_5 (e : Evidence) :
    completed check_842985b7e795_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_842985b7e795_5.scope = .yes ∧
    e.identity check_842985b7e795_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_842985b7e795_5.office check_842985b7e795_5.task = .yes ∧
    e.recorded check_842985b7e795_5.office check_842985b7e795_5.task = .yes ∧ routeCheck check_842985b7e795_5.route e = .yes :=
  completed_iff check_842985b7e795_5 e
example : tests check_842985b7e795_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第三十五条（节选）　市、区县（自治县）人民政府及其监察机关对下级人民政府、本级人民政府统计机构和有关部门执行统计法律、法规的情况，实施监督。
指定主体实际经办的核对
-/
def check_842985b7e795_35 : Rule :=
  ⟨"市、区县（自治县）人民政府及其监察机关", "市、区县（自治县）人民政府及其监察机关", "对下级人民政府、本级人民政府统计机构和有关部门执行统计法律、法规的情况，实施监督", .routine⟩
theorem rule_842985b7e795_35 (e : Evidence) :
    completed check_842985b7e795_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_842985b7e795_35.scope = .yes ∧
    e.identity check_842985b7e795_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_842985b7e795_35.office check_842985b7e795_35.task = .yes ∧
    e.recorded check_842985b7e795_35.office check_842985b7e795_35.task = .yes ∧ routeCheck check_842985b7e795_35.route e = .yes :=
  completed_iff check_842985b7e795_35 e
example : tests check_842985b7e795_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第二十七条（节选）　原种的供应，由市蚕种管理机构根据全市普通蚕种的需求总量，有计划地调配到各蚕种生产单位。
指定主体实际经办的核对
-/
def check_bc4b0a915e8e_27 : Rule :=
  ⟨"原种的供应，由", "市蚕种管理机构", "根据全市普通蚕种的需求总量，有计划地调配到各蚕种生产单位", .routine⟩
theorem rule_bc4b0a915e8e_27 (e : Evidence) :
    completed check_bc4b0a915e8e_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc4b0a915e8e_27.scope = .yes ∧
    e.identity check_bc4b0a915e8e_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc4b0a915e8e_27.office check_bc4b0a915e8e_27.task = .yes ∧
    e.recorded check_bc4b0a915e8e_27.office check_bc4b0a915e8e_27.task = .yes ∧ routeCheck check_bc4b0a915e8e_27.route e = .yes :=
  completed_iff check_bc4b0a915e8e_27 e
example : tests check_bc4b0a915e8e_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128670ced25d0
原文节选
第十六条（节选）　非机动车登记工本费标准由市价格主管部门规定。
指定主体实际经办的核对
-/
def check_01e10a361e8c_16 : Rule :=
  ⟨"非机动车登记工本费标准由", "市价格主管部门", "规定", .routine⟩
theorem rule_01e10a361e8c_16 (e : Evidence) :
    completed check_01e10a361e8c_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_01e10a361e8c_16.scope = .yes ∧
    e.identity check_01e10a361e8c_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_01e10a361e8c_16.office check_01e10a361e8c_16.task = .yes ∧
    e.recorded check_01e10a361e8c_16.office check_01e10a361e8c_16.task = .yes ∧ routeCheck check_01e10a361e8c_16.route e = .yes :=
  completed_iff check_01e10a361e8c_16 e
example : tests check_01e10a361e8c_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第四条（节选）　市邮政管理部门负责本市行政区域内邮政普遍服务和邮政市场监督管理工作，制定和实施本市邮政业发展专项规划，完善市场机制，保障邮政服务实施和通信安全、畅通。
指定主体实际经办的核对
-/
def check_579a902cfc87_4 : Rule :=
  ⟨"市邮政管理部门", "市邮政管理部门", "负责本市行政区域内邮政普遍服务和邮政市场监督管理工作，制定和实施本市邮政业发展专项规划，完善市场机制，保障邮政服务实施和通信安全、畅通", .routine⟩
theorem rule_579a902cfc87_4 (e : Evidence) :
    completed check_579a902cfc87_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_579a902cfc87_4.scope = .yes ∧
    e.identity check_579a902cfc87_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_579a902cfc87_4.office check_579a902cfc87_4.task = .yes ∧
    e.recorded check_579a902cfc87_4.office check_579a902cfc87_4.task = .yes ∧ routeCheck check_579a902cfc87_4.route e = .yes :=
  completed_iff check_579a902cfc87_4 e
example : tests check_579a902cfc87_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第三条（节选）　本市建立健全政府统筹、区域协作、行业监管、企业负责、社会共治相结合的铁路安全管理运行机制。
指定主体实际经办的核对
-/
def check_a86ce9b2de09_3 : Rule :=
  ⟨"本市建立健全政府统筹、区域协作、行业监管、企业", "本市建立健全政府统筹、区域协作、行业监管、企业", "负责、社会共治相结合的铁路安全管理运行机制", .routine⟩
theorem rule_a86ce9b2de09_3 (e : Evidence) :
    completed check_a86ce9b2de09_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_a86ce9b2de09_3.scope = .yes ∧
    e.identity check_a86ce9b2de09_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a86ce9b2de09_3.office check_a86ce9b2de09_3.task = .yes ∧
    e.recorded check_a86ce9b2de09_3.office check_a86ce9b2de09_3.task = .yes ∧ routeCheck check_a86ce9b2de09_3.route e = .yes :=
  completed_iff check_a86ce9b2de09_3 e
example : tests check_a86ce9b2de09_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第七条（节选）　市、区县（自治县）人力资源和社会保障行政部门、总工会和企业代表组织建立协调劳动关系的三方会议制度。
指定主体实际经办的核对
-/
def check_eb6d09f35f2d_7 : Rule :=
  ⟨"市、区县（自治县）人力资源和社会保障行政部门、总工会和企业代表组织", "市、区县（自治县）人力资源和社会保障行政部门、总工会和企业代表组织", "建立协调劳动关系的三方会议制度", .routine⟩
theorem rule_eb6d09f35f2d_7 (e : Evidence) :
    completed check_eb6d09f35f2d_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_eb6d09f35f2d_7.scope = .yes ∧
    e.identity check_eb6d09f35f2d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eb6d09f35f2d_7.office check_eb6d09f35f2d_7.task = .yes ∧
    e.recorded check_eb6d09f35f2d_7.office check_eb6d09f35f2d_7.task = .yes ∧ routeCheck check_eb6d09f35f2d_7.route e = .yes :=
  completed_iff check_eb6d09f35f2d_7 e
example : tests check_eb6d09f35f2d_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第七条（节选）　市专门教育指导委员会负责统筹协调全市专门学校建设、教学、管理等相关工作，指导区县（自治县）将专门学校建设纳入当地教育发展规划体系。
指定主体实际经办的核对
-/
def check_da9d7d22325c_7 : Rule :=
  ⟨"市专门教育指导委员会", "市专门教育指导委员会", "负责统筹协调全市专门学校建设、教学、管理等相关工作，指导区县（自治县）将专门学校建设纳入当地教育发展规划体系", .routine⟩
theorem rule_da9d7d22325c_7 (e : Evidence) :
    completed check_da9d7d22325c_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_da9d7d22325c_7.scope = .yes ∧
    e.identity check_da9d7d22325c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da9d7d22325c_7.office check_da9d7d22325c_7.task = .yes ∧
    e.recorded check_da9d7d22325c_7.office check_da9d7d22325c_7.task = .yes ∧ routeCheck check_da9d7d22325c_7.route e = .yes :=
  completed_iff check_da9d7d22325c_7 e
example : tests check_da9d7d22325c_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《重庆火锅产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9027e98647ce
原文节选
第七条（节选）　市、区县（自治县）人民政府及其有关部门根据本行政区域资源条件、产业基础等，科学规划、合理布局火锅产业有关生产基地、交易市场、特色消费区等，推动构建全产业链协同发展的现代火锅产业体系。
指定主体实际经办的核对
-/
def check_e17ec1af8ed5_7 : Rule :=
  ⟨"市、区县（自治县）人民政府及其有关部门", "市、区县（自治县）人民政府及其有关部门", "根据本行政区域资源条件、产业基础等，科学规划、合理布局火锅产业有关生产基地、交易市场、特色消费区等，推动构建全产业链协同发展的现代火锅产业体系", .routine⟩
theorem rule_e17ec1af8ed5_7 (e : Evidence) :
    completed check_e17ec1af8ed5_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_e17ec1af8ed5_7.scope = .yes ∧
    e.identity check_e17ec1af8ed5_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e17ec1af8ed5_7.office check_e17ec1af8ed5_7.task = .yes ∧
    e.recorded check_e17ec1af8ed5_7.office check_e17ec1af8ed5_7.task = .yes ∧ routeCheck check_e17ec1af8ed5_7.route e = .yes :=
  completed_iff check_e17ec1af8ed5_7 e
example : tests check_e17ec1af8ed5_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
