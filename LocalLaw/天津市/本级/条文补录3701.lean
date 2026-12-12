import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第三十一条（节选）　依法取得国有建设用地使用权的，当事人可以单独就国有建设用地使用权申请不动产登记，并提交土地测绘成果报告或者地籍调查成果等相关材料。
条件授权分支核对
-/
def check_33d26e8efb13_31 : Rule := ⟨"依法取得国有建设用地使用权的", .caseFact, "当事人", .permission, "单独就国有建设用地使用权申请不动产登记，并提交土地测绘成果报告或者地籍调查成果等相关材料"⟩
theorem rule_33d26e8efb13_31 (e : Evidence) :
    favorable (review check_33d26e8efb13_31 e) ↔ supported check_33d26e8efb13_31 e :=
  review_iff check_33d26e8efb13_31 e
example : tests check_33d26e8efb13_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第四十七条（节选）　依法取得海域使用权的，当事人可以单独就海域使用权申请不动产登记，并根据情况提交项目用海批准文件或者海域使用权出让合同、宗海图以及界址点坐标、海域使用金缴纳或者减免凭证等必要材料。
条件授权分支核对
-/
def check_33d26e8efb13_47 : Rule := ⟨"依法取得海域使用权的", .caseFact, "当事人", .permission, "单独就海域使用权申请不动产登记，并根据情况提交项目用海批准文件或者海域使用权出让合同、宗海图以及界址点坐标、海域使用金缴纳或者减免凭证等必要材料"⟩
theorem rule_33d26e8efb13_47 (e : Evidence) :
    favorable (review check_33d26e8efb13_47 e) ↔ supported check_33d26e8efb13_47 e :=
  review_iff check_33d26e8efb13_47 e
example : tests check_33d26e8efb13_47 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第五十条（节选）　按照约定设定地役权的，当事人可以持需役地和供役地的不动产权属证书、地役权合同以及其他必要材料，申请地役权首次登记。
条件授权分支核对
-/
def check_33d26e8efb13_50 : Rule := ⟨"按照约定设定地役权的", .caseFact, "当事人", .permission, "持需役地和供役地的不动产权属证书、地役权合同以及其他必要材料，申请地役权首次登记"⟩
theorem rule_33d26e8efb13_50 (e : Evidence) :
    favorable (review check_33d26e8efb13_50 e) ↔ supported check_33d26e8efb13_50 e :=
  review_iff check_33d26e8efb13_50 e
example : tests check_33d26e8efb13_50 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第六十一条（节选）　经预告登记的权利终止的，当事人应当持不动产登记证明、债权消灭或者权利人放弃预告登记的材料，以及其他必要材料注销预告登记。
条件履责分支核对
-/
def check_33d26e8efb13_61 : Rule := ⟨"经预告登记的权利终止的", .caseFact, "当事人", .duty, "持不动产登记证明、债权消灭或者权利人放弃预告登记的材料，以及其他必要材料注销预告登记"⟩
theorem rule_33d26e8efb13_61 (e : Evidence) :
    favorable (review check_33d26e8efb13_61 e) ↔ supported check_33d26e8efb13_61 e :=
  review_iff check_33d26e8efb13_61 e
example : tests check_33d26e8efb13_61 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第二十五条（节选）　承办单位作出答复前，提出建议、批评和意见的代表，其代表资格终止的，承办单位应当向代表工作机构答复。
条件履责分支核对
-/
def check_6d1388a5ca37_25 : Rule := ⟨"承办单位作出答复前，提出建议、批评和意见的代表，其代表资格终止的", .caseFact, "承办单位", .duty, "向代表工作机构答复"⟩
theorem rule_6d1388a5ca37_25 (e : Evidence) :
    favorable (review check_6d1388a5ca37_25 e) ↔ supported check_6d1388a5ca37_25 e :=
  review_iff check_6d1388a5ca37_25 e
example : tests check_6d1388a5ca37_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第二十四条（节选）　市人民代表大会及其常务委员会会议审议的地方性法规草案和决议、决定草案，听取和审议专项工作报告、执法检查等工作吸纳了代表议案有关要求的，应当予以说明。
条件履责分支核对
-/
def check_8b7fb74b7800_24 : Rule := ⟨"市人民代表大会及其常务委员会会议审议的地方性法规草案和决议、决定草案，听取和审议专项工作报告、执法检查等工作吸纳了代表议案有关要求的", .caseFact, "", .duty, "予以说明"⟩
theorem rule_8b7fb74b7800_24 (e : Evidence) :
    favorable (review check_8b7fb74b7800_24 e) ↔ supported check_8b7fb74b7800_24 e :=
  review_iff check_8b7fb74b7800_24 e
example : tests check_8b7fb74b7800_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第十五条（节选）　区人民代表大会闭会期间，区人大常委会认为本区人民法院院长需要撤换的，应当由市高级人民法院提请市人大常委会批准。
条件履责分支核对
-/
def check_989fe93b7488_15 : Rule := ⟨"区人民代表大会闭会期间，区人大常委会认为本区人民法院院长需要撤换的", .caseFact, "", .duty, "由市高级人民法院提请市人大常委会批准"⟩
theorem rule_989fe93b7488_15 (e : Evidence) :
    favorable (review check_989fe93b7488_15 e) ↔ supported check_989fe93b7488_15 e :=
  review_iff check_989fe93b7488_15 e
example : tests check_989fe93b7488_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第四条（节选）　专门委员会、人大常委会工作机构提出议题建议前，应当同本级人民政府、监察委员会、人民法院和人民检察院有关部门沟通协商，交换意见。
事前履责分支核对
-/
def check_cbb8d993db2b_4 : Rule := ⟨"专门委员会、人大常委会工作机构提出议题建议前", .before, "", .duty, "同本级人民政府、监察委员会、人民法院和人民检察院有关部门沟通协商，交换意见"⟩
theorem rule_cbb8d993db2b_4 (e : Evidence) :
    favorable (review check_cbb8d993db2b_4 e) ↔ supported check_cbb8d993db2b_4 e :=
  review_iff check_cbb8d993db2b_4 e
example : tests check_cbb8d993db2b_4 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第八条（节选）　在人大常委会听取和审议专项工作报告的四十日前，人大常委会有关工作机构应当将各方面对该项工作的意见汇总，以书面形式交由本级人民政府、监察委员会、人民法院或者人民检察院研究。
事前履责分支核对
-/
def check_cbb8d993db2b_8 : Rule := ⟨"在人大常委会听取和审议专项工作报告的四十日前", .before, "人大常委会有关工作机构", .duty, "将各方面对该项工作的意见汇总，以书面形式交由本级人民政府、监察委员会、人民法院或者人民检察院研究"⟩
theorem rule_cbb8d993db2b_8 (e : Evidence) :
    favorable (review check_cbb8d993db2b_8 e) ↔ supported check_cbb8d993db2b_8 e :=
  review_iff check_cbb8d993db2b_8 e
example : tests check_cbb8d993db2b_8 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第二十九条（节选）　法制工作委员会、相关专委会、工作机构对规范性文件进行审查，存在较大意见分歧的，应当进行沟通研究。
条件履责分支核对
-/
def check_0c36f6d1d318_29 : Rule := ⟨"法制工作委员会、相关专委会、工作机构对规范性文件进行审查，存在较大意见分歧的", .caseFact, "", .duty, "进行沟通研究"⟩
theorem rule_0c36f6d1d318_29 (e : Evidence) :
    favorable (review check_0c36f6d1d318_29 e) ↔ supported check_0c36f6d1d318_29 e :=
  review_iff check_0c36f6d1d318_29 e
example : tests check_0c36f6d1d318_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第三十一条（节选）　市人大常委会会议审议研究处理情况的报告一个月前，法律、法规或者相关法律制度实施主管机关应当将研究处理情况由其办事机构送交市人大有关专门委员会或者常委会有关工作机构征求意见。
事前履责分支核对
-/
def check_9b878f7b56ad_31 : Rule := ⟨"市人大常委会会议审议研究处理情况的报告一个月前", .before, "法律、法规或者相关法律制度实施主管机关", .duty, "将研究处理情况由其办事机构送交市人大有关专门委员会或者常委会有关工作机构征求意见"⟩
theorem rule_9b878f7b56ad_31 (e : Evidence) :
    favorable (review check_9b878f7b56ad_31 e) ↔ supported check_9b878f7b56ad_31 e :=
  review_iff check_9b878f7b56ad_31 e
