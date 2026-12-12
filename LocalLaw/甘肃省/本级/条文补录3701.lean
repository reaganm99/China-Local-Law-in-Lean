import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第十八条（节选）　企业事业单位在技术研究、产品开发前，应当进行相关技术的专利文献检索，建立相关专利技术跟踪制度；
事前履责分支核对
-/
def check_a8fc664d59d5_18 : Rule := ⟨"企业事业单位在技术研究、产品开发前", .before, "", .duty, "进行相关技术的专利文献检索，建立相关专利技术跟踪制度"⟩
theorem rule_a8fc664d59d5_18 (e : Evidence) :
    favorable (review check_a8fc664d59d5_18 e) ↔ supported check_a8fc664d59d5_18 e :=
  review_iff check_a8fc664d59d5_18 e
example : tests check_a8fc664d59d5_18 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第三十九条（节选）　申请政府财政资金支持的研究开发、技术改造、技术引进项目，涉及发明、实用新型专利的，应当向发展改革、工信等有关部门提交专利文献检索报告或者专利分析报告。
条件履责分支核对
-/
def check_a8fc664d59d5_39 : Rule := ⟨"申请政府财政资金支持的研究开发、技术改造、技术引进项目，涉及发明、实用新型专利的", .caseFact, "", .duty, "向发展改革、工信等有关部门提交专利文献检索报告或者专利分析报告"⟩
theorem rule_a8fc664d59d5_39 (e : Evidence) :
    favorable (review check_a8fc664d59d5_39 e) ↔ supported check_a8fc664d59d5_39 e :=
  review_iff check_a8fc664d59d5_39 e
example : tests check_a8fc664d59d5_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第三十二条（节选）　乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长在任期内需要调整的，应当及时依法办理辞职、补选手续。
条件履责分支核对
-/
def check_1c91a4cc3275_32 : Rule := ⟨"乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长在任期内需要调整的", .caseFact, "", .duty, "及时依法办理辞职、补选手续"⟩
theorem rule_1c91a4cc3275_32 (e : Evidence) :
    favorable (review check_1c91a4cc3275_32 e) ↔ supported check_1c91a4cc3275_32 e :=
  review_iff check_1c91a4cc3275_32 e
example : tests check_1c91a4cc3275_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第十三条（节选）　发现入场销售者有违反本条例规定行为的，应当及时制止并立即报告有关主管部门。
条件履责分支核对
-/
def check_23e5babcda3f_13 : Rule := ⟨"发现入场销售者有违反本条例规定行为的", .caseFact, "", .duty, "及时制止并立即报告有关主管部门"⟩
theorem rule_23e5babcda3f_13 (e : Evidence) :
    favorable (review check_23e5babcda3f_13 e) ↔ supported check_23e5babcda3f_13 e :=
  review_iff check_23e5babcda3f_13 e
example : tests check_23e5babcda3f_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第三十四条（节选）　常务委员会全体会议听取报告后，可以由分组会议或者联组会议进行审议。
事后授权分支核对
-/
def check_98e040e8498d_34 : Rule := ⟨"常务委员会全体会议听取报告后", .after, "", .permission, "由分组会议或者联组会议进行审议"⟩
theorem rule_98e040e8498d_34 (e : Evidence) :
    favorable (review check_98e040e8498d_34 e) ↔ supported check_98e040e8498d_34 e :=
  review_iff check_98e040e8498d_34 e
example : tests check_98e040e8498d_34 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第四十二条（节选）　省人民代表大会闭会期间，省人民政府省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长缺位的，常务委员会可以分别在省人民政府副省长、省监察委员会副主任、省高级人民法院副院长、省人民检察院副检察长中决定代理人选。
条件授权分支核对
-/
def check_12b985e4e692_42 : Rule := ⟨"省人民代表大会闭会期间，省人民政府省长、省监察委员会主任、省高级人民法院院长、省人民检察院检察长缺位的", .caseFact, "常务委员会", .permission, "分别在省人民政府副省长、省监察委员会副主任、省高级人民法院副院长、省人民检察院副检察长中决定代理人选"⟩
theorem rule_12b985e4e692_42 (e : Evidence) :
    favorable (review check_12b985e4e692_42 e) ↔ supported check_12b985e4e692_42 e :=
  review_iff check_12b985e4e692_42 e
example : tests check_12b985e4e692_42 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第四十八条（节选）　各代表团审议议案和有关报告时，有关部门应当派负责人员到会，听取意见，回答代表提出的询问。
当时履责分支核对
-/
def check_12b985e4e692_48 : Rule := ⟨"各代表团审议议案和有关报告时", .atEvent, "有关部门", .duty, "派负责人员到会，听取意见，回答代表提出的询问"⟩
theorem rule_12b985e4e692_48 (e : Evidence) :
    favorable (review check_12b985e4e692_48 e) ↔ supported check_12b985e4e692_48 e :=
  review_iff check_12b985e4e692_48 e
example : tests check_12b985e4e692_48 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第五条（节选）　在优化营商环境工作中，因推进改革、探索创新、推动发展、破解难题等出现的失误或者偏差，符合规定条件的，可以予以免责或者减轻责任。
条件授权分支核对
-/
def check_b04f1925291a_5 : Rule := ⟨"在优化营商环境工作中，因推进改革、探索创新、推动发展、破解难题等出现的失误或者偏差，符合规定条件的", .caseFact, "", .permission, "予以免责或者减轻责任"⟩
theorem rule_b04f1925291a_5 (e : Evidence) :
    favorable (review check_b04f1925291a_5 e) ↔ supported check_b04f1925291a_5 e :=
  review_iff check_b04f1925291a_5 e
