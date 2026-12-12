import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第十七条（节选）　工商行政管理部门在实施流通领域的商品质量监督管理中查出的属于生产环节引起的产品质量问题，应当移交给产品质量监督部门处理。
同一记录办理事项核对
-/
def check_6c9af649edd1_17 : Rule :=
  ⟨"工商行政管理部门在实施流通领域的商品质量监督管理中查出的属于生产环节引起的产品质量问题，应当", false, .actTransfer, "给产品质量监督部门处理"⟩
theorem rule_6c9af649edd1_17 (e : Evidence) :
    review check_6c9af649edd1_17 e = .matched ↔ backed check_6c9af649edd1_17 e :=
  matched_iff check_6c9af649edd1_17 e
example : tests check_6c9af649edd1_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第三十一条（节选）　市人大常委会任命的国家机关工作人员，应当接受市人民代表大会、市人大常委会、市人大代表和人民群众的监督。
同一记录办理事项核对
-/
def check_fd803b1c39d5_31 : Rule :=
  ⟨"市人大常委会任命的国家机关工作人员，应当", false, .actUndergo, "市人民代表大会、市人大常委会、市人大代表和人民群众的监督"⟩
theorem rule_fd803b1c39d5_31 (e : Evidence) :
    review check_fd803b1c39d5_31 e = .matched ↔ backed check_fd803b1c39d5_31 e :=
  matched_iff check_fd803b1c39d5_31 e
example : tests check_fd803b1c39d5_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第十六条（节选）　市和县（市、区）教育、体育主管部门应当落实国家青少年和学校体育活动促进计划，
同一记录办理事项核对
-/
def check_96e70077625b_16 : Rule :=
  ⟨"市和县（市、区）教育、体育主管部门应当", false, .actImplement, "国家青少年和学校体育活动促进计划"⟩
theorem rule_96e70077625b_16 (e : Evidence) :
    review check_96e70077625b_16 e = .matched ↔ backed check_96e70077625b_16 e :=
  matched_iff check_96e70077625b_16 e
example : tests check_96e70077625b_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第四十九条（节选）　公众在使用公共体育设施时，应当遵守公共秩序，
同一记录办理事项核对
-/
def check_96e70077625b_49 : Rule :=
  ⟨"公众在使用公共体育设施时，应当", false, .actObserve, "公共秩序"⟩
theorem rule_96e70077625b_49 (e : Evidence) :
    review check_96e70077625b_49 e = .matched ↔ backed check_96e70077625b_49 e :=
  matched_iff check_96e70077625b_49 e
example : tests check_96e70077625b_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文节选
第八条（节选）　禁止吸烟场所的经营者、管理者应当建立控制吸烟管理制度，
同一记录办理事项核对
-/
def check_c70095156d47_8 : Rule :=
  ⟨"禁止吸烟场所的经营者、管理者应当", false, .actBuild, "控制吸烟管理制度"⟩
theorem rule_c70095156d47_8 (e : Evidence) :
    review check_c70095156d47_8 e = .matched ↔ backed check_c70095156d47_8 e :=
  matched_iff check_c70095156d47_8 e
example : tests check_c70095156d47_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文节选
第九条（节选）　任何个人都应当遵守控制吸烟规定，
同一记录办理事项核对
-/
def check_c70095156d47_9 : Rule :=
  ⟨"任何个人都应当", false, .actObserve, "控制吸烟规定"⟩
theorem rule_c70095156d47_9 (e : Evidence) :
    review check_c70095156d47_9 e = .matched ↔ backed check_c70095156d47_9 e :=
  matched_iff check_c70095156d47_9 e
example : tests check_c70095156d47_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第十一条（节选）　兴隆湖区域的土地利用和各项建设管理活动，应当遵循生态保护优先的原则，
同一记录办理事项核对
-/
def check_4c9598dcd48e_11 : Rule :=
  ⟨"兴隆湖区域的土地利用和各项建设管理活动，应当", false, .actFollow, "生态保护优先的原则"⟩