example : tests check_9b878f7b56ad_31 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第四十二条（节选）　各级人民政府、有关部门对市场主体采取限产、停产等应急管理措施的，应当严格依照相关法律、法规实施，并根据市场主体的具体生产经营情况采取相应措施，减少对市场主体生产经营活动的影响。
条件履责分支核对
-/
def check_f1fa9058ea0b_42 : Rule := ⟨"各级人民政府、有关部门对市场主体采取限产、停产等应急管理措施的", .caseFact, "", .duty, "严格依照相关法律、法规实施，并根据市场主体的具体生产经营情况采取相应措施，减少对市场主体生产经营活动的影响"⟩
theorem rule_f1fa9058ea0b_42 (e : Evidence) :
    favorable (review check_f1fa9058ea0b_42 e) ↔ supported check_f1fa9058ea0b_42 e :=
  review_iff check_f1fa9058ea0b_42 e
example : tests check_f1fa9058ea0b_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第二十条（节选）　经批准降低缴存比例或者缓缴住房公积金的单位，待降低或者缓缴事由消失后，应当恢复到规定的缴存比例或者补缴缓缴的住房公积金。
事后履责分支核对
-/
def check_545467a8a381_20 : Rule := ⟨"经批准降低缴存比例或者缓缴住房公积金的单位，待降低或者缓缴事由消失后", .after, "", .duty, "恢复到规定的缴存比例或者补缴缓缴的住房公积金"⟩
theorem rule_545467a8a381_20 (e : Evidence) :
    favorable (review check_545467a8a381_20 e) ↔ supported check_545467a8a381_20 e :=
  review_iff check_545467a8a381_20 e
example : tests check_545467a8a381_20 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第七条（节选）　住房城乡建设、交通运输、规划和自然资源、城市管理、水务、农业农村等行政管理部门在审批建设项目时，涉及供电设施安全运行的，应当事先征求电力管理部门的意见。
条件履责分支核对
-/
def check_1932c9dd51bc_7 : Rule := ⟨"住房城乡建设、交通运输、规划和自然资源、城市管理、水务、农业农村等行政管理部门在审批建设项目时，涉及供电设施安全运行的", .caseFact, "", .duty, "事先征求电力管理部门的意见"⟩
theorem rule_1932c9dd51bc_7 (e : Evidence) :
    favorable (review check_1932c9dd51bc_7 e) ↔ supported check_1932c9dd51bc_7 e :=
  review_iff check_1932c9dd51bc_7 e
example : tests check_1932c9dd51bc_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第二十二条（节选）　用户获知停电或者停电序位信息后，应当采取有效措施，避免或者减少因停电造成损失。
事后履责分支核对
-/
def check_1932c9dd51bc_22 : Rule := ⟨"用户获知停电或者停电序位信息后", .after, "", .duty, "采取有效措施，避免或者减少因停电造成损失"⟩
theorem rule_1932c9dd51bc_22 (e : Evidence) :
    favorable (review check_1932c9dd51bc_22 e) ↔ supported check_1932c9dd51bc_22 e :=
  review_iff check_1932c9dd51bc_22 e
example : tests check_1932c9dd51bc_22 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第三十二条（节选）　用户依法破产、被注销营业执照或者关闭的，供电企业应当予以销户，终止供用电合同。
条件履责分支核对
-/
def check_1932c9dd51bc_32 : Rule := ⟨"用户依法破产、被注销营业执照或者关闭的", .caseFact, "供电企业", .duty, "予以销户，终止供用电合同"⟩
theorem rule_1932c9dd51bc_32 (e : Evidence) :
    favorable (review check_1932c9dd51bc_32 e) ↔ supported check_1932c9dd51bc_32 e :=
  review_iff check_1932c9dd51bc_32 e
example : tests check_1932c9dd51bc_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第二十四条（节选）　任何组织和个人在组织或者参加健身活动时，应当提高安全意识，遵守安全管理相关规定，按照全民健身场地设施管理制度和设施使用规范的要求科学健身。
当时履责分支核对
-/
def check_ccea61a72eec_24 : Rule := ⟨"任何组织和个人在组织或者参加健身活动时", .atEvent, "", .duty, "提高安全意识，遵守安全管理相关规定，按照全民健身场地设施管理制度和设施使用规范的要求科学健身"⟩
theorem rule_ccea61a72eec_24 (e : Evidence) :
    favorable (review check_ccea61a72eec_24 e) ↔ supported check_ccea61a72eec_24 e :=
  review_iff check_ccea61a72eec_24 e
example : tests check_ccea61a72eec_24 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第十六条（节选）　因城乡建设确需拆除公共文化设施，或者改变其功能、用途的，应当依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则。
条件履责分支核对
-/
def check_41fc1e2ce7db_16 : Rule := ⟨"因城乡建设确需拆除公共文化设施，或者改变其功能、用途的", .caseFact, "", .duty, "依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则"⟩
theorem rule_41fc1e2ce7db_16 (e : Evidence) :
    favorable (review check_41fc1e2ce7db_16 e) ↔ supported check_41fc1e2ce7db_16 e :=
  review_iff check_41fc1e2ce7db_16 e
example : tests check_41fc1e2ce7db_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第十九条（节选）　公共电信基础设施管线需要与其他管线设施交叉穿越、平行建设时，应当遵守相关专业技术规范以及穿越、跨越工程的规定，保持国家规定的间隔距离。
当时履责分支核对
-/
def check_ee90328799ee_19 : Rule := ⟨"公共电信基础设施管线需要与其他管线设施交叉穿越、平行建设时", .atEvent, "", .duty, "遵守相关专业技术规范以及穿越、跨越工程的规定，保持国家规定的间隔距离"⟩
theorem rule_ee90328799ee_19 (e : Evidence) :
    favorable (review check_ee90328799ee_19 e) ↔ supported check_ee90328799ee_19 e :=
  review_iff check_ee90328799ee_19 e
example : tests check_ee90328799ee_19 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第二十一条（节选）　在节假日或者大型活动期间，游人数量超过公园容量设计规定或者遇有突发事件时，公园管理机构应当启动应急预案，采取应急措施，并及时向市容园林行政管理部门和有关部门报告。
当时履责分支核对
-/
def check_f36e820925ef_21 : Rule := ⟨"在节假日或者大型活动期间，游人数量超过公园容量设计规定或者遇有突发事件时", .atEvent, "公园管理机构", .duty, "启动应急预案，采取应急措施，并及时向市容园林行政管理部门和有关部门报告"⟩
theorem rule_f36e820925ef_21 (e : Evidence) :
    favorable (review check_f36e820925ef_21 e) ↔ supported check_f36e820925ef_21 e :=
  review_iff check_f36e820925ef_21 e
example : tests check_f36e820925ef_21 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第十一条（节选）　本市在制定详细规划时，应当落实国土空间总体规划相关要求，符合养老服务设施专项规划及国家和本市规划配置和用地标准。
当时履责分支核对
-/
def check_c1f051990a50_11 : Rule := ⟨"本市在制定详细规划时", .atEvent, "", .duty, "落实国土空间总体规划相关要求，符合养老服务设施专项规划及国家和本市规划配置和用地标准"⟩
theorem rule_c1f051990a50_11 (e : Evidence) :
    favorable (review check_c1f051990a50_11 e) ↔ supported check_c1f051990a50_11 e :=
  review_iff check_c1f051990a50_11 e
example : tests check_c1f051990a50_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第三十二条（节选）　养老机构变更或者终止的，应当向实施备案的民政部门提交入住老年人的安置方案，妥善安置收住的老年人，并按照规定向有关部门申请办理变更或者注销登记手续。
条件履责分支核对
-/
def check_c1f051990a50_32 : Rule := ⟨"养老机构变更或者终止的", .caseFact, "", .duty, "向实施备案的民政部门提交入住老年人的安置方案，妥善安置收住的老年人，并按照规定向有关部门申请办理变更或者注销登记手续"⟩
theorem rule_c1f051990a50_32 (e : Evidence) :
    favorable (review check_c1f051990a50_32 e) ↔ supported check_c1f051990a50_32 e :=
  review_iff check_c1f051990a50_32 e
example : tests check_c1f051990a50_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第二十二条（节选）　劳动保障行政部门在查处克扣拖欠劳动者工资、社会保险待遇的违法行为时，发现有关单位和个人有转移财产或者逃匿迹象的，可以向人民法院申请财产保全。
条件授权分支核对
-/
def check_fdd56c4e47df_22 : Rule := ⟨"劳动保障行政部门在查处克扣拖欠劳动者工资、社会保险待遇的违法行为时，发现有关单位和个人有转移财产或者逃匿迹象的", .caseFact, "", .permission, "向人民法院申请财产保全"⟩
theorem rule_fdd56c4e47df_22 (e : Evidence) :
    favorable (review check_fdd56c4e47df_22 e) ↔ supported check_fdd56c4e47df_22 e :=
  review_iff check_fdd56c4e47df_22 e
