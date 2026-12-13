import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第十条（节选）　直属机构的设立和管理办法由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_d28d182bb973_10 : Rule :=
  ⟨"直属机构的设立和管理办法由", "自治区人民政府", "制定", .routine⟩
theorem rule_d28d182bb973_10 (e : Evidence) :
    completed check_d28d182bb973_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_d28d182bb973_10.scope = .yes ∧
    e.identity check_d28d182bb973_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d28d182bb973_10.office check_d28d182bb973_10.task = .yes ∧
    e.recorded check_d28d182bb973_10.office check_d28d182bb973_10.task = .yes ∧ routeCheck check_d28d182bb973_10.route e = .yes :=
  completed_iff check_d28d182bb973_10 e
example : tests check_d28d182bb973_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第十二条（节选）　园区管委会主任、副主任由自治区人民政府任免。
指定主体实际经办的核对
-/
def check_d28d182bb973_12 : Rule :=
  ⟨"园区管委会主任、副主任由", "自治区人民政府", "任免", .routine⟩
theorem rule_d28d182bb973_12 (e : Evidence) :
    completed check_d28d182bb973_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_d28d182bb973_12.scope = .yes ∧
    e.identity check_d28d182bb973_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d28d182bb973_12.office check_d28d182bb973_12.task = .yes ∧
    e.recorded check_d28d182bb973_12.office check_d28d182bb973_12.task = .yes ∧ routeCheck check_d28d182bb973_12.route e = .yes :=
  completed_iff check_d28d182bb973_12 e
example : tests check_d28d182bb973_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第二十条（节选）　鼓励自治区有关部门在产业园区派驻机构和人员，建立审批快捷通道，提高审批效率。
指定主体实际经办的核对
-/
def check_d28d182bb973_20 : Rule :=
  ⟨"鼓励自治区有关部门", "鼓励自治区有关部门", "在产业园区派驻机构和人员，建立审批快捷通道，提高审批效率", .routine⟩
theorem rule_d28d182bb973_20 (e : Evidence) :
    completed check_d28d182bb973_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_d28d182bb973_20.scope = .yes ∧
    e.identity check_d28d182bb973_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d28d182bb973_20.office check_d28d182bb973_20.task = .yes ∧
    e.recorded check_d28d182bb973_20.office check_d28d182bb973_20.task = .yes ∧ routeCheck check_d28d182bb973_20.route e = .yes :=
  completed_iff check_d28d182bb973_20 e
example : tests check_d28d182bb973_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第三十条（节选）　鼓励马来西亚及其他东盟国家科研组织、科技服务机构在产业园区设立分支机构，参与国家和地方科技计划。
指定主体实际经办的核对
-/
def check_d28d182bb973_30 : Rule :=
  ⟨"鼓励马来西亚及其他东盟国家科研组织、科技服务机构", "鼓励马来西亚及其他东盟国家科研组织、科技服务机构", "在产业园区设立分支机构，参与国家和地方科技计划", .routine⟩
theorem rule_d28d182bb973_30 (e : Evidence) :
    completed check_d28d182bb973_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_d28d182bb973_30.scope = .yes ∧
    e.identity check_d28d182bb973_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d28d182bb973_30.office check_d28d182bb973_30.task = .yes ∧
    e.recorded check_d28d182bb973_30.office check_d28d182bb973_30.task = .yes ∧ routeCheck check_d28d182bb973_30.route e = .yes :=
  completed_iff check_d28d182bb973_30 e
example : tests check_d28d182bb973_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第五十三条（节选）　鼓励依法设立的仲裁机构在产业园区设立办事机构，为产业园区的企业提供独立、公正、专业、高效的仲裁服务。
指定主体实际经办的核对
-/
def check_d28d182bb973_53 : Rule :=
  ⟨"鼓励依法设立的仲裁机构", "鼓励依法设立的仲裁机构", "在产业园区设立办事机构，为产业园区的企业提供独立、公正、专业、高效的仲裁服务", .routine⟩
theorem rule_d28d182bb973_53 (e : Evidence) :
    completed check_d28d182bb973_53 e = true ↔ e.sameMatter = true ∧ e.conditions check_d28d182bb973_53.scope = .yes ∧
    e.identity check_d28d182bb973_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d28d182bb973_53.office check_d28d182bb973_53.task = .yes ∧
    e.recorded check_d28d182bb973_53.office check_d28d182bb973_53.task = .yes ∧ routeCheck check_d28d182bb973_53.route e = .yes :=
  completed_iff check_d28d182bb973_53 e
example : tests check_d28d182bb973_53 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第十条（节选）　自治区人民政府建立专利资助和奖励制度。
指定主体实际经办的核对
-/
def check_eff5ff5e8164_10 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "建立专利资助和奖励制度", .routine⟩
theorem rule_eff5ff5e8164_10 (e : Evidence) :
    completed check_eff5ff5e8164_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_eff5ff5e8164_10.scope = .yes ∧
    e.identity check_eff5ff5e8164_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eff5ff5e8164_10.office check_eff5ff5e8164_10.task = .yes ∧
    e.recorded check_eff5ff5e8164_10.office check_eff5ff5e8164_10.task = .yes ∧ routeCheck check_eff5ff5e8164_10.route e = .yes :=
  completed_iff check_eff5ff5e8164_10 e
example : tests check_eff5ff5e8164_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第十五条（节选）　鼓励金融机构根据中小企业纳税、社保、公用事业缴费等信用信息给予信贷支持。
指定主体实际经办的核对
-/
def check_1d5c2d7c2c8b_15 : Rule :=
  ⟨"鼓励金融机构", "鼓励金融机构", "根据中小企业纳税、社保、公用事业缴费等信用信息给予信贷支持", .routine⟩
theorem rule_1d5c2d7c2c8b_15 (e : Evidence) :
    completed check_1d5c2d7c2c8b_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_1d5c2d7c2c8b_15.scope = .yes ∧
    e.identity check_1d5c2d7c2c8b_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1d5c2d7c2c8b_15.office check_1d5c2d7c2c8b_15.task = .yes ∧
    e.recorded check_1d5c2d7c2c8b_15.office check_1d5c2d7c2c8b_15.task = .yes ∧ routeCheck check_1d5c2d7c2c8b_15.route e = .yes :=
  completed_iff check_1d5c2d7c2c8b_15 e
example : tests check_1d5c2d7c2c8b_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第十七条（节选）　支持金融机构向县域和乡镇等中小企业金融服务薄弱地区延伸网点和业务，为中小企业提供普惠性的金融产品和服务，加强对科技型中小企业的金融支持。
指定主体实际经办的核对
-/
def check_1d5c2d7c2c8b_17 : Rule :=
  ⟨"支持金融机构", "支持金融机构", "向县域和乡镇等中小企业金融服务薄弱地区延伸网点和业务，为中小企业提供普惠性的金融产品和服务，加强对科技型中小企业的金融支持", .routine⟩
theorem rule_1d5c2d7c2c8b_17 (e : Evidence) :
    completed check_1d5c2d7c2c8b_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_1d5c2d7c2c8b_17.scope = .yes ∧
    e.identity check_1d5c2d7c2c8b_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1d5c2d7c2c8b_17.office check_1d5c2d7c2c8b_17.task = .yes ∧
    e.recorded check_1d5c2d7c2c8b_17.office check_1d5c2d7c2c8b_17.task = .yes ∧ routeCheck check_1d5c2d7c2c8b_17.route e = .yes :=
  completed_iff check_1d5c2d7c2c8b_17 e
example : tests check_1d5c2d7c2c8b_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301910be0e5067621
原文节选
第二十二条（节选）　支持保险机构开展中小企业贷款保证保险和信用保险业务，开发适应中小企业特点和需求的保险产品，提高贷款保证保险和信用保险的覆盖率。
指定主体实际经办的核对
-/
def check_1d5c2d7c2c8b_22 : Rule :=
  ⟨"支持保险机构", "支持保险机构", "开展中小企业贷款保证保险和信用保险业务，开发适应中小企业特点和需求的保险产品，提高贷款保证保险和信用保险的覆盖率", .routine⟩
theorem rule_1d5c2d7c2c8b_22 (e : Evidence) :
    completed check_1d5c2d7c2c8b_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_1d5c2d7c2c8b_22.scope = .yes ∧
    e.identity check_1d5c2d7c2c8b_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1d5c2d7c2c8b_22.office check_1d5c2d7c2c8b_22.task = .yes ∧
    e.recorded check_1d5c2d7c2c8b_22.office check_1d5c2d7c2c8b_22.task = .yes ∧ routeCheck check_1d5c2d7c2c8b_22.route e = .yes :=
  completed_iff check_1d5c2d7c2c8b_22 e
example : tests check_1d5c2d7c2c8b_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第十一条（节选）　会议召开的日期由乡、民族乡、镇人民代表大会主席团决定，并予以公布。
指定主体作出决定的核对
-/
def check_d4a1151fe19d_11 : Rule :=
  ⟨"会议召开的日期由", "乡、民族乡、镇人民代表大会主席团", "决定，并予以公布", .decision⟩
theorem rule_d4a1151fe19d_11 (e : Evidence) :
    completed check_d4a1151fe19d_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4a1151fe19d_11.scope = .yes ∧
    e.identity check_d4a1151fe19d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4a1151fe19d_11.office check_d4a1151fe19d_11.task = .yes ∧
    e.recorded check_d4a1151fe19d_11.office check_d4a1151fe19d_11.task = .yes ∧ routeCheck check_d4a1151fe19d_11.route e = .yes :=
  completed_iff check_d4a1151fe19d_11 e
example : tests check_d4a1151fe19d_11 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第十六条（节选）　乡、民族乡、镇人民代表大会会议由预备会议选举产生的主席团主持。
指定主体实际经办的核对
-/
def check_d4a1151fe19d_16 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会会议由", "预备会议选举产生的主席团", "主持", .routine⟩
theorem rule_d4a1151fe19d_16 (e : Evidence) :
    completed check_d4a1151fe19d_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4a1151fe19d_16.scope = .yes ∧
    e.identity check_d4a1151fe19d_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4a1151fe19d_16.office check_d4a1151fe19d_16.task = .yes ∧
    e.recorded check_d4a1151fe19d_16.office check_d4a1151fe19d_16.task = .yes ∧ routeCheck check_d4a1151fe19d_16.route e = .yes :=
  completed_iff check_d4a1151fe19d_16 e
example : tests check_d4a1151fe19d_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第二十二条（节选）　选举办法由本级人民代表大会决定。
指定主体作出决定的核对
-/
def check_d4a1151fe19d_22 : Rule :=
  ⟨"选举办法由", "本级人民代表大会", "决定", .decision⟩
theorem rule_d4a1151fe19d_22 (e : Evidence) :
    completed check_d4a1151fe19d_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4a1151fe19d_22.scope = .yes ∧
    e.identity check_d4a1151fe19d_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4a1151fe19d_22.office check_d4a1151fe19d_22.task = .yes ∧
    e.recorded check_d4a1151fe19d_22.office check_d4a1151fe19d_22.task = .yes ∧ routeCheck check_d4a1151fe19d_22.route e = .yes :=
  completed_iff check_d4a1151fe19d_22 e
example : tests check_d4a1151fe19d_22 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第二十九条（节选）　由主席团主持会议，并负责召集下一次的本级人民代表大会会议。
指定主体实际经办的核对
-/
def check_d4a1151fe19d_29 : Rule :=
  ⟨"主席团", "主席团", "主持会议，并负责召集下一次的本级人民代表大会会议", .routine⟩
theorem rule_d4a1151fe19d_29 (e : Evidence) :
    completed check_d4a1151fe19d_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4a1151fe19d_29.scope = .yes ∧
    e.identity check_d4a1151fe19d_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4a1151fe19d_29.office check_d4a1151fe19d_29.task = .yes ∧
    e.recorded check_d4a1151fe19d_29.office check_d4a1151fe19d_29.task = .yes ∧ routeCheck check_d4a1151fe19d_29.route e = .yes :=
  completed_iff check_d4a1151fe19d_29 e