theorem rule_4c9598dcd48e_11 (e : Evidence) :
    review check_4c9598dcd48e_11 e = .matched ↔ backed check_4c9598dcd48e_11 e :=
  matched_iff check_4c9598dcd48e_11 e
example : tests check_4c9598dcd48e_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第十一条（节选）　养犬协会、动物保护组织等社会组织，应当遵守相关法律、法规，
同一记录办理事项核对
-/
def check_ee8c05b55d4d_11 : Rule :=
  ⟨"养犬协会、动物保护组织等社会组织，应当", false, .actObserve, "相关法律、法规"⟩
theorem rule_ee8c05b55d4d_11 (e : Evidence) :
    review check_ee8c05b55d4d_11 e = .matched ↔ backed check_ee8c05b55d4d_11 e :=
  matched_iff check_ee8c05b55d4d_11 e
example : tests check_ee8c05b55d4d_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第三十二条（节选）　重大节日或者举办大型活动期间，市和县（市、区）人民政府或者经其授权的部门可以划定临时禁止携犬进入的区域和时间，
同一记录可选事项核对
-/
def check_ee8c05b55d4d_32 : Rule :=
  ⟨"重大节日或者举办大型活动期间，市和县（市、区）人民政府或者经其授权的部门可以", true, .actDemarcate, "临时禁止携犬进入的区域和时间"⟩
theorem rule_ee8c05b55d4d_32 (e : Evidence) :
    review check_ee8c05b55d4d_32 e = .matched ↔ backed check_ee8c05b55d4d_32 e :=
  matched_iff check_ee8c05b55d4d_32 e
example : tests check_ee8c05b55d4d_32 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第五条（节选）　老年人的子女及其他负有赡养扶助、扶养义务的人，应当履行对老年人经济供养、生活照料、健康关心、精神慰藉的义务。
同一记录办理事项核对
-/
def check_f429f881d0e9_5 : Rule :=
  ⟨"老年人的子女及其他负有赡养扶助、扶养义务的人，应当", false, .actFulfill, "对老年人经济供养、生活照料、健康关心、精神慰藉的义务"⟩
theorem rule_f429f881d0e9_5 (e : Evidence) :
    review check_f429f881d0e9_5 e = .matched ↔ backed check_f429f881d0e9_5 e :=
  matched_iff check_f429f881d0e9_5 e
example : tests check_f429f881d0e9_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第三条（节选）　历史文化名镇、名村和传统村落的保护应当遵循统筹规划、传承发展、合理利用、多方参与的原则，
同一记录办理事项核对
-/
def check_9df9ff1376d5_3 : Rule :=
  ⟨"历史文化名镇、名村和传统村落的保护应当", false, .actFollow, "统筹规划、传承发展、合理利用、多方参与的原则"⟩
theorem rule_9df9ff1376d5_3 (e : Evidence) :
    review check_9df9ff1376d5_3 e = .matched ↔ backed check_9df9ff1376d5_3 e :=
  matched_iff check_9df9ff1376d5_3 e
example : tests check_9df9ff1376d5_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第十八条（节选）　地下空间用于工业、商业、旅游、娱乐等经营性项目的，或者同一土地有两个以上意向用地者的，应当采取招标、拍卖、挂牌等公开竞价的方式出让地下空间建设用地使用权。
同一记录办理事项核对
-/
def check_0b453f2f8185_18 : Rule :=
  ⟨"地下空间用于工业、商业、旅游、娱乐等经营性项目的，或者同一土地有两个以上意向用地者的，应当", false, .actTake, "招标、拍卖、挂牌等公开竞价的方式出让地下空间建设用地使用权"⟩
theorem rule_0b453f2f8185_18 (e : Evidence) :
    review check_0b453f2f8185_18 e = .matched ↔ backed check_0b453f2f8185_18 e :=
  matched_iff check_0b453f2f8185_18 e
example : tests check_0b453f2f8185_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第二十七条（节选）　地下空间开发建设应当遵循绿色和共享发展理念，
同一记录办理事项核对
-/
def check_0b453f2f8185_27 : Rule :=
  ⟨"地下空间开发建设应当", false, .actFollow, "绿色和共享发展理念"⟩