example : tests check_b04f1925291a_5 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第十一条（节选）　因自然灾害、事故灾难、公共卫生事件或者社会安全事件等突发事件造成经营主体普遍性生产经营困难的，县级以上人民政府及其有关部门和单位应当依照法律法规和国家有关规定，及时采取纾困救助措施，并为歇业备案的经营主体提供协同服务。
条件履责分支核对
-/
def check_b04f1925291a_11 : Rule := ⟨"因自然灾害、事故灾难、公共卫生事件或者社会安全事件等突发事件造成经营主体普遍性生产经营困难的", .caseFact, "县级以上人民政府及其有关部门和单位", .duty, "依照法律法规和国家有关规定，及时采取纾困救助措施，并为歇业备案的经营主体提供协同服务"⟩
theorem rule_b04f1925291a_11 (e : Evidence) :
    favorable (review check_b04f1925291a_11 e) ↔ supported check_b04f1925291a_11 e :=
  review_iff check_b04f1925291a_11 e
example : tests check_b04f1925291a_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第八条（节选）　县级以上人民政府自然资源、住建、交通运输、水行政、农业农村等部门在审批建设项目时，涉及供电设施安全运行的，应当事先征求电力管理部门和供电企业的意见。
条件履责分支核对
-/
def check_ceb74e470c72_8 : Rule := ⟨"县级以上人民政府自然资源、住建、交通运输、水行政、农业农村等部门在审批建设项目时，涉及供电设施安全运行的", .caseFact, "", .duty, "事先征求电力管理部门和供电企业的意见"⟩
theorem rule_ceb74e470c72_8 (e : Evidence) :
    favorable (review check_ceb74e470c72_8 e) ↔ supported check_ceb74e470c72_8 e :=
  review_iff check_ceb74e470c72_8 e
example : tests check_ceb74e470c72_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第十九条（节选）　因城乡建设确需拆除公共图书馆，或者改变其功能、用途的，应当依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则。
条件履责分支核对
-/
def check_096982c4a34c_19 : Rule := ⟨"因城乡建设确需拆除公共图书馆，或者改变其功能、用途的", .caseFact, "", .duty, "依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则"⟩
theorem rule_096982c4a34c_19 (e : Evidence) :
    favorable (review check_096982c4a34c_19 e) ↔ supported check_096982c4a34c_19 e :=
  review_iff check_096982c4a34c_19 e
example : tests check_096982c4a34c_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第十五条（节选）　因城乡建设确需拆除公共文化设施，或者改变其功能、用途的，应当依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则。
条件履责分支核对
-/
def check_099eb5788a1e_15 : Rule := ⟨"因城乡建设确需拆除公共文化设施，或者改变其功能、用途的", .caseFact, "", .duty, "依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则"⟩
theorem rule_099eb5788a1e_15 (e : Evidence) :
    favorable (review check_099eb5788a1e_15 e) ↔ supported check_099eb5788a1e_15 e :=
  review_iff check_099eb5788a1e_15 e
example : tests check_099eb5788a1e_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f205e06a0e2e
原文节选
第十二条（节选）　因国家建设需要，经批准改变养老服务设施建设用地用途、养老服务设施使用性质或者拆除养老服务设施的，应当按照不低于原有规模和标准就近建设或者置换。
条件履责分支核对
-/
def check_cc23b9ca1c1b_12 : Rule := ⟨"因国家建设需要，经批准改变养老服务设施建设用地用途、养老服务设施使用性质或者拆除养老服务设施的", .caseFact, "", .duty, "按照不低于原有规模和标准就近建设或者置换"⟩
theorem rule_cc23b9ca1c1b_12 (e : Evidence) :
    favorable (review check_cc23b9ca1c1b_12 e) ↔ supported check_cc23b9ca1c1b_12 e :=
  review_iff check_cc23b9ca1c1b_12 e
example : tests check_cc23b9ca1c1b_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第二十九条（节选）　县级以上人民政府在发生自然灾害时，可以依法统一调集本行政区域内农业机械参加抢险救灾，并按照国家规定给予经济补偿。
当时授权分支核对
-/
def check_34baffc9cf3a_29 : Rule := ⟨"县级以上人民政府在发生自然灾害时", .atEvent, "", .permission, "依法统一调集本行政区域内农业机械参加抢险救灾，并按照国家规定给予经济补偿"⟩
theorem rule_34baffc9cf3a_29 (e : Evidence) :
    favorable (review check_34baffc9cf3a_29 e) ↔ supported check_34baffc9cf3a_29 e :=
  review_iff check_34baffc9cf3a_29 e
example : tests check_34baffc9cf3a_29 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第三十五条（节选）　农村饮用水供水设施供水价格达不到供水成本，造成经营困难的，县级人民政府应当对农村饮用水供水单位给予合理补贴。
条件履责分支核对
-/
def check_8a8a1fd97796_35 : Rule := ⟨"农村饮用水供水设施供水价格达不到供水成本，造成经营困难的", .caseFact, "县级人民政府", .duty, "对农村饮用水供水单位给予合理补贴"⟩
theorem rule_8a8a1fd97796_35 (e : Evidence) :
    favorable (review check_8a8a1fd97796_35 e) ↔ supported check_8a8a1fd97796_35 e :=
  review_iff check_8a8a1fd97796_35 e
