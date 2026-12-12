import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第三十一条（节选）　省人大常委会审议提请任命的省人民政府秘书长、厅长、委员会主任等政府组成人员，省监察委员会副主任、省高级人民法院副院长、省人民检察院副检察长时，拟任命人员应当到会并作供职发言。
当时履责分支核对
-/
def check_9dd387639822_31 : Rule := ⟨"省人大常委会审议提请任命的省人民政府秘书长、厅长、委员会主任等政府组成人员，省监察委员会副主任、省高级人民法院副院长、省人民检察院副检察长时", .atEvent, "拟任命人员", .duty, "到会并作供职发言"⟩
theorem rule_9dd387639822_31 (e : Evidence) :
    favorable (review check_9dd387639822_31 e) ↔ supported check_9dd387639822_31 e :=
  review_iff check_9dd387639822_31 e
example : tests check_9dd387639822_31 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第三十三条（节选）　对提请省人大常委会任命而未获得通过的人选，提请机关认为必要的，可以再次提请省人大常委会任命。
条件授权分支核对
-/
def check_9dd387639822_33 : Rule := ⟨"对提请省人大常委会任命而未获得通过的人选，提请机关认为必要的", .caseFact, "", .permission, "再次提请省人大常委会任命"⟩
theorem rule_9dd387639822_33 (e : Evidence) :
    favorable (review check_9dd387639822_33 e) ↔ supported check_9dd387639822_33 e :=
  review_iff check_9dd387639822_33 e
example : tests check_9dd387639822_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第十七条（节选）　省人民代表大会选举产生的全国人民代表大会代表在任期内因故出缺时，在省人民代表大会闭会期间，可以由常务委员会补选。
期间授权分支核对
-/
def check_f38deb8c9401_17 : Rule := ⟨"省人民代表大会选举产生的全国人民代表大会代表在任期内因故出缺时，在省人民代表大会闭会期间", .during, "", .permission, "由常务委员会补选"⟩
theorem rule_f38deb8c9401_17 (e : Evidence) :
    favorable (review check_f38deb8c9401_17 e) ↔ supported check_f38deb8c9401_17 e :=
  review_iff check_f38deb8c9401_17 e
example : tests check_f38deb8c9401_17 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第三十二条（节选）　常务委员会分组会议或者联组会议对议案或者有关报告进行审议时，应当通知有关部门派人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_f38deb8c9401_32 : Rule := ⟨"常务委员会分组会议或者联组会议对议案或者有关报告进行审议时", .atEvent, "", .duty, "通知有关部门派人到会，听取意见，回答询问"⟩
theorem rule_f38deb8c9401_32 (e : Evidence) :
    favorable (review check_f38deb8c9401_32 e) ↔ supported check_f38deb8c9401_32 e :=
  review_iff check_f38deb8c9401_32 e
example : tests check_f38deb8c9401_32 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第五十条（节选）　企业违反本条例规定，无故未开展工资集体协商的，不得参加劳动关系和谐单位评选。
条件禁令分支核对
-/
def check_044effc70ce4_50 : Rule := ⟨"企业违反本条例规定，无故未开展工资集体协商的", .caseFact, "", .ban, "参加劳动关系和谐单位评选"⟩
theorem rule_044effc70ce4_50 (e : Evidence) :
    favorable (review check_044effc70ce4_50 e) ↔ supported check_044effc70ce4_50 e :=
  review_iff check_044effc70ce4_50 e
example : tests check_044effc70ce4_50 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第六条（节选）　对探索中出现失误或者偏差，符合规定条件的，可以予以免责或者减轻责任。
条件授权分支核对
-/
def check_f3f86511181f_6 : Rule := ⟨"对探索中出现失误或者偏差，符合规定条件的", .caseFact, "", .permission, "予以免责或者减轻责任"⟩
theorem rule_f3f86511181f_6 (e : Evidence) :
    favorable (review check_f3f86511181f_6 e) ↔ supported check_f3f86511181f_6 e :=
  review_iff check_f3f86511181f_6 e
example : tests check_f3f86511181f_6 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第十六条（节选）　各级人民政府有关行政部门在为科技企业办理相关手续时，应当减少环节、简化手续、提高效率，提供方便。
当时履责分支核对
-/
def check_8abb7fa66e9d_16 : Rule := ⟨"各级人民政府有关行政部门在为科技企业办理相关手续时", .atEvent, "", .duty, "减少环节、简化手续、提高效率，提供方便"⟩
theorem rule_8abb7fa66e9d_16 (e : Evidence) :
    favorable (review check_8abb7fa66e9d_16 e) ↔ supported check_8abb7fa66e9d_16 e :=
  review_iff check_8abb7fa66e9d_16 e
example : tests check_8abb7fa66e9d_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第十七条（节选）　行政部门及其工作人员违反有关规定，对科技企业歧视刁难、办事故意拖延的，科技企业可以向政府有关部门投诉。
条件授权分支核对
-/
def check_8abb7fa66e9d_17 : Rule := ⟨"行政部门及其工作人员违反有关规定，对科技企业歧视刁难、办事故意拖延的", .caseFact, "科技企业", .permission, "向政府有关部门投诉"⟩
theorem rule_8abb7fa66e9d_17 (e : Evidence) :
    favorable (review check_8abb7fa66e9d_17 e) ↔ supported check_8abb7fa66e9d_17 e :=
  review_iff check_8abb7fa66e9d_17 e
example : tests check_8abb7fa66e9d_17 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第十七条（节选）　因城乡建设确需拆除公共文化设施，或者改变其功能、用途的，应当依照有关法律、法规的规定重建、改建，并遵循先建设后拆除或者建设拆除同时进行的原则。
条件履责分支核对
-/
def check_46c110c3a547_17 : Rule := ⟨"因城乡建设确需拆除公共文化设施，或者改变其功能、用途的", .caseFact, "", .duty, "依照有关法律、法规的规定重建、改建，并遵循先建设后拆除或者建设拆除同时进行的原则"⟩
theorem rule_46c110c3a547_17 (e : Evidence) :
    favorable (review check_46c110c3a547_17 e) ↔ supported check_46c110c3a547_17 e :=
  review_iff check_46c110c3a547_17 e
example : tests check_46c110c3a547_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第四十六条（节选）　拟建设铁路、河道、渡槽、管（杆）线等设施，需要跨越、穿越现有公路或者在建公路时，应当事先征求交通运输主管部门的意见。
当时履责分支核对
-/
def check_7a7bb120f123_46 : Rule := ⟨"拟建设铁路、河道、渡槽、管（杆）线等设施，需要跨越、穿越现有公路或者在建公路时", .atEvent, "", .duty, "事先征求交通运输主管部门的意见"⟩
theorem rule_7a7bb120f123_46 (e : Evidence) :
    favorable (review check_7a7bb120f123_46 e) ↔ supported check_7a7bb120f123_46 e :=
  review_iff check_7a7bb120f123_46 e
example : tests check_7a7bb120f123_46 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第四十八条（节选）　根据《公路安全保护条例》规定扣留车辆时，违法行为人拒不配合的，交通运输主管部门可以先行采用技术性措施限制车辆行驶。
条件授权分支核对
-/
def check_7a7bb120f123_48 : Rule := ⟨"根据《公路安全保护条例》规定扣留车辆时，违法行为人拒不配合的", .caseFact, "交通运输主管部门", .permission, "先行采用技术性措施限制车辆行驶"⟩
theorem rule_7a7bb120f123_48 (e : Evidence) :
    favorable (review check_7a7bb120f123_48 e) ↔ supported check_7a7bb120f123_48 e :=
  review_iff check_7a7bb120f123_48 e