example : tests check_fdd56c4e47df_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第十五条（节选）　提供自助餐服务的，应当明示用餐规则，提醒消费者按需、少量、多次取餐。
条件履责分支核对
-/
def check_6a6e1f1f0643_15 : Rule := ⟨"提供自助餐服务的", .caseFact, "", .duty, "明示用餐规则，提醒消费者按需、少量、多次取餐"⟩
theorem rule_6a6e1f1f0643_15 (e : Evidence) :
    favorable (review check_6a6e1f1f0643_15 e) ↔ supported check_6a6e1f1f0643_15 e :=
  review_iff check_6a6e1f1f0643_15 e
example : tests check_6a6e1f1f0643_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第二十四条（节选）　诉讼中需要对本条例第三条规定事项进行鉴定的，应当委托列入司法鉴定人名册的鉴定人进行鉴定。
条件履责分支核对
-/
def check_ee98dc9bc782_24 : Rule := ⟨"诉讼中需要对本条例第三条规定事项进行鉴定的", .caseFact, "", .duty, "委托列入司法鉴定人名册的鉴定人进行鉴定"⟩
theorem rule_ee98dc9bc782_24 (e : Evidence) :
    favorable (review check_ee98dc9bc782_24 e) ↔ supported check_ee98dc9bc782_24 e :=
  review_iff check_ee98dc9bc782_24 e
example : tests check_ee98dc9bc782_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第二十八条（节选）　购房人与房地产开发企业为订立商品房买卖合同约定订立日期，购房人交付定金的，房地产开发企业不按期订立合同的，应当向购房人双倍返还定金；
条件履责分支核对
-/
def check_9e9379235293_28 : Rule := ⟨"购房人与房地产开发企业为订立商品房买卖合同约定订立日期，购房人交付定金的，房地产开发企业不按期订立合同的", .caseFact, "", .duty, "向购房人双倍返还定金"⟩
theorem rule_9e9379235293_28 (e : Evidence) :
    favorable (review check_9e9379235293_28 e) ↔ supported check_9e9379235293_28 e :=
  review_iff check_9e9379235293_28 e
example : tests check_9e9379235293_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第三十六条（节选）　因商品房质量问题或者商品房买卖合同中约定的事项，或者房地产开发企业承诺的事项，购房人与房地产开发企业发生争议的，可以依照法律规定和商品房买卖合同的约定，直接向仲裁机构申请仲裁或者向人民法院提起诉讼。
条件授权分支核对
-/
def check_9e9379235293_36 : Rule := ⟨"因商品房质量问题或者商品房买卖合同中约定的事项，或者房地产开发企业承诺的事项，购房人与房地产开发企业发生争议的", .caseFact, "", .permission, "依照法律规定和商品房买卖合同的约定，直接向仲裁机构申请仲裁或者向人民法院提起诉讼"⟩
theorem rule_9e9379235293_36 (e : Evidence) :
    favorable (review check_9e9379235293_36 e) ↔ supported check_9e9379235293_36 e :=
  review_iff check_9e9379235293_36 e
example : tests check_9e9379235293_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第九条（节选）　出版单位改变名称、主办单位、业务范围，合并或者分立，出版新的报纸、期刊或者报纸、期刊改变名称、刊期的，应当按照本条例第六条规定重新办理审批手续。
条件履责分支核对
-/
def check_b45572ad6059_9 : Rule := ⟨"出版单位改变名称、主办单位、业务范围，合并或者分立，出版新的报纸、期刊或者报纸、期刊改变名称、刊期的", .caseFact, "", .duty, "按照本条例第六条规定重新办理审批手续"⟩
theorem rule_b45572ad6059_9 (e : Evidence) :
    favorable (review check_b45572ad6059_9 e) ↔ supported check_b45572ad6059_9 e :=
  review_iff check_b45572ad6059_9 e
example : tests check_b45572ad6059_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第二条（节选）　在本市行政区域内编制和实施地下空间规划以及对地下空间进行开发利用的，必须遵守本条例。
条件履责分支核对
-/
def check_d03b7849f840_2 : Rule := ⟨"在本市行政区域内编制和实施地下空间规划以及对地下空间进行开发利用的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_d03b7849f840_2 (e : Evidence) :
    favorable (review check_d03b7849f840_2 e) ↔ supported check_d03b7849f840_2 e :=
  review_iff check_d03b7849f840_2 e
example : tests check_d03b7849f840_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第三十九条（节选）　地下建设项目施工中，建设单位发现因水文、地质等原因不能按照建设工程规划许可证要求施工的，应当向城乡规划主管部门办理变更手续。
条件履责分支核对
-/
def check_d03b7849f840_39 : Rule := ⟨"地下建设项目施工中，建设单位发现因水文、地质等原因不能按照建设工程规划许可证要求施工的", .caseFact, "", .duty, "向城乡规划主管部门办理变更手续"⟩
theorem rule_d03b7849f840_39 (e : Evidence) :
    favorable (review check_d03b7849f840_39 e) ↔ supported check_d03b7849f840_39 e :=
  review_iff check_d03b7849f840_39 e
example : tests check_d03b7849f840_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第四十二条（节选）　单建项目，地表规划为绿地、公园、广场的，建设单位应当一并实施建设。
条件履责分支核对
-/
def check_d03b7849f840_42 : Rule := ⟨"单建项目，地表规划为绿地、公园、广场的", .caseFact, "建设单位", .duty, "一并实施建设"⟩
theorem rule_d03b7849f840_42 (e : Evidence) :
    favorable (review check_d03b7849f840_42 e) ↔ supported check_d03b7849f840_42 e :=
  review_iff check_d03b7849f840_42 e
example : tests check_d03b7849f840_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第三十三条（节选）　国家金融监管部门监督管理的金融机构，其业务活动可能引发或者已经形成重大金融风险的，市地方金融监督管理部门应当协调有关部门协助国家金融监管部门派出机构开展风险处置相关工作。
条件履责分支核对
-/
def check_c6df7d35eabf_33 : Rule := ⟨"国家金融监管部门监督管理的金融机构，其业务活动可能引发或者已经形成重大金融风险的", .caseFact, "市地方金融监督管理部门", .duty, "协调有关部门协助国家金融监管部门派出机构开展风险处置相关工作"⟩
theorem rule_c6df7d35eabf_33 (e : Evidence) :
    favorable (review check_c6df7d35eabf_33 e) ↔ supported check_c6df7d35eabf_33 e :=
  review_iff check_c6df7d35eabf_33 e
example : tests check_c6df7d35eabf_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第四十五条（节选）　以出让方式提供国有土地使用权办理规划条件，或者以划拨等其他方式提供国有土地使用权办理建设用地规划许可证的，应当核定用地。
条件履责分支核对
-/
def check_c2f1437f4504_45 : Rule := ⟨"以出让方式提供国有土地使用权办理规划条件，或者以划拨等其他方式提供国有土地使用权办理建设用地规划许可证的", .caseFact, "", .duty, "核定用地"⟩
theorem rule_c2f1437f4504_45 (e : Evidence) :
    favorable (review check_c2f1437f4504_45 e) ↔ supported check_c2f1437f4504_45 e :=
  review_iff check_c2f1437f4504_45 e
example : tests check_c2f1437f4504_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第六十八条（节选）　在选址意见书、建设用地规划许可证、建设工程规划许可证或者乡村建设规划许可证核发后，因依法修改城乡规划给被许可人合法权益造成损失的，应当依法给予补偿。
条件履责分支核对
-/
def check_c2f1437f4504_68 : Rule := ⟨"在选址意见书、建设用地规划许可证、建设工程规划许可证或者乡村建设规划许可证核发后，因依法修改城乡规划给被许可人合法权益造成损失的", .caseFact, "", .duty, "依法给予补偿"⟩
theorem rule_c2f1437f4504_68 (e : Evidence) :
    favorable (review check_c2f1437f4504_68 e) ↔ supported check_c2f1437f4504_68 e :=
  review_iff check_c2f1437f4504_68 e
example : tests check_c2f1437f4504_68 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第七十二条（节选）　建设单位或者个人进行违法建设，拒不停止建设、拒不改正或者拒不拆除的，城乡规划主管部门可以暂停审批该单位或者个人的其他建设项目。
条件授权分支核对
-/
def check_c2f1437f4504_72 : Rule := ⟨"建设单位或者个人进行违法建设，拒不停止建设、拒不改正或者拒不拆除的", .caseFact, "城乡规划主管部门", .permission, "暂停审批该单位或者个人的其他建设项目"⟩
theorem rule_c2f1437f4504_72 (e : Evidence) :
    favorable (review check_c2f1437f4504_72 e) ↔ supported check_c2f1437f4504_72 e :=
  review_iff check_c2f1437f4504_72 e
