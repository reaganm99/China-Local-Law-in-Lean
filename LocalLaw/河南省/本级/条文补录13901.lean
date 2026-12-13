import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第五条（节选）　乡镇人民政府负责或者配合做好本行政区域内中小微企业发展促进的相关工作。
指定主体实际经办的核对
-/
def check_5c94361fb9ef_5 : Rule :=
  ⟨"乡镇人民政府", "乡镇人民政府", "负责或者配合做好本行政区域内中小微企业发展促进的相关工作", .routine⟩
theorem rule_5c94361fb9ef_5 (e : Evidence) :
    completed check_5c94361fb9ef_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_5c94361fb9ef_5.scope = .yes ∧
    e.identity check_5c94361fb9ef_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5c94361fb9ef_5.office check_5c94361fb9ef_5.task = .yes ∧
    e.recorded check_5c94361fb9ef_5.office check_5c94361fb9ef_5.task = .yes ∧ routeCheck check_5c94361fb9ef_5.route e = .yes :=
  completed_iff check_5c94361fb9ef_5 e
example : tests check_5c94361fb9ef_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第二十五条（节选）　机构编制部门对被评估单位的自评报告真实性进行核查，形成评估结果，并报机构编制委员会,作为事业单位机构编制动态调整的重要依据。
指定主体实际经办的核对
-/
def check_c5bf98457382_25 : Rule :=
  ⟨"机构", "机构", "编制部门对被评估单位的自评报告真实性进行核查，形成评估结果，并报机构编制委员会,作为事业单位机构编制动态调整的重要依据", .routine⟩
theorem rule_c5bf98457382_25 (e : Evidence) :
    completed check_c5bf98457382_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_c5bf98457382_25.scope = .yes ∧
    e.identity check_c5bf98457382_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c5bf98457382_25.office check_c5bf98457382_25.task = .yes ∧
    e.recorded check_c5bf98457382_25.office check_c5bf98457382_25.task = .yes ∧ routeCheck check_c5bf98457382_25.route e = .yes :=
  completed_iff check_c5bf98457382_25 e
example : tests check_c5bf98457382_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0eb47838b2
原文节选
第七条（节选）　省人大常委会代表工作机构会同各省辖市人大常委会及时了解代表活动情况，总结交流经验，使代表活动制度化、经常化。
指定主体共同办理的核对
-/
def check_8d91c0076f87_7 : Rule :=
  ⟨"省人大常委会代表工作机构", "省人大常委会代表工作机构", "会同各省辖市人大常委会及时了解代表活动情况，总结交流经验，使代表活动制度化、经常化", .coordination⟩
theorem rule_8d91c0076f87_7 (e : Evidence) :
    completed check_8d91c0076f87_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_8d91c0076f87_7.scope = .yes ∧
    e.identity check_8d91c0076f87_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8d91c0076f87_7.office check_8d91c0076f87_7.task = .yes ∧
    e.recorded check_8d91c0076f87_7.office check_8d91c0076f87_7.task = .yes ∧ routeCheck check_8d91c0076f87_7.route e = .yes :=
  completed_iff check_8d91c0076f87_7 e
example : tests check_8d91c0076f87_7 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第五条（节选）　省人大常委会审议议案和报告、决定问题，实行民主集中制原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_eeb93629a5ec_5 : Rule :=
  ⟨"省人大常委会", "省人大常委会", "审议议案和报告、决定问题，实行民主集中制原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_eeb93629a5ec_5 (e : Evidence) :
    completed check_eeb93629a5ec_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_eeb93629a5ec_5.scope = .yes ∧
    e.identity check_eeb93629a5ec_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eeb93629a5ec_5.office check_eeb93629a5ec_5.task = .yes ∧
    e.recorded check_eeb93629a5ec_5.office check_eeb93629a5ec_5.task = .yes ∧ routeCheck check_eeb93629a5ec_5.route e = .yes :=
  completed_iff check_eeb93629a5ec_5 e
