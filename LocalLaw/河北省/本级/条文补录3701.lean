import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第二十八条（节选）　在处理专利侵权纠纷过程中，被请求人提出无效宣告请求并被国务院专利行政部门受理的，可以请求管理专利工作的部门中止处理；
条件授权分支核对
-/
def check_d0d27f7af7c3_28 : Rule := ⟨"在处理专利侵权纠纷过程中，被请求人提出无效宣告请求并被国务院专利行政部门受理的", .caseFact, "", .permission, "请求管理专利工作的部门中止处理"⟩
theorem rule_d0d27f7af7c3_28 (e : Evidence) :
    favorable (review check_d0d27f7af7c3_28 e) ↔ supported check_d0d27f7af7c3_28 e :=
  review_iff check_d0d27f7af7c3_28 e
example : tests check_d0d27f7af7c3_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第二十六条（节选）　代表收到承办单位代表建议、批评和意见答复后，应当实事求是、客观公正地对办理工作进行评价，及时反馈省人大常委会代表工作机构。
事后履责分支核对
-/
def check_4a7ff8c618e2_26 : Rule := ⟨"代表收到承办单位代表建议、批评和意见答复后", .after, "", .duty, "实事求是、客观公正地对办理工作进行评价，及时反馈省人大常委会代表工作机构"⟩
theorem rule_4a7ff8c618e2_26 (e : Evidence) :
    favorable (review check_4a7ff8c618e2_26 e) ↔ supported check_4a7ff8c618e2_26 e :=
  review_iff check_4a7ff8c618e2_26 e
example : tests check_4a7ff8c618e2_26 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第十四条（节选）　常委会会议初审法规草案时，多数常委会组成人员认为法规草案基础较差、尚不成熟或者存在重大分歧的，应当由主任会议研究决定搁置或者暂缓审议。
条件履责分支核对
-/
def check_1d20e7b2c661_14 : Rule := ⟨"常委会会议初审法规草案时，多数常委会组成人员认为法规草案基础较差、尚不成熟或者存在重大分歧的", .caseFact, "", .duty, "由主任会议研究决定搁置或者暂缓审议"⟩
theorem rule_1d20e7b2c661_14 (e : Evidence) :
    favorable (review check_1d20e7b2c661_14 e) ↔ supported check_1d20e7b2c661_14 e :=
  review_iff check_1d20e7b2c661_14 e
example : tests check_1d20e7b2c661_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第二十条（节选）　听证会结束后，听证举办单位应当整理听证报告，印发常委会会议审议时参考。
事后履责分支核对
-/
def check_1d20e7b2c661_20 : Rule := ⟨"听证会结束后", .after, "听证举办单位", .duty, "整理听证报告，印发常委会会议审议时参考"⟩
theorem rule_1d20e7b2c661_20 (e : Evidence) :
    favorable (review check_1d20e7b2c661_20 e) ↔ supported check_1d20e7b2c661_20 e :=
  review_iff check_1d20e7b2c661_20 e
example : tests check_1d20e7b2c661_20 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第十条（节选）　经测评，满意度低的，司法机关应当整改，并向常务委员会报告整改情况。
条件履责分支核对
-/
def check_65abac0ec069_10 : Rule := ⟨"经测评，满意度低的", .caseFact, "司法机关", .duty, "整改，并向常务委员会报告整改情况"⟩
theorem rule_65abac0ec069_10 (e : Evidence) :
    favorable (review check_65abac0ec069_10 e) ↔ supported check_65abac0ec069_10 e :=
  review_iff check_65abac0ec069_10 e
example : tests check_65abac0ec069_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第十六条（节选）　省人民代表大会常务委员会审议重大事项时，认为需要提交省人民代表大会讨论、决定的，应当依法提请省人民代表大会讨论、决定。
条件履责分支核对
-/
def check_f9c78d68042c_16 : Rule := ⟨"省人民代表大会常务委员会审议重大事项时，认为需要提交省人民代表大会讨论、决定的", .caseFact, "", .duty, "依法提请省人民代表大会讨论、决定"⟩
theorem rule_f9c78d68042c_16 (e : Evidence) :
    favorable (review check_f9c78d68042c_16 e) ↔ supported check_f9c78d68042c_16 e :=
  review_iff check_f9c78d68042c_16 e
example : tests check_f9c78d68042c_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第十二条（节选）　常务委员会举行会议前，常务委员会组成人员应当围绕会议议题进行调查研究，为审议作必要的准备。
事前履责分支核对
-/
def check_f3694bfb8133_12 : Rule := ⟨"常务委员会举行会议前", .before, "常务委员会组成人员", .duty, "围绕会议议题进行调查研究，为审议作必要的准备"⟩
theorem rule_f3694bfb8133_12 (e : Evidence) :
    favorable (review check_f3694bfb8133_12 e) ↔ supported check_f3694bfb8133_12 e :=
  review_iff check_f3694bfb8133_12 e
example : tests check_f3694bfb8133_12 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第十六条（节选）　常务委员会举行会议时，应当编写会议简报，印发与会人员和有关部门。
当时履责分支核对
-/
def check_f3694bfb8133_16 : Rule := ⟨"常务委员会举行会议时", .atEvent, "", .duty, "编写会议简报，印发与会人员和有关部门"⟩
theorem rule_f3694bfb8133_16 (e : Evidence) :
    favorable (review check_f3694bfb8133_16 e) ↔ supported check_f3694bfb8133_16 e :=
  review_iff check_f3694bfb8133_16 e
example : tests check_f3694bfb8133_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第三十六条（节选）　常务委员会举行会议时，省人民政府及其有关部门、省监察委员会、省高级人民法院、省人民检察院应当按照常务委员会的要求派有关负责人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_f3694bfb8133_36 : Rule := ⟨"常务委员会举行会议时", .atEvent, "省人民政府及其有关部门、省监察委员会、省高级人民法院、省人民检察院", .duty, "按照常务委员会的要求派有关负责人到会，听取意见，回答询问"⟩
theorem rule_f3694bfb8133_36 (e : Evidence) :
    favorable (review check_f3694bfb8133_36 e) ↔ supported check_f3694bfb8133_36 e :=
  review_iff check_f3694bfb8133_36 e
example : tests check_f3694bfb8133_36 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第四十七条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的人再次投票，以得票多的当选。
当时履责分支核对
-/
def check_e331197abdc3_47 : Rule := ⟨"如遇票数相等不能确定当选人时", .atEvent, "", .duty, "就票数相等的人再次投票，以得票多的当选"⟩
theorem rule_e331197abdc3_47 (e : Evidence) :
    favorable (review check_e331197abdc3_47 e) ↔ supported check_e331197abdc3_47 e :=
  review_iff check_e331197abdc3_47 e
example : tests check_e331197abdc3_47 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第三十七条（节选）　未建立行业性、区域性职工代表大会的，可以经行业、区域内企业职工代表大会全体代表半数以上或者职工大会全体职工半数以上同意，方获通过。
条件授权分支核对
-/
def check_2e375e61cdda_37 : Rule := ⟨"未建立行业性、区域性职工代表大会的", .caseFact, "", .permission, "经行业、区域内企业职工代表大会全体代表半数以上或者职工大会全体职工半数以上同意，方获通过"⟩
theorem rule_2e375e61cdda_37 (e : Evidence) :
    favorable (review check_2e375e61cdda_37 e) ↔ supported check_2e375e61cdda_37 e :=
  review_iff check_2e375e61cdda_37 e
example : tests check_2e375e61cdda_37 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第二十六条（节选）　利用财政性资金全额资助的科技项目形成的科技成果自取得成果之日起四年内，项目承担单位、科技成果完成人和参加人无正当理由未实施转化的，项目立项部门可以在不变更科技成果权属的前提下，对科技成果采取挂牌交易、许可他人实施等形式实现科技成果转化。
条件授权分支核对
-/
def check_71bf86719977_26 : Rule := ⟨"利用财政性资金全额资助的科技项目形成的科技成果自取得成果之日起四年内，项目承担单位、科技成果完成人和参加人无正当理由未实施转化的", .caseFact, "项目立项部门", .permission, "在不变更科技成果权属的前提下，对科技成果采取挂牌交易、许可他人实施等形式实现科技成果转化"⟩
theorem rule_71bf86719977_26 (e : Evidence) :
    favorable (review check_71bf86719977_26 e) ↔ supported check_71bf86719977_26 e :=
  review_iff check_71bf86719977_26 e