example : tests check_c2f1437f4504_72 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第二十五条（节选）　调解不成且项目实施涉及法律、行政法规规定的公共利益，确需征收房屋的，区人民政府可以依法对未签约的房屋实施征收。
条件授权分支核对
-/
def check_b8083ba54a43_25 : Rule := ⟨"调解不成且项目实施涉及法律、行政法规规定的公共利益，确需征收房屋的", .caseFact, "区人民政府", .permission, "依法对未签约的房屋实施征收"⟩
theorem rule_b8083ba54a43_25 (e : Evidence) :
    favorable (review check_b8083ba54a43_25 e) ↔ supported check_b8083ba54a43_25 e :=
  review_iff check_b8083ba54a43_25 e
example : tests check_b8083ba54a43_25 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第四十四条（节选）　在学校、宾馆、商场、公园、办公场所、社区、医院、旅游景点的周边和停车场等不影响车辆正常行驶的地段，燃油机动车驾驶人停车三分钟以上的，应当熄灭发动机。
条件履责分支核对
-/
def check_9a0d228dba15_44 : Rule := ⟨"在学校、宾馆、商场、公园、办公场所、社区、医院、旅游景点的周边和停车场等不影响车辆正常行驶的地段，燃油机动车驾驶人停车三分钟以上的", .caseFact, "", .duty, "熄灭发动机"⟩
theorem rule_9a0d228dba15_44 (e : Evidence) :
    favorable (review check_9a0d228dba15_44 e) ↔ supported check_9a0d228dba15_44 e :=
  review_iff check_9a0d228dba15_44 e
example : tests check_9a0d228dba15_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第六十三条（节选）　不能密闭的，应当按照规定设置严密围挡或者防风抑尘网，并采取有效覆盖措施防止扬尘。
条件履责分支核对
-/
def check_9a0d228dba15_63 : Rule := ⟨"不能密闭的", .caseFact, "", .duty, "按照规定设置严密围挡或者防风抑尘网，并采取有效覆盖措施防止扬尘"⟩
theorem rule_9a0d228dba15_63 (e : Evidence) :
    favorable (review check_9a0d228dba15_63 e) ↔ supported check_9a0d228dba15_63 e :=
  review_iff check_9a0d228dba15_63 e
example : tests check_9a0d228dba15_63 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第十二条（节选）　因公共利益需要征收幼儿园房屋的，区人民政府应当制定调整重建方案，依法进行货币补偿或者房屋产权调换，同时做好在园幼儿的安置工作。
条件履责分支核对
-/
def check_14e681cbdce0_12 : Rule := ⟨"因公共利益需要征收幼儿园房屋的", .caseFact, "区人民政府", .duty, "制定调整重建方案，依法进行货币补偿或者房屋产权调换，同时做好在园幼儿的安置工作"⟩
theorem rule_14e681cbdce0_12 (e : Evidence) :
    favorable (review check_14e681cbdce0_12 e) ↔ supported check_14e681cbdce0_12 e :=
  review_iff check_14e681cbdce0_12 e
example : tests check_14e681cbdce0_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第六十三条（节选）　因事故发生单位对事故谎报、瞒报或者破坏事故现场，导致事故经过、原因和责任无法查明的，可以认定为该单位的生产安全责任事故。
条件授权分支核对
-/
def check_7628bfb9f148_63 : Rule := ⟨"因事故发生单位对事故谎报、瞒报或者破坏事故现场，导致事故经过、原因和责任无法查明的", .caseFact, "", .permission, "认定为该单位的生产安全责任事故"⟩
theorem rule_7628bfb9f148_63 (e : Evidence) :
    favorable (review check_7628bfb9f148_63 e) ↔ supported check_7628bfb9f148_63 e :=
  review_iff check_7628bfb9f148_63 e
example : tests check_7628bfb9f148_63 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第十七条（节选）　宗教活动场所符合法人条件的，经所在地宗教团体同意，并报区宗教事务部门审查同意后，可以到区民政部门办理法人登记。
事后授权分支核对
-/
def check_8b3b780d39d7_17 : Rule := ⟨"宗教活动场所符合法人条件的，经所在地宗教团体同意，并报区宗教事务部门审查同意后", .after, "", .permission, "到区民政部门办理法人登记"⟩
theorem rule_8b3b780d39d7_17 (e : Evidence) :
    favorable (review check_8b3b780d39d7_17 e) ↔ supported check_8b3b780d39d7_17 e :=
  review_iff check_8b3b780d39d7_17 e
example : tests check_8b3b780d39d7_17 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第十八条（节选）　台湾同胞投资者对行政机关的具体行政行为不服的，可以依法申请行政复议，或者向人民法院提起诉讼。
条件授权分支核对
-/
def check_4b8fd15e81d3_18 : Rule := ⟨"台湾同胞投资者对行政机关的具体行政行为不服的", .caseFact, "", .permission, "依法申请行政复议，或者向人民法院提起诉讼"⟩
theorem rule_4b8fd15e81d3_18 (e : Evidence) :
    favorable (review check_4b8fd15e81d3_18 e) ↔ supported check_4b8fd15e81d3_18 e :=
  review_iff check_4b8fd15e81d3_18 e
example : tests check_4b8fd15e81d3_18 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第二十二条（节选）　工会在实施劳动法律监督过程中，发现用人单位违反劳动法律法规、侵害劳动者合法权益，涉嫌构成违法、犯罪的，可以向有关机关反映。
条件授权分支核对
-/
def check_e3ecc4fc9aeb_22 : Rule := ⟨"工会在实施劳动法律监督过程中，发现用人单位违反劳动法律法规、侵害劳动者合法权益，涉嫌构成违法、犯罪的", .caseFact, "", .permission, "向有关机关反映"⟩
theorem rule_e3ecc4fc9aeb_22 (e : Evidence) :
    favorable (review check_e3ecc4fc9aeb_22 e) ↔ supported check_e3ecc4fc9aeb_22 e :=
  review_iff check_e3ecc4fc9aeb_22 e
example : tests check_e3ecc4fc9aeb_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第五条（节选）　对于掌握本市急需专业技术的华侨要求定居的，有关部门应当及时受理，按照有关规定优先提供相关服务。
条件履责分支核对
-/
def check_c74f1b2cd4e7_5 : Rule := ⟨"对于掌握本市急需专业技术的华侨要求定居的", .caseFact, "有关部门", .duty, "及时受理，按照有关规定优先提供相关服务"⟩
theorem rule_c74f1b2cd4e7_5 (e : Evidence) :
    favorable (review check_c74f1b2cd4e7_5 e) ↔ supported check_c74f1b2cd4e7_5 e :=
  review_iff check_c74f1b2cd4e7_5 e
example : tests check_c74f1b2cd4e7_5 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第四十七条（节选）　林业行政主管部门执法人员在执行公务时，应当穿着公务制服，佩戴统一标志，出示执法证件。
当时履责分支核对
-/
def check_2e2c415bb730_47 : Rule := ⟨"林业行政主管部门执法人员在执行公务时", .atEvent, "", .duty, "穿着公务制服，佩戴统一标志，出示执法证件"⟩
theorem rule_2e2c415bb730_47 (e : Evidence) :
    favorable (review check_2e2c415bb730_47 e) ↔ supported check_2e2c415bb730_47 e :=
  review_iff check_2e2c415bb730_47 e
example : tests check_2e2c415bb730_47 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第三十条（节选）　审计机关在进行专项审计调查时，发现被调查单位存在违反国家财政收支、财务收支规定的问题需要处理的，审计机关应当依照本条例有关审计程序出具审计报告、审计决定书或者审计移送处理书。
条件履责分支核对
-/
def check_6a4c89ac941f_30 : Rule := ⟨"审计机关在进行专项审计调查时，发现被调查单位存在违反国家财政收支、财务收支规定的问题需要处理的", .caseFact, "审计机关", .duty, "依照本条例有关审计程序出具审计报告、审计决定书或者审计移送处理书"⟩
theorem rule_6a4c89ac941f_30 (e : Evidence) :
    favorable (review check_6a4c89ac941f_30 e) ↔ supported check_6a4c89ac941f_30 e :=
  review_iff check_6a4c89ac941f_30 e
example : tests check_6a4c89ac941f_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第十条（节选）　规划主管部门在组织编制控制性详细规划时，应当与客运公共交通专项规划相互衔接，将客运公共交通设施建设纳入控制性详细规划。
当时履责分支核对
-/
def check_1c2db3962bd1_10 : Rule := ⟨"规划主管部门在组织编制控制性详细规划时", .atEvent, "", .duty, "与客运公共交通专项规划相互衔接，将客运公共交通设施建设纳入控制性详细规划"⟩
theorem rule_1c2db3962bd1_10 (e : Evidence) :
    favorable (review check_1c2db3962bd1_10 e) ↔ supported check_1c2db3962bd1_10 e :=
  review_iff check_1c2db3962bd1_10 e