example : tests check_7a7bb120f123_48 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第六十二条（节选）　实施公路建设时，在征地完成后，交通运输主管部门可以按照建成后的公路行使行政管理权。
事后授权分支核对
-/
def check_7a7bb120f123_62 : Rule := ⟨"实施公路建设时，在征地完成后", .after, "交通运输主管部门", .permission, "按照建成后的公路行使行政管理权"⟩
theorem rule_7a7bb120f123_62 (e : Evidence) :
    favorable (review check_7a7bb120f123_62 e) ↔ supported check_7a7bb120f123_62 e :=
  review_iff check_7a7bb120f123_62 e
example : tests check_7a7bb120f123_62 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第六十九条（节选）　公路管理机构、公路经营企业未按本条例规定履行巡查、维护、管理义务，或者其他组织、个人违反本条例，造成他人人身财产损失的，应当依法承担民事责任。
条件履责分支核对
-/
def check_7a7bb120f123_69 : Rule := ⟨"公路管理机构、公路经营企业未按本条例规定履行巡查、维护、管理义务，或者其他组织、个人违反本条例，造成他人人身财产损失的", .caseFact, "", .duty, "依法承担民事责任"⟩
theorem rule_7a7bb120f123_69 (e : Evidence) :
    favorable (review check_7a7bb120f123_69 e) ↔ supported check_7a7bb120f123_69 e :=
  review_iff check_7a7bb120f123_69 e
example : tests check_7a7bb120f123_69 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第十九条（节选）　因国家建设需要，经批准改变养老服务设施建设用地用途、养老服务设施使用性质或者拆除养老服务设施的，应当按照不低于原有规模和标准就近建设或者置换。
条件履责分支核对
-/
def check_7b8e5a0b6768_19 : Rule := ⟨"因国家建设需要，经批准改变养老服务设施建设用地用途、养老服务设施使用性质或者拆除养老服务设施的", .caseFact, "", .duty, "按照不低于原有规模和标准就近建设或者置换"⟩
theorem rule_7b8e5a0b6768_19 (e : Evidence) :
    favorable (review check_7b8e5a0b6768_19 e) ↔ supported check_7b8e5a0b6768_19 e :=
  review_iff check_7b8e5a0b6768_19 e
example : tests check_7b8e5a0b6768_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第三十八条（节选）　一方当事人逾期不履行的，另一方当事人可以依照民事诉讼法的有关规定，向人民法院申请强制执行。
条件授权分支核对
-/
def check_a225ee1f527c_38 : Rule := ⟨"一方当事人逾期不履行的", .caseFact, "另一方当事人", .permission, "依照民事诉讼法的有关规定，向人民法院申请强制执行"⟩
theorem rule_a225ee1f527c_38 (e : Evidence) :
    favorable (review check_a225ee1f527c_38 e) ↔ supported check_a225ee1f527c_38 e :=
  review_iff check_a225ee1f527c_38 e
example : tests check_a225ee1f527c_38 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第二十六条（节选）　农村审计人员向有关单位和个人调查取证时，应当由两名以上农村审计人员实施，并出示农村审计证和审计通知书副本。
当时履责分支核对
-/
def check_533c0384460f_26 : Rule := ⟨"农村审计人员向有关单位和个人调查取证时", .atEvent, "", .duty, "由两名以上农村审计人员实施，并出示农村审计证和审计通知书副本"⟩
theorem rule_533c0384460f_26 (e : Evidence) :
    favorable (review check_533c0384460f_26 e) ↔ supported check_533c0384460f_26 e :=
  review_iff check_533c0384460f_26 e
example : tests check_533c0384460f_26 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第三十九条（节选）　约定的违约金数额不足实际损失的，应当继续赔偿，补偿不足部分。
条件履责分支核对
-/
def check_4d9ebb1a4ac5_39 : Rule := ⟨"约定的违约金数额不足实际损失的", .caseFact, "", .duty, "继续赔偿，补偿不足部分"⟩
theorem rule_4d9ebb1a4ac5_39 (e : Evidence) :
    favorable (review check_4d9ebb1a4ac5_39 e) ↔ supported check_4d9ebb1a4ac5_39 e :=
  review_iff check_4d9ebb1a4ac5_39 e
example : tests check_4d9ebb1a4ac5_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第三十二条（节选）　年终收益分配时，应当结清全年的收入与支出，清理财务和债权、债务，兑现合同。
当时履责分支核对
-/
def check_4837add5bd72_32 : Rule := ⟨"年终收益分配时", .atEvent, "", .duty, "结清全年的收入与支出，清理财务和债权、债务，兑现合同"⟩
theorem rule_4837add5bd72_32 (e : Evidence) :
    favorable (review check_4837add5bd72_32 e) ↔ supported check_4837add5bd72_32 e :=
  review_iff check_4837add5bd72_32 e
example : tests check_4837add5bd72_32 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第四十八条（节选）　用人单位违反本条例规定解除或者终止劳动合同的，应当按照《中华人民共和国劳动合同法》第四十七条规定的经济补偿金标准的二倍向劳动者支付赔偿金。
条件履责分支核对
-/
def check_3d8c3a79e706_48 : Rule := ⟨"用人单位违反本条例规定解除或者终止劳动合同的", .caseFact, "", .duty, "按照《中华人民共和国劳动合同法》第四十七条规定的经济补偿金标准的二倍向劳动者支付赔偿金"⟩
theorem rule_3d8c3a79e706_48 (e : Evidence) :
    favorable (review check_3d8c3a79e706_48 e) ↔ supported check_3d8c3a79e706_48 e :=
  review_iff check_3d8c3a79e706_48 e
example : tests check_3d8c3a79e706_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第三十一条（节选）　备案审查工作机构、相关专工委对规范性文件进行审查，存在较大意见分歧的，应当进行沟通研究。
条件履责分支核对
-/
def check_cb0b626188a9_31 : Rule := ⟨"备案审查工作机构、相关专工委对规范性文件进行审查，存在较大意见分歧的", .caseFact, "", .duty, "进行沟通研究"⟩
theorem rule_cb0b626188a9_31 (e : Evidence) :
    favorable (review check_cb0b626188a9_31 e) ↔ supported check_cb0b626188a9_31 e :=
  review_iff check_cb0b626188a9_31 e
example : tests check_cb0b626188a9_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第五十条（节选）　县级以上监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不符合法律、法规规定的，可以向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人大常委会。
条件授权分支核对
-/
def check_cb0b626188a9_50 : Rule := ⟨"县级以上监察委员会、人民法院、人民检察院在办理案件中发现有关规范性文件不符合法律、法规规定的", .caseFact, "", .permission, "向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人大常委会"⟩
theorem rule_cb0b626188a9_50 (e : Evidence) :
    favorable (review check_cb0b626188a9_50 e) ↔ supported check_cb0b626188a9_50 e :=
  review_iff check_cb0b626188a9_50 e