example : tests check_eeb93629a5ec_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第七十三条（节选）　省人民代表大会选举产生的省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的省人民代表大会专门委员会组成人员，选举的本省出席全国人民代表大会代表，由主席团以省人民代表大会公告形式予以公布。
指定主体实际经办的核对
-/
def check_f58f26040028_73 : Rule :=
  ⟨"省人民代表大会选举产生的省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的省人民代表大会专门委员会组成人员，选举的本省出席全国人民代表大会代表，由", "主席团", "以省人民代表大会公告形式予以公布", .routine⟩
theorem rule_f58f26040028_73 (e : Evidence) :
    completed check_f58f26040028_73 e = true ↔ e.sameMatter = true ∧ e.conditions check_f58f26040028_73.scope = .yes ∧
    e.identity check_f58f26040028_73.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f58f26040028_73.office check_f58f26040028_73.task = .yes ∧
    e.recorded check_f58f26040028_73.office check_f58f26040028_73.task = .yes ∧ routeCheck check_f58f26040028_73.route e = .yes :=
  completed_iff check_f58f26040028_73 e
example : tests check_f58f26040028_73 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第三条（节选）　住房公积金由职工个人和所在单位按规定比例共同缴存。
指定主体实际经办的核对
-/
def check_df76a975640b_3 : Rule :=
  ⟨"住房公积金由", "职工个人和所在单位", "按规定比例共同缴存", .routine⟩
theorem rule_df76a975640b_3 (e : Evidence) :
    completed check_df76a975640b_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_df76a975640b_3.scope = .yes ∧
    e.identity check_df76a975640b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_df76a975640b_3.office check_df76a975640b_3.task = .yes ∧
    e.recorded check_df76a975640b_3.office check_df76a975640b_3.task = .yes ∧ routeCheck check_df76a975640b_3.route e = .yes :=
  completed_iff check_df76a975640b_3 e
example : tests check_df76a975640b_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第十条（节选）　理事会设立战略咨询委员会、学术委员会。
指定主体实际经办的核对
-/
def check_724feb0f9d73_10 : Rule :=
  ⟨"理事会", "理事会", "设立战略咨询委员会、学术委员会", .routine⟩
theorem rule_724feb0f9d73_10 (e : Evidence) :
    completed check_724feb0f9d73_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_724feb0f9d73_10.scope = .yes ∧
    e.identity check_724feb0f9d73_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_724feb0f9d73_10.office check_724feb0f9d73_10.task = .yes ∧
    e.recorded check_724feb0f9d73_10.office check_724feb0f9d73_10.task = .yes ∧ routeCheck check_724feb0f9d73_10.route e = .yes :=
  completed_iff check_724feb0f9d73_10 e
example : tests check_724feb0f9d73_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第二十三条（节选）　人民政府所属工作部门、派出机关等属于人大常委会监督对象的国家机关以及法律、法规授权的组织制定的规范性文件，接受同级或者上级人大常委会审查。
指定主体实际经办的核对
-/
def check_d76a9909748f_23 : Rule :=
  ⟨"人民政府所属工作部门、派出机关等属于人大常委会", "人民政府所属工作部门、派出机关等属于人大常委会", "监督对象的国家机关以及法律、法规授权的组织制定的规范性文件，接受同级或者上级人大常委会审查", .routine⟩
theorem rule_d76a9909748f_23 (e : Evidence) :
    completed check_d76a9909748f_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_d76a9909748f_23.scope = .yes ∧
    e.identity check_d76a9909748f_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d76a9909748f_23.office check_d76a9909748f_23.task = .yes ∧
    e.recorded check_d76a9909748f_23.office check_d76a9909748f_23.task = .yes ∧ routeCheck check_d76a9909748f_23.route e = .yes :=
  completed_iff check_d76a9909748f_23 e
example : tests check_d76a9909748f_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第三十一条（节选）　历史遗存无法查明责任主体的固体废物，由所在地县级人民政府负责鉴别和依法处置。
指定主体实际经办的核对
-/
def check_044d9136fc0b_31 : Rule :=
  ⟨"历史遗存无法查明责任主体的固体废物，由", "所在地县级人民政府", "负责鉴别和依法处置", .routine⟩