example : tests check_1c2db3962bd1_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第十三条（节选）　建设单位负责配套建设客运公共交通场站的，建设单位应当按照相关规范和标准，与主体工程同步设计、同步建设、同步验收，交付交通运输行政管理部门。
条件履责分支核对
-/
def check_1c2db3962bd1_13 : Rule := ⟨"建设单位负责配套建设客运公共交通场站的", .caseFact, "建设单位", .duty, "按照相关规范和标准，与主体工程同步设计、同步建设、同步验收，交付交通运输行政管理部门"⟩
theorem rule_1c2db3962bd1_13 (e : Evidence) :
    favorable (review check_1c2db3962bd1_13 e) ↔ supported check_1c2db3962bd1_13 e :=
  review_iff check_1c2db3962bd1_13 e
example : tests check_1c2db3962bd1_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第十四条（节选）　新建、改建、扩建城市道路，具备条件的，应当规划建设港湾式停靠站。
条件履责分支核对
-/
def check_1c2db3962bd1_14 : Rule := ⟨"新建、改建、扩建城市道路，具备条件的", .caseFact, "", .duty, "规划建设港湾式停靠站"⟩
theorem rule_1c2db3962bd1_14 (e : Evidence) :
    favorable (review check_1c2db3962bd1_14 e) ↔ supported check_1c2db3962bd1_14 e :=
  review_iff check_1c2db3962bd1_14 e
example : tests check_1c2db3962bd1_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第三十四条（节选）　交通运输管理部门在查处违反本条例的行为时，可以采取扣押客运出租汽车车辆运营证、驾驶员客运资格证和车辆的措施。
当时授权分支核对
-/
def check_1dfc1a041c05_34 : Rule := ⟨"交通运输管理部门在查处违反本条例的行为时", .atEvent, "", .permission, "采取扣押客运出租汽车车辆运营证、驾驶员客运资格证和车辆的措施"⟩
theorem rule_1dfc1a041c05_34 (e : Evidence) :
    favorable (review check_1dfc1a041c05_34 e) ↔ supported check_1dfc1a041c05_34 e :=
  review_iff check_1dfc1a041c05_34 e
example : tests check_1dfc1a041c05_34 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第十九条（节选）　未成年人的父母或者其他监护人依法委托他人代为照护未成年人的，应当与被委托人、未成年人保持联系，定期了解未成年人学习、生活情况和心理状况，与被委托人共同履行家庭教育责任。
条件履责分支核对
-/
def check_c3fd5a83cc88_19 : Rule := ⟨"未成年人的父母或者其他监护人依法委托他人代为照护未成年人的", .caseFact, "", .duty, "与被委托人、未成年人保持联系，定期了解未成年人学习、生活情况和心理状况，与被委托人共同履行家庭教育责任"⟩
theorem rule_c3fd5a83cc88_19 (e : Evidence) :
    favorable (review check_c3fd5a83cc88_19 e) ↔ supported check_c3fd5a83cc88_19 e :=
  review_iff check_c3fd5a83cc88_19 e
example : tests check_c3fd5a83cc88_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第二十三条（节选）　劳动者申请劳动仲裁、提起诉讼时，需要使用工会实施劳动法律监督获取的有关资料的，工会应当依法提供。
条件履责分支核对
-/
def check_6583d99f1c45_23 : Rule := ⟨"劳动者申请劳动仲裁、提起诉讼时，需要使用工会实施劳动法律监督获取的有关资料的", .caseFact, "工会", .duty, "依法提供"⟩
theorem rule_6583d99f1c45_23 (e : Evidence) :
    favorable (review check_6583d99f1c45_23 e) ↔ supported check_6583d99f1c45_23 e :=
  review_iff check_6583d99f1c45_23 e
example : tests check_6583d99f1c45_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第三十三条（节选）　建设工程施工合同履行过程中，非承包单位原因发生工程量清单增项、减项或者工程量发生增减的，双方当事人应当按照施工合同约定予以调整；
条件履责分支核对
-/
def check_11269947277d_33 : Rule := ⟨"建设工程施工合同履行过程中，非承包单位原因发生工程量清单增项、减项或者工程量发生增减的", .caseFact, "双方当事人", .duty, "按照施工合同约定予以调整"⟩
theorem rule_11269947277d_33 (e : Evidence) :
    favorable (review check_11269947277d_33 e) ↔ supported check_11269947277d_33 e :=
  review_iff check_11269947277d_33 e
example : tests check_11269947277d_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第十四条（节选）　城乡规划主管部门依法对民用建筑进行规划审查时，应当就修建性详细规划或者设计方案是否符合民用建筑节能强制性标准，征求同级建设行政主管部门的意见。
当时履责分支核对
-/
def check_733c1a1fa6bb_14 : Rule := ⟨"城乡规划主管部门依法对民用建筑进行规划审查时", .atEvent, "", .duty, "就修建性详细规划或者设计方案是否符合民用建筑节能强制性标准，征求同级建设行政主管部门的意见"⟩
theorem rule_733c1a1fa6bb_14 (e : Evidence) :
    favorable (review check_733c1a1fa6bb_14 e) ↔ supported check_733c1a1fa6bb_14 e :=
  review_iff check_733c1a1fa6bb_14 e
example : tests check_733c1a1fa6bb_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第三十条（节选）　绿色建筑项目的设计文件，经市建设行政主管部门组织评审，符合国家和本市绿色建筑标准和要求的，应当向社会公示，并按国家规定颁发绿色建筑设计评价标识。
条件履责分支核对
-/
def check_733c1a1fa6bb_30 : Rule := ⟨"绿色建筑项目的设计文件，经市建设行政主管部门组织评审，符合国家和本市绿色建筑标准和要求的", .caseFact, "", .duty, "向社会公示，并按国家规定颁发绿色建筑设计评价标识"⟩
theorem rule_733c1a1fa6bb_30 (e : Evidence) :
    favorable (review check_733c1a1fa6bb_30 e) ↔ supported check_733c1a1fa6bb_30 e :=
  review_iff check_733c1a1fa6bb_30 e
example : tests check_733c1a1fa6bb_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第三十一条（节选）　绿色建筑项目竣工验收前，建设单位应当委托绿色建筑专业评价机构对绿色建筑施工过程进行评价，出具评价报告。
事前履责分支核对
-/
def check_733c1a1fa6bb_31 : Rule := ⟨"绿色建筑项目竣工验收前", .before, "建设单位", .duty, "委托绿色建筑专业评价机构对绿色建筑施工过程进行评价，出具评价报告"⟩
theorem rule_733c1a1fa6bb_31 (e : Evidence) :
    favorable (review check_733c1a1fa6bb_31 e) ↔ supported check_733c1a1fa6bb_31 e :=
  review_iff check_733c1a1fa6bb_31 e
example : tests check_733c1a1fa6bb_31 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第三十二条（节选）　绿色建筑项目投入使用一年后，经市建设行政主管部门组织评审，符合国家和本市绿色建筑标准和要求的，应当向社会公示，并按国家规定颁发绿色建筑标识。
条件履责分支核对
-/
def check_733c1a1fa6bb_32 : Rule := ⟨"绿色建筑项目投入使用一年后，经市建设行政主管部门组织评审，符合国家和本市绿色建筑标准和要求的", .caseFact, "", .duty, "向社会公示，并按国家规定颁发绿色建筑标识"⟩
theorem rule_733c1a1fa6bb_32 (e : Evidence) :
    favorable (review check_733c1a1fa6bb_32 e) ↔ supported check_733c1a1fa6bb_32 e :=
  review_iff check_733c1a1fa6bb_32 e
example : tests check_733c1a1fa6bb_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第二十三条（节选）　建设工程竣工验收后，建设单位应当按照市建设行政主管部门的统一规定，在工程明显位置镶嵌标志牌，标明建设、勘察、设计、施工、工程监理单位名称等内容。
事后履责分支核对
-/
def check_300eb0c46c61_23 : Rule := ⟨"建设工程竣工验收后", .after, "建设单位", .duty, "按照市建设行政主管部门的统一规定，在工程明显位置镶嵌标志牌，标明建设、勘察、设计、施工、工程监理单位名称等内容"⟩
theorem rule_300eb0c46c61_23 (e : Evidence) :
    favorable (review check_300eb0c46c61_23 e) ↔ supported check_300eb0c46c61_23 e :=
  review_iff check_300eb0c46c61_23 e