theorem rule_0b453f2f8185_27 (e : Evidence) :
    review check_0b453f2f8185_27 e = .matched ↔ backed check_0b453f2f8185_27 e :=
  matched_iff check_0b453f2f8185_27 e
example : tests check_0b453f2f8185_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第六十六条（节选）　常务委员会法制工作机构应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_13842227fe27_66 : Rule :=
  ⟨"常务委员会法制工作机构应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_13842227fe27_66 (e : Evidence) :
    review check_13842227fe27_66 e = .matched ↔ backed check_13842227fe27_66 e :=
  matched_iff check_13842227fe27_66 e
example : tests check_13842227fe27_66 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第六十八条（节选）　法规、法规解释应当明确规定施行日期。
同一记录办理事项核对
-/
def check_13842227fe27_68 : Rule :=
  ⟨"法规、法规解释应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_13842227fe27_68 (e : Evidence) :
    review check_13842227fe27_68 e = .matched ↔ backed check_13842227fe27_68 e :=
  matched_iff check_13842227fe27_68 e
example : tests check_13842227fe27_68 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第二十二条（节选）　城市的重要区域、重要地段，应当编制城市设计，
同一记录办理事项核对
-/
def check_e8fa2328d344_22 : Rule :=
  ⟨"城市的重要区域、重要地段，应当", false, .actPrepare, "城市设计"⟩
theorem rule_e8fa2328d344_22 (e : Evidence) :
    review check_e8fa2328d344_22 e = .matched ↔ backed check_e8fa2328d344_22 e :=
  matched_iff check_e8fa2328d344_22 e
example : tests check_e8fa2328d344_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第二十三条（节选）　城乡规划编制单位编制城乡规划应当采取公示、座谈会、论证会等多种方式充分征求公众和专家的意见，
同一记录办理事项核对
-/
def check_e8fa2328d344_23 : Rule :=
  ⟨"城乡规划编制单位编制城乡规划应当", false, .actTake, "公示、座谈会、论证会等多种方式充分征求公众和专家的意见"⟩
theorem rule_e8fa2328d344_23 (e : Evidence) :
    review check_e8fa2328d344_23 e = .matched ↔ backed check_e8fa2328d344_23 e :=
  matched_iff check_e8fa2328d344_23 e
example : tests check_e8fa2328d344_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第三条（节选）　城市照明应当遵循统筹规划、建管并重、安全便民、节能环保、实用美观的原则，
同一记录办理事项核对
-/
def check_3c7f56a488ab_3 : Rule :=
  ⟨"城市照明应当", false, .actFollow, "统筹规划、建管并重、安全便民、节能环保、实用美观的原则"⟩
theorem rule_3c7f56a488ab_3 (e : Evidence) :
    review check_3c7f56a488ab_3 e = .matched ↔ backed check_3c7f56a488ab_3 e :=
  matched_iff check_3c7f56a488ab_3 e
example : tests check_3c7f56a488ab_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第九条（节选）　市和区（市）县人民政府及有关部门、社会团体、学校、新闻媒体等，应当开展大气污染防治法律法规宣传教育，
同一记录办理事项核对
-/
def check_e5d34c41c2db_9 : Rule :=
  ⟨"市和区（市）县人民政府及有关部门、社会团体、学校、新闻媒体等，应当", false, .actCarryOut, "大气污染防治法律法规宣传教育"⟩
theorem rule_e5d34c41c2db_9 (e : Evidence) :
    review check_e5d34c41c2db_9 e = .matched ↔ backed check_e5d34c41c2db_9 e :=
  matched_iff check_e5d34c41c2db_9 e
example : tests check_e5d34c41c2db_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第三十七条（节选）　市和区(市)县人民政府应当建立激励创业的机制，
同一记录办理事项核对
-/
def check_b038cac912cf_37 : Rule :=
  ⟨"市和区(市)县人民政府应当", false, .actBuild, "激励创业的机制"⟩
theorem rule_b038cac912cf_37 (e : Evidence) :
    review check_b038cac912cf_37 e = .matched ↔ backed check_b038cac912cf_37 e :=
  matched_iff check_b038cac912cf_37 e
