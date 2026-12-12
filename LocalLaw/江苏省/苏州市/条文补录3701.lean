import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第十五条（节选）　历史文化名城保护规划、历史文化街区保护规划在按照规定批准前，应当报市人民代表大会常务委员会审议，审议意见交由市人民政府研究处理。
事前履责分支核对
-/
def check_f0485f73fb01_15 : Rule := ⟨"历史文化名城保护规划、历史文化街区保护规划在按照规定批准前", .before, "", .duty, "报市人民代表大会常务委员会审议，审议意见交由市人民政府研究处理"⟩
theorem rule_f0485f73fb01_15 (e : Evidence) :
    favorable (review check_f0485f73fb01_15 e) ↔ supported check_f0485f73fb01_15 e :=
  review_iff check_f0485f73fb01_15 e
example : tests check_f0485f73fb01_15 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第二十九条（节选）　因教职员在履行职务中造成学生伤害的，学校承担赔偿责任后，可以向有故意或者重大过失的责任人进行追偿。
事后授权分支核对
-/
def check_a34320c337fa_29 : Rule := ⟨"因教职员在履行职务中造成学生伤害的，学校承担赔偿责任后", .after, "", .permission, "向有故意或者重大过失的责任人进行追偿"⟩
theorem rule_a34320c337fa_29 (e : Evidence) :
    favorable (review check_a34320c337fa_29 e) ↔ supported check_a34320c337fa_29 e :=
  review_iff check_a34320c337fa_29 e
example : tests check_a34320c337fa_29 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第八条（节选）　代表联名签署议案时，领衔代表应当向附议代表提供议案文本或者采取集体讨论等方式，使附议代表了解议案内容，取得一致意见。
当时履责分支核对
-/
def check_7041f0cb600a_8 : Rule := ⟨"代表联名签署议案时", .atEvent, "领衔代表", .duty, "向附议代表提供议案文本或者采取集体讨论等方式，使附议代表了解议案内容，取得一致意见"⟩
theorem rule_7041f0cb600a_8 (e : Evidence) :
    favorable (review check_7041f0cb600a_8 e) ↔ supported check_7041f0cb600a_8 e :=
  review_iff check_7041f0cb600a_8 e
example : tests check_7041f0cb600a_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第二十七条（节选）　经授权从事公共汽车客运经营活动，无正当理由超过一百八十日未经营的，或者开业以后连续一百八十日停止经营的，交通运输主管部门应当注销该经营者相应的道路运输经营许可证件和道路运输证件。
条件履责分支核对
-/
def check_b348a4d7de94_27 : Rule := ⟨"经授权从事公共汽车客运经营活动，无正当理由超过一百八十日未经营的，或者开业以后连续一百八十日停止经营的", .caseFact, "交通运输主管部门", .duty, "注销该经营者相应的道路运输经营许可证件和道路运输证件"⟩
theorem rule_b348a4d7de94_27 (e : Evidence) :
    favorable (review check_b348a4d7de94_27 e) ↔ supported check_b348a4d7de94_27 e :=
  review_iff check_b348a4d7de94_27 e
example : tests check_b348a4d7de94_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文节选
第九条（节选）　新建、改建的高速公路通车前，建设单位应当将上跨高速公路的与高速公路分离的桥梁，下穿高速公路的道路，收费站连接线等设施及时移交给原道路管理单位进行管理；
事前履责分支核对
-/
def check_730129860432_9 : Rule := ⟨"新建、改建的高速公路通车前", .before, "建设单位", .duty, "将上跨高速公路的与高速公路分离的桥梁，下穿高速公路的道路，收费站连接线等设施及时移交给原道路管理单位进行管理"⟩
theorem rule_730129860432_9 (e : Evidence) :
    favorable (review check_730129860432_9 e) ↔ supported check_730129860432_9 e :=
  review_iff check_730129860432_9 e
example : tests check_730129860432_9 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第十二条（节选）　超过限养数量的犬只，本条例施行前已经依法办理登记的，可以继续饲养。
条件授权分支核对
-/
def check_62377885dc7e_12 : Rule := ⟨"超过限养数量的犬只，本条例施行前已经依法办理登记的", .caseFact, "", .permission, "继续饲养"⟩
theorem rule_62377885dc7e_12 (e : Evidence) :
    favorable (review check_62377885dc7e_12 e) ↔ supported check_62377885dc7e_12 e :=
  review_iff check_62377885dc7e_12 e
