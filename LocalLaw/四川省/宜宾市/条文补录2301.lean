import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第十五条（节选）　申请列入年度立法计划的立法项目，提出项目的单位应当提交立项申请报告和地方性法规建议稿，并明确拟提请市人民代表大会常务委员会审议的时间。
并列行为核对
-/
def check_6debdb6cee23_15 : Rule := ⟨"申请列入年度立法计划的立法项目，提出项目的单位", "提交立项申请报告和地方性法规建议稿", .none, "明确拟提请市人民代表大会常务委员会审议的时间"⟩
theorem rule_6debdb6cee23_15 (e : Evidence) :
    review check_6debdb6cee23_15 e = .met ↔ fulfilled check_6debdb6cee23_15 e :=
  met_iff check_6debdb6cee23_15 e
example : tests check_6debdb6cee23_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第二十条（节选）　市人民代表大会常务委员会制定年度立法计划应当加强与省人民代表大会常务委员会法制工作机构的沟通，并在每年11月底前将下一年度立法计划书面报送省人民代表大会常务委员会。
并列行为核对
-/
def check_6debdb6cee23_20 : Rule := ⟨"市人民代表大会常务委员会制定年度立法计划", "加强与省人民代表大会常务委员会法制工作机构的沟通", .none, "在每年11月底前将下一年度立法计划书面报送省人民代表大会常务委员会"⟩
theorem rule_6debdb6cee23_20 (e : Evidence) :
    review check_6debdb6cee23_20 e = .met ↔ fulfilled check_6debdb6cee23_20 e :=
  met_iff check_6debdb6cee23_20 e
example : tests check_6debdb6cee23_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第二十四条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供论证情况、听证情况、基础信息等必要的参阅材料。
并列行为核对
-/
def check_6debdb6cee23_24 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供论证情况、听证情况、基础信息等必要的参阅材料"⟩
theorem rule_6debdb6cee23_24 (e : Evidence) :
    review check_6debdb6cee23_24 e = .met ↔ fulfilled check_6debdb6cee23_24 e :=
  met_iff check_6debdb6cee23_24 e
example : tests check_6debdb6cee23_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_6debdb6cee23_32 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_6debdb6cee23_32 (e : Evidence) :
    review check_6debdb6cee23_32 e = .met ↔ fulfilled check_6debdb6cee23_32 e :=
  met_iff check_6debdb6cee23_32 e
example : tests check_6debdb6cee23_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第二十二条（节选）　提供专业服务的企业，应当依法经营，并按照城乡环境卫生作业服务规范和约定要求进行作业。
并列行为核对
-/
def check_b4f1c5c264b9_22 : Rule := ⟨"提供专业服务的企业，", "依法经营", .none, "按照城乡环境卫生作业服务规范和约定要求进行作业"⟩
theorem rule_b4f1c5c264b9_22 (e : Evidence) :
    review check_b4f1c5c264b9_22 e = .met ↔ fulfilled check_b4f1c5c264b9_22 e :=
  met_iff check_b4f1c5c264b9_22 e
example : tests check_b4f1c5c264b9_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宜宾市农村生活环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd
原文节选
第三十八条（节选）　畜禽养殖专业户应当配套建设相应的畜禽养殖污染防治设施，并确保其正常运行。
并列行为核对
-/
def check_b4f1c5c264b9_38 : Rule := ⟨"畜禽养殖专业户", "配套建设相应的畜禽养殖污染防治设施", .none, "确保其正常运行"⟩
theorem rule_b4f1c5c264b9_38 (e : Evidence) :
    review check_b4f1c5c264b9_38 e = .met ↔ fulfilled check_b4f1c5c264b9_38 e :=
  met_iff check_b4f1c5c264b9_38 e
example : tests check_b4f1c5c264b9_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第七条（节选）　新闻媒体应当采取多种形式开展南广河流域生态环境保护和绿色发展的宣传教育，并依法对违法行为进行舆论监督。
并列依据核对
-/
def check_3e0cae0666fa_7 : Rule := ⟨"新闻媒体", "采取多种形式开展南广河流域生态环境保护和绿色发展的宣传教育", .legalBasis "依法", "对违法行为进行舆论监督"⟩
theorem rule_3e0cae0666fa_7 (e : Evidence) :
    review check_3e0cae0666fa_7 e = .met ↔ fulfilled check_3e0cae0666fa_7 e :=
  met_iff check_3e0cae0666fa_7 e
example : tests check_3e0cae0666fa_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第二十一条（节选）　地下管线工程与主体工程同步建设的，主体工程建设单位应当统筹管理主体工程和地下管线工程，合理安排地下管线工程建设工期，并向地下管线工程建设单位提供真实、准确、完整的地下管线现状资料。
并列行为核对
-/
def check_5791222809b9_21 : Rule := ⟨"地下管线工程与主体工程同步建设的，主体工程建设单位", "统筹管理主体工程和地下管线工程，合理安排地下管线工程建设工期", .none, "向地下管线工程建设单位提供真实、准确、完整的地下管线现状资料"⟩
theorem rule_5791222809b9_21 (e : Evidence) :
    review check_5791222809b9_21 e = .met ↔ fulfilled check_5791222809b9_21 e :=
  met_iff check_5791222809b9_21 e
example : tests check_5791222809b9_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第二十九条（节选）　地下管线出现故障、险情等突发事件时，地下管线产权、管理单位应当先行组织抢修，同时通知地下管线所在地县级以上人民政府建设、市政道路、交通运输等主管部门，并在二十四小时内补办手续；
并列行为核对
-/
def check_5791222809b9_29 : Rule := ⟨"地下管线出现故障、险情等突发事件时，地下管线产权、管理单位", "先行组织抢修，同时通知地下管线所在地县级以上人民政府建设、市政道路、交通运输等主管部门", .none, "在二十四小时内补办手续"⟩
theorem rule_5791222809b9_29 (e : Evidence) :
    review check_5791222809b9_29 e = .met ↔ fulfilled check_5791222809b9_29 e :=
  met_iff check_5791222809b9_29 e
example : tests check_5791222809b9_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第三十条（节选）　地下管线产权、管理单位废弃地下管线，应当征求行业主管部门意见，并报地下管线所在地县级以上人民政府城乡规划主管部门备案。
并列行为核对
-/
def check_5791222809b9_30 : Rule := ⟨"地下管线产权、管理单位废弃地下管线，", "征求行业主管部门意见", .none, "报地下管线所在地县级以上人民政府城乡规划主管部门备案"⟩
theorem rule_5791222809b9_30 (e : Evidence) :
    review check_5791222809b9_30 e = .met ↔ fulfilled check_5791222809b9_30 e :=
  met_iff check_5791222809b9_30 e
example : tests check_5791222809b9_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