example : tests check_d4a1151fe19d_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第四十条（节选）　选出的乡、民族乡、镇人民代表大会代表，其代表资格按照本条例第二十七条第三款的规定经确认有效后，由本级人民代表大会主席团发给代表证。
指定主体实际经办的核对
-/
def check_d4a1151fe19d_40 : Rule :=
  ⟨"选出的乡、民族乡、镇人民代表大会代表，其代表资格按照本条例第二十七条第三款的规定经确认有效后，由", "本级人民代表大会主席团", "发给代表证", .routine⟩
theorem rule_d4a1151fe19d_40 (e : Evidence) :
    completed check_d4a1151fe19d_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4a1151fe19d_40.scope = .yes ∧
    e.identity check_d4a1151fe19d_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4a1151fe19d_40.office check_d4a1151fe19d_40.task = .yes ∧
    e.recorded check_d4a1151fe19d_40.office check_d4a1151fe19d_40.task = .yes ∧ routeCheck check_d4a1151fe19d_40.route e = .yes :=
  completed_iff check_d4a1151fe19d_40 e
example : tests check_d4a1151fe19d_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第五十一条（节选）　县级人民代表大会常务委员会在街道设立的工作委员会开展工作，参照本条例有关规定执行。
指定主体实际经办的核对
-/
def check_d4a1151fe19d_51 : Rule :=
  ⟨"县级人民代表大会常务委员会", "县级人民代表大会常务委员会", "在街道设立的工作委员会开展工作，参照本条例有关规定执行", .routine⟩
theorem rule_d4a1151fe19d_51 (e : Evidence) :
    completed check_d4a1151fe19d_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_d4a1151fe19d_51.scope = .yes ∧
    e.identity check_d4a1151fe19d_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d4a1151fe19d_51.office check_d4a1151fe19d_51.task = .yes ∧
    e.recorded check_d4a1151fe19d_51.office check_d4a1151fe19d_51.task = .yes ∧ routeCheck check_d4a1151fe19d_51.route e = .yes :=
  completed_iff check_d4a1151fe19d_51 e
example : tests check_d4a1151fe19d_51 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第四条（节选）　检举奖励经费由同级财政在部门预算中统筹安排。
指定主体实际经办的核对
-/
def check_b689571f0aea_4 : Rule :=
  ⟨"检举奖励经费由", "同级财政", "在部门预算中统筹安排", .routine⟩
theorem rule_b689571f0aea_4 (e : Evidence) :
    completed check_b689571f0aea_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_b689571f0aea_4.scope = .yes ∧
    e.identity check_b689571f0aea_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b689571f0aea_4.office check_b689571f0aea_4.task = .yes ∧
    e.recorded check_b689571f0aea_4.office check_b689571f0aea_4.task = .yes ∧ routeCheck check_b689571f0aea_4.route e = .yes :=
  completed_iff check_b689571f0aea_4 e
example : tests check_b689571f0aea_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第八条（节选）　本自治区行政区域内的产品质量监督抽查和定期监督检查，由自治区市场监督管理部门统一规划，并组织实施。
指定主体实际经办的核对
-/
def check_b689571f0aea_8 : Rule :=
  ⟨"本自治区行政区域内的产品质量监督抽查和定期监督检查，由", "自治区市场监督管理部门", "统一规划，并组织实施", .routine⟩
theorem rule_b689571f0aea_8 (e : Evidence) :
    completed check_b689571f0aea_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_b689571f0aea_8.scope = .yes ∧
    e.identity check_b689571f0aea_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b689571f0aea_8.office check_b689571f0aea_8.task = .yes ∧
    e.recorded check_b689571f0aea_8.office check_b689571f0aea_8.task = .yes ∧ routeCheck check_b689571f0aea_8.route e = .yes :=
  completed_iff check_b689571f0aea_8 e
example : tests check_b689571f0aea_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第二十条（节选）　支持、引导经营性人力资源服务机构在艰苦边远地区和基层一线设立分支机构，提供人才招聘、测评、培训等服务。
指定主体实际经办的核对
-/
def check_9384ca51bc0b_20 : Rule :=
  ⟨"支持、引导经营性人力资源服务机构", "支持、引导经营性人力资源服务机构", "在艰苦边远地区和基层一线设立分支机构，提供人才招聘、测评、培训等服务", .routine⟩
theorem rule_9384ca51bc0b_20 (e : Evidence) :
    completed check_9384ca51bc0b_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_9384ca51bc0b_20.scope = .yes ∧
    e.identity check_9384ca51bc0b_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9384ca51bc0b_20.office check_9384ca51bc0b_20.task = .yes ∧
    e.recorded check_9384ca51bc0b_20.office check_9384ca51bc0b_20.task = .yes ∧ routeCheck check_9384ca51bc0b_20.route e = .yes :=
  completed_iff check_9384ca51bc0b_20 e
example : tests check_9384ca51bc0b_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第二十条（节选）　代表建议、批评和意见需要两个以上单位共同研究办理的，由有关单位会同办理或者分别办理。
指定主体共同办理的核对
-/
def check_0dc394c97bb9_20 : Rule :=
  ⟨"代表建议、批评和意见需要两个以上单位共同研究办理的，由", "有关单位", "会同办理或者分别办理", .coordination⟩
theorem rule_0dc394c97bb9_20 (e : Evidence) :
    completed check_0dc394c97bb9_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_0dc394c97bb9_20.scope = .yes ∧
    e.identity check_0dc394c97bb9_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0dc394c97bb9_20.office check_0dc394c97bb9_20.task = .yes ∧
    e.recorded check_0dc394c97bb9_20.office check_0dc394c97bb9_20.task = .yes ∧ routeCheck check_0dc394c97bb9_20.route e = .yes :=
  completed_iff check_0dc394c97bb9_20 e
example : tests check_0dc394c97bb9_20 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第三十八条（节选）　自治区高级人民法院、自治区人民检察院主要负责人领衔督办的代表建议、批评和意见，在本单位承办的代表建议、批评和意见中遴选，报经主要负责人审定，由本单位相关业务部门协助重点办理。
指定主体实际经办的核对
-/
def check_0dc394c97bb9_38 : Rule :=
  ⟨"自治区高级人民法院、自治区人民检察院主要负责人领衔督办的代表建议、批评和意见，在本单位承办的代表建议、批评和意见中遴选，报经主要负责人审定，由", "本单位相关业务部门", "协助重点办理", .routine⟩
theorem rule_0dc394c97bb9_38 (e : Evidence) :
    completed check_0dc394c97bb9_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_0dc394c97bb9_38.scope = .yes ∧
    e.identity check_0dc394c97bb9_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0dc394c97bb9_38.office check_0dc394c97bb9_38.task = .yes ∧
    e.recorded check_0dc394c97bb9_38.office check_0dc394c97bb9_38.task = .yes ∧ routeCheck check_0dc394c97bb9_38.route e = .yes :=
  completed_iff check_0dc394c97bb9_38 e
example : tests check_0dc394c97bb9_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第三十九条（节选）　领衔督办负责人对领衔督办的代表建议、批评和意见，及时研究部署或者作出批示。
指定主体实际经办的核对
-/
def check_0dc394c97bb9_39 : Rule :=
  ⟨"领衔督办负责人", "领衔督办负责人", "对领衔督办的代表建议、批评和意见，及时研究部署或者作出批示", .routine⟩
theorem rule_0dc394c97bb9_39 (e : Evidence) :
    completed check_0dc394c97bb9_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_0dc394c97bb9_39.scope = .yes ∧
    e.identity check_0dc394c97bb9_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0dc394c97bb9_39.office check_0dc394c97bb9_39.task = .yes ∧
    e.recorded check_0dc394c97bb9_39.office check_0dc394c97bb9_39.task = .yes ∧ routeCheck check_0dc394c97bb9_39.route e = .yes :=
  completed_iff check_0dc394c97bb9_39 e
example : tests check_0dc394c97bb9_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第四十条（节选）　自治区人民代表大会常务委员会、自治区人民政府负责人对代表联络站重点建议所涉及到的重点问题、共性问题等，通过召开重点建议反馈和办理工作对接会等方式集中协调研究，做好跟踪落实。
指定主体实际经办的核对
-/
def check_0dc394c97bb9_40 : Rule :=
  ⟨"自治区人民代表大会常务委员会、自治区人民政府负责人", "自治区人民代表大会常务委员会、自治区人民政府负责人", "对代表联络站重点建议所涉及到的重点问题、共性问题等，通过召开重点建议反馈和办理工作对接会等方式集中协调研究，做好跟踪落实", .routine⟩
theorem rule_0dc394c97bb9_40 (e : Evidence) :
    completed check_0dc394c97bb9_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_0dc394c97bb9_40.scope = .yes ∧
    e.identity check_0dc394c97bb9_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0dc394c97bb9_40.office check_0dc394c97bb9_40.task = .yes ∧
    e.recorded check_0dc394c97bb9_40.office check_0dc394c97bb9_40.task = .yes ∧ routeCheck check_0dc394c97bb9_40.route e = .yes :=
  completed_iff check_0dc394c97bb9_40 e
example : tests check_0dc394c97bb9_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第四十八条（节选）　各有关机关、组织办理代表建议、批评和意见工作纳入自治区绩效考核范畴，考核分值、指标设定和结果评定由自治区人民代表大会常务委员会代表工作机构和自治区绩效考核管理部门负责。
指定主体实际经办的核对
-/
def check_0dc394c97bb9_48 : Rule :=
  ⟨"各有关机关、组织办理代表建议、批评和意见工作纳入自治区绩效考核范畴，考核分值、指标设定和结果评定由", "自治区人民代表大会常务委员会代表工作机构和自治区绩效考核管理部门", "负责", .routine⟩
theorem rule_0dc394c97bb9_48 (e : Evidence) :
    completed check_0dc394c97bb9_48 e = true ↔ e.sameMatter = true ∧ e.conditions check_0dc394c97bb9_48.scope = .yes ∧
    e.identity check_0dc394c97bb9_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0dc394c97bb9_48.office check_0dc394c97bb9_48.task = .yes ∧
    e.recorded check_0dc394c97bb9_48.office check_0dc394c97bb9_48.task = .yes ∧ routeCheck check_0dc394c97bb9_48.route e = .yes :=
  completed_iff check_0dc394c97bb9_48 e
example : tests check_0dc394c97bb9_48 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec60e8d5b0d
原文节选
第七条（节选）　自治区人民代表大会常务委员会组织的视察活动的具体工作由自治区人民代表大会常务委员会代表工作机构负责。
指定主体实际经办的核对
-/
def check_617d30719cef_7 : Rule :=
  ⟨"自治区人民代表大会常务委员会组织的视察活动的具体工作由", "自治区人民代表大会常务委员会代表工作机构", "负责", .routine⟩
theorem rule_617d30719cef_7 (e : Evidence) :
    completed check_617d30719cef_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_617d30719cef_7.scope = .yes ∧
    e.identity check_617d30719cef_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_617d30719cef_7.office check_617d30719cef_7.task = .yes ∧
    e.recorded check_617d30719cef_7.office check_617d30719cef_7.task = .yes ∧ routeCheck check_617d30719cef_7.route e = .yes :=
  completed_iff check_617d30719cef_7 e
example : tests check_617d30719cef_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第二十四条（节选）　专门委员会在认真审议的基础上，提出代表议案审议结果报告，提请自治区人民代表大会常务委员会会议审议。
指定主体实际经办的核对
-/
def check_e269e9779c04_24 : Rule :=
  ⟨"专门委员会", "专门委员会", "在认真审议的基础上，提出代表议案审议结果报告，提请自治区人民代表大会常务委员会会议审议", .routine⟩
