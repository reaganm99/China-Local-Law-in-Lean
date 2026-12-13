import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第十五条（节选）　义工在从事义工服务期间应当佩戴统一的义工服务标志。
办理场合与履行记录
-/
def check_859ead5dff3e_15 : Rule :=
  ⟨"义工在从事义工服务期间", .event, "应当佩戴统一的义工服务标志"⟩
theorem rule_859ead5dff3e_15 (e : Evidence) :
    review check_859ead5dff3e_15 e = .supports ↔ e.scope check_859ead5dff3e_15.lead = .yes ∧
      e.subject check_859ead5dff3e_15.lead = .yes ∧ frameMatches check_859ead5dff3e_15 e = .yes ∧ e.excepted = .no ∧
      found check_859ead5dff3e_15 e true = true ∧ found check_859ead5dff3e_15 e false = false :=
  support_iff check_859ead5dff3e_15 e
example : tests check_859ead5dff3e_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第三十三条（节选）　公开举行的听证会应当允许新闻媒体进行报道。
主语或事项与履行记录
-/
def check_4c4d338f2d56_33 : Rule :=
  ⟨"公开举行的听证会", .subject, "应当允许新闻媒体进行报道"⟩
theorem rule_4c4d338f2d56_33 (e : Evidence) :
    review check_4c4d338f2d56_33 e = .supports ↔ e.scope check_4c4d338f2d56_33.lead = .yes ∧
      e.subject check_4c4d338f2d56_33.lead = .yes ∧ frameMatches check_4c4d338f2d56_33 e = .yes ∧ e.excepted = .no ∧
      found check_4c4d338f2d56_33 e true = true ∧ found check_4c4d338f2d56_33 e false = false :=
  support_iff check_4c4d338f2d56_33 e
example : tests check_4c4d338f2d56_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第二十三条（节选）　各类行政事业性机关单位办公场所的停车场应当允许在工作时间前来办理事务的车辆免费停放。
主语或事项与履行记录
-/
def check_e77d893e5646_23 : Rule :=
  ⟨"各类行政事业性机关单位办公场所的停车场", .subject, "应当允许在工作时间前来办理事务的车辆免费停放"⟩
theorem rule_e77d893e5646_23 (e : Evidence) :
    review check_e77d893e5646_23 e = .supports ↔ e.scope check_e77d893e5646_23.lead = .yes ∧
      e.subject check_e77d893e5646_23.lead = .yes ∧ frameMatches check_e77d893e5646_23 e = .yes ∧ e.excepted = .no ∧
      found check_e77d893e5646_23 e true = true ∧ found check_e77d893e5646_23 e false = false :=
  support_iff check_e77d893e5646_23 e
example : tests check_e77d893e5646_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第八条（节选）　养犬人应当到住所所在地的区主管部门申请养犬登记。
主语或事项与履行记录
-/
def check_34e6d804f432_8 : Rule :=
  ⟨"养犬人", .subject, "应当到住所所在地的区主管部门申请养犬登记"⟩
theorem rule_34e6d804f432_8 (e : Evidence) :
    review check_34e6d804f432_8 e = .supports ↔ e.scope check_34e6d804f432_8.lead = .yes ∧
      e.subject check_34e6d804f432_8.lead = .yes ∧ frameMatches check_34e6d804f432_8 e = .yes ∧ e.excepted = .no ∧
      found check_34e6d804f432_8 e true = true ∧ found check_34e6d804f432_8 e false = false :=
  support_iff check_34e6d804f432_8 e
example : tests check_34e6d804f432_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第六条（节选）　制定法规应当从实际出发，适应本市经济社会发展和全面深化改革的要求，遵循客观规律，突出地方特色，科学合理地规定公民、法人和其他组织的权利与义务、地方国家机关的权力与责任。
主语或事项与履行记录
-/
def check_eed50226ea34_6 : Rule :=
  ⟨"制定法规", .subject, "应当从实际出发，适应本市经济社会发展和全面深化改革的要求，遵循客观规律，突出地方特色，科学合理地规定公民、法人和其他组织的权利与义务、地方国家机关的权力与责任"⟩