example : tests check_b038cac912cf_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第二十五条（节选）　经批准在城市道路上施工、维修管道、清疏沟渠、打围作业、装卸物品的，应当采取防尘降尘措施，
同一记录办理事项核对
-/
def check_20990d653258_25 : Rule :=
  ⟨"经批准在城市道路上施工、维修管道、清疏沟渠、打围作业、装卸物品的，应当", false, .actTake, "防尘降尘措施"⟩
theorem rule_20990d653258_25 (e : Evidence) :
    review check_20990d653258_25 e = .matched ↔ backed check_20990d653258_25 e :=
  matched_iff check_20990d653258_25 e
example : tests check_20990d653258_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第五十四条（节选）　城市管理部门应当建立市容和环境卫生投诉、举报受理制度，
同一记录办理事项核对
-/
def check_20990d653258_54 : Rule :=
  ⟨"城市管理部门应当", false, .actBuild, "市容和环境卫生投诉、举报受理制度"⟩
theorem rule_20990d653258_54 (e : Evidence) :
    review check_20990d653258_54 e = .matched ↔ backed check_20990d653258_54 e :=
  matched_iff check_20990d653258_54 e
example : tests check_20990d653258_54 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第十七条（节选）　申请设置户外广告，应当提交书面申请，
同一记录办理事项核对
-/
def check_1d3a7abe210d_17 : Rule :=
  ⟨"申请设置户外广告，应当", false, .actSubmit, "书面申请"⟩
theorem rule_1d3a7abe210d_17 (e : Evidence) :
    review check_1d3a7abe210d_17 e = .matched ↔ backed check_1d3a7abe210d_17 e :=
  matched_iff check_1d3a7abe210d_17 e
example : tests check_1d3a7abe210d_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第二十二条（节选）　不可移动文物的保护维修工程应当接受文物主管部门的指导、监督，
同一记录办理事项核对
-/
def check_188a14e6b874_22 : Rule :=
  ⟨"不可移动文物的保护维修工程应当", false, .actUndergo, "文物主管部门的指导、监督"⟩
theorem rule_188a14e6b874_22 (e : Evidence) :
    review check_188a14e6b874_22 e = .matched ↔ backed check_188a14e6b874_22 e :=
  matched_iff check_188a14e6b874_22 e
example : tests check_188a14e6b874_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第二十八条（节选）　国有文物收藏单位收藏的文物，应当报请有关文物主管部门组织鉴定后入藏登记。
同一记录办理事项核对
-/
def check_188a14e6b874_28 : Rule :=
  ⟨"国有文物收藏单位收藏的文物，应当", false, .actRequest, "有关文物主管部门组织鉴定后入藏登记"⟩
theorem rule_188a14e6b874_28 (e : Evidence) :
    review check_188a14e6b874_28 e = .matched ↔ backed check_188a14e6b874_28 e :=
  matched_iff check_188a14e6b874_28 e
example : tests check_188a14e6b874_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第十一条（节选）　自行车携带6周岁以下的儿童应当设置儿童专用座椅，
同一记录办理事项核对
-/
def check_999769ae7558_11 : Rule :=
  ⟨"自行车携带6周岁以下的儿童应当", false, .actSetUp, "儿童专用座椅"⟩
theorem rule_999769ae7558_11 (e : Evidence) :
    review check_999769ae7558_11 e = .matched ↔ backed check_999769ae7558_11 e :=
  matched_iff check_999769ae7558_11 e
example : tests check_999769ae7558_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第三条（节选）　水污染防治应当遵循预防为主、防治结合、社会参与、共治共享、综合治理、区域协作、损害担责的原则，
同一记录办理事项核对
-/
def check_709a0cf85ff7_3 : Rule :=
  ⟨"水污染防治应当", false, .actFollow, "预防为主、防治结合、社会参与、共治共享、综合治理、区域协作、损害担责的原则"⟩
theorem rule_709a0cf85ff7_3 (e : Evidence) :
    review check_709a0cf85ff7_3 e = .matched ↔ backed check_709a0cf85ff7_3 e :=
  matched_iff check_709a0cf85ff7_3 e