example : tests check_8a8a1fd97796_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第五十一条（节选）　调入的动物到达目的地后，应当在二十四小时内向所在地县（市、区）人民政府动物卫生监督机构或者乡（镇）、街道办事处畜牧兽医机构报告，并按规定进行隔离观察。
事后履责分支核对
-/
def check_d2738782f38e_51 : Rule := ⟨"调入的动物到达目的地后", .after, "", .duty, "在二十四小时内向所在地县（市、区）人民政府动物卫生监督机构或者乡（镇）、街道办事处畜牧兽医机构报告，并按规定进行隔离观察"⟩
theorem rule_d2738782f38e_51 (e : Evidence) :
    favorable (review check_d2738782f38e_51 e) ↔ supported check_d2738782f38e_51 e :=
  review_iff check_d2738782f38e_51 e
example : tests check_d2738782f38e_51 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第十一条（节选）　企业、事业单位对职工的意见和建议在1个月内予以答复或者说明，需要整改的，应当责成有关部门采取措施整改，并将整改情况及时公开。
条件履责分支核对
-/
def check_f0ab8200a442_11 : Rule := ⟨"企业、事业单位对职工的意见和建议在1个月内予以答复或者说明，需要整改的", .caseFact, "", .duty, "责成有关部门采取措施整改，并将整改情况及时公开"⟩
theorem rule_f0ab8200a442_11 (e : Evidence) :
    favorable (review check_f0ab8200a442_11 e) ↔ supported check_f0ab8200a442_11 e :=
  review_iff check_f0ab8200a442_11 e
example : tests check_f0ab8200a442_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第十二条（节选）　县级以上厂务公开办事机构接到举报、投诉后，应当会同人民政府的相关部门、行业组织和同级工会，在1个月内进行调查、核实，并作出处理决定。
事后履责分支核对
-/
def check_f0ab8200a442_12 : Rule := ⟨"县级以上厂务公开办事机构接到举报、投诉后", .after, "", .duty, "会同人民政府的相关部门、行业组织和同级工会，在1个月内进行调查、核实，并作出处理决定"⟩
theorem rule_f0ab8200a442_12 (e : Evidence) :
    favorable (review check_f0ab8200a442_12 e) ↔ supported check_f0ab8200a442_12 e :=
  review_iff check_f0ab8200a442_12 e
example : tests check_f0ab8200a442_12 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第三十二条（节选）　备案审查工作机构、相关专工委对规范性文件进行审查，存在较大意见分歧的，应当进行沟通研究。
条件履责分支核对
-/
def check_d8449a05defa_32 : Rule := ⟨"备案审查工作机构、相关专工委对规范性文件进行审查，存在较大意见分歧的", .caseFact, "", .duty, "进行沟通研究"⟩
theorem rule_d8449a05defa_32 (e : Evidence) :
    favorable (review check_d8449a05defa_32 e) ↔ supported check_d8449a05defa_32 e :=
  review_iff check_d8449a05defa_32 e
example : tests check_d8449a05defa_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第五十八条（节选）　县级以上监察委员会、人民法院、人民检察院认为有关规范性文件存在违反本条例第二十三条规定的，可以向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人民代表大会常务委员会。
条件授权分支核对
-/
def check_d8449a05defa_58 : Rule := ⟨"县级以上监察委员会、人民法院、人民检察院认为有关规范性文件存在违反本条例第二十三条规定的", .caseFact, "", .permission, "向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人民代表大会常务委员会"⟩
theorem rule_d8449a05defa_58 (e : Evidence) :
    favorable (review check_d8449a05defa_58 e) ↔ supported check_d8449a05defa_58 e :=
  review_iff check_d8449a05defa_58 e
example : tests check_d8449a05defa_58 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第十八条（节选）　在家庭场所使用家用电器和乐器、进行娱乐和体育锻炼活动、饲养宠物的，应当控制音量或者采取其他有效措施，避免产生噪声干扰周围居民正常生活。
条件履责分支核对
-/
def check_cf53ef22d39b_18 : Rule := ⟨"在家庭场所使用家用电器和乐器、进行娱乐和体育锻炼活动、饲养宠物的", .caseFact, "", .duty, "控制音量或者采取其他有效措施，避免产生噪声干扰周围居民正常生活"⟩
theorem rule_cf53ef22d39b_18 (e : Evidence) :
    favorable (review check_cf53ef22d39b_18 e) ↔ supported check_cf53ef22d39b_18 e :=
  review_iff check_cf53ef22d39b_18 e
example : tests check_cf53ef22d39b_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第三十一条（节选）　法规草案与上位法或者与本行政区域的同位法有相同内容需要作衔接性规定的，可以采取援引或者参照的办法，进行准用性规范。
条件授权分支核对
-/
def check_32091514bb1a_31 : Rule := ⟨"法规草案与上位法或者与本行政区域的同位法有相同内容需要作衔接性规定的", .caseFact, "", .permission, "采取援引或者参照的办法，进行准用性规范"⟩
theorem rule_32091514bb1a_31 (e : Evidence) :
    favorable (review check_32091514bb1a_31 e) ↔ supported check_32091514bb1a_31 e :=
  review_iff check_32091514bb1a_31 e