example : tests check_300eb0c46c61_23 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第二十九条（节选）　建设工程在保修期内出现质量缺陷，施工单位拒不履行保修义务的，建设单位可以委托其他施工单位维修，维修费用由原施工单位承担。
条件授权分支核对
-/
def check_300eb0c46c61_29 : Rule := ⟨"建设工程在保修期内出现质量缺陷，施工单位拒不履行保修义务的", .caseFact, "建设单位", .permission, "委托其他施工单位维修，维修费用由原施工单位承担"⟩
theorem rule_300eb0c46c61_29 (e : Evidence) :
    favorable (review check_300eb0c46c61_29 e) ↔ supported check_300eb0c46c61_29 e :=
  review_iff check_300eb0c46c61_29 e
example : tests check_300eb0c46c61_29 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第二十八条（节选）　需要志愿服务的，在提出志愿服务申请时，应当告知志愿者或者志愿服务组织服务事项的完整信息和安全风险，并提供便利条件。
当时履责分支核对
-/
def check_b53dc4842997_28 : Rule := ⟨"需要志愿服务的，在提出志愿服务申请时", .atEvent, "", .duty, "告知志愿者或者志愿服务组织服务事项的完整信息和安全风险，并提供便利条件"⟩
theorem rule_b53dc4842997_28 (e : Evidence) :
    favorable (review check_b53dc4842997_28 e) ↔ supported check_b53dc4842997_28 e :=
  review_iff check_b53dc4842997_28 e
example : tests check_b53dc4842997_28 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第六条（节选）　经批准在房屋上设置户外广告设施和安装设备，涉及拆改房屋结构或者加大房屋荷载的，应当委托房屋安全鉴定机构进行鉴定。
条件履责分支核对
-/
def check_e762b438bbcc_6 : Rule := ⟨"经批准在房屋上设置户外广告设施和安装设备，涉及拆改房屋结构或者加大房屋荷载的", .caseFact, "", .duty, "委托房屋安全鉴定机构进行鉴定"⟩
theorem rule_e762b438bbcc_6 (e : Evidence) :
    favorable (review check_e762b438bbcc_6 e) ↔ supported check_e762b438bbcc_6 e :=
  review_iff check_e762b438bbcc_6 e
example : tests check_e762b438bbcc_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第四条（节选）　工程建设项目，包括勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，属于《中华人民共和国招标投标法》第三条规定范围的，必须进行招标。
条件履责分支核对
-/
def check_ace1addfd1ec_4 : Rule := ⟨"工程建设项目，包括勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，属于《中华人民共和国招标投标法》第三条规定范围的", .caseFact, "", .duty, "进行招标"⟩
theorem rule_ace1addfd1ec_4 (e : Evidence) :
    favorable (review check_ace1addfd1ec_4 e) ↔ supported check_ace1addfd1ec_4 e :=
  review_iff check_ace1addfd1ec_4 e
example : tests check_ace1addfd1ec_4 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第二十三条（节选）　军人从外埠调入驻津部队，子女需要转学的，教育部门应当给予办理。
条件履责分支核对
-/
def check_aa359b6e4a3e_23 : Rule := ⟨"军人从外埠调入驻津部队，子女需要转学的", .caseFact, "教育部门", .duty, "给予办理"⟩
theorem rule_aa359b6e4a3e_23 (e : Evidence) :
    favorable (review check_aa359b6e4a3e_23 e) ↔ supported check_aa359b6e4a3e_23 e :=
  review_iff check_aa359b6e4a3e_23 e
example : tests check_aa359b6e4a3e_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第二十九条（节选）　市级政府投资年度计划执行过程中，确需调整年度政府投资总额或者增减项目的，市发展改革部门应当组织拟订调整方案，报请市人民政府审查批准。
条件履责分支核对
-/
def check_b1a2fea0e82d_29 : Rule := ⟨"市级政府投资年度计划执行过程中，确需调整年度政府投资总额或者增减项目的", .caseFact, "市发展改革部门", .duty, "组织拟订调整方案，报请市人民政府审查批准"⟩
theorem rule_b1a2fea0e82d_29 (e : Evidence) :
    favorable (review check_b1a2fea0e82d_29 e) ↔ supported check_b1a2fea0e82d_29 e :=
  review_iff check_b1a2fea0e82d_29 e
example : tests check_b1a2fea0e82d_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第二十六条（节选）　重大社会活动需要无线电安全保障的，主办单位或者承办单位应当向市无线电管理部门提出保障需求，报告其使用的无线电频率、无线电台（站）、设备情况，并提供开展无线电安全保障所需的场所、电力等条件。
条件履责分支核对
-/
def check_a9f4e770646b_26 : Rule := ⟨"重大社会活动需要无线电安全保障的", .caseFact, "主办单位或者承办单位", .duty, "向市无线电管理部门提出保障需求，报告其使用的无线电频率、无线电台（站）、设备情况，并提供开展无线电安全保障所需的场所、电力等条件"⟩
theorem rule_a9f4e770646b_26 (e : Evidence) :
    favorable (review check_a9f4e770646b_26 e) ↔ supported check_a9f4e770646b_26 e :=
  review_iff check_a9f4e770646b_26 e
example : tests check_a9f4e770646b_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第二十条（节选）　在学校、宾馆、商场、公园、办公场所、社区、医院、旅游景点的周边和停车场等不影响车辆正常行驶的地段，燃油机动车驾驶人停车三分钟以上的，应当熄灭发动机。
条件履责分支核对
-/
def check_2f951d25b636_20 : Rule := ⟨"在学校、宾馆、商场、公园、办公场所、社区、医院、旅游景点的周边和停车场等不影响车辆正常行驶的地段，燃油机动车驾驶人停车三分钟以上的", .caseFact, "", .duty, "熄灭发动机"⟩
theorem rule_2f951d25b636_20 (e : Evidence) :
    favorable (review check_2f951d25b636_20 e) ↔ supported check_2f951d25b636_20 e :=
  review_iff check_2f951d25b636_20 e
example : tests check_2f951d25b636_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第四十四条（节选）　村民委员会成员在任期内出现缺额时，可以由村民会议或者村民代表会议进行补选。
当时授权分支核对
-/
def check_86e101a0c174_44 : Rule := ⟨"村民委员会成员在任期内出现缺额时", .atEvent, "", .permission, "由村民会议或者村民代表会议进行补选"⟩
theorem rule_86e101a0c174_44 (e : Evidence) :
    favorable (review check_86e101a0c174_44 e) ↔ supported check_86e101a0c174_44 e :=
  review_iff check_86e101a0c174_44 e
example : tests check_86e101a0c174_44 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第五十七条（节选）　为了公共利益的需要，依照法律规定征收、征用财产的，应当给予公平、合理的补偿。
条件履责分支核对
-/
def check_faf73ea8e947_57 : Rule := ⟨"为了公共利益的需要，依照法律规定征收、征用财产的", .caseFact, "", .duty, "给予公平、合理的补偿"⟩
theorem rule_faf73ea8e947_57 (e : Evidence) :
    favorable (review check_faf73ea8e947_57 e) ↔ supported check_faf73ea8e947_57 e :=
  review_iff check_faf73ea8e947_57 e
example : tests check_faf73ea8e947_57 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第五十三条（节选）　本市制定永定河流域保护有关地方性法规、政府规章、重大政策以及编制相关规划时，应当加强与永定河流域上游地区的沟通协作，推动机制制度、监管措施等内容相协调。
当时履责分支核对
-/
def check_1565e1b7abde_53 : Rule := ⟨"本市制定永定河流域保护有关地方性法规、政府规章、重大政策以及编制相关规划时", .atEvent, "", .duty, "加强与永定河流域上游地区的沟通协作，推动机制制度、监管措施等内容相协调"⟩
theorem rule_1565e1b7abde_53 (e : Evidence) :
    favorable (review check_1565e1b7abde_53 e) ↔ supported check_1565e1b7abde_53 e :=
  review_iff check_1565e1b7abde_53 e
example : tests check_1565e1b7abde_53 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第二十四条（节选）　法人或者非法人组织需要利用属于国家秘密的基础测绘成果的，应当提出明确的利用目的和范围，按照国家和本市有关规定履行报批程序；
条件履责分支核对
-/
def check_fdd73ddfb5d6_24 : Rule := ⟨"法人或者非法人组织需要利用属于国家秘密的基础测绘成果的", .caseFact, "", .duty, "提出明确的利用目的和范围，按照国家和本市有关规定履行报批程序"⟩
theorem rule_fdd73ddfb5d6_24 (e : Evidence) :
    favorable (review check_fdd73ddfb5d6_24 e) ↔ supported check_fdd73ddfb5d6_24 e :=
  review_iff check_fdd73ddfb5d6_24 e
