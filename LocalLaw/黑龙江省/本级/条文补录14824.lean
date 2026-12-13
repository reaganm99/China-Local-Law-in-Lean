import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第三十二条（节选）　进入地质公园的车辆，应当按照指定路线行驶，在规定地点停放。
主语或事项与履行记录
-/
def check_c8471662bcb3_32 : Rule :=
  ⟨"进入地质公园的车辆，", .subject, "应当按照指定路线行驶，在规定地点停放"⟩
theorem rule_c8471662bcb3_32 (e : Evidence) :
    review check_c8471662bcb3_32 e = .supports ↔ e.scope check_c8471662bcb3_32.lead = .yes ∧
      e.subject check_c8471662bcb3_32.lead = .yes ∧ frameMatches check_c8471662bcb3_32 e = .yes ∧ e.excepted = .no ∧
      found check_c8471662bcb3_32 e true = true ∧ found check_c8471662bcb3_32 e false = false :=
  support_iff check_c8471662bcb3_32 e
example : tests check_c8471662bcb3_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第十一条（节选）　新建、改建、扩建、拆迁体育场所，应当按有关法律、法规、规章的规定，到有关部门办理报批手续。
主语或事项与履行记录
-/
def check_c19d20ccd193_11 : Rule :=
  ⟨"新建、改建、扩建、拆迁体育场所，", .subject, "应当按有关法律、法规、规章的规定，到有关部门办理报批手续"⟩
theorem rule_c19d20ccd193_11 (e : Evidence) :
    review check_c19d20ccd193_11 e = .supports ↔ e.scope check_c19d20ccd193_11.lead = .yes ∧
      e.subject check_c19d20ccd193_11.lead = .yes ∧ frameMatches check_c19d20ccd193_11 e = .yes ∧ e.excepted = .no ∧
      found check_c19d20ccd193_11 e true = true ∧ found check_c19d20ccd193_11 e false = false :=
  support_iff check_c19d20ccd193_11 e
example : tests check_c19d20ccd193_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第十三条（节选）　公共体育场所应当向社会开放，为全民健身提供服务和方便。
主语或事项与履行记录
-/
def check_c19d20ccd193_13 : Rule :=
  ⟨"公共体育场所", .subject, "应当向社会开放，为全民健身提供服务和方便"⟩
theorem rule_c19d20ccd193_13 (e : Evidence) :
    review check_c19d20ccd193_13 e = .supports ↔ e.scope check_c19d20ccd193_13.lead = .yes ∧
      e.subject check_c19d20ccd193_13.lead = .yes ∧ frameMatches check_c19d20ccd193_13 e = .yes ∧ e.excepted = .no ∧
      found check_c19d20ccd193_13 e true = true ∧ found check_c19d20ccd193_13 e false = false :=
  support_iff check_c19d20ccd193_13 e
example : tests check_c19d20ccd193_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第二十条（节选）　体育场所应当建立使用、管理和保护制度，保证体育设施的安全和完好。
主语或事项与履行记录
-/
def check_c19d20ccd193_20 : Rule :=
  ⟨"体育场所", .subject, "应当建立使用、管理和保护制度，保证体育设施的安全和完好"⟩
theorem rule_c19d20ccd193_20 (e : Evidence) :
    review check_c19d20ccd193_20 e = .supports ↔ e.scope check_c19d20ccd193_20.lead = .yes ∧
      e.subject check_c19d20ccd193_20.lead = .yes ∧ frameMatches check_c19d20ccd193_20 e = .yes ∧ e.excepted = .no ∧
      found check_c19d20ccd193_20 e true = true ∧ found check_c19d20ccd193_20 e false = false :=
  support_iff check_c19d20ccd193_20 e
example : tests check_c19d20ccd193_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第五条（节选）　订立承包合同，必须遵守国家法律、法规，符合国家计划和政策，坚持平等、自愿、协商、诚实、信用的原则。
主语或事项与履行记录
-/
def check_0df572eb6a0a_5 : Rule :=
  ⟨"订立承包合同，", .subject, "必须遵守国家法律、法规，符合国家计划和政策，坚持平等、自愿、协商、诚实、信用的原则"⟩
theorem rule_0df572eb6a0a_5 (e : Evidence) :
    review check_0df572eb6a0a_5 e = .supports ↔ e.scope check_0df572eb6a0a_5.lead = .yes ∧
      e.subject check_0df572eb6a0a_5.lead = .yes ∧ frameMatches check_0df572eb6a0a_5 e = .yes ∧ e.excepted = .no ∧
      found check_0df572eb6a0a_5 e true = true ∧ found check_0df572eb6a0a_5 e false = false :=
  support_iff check_0df572eb6a0a_5 e