theorem rule_044d9136fc0b_31 (e : Evidence) :
    completed check_044d9136fc0b_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_044d9136fc0b_31.scope = .yes ∧
    e.identity check_044d9136fc0b_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_044d9136fc0b_31.office check_044d9136fc0b_31.task = .yes ∧
    e.recorded check_044d9136fc0b_31.office check_044d9136fc0b_31.task = .yes ∧ routeCheck check_044d9136fc0b_31.route e = .yes :=
  completed_iff check_044d9136fc0b_31 e
example : tests check_044d9136fc0b_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第八十七条（节选）　省人民代表大会及其常务委员会制定的地方性法规效力高于省人民政府制定的规章。
指定主体实际经办的核对
-/
def check_8f72b9c1c125_87 : Rule :=
  ⟨"省人民代表大会及其常务委员会", "省人民代表大会及其常务委员会", "制定的地方性法规效力高于省人民政府制定的规章", .routine⟩
theorem rule_8f72b9c1c125_87 (e : Evidence) :
    completed check_8f72b9c1c125_87 e = true ↔ e.sameMatter = true ∧ e.conditions check_8f72b9c1c125_87.scope = .yes ∧
    e.identity check_8f72b9c1c125_87.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8f72b9c1c125_87.office check_8f72b9c1c125_87.task = .yes ∧
    e.recorded check_8f72b9c1c125_87.office check_8f72b9c1c125_87.task = .yes ∧ routeCheck check_8f72b9c1c125_87.route e = .yes :=
  completed_iff check_8f72b9c1c125_87 e
example : tests check_8f72b9c1c125_87 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第十二条（节选）　省、设区的市人民政府根据大气环境质量标准、国土空间规划和经济技术条件，合理确定本行政区域重点产业发展布局、结构和规模，制定并完善环境空气功能区划。
指定主体实际经办的核对
-/
def check_770015c23e98_12 : Rule :=
  ⟨"省、设区的市人民政府", "省、设区的市人民政府", "根据大气环境质量标准、国土空间规划和经济技术条件，合理确定本行政区域重点产业发展布局、结构和规模，制定并完善环境空气功能区划", .routine⟩
theorem rule_770015c23e98_12 (e : Evidence) :
    completed check_770015c23e98_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_770015c23e98_12.scope = .yes ∧
    e.identity check_770015c23e98_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_770015c23e98_12.office check_770015c23e98_12.task = .yes ∧
    e.recorded check_770015c23e98_12.office check_770015c23e98_12.task = .yes ∧ routeCheck check_770015c23e98_12.route e = .yes :=
  completed_iff check_770015c23e98_12 e
example : tests check_770015c23e98_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第十二条（节选）　具体办法由省人民政府制定。
指定主体实际经办的核对
-/
def check_b94ffa642ef2_12 : Rule :=
  ⟨"具体办法由", "省人民政府", "制定", .routine⟩
theorem rule_b94ffa642ef2_12 (e : Evidence) :
    completed check_b94ffa642ef2_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_b94ffa642ef2_12.scope = .yes ∧
    e.identity check_b94ffa642ef2_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b94ffa642ef2_12.office check_b94ffa642ef2_12.task = .yes ∧
    e.recorded check_b94ffa642ef2_12.office check_b94ffa642ef2_12.task = .yes ∧ routeCheck check_b94ffa642ef2_12.route e = .yes :=
  completed_iff check_b94ffa642ef2_12 e
example : tests check_b94ffa642ef2_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第五条（节选）　本省各级人民代表大会常务委员会在本行政区域内保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行，维护国家法治统一、尊严、权威。
指定主体实际经办的核对
-/
def check_139da42093eb_5 : Rule :=
  ⟨"本省各级人民代表大会常务委员会", "本省各级人民代表大会常务委员会", "在本行政区域内保证宪法、法律、行政法规和上级人民代表大会及其常务委员会决议的遵守和执行，维护国家法治统一、尊严、权威", .routine⟩
theorem rule_139da42093eb_5 (e : Evidence) :
    completed check_139da42093eb_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_139da42093eb_5.scope = .yes ∧
    e.identity check_139da42093eb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_139da42093eb_5.office check_139da42093eb_5.task = .yes ∧
    e.recorded check_139da42093eb_5.office check_139da42093eb_5.task = .yes ∧ routeCheck check_139da42093eb_5.route e = .yes :=
  completed_iff check_139da42093eb_5 e