example : tests check_32091514bb1a_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第五十二条（节选）　法规案涉及专业性较强的问题，或者需要可行性评价的，应当召开论证会，听取有关专家、部门、人大代表和各方面的意见。
条件履责分支核对
-/
def check_32091514bb1a_52 : Rule := ⟨"法规案涉及专业性较强的问题，或者需要可行性评价的", .caseFact, "", .duty, "召开论证会，听取有关专家、部门、人大代表和各方面的意见"⟩
theorem rule_32091514bb1a_52 (e : Evidence) :
    favorable (review check_32091514bb1a_52 e) ↔ supported check_32091514bb1a_52 e :=
  review_iff check_32091514bb1a_52 e
example : tests check_32091514bb1a_52 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第六十五条（节选）　经立法后评估认为需要对地方性法规进行修改、废止的，可以由有提案权的提案人依照法定程序向省人民代表大会或者常务委员会提出修改、废止的议案。
条件授权分支核对
-/
def check_32091514bb1a_65 : Rule := ⟨"经立法后评估认为需要对地方性法规进行修改、废止的", .caseFact, "", .permission, "由有提案权的提案人依照法定程序向省人民代表大会或者常务委员会提出修改、废止的议案"⟩
theorem rule_32091514bb1a_65 (e : Evidence) :
    favorable (review check_32091514bb1a_65 e) ↔ supported check_32091514bb1a_65 e :=
  review_iff check_32091514bb1a_65 e
example : tests check_32091514bb1a_65 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第九条（节选）　房地产开发企业取得建设工程施工许可后，应当到项目所在地房地产主管部门领取房地产开发建设项目手册，将项目建设过程中的项目规划、用地审批情况、项目建设内容和进度、项目销售等主要事项如实记录在项目手册中，按照季度报送房地产主管部门备案。
事后履责分支核对
-/
def check_bd49e22160c2_9 : Rule := ⟨"房地产开发企业取得建设工程施工许可后", .after, "", .duty, "到项目所在地房地产主管部门领取房地产开发建设项目手册，将项目建设过程中的项目规划、用地审批情况、项目建设内容和进度、项目销售等主要事项如实记录在项目手册中，按照季度报送房地产主管部门备案"⟩
theorem rule_bd49e22160c2_9 (e : Evidence) :
    favorable (review check_bd49e22160c2_9 e) ↔ supported check_bd49e22160c2_9 e :=
  review_iff check_bd49e22160c2_9 e
example : tests check_bd49e22160c2_9 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第二十一条（节选）　各级人民政府在规划、建设基础设施时，应当考虑妇女的特殊需求，配备满足妇女需要的公共厕所和母婴室等公共设施。
当时履责分支核对
-/
def check_572ccde5d809_21 : Rule := ⟨"各级人民政府在规划、建设基础设施时", .atEvent, "", .duty, "考虑妇女的特殊需求，配备满足妇女需要的公共厕所和母婴室等公共设施"⟩
theorem rule_572ccde5d809_21 (e : Evidence) :
    favorable (review check_572ccde5d809_21 e) ↔ supported check_572ccde5d809_21 e :=
  review_iff check_572ccde5d809_21 e
example : tests check_572ccde5d809_21 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第三十三条（节选）　宗教活动场所扩建、异地重建的，应当按照本条例第二十七条规定的程序办理。
条件履责分支核对
-/
def check_4bc68c1b298e_33 : Rule := ⟨"宗教活动场所扩建、异地重建的", .caseFact, "", .duty, "按照本条例第二十七条规定的程序办理"⟩
theorem rule_4bc68c1b298e_33 (e : Evidence) :
    favorable (review check_4bc68c1b298e_33 e) ↔ supported check_4bc68c1b298e_33 e :=
  review_iff check_4bc68c1b298e_33 e
example : tests check_4bc68c1b298e_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第三十四条（节选）　宗教活动场所符合法人条件的，经所在地宗教团体同意，并报县级宗教事务部门审查同意后，可以到民政部门办理法人登记。
事后授权分支核对
-/
def check_4bc68c1b298e_34 : Rule := ⟨"宗教活动场所符合法人条件的，经所在地宗教团体同意，并报县级宗教事务部门审查同意后", .after, "", .permission, "到民政部门办理法人登记"⟩
theorem rule_4bc68c1b298e_34 (e : Evidence) :
    favorable (review check_4bc68c1b298e_34 e) ↔ supported check_4bc68c1b298e_34 e :=
  review_iff check_4bc68c1b298e_34 e
example : tests check_4bc68c1b298e_34 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第四十二条（节选）　确定或者调整与宗教活动场所有关的风景名胜区、游览参观点门票价格时，应当听取当地宗教事务部门、相关宗教团体、景区内宗教活动场所代表及有关方面的意见，维护各方合法权益。
当时履责分支核对
-/
def check_4bc68c1b298e_42 : Rule := ⟨"确定或者调整与宗教活动场所有关的风景名胜区、游览参观点门票价格时", .atEvent, "", .duty, "听取当地宗教事务部门、相关宗教团体、景区内宗教活动场所代表及有关方面的意见，维护各方合法权益"⟩
theorem rule_4bc68c1b298e_42 (e : Evidence) :
    favorable (review check_4bc68c1b298e_42 e) ↔ supported check_4bc68c1b298e_42 e :=
  review_iff check_4bc68c1b298e_42 e