example : tests check_0df572eb6a0a_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第二十一条（节选）　乡镇企业交纳的排污费，应当按照国家规定集中用于乡镇企业重点污染源的治理。
主语或事项与履行记录
-/
def check_be3312706a53_21 : Rule :=
  ⟨"乡镇企业交纳的排污费，", .subject, "应当按照国家规定集中用于乡镇企业重点污染源的治理"⟩
theorem rule_be3312706a53_21 (e : Evidence) :
    review check_be3312706a53_21 e = .supports ↔ e.scope check_be3312706a53_21.lead = .yes ∧
      e.subject check_be3312706a53_21.lead = .yes ∧ frameMatches check_be3312706a53_21 e = .yes ∧ e.excepted = .no ∧
      found check_be3312706a53_21 e true = true ∧ found check_be3312706a53_21 e false = false :=
  support_iff check_be3312706a53_21 e
example : tests check_be3312706a53_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第二十九条（节选）　渤海上京遗址的利用，应当按照有利于文物保护的原则进行。
主语或事项与履行记录
-/
def check_65200513a5f1_29 : Rule :=
  ⟨"渤海上京遗址的利用，", .subject, "应当按照有利于文物保护的原则进行"⟩
theorem rule_65200513a5f1_29 (e : Evidence) :
    review check_65200513a5f1_29 e = .supports ↔ e.scope check_65200513a5f1_29.lead = .yes ∧
      e.subject check_65200513a5f1_29.lead = .yes ∧ frameMatches check_65200513a5f1_29 e = .yes ∧ e.excepted = .no ∧
      found check_65200513a5f1_29 e true = true ∧ found check_65200513a5f1_29 e false = false :=
  support_iff check_65200513a5f1_29 e
example : tests check_65200513a5f1_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第三十九条（节选）　企业生产奶粉、液态奶等乳制品，应当遵守《中华人民共和国产品质量法》、《中华人民共和国食品卫生法》等法律、法规规定，符合产品质量标准。
主语或事项与履行记录
-/
def check_0256bb63654b_39 : Rule :=
  ⟨"企业生产奶粉、液态奶等乳制品，", .subject, "应当遵守《中华人民共和国产品质量法》、《中华人民共和国食品卫生法》等法律、法规规定，符合产品质量标准"⟩
theorem rule_0256bb63654b_39 (e : Evidence) :
    review check_0256bb63654b_39 e = .supports ↔ e.scope check_0256bb63654b_39.lead = .yes ∧
      e.subject check_0256bb63654b_39.lead = .yes ∧ frameMatches check_0256bb63654b_39 e = .yes ∧ e.excepted = .no ∧
      found check_0256bb63654b_39 e true = true ∧ found check_0256bb63654b_39 e false = false :=
  support_iff check_0256bb63654b_39 e
example : tests check_0256bb63654b_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第十五条（节选）　居民委员会成员，应当遵守宪法、法律、法规和国家的政策，作风民主，廉洁奉公，办事公道，热心为居民服务。
主语或事项与履行记录
-/
def check_caba268d0afc_15 : Rule :=
  ⟨"居民委员会成员，", .subject, "应当遵守宪法、法律、法规和国家的政策，作风民主，廉洁奉公，办事公道，热心为居民服务"⟩
theorem rule_caba268d0afc_15 (e : Evidence) :
    review check_caba268d0afc_15 e = .supports ↔ e.scope check_caba268d0afc_15.lead = .yes ∧
      e.subject check_caba268d0afc_15.lead = .yes ∧ frameMatches check_caba268d0afc_15 e = .yes ∧ e.excepted = .no ∧
      found check_caba268d0afc_15 e true = true ∧ found check_caba268d0afc_15 e false = false :=
  support_iff check_caba268d0afc_15 e
example : tests check_caba268d0afc_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省文明单位建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e
原文节选
第三十三条（节选）　参加文明单位考核和审定的人员，应当廉洁自律，秉公办理。
主语或事项与履行记录
-/
def check_199f3cada03f_33 : Rule :=
  ⟨"参加文明单位考核和审定的人员，", .subject, "应当廉洁自律，秉公办理"⟩
theorem rule_199f3cada03f_33 (e : Evidence) :
    review check_199f3cada03f_33 e = .supports ↔ e.scope check_199f3cada03f_33.lead = .yes ∧
      e.subject check_199f3cada03f_33.lead = .yes ∧ frameMatches check_199f3cada03f_33 e = .yes ∧ e.excepted = .no ∧
      found check_199f3cada03f_33 e true = true ∧ found check_199f3cada03f_33 e false = false :=
  support_iff check_199f3cada03f_33 e
example : tests check_199f3cada03f_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第四条（节选）　本省行政区域内，对少数民族公民所实施的各级各类教育，均应当执行本条例。
主语或事项与履行记录
-/
def check_a82d1d841bfd_4 : Rule :=
  ⟨"本省行政区域内，对少数民族公民所实施的各级各类教育，均", .subject, "应当执行本条例"⟩
