import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第三十五条（节选）　法规部分条文被修改或者废止的，应当公布修改或者废止的决定，并同时公布新的法规文本。
条件履责分支核对
-/
def check_fd452a2f425b_35 : Rule := ⟨"法规部分条文被修改或者废止的", .caseFact, "", .duty, "公布修改或者废止的决定，并同时公布新的法规文本"⟩
theorem rule_fd452a2f425b_35 (e : Evidence) :
    favorable (review check_fd452a2f425b_35 e) ↔ supported check_fd452a2f425b_35 e :=
  review_iff check_fd452a2f425b_35 e
example : tests check_fd452a2f425b_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第十九条（节选）　在业主、业主大会选聘物业服务人之前，建设单位选聘物业服务人的，应当与选聘的物业服务人签订书面前期物业服务合同，依法约定前期物业管理事项。
条件履责分支核对
-/
def check_edf1389b5a53_19 : Rule := ⟨"在业主、业主大会选聘物业服务人之前，建设单位选聘物业服务人的", .caseFact, "", .duty, "与选聘的物业服务人签订书面前期物业服务合同，依法约定前期物业管理事项"⟩
theorem rule_edf1389b5a53_19 (e : Evidence) :
    favorable (review check_edf1389b5a53_19 e) ↔ supported check_edf1389b5a53_19 e :=
  review_iff check_edf1389b5a53_19 e
example : tests check_edf1389b5a53_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第三十二条（节选）　以出让方式取得国有土地使用权的建设项目，在签订国有土地使用权出让合同后，建设单位应当持建设项目的批准、核准、备案文件和国有土地使用权出让合同，向城乡规划主管部门领取建设用地规划许可证。
事后履责分支核对
-/
def check_8f1c9dab5d9a_32 : Rule := ⟨"以出让方式取得国有土地使用权的建设项目，在签订国有土地使用权出让合同后", .after, "建设单位", .duty, "持建设项目的批准、核准、备案文件和国有土地使用权出让合同，向城乡规划主管部门领取建设用地规划许可证"⟩
theorem rule_8f1c9dab5d9a_32 (e : Evidence) :
    favorable (review check_8f1c9dab5d9a_32 e) ↔ supported check_8f1c9dab5d9a_32 e :=
  review_iff check_8f1c9dab5d9a_32 e
example : tests check_8f1c9dab5d9a_32 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第四十二条（节选）　确需改建、扩建或者改变使用功能的，应当按照本条例第三十三条的规定重新履行规划许可程序。
条件履责分支核对
-/
def check_8f1c9dab5d9a_42 : Rule := ⟨"确需改建、扩建或者改变使用功能的", .caseFact, "", .duty, "按照本条例第三十三条的规定重新履行规划许可程序"⟩
theorem rule_8f1c9dab5d9a_42 (e : Evidence) :
    favorable (review check_8f1c9dab5d9a_42 e) ↔ supported check_8f1c9dab5d9a_42 e :=
  review_iff check_8f1c9dab5d9a_42 e
example : tests check_8f1c9dab5d9a_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第九条（节选）　公共排水设施建设单位在项目开工前，应当到城镇排水主管部门办理接收管理界定手续，明确建成后的接收、管理单位。
事前履责分支核对
-/
def check_2a9b5e9f7e0f_9 : Rule := ⟨"公共排水设施建设单位在项目开工前", .before, "", .duty, "到城镇排水主管部门办理接收管理界定手续，明确建成后的接收、管理单位"⟩
theorem rule_2a9b5e9f7e0f_9 (e : Evidence) :
    favorable (review check_2a9b5e9f7e0f_9 e) ↔ supported check_2a9b5e9f7e0f_9 e :=
  review_iff check_2a9b5e9f7e0f_9 e