example : tests check_709a0cf85ff7_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第六条（节选）　任何单位和个人都应当遵守水资源管理的法律、法规，
同一记录办理事项核对
-/
def check_a0564e1806c3_6 : Rule :=
  ⟨"任何单位和个人都应当", false, .actObserve, "水资源管理的法律、法规"⟩
theorem rule_a0564e1806c3_6 (e : Evidence) :
    review check_a0564e1806c3_6 e = .matched ↔ backed check_a0564e1806c3_6 e :=
  matched_iff check_a0564e1806c3_6 e
example : tests check_a0564e1806c3_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第三十条（节选）　对于盲、聋、哑人、外国人（含无国籍人）和不通晓当地语言的受援人，法律援助服务机构应当安排翻译人员。
同一记录办理事项核对
-/
def check_05f22fa19209_30 : Rule :=
  ⟨"对于盲、聋、哑人、外国人（含无国籍人）和不通晓当地语言的受援人，法律援助服务机构应当", false, .actArrange, "翻译人员"⟩
theorem rule_05f22fa19209_30 (e : Evidence) :
    review check_05f22fa19209_30 e = .matched ↔ backed check_05f22fa19209_30 e :=
  matched_iff check_05f22fa19209_30 e
example : tests check_05f22fa19209_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第十五条（节选）　市和县（市、区）人民政府规划和自然资源主管部门在核发规划许可、住建主管部门在开展消防设计审查和消防验收时，均应当审查防火间距、消防车通道、消防车登高操作场地等涉及消防安全的要素。
同一记录办理事项核对
-/
def check_1fe73089caaf_15 : Rule :=
  ⟨"市和县（市、区）人民政府规划和自然资源主管部门在核发规划许可、住建主管部门在开展消防设计审查和消防验收时，均应当", false, .actExamine, "防火间距、消防车通道、消防车登高操作场地等涉及消防安全的要素"⟩
theorem rule_1fe73089caaf_15 (e : Evidence) :
    review check_1fe73089caaf_15 e = .matched ↔ backed check_1fe73089caaf_15 e :=
  matched_iff check_1fe73089caaf_15 e
example : tests check_1fe73089caaf_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第三十三条（节选）　燃气用户实施停止使用燃气、改变燃气用途、扩大用气范围、更换或者迁移室内燃气设施等行为应当告知燃气经营者，
同一记录办理事项核对
-/
def check_4188d2d5268c_33 : Rule :=
  ⟨"燃气用户实施停止使用燃气、改变燃气用途、扩大用气范围、更换或者迁移室内燃气设施等行为应当", false, .actInform, "燃气经营者"⟩
theorem rule_4188d2d5268c_33 (e : Evidence) :
    review check_4188d2d5268c_33 e = .matched ↔ backed check_4188d2d5268c_33 e :=
  matched_iff check_4188d2d5268c_33 e
example : tests check_4188d2d5268c_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第六条（节选）　本市各级人民政府及其有关部门、新闻媒体应当开展灌区保护宣传教育活动。
同一记录办理事项核对
-/
def check_54ccddac04ca_6 : Rule :=
  ⟨"本市各级人民政府及其有关部门、新闻媒体应当", false, .actCarryOut, "灌区保护宣传教育活动"⟩
theorem rule_54ccddac04ca_6 (e : Evidence) :
    review check_54ccddac04ca_6 e = .matched ↔ backed check_54ccddac04ca_6 e :=
  matched_iff check_54ccddac04ca_6 e
example : tests check_54ccddac04ca_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第四条（节选）　饮用水水源保护应当遵循科学规划、统筹兼顾，
同一记录办理事项核对
-/
def check_316db6803b46_4 : Rule :=
  ⟨"饮用水水源保护应当", false, .actFollow, "科学规划、统筹兼顾"⟩
theorem rule_316db6803b46_4 (e : Evidence) :
    review check_316db6803b46_4 e = .matched ↔ backed check_316db6803b46_4 e :=
  matched_iff check_316db6803b46_4 e
example : tests check_316db6803b46_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