example : tests check_cb0b626188a9_50 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第二十三条（节选）　监察人员在勘验物证或者现场时，应当通知当事人到场，并邀请有关组织或者人员参加；
当时履责分支核对
-/
def check_f912aa76fab2_23 : Rule := ⟨"监察人员在勘验物证或者现场时", .atEvent, "", .duty, "通知当事人到场，并邀请有关组织或者人员参加"⟩
theorem rule_f912aa76fab2_23 (e : Evidence) :
    favorable (review check_f912aa76fab2_23 e) ↔ supported check_f912aa76fab2_23 e :=
  review_iff check_f912aa76fab2_23 e
example : tests check_f912aa76fab2_23 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第四十一条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_cd18224d19e5_41 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_cd18224d19e5_41 (e : Evidence) :
    favorable (review check_cd18224d19e5_41 e) ↔ supported check_cd18224d19e5_41 e :=
  review_iff check_cd18224d19e5_41 e
example : tests check_cd18224d19e5_41 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第二十五条（节选）　价格主管部门在确定和调整价格时，应当开展价格、成本调查，举行听证会，听取消费者、经营者和供热主管部门等有关方面的意见。
当时履责分支核对
-/
def check_1e8b5130c80e_25 : Rule := ⟨"价格主管部门在确定和调整价格时", .atEvent, "", .duty, "开展价格、成本调查，举行听证会，听取消费者、经营者和供热主管部门等有关方面的意见"⟩
theorem rule_1e8b5130c80e_25 (e : Evidence) :
    favorable (review check_1e8b5130c80e_25 e) ↔ supported check_1e8b5130c80e_25 e :=
  review_iff check_1e8b5130c80e_25 e
example : tests check_1e8b5130c80e_25 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第二十五条（节选）　城镇饮用水取水口遭到损毁，取水能力降低或者无法实施取水以及可能造成污染时，当地人民政府应当组织力量抢修，或者重新设置取水口，保证取水规模和取水安全。
当时履责分支核对
-/
def check_38d11e89674b_25 : Rule := ⟨"城镇饮用水取水口遭到损毁，取水能力降低或者无法实施取水以及可能造成污染时", .atEvent, "当地人民政府", .duty, "组织力量抢修，或者重新设置取水口，保证取水规模和取水安全"⟩
theorem rule_38d11e89674b_25 (e : Evidence) :
    favorable (review check_38d11e89674b_25 e) ↔ supported check_38d11e89674b_25 e :=
  review_iff check_38d11e89674b_25 e
example : tests check_38d11e89674b_25 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第二十七条（节选）　当事人就与行政管理有关的民商事纠纷或者行政争议，向行政机关或者经依法授权的组织申请行政调解的，相关部门或者组织应当依法予以调解。
条件履责分支核对
-/
def check_7e9aa5386f95_27 : Rule := ⟨"当事人就与行政管理有关的民商事纠纷或者行政争议，向行政机关或者经依法授权的组织申请行政调解的", .caseFact, "相关部门或者组织", .duty, "依法予以调解"⟩
theorem rule_7e9aa5386f95_27 (e : Evidence) :
    favorable (review check_7e9aa5386f95_27 e) ↔ supported check_7e9aa5386f95_27 e :=
  review_iff check_7e9aa5386f95_27 e
example : tests check_7e9aa5386f95_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第二十九条（节选）　当事人就与行政管理有关的民商事纠纷，向行政机关或者经依法授权的组织申请行政裁决的，相关部门或者组织应当依法予以裁决。
条件履责分支核对
-/
def check_7e9aa5386f95_29 : Rule := ⟨"当事人就与行政管理有关的民商事纠纷，向行政机关或者经依法授权的组织申请行政裁决的", .caseFact, "相关部门或者组织", .duty, "依法予以裁决"⟩
theorem rule_7e9aa5386f95_29 (e : Evidence) :
    favorable (review check_7e9aa5386f95_29 e) ↔ supported check_7e9aa5386f95_29 e :=
  review_iff check_7e9aa5386f95_29 e
example : tests check_7e9aa5386f95_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第五十六条（节选）　调解组织或者调解员在调解过程中，发现当事人存在恶意串通，损害公共利益或者第三人合法权益的，应当终止调解，并如实记载调解终止理由。
条件履责分支核对
-/
def check_7e9aa5386f95_56 : Rule := ⟨"调解组织或者调解员在调解过程中，发现当事人存在恶意串通，损害公共利益或者第三人合法权益的", .caseFact, "", .duty, "终止调解，并如实记载调解终止理由"⟩
theorem rule_7e9aa5386f95_56 (e : Evidence) :
    favorable (review check_7e9aa5386f95_56 e) ↔ supported check_7e9aa5386f95_56 e :=
  review_iff check_7e9aa5386f95_56 e
example : tests check_7e9aa5386f95_56 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第六条（节选）　代表在审议各项议案、报告和其他议题时，有关机关、组织应当派相关负责人到会听取意见，回答询问。
当时履责分支核对
-/
def check_1ff4c66268bc_6 : Rule := ⟨"代表在审议各项议案、报告和其他议题时", .atEvent, "有关机关、组织", .duty, "派相关负责人到会听取意见，回答询问"⟩
theorem rule_1ff4c66268bc_6 (e : Evidence) :
    favorable (review check_1ff4c66268bc_6 e) ↔ supported check_1ff4c66268bc_6 e :=
  review_iff check_1ff4c66268bc_6 e
example : tests check_1ff4c66268bc_6 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第二十四条（节选）　代表在本级人民代表大会闭会期间，应当根据宪法和法律的规定，参加本级人民代表大会常务委员会、受委托的原选举单位的人民代表大会常务委员会，以及本级人民代表大会专门委员会和常务委员会工作机构或者乡、镇人民代表大会主席、副主席组织的代表活动。
期间履责分支核对
-/
def check_1ff4c66268bc_24 : Rule := ⟨"代表在本级人民代表大会闭会期间", .during, "", .duty, "根据宪法和法律的规定，参加本级人民代表大会常务委员会、受委托的原选举单位的人民代表大会常务委员会，以及本级人民代表大会专门委员会和常务委员会工作机构或者乡、镇人民代表大会主席、副主席组织的代表活动"⟩
theorem rule_1ff4c66268bc_24 (e : Evidence) :
    favorable (review check_1ff4c66268bc_24 e) ↔ supported check_1ff4c66268bc_24 e :=
  review_iff check_1ff4c66268bc_24 e
example : tests check_1ff4c66268bc_24 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第二十条（节选）　经常务委员会会议表决，决算草案未获得批准的，主任会议应当提出对决算问题的决议案，提请常务委员会会议审议决定。
条件履责分支核对
-/
def check_8c311be551e7_20 : Rule := ⟨"经常务委员会会议表决，决算草案未获得批准的", .caseFact, "主任会议", .duty, "提出对决算问题的决议案，提请常务委员会会议审议决定"⟩
theorem rule_8c311be551e7_20 (e : Evidence) :
    favorable (review check_8c311be551e7_20 e) ↔ supported check_8c311be551e7_20 e :=
  review_iff check_8c311be551e7_20 e