theorem rule_e269e9779c04_24 (e : Evidence) :
    completed check_e269e9779c04_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_e269e9779c04_24.scope = .yes ∧
    e.identity check_e269e9779c04_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e269e9779c04_24.office check_e269e9779c04_24.task = .yes ∧
    e.recorded check_e269e9779c04_24.office check_e269e9779c04_24.task = .yes ∧ routeCheck check_e269e9779c04_24.route e = .yes :=
  completed_iff check_e269e9779c04_24 e
example : tests check_e269e9779c04_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第四条（节选）　常委会人事任免的具体工作，由常委会代表工作机构负责。
指定主体实际经办的核对
-/
def check_5b669e38535e_4 : Rule :=
  ⟨"常委会人事任免的具体工作，由", "常委会代表工作机构", "负责", .routine⟩
theorem rule_5b669e38535e_4 (e : Evidence) :
    completed check_5b669e38535e_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b669e38535e_4.scope = .yes ∧
    e.identity check_5b669e38535e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b669e38535e_4.office check_5b669e38535e_4.task = .yes ∧
    e.recorded check_5b669e38535e_4.office check_5b669e38535e_4.task = .yes ∧ routeCheck check_5b669e38535e_4.route e = .yes :=
  completed_iff check_5b669e38535e_4 e
example : tests check_5b669e38535e_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第六条（节选）　决定代理检察长，由常委会、自治区人民检察院分别报全国人大常委会、最高人民检察院备案。
指定主体实际经办的核对
-/
def check_5b669e38535e_6 : Rule :=
  ⟨"决定代理检察长，由", "常委会、自治区人民检察院", "分别报全国人大常委会、最高人民检察院备案", .routine⟩
theorem rule_5b669e38535e_6 (e : Evidence) :
    completed check_5b669e38535e_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b669e38535e_6.scope = .yes ∧
    e.identity check_5b669e38535e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b669e38535e_6.office check_5b669e38535e_6.task = .yes ∧
    e.recorded check_5b669e38535e_6.office check_5b669e38535e_6.task = .yes ∧ routeCheck check_5b669e38535e_6.route e = .yes :=
  completed_iff check_5b669e38535e_6 e
example : tests check_5b669e38535e_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181841e13a001842c20c817150c
原文节选
第二十二条（节选）　颁发任命书的方式，由主任会议决定。
指定主体作出决定的核对
-/
def check_5b669e38535e_22 : Rule :=
  ⟨"颁发任命书的方式，由", "主任会议", "决定", .decision⟩
theorem rule_5b669e38535e_22 (e : Evidence) :
    completed check_5b669e38535e_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_5b669e38535e_22.scope = .yes ∧
    e.identity check_5b669e38535e_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5b669e38535e_22.office check_5b669e38535e_22.task = .yes ∧
    e.recorded check_5b669e38535e_22.office check_5b669e38535e_22.task = .yes ∧ routeCheck check_5b669e38535e_22.route e = .yes :=
  completed_iff check_5b669e38535e_22 e
example : tests check_5b669e38535e_22 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第七条（节选）　常委会举行会议的日期由主任会议决定。
指定主体作出决定的核对
-/
def check_20a0ab9dc7a3_7 : Rule :=
  ⟨"常委会举行会议的日期由", "主任会议", "决定", .decision⟩
theorem rule_20a0ab9dc7a3_7 (e : Evidence) :
    completed check_20a0ab9dc7a3_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_20a0ab9dc7a3_7.scope = .yes ∧
    e.identity check_20a0ab9dc7a3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20a0ab9dc7a3_7.office check_20a0ab9dc7a3_7.task = .yes ∧
    e.recorded check_20a0ab9dc7a3_7.office check_20a0ab9dc7a3_7.task = .yes ∧ routeCheck check_20a0ab9dc7a3_7.route e = .yes :=
  completed_iff check_20a0ab9dc7a3_7 e
example : tests check_20a0ab9dc7a3_7 =
    [true, false, false, false, false, false, false, false, true, true] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第十条（节选）　常委会会议期间，需要调整议程的，由主任会议提出，经常委会全体会议同意。
指定主体实际经办的核对
-/
def check_20a0ab9dc7a3_10 : Rule :=
  ⟨"常委会会议期间，需要调整议程的，由", "主任会议", "提出，经常委会全体会议同意", .routine⟩
theorem rule_20a0ab9dc7a3_10 (e : Evidence) :
    completed check_20a0ab9dc7a3_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_20a0ab9dc7a3_10.scope = .yes ∧
    e.identity check_20a0ab9dc7a3_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20a0ab9dc7a3_10.office check_20a0ab9dc7a3_10.task = .yes ∧
    e.recorded check_20a0ab9dc7a3_10.office check_20a0ab9dc7a3_10.task = .yes ∧ routeCheck check_20a0ab9dc7a3_10.route e = .yes :=
  completed_iff check_20a0ab9dc7a3_10 e
example : tests check_20a0ab9dc7a3_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第十四条（节选）　分组会议由主任会议确定的召集人主持会议。
指定主体实际经办的核对
-/
def check_20a0ab9dc7a3_14 : Rule :=
  ⟨"分组会议由", "主任会议", "确定的召集人主持会议", .routine⟩
theorem rule_20a0ab9dc7a3_14 (e : Evidence) :
    completed check_20a0ab9dc7a3_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_20a0ab9dc7a3_14.scope = .yes ∧
    e.identity check_20a0ab9dc7a3_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20a0ab9dc7a3_14.office check_20a0ab9dc7a3_14.task = .yes ∧
    e.recorded check_20a0ab9dc7a3_14.office check_20a0ab9dc7a3_14.task = .yes ∧ routeCheck check_20a0ab9dc7a3_14.route e = .yes :=
  completed_iff check_20a0ab9dc7a3_14 e
example : tests check_20a0ab9dc7a3_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第二十五条（节选）　专门委员会提出的议案，由该专门委员会负责人作说明。
指定主体实际经办的核对
-/
def check_20a0ab9dc7a3_25 : Rule :=
  ⟨"专门委员会提出的议案，由", "该专门委员会负责人", "作说明", .routine⟩
theorem rule_20a0ab9dc7a3_25 (e : Evidence) :
    completed check_20a0ab9dc7a3_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_20a0ab9dc7a3_25.scope = .yes ∧
    e.identity check_20a0ab9dc7a3_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20a0ab9dc7a3_25.office check_20a0ab9dc7a3_25.task = .yes ∧
    e.recorded check_20a0ab9dc7a3_25.office check_20a0ab9dc7a3_25.task = .yes ∧ routeCheck check_20a0ab9dc7a3_25.route e = .yes :=
  completed_iff check_20a0ab9dc7a3_25 e
example : tests check_20a0ab9dc7a3_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第七条（节选）　地方工会、产业工会、行业工会依法组织、指导、协调企业工会开展工资集体协商。
指定主体实际经办的核对
-/
def check_666f3d3ea3ae_7 : Rule :=
  ⟨"地方工会、产业工会、行业工会", "地方工会、产业工会、行业工会", "依法组织、指导、协调企业工会开展工资集体协商", .routine⟩
theorem rule_666f3d3ea3ae_7 (e : Evidence) :
    completed check_666f3d3ea3ae_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_666f3d3ea3ae_7.scope = .yes ∧
    e.identity check_666f3d3ea3ae_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_666f3d3ea3ae_7.office check_666f3d3ea3ae_7.task = .yes ∧
    e.recorded check_666f3d3ea3ae_7.office check_666f3d3ea3ae_7.task = .yes ∧ routeCheck check_666f3d3ea3ae_7.route e = .yes :=
  completed_iff check_666f3d3ea3ae_7 e
example : tests check_666f3d3ea3ae_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第八条（节选）　企业尚未建立工会的，职工方协商代表由上级工会指导职工民主推荐，并经全体职工过半数同意。
指定主体实际经办的核对
-/
def check_666f3d3ea3ae_8 : Rule :=
  ⟨"企业尚未建立工会的，职工方协商代表由", "上级工会", "指导职工民主推荐，并经全体职工过半数同意", .routine⟩
theorem rule_666f3d3ea3ae_8 (e : Evidence) :
    completed check_666f3d3ea3ae_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_666f3d3ea3ae_8.scope = .yes ∧
    e.identity check_666f3d3ea3ae_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_666f3d3ea3ae_8.office check_666f3d3ea3ae_8.task = .yes ∧
    e.recorded check_666f3d3ea3ae_8.office check_666f3d3ea3ae_8.task = .yes ∧ routeCheck check_666f3d3ea3ae_8.route e = .yes :=
  completed_iff check_666f3d3ea3ae_8 e
example : tests check_666f3d3ea3ae_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第五条（节选）　自治区人民政府发展改革部门负责全区企业投资项目承诺制的综合协调、指导服务、考核评估等工作。
指定主体实际经办的核对
-/
def check_971ee6c30b3c_5 : Rule :=
  ⟨"自治区人民政府发展改革部门", "自治区人民政府发展改革部门", "负责全区企业投资项目承诺制的综合协调、指导服务、考核评估等工作", .routine⟩
theorem rule_971ee6c30b3c_5 (e : Evidence) :
    completed check_971ee6c30b3c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_971ee6c30b3c_5.scope = .yes ∧
    e.identity check_971ee6c30b3c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_971ee6c30b3c_5.office check_971ee6c30b3c_5.task = .yes ∧
    e.recorded check_971ee6c30b3c_5.office check_971ee6c30b3c_5.task = .yes ∧ routeCheck check_971ee6c30b3c_5.route e = .yes :=
  completed_iff check_971ee6c30b3c_5 e
example : tests check_971ee6c30b3c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第七条（节选）　自治区人民政府根据企业投资项目类型确定政府统一服务事项的内容、标准、流程等，并以清单形式在广西数字政务一体化平台公开发布。
指定主体实际经办的核对
-/
def check_971ee6c30b3c_7 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "根据企业投资项目类型确定政府统一服务事项的内容、标准、流程等，并以清单形式在广西数字政务一体化平台公开发布", .routine⟩
theorem rule_971ee6c30b3c_7 (e : Evidence) :
    completed check_971ee6c30b3c_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_971ee6c30b3c_7.scope = .yes ∧
    e.identity check_971ee6c30b3c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_971ee6c30b3c_7.office check_971ee6c30b3c_7.task = .yes ∧
    e.recorded check_971ee6c30b3c_7.office check_971ee6c30b3c_7.task = .yes ∧ routeCheck check_971ee6c30b3c_7.route e = .yes :=
  completed_iff check_971ee6c30b3c_7 e
example : tests check_971ee6c30b3c_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第十二条（节选）　职工（代表）大会按照民主集中制原则行使职权。
指定主体实际经办的核对
-/
def check_b25e711425e5_12 : Rule :=
  ⟨"职工（代表）大会", "职工（代表）大会", "按照民主集中制原则行使职权", .routine⟩
theorem rule_b25e711425e5_12 (e : Evidence) :
    completed check_b25e711425e5_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_b25e711425e5_12.scope = .yes ∧
    e.identity check_b25e711425e5_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b25e711425e5_12.office check_b25e711425e5_12.task = .yes ∧
    e.recorded check_b25e711425e5_12.office check_b25e711425e5_12.task = .yes ∧ routeCheck check_b25e711425e5_12.route e = .yes :=
  completed_iff check_b25e711425e5_12 e
example : tests check_b25e711425e5_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第十八条（节选）　职工代表实行常任制，任期与职工代表大会届期一致，可连选连任，具体选举办法由企业工会委员会根据本条例及其他有关规定制定。
指定主体实际经办的核对
-/
def check_b25e711425e5_18 : Rule :=
  ⟨"职工代表实行常任制，任期与职工代表大会届期一致，可连选连任，具体选举办法由", "企业工会委员会", "根据本条例及其他有关规定制定", .routine⟩
