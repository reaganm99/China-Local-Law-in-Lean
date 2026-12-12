import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第十五条（节选）　鼓励和支持有条件的县（市、区、特区）建设博物馆、美术馆、科技馆、民族传统体育场所、非物质文化遗产展示传习场所、乡愁文化展示场所等公共文化设施。
两项政策用词核对
-/
def check_9e8339ab0789_15 : Rule :=
  ⟨"", "有条件的县（市、区、特区）建设博物馆、美术馆、科技馆、民族传统体育场所、非物质文化遗产展示传习场所、乡愁文化展示场所等公共文化设施", .encourage, (some .support)⟩
theorem rule_9e8339ab0789_15 (e : Evidence) (t : Term) :
    review check_9e8339ab0789_15 e t = .stated ↔
    e.applies check_9e8339ab0789_15 = .yes ∧ e.matchesTopic check_9e8339ab0789_15 = .yes ∧
    (t = check_9e8339ab0789_15.main ∨ check_9e8339ab0789_15.paired = some t) :=
  stated_iff check_9e8339ab0789_15 e t
example : tests check_9e8339ab0789_15 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第十九条（节选）　鼓励将具备条件的闲置办公用房、学校、宾馆、医院、疗养院、厂房、商业设施等，依法办理手续后改造为养老服务设施。
单项政策用词核对
-/
def check_452161a4cf5b_19 : Rule :=
  ⟨"", "将具备条件的闲置办公用房、学校、宾馆、医院、疗养院、厂房、商业设施等，依法办理手续后改造为养老服务设施", .encourage, none⟩
theorem rule_452161a4cf5b_19 (e : Evidence) (t : Term) :
    review check_452161a4cf5b_19 e t = .stated ↔
    e.applies check_452161a4cf5b_19 = .yes ∧ e.matchesTopic check_452161a4cf5b_19 = .yes ∧
    (t = check_452161a4cf5b_19.main ∨ check_452161a4cf5b_19.paired = some t) :=
  stated_iff check_452161a4cf5b_19 e t
example : tests check_452161a4cf5b_19 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第八十条（节选）　鼓励新闻媒体加强对各地各部门扶贫政策的落实、扶贫项目的实施、扶贫资金的使用等扶贫开发工作的监督。
单项政策用词核对
-/
def check_fbfe4831ebdb_80 : Rule :=
  ⟨"", "新闻媒体加强对各地各部门扶贫政策的落实、扶贫项目的实施、扶贫资金的使用等扶贫开发工作的监督", .encourage, none⟩
theorem rule_fbfe4831ebdb_80 (e : Evidence) (t : Term) :
    review check_fbfe4831ebdb_80 e t = .stated ↔
    e.applies check_fbfe4831ebdb_80 = .yes ∧ e.matchesTopic check_fbfe4831ebdb_80 = .yes ∧
    (t = check_fbfe4831ebdb_80.main ∨ check_fbfe4831ebdb_80.paired = some t) :=
  stated_iff check_fbfe4831ebdb_80 e t
example : tests check_fbfe4831ebdb_80 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第二十七条（节选）　鼓励采用银行保函和信用担保投标。
单项政策用词核对
-/
def check_f3c80488bb5b_27 : Rule :=
  ⟨"", "采用银行保函和信用担保投标", .encourage, none⟩
theorem rule_f3c80488bb5b_27 (e : Evidence) (t : Term) :
    review check_f3c80488bb5b_27 e t = .stated ↔
    e.applies check_f3c80488bb5b_27 = .yes ∧ e.matchesTopic check_f3c80488bb5b_27 = .yes ∧
    (t = check_f3c80488bb5b_27.main ∨ check_f3c80488bb5b_27.paired = some t) :=
  stated_iff check_f3c80488bb5b_27 e t
example : tests check_f3c80488bb5b_27 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第二十九条（节选）　支持大型企业与中小民营经济组织建立创新联动机制，引导大型企业向中小民营经济组织开放品牌、设计研发能力、仪器设备、试验场地等创新资源要素，促进大中小企业创新链、产业链、资金链、人才链等全面融通。
单项政策用词核对
-/
def check_8717252db81a_29 : Rule :=
  ⟨"", "大型企业与中小民营经济组织建立创新联动机制，引导大型企业向中小民营经济组织开放品牌、设计研发能力、仪器设备、试验场地等创新资源要素，促进大中小企业创新链、产业链、资金链、人才链等全面融通", .support, none⟩