example : tests check_8c311be551e7_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第五十三条（节选）　常务委员会会议审议议案和有关报告时，本级人民政府或者有关机关、人民法院或者人民检察院应当派有关负责人员，按照有关专门委员会或者常务委员会工作机构的通知参加会议，回答询问。
当时履责分支核对
-/
def check_8c311be551e7_53 : Rule := ⟨"常务委员会会议审议议案和有关报告时", .atEvent, "本级人民政府或者有关机关、人民法院或者人民检察院", .duty, "派有关负责人员，按照有关专门委员会或者常务委员会工作机构的通知参加会议，回答询问"⟩
theorem rule_8c311be551e7_53 (e : Evidence) :
    favorable (review check_8c311be551e7_53 e) ↔ supported check_8c311be551e7_53 e :=
  review_iff check_8c311be551e7_53 e
example : tests check_8c311be551e7_53 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第二十七条（节选）　因结婚男方到女方居住地落户的，或者妇女离婚后仍在原居住地生活且无住房，符合建房条件的，当地人民政府应当按照国家规定批准使用宅基地。
条件履责分支核对
-/
def check_f642563e0525_27 : Rule := ⟨"因结婚男方到女方居住地落户的，或者妇女离婚后仍在原居住地生活且无住房，符合建房条件的", .caseFact, "当地人民政府", .duty, "按照国家规定批准使用宅基地"⟩
theorem rule_f642563e0525_27 (e : Evidence) :
    favorable (review check_f642563e0525_27 e) ↔ supported check_f642563e0525_27 e :=
  review_iff check_f642563e0525_27 e
example : tests check_f642563e0525_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第三十二条（节选）　县级以上人民政府水行政主管部门及其水政监督检查人员在履行监督检查职责时，应当主动向被检查单位或者个人出示执法证件，严格按照法定程序执法。
当时履责分支核对
-/
def check_417957edae3a_32 : Rule := ⟨"县级以上人民政府水行政主管部门及其水政监督检查人员在履行监督检查职责时", .atEvent, "", .duty, "主动向被检查单位或者个人出示执法证件，严格按照法定程序执法"⟩
theorem rule_417957edae3a_32 (e : Evidence) :
    favorable (review check_417957edae3a_32 e) ↔ supported check_417957edae3a_32 e :=
  review_iff check_417957edae3a_32 e
example : tests check_417957edae3a_32 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第八条（节选）　已经批准的矿山建设工程安全设施设计，经过修改重新审查时，应当有原参加审查的劳动行政部门以及国家规定的其他部门和组织参加审查。
当时履责分支核对
-/
def check_6661b50fcd3a_8 : Rule := ⟨"已经批准的矿山建设工程安全设施设计，经过修改重新审查时", .atEvent, "", .duty, "有原参加审查的劳动行政部门以及国家规定的其他部门和组织参加审查"⟩
theorem rule_6661b50fcd3a_8 (e : Evidence) :
    favorable (review check_6661b50fcd3a_8 e) ↔ supported check_6661b50fcd3a_8 e :=
  review_iff check_6661b50fcd3a_8 e
example : tests check_6661b50fcd3a_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第三十三条（节选）　矿山安全监察员执行任务时，必须佩戴劳动部统一制作的监察标志，持有监察证。
当时履责分支核对
-/
def check_6661b50fcd3a_33 : Rule := ⟨"矿山安全监察员执行任务时", .atEvent, "", .duty, "佩戴劳动部统一制作的监察标志，持有监察证"⟩
theorem rule_6661b50fcd3a_33 (e : Evidence) :
    favorable (review check_6661b50fcd3a_33 e) ↔ supported check_6661b50fcd3a_33 e :=
  review_iff check_6661b50fcd3a_33 e
example : tests check_6661b50fcd3a_33 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第二十条（节选）　机动车所有人办理变更登记、转移登记，机动车档案转出登记地车辆管理所后，应当按照规定时限到住所地车辆管理所申请机动车转入。
事后履责分支核对
-/
def check_cf489207f45e_20 : Rule := ⟨"机动车所有人办理变更登记、转移登记，机动车档案转出登记地车辆管理所后", .after, "", .duty, "按照规定时限到住所地车辆管理所申请机动车转入"⟩
theorem rule_cf489207f45e_20 (e : Evidence) :
    favorable (review check_cf489207f45e_20 e) ↔ supported check_cf489207f45e_20 e :=
  review_iff check_cf489207f45e_20 e
example : tests check_cf489207f45e_20 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第四十六条（节选）　学校、幼儿园、医院、养老院门前没有行人过街设施的，应当施划人行横道线，设置提示标志。
条件履责分支核对
-/
def check_cf489207f45e_46 : Rule := ⟨"学校、幼儿园、医院、养老院门前没有行人过街设施的", .caseFact, "", .duty, "施划人行横道线，设置提示标志"⟩
theorem rule_cf489207f45e_46 (e : Evidence) :
    favorable (review check_cf489207f45e_46 e) ↔ supported check_cf489207f45e_46 e :=
  review_iff check_cf489207f45e_46 e
example : tests check_cf489207f45e_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第五十一条（节选）　机动车通过有交通信号灯控制的交叉路口，遇有放行信号时，应当让先于本放行信号放行的车辆、行人先行。
当时履责分支核对
-/
def check_cf489207f45e_51 : Rule := ⟨"机动车通过有交通信号灯控制的交叉路口，遇有放行信号时", .atEvent, "", .duty, "让先于本放行信号放行的车辆、行人先行"⟩
theorem rule_cf489207f45e_51 (e : Evidence) :
    favorable (review check_cf489207f45e_51 e) ↔ supported check_cf489207f45e_51 e :=
  review_iff check_cf489207f45e_51 e
example : tests check_cf489207f45e_51 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第五十九条（节选）　机动车行经漫水路、漫水桥或者在单位院内、居民居住区内，有限速标志、标线的，应当按照限速标志、标线规定的速度行驶；
条件履责分支核对
-/
def check_cf489207f45e_59 : Rule := ⟨"机动车行经漫水路、漫水桥或者在单位院内、居民居住区内，有限速标志、标线的", .caseFact, "", .duty, "按照限速标志、标线规定的速度行驶"⟩
theorem rule_cf489207f45e_59 (e : Evidence) :
    favorable (review check_cf489207f45e_59 e) ↔ supported check_cf489207f45e_59 e :=
  review_iff check_cf489207f45e_59 e
example : tests check_cf489207f45e_59 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文节选
第六十一条（节选）　非机动车通过有交通信号灯控制的交叉路口，遇有放行信号时，应当让先于本放行信号放行的车辆、行人先行。
当时履责分支核对
-/
def check_cf489207f45e_61 : Rule := ⟨"非机动车通过有交通信号灯控制的交叉路口，遇有放行信号时", .atEvent, "", .duty, "让先于本放行信号放行的车辆、行人先行"⟩
theorem rule_cf489207f45e_61 (e : Evidence) :
    favorable (review check_cf489207f45e_61 e) ↔ supported check_cf489207f45e_61 e :=
  review_iff check_cf489207f45e_61 e
example : tests check_cf489207f45e_61 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第十一条（节选）　未成年人的父母或者其他监护人依法委托他人代为照护未成年人的，应当与被委托人、未成年人保持联系，定期了解未成年人学习、生活情况和心理状况，与被委托人共同履行家庭教育责任。
条件履责分支核对
-/
def check_2c2c9f7ed72f_11 : Rule := ⟨"未成年人的父母或者其他监护人依法委托他人代为照护未成年人的", .caseFact, "", .duty, "与被委托人、未成年人保持联系，定期了解未成年人学习、生活情况和心理状况，与被委托人共同履行家庭教育责任"⟩
theorem rule_2c2c9f7ed72f_11 (e : Evidence) :
    favorable (review check_2c2c9f7ed72f_11 e) ↔ supported check_2c2c9f7ed72f_11 e :=
  review_iff check_2c2c9f7ed72f_11 e