theorem rule_b25e711425e5_18 (e : Evidence) :
    completed check_b25e711425e5_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_b25e711425e5_18.scope = .yes ∧
    e.identity check_b25e711425e5_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b25e711425e5_18.office check_b25e711425e5_18.task = .yes ∧
    e.recorded check_b25e711425e5_18.office check_b25e711425e5_18.task = .yes ∧ routeCheck check_b25e711425e5_18.route e = .yes :=
  completed_iff check_b25e711425e5_18 e
example : tests check_b25e711425e5_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第十九条（节选）　职工代表大会的代表由工人、技术人员、管理人员、企业领导人员和其他方面的职工组成。
指定主体实际经办的核对
-/
def check_b25e711425e5_19 : Rule :=
  ⟨"职工代表大会的代表由", "工人、技术人员、管理人员、企业", "领导人员和其他方面的职工组成", .routine⟩
theorem rule_b25e711425e5_19 (e : Evidence) :
    completed check_b25e711425e5_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_b25e711425e5_19.scope = .yes ∧
    e.identity check_b25e711425e5_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b25e711425e5_19.office check_b25e711425e5_19.task = .yes ∧
    e.recorded check_b25e711425e5_19.office check_b25e711425e5_19.task = .yes ∧ routeCheck check_b25e711425e5_19.route e = .yes :=
  completed_iff check_b25e711425e5_19 e
example : tests check_b25e711425e5_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第二十五条（节选）　具体任期由职工（代表）大会根据本企业的实际情况确定，一般与工会任期同步。
指定主体实际经办的核对
-/
def check_b25e711425e5_25 : Rule :=
  ⟨"具体任期由", "职工（代表）大会", "根据本企业的实际情况确定，一般与工会任期同步", .routine⟩
theorem rule_b25e711425e5_25 (e : Evidence) :
    completed check_b25e711425e5_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_b25e711425e5_25.scope = .yes ∧
    e.identity check_b25e711425e5_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b25e711425e5_25.office check_b25e711425e5_25.task = .yes ∧
    e.recorded check_b25e711425e5_25.office check_b25e711425e5_25.task = .yes ∧ routeCheck check_b25e711425e5_25.route e = .yes :=
  completed_iff check_b25e711425e5_25 e
example : tests check_b25e711425e5_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第二十八条（节选）　职工（代表）大会选举主席团主持会议。
指定主体实际经办的核对
-/
def check_b25e711425e5_28 : Rule :=
  ⟨"职工（代表）大会选举主席团", "职工（代表）大会选举主席团", "主持会议", .routine⟩
theorem rule_b25e711425e5_28 (e : Evidence) :
    completed check_b25e711425e5_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_b25e711425e5_28.scope = .yes ∧
    e.identity check_b25e711425e5_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b25e711425e5_28.office check_b25e711425e5_28.task = .yes ∧
    e.recorded check_b25e711425e5_28.office check_b25e711425e5_28.task = .yes ∧ routeCheck check_b25e711425e5_28.route e = .yes :=
  completed_iff check_b25e711425e5_28 e
example : tests check_b25e711425e5_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第六十条（节选）　因查封、扣押发生的保管费用由行政机关承担。
指定主体实际经办的核对
-/
def check_07de1756cc35_60 : Rule :=
  ⟨"因查封、扣押发生的保管费用由", "行政机关", "承担", .routine⟩
theorem rule_07de1756cc35_60 (e : Evidence) :
    completed check_07de1756cc35_60 e = true ↔ e.sameMatter = true ∧ e.conditions check_07de1756cc35_60.scope = .yes ∧
    e.identity check_07de1756cc35_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_07de1756cc35_60.office check_07de1756cc35_60.task = .yes ∧
    e.recorded check_07de1756cc35_60.office check_07de1756cc35_60.task = .yes ∧ routeCheck check_07de1756cc35_60.route e = .yes :=
  completed_iff check_07de1756cc35_60 e
example : tests check_07de1756cc35_60 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第四条（节选）　各级体育行政主管部门对本级行政区域内体育场地的使用管理实施监督检查。
指定主体实际经办的核对
-/
def check_ad8573023733_4 : Rule :=
  ⟨"各级体育行政主管部门", "各级体育行政主管部门", "对本级行政区域内体育场地的使用管理实施监督检查", .routine⟩
theorem rule_ad8573023733_4 (e : Evidence) :
    completed check_ad8573023733_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_ad8573023733_4.scope = .yes ∧
    e.identity check_ad8573023733_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ad8573023733_4.office check_ad8573023733_4.task = .yes ∧
    e.recorded check_ad8573023733_4.office check_ad8573023733_4.task = .yes ∧ routeCheck check_ad8573023733_4.route e = .yes :=
  completed_iff check_ad8573023733_4 e
example : tests check_ad8573023733_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第二十二条（节选）　本条例在实施中的具体应用问题，由自治区体育行政主管部门负责解释。
指定主体实际经办的核对
-/
def check_ad8573023733_22 : Rule :=
  ⟨"本条例在实施中的具体应用问题，由", "自治区体育行政主管部门", "负责解释", .routine⟩
theorem rule_ad8573023733_22 (e : Evidence) :
    completed check_ad8573023733_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_ad8573023733_22.scope = .yes ∧
    e.identity check_ad8573023733_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ad8573023733_22.office check_ad8573023733_22.task = .yes ∧
    e.recorded check_ad8573023733_22.office check_ad8573023733_22.task = .yes ∧ routeCheck check_ad8573023733_22.route e = .yes :=
  completed_iff check_ad8573023733_22 e
example : tests check_ad8573023733_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第五条（节选）　具体监督管理工作由散装水泥管理机构承担。
指定主体实际经办的核对
-/
def check_bb61ac1fccbc_5 : Rule :=
  ⟨"具体监督管理工作由", "散装水泥管理机构", "承担", .routine⟩
theorem rule_bb61ac1fccbc_5 (e : Evidence) :
    completed check_bb61ac1fccbc_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_bb61ac1fccbc_5.scope = .yes ∧
    e.identity check_bb61ac1fccbc_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bb61ac1fccbc_5.office check_bb61ac1fccbc_5.task = .yes ∧
    e.recorded check_bb61ac1fccbc_5.office check_bb61ac1fccbc_5.task = .yes ∧ routeCheck check_bb61ac1fccbc_5.route e = .yes :=
  completed_iff check_bb61ac1fccbc_5 e
example : tests check_bb61ac1fccbc_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第二十条（节选）　自治区人民政府农业农村主管部门会同有关部门推动制定财政、创新、人才、土地、金融、产业等政策，支持梧州以及其他符合条件的六堡茶核心产区的六堡茶产业集聚发展。
指定主体共同办理的核对
-/
def check_8100787380ef_20 : Rule :=
  ⟨"自治区人民政府农业农村主管部门", "自治区人民政府农业农村主管部门", "会同有关部门推动制定财政、创新、人才、土地、金融、产业等政策，支持梧州以及其他符合条件的六堡茶核心产区的六堡茶产业集聚发展", .coordination⟩
theorem rule_8100787380ef_20 (e : Evidence) :
    completed check_8100787380ef_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_8100787380ef_20.scope = .yes ∧
    e.identity check_8100787380ef_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8100787380ef_20.office check_8100787380ef_20.task = .yes ∧
    e.recorded check_8100787380ef_20.office check_8100787380ef_20.task = .yes ∧ routeCheck check_8100787380ef_20.route e = .yes :=
  completed_iff check_8100787380ef_20 e
example : tests check_8100787380ef_20 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第二十七条（节选）　支持保险机构开展茶产业灾害保险和质量安全责任保险等业务。
指定主体实际经办的核对
-/
def check_8100787380ef_27 : Rule :=
  ⟨"支持保险机构", "支持保险机构", "开展茶产业灾害保险和质量安全责任保险等业务", .routine⟩
theorem rule_8100787380ef_27 (e : Evidence) :
    completed check_8100787380ef_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_8100787380ef_27.scope = .yes ∧
    e.identity check_8100787380ef_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8100787380ef_27.office check_8100787380ef_27.task = .yes ∧
    e.recorded check_8100787380ef_27.office check_8100787380ef_27.task = .yes ∧ routeCheck check_8100787380ef_27.route e = .yes :=
  completed_iff check_8100787380ef_27 e
example : tests check_8100787380ef_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第八条（节选）　鼓励养老服务行业组织、养老服务机构制定并实施高于国家标准、行业标准和地方标准的养老服务团体标准、企业标准。
指定主体实际经办的核对
-/
def check_9d2660b36a4d_8 : Rule :=
  ⟨"鼓励养老服务行业组织、养老服务机构", "鼓励养老服务行业组织、养老服务机构", "制定并实施高于国家标准、行业标准和地方标准的养老服务团体标准、企业标准", .routine⟩
theorem rule_9d2660b36a4d_8 (e : Evidence) :
    completed check_9d2660b36a4d_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_9d2660b36a4d_8.scope = .yes ∧
    e.identity check_9d2660b36a4d_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9d2660b36a4d_8.office check_9d2660b36a4d_8.task = .yes ∧
    e.recorded check_9d2660b36a4d_8.office check_9d2660b36a4d_8.task = .yes ∧ routeCheck check_9d2660b36a4d_8.route e = .yes :=
  completed_iff check_9d2660b36a4d_8 e
example : tests check_9d2660b36a4d_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第四条（节选）　农业环境保护工作所需经费由同级财政列入预算，统筹安排。
指定主体实际经办的核对
-/
def check_38c2bb4ab0e1_4 : Rule :=
  ⟨"农业环境保护工作所需经费由", "同级财政", "列入预算，统筹安排", .routine⟩
theorem rule_38c2bb4ab0e1_4 (e : Evidence) :
    completed check_38c2bb4ab0e1_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_38c2bb4ab0e1_4.scope = .yes ∧
    e.identity check_38c2bb4ab0e1_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_38c2bb4ab0e1_4.office check_38c2bb4ab0e1_4.task = .yes ∧
    e.recorded check_38c2bb4ab0e1_4.office check_38c2bb4ab0e1_4.task = .yes ∧ routeCheck check_38c2bb4ab0e1_4.route e = .yes :=
  completed_iff check_38c2bb4ab0e1_4 e
example : tests check_38c2bb4ab0e1_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca94d7aa02d3
原文节选
第四十一条（节选）　分散式供水工程的建设和运行管理的具体办法由县级人民政府另行制定。
指定主体实际经办的核对
-/
def check_a762b80d8c52_41 : Rule :=
  ⟨"分散式供水工程的建设和运行管理的具体办法由", "县级人民政府", "另行制定", .routine⟩
theorem rule_a762b80d8c52_41 (e : Evidence) :
    completed check_a762b80d8c52_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_a762b80d8c52_41.scope = .yes ∧
    e.identity check_a762b80d8c52_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a762b80d8c52_41.office check_a762b80d8c52_41.task = .yes ∧
    e.recorded check_a762b80d8c52_41.office check_a762b80d8c52_41.task = .yes ∧ routeCheck check_a762b80d8c52_41.route e = .yes :=
  completed_iff check_a762b80d8c52_41 e
example : tests check_a762b80d8c52_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第五条（节选）　自治区、设区的市人民政府交通运输主管部门负责本行政区域内农村公路工作的指导和监督管理。
指定主体实际经办的核对
-/
def check_b794883fe0ab_5 : Rule :=
  ⟨"自治区、设区的市人民政府交通运输主管部门", "自治区、设区的市人民政府交通运输主管部门", "负责本行政区域内农村公路工作的指导和监督管理", .routine⟩
