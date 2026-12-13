import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第八条（节选）　县级以上人民政府应当在本级财政预算中安排经费，
在字限定与同案行为核对
-/
def check_eff5ff5e8164_8 : Rule :=
  ⟨"县级以上人民政府", false, .setting, "本级财政预算中", "安排", "经费"⟩
theorem rule_eff5ff5e8164_8 (e : Evidence) :
    review check_eff5ff5e8164_8 e = .matched ↔ confirmed check_eff5ff5e8164_8 e :=
  matched_iff check_eff5ff5e8164_8 e
example : tests check_eff5ff5e8164_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《广西壮族自治区人民代表大会代表议案工作规则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b17f33b2
原文节选
第十一条（节选）　代表联名提出议案，领衔代表应当向参加联名附议的代表提供议案文本，
向字限定与同案行为核对
-/
def check_e269e9779c04_11 : Rule :=
  ⟨"代表联名提出议案，领衔代表", false, .toward, "参加联名附议的代表", "提供", "议案文本"⟩
theorem rule_e269e9779c04_11 (e : Evidence) :
    review check_e269e9779c04_11 e = .matched ↔ confirmed check_e269e9779c04_11 e :=
  matched_iff check_e269e9779c04_11 e
example : tests check_e269e9779c04_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第三十三条（节选）　人力资源和社会保障部门应当对工资集体合同进行合法性审查，
对字限定与同案行为核对
-/
def check_666f3d3ea3ae_33 : Rule :=
  ⟨"人力资源和社会保障部门", false, .regarding, "工资集体合同", "进行", "合法性审查"⟩
theorem rule_666f3d3ea3ae_33 (e : Evidence) :
    review check_666f3d3ea3ae_33 e = .matched ↔ confirmed check_666f3d3ea3ae_33 e :=
  matched_iff check_666f3d3ea3ae_33 e
example : tests check_666f3d3ea3ae_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第二十八条（节选）　县级人民政府应当将农村公路灾害抢修资金纳入本级财政预算，
将字限定与同案行为核对
-/
def check_b794883fe0ab_28 : Rule :=
  ⟨"县级人民政府", false, .object, "农村公路灾害抢修资金", "纳入", "本级财政预算"⟩
theorem rule_b794883fe0ab_28 (e : Evidence) :
    review check_b794883fe0ab_28 e = .matched ↔ confirmed check_b794883fe0ab_28 e :=
  matched_iff check_b794883fe0ab_28 e
example : tests check_b794883fe0ab_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第十八条（节选）　地方金融监督管理部门应当对地方金融组织的业务活动及其风险状况进行非现场监督管理，
对字限定与同案行为核对
-/
def check_5d3eb1b531dd_18 : Rule :=
  ⟨"地方金融监督管理部门", false, .regarding, "地方金融组织的业务活动及其风险状况", "进行", "非现场监督管理"⟩
theorem rule_5d3eb1b531dd_18 (e : Evidence) :
    review check_5d3eb1b531dd_18 e = .matched ↔ confirmed check_5d3eb1b531dd_18 e :=
  matched_iff check_5d3eb1b531dd_18 e
example : tests check_5d3eb1b531dd_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第十条（节选）　单位和个人使用全民所有的水域、滩涂从事养殖生产的，应当向所在地县级以上人民政府渔业行政主管部门提出申请，
向字限定与同案行为核对
-/
def check_c58b2087891c_10 : Rule :=
  ⟨"单位和个人使用全民所有的水域、滩涂从事养殖生产的，", false, .toward, "所在地县级以上人民政府渔业行政主管部门", "提出", "申请"⟩
theorem rule_c58b2087891c_10 (e : Evidence) :
    review check_c58b2087891c_10 e = .matched ↔ confirmed check_c58b2087891c_10 e :=
  matched_iff check_c58b2087891c_10 e
example : tests check_c58b2087891c_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门应当向社会公布联系方式，
向字限定与同案行为核对
-/
def check_1f21668d2bba_31 : Rule :=
  ⟨"县级以上人民政府及其有关部门", false, .toward, "社会", "公布", "联系方式"⟩