example : tests check_139da42093eb_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第八条（节选）　本省各级人民代表大会常务委员会按照民主集中制的原则，集体行使监督职权。
指定主体实际经办的核对
-/
def check_139da42093eb_8 : Rule :=
  ⟨"本省各级人民代表大会常务委员会", "本省各级人民代表大会常务委员会", "按照民主集中制的原则，集体行使监督职权", .routine⟩
theorem rule_139da42093eb_8 (e : Evidence) :
    completed check_139da42093eb_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_139da42093eb_8.scope = .yes ∧
    e.identity check_139da42093eb_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_139da42093eb_8.office check_139da42093eb_8.task = .yes ∧
    e.recorded check_139da42093eb_8.office check_139da42093eb_8.task = .yes ∧ routeCheck check_139da42093eb_8.route e = .yes :=
  completed_iff check_139da42093eb_8 e
example : tests check_139da42093eb_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第六条（节选）　不设区的市、市辖区的人民政府和街道办事处对居民委员会的工作给予指导、支持和帮助。
指定主体实际经办的核对
-/
def check_d2dd28b37cc8_6 : Rule :=
  ⟨"不设区的市、市辖区的人民政府和街道办事处", "不设区的市、市辖区的人民政府和街道办事处", "对居民委员会的工作给予指导、支持和帮助", .routine⟩
theorem rule_d2dd28b37cc8_6 (e : Evidence) :
    completed check_d2dd28b37cc8_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_d2dd28b37cc8_6.scope = .yes ∧
    e.identity check_d2dd28b37cc8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d2dd28b37cc8_6.office check_d2dd28b37cc8_6.task = .yes ∧
    e.recorded check_d2dd28b37cc8_6.office check_d2dd28b37cc8_6.task = .yes ∧ routeCheck check_d2dd28b37cc8_6.route e = .yes :=
  completed_iff check_d2dd28b37cc8_6 e
example : tests check_d2dd28b37cc8_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第十八条（节选）　有关部门对残疾人专用的辅助用具和特殊用品的生产、供应、服务依法减免税。
指定主体实际经办的核对
-/
def check_69a281abd2c7_18 : Rule :=
  ⟨"有关部门", "有关部门", "对残疾人专用的辅助用具和特殊用品的生产、供应、服务依法减免税", .routine⟩
theorem rule_69a281abd2c7_18 (e : Evidence) :
    completed check_69a281abd2c7_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_69a281abd2c7_18.scope = .yes ∧
    e.identity check_69a281abd2c7_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_69a281abd2c7_18.office check_69a281abd2c7_18.task = .yes ∧
    e.recorded check_69a281abd2c7_18.office check_69a281abd2c7_18.task = .yes ∧ routeCheck check_69a281abd2c7_18.route e = .yes :=
  completed_iff check_69a281abd2c7_18 e
example : tests check_69a281abd2c7_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第十条（节选）　具体登记管理办法由省人民政府另行规定。
指定主体实际经办的核对
-/
def check_58f859f8a158_10 : Rule :=
  ⟨"具体登记管理办法由", "省人民政府", "另行规定", .routine⟩
theorem rule_58f859f8a158_10 (e : Evidence) :
    completed check_58f859f8a158_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_58f859f8a158_10.scope = .yes ∧
    e.identity check_58f859f8a158_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_58f859f8a158_10.office check_58f859f8a158_10.task = .yes ∧
    e.recorded check_58f859f8a158_10.office check_58f859f8a158_10.task = .yes ∧ routeCheck check_58f859f8a158_10.route e = .yes :=
  completed_iff check_58f859f8a158_10 e
example : tests check_58f859f8a158_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第三十六条（节选）　各级工会建立经费审查委员会。
指定主体实际经办的核对
-/
def check_7ed7c9915be5_36 : Rule :=
  ⟨"各级工会", "各级工会", "建立经费审查委员会", .routine⟩