example : tests check_2a9b5e9f7e0f_9 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第九条（节选）　旧城区和已建住宅区无养老服务用房或者养老服务用房未达到规划要求和建设标准的，所在地县级人民政府应当在规定期限，按照每百户不低于二十平方米、单体面积不少于二百平方米的标准，通过新建、改建、购置、置换、租赁等方式进行配置。
条件履责分支核对
-/
def check_3ac151d1dd43_9 : Rule := ⟨"旧城区和已建住宅区无养老服务用房或者养老服务用房未达到规划要求和建设标准的", .caseFact, "所在地县级人民政府", .duty, "在规定期限，按照每百户不低于二十平方米、单体面积不少于二百平方米的标准，通过新建、改建、购置、置换、租赁等方式进行配置"⟩
theorem rule_3ac151d1dd43_9 (e : Evidence) :
    favorable (review check_3ac151d1dd43_9 e) ↔ supported check_3ac151d1dd43_9 e :=
  review_iff check_3ac151d1dd43_9 e
example : tests check_3ac151d1dd43_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第九条（节选）　建筑物经鉴定属于危险房屋的，在采取加固、维修等技术措施解除危险前，不得进行装饰装修。
事前禁令分支核对
-/
def check_0ce9a52758d8_9 : Rule := ⟨"建筑物经鉴定属于危险房屋的，在采取加固、维修等技术措施解除危险前", .before, "", .ban, "进行装饰装修"⟩
theorem rule_0ce9a52758d8_9 (e : Evidence) :
    favorable (review check_0ce9a52758d8_9 e) ↔ supported check_0ce9a52758d8_9 e :=
  review_iff check_0ce9a52758d8_9 e
example : tests check_0ce9a52758d8_9 =
    [.pending, .forbiddenAct, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第二十八条（节选）　违法违规设置的户外广告，其设置人无法确认或者无法联系的，城市管理部门可以在媒体和设置现场对该户外广告相关情况以及拟采取的管理措施进行公告。
条件授权分支核对
-/
def check_5ccb4ed885ae_28 : Rule := ⟨"违法违规设置的户外广告，其设置人无法确认或者无法联系的", .caseFact, "城市管理部门", .permission, "在媒体和设置现场对该户外广告相关情况以及拟采取的管理措施进行公告"⟩
theorem rule_5ccb4ed885ae_28 (e : Evidence) :
    favorable (review check_5ccb4ed885ae_28 e) ↔ supported check_5ccb4ed885ae_28 e :=
  review_iff check_5ccb4ed885ae_28 e
example : tests check_5ccb4ed885ae_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第十四条（节选）　市、县（区）人民政府在组织编制国土空间、环境保护、文化旅游发展以及历史文化名城名镇名村、风景名胜区、传统村落等规划时，应当体现淮海战役红色资源保护和传承的要求，发挥教育传播功能。
当时履责分支核对
-/
def check_d47625cdd606_14 : Rule := ⟨"市、县（区）人民政府在组织编制国土空间、环境保护、文化旅游发展以及历史文化名城名镇名村、风景名胜区、传统村落等规划时", .atEvent, "", .duty, "体现淮海战役红色资源保护和传承的要求，发挥教育传播功能"⟩
theorem rule_d47625cdd606_14 (e : Evidence) :
    favorable (review check_d47625cdd606_14 e) ↔ supported check_d47625cdd606_14 e :=
  review_iff check_d47625cdd606_14 e
example : tests check_d47625cdd606_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第二十一条（节选）　非国有淮海战役不可移动红色物质资源有损毁危险，保护责任人不具备修缮能力的，市、县（区）人民政府应当给予帮助。
条件履责分支核对
-/
def check_d47625cdd606_21 : Rule := ⟨"非国有淮海战役不可移动红色物质资源有损毁危险，保护责任人不具备修缮能力的", .caseFact, "市、县（区）人民政府", .duty, "给予帮助"⟩
theorem rule_d47625cdd606_21 (e : Evidence) :
    favorable (review check_d47625cdd606_21 e) ↔ supported check_d47625cdd606_21 e :=
  review_iff check_d47625cdd606_21 e
example : tests check_d47625cdd606_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