example : tests check_62377885dc7e_12 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文节选
第二十三条（节选）　发生火灾时，出租人、承租人应当及时报警，积极配合做好火灾扑救、火灾事故调查工作。
当时履责分支核对
-/
def check_04ff206d1311_23 : Rule := ⟨"发生火灾时", .atEvent, "出租人、承租人", .duty, "及时报警，积极配合做好火灾扑救、火灾事故调查工作"⟩
theorem rule_04ff206d1311_23 (e : Evidence) :
    favorable (review check_04ff206d1311_23 e) ↔ supported check_04ff206d1311_23 e :=
  review_iff check_04ff206d1311_23 e
example : tests check_04ff206d1311_23 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第四十四条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，法制工作委员会应当会同有关的专门委员会、常务委员会工作机构，对地方性法规草案中主要制度规范的可行性、出台时机、实施的预期社会效果和可能出现的社会风险等问题进行评估。
事前履责分支核对
-/
def check_7b2fa61a8f39_44 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "法制工作委员会", .duty, "会同有关的专门委员会、常务委员会工作机构，对地方性法规草案中主要制度规范的可行性、出台时机、实施的预期社会效果和可能出现的社会风险等问题进行评估"⟩
theorem rule_7b2fa61a8f39_44 (e : Evidence) :
    favorable (review check_7b2fa61a8f39_44 e) ↔ supported check_7b2fa61a8f39_44 e :=
  review_iff check_7b2fa61a8f39_44 e
example : tests check_7b2fa61a8f39_44 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第二十二条（节选）　古建筑保护管理责任人自筹资金修缮古建筑的，市、县级市（区）人民政府应当参照市区古建筑抢修贷款贴息和奖励办法给予贷款贴息、奖励，或者按照文物维修和保护专项经费使用管理办法的规定给予补助。
条件履责分支核对
-/
def check_4b4dd3722bfd_22 : Rule := ⟨"古建筑保护管理责任人自筹资金修缮古建筑的", .caseFact, "市、县级市（区）人民政府", .duty, "参照市区古建筑抢修贷款贴息和奖励办法给予贷款贴息、奖励，或者按照文物维修和保护专项经费使用管理办法的规定给予补助"⟩
theorem rule_4b4dd3722bfd_22 (e : Evidence) :
    favorable (review check_4b4dd3722bfd_22 e) ↔ supported check_4b4dd3722bfd_22 e :=
  review_iff check_4b4dd3722bfd_22 e
example : tests check_4b4dd3722bfd_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第二十四条（节选）　对非古村落内尚存的零星古建筑，经文化部门同意，并报规划部门批准后，可以迁移到古村落中实施保护。
事后授权分支核对
-/
def check_4b4dd3722bfd_24 : Rule := ⟨"对非古村落内尚存的零星古建筑，经文化部门同意，并报规划部门批准后", .after, "", .permission, "迁移到古村落中实施保护"⟩
theorem rule_4b4dd3722bfd_24 (e : Evidence) :
    favorable (review check_4b4dd3722bfd_24 e) ↔ supported check_4b4dd3722bfd_24 e :=
  review_iff check_4b4dd3722bfd_24 e
example : tests check_4b4dd3722bfd_24 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文节选
第十四条（节选）　生产和生活设施影响、危害古树名木生长的，有关单位和个人应当按照古树名木主管部门提出的要求，在限期内采取措施，消除危害。
条件履责分支核对
-/
def check_1df5fb211bee_14 : Rule := ⟨"生产和生活设施影响、危害古树名木生长的", .caseFact, "有关单位和个人", .duty, "按照古树名木主管部门提出的要求，在限期内采取措施，消除危害"⟩
theorem rule_1df5fb211bee_14 (e : Evidence) :
    favorable (review check_1df5fb211bee_14 e) ↔ supported check_1df5fb211bee_14 e :=
  review_iff check_1df5fb211bee_14 e