theorem rule_7ed7c9915be5_36 (e : Evidence) :
    completed check_7ed7c9915be5_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_7ed7c9915be5_36.scope = .yes ∧
    e.identity check_7ed7c9915be5_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7ed7c9915be5_36.office check_7ed7c9915be5_36.task = .yes ∧
    e.recorded check_7ed7c9915be5_36.office check_7ed7c9915be5_36.task = .yes ∧ routeCheck check_7ed7c9915be5_36.route e = .yes :=
  completed_iff check_7ed7c9915be5_36 e
example : tests check_7ed7c9915be5_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第五十三条（节选）　抢险救灾及其他临时性建设工程和个人自建自用的低层建筑，不适用本条例，具体范围由省人民政府规定。
指定主体实际经办的核对
-/
def check_904001405ac8_53 : Rule :=
  ⟨"抢险救灾及其他临时性建设工程和个人自建自用的低层建筑，不适用本条例，具体范围由", "省人民政府", "规定", .routine⟩
theorem rule_904001405ac8_53 (e : Evidence) :
    completed check_904001405ac8_53 e = true ↔ e.sameMatter = true ∧ e.conditions check_904001405ac8_53.scope = .yes ∧
    e.identity check_904001405ac8_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_904001405ac8_53.office check_904001405ac8_53.task = .yes ∧
    e.recorded check_904001405ac8_53.office check_904001405ac8_53.task = .yes ∧ routeCheck check_904001405ac8_53.route e = .yes :=
  completed_iff check_904001405ac8_53 e
example : tests check_904001405ac8_53 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第八条（节选）　开封市文物行政部门主管开封城墙的保护管理工作。
指定主体实际经办的核对
-/
def check_56719b7be624_8 : Rule :=
  ⟨"开封市文物行政部门", "开封市文物行政部门", "主管开封城墙的保护管理工作", .routine⟩
theorem rule_56719b7be624_8 (e : Evidence) :
    completed check_56719b7be624_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_56719b7be624_8.scope = .yes ∧
    e.identity check_56719b7be624_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_56719b7be624_8.office check_56719b7be624_8.task = .yes ∧
    e.recorded check_56719b7be624_8.office check_56719b7be624_8.task = .yes ∧ routeCheck check_56719b7be624_8.route e = .yes :=
  completed_iff check_56719b7be624_8 e
example : tests check_56719b7be624_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第三十六条（节选）　退回人员返回原征集地后，由原征集地人民政府按照有关规定纳入社会保障体系，享受相应待遇。
指定主体实际经办的核对
-/
def check_84b20201eed3_36 : Rule :=
  ⟨"退回人员返回原征集地后，由", "原征集地人民政府", "按照有关规定纳入社会保障体系，享受相应待遇", .routine⟩
theorem rule_84b20201eed3_36 (e : Evidence) :
    completed check_84b20201eed3_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_84b20201eed3_36.scope = .yes ∧
    e.identity check_84b20201eed3_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_84b20201eed3_36.office check_84b20201eed3_36.task = .yes ∧
    e.recorded check_84b20201eed3_36.office check_84b20201eed3_36.task = .yes ∧ routeCheck check_84b20201eed3_36.route e = .yes :=
  completed_iff check_84b20201eed3_36 e
example : tests check_84b20201eed3_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第四十四条（节选）　具体奖励办法由设区的市人民政府确定。
指定主体实际经办的核对
-/
def check_84b20201eed3_44 : Rule :=
  ⟨"具体奖励办法由", "设区的市人民政府", "确定", .routine⟩
theorem rule_84b20201eed3_44 (e : Evidence) :
    completed check_84b20201eed3_44 e = true ↔ e.sameMatter = true ∧ e.conditions check_84b20201eed3_44.scope = .yes ∧
    e.identity check_84b20201eed3_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_84b20201eed3_44.office check_84b20201eed3_44.task = .yes ∧
    e.recorded check_84b20201eed3_44.office check_84b20201eed3_44.task = .yes ∧ routeCheck check_84b20201eed3_44.route e = .yes :=
  completed_iff check_84b20201eed3_44 e