theorem rule_b794883fe0ab_5 (e : Evidence) :
    completed check_b794883fe0ab_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_b794883fe0ab_5.scope = .yes ∧
    e.identity check_b794883fe0ab_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b794883fe0ab_5.office check_b794883fe0ab_5.task = .yes ∧
    e.recorded check_b794883fe0ab_5.office check_b794883fe0ab_5.task = .yes ∧ routeCheck check_b794883fe0ab_5.route e = .yes :=
  completed_iff check_b794883fe0ab_5 e
example : tests check_b794883fe0ab_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第六条（节选）　村（居）民委员会在乡镇人民政府、街道办事处的指导下，协助做好乡道、村道的建设、养护和管理等相关工作，将村道的保护纳入村规民约，增强村（居）民爱路、养路、护路意识。
指定主体实际经办的核对
-/
def check_b794883fe0ab_6 : Rule :=
  ⟨"村（居）民委员会", "村（居）民委员会", "在乡镇人民政府、街道办事处的指导下，协助做好乡道、村道的建设、养护和管理等相关工作，将村道的保护纳入村规民约，增强村（居）民爱路、养路、护路意识", .routine⟩
theorem rule_b794883fe0ab_6 (e : Evidence) :
    completed check_b794883fe0ab_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_b794883fe0ab_6.scope = .yes ∧
    e.identity check_b794883fe0ab_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b794883fe0ab_6.office check_b794883fe0ab_6.task = .yes ∧
    e.recorded check_b794883fe0ab_6.office check_b794883fe0ab_6.task = .yes ∧ routeCheck check_b794883fe0ab_6.route e = .yes :=
  completed_iff check_b794883fe0ab_6 e
example : tests check_b794883fe0ab_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第十条（节选）　经批准的村道规划需要修改的，由原编制单位提出修改方案，并按照程序报原批准机关批准。
指定主体实际经办的核对
-/
def check_b794883fe0ab_10 : Rule :=
  ⟨"经批准的村道规划需要修改的，由", "原编制单位", "提出修改方案，并按照程序报原批准机关批准", .routine⟩
theorem rule_b794883fe0ab_10 (e : Evidence) :
    completed check_b794883fe0ab_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_b794883fe0ab_10.scope = .yes ∧
    e.identity check_b794883fe0ab_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b794883fe0ab_10.office check_b794883fe0ab_10.task = .yes ∧
    e.recorded check_b794883fe0ab_10.office check_b794883fe0ab_10.task = .yes ∧ routeCheck check_b794883fe0ab_10.route e = .yes :=
  completed_iff check_b794883fe0ab_10 e
example : tests check_b794883fe0ab_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第十九条（节选）　农村公路建设项目交工验收由项目业主组织相关单位进行。
指定主体实际经办的核对
-/
def check_b794883fe0ab_19 : Rule :=
  ⟨"农村公路建设项目交工验收由", "项目业主", "组织相关单位进行", .routine⟩
theorem rule_b794883fe0ab_19 (e : Evidence) :
    completed check_b794883fe0ab_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_b794883fe0ab_19.scope = .yes ∧
    e.identity check_b794883fe0ab_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b794883fe0ab_19.office check_b794883fe0ab_19.task = .yes ∧
    e.recorded check_b794883fe0ab_19.office check_b794883fe0ab_19.task = .yes ∧ routeCheck check_b794883fe0ab_19.route e = .yes :=
  completed_iff check_b794883fe0ab_19 e
example : tests check_b794883fe0ab_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第三十四条（节选）　延伸农村的城市公共汽车客运线路跨行政区域的，经线路起点地所在设区的市、县（市）人民政府与途经地和目的地所在设区的市、县（市）人民政府协商同意后，由线路起点地所在设区的市、县（市）人民政府批准。
指定主体作出批准的核对
-/
def check_b794883fe0ab_34 : Rule :=
  ⟨"延伸农村的城市公共汽车客运线路跨行政区域的，经线路起点地所在设区的市、县（市）人民政府与途经地和目的地所在设区的市、县（市）人民政府协商同意后，由", "线路起点地所在设区的市、县（市）人民政府", "批准", .approval⟩
theorem rule_b794883fe0ab_34 (e : Evidence) :
    completed check_b794883fe0ab_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_b794883fe0ab_34.scope = .yes ∧
    e.identity check_b794883fe0ab_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b794883fe0ab_34.office check_b794883fe0ab_34.task = .yes ∧
    e.recorded check_b794883fe0ab_34.office check_b794883fe0ab_34.task = .yes ∧ routeCheck check_b794883fe0ab_34.route e = .yes :=
  completed_iff check_b794883fe0ab_34 e
example : tests check_b794883fe0ab_34 =
    [true, false, false, false, false, false, false, true, false, true] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第三十八条（节选）　县级人民政府交通运输主管部门会同农业农村、商务、供销、邮政等部门建立完善县域农村物流网络节点体系，推进县级农村物流中心、乡镇物流服务站、村物流服务点建设和设施资源共享，促进客货运输、供销、电商、快递等融合发展。
指定主体共同办理的核对
-/
def check_b794883fe0ab_38 : Rule :=
  ⟨"县级人民政府交通运输主管部门", "县级人民政府交通运输主管部门", "会同农业农村、商务、供销、邮政等部门建立完善县域农村物流网络节点体系，推进县级农村物流中心、乡镇物流服务站、村物流服务点建设和设施资源共享，促进客货运输、供销、电商、快递等融合发展", .coordination⟩
theorem rule_b794883fe0ab_38 (e : Evidence) :
    completed check_b794883fe0ab_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_b794883fe0ab_38.scope = .yes ∧
    e.identity check_b794883fe0ab_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b794883fe0ab_38.office check_b794883fe0ab_38.task = .yes ∧
    e.recorded check_b794883fe0ab_38.office check_b794883fe0ab_38.task = .yes ∧ routeCheck check_b794883fe0ab_38.route e = .yes :=
  completed_iff check_b794883fe0ab_38 e
example : tests check_b794883fe0ab_38 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第十四条（节选）　属于发包方法定代表人承包的，由农村集体经济组织成员大会或者成员代表会议推荐若干人代表发包方签字或者盖章。
指定主体实际经办的核对
-/
def check_3b4bc875ad85_14 : Rule :=
  ⟨"属于发包方法定代表人承包的，由", "农村集体经济组织成员大会或者成员代表会议", "推荐若干人代表发包方签字或者盖章", .routine⟩
theorem rule_3b4bc875ad85_14 (e : Evidence) :
    completed check_3b4bc875ad85_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_3b4bc875ad85_14.scope = .yes ∧
    e.identity check_3b4bc875ad85_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3b4bc875ad85_14.office check_3b4bc875ad85_14.task = .yes ∧
    e.recorded check_3b4bc875ad85_14.office check_3b4bc875ad85_14.task = .yes ∧ routeCheck check_3b4bc875ad85_14.route e = .yes :=
  completed_iff check_3b4bc875ad85_14 e
example : tests check_3b4bc875ad85_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第二十四条（节选）　无效合同，由法定的仲裁机构或者人民法院确认。
指定主体实际经办的核对
-/
def check_3b4bc875ad85_24 : Rule :=
  ⟨"无效合同，由", "法定的仲裁机构或者人民法院", "确认", .routine⟩
theorem rule_3b4bc875ad85_24 (e : Evidence) :
    completed check_3b4bc875ad85_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_3b4bc875ad85_24.scope = .yes ∧
    e.identity check_3b4bc875ad85_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3b4bc875ad85_24.office check_3b4bc875ad85_24.task = .yes ∧
    e.recorded check_3b4bc875ad85_24.office check_3b4bc875ad85_24.task = .yes ∧ routeCheck check_3b4bc875ad85_24.route e = .yes :=
  completed_iff check_3b4bc875ad85_24 e
example : tests check_3b4bc875ad85_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第五条（节选）　各级人民政府的农业、林业、水利、农机、水产、乡镇企业、土地等部门依法对集体资产管理工作进行行业指导和监督。
指定主体实际经办的核对
-/
def check_7fdd8cbc6f7a_5 : Rule :=
  ⟨"各级人民政府的农业、林业、水利、农机、水产、乡镇企业、土地等部门", "各级人民政府的农业、林业、水利、农机、水产、乡镇企业、土地等部门", "依法对集体资产管理工作进行行业指导和监督", .routine⟩
theorem rule_7fdd8cbc6f7a_5 (e : Evidence) :
    completed check_7fdd8cbc6f7a_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_7fdd8cbc6f7a_5.scope = .yes ∧
    e.identity check_7fdd8cbc6f7a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7fdd8cbc6f7a_5.office check_7fdd8cbc6f7a_5.task = .yes ∧
    e.recorded check_7fdd8cbc6f7a_5.office check_7fdd8cbc6f7a_5.task = .yes ∧ routeCheck check_7fdd8cbc6f7a_5.route e = .yes :=
  completed_iff check_7fdd8cbc6f7a_5 e
example : tests check_7fdd8cbc6f7a_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第十九条（节选）　农村集体经济组织对集体资产实行民主管理，定期公布帐目，接受本组织成员的监督。
指定主体实际经办的核对
-/
def check_7fdd8cbc6f7a_19 : Rule :=
  ⟨"农村集体经济组织", "农村集体经济组织", "对集体资产实行民主管理，定期公布帐目，接受本组织成员的监督", .routine⟩
theorem rule_7fdd8cbc6f7a_19 (e : Evidence) :
    completed check_7fdd8cbc6f7a_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_7fdd8cbc6f7a_19.scope = .yes ∧
    e.identity check_7fdd8cbc6f7a_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7fdd8cbc6f7a_19.office check_7fdd8cbc6f7a_19.task = .yes ∧
    e.recorded check_7fdd8cbc6f7a_19.office check_7fdd8cbc6f7a_19.task = .yes ∧ routeCheck check_7fdd8cbc6f7a_19.route e = .yes :=
  completed_iff check_7fdd8cbc6f7a_19 e
example : tests check_7fdd8cbc6f7a_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第三十四条（节选）　本条例具体应用中的问题，由自治区人民政府农村经济经营管理部门负责解释。
指定主体实际经办的核对
-/
def check_7fdd8cbc6f7a_34 : Rule :=
  ⟨"本条例具体应用中的问题，由", "自治区人民政府农村经济经营管理部门", "负责解释", .routine⟩
theorem rule_7fdd8cbc6f7a_34 (e : Evidence) :
    completed check_7fdd8cbc6f7a_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_7fdd8cbc6f7a_34.scope = .yes ∧
    e.identity check_7fdd8cbc6f7a_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7fdd8cbc6f7a_34.office check_7fdd8cbc6f7a_34.task = .yes ∧
    e.recorded check_7fdd8cbc6f7a_34.office check_7fdd8cbc6f7a_34.task = .yes ∧ routeCheck check_7fdd8cbc6f7a_34.route e = .yes :=
  completed_iff check_7fdd8cbc6f7a_34 e
example : tests check_7fdd8cbc6f7a_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第十一条（节选）　劳动人事争议调解、仲裁工作经费依法由同级财政予以保障。
指定主体实际经办的核对
-/
def check_ee0877faad2f_11 : Rule :=
  ⟨"劳动人事争议调解、仲裁工作经费依法由", "同级财政", "予以保障", .routine⟩
theorem rule_ee0877faad2f_11 (e : Evidence) :
    completed check_ee0877faad2f_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_ee0877faad2f_11.scope = .yes ∧
    e.identity check_ee0877faad2f_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ee0877faad2f_11.office check_ee0877faad2f_11.task = .yes ∧
    e.recorded check_ee0877faad2f_11.office check_ee0877faad2f_11.task = .yes ∧ routeCheck check_ee0877faad2f_11.route e = .yes :=
  completed_iff check_ee0877faad2f_11 e