example : tests check_4bc68c1b298e_42 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第二十七条（节选）　选区选举领导小组登记和核对选民时，选区内的机关、团体、企业事业组织、学校等和居民委员会或者村民委员会、村民小组应当协同工作。
当时履责分支核对
-/
def check_c41837ddbaee_27 : Rule := ⟨"选区选举领导小组登记和核对选民时", .atEvent, "选区内的机关、团体、企业事业组织、学校等和居民委员会或者村民委员会、村民小组", .duty, "协同工作"⟩
theorem rule_c41837ddbaee_27 (e : Evidence) :
    favorable (review check_c41837ddbaee_27 e) ↔ supported check_c41837ddbaee_27 e :=
  review_iff check_c41837ddbaee_27 e
example : tests check_c41837ddbaee_27 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文节选
第十三条（节选）　本社区十分之一以上有选举权的居民或者户的代表，或者三分之一以上的居民代表认为居务监督委员会成员不称职或者不能履行职责的，可以提出罢免要求，按照原推选方式予以罢免。
条件授权分支核对
-/
def check_2a0cb65e55dd_13 : Rule := ⟨"本社区十分之一以上有选举权的居民或者户的代表，或者三分之一以上的居民代表认为居务监督委员会成员不称职或者不能履行职责的", .caseFact, "", .permission, "提出罢免要求，按照原推选方式予以罢免"⟩
theorem rule_2a0cb65e55dd_13 (e : Evidence) :
    favorable (review check_2a0cb65e55dd_13 e) ↔ supported check_2a0cb65e55dd_13 e :=
  review_iff check_2a0cb65e55dd_13 e
example : tests check_2a0cb65e55dd_13 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第十七条（节选）　县级以上人民政府及其有关部门在研究制定涉及职工切身利益的规章和劳动就业、工资、社会保险、劳动安全卫生等政策、措施时，应当吸收同级工会参加，充分听取工会的意见。
当时履责分支核对
-/
def check_78619d819541_17 : Rule := ⟨"县级以上人民政府及其有关部门在研究制定涉及职工切身利益的规章和劳动就业、工资、社会保险、劳动安全卫生等政策、措施时", .atEvent, "", .duty, "吸收同级工会参加，充分听取工会的意见"⟩
theorem rule_78619d819541_17 (e : Evidence) :
    favorable (review check_78619d819541_17 e) ↔ supported check_78619d819541_17 e :=
  review_iff check_78619d819541_17 e
example : tests check_78619d819541_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文节选
第十六条（节选）　本村五分之一以上有选举权的村民或者三分之一以上的村民代表认为村务监督委员会成员不称职或者不能履行职责的，可以提出罢免要求，按照原推选方式予以罢免。
条件授权分支核对
-/
def check_1363eea8ec3d_16 : Rule := ⟨"本村五分之一以上有选举权的村民或者三分之一以上的村民代表认为村务监督委员会成员不称职或者不能履行职责的", .caseFact, "", .permission, "提出罢免要求，按照原推选方式予以罢免"⟩
theorem rule_1363eea8ec3d_16 (e : Evidence) :
    favorable (review check_1363eea8ec3d_16 e) ↔ supported check_1363eea8ec3d_16 e :=
  review_iff check_1363eea8ec3d_16 e
example : tests check_1363eea8ec3d_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第三十九条（节选）　突发事件的威胁和危害得到控制或者消除后，履行统一领导职责或者组织处置突发事件的人民政府应当停止执行应急处置措施，同时采取或者继续实施必要措施，防止发生自然灾害、事故灾难、公共卫生事件的次生、衍生事件或者重新引发社会安全事件。
事后履责分支核对
-/
def check_3d2631f4608e_39 : Rule := ⟨"突发事件的威胁和危害得到控制或者消除后", .after, "履行统一领导职责或者组织处置突发事件的人民政府", .duty, "停止执行应急处置措施，同时采取或者继续实施必要措施，防止发生自然灾害、事故灾难、公共卫生事件的次生、衍生事件或者重新引发社会安全事件"⟩
theorem rule_3d2631f4608e_39 (e : Evidence) :
    favorable (review check_3d2631f4608e_39 e) ↔ supported check_3d2631f4608e_39 e :=
  review_iff check_3d2631f4608e_39 e
example : tests check_3d2631f4608e_39 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第二十条（节选）　因保护生态的特殊要求，对沙化土地治理后被批准划为自然保护区或者沙化土地封禁保护区的，应当依法给予治理者合理的经济补偿。
条件履责分支核对
-/
def check_1355fee6d584_20 : Rule := ⟨"因保护生态的特殊要求，对沙化土地治理后被批准划为自然保护区或者沙化土地封禁保护区的", .caseFact, "", .duty, "依法给予治理者合理的经济补偿"⟩
theorem rule_1355fee6d584_20 (e : Evidence) :
    favorable (review check_1355fee6d584_20 e) ↔ supported check_1355fee6d584_20 e :=
  review_iff check_1355fee6d584_20 e
example : tests check_1355fee6d584_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第十九条（节选）　经认定登记的技术合同，当事人提出变更或者注销申请，提交材料齐全并符合法定形式的，技术合同登记机构应当根据国家和本省有关规定准予变更或者注销。
条件履责分支核对
-/
def check_ee87960ac23f_19 : Rule := ⟨"经认定登记的技术合同，当事人提出变更或者注销申请，提交材料齐全并符合法定形式的", .caseFact, "技术合同登记机构", .duty, "根据国家和本省有关规定准予变更或者注销"⟩
theorem rule_ee87960ac23f_19 (e : Evidence) :
    favorable (review check_ee87960ac23f_19 e) ↔ supported check_ee87960ac23f_19 e :=
  review_iff check_ee87960ac23f_19 e