example : tests check_84b20201eed3_44 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第七条（节选）　（三）外来成建制的务工单位、外地派驻的办事机构，应编制实有暂住人口名册，由单位负责办理。
指定主体实际经办的核对
-/
def check_97a24fc89460_7 : Rule :=
  ⟨"（三）外来成建制的务工单位、外地派驻的办事机构，应编制实有暂住人口名册，由", "单位", "负责办理", .routine⟩
theorem rule_97a24fc89460_7 (e : Evidence) :
    completed check_97a24fc89460_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_97a24fc89460_7.scope = .yes ∧
    e.identity check_97a24fc89460_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_97a24fc89460_7.office check_97a24fc89460_7.task = .yes ∧
    e.recorded check_97a24fc89460_7.office check_97a24fc89460_7.task = .yes ∧ routeCheck check_97a24fc89460_7.route e = .yes :=
  completed_iff check_97a24fc89460_7 e
example : tests check_97a24fc89460_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第十八条（节选）　法律援助机构之间因受理发生争议时，由其共同的上一级司法行政部门指定受理。
指定主体实际经办的核对
-/
def check_72ee10df47e5_18 : Rule :=
  ⟨"法律援助机构之间因受理发生争议时，由", "其共同的上一级司法行政部门", "指定受理", .routine⟩
theorem rule_72ee10df47e5_18 (e : Evidence) :
    completed check_72ee10df47e5_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_72ee10df47e5_18.scope = .yes ∧
    e.identity check_72ee10df47e5_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_72ee10df47e5_18.office check_72ee10df47e5_18.task = .yes ∧
    e.recorded check_72ee10df47e5_18.office check_72ee10df47e5_18.task = .yes ∧ routeCheck check_72ee10df47e5_18.route e = .yes :=
  completed_iff check_72ee10df47e5_18 e
example : tests check_72ee10df47e5_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第二十九条（节选）　价格认定机构依法作出的价格认定结论是监察机关、司法机关、行政执法机关办理案件的依据。
指定主体实际经办的核对
-/
def check_7a7a9e3bc31f_29 : Rule :=
  ⟨"价格认定机构", "价格认定机构", "依法作出的价格认定结论是监察机关、司法机关、行政执法机关办理案件的依据", .routine⟩
theorem rule_7a7a9e3bc31f_29 (e : Evidence) :
    completed check_7a7a9e3bc31f_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_7a7a9e3bc31f_29.scope = .yes ∧
    e.identity check_7a7a9e3bc31f_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7a7a9e3bc31f_29.office check_7a7a9e3bc31f_29.task = .yes ∧
    e.recorded check_7a7a9e3bc31f_29.office check_7a7a9e3bc31f_29.task = .yes ∧ routeCheck check_7a7a9e3bc31f_29.route e = .yes :=
  completed_iff check_7a7a9e3bc31f_29 e
example : tests check_7a7a9e3bc31f_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第二十八条（节选）　煤矿企业工会依法组织职工参加企业安全生产工作的民主管理和民主监督，维护职工的合法权益。
指定主体实际经办的核对
-/
def check_8ea8d7d183af_28 : Rule :=
  ⟨"煤矿企业工会", "煤矿企业工会", "依法组织职工参加企业安全生产工作的民主管理和民主监督，维护职工的合法权益", .routine⟩
theorem rule_8ea8d7d183af_28 (e : Evidence) :
    completed check_8ea8d7d183af_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_8ea8d7d183af_28.scope = .yes ∧
    e.identity check_8ea8d7d183af_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8ea8d7d183af_28.office check_8ea8d7d183af_28.task = .yes ∧
    e.recorded check_8ea8d7d183af_28.office check_8ea8d7d183af_28.task = .yes ∧ routeCheck check_8ea8d7d183af_28.route e = .yes :=
  completed_iff check_8ea8d7d183af_28 e
example : tests check_8ea8d7d183af_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第二十一条（节选）　县以上爱国卫生运动委员会设爱国卫生监督员，爱国卫生监督员由同级人民政府聘任。
指定主体实际经办的核对
-/
def check_7c426a115fcb_21 : Rule :=
  ⟨"县以上爱国卫生运动委员会设爱国卫生监督员，爱国卫生监督员由", "同级人民政府", "聘任", .routine⟩