theorem rule_1f21668d2bba_31 (e : Evidence) :
    review check_1f21668d2bba_31 e = .matched ↔ confirmed check_1f21668d2bba_31 e :=
  matched_iff check_1f21668d2bba_31 e
example : tests check_1f21668d2bba_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第三十三条（节选）　县级以上人民政府及其有关部门应当对收集和监测到的信息进行分析判断，
对字限定与同案行为核对
-/
def check_1f21668d2bba_33 : Rule :=
  ⟨"县级以上人民政府及其有关部门", false, .regarding, "收集和监测到的信息", "进行", "分析判断"⟩
theorem rule_1f21668d2bba_33 (e : Evidence) :
    review check_1f21668d2bba_33 e = .matched ↔ confirmed check_1f21668d2bba_33 e :=
  matched_iff check_1f21668d2bba_33 e
example : tests check_1f21668d2bba_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第二十六条（节选）　业主收到施工单位向其提交的建设工程竣工报告后，对符合竣工验收条件的工程，应当在20日内组织勘察、设计、施工、监理等有关单位进行竣工验收。
在字限定与同案行为核对
-/
def check_e8d6f1c2289c_26 : Rule :=
  ⟨"业主收到施工单位向其提交的建设工程竣工报告后，对符合竣工验收条件的工程，", false, .setting, "20日内", "组织", "勘察、设计、施工、监理等有关单位进行竣工验收"⟩
theorem rule_e8d6f1c2289c_26 (e : Evidence) :
    review check_e8d6f1c2289c_26 e = .matched ↔ confirmed check_e8d6f1c2289c_26 e :=
  matched_iff check_e8d6f1c2289c_26 e
example : tests check_e8d6f1c2289c_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第二十二条（节选）　漓江流域国民经济和社会发展规划的编制、重大建设项目的布局，应当与漓江流域水资源条件相适应，
与字限定与同案行为核对
-/
def check_7f50d9566151_22 : Rule :=
  ⟨"漓江流域国民经济和社会发展规划的编制、重大建设项目的布局，", false, .withParty, "漓江流域水资源条件", "相适应", ""⟩
theorem rule_7f50d9566151_22 (e : Evidence) :
    review check_7f50d9566151_22 e = .matched ↔ confirmed check_7f50d9566151_22 e :=
  matched_iff check_7f50d9566151_22 e
example : tests check_7f50d9566151_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第三十一条（节选）　漓江流域市、县人民政府有关部门应当对流域的水质状况进行定期监测，
对字限定与同案行为核对
-/
def check_7f50d9566151_31 : Rule :=
  ⟨"漓江流域市、县人民政府有关部门", false, .regarding, "流域的水质状况", "进行", "定期监测"⟩
theorem rule_7f50d9566151_31 (e : Evidence) :
    review check_7f50d9566151_31 e = .matched ↔ confirmed check_7f50d9566151_31 e :=
  matched_iff check_7f50d9566151_31 e
example : tests check_7f50d9566151_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第七十八条（节选）　物业服务人应当对物业管理区域内的天面、外墙、楼梯间等易于发生安全风险的设施设备和公共区域加强日常巡查，
对字限定与同案行为核对
-/
def check_d2c63f5fc350_78 : Rule :=
  ⟨"物业服务人", false, .regarding, "物业管理区域内的天面、外墙、楼梯间等易于发生安全风险的设施设备和公共区域", "加强", "日常巡查"⟩
theorem rule_d2c63f5fc350_78 (e : Evidence) :
    review check_d2c63f5fc350_78 e = .matched ↔ confirmed check_d2c63f5fc350_78 e :=
  matched_iff check_d2c63f5fc350_78 e
example : tests check_d2c63f5fc350_78 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第四十一条（节选）　社区矫正机构应当对接受社区矫正的未成年人进行教育、感化、挽救，
对字限定与同案行为核对
-/
def check_7fb4ee274020_41 : Rule :=
  ⟨"社区矫正机构", false, .regarding, "接受社区矫正的未成年人", "进行", "教育、感化、挽救"⟩
theorem rule_7fb4ee274020_41 (e : Evidence) :
    review check_7fb4ee274020_41 e = .matched ↔ confirmed check_7fb4ee274020_41 e :=
  matched_iff check_7fb4ee274020_41 e
example : tests check_7fb4ee274020_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