theorem rule_a82d1d841bfd_4 (e : Evidence) :
    review check_a82d1d841bfd_4 e = .supports ↔ e.scope check_a82d1d841bfd_4.lead = .yes ∧
      e.subject check_a82d1d841bfd_4.lead = .yes ∧ frameMatches check_a82d1d841bfd_4 e = .yes ∧ e.excepted = .no ∧
      found check_a82d1d841bfd_4 e true = true ∧ found check_a82d1d841bfd_4 e false = false :=
  support_iff check_a82d1d841bfd_4 e
example : tests check_a82d1d841bfd_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第二十一条（节选）　县级以上人民政府教育行政部门每年应当有计划地选送民族学校教师到师范院校或者教师进修院校培训，加强在职教师继续教育和民族中小学校长培训工作，在经费上给予保证。
主语或事项与履行记录
-/
def check_a82d1d841bfd_21 : Rule :=
  ⟨"县级以上人民政府教育行政部门每年", .subject, "应当有计划地选送民族学校教师到师范院校或者教师进修院校培训，加强在职教师继续教育和民族中小学校长培训工作，在经费上给予保证"⟩
theorem rule_a82d1d841bfd_21 (e : Evidence) :
    review check_a82d1d841bfd_21 e = .supports ↔ e.scope check_a82d1d841bfd_21.lead = .yes ∧
      e.subject check_a82d1d841bfd_21.lead = .yes ∧ frameMatches check_a82d1d841bfd_21 e = .yes ∧ e.excepted = .no ∧
      found check_a82d1d841bfd_21 e true = true ∧ found check_a82d1d841bfd_21 e false = false :=
  support_iff check_a82d1d841bfd_21 e
example : tests check_a82d1d841bfd_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第二十六条（节选）　县级以上人民政府教育行政部门对民族学校教育教学活动所需的民族语言文字各学科教材、教学参考书、教学挂图、图书资料、音像电教设备等，应当优先安排，予以保证。
主语或事项与履行记录
-/
def check_a82d1d841bfd_26 : Rule :=
  ⟨"县级以上人民政府教育行政部门对民族学校教育教学活动所需的民族语言文字各学科教材、教学参考书、教学挂图、图书资料、音像电教设备等，", .subject, "应当优先安排，予以保证"⟩
theorem rule_a82d1d841bfd_26 (e : Evidence) :
    review check_a82d1d841bfd_26 e = .supports ↔ e.scope check_a82d1d841bfd_26.lead = .yes ∧
      e.subject check_a82d1d841bfd_26.lead = .yes ∧ frameMatches check_a82d1d841bfd_26 e = .yes ∧ e.excepted = .no ∧
      found check_a82d1d841bfd_26 e true = true ∧ found check_a82d1d841bfd_26 e false = false :=
  support_iff check_a82d1d841bfd_26 e
example : tests check_a82d1d841bfd_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第三十四条（节选）　县级以上人民政府对认真执行本条例，在发展民族教育事业中做出显著成绩的单位和个人，应当给予表彰奖励。
主语或事项与履行记录
-/
def check_a82d1d841bfd_34 : Rule :=
  ⟨"县级以上人民政府对认真执行本条例，在发展民族教育事业中做出显著成绩的单位和个人，", .subject, "应当给予表彰奖励"⟩
theorem rule_a82d1d841bfd_34 (e : Evidence) :
    review check_a82d1d841bfd_34 e = .supports ↔ e.scope check_a82d1d841bfd_34.lead = .yes ∧
      e.subject check_a82d1d841bfd_34.lead = .yes ∧ frameMatches check_a82d1d841bfd_34 e = .yes ∧ e.excepted = .no ∧
      found check_a82d1d841bfd_34 e true = true ∧ found check_a82d1d841bfd_34 e false = false :=
  support_iff check_a82d1d841bfd_34 e
example : tests check_a82d1d841bfd_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第三条（节选）　语言文字的应用，应当遵循国家确定的汉语言文字和各少数民族语言文字平等共存的原则。
主语或事项与履行记录
-/
def check_eb04d6a5d824_3 : Rule :=
  ⟨"语言文字的应用，", .subject, "应当遵循国家确定的汉语言文字和各少数民族语言文字平等共存的原则"⟩
theorem rule_eb04d6a5d824_3 (e : Evidence) :
    review check_eb04d6a5d824_3 e = .supports ↔ e.scope check_eb04d6a5d824_3.lead = .yes ∧
      e.subject check_eb04d6a5d824_3.lead = .yes ∧ frameMatches check_eb04d6a5d824_3 e = .yes ∧ e.excepted = .no ∧
      found check_eb04d6a5d824_3 e true = true ∧ found check_eb04d6a5d824_3 e false = false :=
  support_iff check_eb04d6a5d824_3 e