example : tests check_2c2c9f7ed72f_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第十八条（节选）　确实无法避开的，应当与该绿地的管理单位协商，并采取措施，及时恢复绿地。
条件履责分支核对
-/
def check_68763c07e918_18 : Rule := ⟨"确实无法避开的", .caseFact, "", .duty, "与该绿地的管理单位协商，并采取措施，及时恢复绿地"⟩
theorem rule_68763c07e918_18 (e : Evidence) :
    favorable (review check_68763c07e918_18 e) ↔ supported check_68763c07e918_18 e :=
  review_iff check_68763c07e918_18 e
example : tests check_68763c07e918_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第二十一条（节选）　在施工过程中，建设单位、施工单位、监理单位项目管理人员发生变更的，应当在省建筑工人实名制管理平台同步进行变更。
条件履责分支核对
-/
def check_251b2e9bf458_21 : Rule := ⟨"在施工过程中，建设单位、施工单位、监理单位项目管理人员发生变更的", .caseFact, "", .duty, "在省建筑工人实名制管理平台同步进行变更"⟩
theorem rule_251b2e9bf458_21 (e : Evidence) :
    favorable (review check_251b2e9bf458_21 e) ↔ supported check_251b2e9bf458_21 e :=
  review_iff check_251b2e9bf458_21 e
example : tests check_251b2e9bf458_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第四十八条（节选）　建立慈善捐赠回馈机制，对参与慈善捐赠和慈善公益活动贡献突出的单位和个人，在其单位职工、个人家庭成员发生特殊困难时，应当予以优先资助。
当时履责分支核对
-/
def check_5fa4f7e55716_48 : Rule := ⟨"建立慈善捐赠回馈机制，对参与慈善捐赠和慈善公益活动贡献突出的单位和个人，在其单位职工、个人家庭成员发生特殊困难时", .atEvent, "", .duty, "予以优先资助"⟩
theorem rule_5fa4f7e55716_48 (e : Evidence) :
    favorable (review check_5fa4f7e55716_48 e) ↔ supported check_5fa4f7e55716_48 e :=
  review_iff check_5fa4f7e55716_48 e
example : tests check_5fa4f7e55716_48 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第二十九条（节选）　技术合同经技术合同登记机构认定登记后，当事人可以凭认定登记证明，依法享受税收优惠等政策。
事后授权分支核对
-/
def check_aa89eb196cb2_29 : Rule := ⟨"技术合同经技术合同登记机构认定登记后", .after, "当事人", .permission, "凭认定登记证明，依法享受税收优惠等政策"⟩
theorem rule_aa89eb196cb2_29 (e : Evidence) :
    favorable (review check_aa89eb196cb2_29 e) ↔ supported check_aa89eb196cb2_29 e :=
  review_iff check_aa89eb196cb2_29 e
example : tests check_aa89eb196cb2_29 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第六条（节选）　国家机关、社会团体和企业事业等单位，在工作中涉及散居少数民族重大或者敏感问题的，应当征求当地民族事务主管部门的意见。
条件履责分支核对
-/
def check_510bd08061f5_6 : Rule := ⟨"国家机关、社会团体和企业事业等单位，在工作中涉及散居少数民族重大或者敏感问题的", .caseFact, "", .duty, "征求当地民族事务主管部门的意见"⟩
theorem rule_510bd08061f5_6 (e : Evidence) :
    favorable (review check_510bd08061f5_6 e) ↔ supported check_510bd08061f5_6 e :=
  review_iff check_510bd08061f5_6 e
example : tests check_510bd08061f5_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第八条（节选）　在反映、检举、申诉和控告时，应当遵守宪法、法律和法规，维护社会秩序，尊重其他民族公民的合法权益。
当时履责分支核对
-/
def check_510bd08061f5_8 : Rule := ⟨"在反映、检举、申诉和控告时", .atEvent, "", .duty, "遵守宪法、法律和法规，维护社会秩序，尊重其他民族公民的合法权益"⟩
theorem rule_510bd08061f5_8 (e : Evidence) :
    favorable (review check_510bd08061f5_8 e) ↔ supported check_510bd08061f5_8 e :=
  review_iff check_510bd08061f5_8 e
example : tests check_510bd08061f5_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文节选
第十八条（节选）　省、市（州）人民政府在编制年度财政预算时，应当安排必要的少数民族地区补助费，用于解决少数民族生产、生活以及发展经济中的困难。
当时履责分支核对
-/
def check_510bd08061f5_18 : Rule := ⟨"省、市（州）人民政府在编制年度财政预算时", .atEvent, "", .duty, "安排必要的少数民族地区补助费，用于解决少数民族生产、生活以及发展经济中的困难"⟩
theorem rule_510bd08061f5_18 (e : Evidence) :
    favorable (review check_510bd08061f5_18 e) ↔ supported check_510bd08061f5_18 e :=
  review_iff check_510bd08061f5_18 e
example : tests check_510bd08061f5_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第二十七条（节选）　在用重型柴油车、非道路移动机械未安装污染控制装置或者污染控制装置不符合要求，不能达标排放的，应当在生态环境主管部门规定的期限内加装或者更换符合要求的污染控制装置。
条件履责分支核对
-/
def check_d42be48565b9_27 : Rule := ⟨"在用重型柴油车、非道路移动机械未安装污染控制装置或者污染控制装置不符合要求，不能达标排放的", .caseFact, "", .duty, "在生态环境主管部门规定的期限内加装或者更换符合要求的污染控制装置"⟩
theorem rule_d42be48565b9_27 (e : Evidence) :
    favorable (review check_d42be48565b9_27 e) ↔ supported check_d42be48565b9_27 e :=
  review_iff check_d42be48565b9_27 e
example : tests check_d42be48565b9_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省松花江三湖保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d51be11420
原文节选
第三十条（节选）　远湖区内现有各企事业单位，凡造成环境污染和其他公害的，必须采取有效措施，限期治理，或者报请有关主管部门批准转产、搬迁。
条件履责分支核对
-/
def check_bed2be018281_30 : Rule := ⟨"远湖区内现有各企事业单位，凡造成环境污染和其他公害的", .caseFact, "", .duty, "采取有效措施，限期治理，或者报请有关主管部门批准转产、搬迁"⟩
theorem rule_bed2be018281_30 (e : Evidence) :
    favorable (review check_bed2be018281_30 e) ↔ supported check_bed2be018281_30 e :=
  review_iff check_bed2be018281_30 e
example : tests check_bed2be018281_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第五十条（节选）　县级以上人民政府标准化主管部门和有关部门，发现有关社会团体、企业未按照有关规定开展标准化工作的，应当指导、督促其整改。
条件履责分支核对
-/
def check_ba6f621dd53e_50 : Rule := ⟨"县级以上人民政府标准化主管部门和有关部门，发现有关社会团体、企业未按照有关规定开展标准化工作的", .caseFact, "", .duty, "指导、督促其整改"⟩
theorem rule_ba6f621dd53e_50 (e : Evidence) :
    favorable (review check_ba6f621dd53e_50 e) ↔ supported check_ba6f621dd53e_50 e :=
  review_iff check_ba6f621dd53e_50 e