theorem rule_8717252db81a_29 (e : Evidence) (t : Term) :
    review check_8717252db81a_29 e t = .stated ↔
    e.applies check_8717252db81a_29 = .yes ∧ e.matchesTopic check_8717252db81a_29 = .yes ∧
    (t = check_8717252db81a_29.main ∨ check_8717252db81a_29.paired = some t) :=
  stated_iff check_8717252db81a_29 e t
example : tests check_8717252db81a_29 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第二十八条（节选）　提倡使用省人民政府住房和城乡建设主管部门制定的管理规约和临时管理规约示范文本。
单项政策用词核对
-/
def check_6294190bf7d2_28 : Rule :=
  ⟨"", "使用省人民政府住房和城乡建设主管部门制定的管理规约和临时管理规约示范文本", .promote, none⟩
theorem rule_6294190bf7d2_28 (e : Evidence) (t : Term) :
    review check_6294190bf7d2_28 e t = .stated ↔
    e.applies check_6294190bf7d2_28 = .yes ∧ e.matchesTopic check_6294190bf7d2_28 = .yes ∧
    (t = check_6294190bf7d2_28.main ∨ check_6294190bf7d2_28.paired = some t) :=
  stated_iff check_6294190bf7d2_28 e t
example : tests check_6294190bf7d2_28 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第二十九条（节选）　提倡使用省人民政府住房和城乡建设主管部门制定的业主大会议事规则示范文本。
单项政策用词核对
-/
def check_6294190bf7d2_29 : Rule :=
  ⟨"", "使用省人民政府住房和城乡建设主管部门制定的业主大会议事规则示范文本", .promote, none⟩
theorem rule_6294190bf7d2_29 (e : Evidence) (t : Term) :
    review check_6294190bf7d2_29 e t = .stated ↔
    e.applies check_6294190bf7d2_29 = .yes ∧ e.matchesTopic check_6294190bf7d2_29 = .yes ∧
    (t = check_6294190bf7d2_29.main ∨ check_6294190bf7d2_29.paired = some t) :=
  stated_iff check_6294190bf7d2_29 e t
example : tests check_6294190bf7d2_29 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第三条（节选）　提倡18周岁至55周岁的健康公民自愿献血。
单项政策用词核对
-/
def check_fc22918bcd9f_3 : Rule :=
  ⟨"", "18周岁至55周岁的健康公民自愿献血", .promote, none⟩
theorem rule_fc22918bcd9f_3 (e : Evidence) (t : Term) :
    review check_fc22918bcd9f_3 e t = .stated ↔
    e.applies check_fc22918bcd9f_3 = .yes ∧ e.matchesTopic check_fc22918bcd9f_3 = .yes ∧
    (t = check_fc22918bcd9f_3.main ∨ check_fc22918bcd9f_3.paired = some t) :=
  stated_iff check_fc22918bcd9f_3 e t
example : tests check_fc22918bcd9f_3 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第二十五条（节选）　鼓励和支持红色资源宣传宣讲进机关、进企事业单位、进城乡社区、进校园、进军营、进新经济组织和新社会组织、进网站，引导社会公众参与红色资源的传承弘扬。
两项政策用词核对
-/
def check_de3c6091d0b1_25 : Rule :=
  ⟨"", "红色资源宣传宣讲进机关、进企事业单位、进城乡社区、进校园、进军营、进新经济组织和新社会组织、进网站，引导社会公众参与红色资源的传承弘扬", .encourage, (some .support)⟩
theorem rule_de3c6091d0b1_25 (e : Evidence) (t : Term) :
    review check_de3c6091d0b1_25 e t = .stated ↔
    e.applies check_de3c6091d0b1_25 = .yes ∧ e.matchesTopic check_de3c6091d0b1_25 = .yes ∧
    (t = check_de3c6091d0b1_25.main ∨ check_de3c6091d0b1_25.paired = some t) :=
  stated_iff check_de3c6091d0b1_25 e t
example : tests check_de3c6091d0b1_25 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第三十四条（节选）　鼓励利用市场机制，探索多样化合作模式，引导、规范各类市场主体利用红色资源开发文化创意产品。
单项政策用词核对
-/
def check_de3c6091d0b1_34 : Rule :=
  ⟨"", "利用市场机制，探索多样化合作模式，引导、规范各类市场主体利用红色资源开发文化创意产品", .encourage, none⟩