example : tests check_71bf86719977_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第四十四条（节选）　科技成果完成单位与其他单位或者个人合作实施科技成果转化的，应当依法签订合同，在合同中约定科技成果权益的归属。
条件履责分支核对
-/
def check_71bf86719977_44 : Rule := ⟨"科技成果完成单位与其他单位或者个人合作实施科技成果转化的", .caseFact, "", .duty, "依法签订合同，在合同中约定科技成果权益的归属"⟩
theorem rule_71bf86719977_44 (e : Evidence) :
    favorable (review check_71bf86719977_44 e) ↔ supported check_71bf86719977_44 e :=
  review_iff check_71bf86719977_44 e
example : tests check_71bf86719977_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第五十二条（节选）　老年人因合法权益受到侵害申请法律援助的，法律援助机构应当简化审查程序，并结合本地经济社会发展水平，适度放宽老年人申请法律援助的经济困难标准和受案范围。
条件履责分支核对
-/
def check_12d8829bab6e_52 : Rule := ⟨"老年人因合法权益受到侵害申请法律援助的", .caseFact, "法律援助机构", .duty, "简化审查程序，并结合本地经济社会发展水平，适度放宽老年人申请法律援助的经济困难标准和受案范围"⟩
theorem rule_12d8829bab6e_52 (e : Evidence) :
    favorable (review check_12d8829bab6e_52 e) ↔ supported check_12d8829bab6e_52 e :=
  review_iff check_12d8829bab6e_52 e
example : tests check_12d8829bab6e_52 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第十八条（节选）　没有国家标准或者行业标准的，省人民政府标准化行政主管部门应当会同有关部门，制定农业机械维修质量和作业质量等标准。
条件履责分支核对
-/
def check_f7dd40b06231_18 : Rule := ⟨"没有国家标准或者行业标准的", .caseFact, "省人民政府标准化行政主管部门", .duty, "会同有关部门，制定农业机械维修质量和作业质量等标准"⟩
theorem rule_f7dd40b06231_18 (e : Evidence) :
    favorable (review check_f7dd40b06231_18 e) ↔ supported check_f7dd40b06231_18 e :=
  review_iff check_f7dd40b06231_18 e
example : tests check_f7dd40b06231_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第二十九条（节选）　新购置而未领取牌证的拖拉机、联合收割机等农业机械，需要临时行驶、使用的，应当申请临时牌证。
条件履责分支核对
-/
def check_f7dd40b06231_29 : Rule := ⟨"新购置而未领取牌证的拖拉机、联合收割机等农业机械，需要临时行驶、使用的", .caseFact, "", .duty, "申请临时牌证"⟩
theorem rule_f7dd40b06231_29 (e : Evidence) :
    favorable (review check_f7dd40b06231_29 e) ↔ supported check_f7dd40b06231_29 e :=
  review_iff check_f7dd40b06231_29 e
example : tests check_f7dd40b06231_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第四十三条（节选）　县级以上人民政府农业机械安全监理人员进行安全监督检查和事故处理时，应当佩戴统一标志，出示有效的行政执法证件。
当时履责分支核对
-/
def check_f7dd40b06231_43 : Rule := ⟨"县级以上人民政府农业机械安全监理人员进行安全监督检查和事故处理时", .atEvent, "", .duty, "佩戴统一标志，出示有效的行政执法证件"⟩
theorem rule_f7dd40b06231_43 (e : Evidence) :
    favorable (review check_f7dd40b06231_43 e) ↔ supported check_f7dd40b06231_43 e :=
  review_iff check_f7dd40b06231_43 e
example : tests check_f7dd40b06231_43 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第三十二条（节选）　土地承包期内，妇女结婚后，新居住地有地源的，应当按照方便生产生活的原则解决其承包地。
条件履责分支核对
-/
def check_178af47c225c_32 : Rule := ⟨"土地承包期内，妇女结婚后，新居住地有地源的", .caseFact, "", .duty, "按照方便生产生活的原则解决其承包地"⟩
theorem rule_178af47c225c_32 (e : Evidence) :
    favorable (review check_178af47c225c_32 e) ↔ supported check_178af47c225c_32 e :=
  review_iff check_178af47c225c_32 e
example : tests check_178af47c225c_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第三十九条（节选）　土地承包合同或者土地承包经营权流转合同被确认为部分无效、无效或者被撤销后，县级人民政府应当根据当事人或者利害关系人的申请，以及生效的裁决或者判决等相关材料，依法变更、收回或者注销按照该合同所颁发的土地承包经营权证或者林权证等证书。
事后履责分支核对
-/
def check_178af47c225c_39 : Rule := ⟨"土地承包合同或者土地承包经营权流转合同被确认为部分无效、无效或者被撤销后", .after, "县级人民政府", .duty, "根据当事人或者利害关系人的申请，以及生效的裁决或者判决等相关材料，依法变更、收回或者注销按照该合同所颁发的土地承包经营权证或者林权证等证书"⟩
theorem rule_178af47c225c_39 (e : Evidence) :
    favorable (review check_178af47c225c_39 e) ↔ supported check_178af47c225c_39 e :=
  review_iff check_178af47c225c_39 e
example : tests check_178af47c225c_39 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第二十四条（节选）　用人单位在支付工资时，应当向农民工提供个人工资清单，书面记录支付劳动者工资的数额、项目、时间和领取工资者的签字，并至少保存两年备查。
当时履责分支核对
-/
def check_452f45bcf5e9_24 : Rule := ⟨"用人单位在支付工资时", .atEvent, "", .duty, "向农民工提供个人工资清单，书面记录支付劳动者工资的数额、项目、时间和领取工资者的签字，并至少保存两年备查"⟩
theorem rule_452f45bcf5e9_24 (e : Evidence) :
    favorable (review check_452f45bcf5e9_24 e) ↔ supported check_452f45bcf5e9_24 e :=
  review_iff check_452f45bcf5e9_24 e
example : tests check_452f45bcf5e9_24 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第五十六条（节选）　用人单位将工资支付给不具备用工主体资格的组织或者个人，致使拖欠农民工工资的，应当承担连带清偿责任。
条件履责分支核对
-/
def check_452f45bcf5e9_56 : Rule := ⟨"用人单位将工资支付给不具备用工主体资格的组织或者个人，致使拖欠农民工工资的", .caseFact, "", .duty, "承担连带清偿责任"⟩
theorem rule_452f45bcf5e9_56 (e : Evidence) :
    favorable (review check_452f45bcf5e9_56 e) ↔ supported check_452f45bcf5e9_56 e :=
  review_iff check_452f45bcf5e9_56 e
example : tests check_452f45bcf5e9_56 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第二十二条（节选）　县级以上各级人民代表大会常务委员会发现规范性文件存在涉及其他备案审查机关工作职责范围的共性问题的，可以与其他备案审查机关开展联合调研或者联合审查，共同研究提出审查意见和建议。
条件授权分支核对
-/
def check_947ea75fd192_22 : Rule := ⟨"县级以上各级人民代表大会常务委员会发现规范性文件存在涉及其他备案审查机关工作职责范围的共性问题的", .caseFact, "", .permission, "与其他备案审查机关开展联合调研或者联合审查，共同研究提出审查意见和建议"⟩
theorem rule_947ea75fd192_22 (e : Evidence) :
    favorable (review check_947ea75fd192_22 e) ↔ supported check_947ea75fd192_22 e :=
  review_iff check_947ea75fd192_22 e
example : tests check_947ea75fd192_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第十四条（节选）　被注销商品条码的单位和个人，需要重新使用商品条码的，应当重新办理商品条码注册手续。
条件履责分支核对
-/
def check_a64179e8574b_14 : Rule := ⟨"被注销商品条码的单位和个人，需要重新使用商品条码的", .caseFact, "", .duty, "重新办理商品条码注册手续"⟩
theorem rule_a64179e8574b_14 (e : Evidence) :
    favorable (review check_a64179e8574b_14 e) ↔ supported check_a64179e8574b_14 e :=
  review_iff check_a64179e8574b_14 e