example : tests check_eb04d6a5d824_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第九条（节选）　学校及其他教育机构，在从事教育、教学活动时应当使用普通话和规范汉字。
办理场合与履行记录
-/
def check_eb04d6a5d824_9 : Rule :=
  ⟨"学校及其他教育机构，在从事教育、教学活动时", .event, "应当使用普通话和规范汉字"⟩
theorem rule_eb04d6a5d824_9 (e : Evidence) :
    review check_eb04d6a5d824_9 e = .supports ↔ e.scope check_eb04d6a5d824_9.lead = .yes ∧
      e.subject check_eb04d6a5d824_9.lead = .yes ∧ frameMatches check_eb04d6a5d824_9 e = .yes ∧ e.excepted = .no ∧
      found check_eb04d6a5d824_9 e true = true ∧ found check_eb04d6a5d824_9 e false = false :=
  support_iff check_eb04d6a5d824_9 e
example : tests check_eb04d6a5d824_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第二十一条（节选）　开设汉语课程的少数民族学校，应当教授普通话和规范文字。
主语或事项与履行记录
-/
def check_eb04d6a5d824_21 : Rule :=
  ⟨"开设汉语课程的少数民族学校，", .subject, "应当教授普通话和规范文字"⟩
theorem rule_eb04d6a5d824_21 (e : Evidence) :
    review check_eb04d6a5d824_21 e = .supports ↔ e.scope check_eb04d6a5d824_21.lead = .yes ∧
      e.subject check_eb04d6a5d824_21.lead = .yes ∧ frameMatches check_eb04d6a5d824_21 e = .yes ∧ e.excepted = .no ∧
      found check_eb04d6a5d824_21 e true = true ∧ found check_eb04d6a5d824_21 e false = false :=
  support_iff check_eb04d6a5d824_21 e
example : tests check_eb04d6a5d824_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第二十六条（节选）　以普通话为工作用语的相关人员，应当通过普通话水平测试，并达到国家规定的等级标准，获得普通话水平等级证书。
主语或事项与履行记录
-/
def check_eb04d6a5d824_26 : Rule :=
  ⟨"以普通话为工作用语的相关人员，", .subject, "应当通过普通话水平测试，并达到国家规定的等级标准，获得普通话水平等级证书"⟩
theorem rule_eb04d6a5d824_26 (e : Evidence) :
    review check_eb04d6a5d824_26 e = .supports ↔ e.scope check_eb04d6a5d824_26.lead = .yes ∧
      e.subject check_eb04d6a5d824_26.lead = .yes ∧ frameMatches check_eb04d6a5d824_26 e = .yes ∧ e.excepted = .no ∧
      found check_eb04d6a5d824_26 e true = true ∧ found check_eb04d6a5d824_26 e false = false :=
  support_iff check_eb04d6a5d824_26 e
example : tests check_eb04d6a5d824_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第十条（节选）　举办职业学校和职业培训机构，应当具备法定条件，符合本地区职业教育统筹规划。
主语或事项与履行记录
-/
def check_98b9df1fa250_10 : Rule :=
  ⟨"举办职业学校和职业培训机构，", .subject, "应当具备法定条件，符合本地区职业教育统筹规划"⟩
theorem rule_98b9df1fa250_10 (e : Evidence) :
    review check_98b9df1fa250_10 e = .supports ↔ e.scope check_98b9df1fa250_10.lead = .yes ∧
      e.subject check_98b9df1fa250_10.lead = .yes ∧ frameMatches check_98b9df1fa250_10 e = .yes ∧ e.excepted = .no ∧
      found check_98b9df1fa250_10 e true = true ∧ found check_98b9df1fa250_10 e false = false :=
  support_iff check_98b9df1fa250_10 e
example : tests check_98b9df1fa250_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第五条（节选）　合作区内任务单位和个人，必须遵守中国的法律、法规。
主语或事项与履行记录
-/
def check_dbb87c3a9025_5 : Rule :=
  ⟨"合作区内任务单位和个人，", .subject, "必须遵守中国的法律、法规"⟩
theorem rule_dbb87c3a9025_5 (e : Evidence) :
    review check_dbb87c3a9025_5 e = .supports ↔ e.scope check_dbb87c3a9025_5.lead = .yes ∧
      e.subject check_dbb87c3a9025_5.lead = .yes ∧ frameMatches check_dbb87c3a9025_5 e = .yes ∧ e.excepted = .no ∧
      found check_dbb87c3a9025_5 e true = true ∧ found check_dbb87c3a9025_5 e false = false :=
  support_iff check_dbb87c3a9025_5 e
example : tests check_dbb87c3a9025_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