example : tests check_ee87960ac23f_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第五十八条（节选）　有关主管部门在履行数据安全监督职责中，发现数据处理活动存在较大安全风险的，可以按照规定的权限和程序对有关组织、个人进行约谈，并要求有关组织、个人采取措施进行整改，消除隐患。
条件授权分支核对
-/
def check_178da1c14f8d_58 : Rule := ⟨"有关主管部门在履行数据安全监督职责中，发现数据处理活动存在较大安全风险的", .caseFact, "", .permission, "按照规定的权限和程序对有关组织、个人进行约谈，并要求有关组织、个人采取措施进行整改，消除隐患"⟩
theorem rule_178da1c14f8d_58 (e : Evidence) :
    favorable (review check_178da1c14f8d_58 e) ↔ supported check_178da1c14f8d_58 e :=
  review_iff check_178da1c14f8d_58 e
example : tests check_178da1c14f8d_58 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第十四条（节选）　不可移动文物有损毁危险，所有人或者使用人不具备修缮、保养能力的，县级以上人民政府应当给予帮助，或者通过购买、置换等方式进行保护，确保文物安全。
条件履责分支核对
-/
def check_a7cee6142817_14 : Rule := ⟨"不可移动文物有损毁危险，所有人或者使用人不具备修缮、保养能力的", .caseFact, "县级以上人民政府", .duty, "给予帮助，或者通过购买、置换等方式进行保护，确保文物安全"⟩
theorem rule_a7cee6142817_14 (e : Evidence) :
    favorable (review check_a7cee6142817_14 e) ↔ supported check_a7cee6142817_14 e :=
  review_iff check_a7cee6142817_14 e
example : tests check_a7cee6142817_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第十五条（节选）　无法实施原址保护的不可移动文物，经依法批准迁移异地保护或者拆除的，建设单位应当严格执行批准的迁移保护或者拆除方案，做好测绘、文字和视频记录等档案工作。
条件履责分支核对
-/
def check_a7cee6142817_15 : Rule := ⟨"无法实施原址保护的不可移动文物，经依法批准迁移异地保护或者拆除的", .caseFact, "建设单位", .duty, "严格执行批准的迁移保护或者拆除方案，做好测绘、文字和视频记录等档案工作"⟩
theorem rule_a7cee6142817_15 (e : Evidence) :
    favorable (review check_a7cee6142817_15 e) ↔ supported check_a7cee6142817_15 e :=
  review_iff check_a7cee6142817_15 e
example : tests check_a7cee6142817_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第十五条（节选）　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设等方面的规划，以及重大产业和工程布局等实施方案，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见。
条件履责分支核对
-/
def check_bf5fd5d5fa35_15 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设等方面的规划，以及重大产业和工程布局等实施方案，在实施过程中可能造成水土流失的", .caseFact, "规划的组织编制机关", .duty, "在规划中提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见"⟩
theorem rule_bf5fd5d5fa35_15 (e : Evidence) :
    favorable (review check_bf5fd5d5fa35_15 e) ↔ supported check_bf5fd5d5fa35_15 e :=
  review_iff check_bf5fd5d5fa35_15 e
example : tests check_bf5fd5d5fa35_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第二十一条（节选）　经营者未经消费者同意或者主动请求，或者消费者明确表示拒绝的，不得向其发送商业性信息。
条件禁令分支核对
-/
def check_f0d85173c229_21 : Rule := ⟨"经营者未经消费者同意或者主动请求，或者消费者明确表示拒绝的", .caseFact, "", .ban, "向其发送商业性信息"⟩
theorem rule_f0d85173c229_21 (e : Evidence) :
    favorable (review check_f0d85173c229_21 e) ↔ supported check_f0d85173c229_21 e :=
  review_iff check_f0d85173c229_21 e
example : tests check_f0d85173c229_21 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第二十九条（节选）　经营者经营商品或者提供服务以量值作为结算依据的，应当标明法定计量单位，并配备和使用符合国家规定、与其经营或者服务项目相应的计量器具。
条件履责分支核对
-/
def check_f0d85173c229_29 : Rule := ⟨"经营者经营商品或者提供服务以量值作为结算依据的", .caseFact, "", .duty, "标明法定计量单位，并配备和使用符合国家规定、与其经营或者服务项目相应的计量器具"⟩
theorem rule_f0d85173c229_29 (e : Evidence) :
    favorable (review check_f0d85173c229_29 e) ↔ supported check_f0d85173c229_29 e :=
  review_iff check_f0d85173c229_29 e
example : tests check_f0d85173c229_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第十七条（节选）　价格认定机构对有形资产或者无形资产等涉案财物进行价格认定，需要依法进行技术鉴定、品质检验的，应当先由提出机关委托具有法定资质的机构及专业技术人员作出技术鉴定、品质检验意见，再由价格认定机构根据该技术鉴定、品质检验意见作出价格认定结论。
条件履责分支核对
-/
def check_1aced5cf45ae_17 : Rule := ⟨"价格认定机构对有形资产或者无形资产等涉案财物进行价格认定，需要依法进行技术鉴定、品质检验的", .caseFact, "", .duty, "先由提出机关委托具有法定资质的机构及专业技术人员作出技术鉴定、品质检验意见，再由价格认定机构根据该技术鉴定、品质检验意见作出价格认定结论"⟩
theorem rule_1aced5cf45ae_17 (e : Evidence) :
    favorable (review check_1aced5cf45ae_17 e) ↔ supported check_1aced5cf45ae_17 e :=
  review_iff check_1aced5cf45ae_17 e
