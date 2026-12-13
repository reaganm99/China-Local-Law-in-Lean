import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第二十一条（节选）　归侨、侨眷申请出境，有关主管部门应在规定的期限内审批。
单字义务词与主语或事项与履行记录
-/
def check_0bada2df6129_21 : Rule :=
  ⟨"归侨、侨眷申请出境，有关主管部门", .subject, "应在规定的期限内审批"⟩
theorem rule_0bada2df6129_21 (e : Evidence) :
    review check_0bada2df6129_21 e = .supports ↔ e.scope check_0bada2df6129_21.lead = .yes ∧
      e.subject check_0bada2df6129_21.lead = .yes ∧ frameMatches check_0bada2df6129_21 e = .yes ∧ e.excepted = .no ∧
      found check_0bada2df6129_21 e true = true ∧ found check_0bada2df6129_21 e false = false :=
  support_iff check_0bada2df6129_21 e
example : tests check_0bada2df6129_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第七条（节选）　凡具备《教师法》规定的学历，经国家教师资格考试合格，具有教育教学能力的公民，要求认定其教师资格的，有关部门应依法进行认定。
单字义务词与前件与履行记录
-/
def check_3ffcf0a7a46a_7 : Rule :=
  ⟨"凡具备《教师法》规定的学历，经国家教师资格考试合格，具有教育教学能力的公民，要求认定其教师资格的，有关部门", .condition, "应依法进行认定"⟩
theorem rule_3ffcf0a7a46a_7 (e : Evidence) :
    review check_3ffcf0a7a46a_7 e = .supports ↔ e.scope check_3ffcf0a7a46a_7.lead = .yes ∧
      e.subject check_3ffcf0a7a46a_7.lead = .yes ∧ frameMatches check_3ffcf0a7a46a_7 e = .yes ∧ e.excepted = .no ∧
      found check_3ffcf0a7a46a_7 e true = true ∧ found check_3ffcf0a7a46a_7 e false = false :=
  support_iff check_3ffcf0a7a46a_7 e
example : tests check_3ffcf0a7a46a_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第二十三条（节选）　各级人民政府应保障教师的合法权益不受侵犯。
单字义务词与主语或事项与履行记录
-/
def check_3ffcf0a7a46a_23 : Rule :=
  ⟨"各级人民政府", .subject, "应保障教师的合法权益不受侵犯"⟩
theorem rule_3ffcf0a7a46a_23 (e : Evidence) :
    review check_3ffcf0a7a46a_23 e = .supports ↔ e.scope check_3ffcf0a7a46a_23.lead = .yes ∧
      e.subject check_3ffcf0a7a46a_23.lead = .yes ∧ frameMatches check_3ffcf0a7a46a_23 e = .yes ∧ e.excepted = .no ∧
      found check_3ffcf0a7a46a_23 e true = true ∧ found check_3ffcf0a7a46a_23 e false = false :=
  support_iff check_3ffcf0a7a46a_23 e
example : tests check_3ffcf0a7a46a_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第二条（节选）　凡在本省行政区域内的国家机关、社会团体、部队、企业事业单位及城乡其他组织和公民，均须遵守本办法。
单字义务词与主语或事项与履行记录
-/
def check_27584b7c4922_2 : Rule :=
  ⟨"凡在本省行政区域内的国家机关、社会团体、部队、企业事业单位及城乡其他组织和公民，均", .subject, "须遵守本办法"⟩
theorem rule_27584b7c4922_2 (e : Evidence) :
    review check_27584b7c4922_2 e = .supports ↔ e.scope check_27584b7c4922_2.lead = .yes ∧
      e.subject check_27584b7c4922_2.lead = .yes ∧ frameMatches check_27584b7c4922_2 e = .yes ∧ e.excepted = .no ∧
      found check_27584b7c4922_2 e true = true ∧ found check_27584b7c4922_2 e false = false :=
  support_iff check_27584b7c4922_2 e
example : tests check_27584b7c4922_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第二十三条（节选）　母婴保健医学技术鉴定委员会进行医学技术鉴定时，须由相关专业的5名以上单数成员参加，并实行回避制度。
单字义务词与办理场合与履行记录
-/
def check_27584b7c4922_23 : Rule :=
  ⟨"母婴保健医学技术鉴定委员会进行医学技术鉴定时，", .event, "须由相关专业的5名以上单数成员参加，并实行回避制度"⟩