theorem rule_7c426a115fcb_21 (e : Evidence) :
    completed check_7c426a115fcb_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_7c426a115fcb_21.scope = .yes ∧
    e.identity check_7c426a115fcb_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7c426a115fcb_21.office check_7c426a115fcb_21.task = .yes ∧
    e.recorded check_7c426a115fcb_21.office check_7c426a115fcb_21.task = .yes ∧ routeCheck check_7c426a115fcb_21.route e = .yes :=
  completed_iff check_7c426a115fcb_21 e
example : tests check_7c426a115fcb_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第二十六条（节选）　省电信管理机构依法对本行政区域内互联网协议地址（IP地址）备案活动实施监督管理。
指定主体实际经办的核对
-/
def check_c2668f00ea28_26 : Rule :=
  ⟨"省电信管理机构", "省电信管理机构", "依法对本行政区域内互联网协议地址（IP地址）备案活动实施监督管理", .routine⟩
theorem rule_c2668f00ea28_26 (e : Evidence) :
    completed check_c2668f00ea28_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_c2668f00ea28_26.scope = .yes ∧
    e.identity check_c2668f00ea28_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c2668f00ea28_26.office check_c2668f00ea28_26.task = .yes ∧
    e.recorded check_c2668f00ea28_26.office check_c2668f00ea28_26.task = .yes ∧ routeCheck check_c2668f00ea28_26.route e = .yes :=
  completed_iff check_c2668f00ea28_26 e
example : tests check_c2668f00ea28_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第十六条（节选）　法人和非法人组织社会信用信息的归集以统一社会信用代码作为关联匹配的唯一标识。
指定主体实际经办的核对
-/
def check_d26d6050f7b1_16 : Rule :=
  ⟨"法人和非法人", "法人和非法人", "组织社会信用信息的归集以统一社会信用代码作为关联匹配的唯一标识", .routine⟩
theorem rule_d26d6050f7b1_16 (e : Evidence) :
    completed check_d26d6050f7b1_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_d26d6050f7b1_16.scope = .yes ∧
    e.identity check_d26d6050f7b1_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d26d6050f7b1_16.office check_d26d6050f7b1_16.task = .yes ∧
    e.recorded check_d26d6050f7b1_16.office check_d26d6050f7b1_16.task = .yes ∧ routeCheck check_d26d6050f7b1_16.route e = .yes :=
  completed_iff check_d26d6050f7b1_16 e
example : tests check_d26d6050f7b1_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第六条（节选）　社会治理综合协调机构承担社会治理的牵头协调、指导推进、督办落实工作。
指定主体实际经办的核对
-/
def check_414b8e932f98_6 : Rule :=
  ⟨"社会治理综合协调机构", "社会治理综合协调机构", "承担社会治理的牵头协调、指导推进、督办落实工作", .routine⟩
theorem rule_414b8e932f98_6 (e : Evidence) :
    completed check_414b8e932f98_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_414b8e932f98_6.scope = .yes ∧
    e.identity check_414b8e932f98_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_414b8e932f98_6.office check_414b8e932f98_6.task = .yes ∧
    e.recorded check_414b8e932f98_6.office check_414b8e932f98_6.task = .yes ∧ routeCheck check_414b8e932f98_6.route e = .yes :=
  completed_iff check_414b8e932f98_6 e
example : tests check_414b8e932f98_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第十五条（节选）　经整顿仍不改正的，由工商行政管理部门依法吊销营业执照。
指定主体实际经办的核对
-/
def check_0c0869e07a9b_15 : Rule :=
  ⟨"经整顿仍不改正的，由", "工商行政管理部门", "依法吊销营业执照", .routine⟩
theorem rule_0c0869e07a9b_15 (e : Evidence) :
    completed check_0c0869e07a9b_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_0c0869e07a9b_15.scope = .yes ∧
    e.identity check_0c0869e07a9b_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0c0869e07a9b_15.office check_0c0869e07a9b_15.task = .yes ∧
    e.recorded check_0c0869e07a9b_15.office check_0c0869e07a9b_15.task = .yes ∧ routeCheck check_0c0869e07a9b_15.route e = .yes :=
  completed_iff check_0c0869e07a9b_15 e