theorem rule_eed50226ea34_6 (e : Evidence) :
    review check_eed50226ea34_6 e = .supports ↔ e.scope check_eed50226ea34_6.lead = .yes ∧
      e.subject check_eed50226ea34_6.lead = .yes ∧ frameMatches check_eed50226ea34_6 e = .yes ∧ e.excepted = .no ∧
      found check_eed50226ea34_6 e true = true ∧ found check_eed50226ea34_6 e false = false :=
  support_iff check_eed50226ea34_6 e
example : tests check_eed50226ea34_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第十条（节选）　制定深圳经济特区法规应当注重发挥先行先试和创新变通作用，引领推动深圳经济特区相关领域的改革发展。
主语或事项与履行记录
-/
def check_eed50226ea34_10 : Rule :=
  ⟨"制定深圳经济特区法规", .subject, "应当注重发挥先行先试和创新变通作用，引领推动深圳经济特区相关领域的改革发展"⟩
theorem rule_eed50226ea34_10 (e : Evidence) :
    review check_eed50226ea34_10 e = .supports ↔ e.scope check_eed50226ea34_10.lead = .yes ∧
      e.subject check_eed50226ea34_10.lead = .yes ∧ frameMatches check_eed50226ea34_10 e = .yes ∧ e.excepted = .no ∧
      found check_eed50226ea34_10 e true = true ∧ found check_eed50226ea34_10 e false = false :=
  support_iff check_eed50226ea34_10 e
example : tests check_eed50226ea34_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第四十条（节选）　常务委员会会议第二次审议法规案，由法制委员会根据常务委员会组成人员的审议意见、初审意见和各方面提出的意见进行审议，向常务委员会会议提出法规草案修改稿和修改说明，对重要的不同意见应当在修改说明中予以说明。
主语或事项与履行记录
-/
def check_eed50226ea34_40 : Rule :=
  ⟨"常务委员会会议第二次审议法规案，由法制委员会根据常务委员会组成人员的审议意见、初审意见和各方面提出的意见进行审议，向常务委员会会议提出法规草案修改稿和修改说明，对重要的不同意见", .subject, "应当在修改说明中予以说明"⟩
theorem rule_eed50226ea34_40 (e : Evidence) :
    review check_eed50226ea34_40 e = .supports ↔ e.scope check_eed50226ea34_40.lead = .yes ∧
      e.subject check_eed50226ea34_40.lead = .yes ∧ frameMatches check_eed50226ea34_40 e = .yes ∧ e.excepted = .no ∧
      found check_eed50226ea34_40 e true = true ∧ found check_eed50226ea34_40 e false = false :=
  support_iff check_eed50226ea34_40 e
example : tests check_eed50226ea34_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第三十五条（节选）　经允许进入学校区域的车辆，应当按照规定的道路和限定的速度行驶，并在指定的地点停放。
主语或事项与履行记录
-/
def check_63f3a9233628_35 : Rule :=
  ⟨"经允许进入学校区域的车辆，", .subject, "应当按照规定的道路和限定的速度行驶，并在指定的地点停放"⟩
theorem rule_63f3a9233628_35 (e : Evidence) :
    review check_63f3a9233628_35 e = .supports ↔ e.scope check_63f3a9233628_35.lead = .yes ∧
      e.subject check_63f3a9233628_35.lead = .yes ∧ frameMatches check_63f3a9233628_35 e = .yes ∧ e.excepted = .no ∧
      found check_63f3a9233628_35 e true = true ∧ found check_63f3a9233628_35 e false = false :=
  support_iff check_63f3a9233628_35 e
example : tests check_63f3a9233628_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第十六条（节选）　执法检查组开展执法检查前应当集中学习相关的法律、法规，熟悉执法检查工作方案。
主语或事项与履行记录
-/
def check_8fc50242d53c_16 : Rule :=
  ⟨"执法检查组开展执法检查前", .subject, "应当集中学习相关的法律、法规，熟悉执法检查工作方案"⟩
theorem rule_8fc50242d53c_16 (e : Evidence) :
    review check_8fc50242d53c_16 e = .supports ↔ e.scope check_8fc50242d53c_16.lead = .yes ∧
      e.subject check_8fc50242d53c_16.lead = .yes ∧ frameMatches check_8fc50242d53c_16 e = .yes ∧ e.excepted = .no ∧
      found check_8fc50242d53c_16 e true = true ∧ found check_8fc50242d53c_16 e false = false :=
  support_iff check_8fc50242d53c_16 e