example : tests check_a64179e8574b_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第二十一条（节选）　省人大常委会各工作部门在开展调查研究时，应当联系在当地的省人大代表，直接听取代表地本部门工作的意见。
当时履责分支核对
-/
def check_595d2e57a812_21 : Rule := ⟨"省人大常委会各工作部门在开展调查研究时", .atEvent, "", .duty, "联系在当地的省人大代表，直接听取代表地本部门工作的意见"⟩
theorem rule_595d2e57a812_21 (e : Evidence) :
    favorable (review check_595d2e57a812_21 e) ↔ supported check_595d2e57a812_21 e :=
  review_iff check_595d2e57a812_21 e
example : tests check_595d2e57a812_21 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第三十九条（节选）　风险管控、修复施工期间，应当设立公告牌，公开主要污染物、污染程度、施工时间、风险管控的措施和目标、修复的措施和目标等。
期间履责分支核对
-/
def check_81c1a6dd6b79_39 : Rule := ⟨"风险管控、修复施工期间", .during, "", .duty, "设立公告牌，公开主要污染物、污染程度、施工时间、风险管控的措施和目标、修复的措施和目标等"⟩
theorem rule_81c1a6dd6b79_39 (e : Evidence) :
    favorable (review check_81c1a6dd6b79_39 e) ↔ supported check_81c1a6dd6b79_39 e :=
  review_iff check_81c1a6dd6b79_39 e
example : tests check_81c1a6dd6b79_39 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第五十条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果的报告前，常务委员会工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_acb76ce5812d_50 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_acb76ce5812d_50 (e : Evidence) :
    favorable (review check_acb76ce5812d_50 e) ↔ supported check_acb76ce5812d_50 e :=
  review_iff check_acb76ce5812d_50 e
example : tests check_acb76ce5812d_50 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第十七条（节选）　地方铁路建设需要使用国有荒山、荒地或者需要在国有荒山、荒地、河滩、滩涂上挖砂、采石、取土的，依照有关法律、行政法规的规定办理申请和批准手续后，任何单位和个人不得阻挠或者非法收取费用。
事后禁令分支核对
-/
def check_7f664a7cd69b_17 : Rule := ⟨"地方铁路建设需要使用国有荒山、荒地或者需要在国有荒山、荒地、河滩、滩涂上挖砂、采石、取土的，依照有关法律、行政法规的规定办理申请和批准手续后", .after, "任何单位和个人", .ban, "阻挠或者非法收取费用"⟩
theorem rule_7f664a7cd69b_17 (e : Evidence) :
    favorable (review check_7f664a7cd69b_17 e) ↔ supported check_7f664a7cd69b_17 e :=
  review_iff check_7f664a7cd69b_17 e