example : tests check_ba6f621dd53e_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第二十条（节选）　气象设施因不可抗力遭受破坏时，当地人民政府应当采取紧急措施，组织力量修复，确保气象设施正常运行。
当时履责分支核对
-/
def check_0821c50c221d_20 : Rule := ⟨"气象设施因不可抗力遭受破坏时", .atEvent, "当地人民政府", .duty, "采取紧急措施，组织力量修复，确保气象设施正常运行"⟩
theorem rule_0821c50c221d_20 (e : Evidence) :
    favorable (review check_0821c50c221d_20 e) ↔ supported check_0821c50c221d_20 e :=
  review_iff check_0821c50c221d_20 e
example : tests check_0821c50c221d_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第十四条（节选）　有关基础设施建设、矿产资源开发、城镇建设、土地开发、公共服务设施建设、交通运输等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中单设水土保持专章，提出水土流失预防和治理的对策和措施，在规划报请审批前征求本级人民政府水行政主管部门的意见。
条件履责分支核对
-/
def check_090c60e210c8_14 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、土地开发、公共服务设施建设、交通运输等方面的规划，在实施过程中可能造成水土流失的", .caseFact, "规划的组织编制机关", .duty, "在规划中单设水土保持专章，提出水土流失预防和治理的对策和措施，在规划报请审批前征求本级人民政府水行政主管部门的意见"⟩
theorem rule_090c60e210c8_14 (e : Evidence) :
    favorable (review check_090c60e210c8_14 e) ↔ supported check_090c60e210c8_14 e :=
  review_iff check_090c60e210c8_14 e
example : tests check_090c60e210c8_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第二十九条（节选）　水土保持方案实施过程中，水土保持措施发生重大变更的，应当经原审批机关批准。
条件履责分支核对
-/
def check_090c60e210c8_29 : Rule := ⟨"水土保持方案实施过程中，水土保持措施发生重大变更的", .caseFact, "", .duty, "经原审批机关批准"⟩
theorem rule_090c60e210c8_29 (e : Evidence) :
    favorable (review check_090c60e210c8_29 e) ↔ supported check_090c60e210c8_29 e :=
  review_iff check_090c60e210c8_29 e
example : tests check_090c60e210c8_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第三十四条（节选）　在紧急情况下，水网工程管理单位因工程抢修需要取土占地或者使用有关设施的，有关单位和个人应当予以配合。
条件履责分支核对
-/
def check_c24229e3dc52_34 : Rule := ⟨"在紧急情况下，水网工程管理单位因工程抢修需要取土占地或者使用有关设施的", .caseFact, "有关单位和个人", .duty, "予以配合"⟩
theorem rule_c24229e3dc52_34 (e : Evidence) :
    favorable (review check_c24229e3dc52_34 e) ↔ supported check_c24229e3dc52_34 e :=
  review_iff check_c24229e3dc52_34 e
example : tests check_c24229e3dc52_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第三十一条（节选）　长度小于五米的船舶，国家和省有关部门批准或者认可其检验标准的，应当进行船舶登记和检验。
条件履责分支核对
-/
def check_b768892dad70_31 : Rule := ⟨"长度小于五米的船舶，国家和省有关部门批准或者认可其检验标准的", .caseFact, "", .duty, "进行船舶登记和检验"⟩
theorem rule_b768892dad70_31 (e : Evidence) :
    favorable (review check_b768892dad70_31 e) ↔ supported check_b768892dad70_31 e :=
  review_iff check_b768892dad70_31 e
example : tests check_b768892dad70_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第三十四条（节选）　在河道管理范围内采砂，影响河势稳定或者危及堤防安全的，有关县级以上人民政府水行政主管部门应当确定禁采区和禁采期，严格控制开采范围、开采机具数量和开采总量，并依法向社会公告。
条件履责分支核对
-/
def check_01dab53e3469_34 : Rule := ⟨"在河道管理范围内采砂，影响河势稳定或者危及堤防安全的", .caseFact, "有关县级以上人民政府水行政主管部门", .duty, "确定禁采区和禁采期，严格控制开采范围、开采机具数量和开采总量，并依法向社会公告"⟩
theorem rule_01dab53e3469_34 (e : Evidence) :
    favorable (review check_01dab53e3469_34 e) ↔ supported check_01dab53e3469_34 e :=
  review_iff check_01dab53e3469_34 e
example : tests check_01dab53e3469_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省流动人口计划生育工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2b0c911fa
原文节选
第十一条（节选）　户籍在本省的夫妻，女方在男方户籍所在地居住一年以上，户口未迁入男方户籍所在地的，可以凭据男方户籍所在地的乡（镇）人民政府或者街道办事处出具的生育证明，在现居住地生育第一胎；
条件授权分支核对
-/
def check_8531d98ee642_11 : Rule := ⟨"户籍在本省的夫妻，女方在男方户籍所在地居住一年以上，户口未迁入男方户籍所在地的", .caseFact, "", .permission, "凭据男方户籍所在地的乡（镇）人民政府或者街道办事处出具的生育证明，在现居住地生育第一胎"⟩
theorem rule_8531d98ee642_11 (e : Evidence) :
    favorable (review check_8531d98ee642_11 e) ↔ supported check_8531d98ee642_11 e :=
  review_iff check_8531d98ee642_11 e
example : tests check_8531d98ee642_11 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第二十条（节选）　经营者提供商品或者服务时，应当按照规定明码标价，做到标识醒目，内容真实明确。
当时履责分支核对
-/
def check_e9cd50e8c94a_20 : Rule := ⟨"经营者提供商品或者服务时", .atEvent, "", .duty, "按照规定明码标价，做到标识醒目，内容真实明确"⟩
theorem rule_e9cd50e8c94a_20 (e : Evidence) :
    favorable (review check_e9cd50e8c94a_20 e) ↔ supported check_e9cd50e8c94a_20 e :=
  review_iff check_e9cd50e8c94a_20 e
example : tests check_e9cd50e8c94a_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第四十一条（节选）　因经营者责任，导致消费者未完成约定学时或者培训内容的，应当按照消费者要求补课、退还相应费用或者采取其他补救措施。
条件履责分支核对
-/
def check_e9cd50e8c94a_41 : Rule := ⟨"因经营者责任，导致消费者未完成约定学时或者培训内容的", .caseFact, "", .duty, "按照消费者要求补课、退还相应费用或者采取其他补救措施"⟩
theorem rule_e9cd50e8c94a_41 (e : Evidence) :
    favorable (review check_e9cd50e8c94a_41 e) ↔ supported check_e9cd50e8c94a_41 e :=
  review_iff check_e9cd50e8c94a_41 e
example : tests check_e9cd50e8c94a_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第三十四条（节选）　乡、镇人民政府在建设农村公路、人畜饮水、农村电网、农村沼气、信息工程等农村基础设施时，应当综合考虑消防安全需要，加强消防水源、消防车通道建设。
当时履责分支核对
-/
def check_25a3e998ed82_34 : Rule := ⟨"乡、镇人民政府在建设农村公路、人畜饮水、农村电网、农村沼气、信息工程等农村基础设施时", .atEvent, "", .duty, "综合考虑消防安全需要，加强消防水源、消防车通道建设"⟩
theorem rule_25a3e998ed82_34 (e : Evidence) :
    favorable (review check_25a3e998ed82_34 e) ↔ supported check_25a3e998ed82_34 e :=
  review_iff check_25a3e998ed82_34 e