example : tests check_8fc50242d53c_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第十二条（节选）　建设单位编制项目可行性研究报告或者项目申请报告，应当包含建筑废弃物减排与回收利用的内容，因此产生的费用列入投资估算。
主语或事项与履行记录
-/
def check_520bbccb31f3_12 : Rule :=
  ⟨"建设单位编制项目可行性研究报告或者项目申请报告，", .subject, "应当包含建筑废弃物减排与回收利用的内容，因此产生的费用列入投资估算"⟩
theorem rule_520bbccb31f3_12 (e : Evidence) :
    review check_520bbccb31f3_12 e = .supports ↔ e.scope check_520bbccb31f3_12.lead = .yes ∧
      e.subject check_520bbccb31f3_12.lead = .yes ∧ frameMatches check_520bbccb31f3_12 e = .yes ∧ e.excepted = .no ∧
      found check_520bbccb31f3_12 e true = true ∧ found check_520bbccb31f3_12 e false = false :=
  support_iff check_520bbccb31f3_12 e
example : tests check_520bbccb31f3_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第四十条（节选）　司法、劳动、工商、档案、卫生等有关行政部门和财政拨款的事业单位对法律援助人员办理法律援助事项需要查阅、调取、打印档案资料、出具证明所涉及的费用及相关材料的复制、复印费用，应当予以免收。
主语或事项与履行记录
-/
def check_f5ff2b8418a7_40 : Rule :=
  ⟨"司法、劳动、工商、档案、卫生等有关行政部门和财政拨款的事业单位对法律援助人员办理法律援助事项需要查阅、调取、打印档案资料、出具证明所涉及的费用及相关材料的复制、复印费用，", .subject, "应当予以免收"⟩
theorem rule_f5ff2b8418a7_40 (e : Evidence) :
    review check_f5ff2b8418a7_40 e = .supports ↔ e.scope check_f5ff2b8418a7_40.lead = .yes ∧
      e.subject check_f5ff2b8418a7_40.lead = .yes ∧ frameMatches check_f5ff2b8418a7_40 e = .yes ∧ e.excepted = .no ∧
      found check_f5ff2b8418a7_40 e true = true ∧ found check_f5ff2b8418a7_40 e false = false :=
  support_iff check_f5ff2b8418a7_40 e
example : tests check_f5ff2b8418a7_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第十四条（节选）　船舶应当保持足够的富裕水深。
主语或事项与履行记录
-/
def check_160e86615b3c_14 : Rule :=
  ⟨"船舶", .subject, "应当保持足够的富裕水深"⟩
theorem rule_160e86615b3c_14 (e : Evidence) :
    review check_160e86615b3c_14 e = .supports ↔ e.scope check_160e86615b3c_14.lead = .yes ∧
      e.subject check_160e86615b3c_14.lead = .yes ∧ frameMatches check_160e86615b3c_14 e = .yes ∧ e.excepted = .no ∧
      found check_160e86615b3c_14 e true = true ∧ found check_160e86615b3c_14 e false = false :=
  support_iff check_160e86615b3c_14 e
example : tests check_160e86615b3c_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第十六条（节选）　价格鉴证机构对委托鉴证的文物、邮票、字画、金银珠宝及其制品等特殊物品，应当先送有关专业单位作出技术、质量鉴定，根据其鉴定结果，进行价格鉴证。
主语或事项与履行记录
-/
def check_ea2de79a9e9e_16 : Rule :=
  ⟨"价格鉴证机构对委托鉴证的文物、邮票、字画、金银珠宝及其制品等特殊物品，", .subject, "应当先送有关专业单位作出技术、质量鉴定，根据其鉴定结果，进行价格鉴证"⟩
theorem rule_ea2de79a9e9e_16 (e : Evidence) :
    review check_ea2de79a9e9e_16 e = .supports ↔ e.scope check_ea2de79a9e9e_16.lead = .yes ∧
      e.subject check_ea2de79a9e9e_16.lead = .yes ∧ frameMatches check_ea2de79a9e9e_16 e = .yes ∧ e.excepted = .no ∧
      found check_ea2de79a9e9e_16 e true = true ∧ found check_ea2de79a9e9e_16 e false = false :=
  support_iff check_ea2de79a9e9e_16 e