example : tests check_ee0877faad2f_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第十八条（节选）　用人单位工会依照法律规定通过职工代表大会或者其他形式，组织职工参与本单位的民主决策、民主管理和民主监督。
指定主体实际经办的核对
-/
def check_ee0877faad2f_18 : Rule :=
  ⟨"用人单位工会", "用人单位工会", "依照法律规定通过职工代表大会或者其他形式，组织职工参与本单位的民主决策、民主管理和民主监督", .routine⟩
theorem rule_ee0877faad2f_18 (e : Evidence) :
    completed check_ee0877faad2f_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_ee0877faad2f_18.scope = .yes ∧
    e.identity check_ee0877faad2f_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ee0877faad2f_18.office check_ee0877faad2f_18.task = .yes ∧
    e.recorded check_ee0877faad2f_18.office check_ee0877faad2f_18.task = .yes ∧ routeCheck check_ee0877faad2f_18.route e = .yes :=
  completed_iff check_ee0877faad2f_18 e
example : tests check_ee0877faad2f_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第二十七条（节选）　专业性劳动人事争议调解组织根据实际需要配备专职调解员或者兼职调解员。
指定主体实际经办的核对
-/
def check_ee0877faad2f_27 : Rule :=
  ⟨"专业性劳动人事争议调解组织", "专业性劳动人事争议调解组织", "根据实际需要配备专职调解员或者兼职调解员", .routine⟩
theorem rule_ee0877faad2f_27 (e : Evidence) :
    completed check_ee0877faad2f_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_ee0877faad2f_27.scope = .yes ∧
    e.identity check_ee0877faad2f_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ee0877faad2f_27.office check_ee0877faad2f_27.task = .yes ∧
    e.recorded check_ee0877faad2f_27.office check_ee0877faad2f_27.task = .yes ∧ routeCheck check_ee0877faad2f_27.route e = .yes :=
  completed_iff check_ee0877faad2f_27 e
example : tests check_ee0877faad2f_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第三十五条（节选）　仲裁委员会依法聘任的兼职仲裁员在仲裁活动中享有和专职仲裁员同等权利，履行同等义务。
指定主体实际经办的核对
-/
def check_ee0877faad2f_35 : Rule :=
  ⟨"仲裁委员会", "仲裁委员会", "依法聘任的兼职仲裁员在仲裁活动中享有和专职仲裁员同等权利，履行同等义务", .routine⟩
theorem rule_ee0877faad2f_35 (e : Evidence) :
    completed check_ee0877faad2f_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_ee0877faad2f_35.scope = .yes ∧
    e.identity check_ee0877faad2f_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ee0877faad2f_35.office check_ee0877faad2f_35.task = .yes ∧
    e.recorded check_ee0877faad2f_35.office check_ee0877faad2f_35.task = .yes ∧ routeCheck check_ee0877faad2f_35.route e = .yes :=
  completed_iff check_ee0877faad2f_35 e
example : tests check_ee0877faad2f_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第五条（节选）　北海银滩保护实行政府统一领导、部门分工负责、全社会共同参与的管理体制。
指定主体实际经办的核对
-/
def check_a758dd9a3a8e_5 : Rule :=
  ⟨"北海银滩保护实行政府", "北海银滩保护实行政府", "统一领导、部门分工负责、全社会共同参与的管理体制", .routine⟩
theorem rule_a758dd9a3a8e_5 (e : Evidence) :
    completed check_a758dd9a3a8e_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_a758dd9a3a8e_5.scope = .yes ∧
    e.identity check_a758dd9a3a8e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a758dd9a3a8e_5.office check_a758dd9a3a8e_5.task = .yes ∧
    e.recorded check_a758dd9a3a8e_5.office check_a758dd9a3a8e_5.task = .yes ∧ routeCheck check_a758dd9a3a8e_5.route e = .yes :=
  completed_iff check_a758dd9a3a8e_5 e
example : tests check_a758dd9a3a8e_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第二十二条（节选）　原有的养殖场、围塘由北海银滩所在城区人民政府依法整治。
指定主体实际经办的核对
-/
def check_a758dd9a3a8e_22 : Rule :=
  ⟨"原有的养殖场、围塘由", "北海银滩所在城区人民政府", "依法整治", .routine⟩
theorem rule_a758dd9a3a8e_22 (e : Evidence) :
    completed check_a758dd9a3a8e_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_a758dd9a3a8e_22.scope = .yes ∧
    e.identity check_a758dd9a3a8e_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a758dd9a3a8e_22.office check_a758dd9a3a8e_22.task = .yes ∧
    e.recorded check_a758dd9a3a8e_22.office check_a758dd9a3a8e_22.task = .yes ∧ routeCheck check_a758dd9a3a8e_22.route e = .yes :=
  completed_iff check_a758dd9a3a8e_22 e
example : tests check_a758dd9a3a8e_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第二十四条（节选）　北海银滩核心保护区内经营服务网点的设置，由北海市商务主管部门会同北海市城乡规划主管部门统一规划布局，并与周围景物、景观相协调。
指定主体共同办理的核对
-/
def check_a758dd9a3a8e_24 : Rule :=
  ⟨"北海银滩核心保护区内经营服务网点的设置，由", "北海市商务主管部门", "会同北海市城乡规划主管部门统一规划布局，并与周围景物、景观相协调", .coordination⟩
theorem rule_a758dd9a3a8e_24 (e : Evidence) :
    completed check_a758dd9a3a8e_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_a758dd9a3a8e_24.scope = .yes ∧
    e.identity check_a758dd9a3a8e_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a758dd9a3a8e_24.office check_a758dd9a3a8e_24.task = .yes ∧
    e.recorded check_a758dd9a3a8e_24.office check_a758dd9a3a8e_24.task = .yes ∧ routeCheck check_a758dd9a3a8e_24.route e = .yes :=
  completed_iff check_a758dd9a3a8e_24 e
example : tests check_a758dd9a3a8e_24 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第三十八条（节选）　本条例具体应用中的问题，由自治区市场监督管理部门负责解释。
指定主体实际经办的核对
-/
def check_1249672d3bd7_38 : Rule :=
  ⟨"本条例具体应用中的问题，由", "自治区市场监督管理部门", "负责解释", .routine⟩
theorem rule_1249672d3bd7_38 (e : Evidence) :
    completed check_1249672d3bd7_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_1249672d3bd7_38.scope = .yes ∧
    e.identity check_1249672d3bd7_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1249672d3bd7_38.office check_1249672d3bd7_38.task = .yes ∧
    e.recorded check_1249672d3bd7_38.office check_1249672d3bd7_38.task = .yes ∧ routeCheck check_1249672d3bd7_38.route e = .yes :=
  completed_iff check_1249672d3bd7_38 e
example : tests check_1249672d3bd7_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第十三条（节选）　古树名木由古树名木主管部门组织有关专家鉴定，并将鉴定结果予以公示。
指定主体实际经办的核对
-/
def check_84cb87b14cc1_13 : Rule :=
  ⟨"古树名木由", "古树名木主管部门", "组织有关专家鉴定，并将鉴定结果予以公示", .routine⟩
theorem rule_84cb87b14cc1_13 (e : Evidence) :
    completed check_84cb87b14cc1_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_84cb87b14cc1_13.scope = .yes ∧
    e.identity check_84cb87b14cc1_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_84cb87b14cc1_13.office check_84cb87b14cc1_13.task = .yes ∧
    e.recorded check_84cb87b14cc1_13.office check_84cb87b14cc1_13.task = .yes ∧ routeCheck check_84cb87b14cc1_13.route e = .yes :=
  completed_iff check_84cb87b14cc1_13 e
example : tests check_84cb87b14cc1_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第二十条（节选）　古树名木的日常养护费用由政府承担。
指定主体实际经办的核对
-/
def check_84cb87b14cc1_20 : Rule :=
  ⟨"古树名木的日常养护费用由", "政府", "承担", .routine⟩
theorem rule_84cb87b14cc1_20 (e : Evidence) :
    completed check_84cb87b14cc1_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_84cb87b14cc1_20.scope = .yes ∧
    e.identity check_84cb87b14cc1_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_84cb87b14cc1_20.office check_84cb87b14cc1_20.task = .yes ∧
    e.recorded check_84cb87b14cc1_20.office check_84cb87b14cc1_20.task = .yes ∧ routeCheck check_84cb87b14cc1_20.route e = .yes :=
  completed_iff check_84cb87b14cc1_20 e
example : tests check_84cb87b14cc1_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第二十五条（节选）　保护牌由自治区人民政府统一制定式样和编号。
指定主体实际经办的核对
-/
def check_84cb87b14cc1_25 : Rule :=
  ⟨"保护牌由", "自治区人民政府", "统一制定式样和编号", .routine⟩
theorem rule_84cb87b14cc1_25 (e : Evidence) :
    completed check_84cb87b14cc1_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_84cb87b14cc1_25.scope = .yes ∧
    e.identity check_84cb87b14cc1_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_84cb87b14cc1_25.office check_84cb87b14cc1_25.task = .yes ∧
    e.recorded check_84cb87b14cc1_25.office check_84cb87b14cc1_25.task = .yes ∧ routeCheck check_84cb87b14cc1_25.route e = .yes :=
  completed_iff check_84cb87b14cc1_25 e
example : tests check_84cb87b14cc1_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第三十二条（节选）　古树名木保护与文物保护相关时，由古树名木主管部门和文物主管部门共同制定保护措施。
指定主体共同办理的核对
-/
def check_84cb87b14cc1_32 : Rule :=
  ⟨"古树名木保护与文物保护相关时，由", "古树名木主管部门和文物主管部门", "共同制定保护措施", .coordination⟩
theorem rule_84cb87b14cc1_32 (e : Evidence) :
    completed check_84cb87b14cc1_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_84cb87b14cc1_32.scope = .yes ∧
    e.identity check_84cb87b14cc1_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_84cb87b14cc1_32.office check_84cb87b14cc1_32.task = .yes ∧
    e.recorded check_84cb87b14cc1_32.office check_84cb87b14cc1_32.task = .yes ∧ routeCheck check_84cb87b14cc1_32.route e = .yes :=
  completed_iff check_84cb87b14cc1_32 e
example : tests check_84cb87b14cc1_32 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第五条（节选）　自治区人民政府司法行政部门负责本行政区域的司法鉴定活动的监督管理工作。
指定主体实际经办的核对
-/
def check_31a6894971ec_5 : Rule :=
  ⟨"自治区人民政府司法行政部门", "自治区人民政府司法行政部门", "负责本行政区域的司法鉴定活动的监督管理工作", .routine⟩
theorem rule_31a6894971ec_5 (e : Evidence) :
    completed check_31a6894971ec_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_31a6894971ec_5.scope = .yes ∧
    e.identity check_31a6894971ec_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_31a6894971ec_5.office check_31a6894971ec_5.task = .yes ∧
    e.recorded check_31a6894971ec_5.office check_31a6894971ec_5.task = .yes ∧ routeCheck check_31a6894971ec_5.route e = .yes :=
  completed_iff check_31a6894971ec_5 e
example : tests check_31a6894971ec_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会听取和审议专项工作报告条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282238f56420
原文节选
第十一条（节选）　具体工作由有关专门委员会或者工作机构负责实施。
指定主体实际经办的核对
-/
def check_4bcaa70420bf_11 : Rule :=
  ⟨"具体工作由", "有关专门委员会或者工作机构", "负责实施", .routine⟩
theorem rule_4bcaa70420bf_11 (e : Evidence) :
    completed check_4bcaa70420bf_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_4bcaa70420bf_11.scope = .yes ∧
    e.identity check_4bcaa70420bf_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4bcaa70420bf_11.office check_4bcaa70420bf_11.task = .yes ∧
    e.recorded check_4bcaa70420bf_11.office check_4bcaa70420bf_11.task = .yes ∧ routeCheck check_4bcaa70420bf_11.route e = .yes :=
  completed_iff check_4bcaa70420bf_11 e
