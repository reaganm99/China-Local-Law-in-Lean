import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文节选
第三十一条（节选）　在重点管理区内，本条例施行前已饲养的超出限养数量的非禁养犬只，养犬人自本条例施行之日起一个月内办理养犬登记的，可以继续饲养。
条件授权分支核对
-/
def check_65ac9a69cffc_31 : Rule := ⟨"在重点管理区内，本条例施行前已饲养的超出限养数量的非禁养犬只，养犬人自本条例施行之日起一个月内办理养犬登记的", .caseFact, "", .permission, "继续饲养"⟩
theorem rule_65ac9a69cffc_31 (e : Evidence) :
    favorable (review check_65ac9a69cffc_31 e) ↔ supported check_65ac9a69cffc_31 e :=
  review_iff check_65ac9a69cffc_31 e
example : tests check_65ac9a69cffc_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第十一条（节选）　未经核实或者经核实不符合规划条件的，建设单位不得组织竣工验收。
条件禁令分支核对
-/
def check_bd1639866ec0_11 : Rule := ⟨"未经核实或者经核实不符合规划条件的", .caseFact, "建设单位", .ban, "组织竣工验收"⟩
theorem rule_bd1639866ec0_11 (e : Evidence) :
    favorable (review check_bd1639866ec0_11 e) ↔ supported check_bd1639866ec0_11 e :=
  review_iff check_bd1639866ec0_11 e
example : tests check_bd1639866ec0_11 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第十三条（节选）　房地产开发项目土地使用权出让或者划拨前，住房城乡建设部门应当会同自然资源和规划、民政等部门，在建设条件意见书中明确社区养老服务设施的建设标准、投资来源、产权归属、完成时限、移交方式等内容。
事前履责分支核对
-/
def check_bd1639866ec0_13 : Rule := ⟨"房地产开发项目土地使用权出让或者划拨前", .before, "住房城乡建设部门", .duty, "会同自然资源和规划、民政等部门，在建设条件意见书中明确社区养老服务设施的建设标准、投资来源、产权归属、完成时限、移交方式等内容"⟩
theorem rule_bd1639866ec0_13 (e : Evidence) :
    favorable (review check_bd1639866ec0_13 e) ↔ supported check_bd1639866ec0_13 e :=
  review_iff check_bd1639866ec0_13 e
example : tests check_bd1639866ec0_13 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第三十条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经一次常务委员会会议审议即交付表决。
条件授权分支核对
-/
def check_77fa3048e858_30 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经一次常务委员会会议审议即交付表决"⟩
theorem rule_77fa3048e858_30 (e : Evidence) :
    favorable (review check_77fa3048e858_30 e) ↔ supported check_77fa3048e858_30 e :=
  review_iff check_77fa3048e858_30 e
example : tests check_77fa3048e858_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第三十九条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_77fa3048e858_39 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_77fa3048e858_39 (e : Evidence) :
    favorable (review check_77fa3048e858_39 e) ↔ supported check_77fa3048e858_39 e :=
  review_iff check_77fa3048e858_39 e
example : tests check_77fa3048e858_39 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第八条（节选）　新建、改建、扩建工程项目，需要配套建设城市供水设施的，应当与主体工程同时设计、同时施工、同时投入使用。
条件履责分支核对
-/
def check_331ac3496683_8 : Rule := ⟨"新建、改建、扩建工程项目，需要配套建设城市供水设施的", .caseFact, "", .duty, "与主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_331ac3496683_8 (e : Evidence) :
    favorable (review check_331ac3496683_8 e) ↔ supported check_331ac3496683_8 e :=
  review_iff check_331ac3496683_8 e
example : tests check_331ac3496683_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第二十六条（节选）　因安全生产违法行为造成重大事故隐患或者导致重大事故，致使国家利益或者社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。
条件授权分支核对
-/
def check_a3518b1c0700_26 : Rule := ⟨"因安全生产违法行为造成重大事故隐患或者导致重大事故，致使国家利益或者社会公共利益受到侵害的", .caseFact, "人民检察院", .permission, "依法提起公益诉讼"⟩
theorem rule_a3518b1c0700_26 (e : Evidence) :
    favorable (review check_a3518b1c0700_26 e) ↔ supported check_a3518b1c0700_26 e :=
  review_iff check_a3518b1c0700_26 e