example : tests check_ea2de79a9e9e_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第十六条（节选）　产生生活垃圾的单位和个人为生活垃圾分类投放义务人，应当将生活垃圾分类投放至相应的收集容器或者指定的投放点。
主语或事项与履行记录
-/
def check_c9757f2a337c_16 : Rule :=
  ⟨"产生生活垃圾的单位和个人为生活垃圾分类投放义务人，", .subject, "应当将生活垃圾分类投放至相应的收集容器或者指定的投放点"⟩
theorem rule_c9757f2a337c_16 (e : Evidence) :
    review check_c9757f2a337c_16 e = .supports ↔ e.scope check_c9757f2a337c_16.lead = .yes ∧
      e.subject check_c9757f2a337c_16.lead = .yes ∧ frameMatches check_c9757f2a337c_16 e = .yes ∧ e.excepted = .no ∧
      found check_c9757f2a337c_16 e true = true ∧ found check_c9757f2a337c_16 e false = false :=
  support_iff check_c9757f2a337c_16 e
example : tests check_c9757f2a337c_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第四十二条（节选）　在节约用水规划确定的范围内，具备海水或者污水利用条件的工业区、度假村、宾馆和住宅小区等，应当按照规划配套建设海水或者污水利用设施。
主语或事项与履行记录
-/
def check_cbe905faf8ac_42 : Rule :=
  ⟨"在节约用水规划确定的范围内，具备海水或者污水利用条件的工业区、度假村、宾馆和住宅小区等，", .subject, "应当按照规划配套建设海水或者污水利用设施"⟩
theorem rule_cbe905faf8ac_42 (e : Evidence) :
    review check_cbe905faf8ac_42 e = .supports ↔ e.scope check_cbe905faf8ac_42.lead = .yes ∧
      e.subject check_cbe905faf8ac_42.lead = .yes ∧ frameMatches check_cbe905faf8ac_42 e = .yes ∧ e.excepted = .no ∧
      found check_cbe905faf8ac_42 e true = true ∧ found check_cbe905faf8ac_42 e false = false :=
  support_iff check_cbe905faf8ac_42 e
example : tests check_cbe905faf8ac_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市资源综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ffef7055bb1
原文节选
第三十四条（节选）　在矿产资源勘察和开采中，对具有开采利用价值的共生和伴生矿产应当综合勘察、评价、开发和利用，制定统一规划，提高采矿和选矿回收率，防止矿产资源浪费。
主语或事项与履行记录
-/
def check_b8df6aa54308_34 : Rule :=
  ⟨"在矿产资源勘察和开采中，对具有开采利用价值的共生和伴生矿产", .subject, "应当综合勘察、评价、开发和利用，制定统一规划，提高采矿和选矿回收率，防止矿产资源浪费"⟩
theorem rule_b8df6aa54308_34 (e : Evidence) :
    review check_b8df6aa54308_34 e = .supports ↔ e.scope check_b8df6aa54308_34.lead = .yes ∧
      e.subject check_b8df6aa54308_34.lead = .yes ∧ frameMatches check_b8df6aa54308_34 e = .yes ∧ e.excepted = .no ∧
      found check_b8df6aa54308_34 e true = true ∧ found check_b8df6aa54308_34 e false = false :=
  support_iff check_b8df6aa54308_34 e
example : tests check_b8df6aa54308_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第二十六条（节选）　市场监管部门发布的有关通报，应当抄送相关部门依法处理。
主语或事项与履行记录
-/
def check_cff8faa8eba1_26 : Rule :=
  ⟨"市场监管部门发布的有关通报，", .subject, "应当抄送相关部门依法处理"⟩
theorem rule_cff8faa8eba1_26 (e : Evidence) :
    review check_cff8faa8eba1_26 e = .supports ↔ e.scope check_cff8faa8eba1_26.lead = .yes ∧
      e.subject check_cff8faa8eba1_26.lead = .yes ∧ frameMatches check_cff8faa8eba1_26 e = .yes ∧ e.excepted = .no ∧
      found check_cff8faa8eba1_26 e true = true ∧ found check_cff8faa8eba1_26 e false = false :=
  support_iff check_cff8faa8eba1_26 e
example : tests check_cff8faa8eba1_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