example : tests check_0c0869e07a9b_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第二十七条（节选）　各级人民政府、科学技术协会和有关单位对在科普工作中做出重要贡献的组织和个人，予以表彰和奖励。
指定主体实际经办的核对
-/
def check_0f80bf35f19a_27 : Rule :=
  ⟨"各级人民政府、科学技术协会和有关单位", "各级人民政府、科学技术协会和有关单位", "对在科普工作中做出重要贡献的组织和个人，予以表彰和奖励", .routine⟩
theorem rule_0f80bf35f19a_27 (e : Evidence) :
    completed check_0f80bf35f19a_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_0f80bf35f19a_27.scope = .yes ∧
    e.identity check_0f80bf35f19a_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0f80bf35f19a_27.office check_0f80bf35f19a_27.task = .yes ∧
    e.recorded check_0f80bf35f19a_27.office check_0f80bf35f19a_27.task = .yes ∧ routeCheck check_0f80bf35f19a_27.route e = .yes :=
  completed_iff check_0f80bf35f19a_27 e
example : tests check_0f80bf35f19a_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第二十三条（节选）　省、省辖市科学技术行政部门会同国有资产管理部门，组织开展对高新技术及相关无形资产的评估。
指定主体共同办理的核对
-/
def check_5f8c0b41b568_23 : Rule :=
  ⟨"省、省辖市科学技术行政部门", "省、省辖市科学技术行政部门", "会同国有资产管理部门，组织开展对高新技术及相关无形资产的评估", .coordination⟩
theorem rule_5f8c0b41b568_23 (e : Evidence) :
    completed check_5f8c0b41b568_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_5f8c0b41b568_23.scope = .yes ∧
    e.identity check_5f8c0b41b568_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5f8c0b41b568_23.office check_5f8c0b41b568_23.task = .yes ∧
    e.recorded check_5f8c0b41b568_23.office check_5f8c0b41b568_23.task = .yes ∧ routeCheck check_5f8c0b41b568_23.route e = .yes :=
  completed_iff check_5f8c0b41b568_23 e
example : tests check_5f8c0b41b568_23 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第六条（节选）　省人民政府及其有关部门根据自主创新示范区发展需要，按照规定向自主创新示范区下放项目审批、商事登记、环境影响评价等经济和社会管理权限。
指定主体实际经办的核对
-/
def check_031ee4911312_6 : Rule :=
  ⟨"省人民政府及其有关部门", "省人民政府及其有关部门", "根据自主创新示范区发展需要，按照规定向自主创新示范区下放项目审批、商事登记、环境影响评价等经济和社会管理权限", .routine⟩
theorem rule_031ee4911312_6 (e : Evidence) :
    completed check_031ee4911312_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_031ee4911312_6.scope = .yes ∧
    e.identity check_031ee4911312_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_031ee4911312_6.office check_031ee4911312_6.task = .yes ∧
    e.recorded check_031ee4911312_6.office check_031ee4911312_6.task = .yes ∧ routeCheck check_031ee4911312_6.route e = .yes :=
  completed_iff check_031ee4911312_6 e
example : tests check_031ee4911312_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第七条（节选）　自主创新示范区享受一级财政管理权限。
指定主体实际经办的核对
-/
def check_031ee4911312_7 : Rule :=
  ⟨"自主创新示范区享受一级财政", "自主创新示范区享受一级财政", "管理权限", .routine⟩
theorem rule_031ee4911312_7 (e : Evidence) :
    completed check_031ee4911312_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_031ee4911312_7.scope = .yes ∧
    e.identity check_031ee4911312_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_031ee4911312_7.office check_031ee4911312_7.task = .yes ∧
    e.recorded check_031ee4911312_7.office check_031ee4911312_7.task = .yes ∧ routeCheck check_031ee4911312_7.route e = .yes :=
  completed_iff check_031ee4911312_7 e
example : tests check_031ee4911312_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