example : tests check_1aced5cf45ae_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第十二条（节选）　电信管线与电力、给水、排水、热力、输油、燃气等管线设施交叉穿越或者平行建设的，应当符合国家规定的间隔距离，并采取有效保护措施，确保既有管线安全。
条件履责分支核对
-/
def check_2b94c47f8c63_12 : Rule := ⟨"电信管线与电力、给水、排水、热力、输油、燃气等管线设施交叉穿越或者平行建设的", .caseFact, "", .duty, "符合国家规定的间隔距离，并采取有效保护措施，确保既有管线安全"⟩
theorem rule_2b94c47f8c63_12 (e : Evidence) :
    favorable (review check_2b94c47f8c63_12 e) ↔ supported check_2b94c47f8c63_12 e :=
  review_iff check_2b94c47f8c63_12 e
example : tests check_2b94c47f8c63_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第十六条（节选）　电信业务经营者需要在民用建筑物上附挂电信线路或者设置小型天线、通信基站等电信设施的，应当与建筑物产权人或者使用人协商一致，并支付使用费用。
条件履责分支核对
-/
def check_2b94c47f8c63_16 : Rule := ⟨"电信业务经营者需要在民用建筑物上附挂电信线路或者设置小型天线、通信基站等电信设施的", .caseFact, "", .duty, "与建筑物产权人或者使用人协商一致，并支付使用费用"⟩
theorem rule_2b94c47f8c63_16 (e : Evidence) :
    favorable (review check_2b94c47f8c63_16 e) ↔ supported check_2b94c47f8c63_16 e :=
  review_iff check_2b94c47f8c63_16 e
example : tests check_2b94c47f8c63_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第十七条（节选）　电网建设项目用地选址，输配电线路路径选择时，应当避让耕地和永久基本农田、生态保护区、重点文物保护区、自然保护区、风景名胜区、居民聚居区、采矿区、学校和其他环境敏感区。
当时履责分支核对
-/
def check_24a561237054_17 : Rule := ⟨"电网建设项目用地选址，输配电线路路径选择时", .atEvent, "", .duty, "避让耕地和永久基本农田、生态保护区、重点文物保护区、自然保护区、风景名胜区、居民聚居区、采矿区、学校和其他环境敏感区"⟩
theorem rule_24a561237054_17 (e : Evidence) :
    favorable (review check_24a561237054_17 e) ↔ supported check_24a561237054_17 e :=
  review_iff check_24a561237054_17 e
example : tests check_24a561237054_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第二十三条（节选）　在知识产权转化工作中，因推进改革、探索创新、推动发展、破解难题等出现的失误或者偏差，符合规定条件的，可以予以免责或者减轻责任。
条件授权分支核对
-/
def check_564b468649c5_23 : Rule := ⟨"在知识产权转化工作中，因推进改革、探索创新、推动发展、破解难题等出现的失误或者偏差，符合规定条件的", .caseFact, "", .permission, "予以免责或者减轻责任"⟩
theorem rule_564b468649c5_23 (e : Evidence) :
    favorable (review check_564b468649c5_23 e) ↔ supported check_564b468649c5_23 e :=
  review_iff check_564b468649c5_23 e
example : tests check_564b468649c5_23 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第六十八条（节选）　申请或者已获得社会救助的家庭或者人员，对社会救助管理部门作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件授权分支核对
-/
def check_341d47226214_68 : Rule := ⟨"申请或者已获得社会救助的家庭或者人员，对社会救助管理部门作出的具体行政行为不服的", .caseFact, "", .permission, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_341d47226214_68 (e : Evidence) :
    favorable (review check_341d47226214_68 e) ↔ supported check_341d47226214_68 e :=
  review_iff check_341d47226214_68 e
example : tests check_341d47226214_68 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第四条（节选）　中华人民共和国公民，不分民族、种族、性别、职业、宗教信仰、教育程度，承认中国红十字会章程并缴纳会费的，可以自愿加入红十字会成为个人会员。
条件授权分支核对
-/
def check_1fd4b000f950_4 : Rule := ⟨"中华人民共和国公民，不分民族、种族、性别、职业、宗教信仰、教育程度，承认中国红十字会章程并缴纳会费的", .caseFact, "", .permission, "自愿加入红十字会成为个人会员"⟩
theorem rule_1fd4b000f950_4 (e : Evidence) :
    favorable (review check_1fd4b000f950_4 e) ↔ supported check_1fd4b000f950_4 e :=
  review_iff check_1fd4b000f950_4 e
example : tests check_1fd4b000f950_4 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第十九条（节选）　县级以上人民政府及其相关部门在组织编制国民经济和社会发展规划、国土空间规划、乡村振兴规划、文化和旅游发展规划，以及文物保护、历史文化名城名镇名村、风景名胜区、传统村落等专项规划时，应当体现红色资源保护传承的要求。
当时履责分支核对
-/
def check_746700117999_19 : Rule := ⟨"县级以上人民政府及其相关部门在组织编制国民经济和社会发展规划、国土空间规划、乡村振兴规划、文化和旅游发展规划，以及文物保护、历史文化名城名镇名村、风景名胜区、传统村落等专项规划时", .atEvent, "", .duty, "体现红色资源保护传承的要求"⟩
theorem rule_746700117999_19 (e : Evidence) :
    favorable (review check_746700117999_19 e) ↔ supported check_746700117999_19 e :=
  review_iff check_746700117999_19 e