example : tests check_4bcaa70420bf_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ec3030d5dc3
原文节选
第五条（节选）　公民、法人和其他组织向常委会提出执法检查项目的建议，由办事机构分送有关专门委员会或者工作机构进行研究后提出意见。
指定主体实际经办的核对
-/
def check_8472b5f24357_5 : Rule :=
  ⟨"公民、法人和其他组织向常委会提出执法检查项目的建议，由", "办事机构分送有关专门委员会或者工作机构", "进行研究后提出意见", .routine⟩
theorem rule_8472b5f24357_5 (e : Evidence) :
    completed check_8472b5f24357_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_8472b5f24357_5.scope = .yes ∧
    e.identity check_8472b5f24357_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8472b5f24357_5.office check_8472b5f24357_5.task = .yes ∧
    e.recorded check_8472b5f24357_5.office check_8472b5f24357_5.task = .yes ∧ routeCheck check_8472b5f24357_5.route e = .yes :=
  completed_iff check_8472b5f24357_5 e
example : tests check_8472b5f24357_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第十二条（节选）　两个以上的制定机关联合制定的规范性文件，由牵头制定机关负责报送备案。
指定主体实际经办的核对
-/
def check_e2d3e0481cbb_12 : Rule :=
  ⟨"两个以上的制定机关联合制定的规范性文件，由", "牵头制定机关", "负责报送备案", .routine⟩
theorem rule_e2d3e0481cbb_12 (e : Evidence) :
    completed check_e2d3e0481cbb_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_e2d3e0481cbb_12.scope = .yes ∧
    e.identity check_e2d3e0481cbb_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e2d3e0481cbb_12.office check_e2d3e0481cbb_12.task = .yes ∧
    e.recorded check_e2d3e0481cbb_12.office check_e2d3e0481cbb_12.task = .yes ∧ routeCheck check_e2d3e0481cbb_12.route e = .yes :=
  completed_iff check_e2d3e0481cbb_12 e
example : tests check_e2d3e0481cbb_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第二十五条（节选）　备案审查工作机构对备案登记的规范性文件进行主动审查，并自备案登记之日起五个工作日内，按照职责分工，分送相关专工委开展同步审查。
指定主体实际经办的核对
-/
def check_e2d3e0481cbb_25 : Rule :=
  ⟨"备案审查工作机构", "备案审查工作机构", "对备案登记的规范性文件进行主动审查，并自备案登记之日起五个工作日内，按照职责分工，分送相关专工委开展同步审查", .routine⟩
theorem rule_e2d3e0481cbb_25 (e : Evidence) :
    completed check_e2d3e0481cbb_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_e2d3e0481cbb_25.scope = .yes ∧
    e.identity check_e2d3e0481cbb_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e2d3e0481cbb_25.office check_e2d3e0481cbb_25.task = .yes ∧
    e.recorded check_e2d3e0481cbb_25.office check_e2d3e0481cbb_25.task = .yes ∧ routeCheck check_e2d3e0481cbb_25.route e = .yes :=
  completed_iff check_e2d3e0481cbb_25 e
example : tests check_e2d3e0481cbb_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第三十一条（节选）　经沟通研究不能形成一致意见的，由备案审查工作机构向人民代表大会常务委员会主任会议报告。
指定主体实际经办的核对
-/
def check_e2d3e0481cbb_31 : Rule :=
  ⟨"经沟通研究不能形成一致意见的，由", "备案审查工作机构", "向人民代表大会常务委员会主任会议报告", .routine⟩
theorem rule_e2d3e0481cbb_31 (e : Evidence) :
    completed check_e2d3e0481cbb_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_e2d3e0481cbb_31.scope = .yes ∧
    e.identity check_e2d3e0481cbb_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e2d3e0481cbb_31.office check_e2d3e0481cbb_31.task = .yes ∧
    e.recorded check_e2d3e0481cbb_31.office check_e2d3e0481cbb_31.task = .yes ∧ routeCheck check_e2d3e0481cbb_31.route e = .yes :=
  completed_iff check_e2d3e0481cbb_31 e
example : tests check_e2d3e0481cbb_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第二条（节选）　设区的市的人民代表大会的代表，由县、自治县、不设区的市、市辖区的人民代表大会选举。
指定主体实际经办的核对
-/
def check_d618a471594d_2 : Rule :=
  ⟨"设区的市的人民代表大会的代表，由", "县、自治县、不设区的市、市辖区的人民代表大会", "选举", .routine⟩
theorem rule_d618a471594d_2 (e : Evidence) :
    completed check_d618a471594d_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_d618a471594d_2.scope = .yes ∧
    e.identity check_d618a471594d_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d618a471594d_2.office check_d618a471594d_2.task = .yes ∧
    e.recorded check_d618a471594d_2.office check_d618a471594d_2.task = .yes ∧ routeCheck check_d618a471594d_2.route e = .yes :=
  completed_iff check_d618a471594d_2 e
example : tests check_d618a471594d_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第六条（节选）　自治区、设区的市的人民代表大会常务委员会主持本级人民代表大会代表的选举。
指定主体实际经办的核对
-/
def check_d618a471594d_6 : Rule :=
  ⟨"自治区、设区的市的人民代表大会常务委员会", "自治区、设区的市的人民代表大会常务委员会", "主持本级人民代表大会代表的选举", .routine⟩
theorem rule_d618a471594d_6 (e : Evidence) :
    completed check_d618a471594d_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_d618a471594d_6.scope = .yes ∧
    e.identity check_d618a471594d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d618a471594d_6.office check_d618a471594d_6.task = .yes ∧
    e.recorded check_d618a471594d_6.office check_d618a471594d_6.task = .yes ∧ routeCheck check_d618a471594d_6.route e = .yes :=
  completed_iff check_d618a471594d_6 e
example : tests check_d618a471594d_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第十三条（节选）　各级人民代表大会代表名额，由本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
指定主体实际经办的核对
-/
def check_d618a471594d_13 : Rule :=
  ⟨"各级人民代表大会代表名额，由", "本级人民代表大会常务委员会或者本级选举委员会", "根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配", .routine⟩
theorem rule_d618a471594d_13 (e : Evidence) :
    completed check_d618a471594d_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_d618a471594d_13.scope = .yes ∧
    e.identity check_d618a471594d_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d618a471594d_13.office check_d618a471594d_13.task = .yes ∧
    e.recorded check_d618a471594d_13.office check_d618a471594d_13.task = .yes ∧ routeCheck check_d618a471594d_13.route e = .yes :=
  completed_iff check_d618a471594d_13 e
example : tests check_d618a471594d_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第四十二条（节选）　县级以上的地方各级人民代表大会选举上一级人民代表大会代表时，由各该级人民代表大会主席团主持。
指定主体实际经办的核对
-/
def check_d618a471594d_42 : Rule :=
  ⟨"县级以上的地方各级人民代表大会选举上一级人民代表大会代表时，由", "各该级人民代表大会主席团", "主持", .routine⟩
theorem rule_d618a471594d_42 (e : Evidence) :
    completed check_d618a471594d_42 e = true ↔ e.sameMatter = true ∧ e.conditions check_d618a471594d_42.scope = .yes ∧
    e.identity check_d618a471594d_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d618a471594d_42.office check_d618a471594d_42.task = .yes ∧
    e.recorded check_d618a471594d_42.office check_d618a471594d_42.task = .yes ∧ routeCheck check_d618a471594d_42.route e = .yes :=
  completed_iff check_d618a471594d_42 e
example : tests check_d618a471594d_42 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第四十七条（节选）　选举结果由选举委员会或者人民代表大会主席团根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和本实施细则的规定，确定是否有效，并予以宣布。
指定主体实际经办的核对
-/
def check_d618a471594d_47 : Rule :=
  ⟨"选举结果由", "选举委员会或者人民代表大会主席团", "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和本实施细则的规定，确定是否有效，并予以宣布", .routine⟩
theorem rule_d618a471594d_47 (e : Evidence) :
    completed check_d618a471594d_47 e = true ↔ e.sameMatter = true ∧ e.conditions check_d618a471594d_47.scope = .yes ∧
    e.identity check_d618a471594d_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d618a471594d_47.office check_d618a471594d_47.task = .yes ∧
    e.recorded check_d618a471594d_47.office check_d618a471594d_47.task = .yes ∧ routeCheck check_d618a471594d_47.route e = .yes :=
  completed_iff check_d618a471594d_47 e
example : tests check_d618a471594d_47 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第二十七条（节选）　市场监督管理部门和其他有关行政主管部门、行业组织共同推进合同信用建设，建立合同履约信息公示系统,倡导诚信经营，推广合同示范文本，规范合同格式条款的使用，引导合同提供方自愿参加守合同重信用公示活动。
指定主体共同办理的核对
-/
def check_27510068e21b_27 : Rule :=
  ⟨"市场监督管理部门和其他有关行政主管部门、行业组织", "市场监督管理部门和其他有关行政主管部门、行业组织", "共同推进合同信用建设，建立合同履约信息公示系统,倡导诚信经营，推广合同示范文本，规范合同格式条款的使用，引导合同提供方自愿参加守合同重信用公示活动", .coordination⟩
theorem rule_27510068e21b_27 (e : Evidence) :
    completed check_27510068e21b_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_27510068e21b_27.scope = .yes ∧
    e.identity check_27510068e21b_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_27510068e21b_27.office check_27510068e21b_27.task = .yes ∧
    e.recorded check_27510068e21b_27.office check_27510068e21b_27.task = .yes ∧ routeCheck check_27510068e21b_27.route e = .yes :=
  completed_iff check_27510068e21b_27 e
example : tests check_27510068e21b_27 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第五条（节选）　自治区、设区的市人民政府生态环境主管部门对本行政区域固体废物污染环境防治工作实施统一监督管理，指导其他有关部门做好固体废物污染环境防治的监督管理工作。
指定主体实际经办的核对
-/
def check_1bb91f5e4999_5 : Rule :=
  ⟨"自治区、设区的市人民政府生态环境主管部门", "自治区、设区的市人民政府生态环境主管部门", "对本行政区域固体废物污染环境防治工作实施统一监督管理，指导其他有关部门做好固体废物污染环境防治的监督管理工作", .routine⟩
theorem rule_1bb91f5e4999_5 (e : Evidence) :
    completed check_1bb91f5e4999_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_1bb91f5e4999_5.scope = .yes ∧
    e.identity check_1bb91f5e4999_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1bb91f5e4999_5.office check_1bb91f5e4999_5.task = .yes ∧
    e.recorded check_1bb91f5e4999_5.office check_1bb91f5e4999_5.task = .yes ∧ routeCheck check_1bb91f5e4999_5.route e = .yes :=
  completed_iff check_1bb91f5e4999_5 e
example : tests check_1bb91f5e4999_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第六条（节选）　村（居）民委员会协助、配合人民政府及其有关部门开展固体废物污染环境防治工作，引导村（居）民做好生活垃圾分类投放和减量等工作，并将其纳入村（居）民公约。
指定主体实际经办的核对
-/
def check_1bb91f5e4999_6 : Rule :=
  ⟨"村（居）民委员会协助、配合人民政府及其有关部门", "村（居）民委员会协助、配合人民政府及其有关部门", "开展固体废物污染环境防治工作，引导村（居）民做好生活垃圾分类投放和减量等工作，并将其纳入村（居）民公约", .routine⟩
theorem rule_1bb91f5e4999_6 (e : Evidence) :
    completed check_1bb91f5e4999_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_1bb91f5e4999_6.scope = .yes ∧
    e.identity check_1bb91f5e4999_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1bb91f5e4999_6.office check_1bb91f5e4999_6.task = .yes ∧
    e.recorded check_1bb91f5e4999_6.office check_1bb91f5e4999_6.task = .yes ∧ routeCheck check_1bb91f5e4999_6.route e = .yes :=
  completed_iff check_1bb91f5e4999_6 e