example : tests check_25a3e998ed82_34 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文节选
第二十九条（节选）　在鱼、虾、蟹、贝的自然产卵场、索饵场、越冬场及重要的洄游通道等渔业水域直接引用水时，引用水单位必须设置网、栅等保护设施，切实保护渔业资源。
当时履责分支核对
-/
def check_cd30c5ab4628_29 : Rule := ⟨"在鱼、虾、蟹、贝的自然产卵场、索饵场、越冬场及重要的洄游通道等渔业水域直接引用水时", .atEvent, "引用水单位", .duty, "设置网、栅等保护设施，切实保护渔业资源"⟩
theorem rule_cd30c5ab4628_29 (e : Evidence) :
    favorable (review check_cd30c5ab4628_29 e) ↔ supported check_cd30c5ab4628_29 e :=
  review_iff check_cd30c5ab4628_29 e
example : tests check_cd30c5ab4628_29 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第四十二条（节选）　县级以上人民政府粮食和储备主管部门在监督检查过程中，可以进入粮食经营者经营场所，查阅有关资料、凭证；
期间授权分支核对
-/
def check_48e77c1b2f4f_42 : Rule := ⟨"县级以上人民政府粮食和储备主管部门在监督检查过程中", .during, "", .permission, "进入粮食经营者经营场所，查阅有关资料、凭证"⟩
theorem rule_48e77c1b2f4f_42 (e : Evidence) :
    favorable (review check_48e77c1b2f4f_42 e) ↔ supported check_48e77c1b2f4f_42 e :=
  review_iff check_48e77c1b2f4f_42 e
example : tests check_48e77c1b2f4f_42 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第三十条（节选）　执法机关或者财政公物仓管理单位对扣押物品保管不善，给当事人造成损失的，应当依法予以赔偿。
条件履责分支核对
-/
def check_f01f6b2c7517_30 : Rule := ⟨"执法机关或者财政公物仓管理单位对扣押物品保管不善，给当事人造成损失的", .caseFact, "", .duty, "依法予以赔偿"⟩
theorem rule_f01f6b2c7517_30 (e : Evidence) :
    favorable (review check_f01f6b2c7517_30 e) ↔ supported check_f01f6b2c7517_30 e :=
  review_iff check_f01f6b2c7517_30 e
example : tests check_f01f6b2c7517_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文节选
第十条（节选）　经批准的建设项目占用耕地时，建设单位应当剥离耕作层土壤，按照自然资源主管部门指定地点存放，用于新开垦耕地、劣质耕地或者其他耕地的土壤改良。
当时履责分支核对
-/
def check_aed8d7f8c4bc_10 : Rule := ⟨"经批准的建设项目占用耕地时", .atEvent, "建设单位", .duty, "剥离耕作层土壤，按照自然资源主管部门指定地点存放，用于新开垦耕地、劣质耕地或者其他耕地的土壤改良"⟩
theorem rule_aed8d7f8c4bc_10 (e : Evidence) :
    favorable (review check_aed8d7f8c4bc_10 e) ↔ supported check_aed8d7f8c4bc_10 e :=
  review_iff check_aed8d7f8c4bc_10 e
example : tests check_aed8d7f8c4bc_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第九条（节选）　申请人对政府工作部门依法设立的直属机构和分支机构依照法律、法规或者规章规定，以自己的名义作出的具体行政行为不服的，可以向设立该直属机构和分支机构的部门或者该部门的本级人民政府申请行政复议。
条件授权分支核对
-/
def check_f7e7571aa064_9 : Rule := ⟨"申请人对政府工作部门依法设立的直属机构和分支机构依照法律、法规或者规章规定，以自己的名义作出的具体行政行为不服的", .caseFact, "", .permission, "向设立该直属机构和分支机构的部门或者该部门的本级人民政府申请行政复议"⟩
theorem rule_f7e7571aa064_9 (e : Evidence) :
    favorable (review check_f7e7571aa064_9 e) ↔ supported check_f7e7571aa064_9 e :=
  review_iff check_f7e7571aa064_9 e
example : tests check_f7e7571aa064_9 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第四十二条（节选）　法制机构发现有违反行政复议法和本条例规定的行为，需要追究直接负责的主管人员和其他直接责任人员行政责任的，应当依法向有关行政机关提出处理建议。
条件履责分支核对
-/
def check_f7e7571aa064_42 : Rule := ⟨"法制机构发现有违反行政复议法和本条例规定的行为，需要追究直接负责的主管人员和其他直接责任人员行政责任的", .caseFact, "", .duty, "依法向有关行政机关提出处理建议"⟩
theorem rule_f7e7571aa064_42 (e : Evidence) :
    favorable (review check_f7e7571aa064_42 e) ↔ supported check_f7e7571aa064_42 e :=
  review_iff check_f7e7571aa064_42 e
example : tests check_f7e7571aa064_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第十七条（节选）　在城市公共供水管网覆盖范围内，能够满足用水需要的，不得新建自备水源。
条件禁令分支核对
-/
def check_2aea0b61f66b_17 : Rule := ⟨"在城市公共供水管网覆盖范围内，能够满足用水需要的", .caseFact, "", .ban, "新建自备水源"⟩
theorem rule_2aea0b61f66b_17 (e : Evidence) :
    favorable (review check_2aea0b61f66b_17 e) ↔ supported check_2aea0b61f66b_17 e :=
  review_iff check_2aea0b61f66b_17 e
example : tests check_2aea0b61f66b_17 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第二十条（节选）　见义勇为人员或者家属从事个体经营的，工商、税务等有关部门应当优先办理证照，有关费用依法予以减免。
条件履责分支核对
-/
def check_3fee857051a3_20 : Rule := ⟨"见义勇为人员或者家属从事个体经营的", .caseFact, "工商、税务等有关部门", .duty, "优先办理证照，有关费用依法予以减免"⟩
theorem rule_3fee857051a3_20 (e : Evidence) :
    favorable (review check_3fee857051a3_20 e) ↔ supported check_3fee857051a3_20 e :=
  review_iff check_3fee857051a3_20 e
example : tests check_3fee857051a3_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第十条（节选）　经营者使用本条例第七条规定范围内的计量器具的，不得估量计费。
条件禁令分支核对
-/
def check_b7724ec948d2_10 : Rule := ⟨"经营者使用本条例第七条规定范围内的计量器具的", .caseFact, "", .ban, "估量计费"⟩
theorem rule_b7724ec948d2_10 (e : Evidence) :
    favorable (review check_b7724ec948d2_10 e) ↔ supported check_b7724ec948d2_10 e :=
  review_iff check_b7724ec948d2_10 e
example : tests check_b7724ec948d2_10 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第十七条（节选）　计量行政执法人员或者法定计量检定机构工作人员在执行公务时，应当出示行政执法或者计量检定员证件，并为当事人保守商业秘密。
当时履责分支核对
-/
def check_b7724ec948d2_17 : Rule := ⟨"计量行政执法人员或者法定计量检定机构工作人员在执行公务时", .atEvent, "", .duty, "出示行政执法或者计量检定员证件，并为当事人保守商业秘密"⟩
theorem rule_b7724ec948d2_17 (e : Evidence) :
    favorable (review check_b7724ec948d2_17 e) ↔ supported check_b7724ec948d2_17 e :=
  review_iff check_b7724ec948d2_17 e