example : tests check_a3518b1c0700_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第二十九条（节选）　对危险房屋采取加固处理方式解危的，应当由原设计单位或者具有相应资质等级的设计单位出具加固设计方案，并委托具有相应资质的施工单位进行施工。
条件履责分支核对
-/
def check_07aa9b60418a_29 : Rule := ⟨"对危险房屋采取加固处理方式解危的", .caseFact, "", .duty, "由原设计单位或者具有相应资质等级的设计单位出具加固设计方案，并委托具有相应资质的施工单位进行施工"⟩
theorem rule_07aa9b60418a_29 (e : Evidence) :
    favorable (review check_07aa9b60418a_29 e) ↔ supported check_07aa9b60418a_29 e :=
  review_iff check_07aa9b60418a_29 e
example : tests check_07aa9b60418a_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第四十二条（节选）　农村低收入群体等特殊困难家庭的房屋需要应急排险或者出现严重蚁害的，乡镇人民政府、街道办事处应当给予救助，采取措施治理房屋险情和蚁害。
条件履责分支核对
-/
def check_07aa9b60418a_42 : Rule := ⟨"农村低收入群体等特殊困难家庭的房屋需要应急排险或者出现严重蚁害的", .caseFact, "乡镇人民政府、街道办事处", .duty, "给予救助，采取措施治理房屋险情和蚁害"⟩
theorem rule_07aa9b60418a_42 (e : Evidence) :
    favorable (review check_07aa9b60418a_42 e) ↔ supported check_07aa9b60418a_42 e :=
  review_iff check_07aa9b60418a_42 e
example : tests check_07aa9b60418a_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第二十四条（节选）　临时性出海人员出海前，应当接受海上交通安全教育，确保掌握必要的安全和救生知识。
事前履责分支核对
-/
def check_f8f28f0c95a6_24 : Rule := ⟨"临时性出海人员出海前", .before, "", .duty, "接受海上交通安全教育，确保掌握必要的安全和救生知识"⟩
theorem rule_f8f28f0c95a6_24 (e : Evidence) :
    favorable (review check_f8f28f0c95a6_24 e) ↔ supported check_f8f28f0c95a6_24 e :=
  review_iff check_f8f28f0c95a6_24 e
example : tests check_f8f28f0c95a6_24 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第三十五条（节选）　海上旅游景区经营人将海上休闲活动项目、场所发包或者出租时，应当签订安全生产管理协议，约定各自的安全生产管理职责，并核查有关设施设备合格证明等资料。
当时履责分支核对
-/
def check_f8f28f0c95a6_35 : Rule := ⟨"海上旅游景区经营人将海上休闲活动项目、场所发包或者出租时", .atEvent, "", .duty, "签订安全生产管理协议，约定各自的安全生产管理职责，并核查有关设施设备合格证明等资料"⟩
theorem rule_f8f28f0c95a6_35 (e : Evidence) :
    favorable (review check_f8f28f0c95a6_35 e) ↔ supported check_f8f28f0c95a6_35 e :=
  review_iff check_f8f28f0c95a6_35 e
example : tests check_f8f28f0c95a6_35 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第十五条（节选）　因建设环境、内容、功能等因素制约而不能完全遵循海绵城市建设规范标准的项目，经住房城乡建设部门组织专家论证后，可以适当降低海绵城市建设相关要求。
事后授权分支核对
-/
def check_dc5d019adc77_15 : Rule := ⟨"因建设环境、内容、功能等因素制约而不能完全遵循海绵城市建设规范标准的项目，经住房城乡建设部门组织专家论证后", .after, "", .permission, "适当降低海绵城市建设相关要求"⟩
theorem rule_dc5d019adc77_15 (e : Evidence) :
    favorable (review check_dc5d019adc77_15 e) ↔ supported check_dc5d019adc77_15 e :=
  review_iff check_dc5d019adc77_15 e
example : tests check_dc5d019adc77_15 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