theorem rule_27584b7c4922_23 (e : Evidence) :
    review check_27584b7c4922_23 e = .supports ↔ e.scope check_27584b7c4922_23.lead = .yes ∧
      e.subject check_27584b7c4922_23.lead = .yes ∧ frameMatches check_27584b7c4922_23 e = .yes ∧ e.excepted = .no ∧
      found check_27584b7c4922_23 e true = true ∧ found check_27584b7c4922_23 e false = false :=
  support_iff check_27584b7c4922_23 e
example : tests check_27584b7c4922_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第十八条（节选）　在兰州市中心广场举行集会、游行、示威，须经主管机关报兰州市人民政府批准。
单字义务词与主语或事项与履行记录
-/
def check_2076942d25df_18 : Rule :=
  ⟨"在兰州市中心广场举行集会、游行、示威，", .subject, "须经主管机关报兰州市人民政府批准"⟩
theorem rule_2076942d25df_18 (e : Evidence) :
    review check_2076942d25df_18 e = .supports ↔ e.scope check_2076942d25df_18.lead = .yes ∧
      e.subject check_2076942d25df_18.lead = .yes ∧ frameMatches check_2076942d25df_18 e = .yes ∧ e.excepted = .no ∧
      found check_2076942d25df_18 e true = true ∧ found check_2076942d25df_18 e false = false :=
  support_iff check_2076942d25df_18 e
example : tests check_2076942d25df_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第二条（节选）　凡在本省行政区域内从事各类房屋建筑工程、市政基础设施工程及其附属设施的新建、改建、扩建、装饰装修和与其配套的线路、管道、设备的安装活动的单位和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_29f5b95a65f5_2 : Rule :=
  ⟨"凡在本省行政区域内从事各类房屋建筑工程、市政基础设施工程及其附属设施的新建、改建、扩建、装饰装修和与其配套的线路、管道、设备的安装活动的单位和个人，均", .subject, "应遵守本条例"⟩
theorem rule_29f5b95a65f5_2 (e : Evidence) :
    review check_29f5b95a65f5_2 e = .supports ↔ e.scope check_29f5b95a65f5_2.lead = .yes ∧
      e.subject check_29f5b95a65f5_2.lead = .yes ∧ frameMatches check_29f5b95a65f5_2 e = .yes ∧ e.excepted = .no ∧
      found check_29f5b95a65f5_2 e true = true ∧ found check_29f5b95a65f5_2 e false = false :=
  support_iff check_29f5b95a65f5_2 e
example : tests check_29f5b95a65f5_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第六十条（节选）　各级人民政府建立的专职消防队，其队站建设、车辆、器材、装备、队员工资福利等所需经费应列入本级财政预算；
单字义务词与主语或事项与履行记录
-/
def check_94c68ecf1065_60 : Rule :=
  ⟨"各级人民政府建立的专职消防队，其队站建设、车辆、器材、装备、队员工资福利等所需经费", .subject, "应列入本级财政预算"⟩
theorem rule_94c68ecf1065_60 (e : Evidence) :
    review check_94c68ecf1065_60 e = .supports ↔ e.scope check_94c68ecf1065_60.lead = .yes ∧
      e.subject check_94c68ecf1065_60.lead = .yes ∧ frameMatches check_94c68ecf1065_60 e = .yes ∧ e.excepted = .no ∧
      found check_94c68ecf1065_60 e true = true ∧ found check_94c68ecf1065_60 e false = false :=
  support_iff check_94c68ecf1065_60 e
example : tests check_94c68ecf1065_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第五十一条（节选）　对于情况紧急、需立即采取措施以免造成无法挽回的损失或者无法改变的严重后果的，乡镇人民政府、街道办事处、县级人民政府民政部门应先行救助。
单字义务词与前件与履行记录
-/
def check_341d47226214_51 : Rule :=
  ⟨"对于情况紧急、需立即采取措施以免造成无法挽回的损失或者无法改变的严重后果的，乡镇人民政府、街道办事处、县级人民政府民政部门", .condition, "应先行救助"⟩