example : tests check_1df5fb211bee_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第十二条（节选）　因行政区划调整等原因造成地名重名的，市、县级市地名主管部门应当综合考虑各重名地名的知名度、使用时间、调整成本等因素提出更名方案，报同级人民政府审批。
条件履责分支核对
-/
def check_6990b51241d3_12 : Rule := ⟨"因行政区划调整等原因造成地名重名的", .caseFact, "市、县级市地名主管部门", .duty, "综合考虑各重名地名的知名度、使用时间、调整成本等因素提出更名方案，报同级人民政府审批"⟩
theorem rule_6990b51241d3_12 (e : Evidence) :
    favorable (review check_6990b51241d3_12 e) ↔ supported check_6990b51241d3_12 e :=
  review_iff check_6990b51241d3_12 e
example : tests check_6990b51241d3_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第三十四条（节选）　经依法批准占用城市道路、广场等公共场地举办文化、体育、商业等活动的，举办单位或者个人应当保持环境卫生整洁，活动结束后及时拆除设置的临时设施，清除垃圾和产生的废弃物。
条件履责分支核对
-/
def check_de15729894bf_34 : Rule := ⟨"经依法批准占用城市道路、广场等公共场地举办文化、体育、商业等活动的", .caseFact, "举办单位或者个人", .duty, "保持环境卫生整洁，活动结束后及时拆除设置的临时设施，清除垃圾和产生的废弃物"⟩
theorem rule_de15729894bf_34 (e : Evidence) :
    favorable (review check_de15729894bf_34 e) ↔ supported check_de15729894bf_34 e :=
  review_iff check_de15729894bf_34 e
example : tests check_de15729894bf_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第四十一条（节选）　城市更新项目涉及修缮、整治传统民居、传统建筑组群的，应当延续其布局特征和特色风貌，运用传统工艺和现代技术合理增设厨卫、适老化等设施，提升宜居性。
条件履责分支核对
-/
def check_58fa8103b34b_41 : Rule := ⟨"城市更新项目涉及修缮、整治传统民居、传统建筑组群的", .caseFact, "", .duty, "延续其布局特征和特色风貌，运用传统工艺和现代技术合理增设厨卫、适老化等设施，提升宜居性"⟩
theorem rule_58fa8103b34b_41 (e : Evidence) :
    favorable (review check_58fa8103b34b_41 e) ↔ supported check_58fa8103b34b_41 e :=
  review_iff check_58fa8103b34b_41 e
example : tests check_58fa8103b34b_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第四十二条（节选）　城市更新项目因历史风貌保护需要，容积率受到限制的，可以按照规划实行异地补偿。
条件授权分支核对
-/
def check_58fa8103b34b_42 : Rule := ⟨"城市更新项目因历史风貌保护需要，容积率受到限制的", .caseFact, "", .permission, "按照规划实行异地补偿"⟩
theorem rule_58fa8103b34b_42 (e : Evidence) :
    favorable (review check_58fa8103b34b_42 e) ↔ supported check_58fa8103b34b_42 e :=
  review_iff check_58fa8103b34b_42 e
example : tests check_58fa8103b34b_42 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文节选
第三十二条（节选）　确实无法避让的，在设计中及施工前，建设单位应当在城市绿化行政主管部门指导下制定保护措施。
事前履责分支核对
-/
def check_9df9532956e3_32 : Rule := ⟨"确实无法避让的，在设计中及施工前", .before, "建设单位", .duty, "在城市绿化行政主管部门指导下制定保护措施"⟩
theorem rule_9df9532956e3_32 (e : Evidence) :
    favorable (review check_9df9532956e3_32 e) ↔ supported check_9df9532956e3_32 e :=
  review_iff check_9df9532956e3_32 e
example : tests check_9df9532956e3_32 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第三十八条（节选）　区人民政府和市、区有关部门未按照本条例规定履行职责或者履行职责不到位的，市、区人民政府可以按照权限约谈相关负责人。
条件授权分支核对
-/
def check_f080900bd144_38 : Rule := ⟨"区人民政府和市、区有关部门未按照本条例规定履行职责或者履行职责不到位的", .caseFact, "市、区人民政府", .permission, "按照权限约谈相关负责人"⟩
theorem rule_f080900bd144_38 (e : Evidence) :
    favorable (review check_f080900bd144_38 e) ↔ supported check_f080900bd144_38 e :=
  review_iff check_f080900bd144_38 e