example : tests check_746700117999_19 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第二十二条（节选）　核与辐射类建设项目在投入生产或者使用前，建设单位应当按照国家规定，对配套建设的辐射污染防治设施进行验收。
事前履责分支核对
-/
def check_45366ff3a45e_22 : Rule := ⟨"核与辐射类建设项目在投入生产或者使用前", .before, "建设单位", .duty, "按照国家规定，对配套建设的辐射污染防治设施进行验收"⟩
theorem rule_45366ff3a45e_22 (e : Evidence) :
    favorable (review check_45366ff3a45e_22 e) ↔ supported check_45366ff3a45e_22 e :=
  review_iff check_45366ff3a45e_22 e
example : tests check_45366ff3a45e_22 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第五十六条（节选）　夜间行驶或者在容易发生危险的路段行驶，以及遇有沙尘、冰雹、雨、雪、雾、结冰等气象条件时，应当降低行驶速度。
当时履责分支核对
-/
def check_00d78b626194_56 : Rule := ⟨"夜间行驶或者在容易发生危险的路段行驶，以及遇有沙尘、冰雹、雨、雪、雾、结冰等气象条件时", .atEvent, "", .duty, "降低行驶速度"⟩
theorem rule_00d78b626194_56 (e : Evidence) :
    favorable (review check_00d78b626194_56 e) ↔ supported check_00d78b626194_56 e :=
  review_iff check_00d78b626194_56 e
example : tests check_00d78b626194_56 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第二条（节选）　在本省行政区域内从事道路运输经营及相关业务的，应当遵守本条例。
条件履责分支核对
-/
def check_1e792596ecdc_2 : Rule := ⟨"在本省行政区域内从事道路运输经营及相关业务的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_1e792596ecdc_2 (e : Evidence) :
    favorable (review check_1e792596ecdc_2 e) ↔ supported check_1e792596ecdc_2 e :=
  review_iff check_1e792596ecdc_2 e
example : tests check_1e792596ecdc_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第二十一条（节选）　县级以上人民政府对下一级人民政府报送备案的预算，认为同法律法规相抵触或者有其他不适当之处，需要撤销批准预算的决议的，应当提请本级人大常委会审议决定。
条件履责分支核对
-/
def check_82d8b8c1f167_21 : Rule := ⟨"县级以上人民政府对下一级人民政府报送备案的预算，认为同法律法规相抵触或者有其他不适当之处，需要撤销批准预算的决议的", .caseFact, "", .duty, "提请本级人大常委会审议决定"⟩
theorem rule_82d8b8c1f167_21 (e : Evidence) :
    favorable (review check_82d8b8c1f167_21 e) ↔ supported check_82d8b8c1f167_21 e :=
  review_iff check_82d8b8c1f167_21 e
example : tests check_82d8b8c1f167_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第三十七条（节选）　县级以上人民政府对下一级人民政府报送备案的决算，认为同法律法规相抵触或者有其他不适当之处，需要撤销批准决算的决议的，应当提请本级人大常委会审议决定。
条件履责分支核对
-/
def check_82d8b8c1f167_37 : Rule := ⟨"县级以上人民政府对下一级人民政府报送备案的决算，认为同法律法规相抵触或者有其他不适当之处，需要撤销批准决算的决议的", .caseFact, "", .duty, "提请本级人大常委会审议决定"⟩
theorem rule_82d8b8c1f167_37 (e : Evidence) :
    favorable (review check_82d8b8c1f167_37 e) ↔ supported check_82d8b8c1f167_37 e :=
  review_iff check_82d8b8c1f167_37 e
example : tests check_82d8b8c1f167_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第四十五条（节选）　县级以上人民代表大会及其常委会举行会议时，人大代表、常委会组成人员依照法定程序，对预算、预算执行、预算调整和决算中的有关问题提出询问或者质询时，受询问或者受质询的有关的人民政府或者财政部门应当及时给予答复。
当时履责分支核对
-/
def check_82d8b8c1f167_45 : Rule := ⟨"县级以上人民代表大会及其常委会举行会议时，人大代表、常委会组成人员依照法定程序，对预算、预算执行、预算调整和决算中的有关问题提出询问或者质询时", .atEvent, "受询问或者受质询的有关的人民政府或者财政部门", .duty, "及时给予答复"⟩
theorem rule_82d8b8c1f167_45 (e : Evidence) :
    favorable (review check_82d8b8c1f167_45 e) ↔ supported check_82d8b8c1f167_45 e :=
  review_iff check_82d8b8c1f167_45 e
example : tests check_82d8b8c1f167_45 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第十七条（节选）　对黄河流域已建小水电工程，不符合生态保护要求的，县级以上人民政府应当组织分类整改或者采取措施逐步退出。
条件履责分支核对
-/
def check_480693c61ae8_17 : Rule := ⟨"对黄河流域已建小水电工程，不符合生态保护要求的", .caseFact, "县级以上人民政府", .duty, "组织分类整改或者采取措施逐步退出"⟩
theorem rule_480693c61ae8_17 (e : Evidence) :
    favorable (review check_480693c61ae8_17 e) ↔ supported check_480693c61ae8_17 e :=
  review_iff check_480693c61ae8_17 e
example : tests check_480693c61ae8_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