theorem rule_341d47226214_51 (e : Evidence) :
    review check_341d47226214_51 e = .supports ↔ e.scope check_341d47226214_51.lead = .yes ∧
      e.subject check_341d47226214_51.lead = .yes ∧ frameMatches check_341d47226214_51 e = .yes ∧ e.excepted = .no ∧
      found check_341d47226214_51 e true = true ∧ found check_341d47226214_51 e false = false :=
  support_iff check_341d47226214_51 e
example : tests check_341d47226214_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第七条（节选）　县级以上科协组织机构的变动，须经会员大会或会员代表大会通过，并报上一级科协备案。
单字义务词与主语或事项与履行记录
-/
def check_084502eb7457_7 : Rule :=
  ⟨"县级以上科协组织机构的变动，", .subject, "须经会员大会或会员代表大会通过，并报上一级科协备案"⟩
theorem rule_084502eb7457_7 (e : Evidence) :
    review check_084502eb7457_7 e = .supports ↔ e.scope check_084502eb7457_7.lead = .yes ∧
      e.subject check_084502eb7457_7.lead = .yes ∧ frameMatches check_084502eb7457_7 e = .yes ∧ e.excepted = .no ∧
      found check_084502eb7457_7 e true = true ∧ found check_084502eb7457_7 e false = false :=
  support_iff check_084502eb7457_7 e
example : tests check_084502eb7457_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第十四条（节选）　科协应开展多层次、多形式、多专业的继续教育、创新教育和技术培训活动。
单字义务词与主语或事项与履行记录
-/
def check_084502eb7457_14 : Rule :=
  ⟨"科协", .subject, "应开展多层次、多形式、多专业的继续教育、创新教育和技术培训活动"⟩
theorem rule_084502eb7457_14 (e : Evidence) :
    review check_084502eb7457_14 e = .supports ↔ e.scope check_084502eb7457_14.lead = .yes ∧
      e.subject check_084502eb7457_14.lead = .yes ∧ frameMatches check_084502eb7457_14 e = .yes ∧ e.excepted = .no ∧
      found check_084502eb7457_14 e true = true ∧ found check_084502eb7457_14 e false = false :=
  support_iff check_084502eb7457_14 e
example : tests check_084502eb7457_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第十五条（节选）　科协应组织离退休科技工作者开展技术开发、科技咨询和技术服务活动，发挥离退休科技工作者的作用。
单字义务词与主语或事项与履行记录
-/
def check_084502eb7457_15 : Rule :=
  ⟨"科协", .subject, "应组织离退休科技工作者开展技术开发、科技咨询和技术服务活动，发挥离退休科技工作者的作用"⟩
theorem rule_084502eb7457_15 (e : Evidence) :
    review check_084502eb7457_15 e = .supports ↔ e.scope check_084502eb7457_15.lead = .yes ∧
      e.subject check_084502eb7457_15.lead = .yes ∧ frameMatches check_084502eb7457_15 e = .yes ∧ e.excepted = .no ∧
      found check_084502eb7457_15 e true = true ∧ found check_084502eb7457_15 e false = false :=
  support_iff check_084502eb7457_15 e
example : tests check_084502eb7457_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第十六条（节选）　科协应与民营科技实业家建立广泛的联系，开展民营科技企业之间的经济技术协作，为民营科技实业家出国（境）考察、交流提供服务。
单字义务词与主语或事项与履行记录
-/
def check_084502eb7457_16 : Rule :=
  ⟨"科协", .subject, "应与民营科技实业家建立广泛的联系，开展民营科技企业之间的经济技术协作，为民营科技实业家出国（境）考察、交流提供服务"⟩
theorem rule_084502eb7457_16 (e : Evidence) :
    review check_084502eb7457_16 e = .supports ↔ e.scope check_084502eb7457_16.lead = .yes ∧
      e.subject check_084502eb7457_16.lead = .yes ∧ frameMatches check_084502eb7457_16 e = .yes ∧ e.excepted = .no ∧
      found check_084502eb7457_16 e true = true ∧ found check_084502eb7457_16 e false = false :=
  support_iff check_084502eb7457_16 e
example : tests check_084502eb7457_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