example : tests check_f080900bd144_38 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第六条（节选）　市、县级文物保护单位核定公布后，文物、规划行政主管部门应当依法划定保护范围、建设控制地带，设立保护标志，建立记录档案。
事后履责分支核对
-/
def check_2e2051e25932_6 : Rule := ⟨"市、县级文物保护单位核定公布后", .after, "文物、规划行政主管部门", .duty, "依法划定保护范围、建设控制地带，设立保护标志，建立记录档案"⟩
theorem rule_2e2051e25932_6 (e : Evidence) :
    favorable (review check_2e2051e25932_6 e) ↔ supported check_2e2051e25932_6 e :=
  review_iff check_2e2051e25932_6 e
example : tests check_2e2051e25932_6 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第十五条（节选）　因公共利益确需改变市政设施使用功能的，有关单位或者部门应当按照规定组织论证或者听证，并经规划、市政设施行政主管部门批准。
条件履责分支核对
-/
def check_8cac99031325_15 : Rule := ⟨"因公共利益确需改变市政设施使用功能的", .caseFact, "有关单位或者部门", .duty, "按照规定组织论证或者听证，并经规划、市政设施行政主管部门批准"⟩
theorem rule_8cac99031325_15 (e : Evidence) :
    favorable (review check_8cac99031325_15 e) ↔ supported check_8cac99031325_15 e :=
  review_iff check_8cac99031325_15 e
example : tests check_8cac99031325_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第四十条（节选）　确需利用城市照明设施设置、张贴、悬挂宣传品和广告的，或者在城市公共照明设施上架设线缆、设置其他设施的，应当征得城市照明设施所有人或者管理人同意，按照规定办理审批手续。
条件履责分支核对
-/
def check_8cac99031325_40 : Rule := ⟨"确需利用城市照明设施设置、张贴、悬挂宣传品和广告的，或者在城市公共照明设施上架设线缆、设置其他设施的", .caseFact, "", .duty, "征得城市照明设施所有人或者管理人同意，按照规定办理审批手续"⟩
theorem rule_8cac99031325_40 (e : Evidence) :
    favorable (review check_8cac99031325_40 e) ↔ supported check_8cac99031325_40 e :=
  review_iff check_8cac99031325_40 e
example : tests check_8cac99031325_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
原文节选
第三十条（节选）　为慈善事业做出较大贡献的个人，因其本人或者家庭生活遇到困难，向慈善组织提出救助申请的，慈善组织应当优先予以救助。
条件履责分支核对
-/
def check_e5161a844eab_30 : Rule := ⟨"为慈善事业做出较大贡献的个人，因其本人或者家庭生活遇到困难，向慈善组织提出救助申请的", .caseFact, "慈善组织", .duty, "优先予以救助"⟩
theorem rule_e5161a844eab_30 (e : Evidence) :
    favorable (review check_e5161a844eab_30 e) ↔ supported check_e5161a844eab_30 e :=
  review_iff check_e5161a844eab_30 e
example : tests check_e5161a844eab_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文节选
第三十七条（节选）　电梯故障频发或者存在其他安全管理问题的，特种设备安全监督管理部门可以约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除电梯安全隐患。
条件授权分支核对
-/
def check_e4260a4354b5_37 : Rule := ⟨"电梯故障频发或者存在其他安全管理问题的", .caseFact, "特种设备安全监督管理部门", .permission, "约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除电梯安全隐患"⟩
theorem rule_e4260a4354b5_37 (e : Evidence) :
    favorable (review check_e4260a4354b5_37 e) ↔ supported check_e4260a4354b5_37 e :=
  review_iff check_e4260a4354b5_37 e
example : tests check_e4260a4354b5_37 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第十七条（节选）　年取用水十万立方米以上的建设项目，建设单位在组织工程竣工验收时，应当有水行政主管部门参加。
当时履责分支核对
-/
def check_768ada05973f_17 : Rule := ⟨"年取用水十万立方米以上的建设项目，建设单位在组织工程竣工验收时", .atEvent, "", .duty, "有水行政主管部门参加"⟩
theorem rule_768ada05973f_17 (e : Evidence) :
    favorable (review check_768ada05973f_17 e) ↔ supported check_768ada05973f_17 e :=
  review_iff check_768ada05973f_17 e
example : tests check_768ada05973f_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
