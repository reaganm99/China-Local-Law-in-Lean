import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第二条（节选）　市政府规章的备案审查等活动，依照本条例的有关规定执行。
按明文援引核对办理
-/
def check_36c6976a8d08_2 : Rule :=
  ⟨"市政府规章的备案审查等活动，", "依照", "本条例的有关规定", "执行", .direct⟩
theorem rule_36c6976a8d08_2 (e : Evidence) :
    review check_36c6976a8d08_2 e = success check_36c6976a8d08_2.mode ↔
    e.scope check_36c6976a8d08_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_36c6976a8d08_2.authority = .yes ∧ e.version check_36c6976a8d08_2.authority = .yes ∧
    route check_36c6976a8d08_2 e = .yes ∧ e.performed check_36c6976a8d08_2.act = .yes ∧
    e.conformity check_36c6976a8d08_2.authority check_36c6976a8d08_2.act = .yes :=
  success_iff check_36c6976a8d08_2 e
example : tests check_36c6976a8d08_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第八条（节选）　严格执行请示报告制度，地方立法工作中的重大事项，按照党领导立法工作的有关规定及时请示报告。
按明文援引核对办理
-/
def check_36c6976a8d08_8 : Rule :=
  ⟨"严格执行请示报告制度，地方立法工作中的重大事项，", "按照", "党领导立法工作的有关规定", "及时请示报告", .direct⟩
theorem rule_36c6976a8d08_8 (e : Evidence) :
    review check_36c6976a8d08_8 e = success check_36c6976a8d08_8.mode ↔
    e.scope check_36c6976a8d08_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_36c6976a8d08_8.authority = .yes ∧ e.version check_36c6976a8d08_8.authority = .yes ∧
    route check_36c6976a8d08_8 e = .yes ∧ e.performed check_36c6976a8d08_8.act = .yes ∧
    e.conformity check_36c6976a8d08_8.authority check_36c6976a8d08_8.act = .yes :=
  success_iff check_36c6976a8d08_8 e
example : tests check_36c6976a8d08_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第三十七条（节选）　代表向市人民代表大会提出的对于各方面工作的建议、批评和意见，依照法律和有关规定办理。
按明文援引核对办理
-/
def check_212099df0f53_37 : Rule :=
  ⟨"代表向市人民代表大会提出的对于各方面工作的建议、批评和意见，", "依照", "法律和有关规定", "办理", .direct⟩
theorem rule_212099df0f53_37 (e : Evidence) :
    review check_212099df0f53_37 e = success check_212099df0f53_37.mode ↔
    e.scope check_212099df0f53_37.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_212099df0f53_37.authority = .yes ∧ e.version check_212099df0f53_37.authority = .yes ∧
    route check_212099df0f53_37 e = .yes ∧ e.performed check_212099df0f53_37.act = .yes ∧
    e.conformity check_212099df0f53_37.authority check_212099df0f53_37.act = .yes :=
  success_iff check_212099df0f53_37 e
example : tests check_212099df0f53_37 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第四十三条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章节有关规定执行。
按参照援引核对办理
-/
def check_212099df0f53_43 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章节有关规定", "执行", .analogous⟩
theorem rule_212099df0f53_43 (e : Evidence) :
    review check_212099df0f53_43 e = success check_212099df0f53_43.mode ↔
    e.scope check_212099df0f53_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_212099df0f53_43.authority = .yes ∧ e.version check_212099df0f53_43.authority = .yes ∧
    route check_212099df0f53_43 e = .yes ∧ e.performed check_212099df0f53_43.act = .yes ∧
    e.conformity check_212099df0f53_43.authority check_212099df0f53_43.act = .yes :=
  success_iff check_212099df0f53_43 e
example : tests check_212099df0f53_43 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第二十二条（节选）　供水企业应当按照规定对达到更换年限的水表予以更换。
按明文援引核对办理
-/
def check_eebe28fada6e_22 : Rule :=
  ⟨"供水企业应当", "按照", "规定", "对达到更换年限的水表予以更换", .direct⟩
theorem rule_eebe28fada6e_22 (e : Evidence) :
    review check_eebe28fada6e_22 e = success check_eebe28fada6e_22.mode ↔
    e.scope check_eebe28fada6e_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_eebe28fada6e_22.authority = .yes ∧ e.version check_eebe28fada6e_22.authority = .yes ∧
    route check_eebe28fada6e_22 e = .yes ∧ e.performed check_eebe28fada6e_22.act = .yes ∧
    e.conformity check_eebe28fada6e_22.authority check_eebe28fada6e_22.act = .yes :=
  success_iff check_eebe28fada6e_22 e
example : tests check_eebe28fada6e_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第九条（节选）　符合国家有关规定条件，从事科技成果转化咨询、科技信息服务等的科技中介服务机构，按照规定享受非营利科研机构的优惠政策。
按明文援引核对办理
-/
def check_48f4f5e7cbf3_9 : Rule :=
  ⟨"符合国家有关规定条件，从事科技成果转化咨询、科技信息服务等的科技中介服务机构，", "按照", "规定", "享受非营利科研机构的优惠政策", .direct⟩