example : tests check_1bb91f5e4999_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第四十八条（节选）　设区的市、县级人民政府根据固体废物污染环境防治相关专项规划的要求，制定实施方案，确定和调整各类固体废物污染环境防治基础设施年度建设用地需求安排，明确选址和建设时间，并与建设用地供应计划相衔接。
指定主体实际经办的核对
-/
def check_1bb91f5e4999_48 : Rule :=
  ⟨"设区的市、县级人民政府", "设区的市、县级人民政府", "根据固体废物污染环境防治相关专项规划的要求，制定实施方案，确定和调整各类固体废物污染环境防治基础设施年度建设用地需求安排，明确选址和建设时间，并与建设用地供应计划相衔接", .routine⟩
theorem rule_1bb91f5e4999_48 (e : Evidence) :
    completed check_1bb91f5e4999_48 e = true ↔ e.sameMatter = true ∧ e.conditions check_1bb91f5e4999_48.scope = .yes ∧
    e.identity check_1bb91f5e4999_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1bb91f5e4999_48.office check_1bb91f5e4999_48.task = .yes ∧
    e.recorded check_1bb91f5e4999_48.office check_1bb91f5e4999_48.task = .yes ∧ routeCheck check_1bb91f5e4999_48.route e = .yes :=
  completed_iff check_1bb91f5e4999_48 e
example : tests check_1bb91f5e4999_48 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第十一条（节选）　土地山林水利权属纠纷经村民委员会、居民委员会或者人民调解委员会调解不能达成协议的，由乡镇人民政府组织调解。
指定主体实际经办的核对
-/
def check_edea94233596_11 : Rule :=
  ⟨"土地山林水利权属纠纷经村民委员会、居民委员会或者人民调解委员会调解不能达成协议的，由", "乡镇人民政府", "组织调解", .routine⟩
theorem rule_edea94233596_11 (e : Evidence) :
    completed check_edea94233596_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_edea94233596_11.scope = .yes ∧
    e.identity check_edea94233596_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_edea94233596_11.office check_edea94233596_11.task = .yes ∧
    e.recorded check_edea94233596_11.office check_edea94233596_11.task = .yes ∧ routeCheck check_edea94233596_11.route e = .yes :=
  completed_iff check_edea94233596_11 e
example : tests check_edea94233596_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第十六条（节选）　个人之间、个人与单位之间发生的林木、林地权属纠纷，由乡镇人民政府或者县级人民政府处理。
指定主体实际经办的核对
-/
def check_edea94233596_16 : Rule :=
  ⟨"个人之间、个人与单位之间发生的林木、林地权属纠纷，由", "乡镇人民政府或者县级人民政府", "处理", .routine⟩
theorem rule_edea94233596_16 (e : Evidence) :
    completed check_edea94233596_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_edea94233596_16.scope = .yes ∧
    e.identity check_edea94233596_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_edea94233596_16.office check_edea94233596_16.task = .yes ∧
    e.recorded check_edea94233596_16.office check_edea94233596_16.task = .yes ∧ routeCheck check_edea94233596_16.route e = .yes :=
  completed_iff check_edea94233596_16 e
example : tests check_edea94233596_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第十八条（节选）　跨乡镇或者跨县行政区域的土地、山林和水利工程权属纠纷，由权属纠纷当事人各方共同的上一级人民政府处理。
指定主体实际经办的核对
-/
def check_edea94233596_18 : Rule :=
  ⟨"跨乡镇或者跨县行政区域的土地、山林和水利工程权属纠纷，由", "权属纠纷当事人各方共同的上一级人民政府", "处理", .routine⟩
theorem rule_edea94233596_18 (e : Evidence) :
    completed check_edea94233596_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_edea94233596_18.scope = .yes ∧
    e.identity check_edea94233596_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_edea94233596_18.office check_edea94233596_18.task = .yes ∧
    e.recorded check_edea94233596_18.office check_edea94233596_18.task = .yes ∧ routeCheck check_edea94233596_18.route e = .yes :=
  completed_iff check_edea94233596_18 e
example : tests check_edea94233596_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第三十七条（节选）　权属纠纷当事人对自己提出的权属主张有责任提供证据。
指定主体实际经办的核对
-/
def check_edea94233596_37 : Rule :=
  ⟨"权属纠纷当事人", "权属纠纷当事人", "对自己提出的权属主张有责任提供证据", .routine⟩
theorem rule_edea94233596_37 (e : Evidence) :
    completed check_edea94233596_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_edea94233596_37.scope = .yes ∧
    e.identity check_edea94233596_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_edea94233596_37.office check_edea94233596_37.task = .yes ∧
    e.recorded check_edea94233596_37.office check_edea94233596_37.task = .yes ∧ routeCheck check_edea94233596_37.route e = .yes :=
  completed_iff check_edea94233596_37 e
example : tests check_edea94233596_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第四条（节选）　自然资源行政主管部门依照土地管理法律、法规行使土地监察职权。
指定主体实际经办的核对
-/
def check_0955e979829f_4 : Rule :=
  ⟨"自然资源行政主管部门", "自然资源行政主管部门", "依照土地管理法律、法规行使土地监察职权", .routine⟩
theorem rule_0955e979829f_4 (e : Evidence) :
    completed check_0955e979829f_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_0955e979829f_4.scope = .yes ∧
    e.identity check_0955e979829f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0955e979829f_4.office check_0955e979829f_4.task = .yes ∧
    e.recorded check_0955e979829f_4.office check_0955e979829f_4.task = .yes ∧ routeCheck check_0955e979829f_4.route e = .yes :=
  completed_iff check_0955e979829f_4 e
example : tests check_0955e979829f_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第十五条（节选）　自然资源行政主管部门对土地监察工作实行目标管理责任制度，纳入自然资源管理工作的目标考核体系。
指定主体实际经办的核对
-/
def check_0955e979829f_15 : Rule :=
  ⟨"自然资源行政主管部门", "自然资源行政主管部门", "对土地监察工作实行目标管理责任制度，纳入自然资源管理工作的目标考核体系", .routine⟩
theorem rule_0955e979829f_15 (e : Evidence) :
    completed check_0955e979829f_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_0955e979829f_15.scope = .yes ∧
    e.identity check_0955e979829f_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0955e979829f_15.office check_0955e979829f_15.task = .yes ∧
    e.recorded check_0955e979829f_15.office check_0955e979829f_15.task = .yes ∧ routeCheck check_0955e979829f_15.route e = .yes :=
  completed_iff check_0955e979829f_15 e
example : tests check_0955e979829f_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第三十七条（节选）　本条例具体应用中的问题，由自治区自然资源行政主管部门负责解释。
指定主体实际经办的核对
-/
def check_0955e979829f_37 : Rule :=
  ⟨"本条例具体应用中的问题，由", "自治区自然资源行政主管部门", "负责解释", .routine⟩
theorem rule_0955e979829f_37 (e : Evidence) :
    completed check_0955e979829f_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_0955e979829f_37.scope = .yes ∧
    e.identity check_0955e979829f_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0955e979829f_37.office check_0955e979829f_37.task = .yes ∧
    e.recorded check_0955e979829f_37.office check_0955e979829f_37.task = .yes ∧ routeCheck check_0955e979829f_37.route e = .yes :=
  completed_iff check_0955e979829f_37 e
example : tests check_0955e979829f_37 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第二十条（节选）　农村村民建住宅经批准占用耕地的，由县级人民政府依法落实占补平衡。
指定主体实际经办的核对
-/
def check_0cca74435909_20 : Rule :=
  ⟨"农村村民建住宅经批准占用耕地的，由", "县级人民政府", "依法落实占补平衡", .routine⟩
theorem rule_0cca74435909_20 (e : Evidence) :
    completed check_0cca74435909_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_0cca74435909_20.scope = .yes ∧
    e.identity check_0cca74435909_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0cca74435909_20.office check_0cca74435909_20.task = .yes ∧
    e.recorded check_0cca74435909_20.office check_0cca74435909_20.task = .yes ∧ routeCheck check_0cca74435909_20.route e = .yes :=
  completed_iff check_0cca74435909_20 e
example : tests check_0cca74435909_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第二十三条（节选）　耕地遭到破坏，需要对破坏程度进行鉴定的，由自治区或者设区的市人民政府自然资源、农业农村和生态环境主管部门按照职责和规定的程序组织鉴定。
指定主体实际经办的核对
-/
def check_0cca74435909_23 : Rule :=
  ⟨"耕地遭到破坏，需要对破坏程度进行鉴定的，由", "自治区或者设区的市人民政府自然资源、农业农村和生态环境主管部门", "按照职责和规定的程序组织鉴定", .routine⟩
theorem rule_0cca74435909_23 (e : Evidence) :
    completed check_0cca74435909_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_0cca74435909_23.scope = .yes ∧
    e.identity check_0cca74435909_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0cca74435909_23.office check_0cca74435909_23.task = .yes ∧
    e.recorded check_0cca74435909_23.office check_0cca74435909_23.task = .yes ∧ routeCheck check_0cca74435909_23.route e = .yes :=
  completed_iff check_0cca74435909_23 e
example : tests check_0cca74435909_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第二十七条（节选）　土地复垦费缴纳标准由自治区人民政府发展改革主管部门会同财政、自然资源等主管部门根据国家有关规定制定。
指定主体共同办理的核对
-/
def check_0cca74435909_27 : Rule :=
  ⟨"土地复垦费缴纳标准由", "自治区人民政府发展改革主管部门", "会同财政、自然资源等主管部门根据国家有关规定制定", .coordination⟩
theorem rule_0cca74435909_27 (e : Evidence) :
    completed check_0cca74435909_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_0cca74435909_27.scope = .yes ∧
    e.identity check_0cca74435909_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0cca74435909_27.office check_0cca74435909_27.task = .yes ∧
    e.recorded check_0cca74435909_27.office check_0cca74435909_27.task = .yes ∧ routeCheck check_0cca74435909_27.route e = .yes :=
  completed_iff check_0cca74435909_27 e
example : tests check_0cca74435909_27 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第三十五条（节选）　征收集体建设用地、集体未利用地的补偿标准，由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_0cca74435909_35 : Rule :=
  ⟨"征收集体建设用地、集体未利用地的补偿标准，由", "自治区人民政府", "制定", .routine⟩
theorem rule_0cca74435909_35 (e : Evidence) :
    completed check_0cca74435909_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_0cca74435909_35.scope = .yes ∧
    e.identity check_0cca74435909_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0cca74435909_35.office check_0cca74435909_35.task = .yes ∧
    e.recorded check_0cca74435909_35.office check_0cca74435909_35.task = .yes ∧ routeCheck check_0cca74435909_35.route e = .yes :=
  completed_iff check_0cca74435909_35 e
example : tests check_0cca74435909_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第四十六条（节选）　土地闲置费的征收标准由自治区人民政府发展改革主管部门会同同级财政、自然资源等主管部门制定，根据经济社会发展情况适时调整。
指定主体共同办理的核对
-/
def check_0cca74435909_46 : Rule :=
  ⟨"土地闲置费的征收标准由", "自治区人民政府发展改革主管部门", "会同同级财政、自然资源等主管部门制定，根据经济社会发展情况适时调整", .coordination⟩
theorem rule_0cca74435909_46 (e : Evidence) :
    completed check_0cca74435909_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_0cca74435909_46.scope = .yes ∧
    e.identity check_0cca74435909_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0cca74435909_46.office check_0cca74435909_46.task = .yes ∧
    e.recorded check_0cca74435909_46.office check_0cca74435909_46.task = .yes ∧ routeCheck check_0cca74435909_46.route e = .yes :=
  completed_iff check_0cca74435909_46 e
example : tests check_0cca74435909_46 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