theorem rule_de3c6091d0b1_34 (e : Evidence) (t : Term) :
    review check_de3c6091d0b1_34 e t = .stated ↔
    e.applies check_de3c6091d0b1_34 = .yes ∧ e.matchesTopic check_de3c6091d0b1_34 = .yes ∧
    (t = check_de3c6091d0b1_34.main ∨ check_de3c6091d0b1_34.paired = some t) :=
  stated_iff check_de3c6091d0b1_34 e t
example : tests check_de3c6091d0b1_34 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862eb01a602898
原文节选
第十条（节选）　鼓励、支持其他老年教育机构在乡镇、街道、村（居）、企业、养老机构设立分校或者教学点。
两项政策用词核对
-/
def check_ea27cbe79a97_10 : Rule :=
  ⟨"", "其他老年教育机构在乡镇、街道、村（居）、企业、养老机构设立分校或者教学点", .encourage, (some .support)⟩
theorem rule_ea27cbe79a97_10 (e : Evidence) (t : Term) :
    review check_ea27cbe79a97_10 e t = .stated ↔
    e.applies check_ea27cbe79a97_10 = .yes ∧ e.matchesTopic check_ea27cbe79a97_10 = .yes ∧
    (t = check_ea27cbe79a97_10.main ∨ check_ea27cbe79a97_10.paired = some t) :=
  stated_iff check_ea27cbe79a97_10 e t
example : tests check_ea27cbe79a97_10 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第十八条（节选）　鼓励运用互联网等信息化手段，加强对食品来源、采购、加工制作全过程的监督。
单项政策用词核对
-/
def check_fe71c29d6ed8_18 : Rule :=
  ⟨"", "运用互联网等信息化手段，加强对食品来源、采购、加工制作全过程的监督", .encourage, none⟩
theorem rule_fe71c29d6ed8_18 (e : Evidence) (t : Term) :
    review check_fe71c29d6ed8_18 e t = .stated ↔
    e.applies check_fe71c29d6ed8_18 = .yes ∧ e.matchesTopic check_fe71c29d6ed8_18 = .yes ∧
    (t = check_fe71c29d6ed8_18.main ∨ check_fe71c29d6ed8_18.paired = some t) :=
  stated_iff check_fe71c29d6ed8_18 e t
example : tests check_fe71c29d6ed8_18 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第五十四条（节选）　鼓励将农村集体聚餐食品安全管理制度纳入村规民约。
单项政策用词核对
-/
def check_fe71c29d6ed8_54 : Rule :=
  ⟨"", "将农村集体聚餐食品安全管理制度纳入村规民约", .encourage, none⟩
theorem rule_fe71c29d6ed8_54 (e : Evidence) (t : Term) :
    review check_fe71c29d6ed8_54 e t = .stated ↔
    e.applies check_fe71c29d6ed8_54 = .yes ∧ e.matchesTopic check_fe71c29d6ed8_54 = .yes ∧
    (t = check_fe71c29d6ed8_54.main ∨ check_fe71c29d6ed8_54.paired = some t) :=
  stated_iff check_fe71c29d6ed8_54 e t
example : tests check_fe71c29d6ed8_54 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第二十八条（节选）　鼓励企业和其他组织依法设立信用担保机构，为高新技术企业和实施高新技术产业发展项目的企业提供以融资担保为主的信用担保。
单项政策用词核对
-/
def check_bb0aaecca007_28 : Rule :=
  ⟨"", "企业和其他组织依法设立信用担保机构，为高新技术企业和实施高新技术产业发展项目的企业提供以融资担保为主的信用担保", .encourage, none⟩
theorem rule_bb0aaecca007_28 (e : Evidence) (t : Term) :
    review check_bb0aaecca007_28 e t = .stated ↔
    e.applies check_bb0aaecca007_28 = .yes ∧ e.matchesTopic check_bb0aaecca007_28 = .yes ∧
    (t = check_bb0aaecca007_28.main ∨ check_bb0aaecca007_28.paired = some t) :=
  stated_iff check_bb0aaecca007_28 e t
example : tests check_bb0aaecca007_28 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