example : tests check_7f664a7cd69b_17 =
    [.pending, .pending, .forbiddenAct, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第五十条（节选）　在规划条件有效期内，国有土地使用权划拨、出让前，控制性详细规划经依法修改的，城市、县人民政府城乡规划主管部门应当重新确定规划条件，及时向本级人民政府土地主管部门通报。
条件履责分支核对
-/
def check_0713ee63705a_50 : Rule := ⟨"在规划条件有效期内，国有土地使用权划拨、出让前，控制性详细规划经依法修改的", .caseFact, "城市、县人民政府城乡规划主管部门", .duty, "重新确定规划条件，及时向本级人民政府土地主管部门通报"⟩
theorem rule_0713ee63705a_50 (e : Evidence) :
    favorable (review check_0713ee63705a_50 e) ↔ supported check_0713ee63705a_50 e :=
  review_iff check_0713ee63705a_50 e
example : tests check_0713ee63705a_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第五十九条（节选）　在城市、镇规划区内因建设工程施工、堆料等需要临时使用土地的，应当先经城市或者县人民政府城乡规划主管部门同意，报本级人民政府土地主管部门审批。
条件履责分支核对
-/
def check_0713ee63705a_59 : Rule := ⟨"在城市、镇规划区内因建设工程施工、堆料等需要临时使用土地的", .caseFact, "", .duty, "先经城市或者县人民政府城乡规划主管部门同意，报本级人民政府土地主管部门审批"⟩
theorem rule_0713ee63705a_59 (e : Evidence) :
    favorable (review check_0713ee63705a_59 e) ↔ supported check_0713ee63705a_59 e :=
  review_iff check_0713ee63705a_59 e
example : tests check_0713ee63705a_59 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第六十六条（节选）　城市总体规划、镇总体规划已经依据法定程序修改或者因实施涉及公共利益的工程建设需要的，有关组织编制机关应当组织修改专项规划，并依照本条例规定的审批程序报批。
条件履责分支核对
-/
def check_0713ee63705a_66 : Rule := ⟨"城市总体规划、镇总体规划已经依据法定程序修改或者因实施涉及公共利益的工程建设需要的", .caseFact, "有关组织编制机关", .duty, "组织修改专项规划，并依照本条例规定的审批程序报批"⟩
theorem rule_0713ee63705a_66 (e : Evidence) :
    favorable (review check_0713ee63705a_66 e) ↔ supported check_0713ee63705a_66 e :=
  review_iff check_0713ee63705a_66 e
example : tests check_0713ee63705a_66 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第十五条（节选）　城市地下管线工程覆土前，建设单位应当委托具有相应资质的测绘单位进行竣工测量，形成准确的竣工测量数据文件和工程测量图等资料，并向所在地人民政府城乡规划主管部门申请规划核实。
事前履责分支核对
-/
def check_18369956bb4f_15 : Rule := ⟨"城市地下管线工程覆土前", .before, "建设单位", .duty, "委托具有相应资质的测绘单位进行竣工测量，形成准确的竣工测量数据文件和工程测量图等资料，并向所在地人民政府城乡规划主管部门申请规划核实"⟩
theorem rule_18369956bb4f_15 (e : Evidence) :
    favorable (review check_18369956bb4f_15 e) ↔ supported check_18369956bb4f_15 e :=
  review_iff check_18369956bb4f_15 e
example : tests check_18369956bb4f_15 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第二十条（节选）　新建、改建、扩建城市道路，已规划的城市地下管线需要横穿道路但不具备建设条件的，所在地人民政府城乡规划主管部门应当通知城市地下管线权属单位按照规划要求为地下管线预埋横穿道路的管道。
条件履责分支核对
-/
def check_18369956bb4f_20 : Rule := ⟨"新建、改建、扩建城市道路，已规划的城市地下管线需要横穿道路但不具备建设条件的", .caseFact, "所在地人民政府城乡规划主管部门", .duty, "通知城市地下管线权属单位按照规划要求为地下管线预埋横穿道路的管道"⟩
theorem rule_18369956bb4f_20 (e : Evidence) :
    favorable (review check_18369956bb4f_20 e) ↔ supported check_18369956bb4f_20 e :=
  review_iff check_18369956bb4f_20 e
example : tests check_18369956bb4f_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第二十四条（节选）　因排放污染物致使基本农田遭受污染损害的，造成污染的单位或者个人应当排除危害，限期治理，并对受损害的单位或者个人依法赔偿损失。
条件履责分支核对
-/
def check_701435618c7e_24 : Rule := ⟨"因排放污染物致使基本农田遭受污染损害的", .caseFact, "造成污染的单位或者个人", .duty, "排除危害，限期治理，并对受损害的单位或者个人依法赔偿损失"⟩
theorem rule_701435618c7e_24 (e : Evidence) :
    favorable (review check_701435618c7e_24 e) ↔ supported check_701435618c7e_24 e :=
  review_iff check_701435618c7e_24 e
example : tests check_701435618c7e_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第二十六条（节选）　承包经营基本农田的单位或者个人连续二年弃耕抛荒的，原发包单位应当终止承包合同，收回发包的基本农田。
条件履责分支核对
-/
def check_701435618c7e_26 : Rule := ⟨"承包经营基本农田的单位或者个人连续二年弃耕抛荒的", .caseFact, "原发包单位", .duty, "终止承包合同，收回发包的基本农田"⟩
theorem rule_701435618c7e_26 (e : Evidence) :
    favorable (review check_701435618c7e_26 e) ↔ supported check_701435618c7e_26 e :=
  review_iff check_701435618c7e_26 e
example : tests check_701435618c7e_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第四十一条（节选）　人民检察院办理案件过程中，符合法定条件的，可以建议当事人通过采取和解或者向调解组织提出调解申请的方式化解纠纷。
条件授权分支核对
-/
def check_e8c1c5396bf2_41 : Rule := ⟨"人民检察院办理案件过程中，符合法定条件的", .caseFact, "", .permission, "建议当事人通过采取和解或者向调解组织提出调解申请的方式化解纠纷"⟩
theorem rule_e8c1c5396bf2_41 (e : Evidence) :
    favorable (review check_e8c1c5396bf2_41 e) ↔ supported check_e8c1c5396bf2_41 e :=
  review_iff check_e8c1c5396bf2_41 e
example : tests check_e8c1c5396bf2_41 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第六十七条（节选）　调解组织或者调解员在调解过程中，发现当事人存在恶意串通，损害公共利益或者第三人合法权益的，应当终止调解，并如实记载调解终止理由。
条件履责分支核对
-/
def check_e8c1c5396bf2_67 : Rule := ⟨"调解组织或者调解员在调解过程中，发现当事人存在恶意串通，损害公共利益或者第三人合法权益的", .caseFact, "", .duty, "终止调解，并如实记载调解终止理由"⟩
theorem rule_e8c1c5396bf2_67 (e : Evidence) :
    favorable (review check_e8c1c5396bf2_67 e) ↔ supported check_e8c1c5396bf2_67 e :=
  review_iff check_e8c1c5396bf2_67 e
example : tests check_e8c1c5396bf2_67 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第四十条（节选）　采用人工方式清扫的，应当符合作业规范，减少扬尘。
条件履责分支核对
-/
def check_72943cdb3206_40 : Rule := ⟨"采用人工方式清扫的", .caseFact, "", .duty, "符合作业规范，减少扬尘"⟩
theorem rule_72943cdb3206_40 (e : Evidence) :
    favorable (review check_72943cdb3206_40 e) ↔ supported check_72943cdb3206_40 e :=
  review_iff check_72943cdb3206_40 e
example : tests check_72943cdb3206_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第三十四条（节选）　见义勇为行为人因实施见义勇为行为遭受人身伤害或者财产损失，申请法律援助的，法律援助机构应当依法予以相应援助。
条件履责分支核对
-/
def check_98777e5c8912_34 : Rule := ⟨"见义勇为行为人因实施见义勇为行为遭受人身伤害或者财产损失，申请法律援助的", .caseFact, "法律援助机构", .duty, "依法予以相应援助"⟩
theorem rule_98777e5c8912_34 (e : Evidence) :
    favorable (review check_98777e5c8912_34 e) ↔ supported check_98777e5c8912_34 e :=
  review_iff check_98777e5c8912_34 e
example : tests check_98777e5c8912_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第十一条（节选）　代表在出席本级人民代表大会会议前，应当通过多种方式听取人民群众的意见和要求，根据安排认真研读拟提请会议审议的议案和报告，为会议期间执行代表职务做好准备。
事前履责分支核对
-/
def check_ba99343dfed8_11 : Rule := ⟨"代表在出席本级人民代表大会会议前", .before, "", .duty, "通过多种方式听取人民群众的意见和要求，根据安排认真研读拟提请会议审议的议案和报告，为会议期间执行代表职务做好准备"⟩
theorem rule_ba99343dfed8_11 (e : Evidence) :
    favorable (review check_ba99343dfed8_11 e) ↔ supported check_ba99343dfed8_11 e :=
  review_iff check_ba99343dfed8_11 e
example : tests check_ba99343dfed8_11 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第二十八条（节选）　代表参加视察、专题调研活动时，可以向有关单位提出建议、批评和意见，但不直接处理问题。
当时授权分支核对
-/
def check_ba99343dfed8_28 : Rule := ⟨"代表参加视察、专题调研活动时", .atEvent, "", .permission, "向有关单位提出建议、批评和意见，但不直接处理问题"⟩
theorem rule_ba99343dfed8_28 (e : Evidence) :
    favorable (review check_ba99343dfed8_28 e) ↔ supported check_ba99343dfed8_28 e :=
  review_iff check_ba99343dfed8_28 e
example : tests check_ba99343dfed8_28 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第十四条（节选）　常务委员会审议专项工作报告后，常务委员会工作机构应当按照专题及时整理，形成《常务委员会组成人员审议意见》，交由本级人民政府、人民法院、人民检察院研究处理。
事后履责分支核对
-/
def check_8d5e0ad5b425_14 : Rule := ⟨"常务委员会审议专项工作报告后", .after, "常务委员会工作机构", .duty, "按照专题及时整理，形成《常务委员会组成人员审议意见》，交由本级人民政府、人民法院、人民检察院研究处理"⟩
theorem rule_8d5e0ad5b425_14 (e : Evidence) :
    favorable (review check_8d5e0ad5b425_14 e) ↔ supported check_8d5e0ad5b425_14 e :=
  review_iff check_8d5e0ad5b425_14 e
example : tests check_8d5e0ad5b425_14 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第二十三条（节选）　决算草案未获得常务委员会批准的，人民政府应当重新编制决算草案，再次提请常务委员会审查和批准。
条件履责分支核对
-/
def check_8d5e0ad5b425_23 : Rule := ⟨"决算草案未获得常务委员会批准的", .caseFact, "人民政府", .duty, "重新编制决算草案，再次提请常务委员会审查和批准"⟩
theorem rule_8d5e0ad5b425_23 (e : Evidence) :
    favorable (review check_8d5e0ad5b425_23 e) ↔ supported check_8d5e0ad5b425_23 e :=
  review_iff check_8d5e0ad5b425_23 e
example : tests check_8d5e0ad5b425_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第三十条（节选）　遇有严重自然灾害、事故灾难、公共卫生事件及其他造成或者可能造成严重社会危害，需要采取应急处置措施予以应对的突发事件，因预备费不足需要增加财政支出时，可以先由人民政府决定执行，并向主任会议通报，然后报常务委员会备案。
当时授权分支核对
-/
def check_8d5e0ad5b425_30 : Rule := ⟨"遇有严重自然灾害、事故灾难、公共卫生事件及其他造成或者可能造成严重社会危害，需要采取应急处置措施予以应对的突发事件，因预备费不足需要增加财政支出时", .atEvent, "", .permission, "先由人民政府决定执行，并向主任会议通报，然后报常务委员会备案"⟩
theorem rule_8d5e0ad5b425_30 (e : Evidence) :
    favorable (review check_8d5e0ad5b425_30 e) ↔ supported check_8d5e0ad5b425_30 e :=
  review_iff check_8d5e0ad5b425_30 e
example : tests check_8d5e0ad5b425_30 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第四十八条（节选）　常务委员会举行会议时，人民政府及其有关部门、人民法院和人民检察院应当按照常务委员会的要求派有关负责人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_8d5e0ad5b425_48 : Rule := ⟨"常务委员会举行会议时", .atEvent, "人民政府及其有关部门、人民法院和人民检察院", .duty, "按照常务委员会的要求派有关负责人到会，听取意见，回答询问"⟩
theorem rule_8d5e0ad5b425_48 (e : Evidence) :
    favorable (review check_8d5e0ad5b425_48 e) ↔ supported check_8d5e0ad5b425_48 e :=
  review_iff check_8d5e0ad5b425_48 e
example : tests check_8d5e0ad5b425_48 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第十九条（节选）　专职从事居民委员会工作十年以上的人员离开工作岗位后，无经济来源或者虽然有经济来源而不能保证正常生活需要的，应当给予适当补贴。
条件履责分支核对
-/
def check_a2f8cfbacd3c_19 : Rule := ⟨"专职从事居民委员会工作十年以上的人员离开工作岗位后，无经济来源或者虽然有经济来源而不能保证正常生活需要的", .caseFact, "", .duty, "给予适当补贴"⟩
theorem rule_a2f8cfbacd3c_19 (e : Evidence) :
    favorable (review check_a2f8cfbacd3c_19 e) ↔ supported check_a2f8cfbacd3c_19 e :=
  review_iff check_a2f8cfbacd3c_19 e
example : tests check_a2f8cfbacd3c_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第八条（节选）　县级以上人民政府安排政府投资和确定重大建设项目时，应当重视和发挥政府投资及重大建设项目带动和扩大就业方面的作用，增加就业岗位。
当时履责分支核对
-/
def check_72cbf271705b_8 : Rule := ⟨"县级以上人民政府安排政府投资和确定重大建设项目时", .atEvent, "", .duty, "重视和发挥政府投资及重大建设项目带动和扩大就业方面的作用，增加就业岗位"⟩
theorem rule_72cbf271705b_8 (e : Evidence) :
    favorable (review check_72cbf271705b_8 e) ↔ supported check_72cbf271705b_8 e :=
  review_iff check_72cbf271705b_8 e
example : tests check_72cbf271705b_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第十条（节选）　归侨、侨眷的境外亲友向境内捐赠财产的，县级以上人民政府侨务部门可以协助办理有关入境手续，为捐赠人实施捐赠项目提供帮助，并依法对捐赠财产的使用与管理进行监督。
条件授权分支核对
-/
def check_5f2a07c0d2c5_10 : Rule := ⟨"归侨、侨眷的境外亲友向境内捐赠财产的", .caseFact, "县级以上人民政府侨务部门", .permission, "协助办理有关入境手续，为捐赠人实施捐赠项目提供帮助，并依法对捐赠财产的使用与管理进行监督"⟩
theorem rule_5f2a07c0d2c5_10 (e : Evidence) :
    favorable (review check_5f2a07c0d2c5_10 e) ↔ supported check_5f2a07c0d2c5_10 e :=
  review_iff check_5f2a07c0d2c5_10 e
example : tests check_5f2a07c0d2c5_10 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第十一条（节选）　华侨子女在本省接受义务教育、非义务教育的，应当视同就读地居民的子女，按国家和本省有关规定就学。
条件履责分支核对
-/
def check_5f2a07c0d2c5_11 : Rule := ⟨"华侨子女在本省接受义务教育、非义务教育的", .caseFact, "", .duty, "视同就读地居民的子女，按国家和本省有关规定就学"⟩
theorem rule_5f2a07c0d2c5_11 (e : Evidence) :
    favorable (review check_5f2a07c0d2c5_11 e) ↔ supported check_5f2a07c0d2c5_11 e :=
  review_iff check_5f2a07c0d2c5_11 e
example : tests check_5f2a07c0d2c5_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第二十三条（节选）　在城市公共供水管网覆盖范围内，公共供水管网能够满足用水需要的，不得开凿新井取用地下水。
条件禁令分支核对
-/
def check_68cbbe0d7045_23 : Rule := ⟨"在城市公共供水管网覆盖范围内，公共供水管网能够满足用水需要的", .caseFact, "", .ban, "开凿新井取用地下水"⟩
theorem rule_68cbbe0d7045_23 (e : Evidence) :
    favorable (review check_68cbbe0d7045_23 e) ↔ supported check_68cbbe0d7045_23 e :=
  review_iff check_68cbbe0d7045_23 e
example : tests check_68cbbe0d7045_23 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第二十七条（节选）　因进行工程建设确需移动或者占用水文设施的，建设单位应当征得省水文机构同意，并负责恢复水文设施的原有功能，承担相应费用。
条件履责分支核对
-/
def check_b1dc87ef592f_27 : Rule := ⟨"因进行工程建设确需移动或者占用水文设施的", .caseFact, "建设单位", .duty, "征得省水文机构同意，并负责恢复水文设施的原有功能，承担相应费用"⟩
theorem rule_b1dc87ef592f_27 (e : Evidence) :
    favorable (review check_b1dc87ef592f_27 e) ↔ supported check_b1dc87ef592f_27 e :=
  review_iff check_b1dc87ef592f_27 e
example : tests check_b1dc87ef592f_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第三十四条（节选）　当主要河道的水情接近防洪保证水位或者安全流量，大型和重要中型水库、淀泊的水位接近设计洪水位，或者主要防洪工程设施发生重大险情时，有关设区市、县（市、区）防汛指挥机构可以宣布进入紧急防汛期，并向省防汛指挥机构报告。
当时授权分支核对
-/
def check_b1dc87ef592f_34 : Rule := ⟨"当主要河道的水情接近防洪保证水位或者安全流量，大型和重要中型水库、淀泊的水位接近设计洪水位，或者主要防洪工程设施发生重大险情时", .atEvent, "有关设区市、县（市、区）防汛指挥机构", .permission, "宣布进入紧急防汛期，并向省防汛指挥机构报告"⟩
theorem rule_b1dc87ef592f_34 (e : Evidence) :
    favorable (review check_b1dc87ef592f_34 e) ↔ supported check_b1dc87ef592f_34 e :=
  review_iff check_b1dc87ef592f_34 e
example : tests check_b1dc87ef592f_34 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第五十二条（节选）　建设行政主管部门依照本条例规定作出行政行为，依法需要听证的，应当组织听证。
条件履责分支核对
-/
def check_71241f330ea1_52 : Rule := ⟨"建设行政主管部门依照本条例规定作出行政行为，依法需要听证的", .caseFact, "", .duty, "组织听证"⟩
theorem rule_71241f330ea1_52 (e : Evidence) :
    favorable (review check_71241f330ea1_52 e) ↔ supported check_71241f330ea1_52 e :=
  review_iff check_71241f330ea1_52 e
example : tests check_71241f330ea1_52 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第六十五条（节选）　当事人对行政机关依照本条例作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼；
条件授权分支核对
-/
def check_71241f330ea1_65 : Rule := ⟨"当事人对行政机关依照本条例作出的具体行政行为不服的", .caseFact, "", .permission, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_71241f330ea1_65 (e : Evidence) :
    favorable (review check_71241f330ea1_65 e) ↔ supported check_71241f330ea1_65 e :=
  review_iff check_71241f330ea1_65 e
example : tests check_71241f330ea1_65 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第十三条（节选）　各级人民政府、人民法院、人民检察院接到申诉或者控告以后，必须依法调查处理。
事后履责分支核对
-/
def check_3a2385d78f22_13 : Rule := ⟨"各级人民政府、人民法院、人民检察院接到申诉或者控告以后", .after, "", .duty, "依法调查处理"⟩
theorem rule_3a2385d78f22_13 (e : Evidence) :
    favorable (review check_3a2385d78f22_13 e) ↔ supported check_3a2385d78f22_13 e :=
  review_iff check_3a2385d78f22_13 e
example : tests check_3a2385d78f22_13 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第二十五条（节选）　在用机动车经维修或者采用污染控制技术后，大气污染物排放仍不符合国家在用机动车排放标准的，应当强制报废。
条件履责分支核对
-/
def check_a72f1bb9e6b2_25 : Rule := ⟨"在用机动车经维修或者采用污染控制技术后，大气污染物排放仍不符合国家在用机动车排放标准的", .caseFact, "", .duty, "强制报废"⟩
theorem rule_a72f1bb9e6b2_25 (e : Evidence) :
    favorable (review check_a72f1bb9e6b2_25 e) ↔ supported check_a72f1bb9e6b2_25 e :=
  review_iff check_a72f1bb9e6b2_25 e
example : tests check_a72f1bb9e6b2_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第三十条（节选）　如果票数相同不能确定当选人时，应当就票数相同的候选人再次投票，以得票多的当选。
当时履责分支核对
-/
def check_861609c9625e_30 : Rule := ⟨"如果票数相同不能确定当选人时", .atEvent, "", .duty, "就票数相同的候选人再次投票，以得票多的当选"⟩
theorem rule_861609c9625e_30 (e : Evidence) :
    favorable (review check_861609c9625e_30 e) ↔ supported check_861609c9625e_30 e :=
  review_iff check_861609c9625e_30 e
example : tests check_861609c9625e_30 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第三十三条（节选）　属于国家所有的档案和本条例第三十一条所列档案及其复制件需出境的，有关档案馆、机关、团体、企业事业单位和其他组织以及个人应当按照管理权限，报国家档案主管部门或者省级档案主管部门审查批准。
条件履责分支核对
-/
def check_eba6ccc7c2d7_33 : Rule := ⟨"属于国家所有的档案和本条例第三十一条所列档案及其复制件需出境的", .caseFact, "有关档案馆、机关、团体、企业事业单位和其他组织以及个人", .duty, "按照管理权限，报国家档案主管部门或者省级档案主管部门审查批准"⟩
theorem rule_eba6ccc7c2d7_33 (e : Evidence) :
    favorable (review check_eba6ccc7c2d7_33 e) ↔ supported check_eba6ccc7c2d7_33 e :=
  review_iff check_eba6ccc7c2d7_33 e
example : tests check_eba6ccc7c2d7_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第四十条（节选）　建设单位进行民用建筑设计时，对不具备集中供热条件适宜采用浅层地能的，应当优先采用浅层地能供热、制冷技术。
条件履责分支核对
-/
def check_b8f215997880_40 : Rule := ⟨"建设单位进行民用建筑设计时，对不具备集中供热条件适宜采用浅层地能的", .caseFact, "", .duty, "优先采用浅层地能供热、制冷技术"⟩
theorem rule_b8f215997880_40 (e : Evidence) :
    favorable (review check_b8f215997880_40 e) ↔ supported check_b8f215997880_40 e :=
  review_iff check_b8f215997880_40 e
example : tests check_b8f215997880_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第三十条（节选）　公民、法人和其他组织使用开放的气象数据的，应当注明气象数据身份标识，并在相应协议或者合同约定的范围内利用气象数据。
条件履责分支核对
-/
def check_e597296f2b7a_30 : Rule := ⟨"公民、法人和其他组织使用开放的气象数据的", .caseFact, "", .duty, "注明气象数据身份标识，并在相应协议或者合同约定的范围内利用气象数据"⟩
theorem rule_e597296f2b7a_30 (e : Evidence) :
    favorable (review check_e597296f2b7a_30 e) ↔ supported check_e597296f2b7a_30 e :=
  review_iff check_e597296f2b7a_30 e
example : tests check_e597296f2b7a_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第四十九条（节选）　县级以上人民政府每年在向本级人民代表大会或者其常务委员会报告环境质量状况和环境保护目标完成情况时，应当报告水污染防治限期达标规划执行情况，依法接受监督，并向社会公开。
当时履责分支核对
-/
def check_2fc163dd2369_49 : Rule := ⟨"县级以上人民政府每年在向本级人民代表大会或者其常务委员会报告环境质量状况和环境保护目标完成情况时", .atEvent, "", .duty, "报告水污染防治限期达标规划执行情况，依法接受监督，并向社会公开"⟩
theorem rule_2fc163dd2369_49 (e : Evidence) :
    favorable (review check_2fc163dd2369_49 e) ↔ supported check_2fc163dd2369_49 e :=
  review_iff check_2fc163dd2369_49 e
example : tests check_2fc163dd2369_49 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第三十条（节选）　永定河生态补水期间，有关县级以上人民政府应当做好行政区域内河道保水护水工作，提高生态补水输水效率。
期间履责分支核对
-/
def check_6f3c9167d9fc_30 : Rule := ⟨"永定河生态补水期间", .during, "有关县级以上人民政府", .duty, "做好行政区域内河道保水护水工作，提高生态补水输水效率"⟩
theorem rule_6f3c9167d9fc_30 (e : Evidence) :
    favorable (review check_6f3c9167d9fc_30 e) ↔ supported check_6f3c9167d9fc_30 e :=
  review_iff check_6f3c9167d9fc_30 e
example : tests check_6f3c9167d9fc_30 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第五十条（节选）　本省制定永定河保护的地方性法规、政府规章、重大政策以及编制相关规划时，应当加强与永定河流域上下游有关地区的沟通与协作，推动机制制度、监管措施等内容相协调。
当时履责分支核对
-/
def check_6f3c9167d9fc_50 : Rule := ⟨"本省制定永定河保护的地方性法规、政府规章、重大政策以及编制相关规划时", .atEvent, "", .duty, "加强与永定河流域上下游有关地区的沟通与协作，推动机制制度、监管措施等内容相协调"⟩
theorem rule_6f3c9167d9fc_50 (e : Evidence) :
    favorable (review check_6f3c9167d9fc_50 e) ↔ supported check_6f3c9167d9fc_50 e :=
  review_iff check_6f3c9167d9fc_50 e
example : tests check_6f3c9167d9fc_50 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第五十二条（节选）　出现严重干旱，重要控制断面流量持续低于预警流量等情形，可能造成供水危机、永定河干流断流时，省水行政主管部门应当配合海河流域管理机构实施应急调度。
当时履责分支核对
-/
def check_6f3c9167d9fc_52 : Rule := ⟨"出现严重干旱，重要控制断面流量持续低于预警流量等情形，可能造成供水危机、永定河干流断流时", .atEvent, "省水行政主管部门", .duty, "配合海河流域管理机构实施应急调度"⟩
theorem rule_6f3c9167d9fc_52 (e : Evidence) :
    favorable (review check_6f3c9167d9fc_52 e) ↔ supported check_6f3c9167d9fc_52 e :=
  review_iff check_6f3c9167d9fc_52 e
example : tests check_6f3c9167d9fc_52 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第二十四条（节选）　没有法定代理人的，可以由申请人所在地的村民委员会、居民委员会、民政部门或者法律、法规规定的单位或者人员代为申请。
条件授权分支核对
-/
def check_78fa0e06bc4f_24 : Rule := ⟨"没有法定代理人的", .caseFact, "", .permission, "由申请人所在地的村民委员会、居民委员会、民政部门或者法律、法规规定的单位或者人员代为申请"⟩
theorem rule_78fa0e06bc4f_24 (e : Evidence) :
    favorable (review check_78fa0e06bc4f_24 e) ↔ supported check_78fa0e06bc4f_24 e :=
  review_iff check_78fa0e06bc4f_24 e
example : tests check_78fa0e06bc4f_24 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第二十八条（节选）　申请事项在本地区有重大影响，或者本地区确有困难无法受理的，可以由省或者设区的市法律援助机构受理。
条件授权分支核对
-/
def check_78fa0e06bc4f_28 : Rule := ⟨"申请事项在本地区有重大影响，或者本地区确有困难无法受理的", .caseFact, "", .permission, "由省或者设区的市法律援助机构受理"⟩
theorem rule_78fa0e06bc4f_28 (e : Evidence) :
    favorable (review check_78fa0e06bc4f_28 e) ↔ supported check_78fa0e06bc4f_28 e :=
  review_iff check_78fa0e06bc4f_28 e
example : tests check_78fa0e06bc4f_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第二十一条（节选）　对经营性项目用海，同一宗海域有两个以上的单位或者个人申请海域使用权的，应当依法采用招标、拍卖出让的方式出让海域使用权。
条件履责分支核对
-/
def check_67c069c82dd8_21 : Rule := ⟨"对经营性项目用海，同一宗海域有两个以上的单位或者个人申请海域使用权的", .caseFact, "", .duty, "依法采用招标、拍卖出让的方式出让海域使用权"⟩
theorem rule_67c069c82dd8_21 (e : Evidence) :
    favorable (review check_67c069c82dd8_21 e) ↔ supported check_67c069c82dd8_21 e :=
  review_iff check_67c069c82dd8_21 e
example : tests check_67c069c82dd8_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第二十二条（节选）　经营者更换后，应当在原购货发票上注明更换日期并签章，提供新的三包凭证，商品三包有效期重新计算。
事后履责分支核对
-/
def check_e832468b6ebf_22 : Rule := ⟨"经营者更换后", .after, "", .duty, "在原购货发票上注明更换日期并签章，提供新的三包凭证，商品三包有效期重新计算"⟩
theorem rule_e832468b6ebf_22 (e : Evidence) :
    favorable (review check_e832468b6ebf_22 e) ↔ supported check_e832468b6ebf_22 e :=
  review_iff check_e832468b6ebf_22 e
example : tests check_e832468b6ebf_22 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第三十一条（节选）　原价格认定或者复核程序符合规定，原价格认定结论或者复核决定适用依据正确、选用方法适当、采用参数合理并且测算准确的，价格主管部门应当维持原价格认定结论或者复核决定。
条件履责分支核对
-/
def check_a2ba1dbb9968_31 : Rule := ⟨"原价格认定或者复核程序符合规定，原价格认定结论或者复核决定适用依据正确、选用方法适当、采用参数合理并且测算准确的", .caseFact, "价格主管部门", .duty, "维持原价格认定结论或者复核决定"⟩
theorem rule_a2ba1dbb9968_31 (e : Evidence) :
    favorable (review check_a2ba1dbb9968_31 e) ↔ supported check_a2ba1dbb9968_31 e :=
  review_iff check_a2ba1dbb9968_31 e
example : tests check_a2ba1dbb9968_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第十条（节选）　生产经营清真食品的单位和个人停业或者易业前，应当到原核发部门办理清真食品准营证注销手续，交回清真标识牌。
事前履责分支核对
-/
def check_68f1d18be020_10 : Rule := ⟨"生产经营清真食品的单位和个人停业或者易业前", .before, "", .duty, "到原核发部门办理清真食品准营证注销手续，交回清真标识牌"⟩
theorem rule_68f1d18be020_10 (e : Evidence) :
    favorable (review check_68f1d18be020_10 e) ↔ supported check_68f1d18be020_10 e :=
  review_iff check_68f1d18be020_10 e
example : tests check_68f1d18be020_10 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第五十一条（节选）　防避台风、风暴潮期间，风力超过渔业港口抗风等级或者港内船舶数量超过渔业港口容纳能力，危及港内船舶、人员安全的，港口所在地县级人民政府渔业行政主管部门应当立即采取措施疏港。
条件履责分支核对
-/
def check_aadfa7586b43_51 : Rule := ⟨"防避台风、风暴潮期间，风力超过渔业港口抗风等级或者港内船舶数量超过渔业港口容纳能力，危及港内船舶、人员安全的", .caseFact, "港口所在地县级人民政府渔业行政主管部门", .duty, "立即采取措施疏港"⟩
theorem rule_aadfa7586b43_51 (e : Evidence) :
    favorable (review check_aadfa7586b43_51 e) ↔ supported check_aadfa7586b43_51 e :=
  review_iff check_aadfa7586b43_51 e
example : tests check_aadfa7586b43_51 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第十二条（节选）　对燃气发展规划范围内的燃气设施建设工程，负责城乡规划许可的部门在依法核发选址意见书、建设用地规划许可证、乡村建设规划许可证时，应当就燃气设施建设是否符合燃气发展规划征求同级燃气管理部门的意见。
当时履责分支核对
-/
def check_b321c6bf1871_12 : Rule := ⟨"对燃气发展规划范围内的燃气设施建设工程，负责城乡规划许可的部门在依法核发选址意见书、建设用地规划许可证、乡村建设规划许可证时", .atEvent, "", .duty, "就燃气设施建设是否符合燃气发展规划征求同级燃气管理部门的意见"⟩
theorem rule_b321c6bf1871_12 (e : Evidence) :
    favorable (review check_b321c6bf1871_12 e) ↔ supported check_b321c6bf1871_12 e :=
  review_iff check_b321c6bf1871_12 e
example : tests check_b321c6bf1871_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第三十六条（节选）　管道燃气用户需扩大用气范围，改变燃气用途，或者过户、安装、改装、拆迁固定的燃气设施的，应当到管道燃气经营企业办理相关手续，并按照国家和本省有关工程建设标准实施。
条件履责分支核对
-/
def check_b321c6bf1871_36 : Rule := ⟨"管道燃气用户需扩大用气范围，改变燃气用途，或者过户、安装、改装、拆迁固定的燃气设施的", .caseFact, "", .duty, "到管道燃气经营企业办理相关手续，并按照国家和本省有关工程建设标准实施"⟩
theorem rule_b321c6bf1871_36 (e : Evidence) :
    favorable (review check_b321c6bf1871_36 e) ↔ supported check_b321c6bf1871_36 e :=
  review_iff check_b321c6bf1871_36 e
example : tests check_b321c6bf1871_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第十二条（节选）　设立畜禽定点屠宰厂（点）涉及清真食品的，应当尊重少数民族的特点和习俗，符合国家和本省有关清真食品管理的规定。
条件履责分支核对
-/
def check_66b50374a6d6_12 : Rule := ⟨"设立畜禽定点屠宰厂（点）涉及清真食品的", .caseFact, "", .duty, "尊重少数民族的特点和习俗，符合国家和本省有关清真食品管理的规定"⟩
theorem rule_66b50374a6d6_12 (e : Evidence) :
    favorable (review check_66b50374a6d6_12 e) ↔ supported check_66b50374a6d6_12 e :=
  review_iff check_66b50374a6d6_12 e
example : tests check_66b50374a6d6_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第二十三条（节选）　开采矿产资源过程中，发现具有科研和利用价值的地质现象和文化古迹时，必须采取保护措施，并及时报告有关主管部门。
当时履责分支核对
-/
def check_b5e7776a47e1_23 : Rule := ⟨"开采矿产资源过程中，发现具有科研和利用价值的地质现象和文化古迹时", .atEvent, "", .duty, "采取保护措施，并及时报告有关主管部门"⟩
theorem rule_b5e7776a47e1_23 (e : Evidence) :
    favorable (review check_b5e7776a47e1_23 e) ↔ supported check_b5e7776a47e1_23 e :=
  review_iff check_b5e7776a47e1_23 e
example : tests check_b5e7776a47e1_23 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第四十三条（节选）　信用主体认为社会信用信息工作主管部门披露的信息与事实不符或者侵犯其商业秘密、个人隐私的，可以向社会信用信息工作主管部门提出书面异议申请，并提交相关证明材料。
条件授权分支核对
-/
def check_c80fa973b298_43 : Rule := ⟨"信用主体认为社会信用信息工作主管部门披露的信息与事实不符或者侵犯其商业秘密、个人隐私的", .caseFact, "", .permission, "向社会信用信息工作主管部门提出书面异议申请，并提交相关证明材料"⟩
theorem rule_c80fa973b298_43 (e : Evidence) :
    favorable (review check_c80fa973b298_43 e) ↔ supported check_c80fa973b298_43 e :=
  review_iff check_c80fa973b298_43 e
example : tests check_c80fa973b298_43 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第三十二条（节选）　统计人员调动时，应当进行统计工作交接，确保统计工作延续性。
当时履责分支核对
-/
def check_874a5b5acecb_32 : Rule := ⟨"统计人员调动时", .atEvent, "", .duty, "进行统计工作交接，确保统计工作延续性"⟩
theorem rule_874a5b5acecb_32 (e : Evidence) :
    favorable (review check_874a5b5acecb_32 e) ↔ supported check_874a5b5acecb_32 e :=
  review_iff check_874a5b5acecb_32 e
example : tests check_874a5b5acecb_32 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第二十五条（节选）　建设工程项目配套的绿化面积因特定条件限制达不到本条例规定标准的，建设单位或者产权单位应当按照原审批程序及就近等值（含土地价值）原则报批后进行补建。
条件履责分支核对
-/
def check_9227b2ae6c0c_25 : Rule := ⟨"建设工程项目配套的绿化面积因特定条件限制达不到本条例规定标准的", .caseFact, "建设单位或者产权单位", .duty, "按照原审批程序及就近等值（含土地价值）原则报批后进行补建"⟩
theorem rule_9227b2ae6c0c_25 (e : Evidence) :
    favorable (review check_9227b2ae6c0c_25 e) ↔ supported check_9227b2ae6c0c_25 e :=
  review_iff check_9227b2ae6c0c_25 e
example : tests check_9227b2ae6c0c_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省网络虚假信息治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
原文节选
第十四条（节选）　对显著改变信息内容功能，可能导致公众混淆或者误认的，应当在生成或者编辑的信息内容的合理位置、区域进行显著标识。
条件履责分支核对
-/
def check_995bdd4c388d_14 : Rule := ⟨"对显著改变信息内容功能，可能导致公众混淆或者误认的", .caseFact, "", .duty, "在生成或者编辑的信息内容的合理位置、区域进行显著标识"⟩
theorem rule_995bdd4c388d_14 (e : Evidence) :
    favorable (review check_995bdd4c388d_14 e) ↔ supported check_995bdd4c388d_14 e :=
  review_iff check_995bdd4c388d_14 e
example : tests check_995bdd4c388d_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第二十三条（节选）　对利用余热余压、城市垃圾、煤层气等发电的机组，符合并网调度条件的，电网企业应当优先并网，并在核定的上网电量内优先购买，上网电量的价格依照国家和本省有关规定确定。
条件履责分支核对
-/
def check_4c37fd95da13_23 : Rule := ⟨"对利用余热余压、城市垃圾、煤层气等发电的机组，符合并网调度条件的", .caseFact, "电网企业", .duty, "优先并网，并在核定的上网电量内优先购买，上网电量的价格依照国家和本省有关规定确定"⟩
theorem rule_4c37fd95da13_23 (e : Evidence) :
    favorable (review check_4c37fd95da13_23 e) ↔ supported check_4c37fd95da13_23 e :=
  review_iff check_4c37fd95da13_23 e
example : tests check_4c37fd95da13_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第十八条（节选）　行政执法监督人员没有自行回避，被监督机关、投诉举报人也没有申请其回避的，行政执法监督机关应当决定其回避。
条件履责分支核对
-/
def check_a9b7f9daf9b9_18 : Rule := ⟨"行政执法监督人员没有自行回避，被监督机关、投诉举报人也没有申请其回避的", .caseFact, "行政执法监督机关", .duty, "决定其回避"⟩
theorem rule_a9b7f9daf9b9_18 (e : Evidence) :
    favorable (review check_a9b7f9daf9b9_18 e) ↔ supported check_a9b7f9daf9b9_18 e :=
  review_iff check_a9b7f9daf9b9_18 e
example : tests check_a9b7f9daf9b9_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第十六条（节选）　行政许可需要行政机关内设的多个机构办理的，该行政机关应当确定一个机构统一受理行政许可申请，统一送达行政许可决定。
条件履责分支核对
-/
def check_2575c7f92102_16 : Rule := ⟨"行政许可需要行政机关内设的多个机构办理的", .caseFact, "该行政机关", .duty, "确定一个机构统一受理行政许可申请，统一送达行政许可决定"⟩
theorem rule_2575c7f92102_16 (e : Evidence) :
    favorable (review check_2575c7f92102_16 e) ↔ supported check_2575c7f92102_16 e :=
  review_iff check_2575c7f92102_16 e
example : tests check_2575c7f92102_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c1e5d5d3b
原文节选
第二十四条（节选）　县级以上人民代表大会常务委员会对本级人民政府公布的行政许可目录和政府规章或者其他规范性文件进行备案审查时，发现以备案、登记、年检、监制、认定、认证、审定等形式变相设定行政许可的，应当建议其修改或者依法予以撤销。
条件履责分支核对
-/
def check_2575c7f92102_24 : Rule := ⟨"县级以上人民代表大会常务委员会对本级人民政府公布的行政许可目录和政府规章或者其他规范性文件进行备案审查时，发现以备案、登记、年检、监制、认定、认证、审定等形式变相设定行政许可的", .caseFact, "", .duty, "建议其修改或者依法予以撤销"⟩
theorem rule_2575c7f92102_24 (e : Evidence) :
    favorable (review check_2575c7f92102_24 e) ↔ supported check_2575c7f92102_24 e :=
  review_iff check_2575c7f92102_24 e
example : tests check_2575c7f92102_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第三十八条（节选）　邮政企业、快递企业向寄件人长期、批量提供寄递服务的，应当与寄件人签订安全协议，明确自身与签订安全协议的寄件人的安全保障义务。
条件履责分支核对
-/
def check_65ee4754b1f2_38 : Rule := ⟨"邮政企业、快递企业向寄件人长期、批量提供寄递服务的", .caseFact, "", .duty, "与寄件人签订安全协议，明确自身与签订安全协议的寄件人的安全保障义务"⟩
theorem rule_65ee4754b1f2_38 (e : Evidence) :
    favorable (review check_65ee4754b1f2_38 e) ↔ supported check_65ee4754b1f2_38 e :=
  review_iff check_65ee4754b1f2_38 e
example : tests check_65ee4754b1f2_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第四十七条（节选）　邮政企业、快递企业及其从业人员造成邮件或者快件丢失、损毁、内件短少的，应当采取补救措施，按照有关法律、行政法规的规定予以赔偿。
条件履责分支核对
-/
def check_65ee4754b1f2_47 : Rule := ⟨"邮政企业、快递企业及其从业人员造成邮件或者快件丢失、损毁、内件短少的", .caseFact, "", .duty, "采取补救措施，按照有关法律、行政法规的规定予以赔偿"⟩
theorem rule_65ee4754b1f2_47 (e : Evidence) :
    favorable (review check_65ee4754b1f2_47 e) ↔ supported check_65ee4754b1f2_47 e :=
  review_iff check_65ee4754b1f2_47 e
example : tests check_65ee4754b1f2_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第三十四条（节选）　地震灾害发生后，县级以上人民政府应当按照国家规定的地震应急响应级别，分级分类启动地震应急预案，开展抗震救灾工作。
事后履责分支核对
-/
def check_61f683a2d737_34 : Rule := ⟨"地震灾害发生后", .after, "县级以上人民政府", .duty, "按照国家规定的地震应急响应级别，分级分类启动地震应急预案，开展抗震救灾工作"⟩
theorem rule_61f683a2d737_34 (e : Evidence) :
    favorable (review check_61f683a2d737_34 e) ↔ supported check_61f683a2d737_34 e :=
  review_iff check_61f683a2d737_34 e
example : tests check_61f683a2d737_34 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第三十八条（节选）　企业治理责任主体灭失或者不明非煤矿山坡度过大、土地贫瘠、植被难以生长的坡面，不宜采取工程修复、绿化修复的，可以消除地质灾害隐患后以自然恢复为主。
条件授权分支核对
-/
def check_7508e01623e8_38 : Rule := ⟨"企业治理责任主体灭失或者不明非煤矿山坡度过大、土地贫瘠、植被难以生长的坡面，不宜采取工程修复、绿化修复的", .caseFact, "", .permission, "消除地质灾害隐患后以自然恢复为主"⟩
theorem rule_7508e01623e8_38 (e : Evidence) :
    favorable (review check_7508e01623e8_38 e) ↔ supported check_7508e01623e8_38 e :=
  review_iff check_7508e01623e8_38 e
example : tests check_7508e01623e8_38 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第十三条（节选）　相同的非物质文化遗产代表性项目，其形式和内涵在两个以上设区的市、县（市、区）或者乡（镇、街道）都保持完整的，可以同时列入相应级别的非物质文化遗产代表性项目名录。
条件授权分支核对
-/
def check_0930f9e5febf_13 : Rule := ⟨"相同的非物质文化遗产代表性项目，其形式和内涵在两个以上设区的市、县（市、区）或者乡（镇、街道）都保持完整的", .caseFact, "", .permission, "同时列入相应级别的非物质文化遗产代表性项目名录"⟩
theorem rule_0930f9e5febf_13 (e : Evidence) :
    favorable (review check_0930f9e5febf_13 e) ↔ supported check_0930f9e5febf_13 e :=
  review_iff check_0930f9e5febf_13 e
example : tests check_0930f9e5febf_13 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第十七条（节选）　碘盐加工企业、碘盐批发企业、碘盐零售单位和个人，在调拨、批发、零售碘盐时，必须执行国家规定的价格。
当时履责分支核对
-/
def check_47ccbc2a936c_17 : Rule := ⟨"碘盐加工企业、碘盐批发企业、碘盐零售单位和个人，在调拨、批发、零售碘盐时", .atEvent, "", .duty, "执行国家规定的价格"⟩
theorem rule_47ccbc2a936c_17 (e : Evidence) :
    favorable (review check_47ccbc2a936c_17 e) ↔ supported check_47ccbc2a936c_17 e :=
  review_iff check_47ccbc2a936c_17 e
example : tests check_47ccbc2a936c_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