example : tests check_fdd73ddfb5d6_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第三十一条（节选）　经批准免缴、减缴海域使用金的用海项目，发生海域使用权转让、出租、作价入股或者经批准改变海域用途或者用海性质的，应当按照国家有关规定重新履行海域使用金缴纳相关手续。
条件履责分支核对
-/
def check_8d1b01266d62_31 : Rule := ⟨"经批准免缴、减缴海域使用金的用海项目，发生海域使用权转让、出租、作价入股或者经批准改变海域用途或者用海性质的", .caseFact, "", .duty, "按照国家有关规定重新履行海域使用金缴纳相关手续"⟩
theorem rule_8d1b01266d62_31 (e : Evidence) :
    favorable (review check_8d1b01266d62_31 e) ↔ supported check_8d1b01266d62_31 e :=
  review_iff check_8d1b01266d62_31 e
example : tests check_8d1b01266d62_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第四十九条（节选）　有关行政管理部门在处理侵犯消费者合法权益案件时，对已经查明经营者提供的商品或者服务给消费者人身、财产造成损害的，应当督促经营者赔偿消费者损失。
条件履责分支核对
-/
def check_25aa9dd86caf_49 : Rule := ⟨"有关行政管理部门在处理侵犯消费者合法权益案件时，对已经查明经营者提供的商品或者服务给消费者人身、财产造成损害的", .caseFact, "", .duty, "督促经营者赔偿消费者损失"⟩
theorem rule_25aa9dd86caf_49 (e : Evidence) :
    favorable (review check_25aa9dd86caf_49 e) ↔ supported check_25aa9dd86caf_49 e :=
  review_iff check_25aa9dd86caf_49 e
example : tests check_25aa9dd86caf_49 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第二十八条（节选）　任何单位和个人，在鱼、虾、蟹、贝的重要产区直接引水、用水的，必须避开幼苗的密集期、密集区，或者设置网栅等保护措施。
条件履责分支核对
-/
def check_d30e0f7c973c_28 : Rule := ⟨"任何单位和个人，在鱼、虾、蟹、贝的重要产区直接引水、用水的", .caseFact, "", .duty, "避开幼苗的密集期、密集区，或者设置网栅等保护措施"⟩
theorem rule_d30e0f7c973c_28 (e : Evidence) :
    favorable (review check_d30e0f7c973c_28 e) ↔ supported check_d30e0f7c973c_28 e :=
  review_iff check_d30e0f7c973c_28 e
example : tests check_d30e0f7c973c_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第二十九条（节选）　在鱼、虾、蟹洄游通道建闸、筑坝，影响渔业资源的，建设单位应当建造过鱼设施或者采取其他补救措施。
条件履责分支核对
-/
def check_d30e0f7c973c_29 : Rule := ⟨"在鱼、虾、蟹洄游通道建闸、筑坝，影响渔业资源的", .caseFact, "建设单位", .duty, "建造过鱼设施或者采取其他补救措施"⟩
theorem rule_d30e0f7c973c_29 (e : Evidence) :
    favorable (review check_d30e0f7c973c_29 e) ↔ supported check_d30e0f7c973c_29 e :=
  review_iff check_d30e0f7c973c_29 e
example : tests check_d30e0f7c973c_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第十一条（节选）　本市进行城市建设开发和更新改造时，应当按照国土空间规划和燃气发展规划配套建设燃气设施，或者预留燃气设施建设用地。
当时履责分支核对
-/
def check_df29656f29ec_11 : Rule := ⟨"本市进行城市建设开发和更新改造时", .atEvent, "", .duty, "按照国土空间规划和燃气发展规划配套建设燃气设施，或者预留燃气设施建设用地"⟩
theorem rule_df29656f29ec_11 (e : Evidence) :
    favorable (review check_df29656f29ec_11 e) ↔ supported check_df29656f29ec_11 e :=
  review_iff check_df29656f29ec_11 e
example : tests check_df29656f29ec_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第十二条（节选）　对燃气发展规划范围内的燃气设施建设工程，规划资源部门进行规划审查时，应当就燃气设施建设是否符合燃气发展规划征求同级城市管理部门的意见。
当时履责分支核对
-/
def check_df29656f29ec_12 : Rule := ⟨"对燃气发展规划范围内的燃气设施建设工程，规划资源部门进行规划审查时", .atEvent, "", .duty, "就燃气设施建设是否符合燃气发展规划征求同级城市管理部门的意见"⟩
theorem rule_df29656f29ec_12 (e : Evidence) :
    favorable (review check_df29656f29ec_12 e) ↔ supported check_df29656f29ec_12 e :=
  review_iff check_df29656f29ec_12 e
example : tests check_df29656f29ec_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第五十六条（节选）　特种设备存在严重事故隐患未及时消除，或者存在其他安全管理问题的，特种设备安全监督管理部门可以约谈有关单位主要负责人，要求其采取措施消除安全隐患。
条件授权分支核对
-/
def check_d171608ee244_56 : Rule := ⟨"特种设备存在严重事故隐患未及时消除，或者存在其他安全管理问题的", .caseFact, "特种设备安全监督管理部门", .permission, "约谈有关单位主要负责人，要求其采取措施消除安全隐患"⟩
theorem rule_d171608ee244_56 (e : Evidence) :
    favorable (review check_d171608ee244_56 e) ↔ supported check_d171608ee244_56 e :=
  review_iff check_d171608ee244_56 e
example : tests check_d171608ee244_56 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第三十五条（节选）　知识产权主管部门依当事人请求，依法对知识产权纠纷作出行政裁决，当事人对行政裁决不服的，可以依法提起诉讼。
条件授权分支核对
-/
def check_9845eba9a994_35 : Rule := ⟨"知识产权主管部门依当事人请求，依法对知识产权纠纷作出行政裁决，当事人对行政裁决不服的", .caseFact, "", .permission, "依法提起诉讼"⟩
theorem rule_9845eba9a994_35 (e : Evidence) :
    favorable (review check_9845eba9a994_35 e) ↔ supported check_9845eba9a994_35 e :=
  review_iff check_9845eba9a994_35 e
example : tests check_9845eba9a994_35 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第十二条（节选）　依法建设的管道通过集体所有的土地或者他人取得使用权的国有土地，影响土地使用的，管道企业应当按照管道建设时土地的用途，综合考虑土地使用功能受影响的程度等因素，对相关权益人给予补偿。
条件履责分支核对
-/
def check_90dd59f693af_12 : Rule := ⟨"依法建设的管道通过集体所有的土地或者他人取得使用权的国有土地，影响土地使用的", .caseFact, "管道企业", .duty, "按照管道建设时土地的用途，综合考虑土地使用功能受影响的程度等因素，对相关权益人给予补偿"⟩
theorem rule_90dd59f693af_12 (e : Evidence) :
    favorable (review check_90dd59f693af_12 e) ↔ supported check_90dd59f693af_12 e :=
  review_iff check_90dd59f693af_12 e
example : tests check_90dd59f693af_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第十三条（节选）　没有条件复垦或者复垦不符合要求的，应当缴纳土地复垦费，专项用于土地复垦。
条件履责分支核对
-/
def check_90dd59f693af_13 : Rule := ⟨"没有条件复垦或者复垦不符合要求的", .caseFact, "", .duty, "缴纳土地复垦费，专项用于土地复垦"⟩
theorem rule_90dd59f693af_13 (e : Evidence) :
    favorable (review check_90dd59f693af_13 e) ↔ supported check_90dd59f693af_13 e :=
  review_iff check_90dd59f693af_13 e
example : tests check_90dd59f693af_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第十九条（节选）　在河道内开采砂石、砂金、粘土的，应当凭河道主管部门批准的有效证件，到地质矿产主管部门办理采矿登记手续。
条件履责分支核对
-/
def check_f9fb3963a707_19 : Rule := ⟨"在河道内开采砂石、砂金、粘土的", .caseFact, "", .duty, "凭河道主管部门批准的有效证件，到地质矿产主管部门办理采矿登记手续"⟩
theorem rule_f9fb3963a707_19 (e : Evidence) :
    favorable (review check_f9fb3963a707_19 e) ↔ supported check_f9fb3963a707_19 e :=
  review_iff check_f9fb3963a707_19 e
example : tests check_f9fb3963a707_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第二十条（节选）　采矿权申请人在提出采矿权申请前，应当持已向市地质矿产主管部门备案的矿产资源勘查报告以及国家地质矿产主管部门规定的其他资料，向地质矿产主管部门申请划定矿区范围。
事前履责分支核对
-/
def check_f9fb3963a707_20 : Rule := ⟨"采矿权申请人在提出采矿权申请前", .before, "", .duty, "持已向市地质矿产主管部门备案的矿产资源勘查报告以及国家地质矿产主管部门规定的其他资料，向地质矿产主管部门申请划定矿区范围"⟩
theorem rule_f9fb3963a707_20 (e : Evidence) :
    favorable (review check_f9fb3963a707_20 e) ↔ supported check_f9fb3963a707_20 e :=
  review_iff check_f9fb3963a707_20 e