theorem rule_48f4f5e7cbf3_9 (e : Evidence) :
    review check_48f4f5e7cbf3_9 e = success check_48f4f5e7cbf3_9.mode ↔
    e.scope check_48f4f5e7cbf3_9.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_48f4f5e7cbf3_9.authority = .yes ∧ e.version check_48f4f5e7cbf3_9.authority = .yes ∧
    route check_48f4f5e7cbf3_9 e = .yes ∧ e.performed check_48f4f5e7cbf3_9.act = .yes ∧
    e.conformity check_48f4f5e7cbf3_9.authority check_48f4f5e7cbf3_9.act = .yes :=
  success_iff check_48f4f5e7cbf3_9 e
example : tests check_48f4f5e7cbf3_9 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第五十四条（节选）　建设工程应当纳入工程项目联合审批平台，按照联合验收的相关规定进行验收。
按明文援引核对办理
-/
def check_a10de80f26eb_54 : Rule :=
  ⟨"建设工程应当纳入工程项目联合审批平台，", "按照", "联合验收的相关规定", "进行验收", .direct⟩
theorem rule_a10de80f26eb_54 (e : Evidence) :
    review check_a10de80f26eb_54 e = success check_a10de80f26eb_54.mode ↔
    e.scope check_a10de80f26eb_54.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_a10de80f26eb_54.authority = .yes ∧ e.version check_a10de80f26eb_54.authority = .yes ∧
    route check_a10de80f26eb_54 e = .yes ∧ e.performed check_a10de80f26eb_54.act = .yes ∧
    e.conformity check_a10de80f26eb_54.authority check_a10de80f26eb_54.act = .yes :=
  success_iff check_a10de80f26eb_54 e
example : tests check_a10de80f26eb_54 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第十九条（节选）　外国投资者以其在中国境内的投资收益在中国境内扩大投资的，按照国家有关规定享受相关税收优惠政策。
按明文援引核对办理
-/
def check_f976b1814a85_19 : Rule :=
  ⟨"外国投资者以其在中国境内的投资收益在中国境内扩大投资的，", "按照", "国家有关规定", "享受相关税收优惠政策", .direct⟩
theorem rule_f976b1814a85_19 (e : Evidence) :
    review check_f976b1814a85_19 e = success check_f976b1814a85_19.mode ↔
    e.scope check_f976b1814a85_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_f976b1814a85_19.authority = .yes ∧ e.version check_f976b1814a85_19.authority = .yes ∧
    route check_f976b1814a85_19 e = .yes ∧ e.performed check_f976b1814a85_19.act = .yes ∧
    e.conformity check_f976b1814a85_19.authority check_f976b1814a85_19.act = .yes :=
  success_iff check_f976b1814a85_19 e
example : tests check_f976b1814a85_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第二十八条（节选）　取水单位和个人，应当按照规定向水行政主管部门申请取水许可证，并缴纳水资源费，取得取水权。
按明文援引核对办理
-/
def check_0e48293ea89e_28 : Rule :=
  ⟨"取水单位和个人，应当", "按照", "规定", "向水行政主管部门申请取水许可证，并缴纳水资源费，取得取水权", .direct⟩
theorem rule_0e48293ea89e_28 (e : Evidence) :
    review check_0e48293ea89e_28 e = success check_0e48293ea89e_28.mode ↔
    e.scope check_0e48293ea89e_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0e48293ea89e_28.authority = .yes ∧ e.version check_0e48293ea89e_28.authority = .yes ∧
    route check_0e48293ea89e_28 e = .yes ∧ e.performed check_0e48293ea89e_28.act = .yes ∧
    e.conformity check_0e48293ea89e_28.authority check_0e48293ea89e_28.act = .yes :=
  success_iff check_0e48293ea89e_28 e
example : tests check_0e48293ea89e_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第十四条（节选）　在本条例实施前，海域使用实行承包经营的，其承包合同期限超出国家海域使用最高年限规定的，本条例实施后，依照前款的规定，调整原承包合同约定的承包期限。
按明文援引核对办理
-/
def check_b0d9c219fc9c_14 : Rule :=
  ⟨"在本条例实施前，海域使用实行承包经营的，其承包合同期限超出国家海域使用最高年限规定的，本条例实施后，", "依照", "前款的规定", "调整原承包合同约定的承包期限", .direct⟩
theorem rule_b0d9c219fc9c_14 (e : Evidence) :
    review check_b0d9c219fc9c_14 e = success check_b0d9c219fc9c_14.mode ↔
    e.scope check_b0d9c219fc9c_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b0d9c219fc9c_14.authority = .yes ∧ e.version check_b0d9c219fc9c_14.authority = .yes ∧
    route check_b0d9c219fc9c_14 e = .yes ∧ e.performed check_b0d9c219fc9c_14.act = .yes ∧
    e.conformity check_b0d9c219fc9c_14.authority check_b0d9c219fc9c_14.act = .yes :=
  success_iff check_b0d9c219fc9c_14 e