example : tests check_b7724ec948d2_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第十条（节选）　在本条例实施前，已经建设但未报批环境影响报告书（表）或者未经环境影响评价审批的，建设单位必须自本条例实施后6个月内补办手续。
条件履责分支核对
-/
def check_480a04fad682_10 : Rule := ⟨"在本条例实施前，已经建设但未报批环境影响报告书（表）或者未经环境影响评价审批的", .caseFact, "建设单位", .duty, "自本条例实施后6个月内补办手续"⟩
theorem rule_480a04fad682_10 (e : Evidence) :
    favorable (review check_480a04fad682_10 e) ↔ supported check_480a04fad682_10 e :=
  review_iff check_480a04fad682_10 e
example : tests check_480a04fad682_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第二条（节选）　任何组织或者个人在本省边境地区通行、从事生产经营或者其他活动的，应当遵守本条例。
条件履责分支核对
-/
def check_002ece5ef011_2 : Rule := ⟨"任何组织或者个人在本省边境地区通行、从事生产经营或者其他活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_002ece5ef011_2 (e : Evidence) :
    favorable (review check_002ece5ef011_2 e) ↔ supported check_002ece5ef011_2 e :=
  review_iff check_002ece5ef011_2 e
example : tests check_002ece5ef011_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第十七条（节选）　在自然保护地、文物保护区等区域建设通信设施的，应当采取景观化或者隐蔽化的建设方案，与城乡建设风貌相协调，并确保不破坏生态环境、不危及建筑和文物安全。
条件履责分支核对
-/
def check_f9868d94c22d_17 : Rule := ⟨"在自然保护地、文物保护区等区域建设通信设施的", .caseFact, "", .duty, "采取景观化或者隐蔽化的建设方案，与城乡建设风貌相协调，并确保不破坏生态环境、不危及建筑和文物安全"⟩
theorem rule_f9868d94c22d_17 (e : Evidence) :
    favorable (review check_f9868d94c22d_17 e) ↔ supported check_f9868d94c22d_17 e :=
  review_iff check_f9868d94c22d_17 e
example : tests check_f9868d94c22d_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第二十六条（节选）　因新建、改建、扩建车站、机场、公路、铁路、城市道路、桥梁、隧道、城市轨道交通等设施及供水、供电、供气、供暖等管线设施，确需改动或者搬迁通信设施的，应当按照先建设后拆除的原则，与电信业务经营者签订改动搬迁补偿协议。
条件履责分支核对
-/
def check_f9868d94c22d_26 : Rule := ⟨"因新建、改建、扩建车站、机场、公路、铁路、城市道路、桥梁、隧道、城市轨道交通等设施及供水、供电、供气、供暖等管线设施，确需改动或者搬迁通信设施的", .caseFact, "", .duty, "按照先建设后拆除的原则，与电信业务经营者签订改动搬迁补偿协议"⟩
theorem rule_f9868d94c22d_26 (e : Evidence) :
    favorable (review check_f9868d94c22d_26 e) ↔ supported check_f9868d94c22d_26 e :=
  review_iff check_f9868d94c22d_26 e
example : tests check_f9868d94c22d_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第十条（节选）　城市建成区已有的邮政设施不能满足邮政普遍服务要求的，应当列入城市改造计划，改建、扩建或者重建。
条件履责分支核对
-/
def check_efd5e265efff_10 : Rule := ⟨"城市建成区已有的邮政设施不能满足邮政普遍服务要求的", .caseFact, "", .duty, "列入城市改造计划，改建、扩建或者重建"⟩
theorem rule_efd5e265efff_10 (e : Evidence) :
    favorable (review check_efd5e265efff_10 e) ↔ supported check_efd5e265efff_10 e :=
  review_iff check_efd5e265efff_10 e
example : tests check_efd5e265efff_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第二十条（节选）　邮政企业从业人员投递邮件时，应当统一穿着具有邮政专用标志的服装，佩戴工号牌或者胸卡，使用文明用语。
当时履责分支核对
-/
def check_efd5e265efff_20 : Rule := ⟨"邮政企业从业人员投递邮件时", .atEvent, "", .duty, "统一穿着具有邮政专用标志的服装，佩戴工号牌或者胸卡，使用文明用语"⟩
theorem rule_efd5e265efff_20 (e : Evidence) :
    favorable (review check_efd5e265efff_20 e) ↔ supported check_efd5e265efff_20 e :=
  review_iff check_efd5e265efff_20 e
example : tests check_efd5e265efff_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第四十四条（节选）　对寄件人交寄的物品，经验视符合寄递要求的，应当作出验视标识，载明验视人员的姓名或者工号。
条件履责分支核对
-/
def check_efd5e265efff_44 : Rule := ⟨"对寄件人交寄的物品，经验视符合寄递要求的", .caseFact, "", .duty, "作出验视标识，载明验视人员的姓名或者工号"⟩
theorem rule_efd5e265efff_44 (e : Evidence) :
    favorable (review check_efd5e265efff_44 e) ↔ supported check_efd5e265efff_44 e :=
  review_iff check_efd5e265efff_44 e
example : tests check_efd5e265efff_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第十八条（节选）　各级林业和草原主管部门，审批和核定采伐指标时，应当严格按年森林采伐限额和森林资源状况，公正分配采伐指标。
当时履责分支核对
-/
def check_97747815740f_18 : Rule := ⟨"各级林业和草原主管部门，审批和核定采伐指标时", .atEvent, "", .duty, "严格按年森林采伐限额和森林资源状况，公正分配采伐指标"⟩
theorem rule_97747815740f_18 (e : Evidence) :
    favorable (review check_97747815740f_18 e) ↔ supported check_97747815740f_18 e :=
  review_iff check_97747815740f_18 e
example : tests check_97747815740f_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第二十三条（节选）　因污染致使矿泉水水源水质发生改变并不符合《饮用天然矿泉水国家标准》，治理后经鉴定仍未达到标准的，省人民政府地质矿产行政主管部门应当注销鉴定证书和采矿许可证。
条件履责分支核对
-/
def check_c29aecaf7aab_23 : Rule := ⟨"因污染致使矿泉水水源水质发生改变并不符合《饮用天然矿泉水国家标准》，治理后经鉴定仍未达到标准的", .caseFact, "省人民政府地质矿产行政主管部门", .duty, "注销鉴定证书和采矿许可证"⟩
theorem rule_c29aecaf7aab_23 (e : Evidence) :
    favorable (review check_c29aecaf7aab_23 e) ↔ supported check_c29aecaf7aab_23 e :=
  review_iff check_c29aecaf7aab_23 e
example : tests check_c29aecaf7aab_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第十一条（节选）　劳动者申请仲裁或者提起诉讼的，工会应当依法给予支持和帮助。
条件履责分支核对
-/
def check_c55ebd8bb030_11 : Rule := ⟨"劳动者申请仲裁或者提起诉讼的", .caseFact, "工会", .duty, "依法给予支持和帮助"⟩
theorem rule_c55ebd8bb030_11 (e : Evidence) :
    favorable (review check_c55ebd8bb030_11 e) ↔ supported check_c55ebd8bb030_11 e :=
  review_iff check_c55ebd8bb030_11 e
example : tests check_c55ebd8bb030_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