example : tests check_f9fb3963a707_20 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第四十条（节选）　信用主体认为社会信用信息的采集、归集、应用等过程中存在错误、遗漏等情形或者侵犯其商业秘密、个人隐私和其他个人信息等合法权益的，可以向公共信用管理机构、信用服务机构等提出异议申请，并提供相关证明材料。
条件授权分支核对
-/
def check_3f085cebdfae_40 : Rule := ⟨"信用主体认为社会信用信息的采集、归集、应用等过程中存在错误、遗漏等情形或者侵犯其商业秘密、个人隐私和其他个人信息等合法权益的", .caseFact, "", .permission, "向公共信用管理机构、信用服务机构等提出异议申请，并提供相关证明材料"⟩
theorem rule_3f085cebdfae_40 (e : Evidence) :
    favorable (review check_3f085cebdfae_40 e) ↔ supported check_3f085cebdfae_40 e :=
  review_iff check_3f085cebdfae_40 e
example : tests check_3f085cebdfae_40 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第二十四条（节选）　对红色资源中的旧址、遗址或者场所，以及英雄烈士纪念设施和其他纪念设施进行修缮的，应当依法报规划资源、文化和旅游等部门批准。
条件履责分支核对
-/
def check_73ae437a02ae_24 : Rule := ⟨"对红色资源中的旧址、遗址或者场所，以及英雄烈士纪念设施和其他纪念设施进行修缮的", .caseFact, "", .duty, "依法报规划资源、文化和旅游等部门批准"⟩
theorem rule_73ae437a02ae_24 (e : Evidence) :
    favorable (review check_73ae437a02ae_24 e) ↔ supported check_73ae437a02ae_24 e :=
  review_iff check_73ae437a02ae_24 e
example : tests check_73ae437a02ae_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第四十八条（节选）　在开发建设活动中涉及古树名木保护管理的，建设单位应当事先向市城市管理主管部门或者林业行政主管部门提交古树名木保护和避让方案，市城市管理主管部门或者林业行政主管部门对保护和避让方案的落实进行指导和监督。
条件履责分支核对
-/
def check_99faa2112e8c_48 : Rule := ⟨"在开发建设活动中涉及古树名木保护管理的", .caseFact, "建设单位", .duty, "事先向市城市管理主管部门或者林业行政主管部门提交古树名木保护和避让方案，市城市管理主管部门或者林业行政主管部门对保护和避让方案的落实进行指导和监督"⟩
theorem rule_99faa2112e8c_48 (e : Evidence) :
    favorable (review check_99faa2112e8c_48 e) ↔ supported check_99faa2112e8c_48 e :=
  review_iff check_99faa2112e8c_48 e
example : tests check_99faa2112e8c_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第四十三条（节选）　职业学校学生在实习岗位相对独立参与实际工作、初步具备实践岗位独立工作能力的，应当按照有关规定，并根据实习协议约定，向学生支付劳动报酬。
条件履责分支核对
-/
def check_8b2b9d4ca953_43 : Rule := ⟨"职业学校学生在实习岗位相对独立参与实际工作、初步具备实践岗位独立工作能力的", .caseFact, "", .duty, "按照有关规定，并根据实习协议约定，向学生支付劳动报酬"⟩
theorem rule_8b2b9d4ca953_43 (e : Evidence) :
    favorable (review check_8b2b9d4ca953_43 e) ↔ supported check_8b2b9d4ca953_43 e :=
  review_iff check_8b2b9d4ca953_43 e
example : tests check_8b2b9d4ca953_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第十三条（节选）　肥料产品登记，需要对肥料样品进行检验或者对肥料产品的有效性、安全性、适宜性等进行试验的，应当由具有相应资质的检验机构或者试验单位进行。
条件履责分支核对
-/
def check_f226822ee1b4_13 : Rule := ⟨"肥料产品登记，需要对肥料样品进行检验或者对肥料产品的有效性、安全性、适宜性等进行试验的", .caseFact, "", .duty, "由具有相应资质的检验机构或者试验单位进行"⟩
theorem rule_f226822ee1b4_13 (e : Evidence) :
    favorable (review check_f226822ee1b4_13 e) ↔ supported check_f226822ee1b4_13 e :=
  review_iff check_f226822ee1b4_13 e
example : tests check_f226822ee1b4_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第十七条（节选）　单位和个人从地下或者河道、水库直接取水的，必须办理取水许可证，并在取水处安装计量设施或者采用市节水主管部门规定的其他计量方法。
条件履责分支核对
-/
def check_4d01c3ceb63c_17 : Rule := ⟨"单位和个人从地下或者河道、水库直接取水的", .caseFact, "", .duty, "办理取水许可证，并在取水处安装计量设施或者采用市节水主管部门规定的其他计量方法"⟩
theorem rule_4d01c3ceb63c_17 (e : Evidence) :
    favorable (review check_4d01c3ceb63c_17 e) ↔ supported check_4d01c3ceb63c_17 e :=
  review_iff check_4d01c3ceb63c_17 e
example : tests check_4d01c3ceb63c_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第二十九条（节选）　经营定量包装商品的，应当按照国家规定的标注方法，在单件包装物的显著位置标明内装商品的净含量。
条件履责分支核对
-/
def check_7a93d9ae69e7_29 : Rule := ⟨"经营定量包装商品的", .caseFact, "", .duty, "按照国家规定的标注方法，在单件包装物的显著位置标明内装商品的净含量"⟩
theorem rule_7a93d9ae69e7_29 (e : Evidence) :
    favorable (review check_7a93d9ae69e7_29 e) ↔ supported check_7a93d9ae69e7_29 e :=
  review_iff check_7a93d9ae69e7_29 e
example : tests check_7a93d9ae69e7_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第二十七条（节选）　新建、改建、扩建城市道路的，应当设置、保留或者改善非机动车道、人行道，保障非机动车和行人安全通行。
条件履责分支核对
-/
def check_a97898b6f428_27 : Rule := ⟨"新建、改建、扩建城市道路的", .caseFact, "", .duty, "设置、保留或者改善非机动车道、人行道，保障非机动车和行人安全通行"⟩
theorem rule_a97898b6f428_27 (e : Evidence) :
    favorable (review check_a97898b6f428_27 e) ↔ supported check_a97898b6f428_27 e :=
  review_iff check_a97898b6f428_27 e
example : tests check_a97898b6f428_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第二十三条（节选）　水库和重要闸坝、泵站等防洪工程设施的管理单位，在执行调度运用计划时，必须服从有管辖权的防汛抗旱指挥机构的统一调度指挥和监督。
当时履责分支核对
-/
def check_9a1738c56eb8_23 : Rule := ⟨"水库和重要闸坝、泵站等防洪工程设施的管理单位，在执行调度运用计划时", .atEvent, "", .duty, "服从有管辖权的防汛抗旱指挥机构的统一调度指挥和监督"⟩
theorem rule_9a1738c56eb8_23 (e : Evidence) :
    favorable (review check_9a1738c56eb8_23 e) ↔ supported check_9a1738c56eb8_23 e :=
  review_iff check_9a1738c56eb8_23 e
example : tests check_9a1738c56eb8_23 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第三十七条（节选）　专门学校的未成年人的学籍保留在原学校，符合毕业条件的，原学校应当颁发毕业证书。
条件履责分支核对
-/
def check_7748fcb17c58_37 : Rule := ⟨"专门学校的未成年人的学籍保留在原学校，符合毕业条件的", .caseFact, "原学校", .duty, "颁发毕业证书"⟩
theorem rule_7748fcb17c58_37 (e : Evidence) :
    favorable (review check_7748fcb17c58_37 e) ↔ supported check_7748fcb17c58_37 e :=
  review_iff check_7748fcb17c58_37 e
example : tests check_7748fcb17c58_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第四十五条（节选）　采取校外配餐模式供餐的，应当严格遵循公开、公平、公正的原则，按照规定选择取得食品经营许可、能承担食品安全责任、社会信誉良好的校外配餐企业。
条件履责分支核对
-/
def check_19272fb95564_45 : Rule := ⟨"采取校外配餐模式供餐的", .caseFact, "", .duty, "严格遵循公开、公平、公正的原则，按照规定选择取得食品经营许可、能承担食品安全责任、社会信誉良好的校外配餐企业"⟩
theorem rule_19272fb95564_45 (e : Evidence) :
    favorable (review check_19272fb95564_45 e) ↔ supported check_19272fb95564_45 e :=
  review_iff check_19272fb95564_45 e
example : tests check_19272fb95564_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