example : tests check_b0d9c219fc9c_14 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第二十二条（节选）　本条例施行前，将海域承包给非本集体经济组织成员的，应当在承包合同期满后，按照前款规定重新确定承包经营权。
按明文援引核对办理
-/
def check_b0d9c219fc9c_22 : Rule :=
  ⟨"本条例施行前，将海域承包给非本集体经济组织成员的，应当在承包合同期满后，", "按照", "前款规定", "重新确定承包经营权", .direct⟩
theorem rule_b0d9c219fc9c_22 (e : Evidence) :
    review check_b0d9c219fc9c_22 e = success check_b0d9c219fc9c_22.mode ↔
    e.scope check_b0d9c219fc9c_22.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b0d9c219fc9c_22.authority = .yes ∧ e.version check_b0d9c219fc9c_22.authority = .yes ∧
    route check_b0d9c219fc9c_22 e = .yes ∧ e.performed check_b0d9c219fc9c_22.act = .yes ∧
    e.conformity check_b0d9c219fc9c_22.authority check_b0d9c219fc9c_22.act = .yes :=
  success_iff check_b0d9c219fc9c_22 e
example : tests check_b0d9c219fc9c_22 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第二十六条（节选）　继承、转让海域使用权，实现抵押权，以及改变海域用途的变更登记程序，依照有关规定办理。
按明文援引核对办理
-/
def check_b0d9c219fc9c_26 : Rule :=
  ⟨"继承、转让海域使用权，实现抵押权，以及改变海域用途的变更登记程序，", "依照", "有关规定", "办理", .direct⟩
theorem rule_b0d9c219fc9c_26 (e : Evidence) :
    review check_b0d9c219fc9c_26 e = success check_b0d9c219fc9c_26.mode ↔
    e.scope check_b0d9c219fc9c_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b0d9c219fc9c_26.authority = .yes ∧ e.version check_b0d9c219fc9c_26.authority = .yes ∧
    route check_b0d9c219fc9c_26 e = .yes ∧ e.performed check_b0d9c219fc9c_26.act = .yes ∧
    e.conformity check_b0d9c219fc9c_26.authority check_b0d9c219fc9c_26.act = .yes :=
  success_iff check_b0d9c219fc9c_26 e
example : tests check_b0d9c219fc9c_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第四十一条（节选）　在本市管理范围的内水、领海使用特定海域不足3个月，可能对用海安全、海上交通安全和其他用海活动造成重大影响的排他性用海活动，参照本条例的有关规定办理临时海域使用证。
按参照援引核对办理
-/
def check_b0d9c219fc9c_41 : Rule :=
  ⟨"在本市管理范围的内水、领海使用特定海域不足3个月，可能对用海安全、海上交通安全和其他用海活动造成重大影响的排他性用海活动，", "参照", "本条例的有关规定", "办理临时海域使用证", .analogous⟩
theorem rule_b0d9c219fc9c_41 (e : Evidence) :
    review check_b0d9c219fc9c_41 e = success check_b0d9c219fc9c_41.mode ↔
    e.scope check_b0d9c219fc9c_41.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b0d9c219fc9c_41.authority = .yes ∧ e.version check_b0d9c219fc9c_41.authority = .yes ∧
    route check_b0d9c219fc9c_41 e = .yes ∧ e.performed check_b0d9c219fc9c_41.act = .yes ∧
    e.conformity check_b0d9c219fc9c_41.authority check_b0d9c219fc9c_41.act = .yes :=
  success_iff check_b0d9c219fc9c_41 e
example : tests check_b0d9c219fc9c_41 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第二条（节选）　在本市管辖海域以外从事前款规定的活动，造成本市管辖海域污染和海洋生态破坏的，按照法律、法规以及本条例有关规定执行。
按明文援引核对办理
-/
def check_5dad91f0e2d5_2 : Rule :=
  ⟨"在本市管辖海域以外从事前款规定的活动，造成本市管辖海域污染和海洋生态破坏的，", "按照", "法律、法规以及本条例有关规定", "执行", .direct⟩
theorem rule_5dad91f0e2d5_2 (e : Evidence) :
    review check_5dad91f0e2d5_2 e = success check_5dad91f0e2d5_2.mode ↔
    e.scope check_5dad91f0e2d5_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5dad91f0e2d5_2.authority = .yes ∧ e.version check_5dad91f0e2d5_2.authority = .yes ∧
    route check_5dad91f0e2d5_2 e = .yes ∧ e.performed check_5dad91f0e2d5_2.act = .yes ∧
    e.conformity check_5dad91f0e2d5_2.authority check_5dad91f0e2d5_2.act = .yes :=
  success_iff check_5dad91f0e2d5_2 e
example : tests check_5dad91f0e2d5_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
