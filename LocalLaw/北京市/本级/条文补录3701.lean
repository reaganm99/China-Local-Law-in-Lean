import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第十三条（节选）　以非货币作价出资的，可以依法设立的评估机构出具的评估报告或者以依法设立的验资机构出具的验资证明作为验资凭证。
条件授权分支核对
-/
def check_735b9808b856_13 : Rule := ⟨"以非货币作价出资的", .caseFact, "", .permission, "依法设立的评估机构出具的评估报告或者以依法设立的验资机构出具的验资证明作为验资凭证"⟩
theorem rule_735b9808b856_13 (e : Evidence) :
    favorable (review check_735b9808b856_13 e) ↔ supported check_735b9808b856_13 e :=
  review_iff check_735b9808b856_13 e
example : tests check_735b9808b856_13 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第二十三条（节选）　保护对象因不可抗力损毁、灭失或者保护等级、类型发生变化的，所在地的区人民政府应当提出保护名录调整方案，按照原审批程序报送审批。
条件履责分支核对
-/
def check_dfbd274d6aa0_23 : Rule := ⟨"保护对象因不可抗力损毁、灭失或者保护等级、类型发生变化的", .caseFact, "所在地的区人民政府", .duty, "提出保护名录调整方案，按照原审批程序报送审批"⟩
theorem rule_dfbd274d6aa0_23 (e : Evidence) :
    favorable (review check_dfbd274d6aa0_23 e) ↔ supported check_dfbd274d6aa0_23 e :=
  review_iff check_dfbd274d6aa0_23 e
example : tests check_dfbd274d6aa0_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第四十三条（节选）　在成片传统平房区和特色地区内新建、改建、扩建建筑物、构筑物，按照保护要求使用新材料、新技术和现代设计手法的，应当注重保护历史格局、街巷肌理和传统风貌。
条件履责分支核对
-/
def check_dfbd274d6aa0_43 : Rule := ⟨"在成片传统平房区和特色地区内新建、改建、扩建建筑物、构筑物，按照保护要求使用新材料、新技术和现代设计手法的", .caseFact, "", .duty, "注重保护历史格局、街巷肌理和传统风貌"⟩
theorem rule_dfbd274d6aa0_43 (e : Evidence) :
    favorable (review check_dfbd274d6aa0_43 e) ↔ supported check_dfbd274d6aa0_43 e :=
  review_iff check_dfbd274d6aa0_43 e
example : tests check_dfbd274d6aa0_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第七十五条（节选）　实施加处滞纳金超过三十日，经催告当事人仍不履行的，执法机关应当向人民法院申请强制执行。
条件履责分支核对
-/
def check_dfbd274d6aa0_75 : Rule := ⟨"实施加处滞纳金超过三十日，经催告当事人仍不履行的", .caseFact, "执法机关", .duty, "向人民法院申请强制执行"⟩
theorem rule_dfbd274d6aa0_75 (e : Evidence) :
    favorable (review check_dfbd274d6aa0_75 e) ↔ supported check_dfbd274d6aa0_75 e :=
  review_iff check_dfbd274d6aa0_75 e
example : tests check_dfbd274d6aa0_75 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第三十一条（节选）　本市通过各种优惠政策鼓励企业及其他组织增加专利研究开发的投入，其专利研究开发费用，在计算应纳税所得额时，可以在实际成本基础上按照规定比例加计扣除或者摊销。
当时授权分支核对
-/
def check_a8bf81800eda_31 : Rule := ⟨"本市通过各种优惠政策鼓励企业及其他组织增加专利研究开发的投入，其专利研究开发费用，在计算应纳税所得额时", .atEvent, "", .permission, "在实际成本基础上按照规定比例加计扣除或者摊销"⟩
theorem rule_a8bf81800eda_31 (e : Evidence) :
    favorable (review check_a8bf81800eda_31 e) ↔ supported check_a8bf81800eda_31 e :=
  review_iff check_a8bf81800eda_31 e
example : tests check_a8bf81800eda_31 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第三十五条（节选）　申请本市政府财政资金支持的研究开发、技术改造、技术引进等项目，涉及发明、实用新型专利的，应当根据项目的具体情况，按照有关规定和项目主管部门的要求提交专利文献检索报告或者专利分析报告。
条件履责分支核对
-/
def check_a8bf81800eda_35 : Rule := ⟨"申请本市政府财政资金支持的研究开发、技术改造、技术引进等项目，涉及发明、实用新型专利的", .caseFact, "", .duty, "根据项目的具体情况，按照有关规定和项目主管部门的要求提交专利文献检索报告或者专利分析报告"⟩
theorem rule_a8bf81800eda_35 (e : Evidence) :
    favorable (review check_a8bf81800eda_35 e) ↔ supported check_a8bf81800eda_35 e :=
  review_iff check_a8bf81800eda_35 e
example : tests check_a8bf81800eda_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9db53967cc8
原文节选
第四条（节选）　常委会组成人员离开本市连续二年以上不能出席会议的，无生病等特殊原因一年内缺席时间超过全年会议总天数一半以上的，或者有其他原因难以履行职责的，可以依法辞去常委会组成人员职务。
条件授权分支核对
-/
def check_bca6aa589918_4 : Rule := ⟨"常委会组成人员离开本市连续二年以上不能出席会议的，无生病等特殊原因一年内缺席时间超过全年会议总天数一半以上的，或者有其他原因难以履行职责的", .caseFact, "", .permission, "依法辞去常委会组成人员职务"⟩
theorem rule_bca6aa589918_4 (e : Evidence) :
    favorable (review check_bca6aa589918_4 e) ↔ supported check_bca6aa589918_4 e :=
  review_iff check_bca6aa589918_4 e
example : tests check_bca6aa589918_4 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
原文节选
第九条（节选）　代表视察时，可以向被视察单位提出建议、批评和意见，但不直接处理问题。
当时授权分支核对
-/
def check_18a44c7ae0a5_9 : Rule := ⟨"代表视察时", .atEvent, "", .permission, "向被视察单位提出建议、批评和意见，但不直接处理问题"⟩
theorem rule_18a44c7ae0a5_9 (e : Evidence) :
    favorable (review check_18a44c7ae0a5_9 e) ↔ supported check_18a44c7ae0a5_9 e :=
  review_iff check_18a44c7ae0a5_9 e
example : tests check_18a44c7ae0a5_9 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第三十条（节选）　常务委员会全体会议听取报告后，可以由全体会议或者分组会议进行审议。
事后授权分支核对
-/
def check_69b9fa6a7fff_30 : Rule := ⟨"常务委员会全体会议听取报告后", .after, "", .permission, "由全体会议或者分组会议进行审议"⟩
theorem rule_69b9fa6a7fff_30 (e : Evidence) :
    favorable (review check_69b9fa6a7fff_30 e) ↔ supported check_69b9fa6a7fff_30 e :=
  review_iff check_69b9fa6a7fff_30 e
example : tests check_69b9fa6a7fff_30 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第三十七条（节选）　市人民政府在预算执行过程中需要变更重大投资项目内容，或者单个重大投资项目总额调增或者调减百分之三十以上的，应当报常务委员会审查和批准。
条件履责分支核对
-/
def check_c1a93b6a9d2c_37 : Rule := ⟨"市人民政府在预算执行过程中需要变更重大投资项目内容，或者单个重大投资项目总额调增或者调减百分之三十以上的", .caseFact, "", .duty, "报常务委员会审查和批准"⟩
theorem rule_c1a93b6a9d2c_37 (e : Evidence) :
    favorable (review check_c1a93b6a9d2c_37 e) ↔ supported check_c1a93b6a9d2c_37 e :=
  review_iff check_c1a93b6a9d2c_37 e
example : tests check_c1a93b6a9d2c_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第三十九条（节选）　常务委员会监督计划、预算执行情况时，可以根据需要，要求市人民政府责成市审计部门进行专项审计、市统计部门进行专项统计，并报告审计、统计结果。
当时授权分支核对
-/
def check_c1a93b6a9d2c_39 : Rule := ⟨"常务委员会监督计划、预算执行情况时", .atEvent, "", .permission, "根据需要，要求市人民政府责成市审计部门进行专项审计、市统计部门进行专项统计，并报告审计、统计结果"⟩
theorem rule_c1a93b6a9d2c_39 (e : Evidence) :
    favorable (review check_c1a93b6a9d2c_39 e) ↔ supported check_c1a93b6a9d2c_39 e :=
  review_iff check_c1a93b6a9d2c_39 e
example : tests check_c1a93b6a9d2c_39 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第四十七条（节选）　大会选举或者通过的国家工作人员，在依照法定程序产生后，应当进行宪法宣誓。
事后履责分支核对
-/
def check_0c0e9e376f6f_47 : Rule := ⟨"大会选举或者通过的国家工作人员，在依照法定程序产生后", .after, "", .duty, "进行宪法宣誓"⟩
theorem rule_0c0e9e376f6f_47 (e : Evidence) :
    favorable (review check_0c0e9e376f6f_47 e) ↔ supported check_0c0e9e376f6f_47 e :=
  review_iff check_0c0e9e376f6f_47 e
example : tests check_0c0e9e376f6f_47 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第九十条（节选）　发现行政机关违法行使职权或者不行使职权，损害经营主体合法权益的，可以依法制发检察建议等督促其纠正。
条件授权分支核对
-/
def check_00d0640f5c72_90 : Rule := ⟨"发现行政机关违法行使职权或者不行使职权，损害经营主体合法权益的", .caseFact, "", .permission, "依法制发检察建议等督促其纠正"⟩
theorem rule_00d0640f5c72_90 (e : Evidence) :
    favorable (review check_00d0640f5c72_90 e) ↔ supported check_00d0640f5c72_90 e :=
  review_iff check_00d0640f5c72_90 e
example : tests check_00d0640f5c72_90 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第四十三条（节选）　房地产经纪机构与出租人签订经纪服务合同前，应当核对出租住房的不动产权属证书或者其他合法的不动产权属证明，实地查看住房。
事前履责分支核对
-/
def check_22d355d9b812_43 : Rule := ⟨"房地产经纪机构与出租人签订经纪服务合同前", .before, "", .duty, "核对出租住房的不动产权属证书或者其他合法的不动产权属证明，实地查看住房"⟩
theorem rule_22d355d9b812_43 (e : Evidence) :
    favorable (review check_22d355d9b812_43 e) ↔ supported check_22d355d9b812_43 e :=
  review_iff check_22d355d9b812_43 e
example : tests check_22d355d9b812_43 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第四十二条（节选）　实施本条例需要制定规章或者具体办法的，市人民政府或者主管部门应当及时制定。
条件履责分支核对
-/
def check_30c186e41709_42 : Rule := ⟨"实施本条例需要制定规章或者具体办法的", .caseFact, "市人民政府或者主管部门", .duty, "及时制定"⟩
theorem rule_30c186e41709_42 (e : Evidence) :
    favorable (review check_30c186e41709_42 e) ↔ supported check_30c186e41709_42 e :=
  review_iff check_30c186e41709_42 e
example : tests check_30c186e41709_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第二十四条（节选）　本市鼓励成立跨街道、乡镇、社区的专项的健身社会组织和健身团队，经所在区体育行政部门备案的，可以加入区单项体育协会成为会员。
条件授权分支核对
-/
def check_a0ef8dd9b933_24 : Rule := ⟨"本市鼓励成立跨街道、乡镇、社区的专项的健身社会组织和健身团队，经所在区体育行政部门备案的", .caseFact, "", .permission, "加入区单项体育协会成为会员"⟩
theorem rule_a0ef8dd9b933_24 (e : Evidence) :
    favorable (review check_a0ef8dd9b933_24 e) ↔ supported check_a0ef8dd9b933_24 e :=
  review_iff check_a0ef8dd9b933_24 e
example : tests check_a0ef8dd9b933_24 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第五十九条（节选）　对游人在公园内因意外事故造成人身伤害和财产损失的，应当分清责任，依法处理。
条件履责分支核对
-/
def check_ddf273c16e37_59 : Rule := ⟨"对游人在公园内因意外事故造成人身伤害和财产损失的", .caseFact, "", .duty, "分清责任，依法处理"⟩
theorem rule_ddf273c16e37_59 (e : Evidence) :
    favorable (review check_ddf273c16e37_59 e) ↔ supported check_ddf273c16e37_59 e :=
  review_iff check_ddf273c16e37_59 e
example : tests check_ddf273c16e37_59 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第十四条（节选）　没有国家标准或者行业标准，又需要在本市范围内统一农业机械技术要求的，市农业机械化主管部门应当会同市场监督管理部门及时制定地方标准。
条件履责分支核对
-/
def check_7a1870422274_14 : Rule := ⟨"没有国家标准或者行业标准，又需要在本市范围内统一农业机械技术要求的", .caseFact, "市农业机械化主管部门", .duty, "会同市场监督管理部门及时制定地方标准"⟩
theorem rule_7a1870422274_14 (e : Evidence) :
    favorable (review check_7a1870422274_14 e) ↔ supported check_7a1870422274_14 e :=
  review_iff check_7a1870422274_14 e
example : tests check_7a1870422274_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第十九条（节选）　提供有偿农业机械作业服务的组织或者个人作业质量不符合标准或者未达到约定验收条件，造成经济损失的，应当依法赔偿。
条件履责分支核对
-/
def check_7a1870422274_19 : Rule := ⟨"提供有偿农业机械作业服务的组织或者个人作业质量不符合标准或者未达到约定验收条件，造成经济损失的", .caseFact, "", .duty, "依法赔偿"⟩
theorem rule_7a1870422274_19 (e : Evidence) :
    favorable (review check_7a1870422274_19 e) ↔ supported check_7a1870422274_19 e :=
  review_iff check_7a1870422274_19 e
example : tests check_7a1870422274_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第四十九条（节选）　企业分立时，应当由分立各方签订分立协议，明确划分分立各方的财产、经营范围、债权债务。
当时履责分支核对
-/
def check_60370634f57d_49 : Rule := ⟨"企业分立时", .atEvent, "", .duty, "由分立各方签订分立协议，明确划分分立各方的财产、经营范围、债权债务"⟩
theorem rule_60370634f57d_49 (e : Evidence) :
    favorable (review check_60370634f57d_49 e) ↔ supported check_60370634f57d_49 e :=
  review_iff check_60370634f57d_49 e
example : tests check_60370634f57d_49 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第三十三条（节选）　承包经营或者租赁经营农村集体资产，不按规定提取折旧费，或者不按时交纳承包款、租金的，应当依照合同约定或者法律规定承担违约责任。
条件履责分支核对
-/
def check_e89f1cef2b5d_33 : Rule := ⟨"承包经营或者租赁经营农村集体资产，不按规定提取折旧费，或者不按时交纳承包款、租金的", .caseFact, "", .duty, "依照合同约定或者法律规定承担违约责任"⟩
theorem rule_e89f1cef2b5d_33 (e : Evidence) :
    favorable (review check_e89f1cef2b5d_33 e) ↔ supported check_e89f1cef2b5d_33 e :=
  review_iff check_e89f1cef2b5d_33 e
example : tests check_e89f1cef2b5d_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第二十八条（节选）　国民经济和社会发展计划、预算经人民代表大会批准后，在执行过程中需要作部分调整的，市和区人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件履责分支核对
-/
def check_40a96db71e92_28 : Rule := ⟨"国民经济和社会发展计划、预算经人民代表大会批准后，在执行过程中需要作部分调整的", .caseFact, "市和区人民政府", .duty, "将调整方案提请本级人民代表大会常务委员会审查和批准"⟩
theorem rule_40a96db71e92_28 (e : Evidence) :
    favorable (review check_40a96db71e92_28 e) ↔ supported check_40a96db71e92_28 e :=
  review_iff check_40a96db71e92_28 e
example : tests check_40a96db71e92_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第七十条（节选）　本市各级监察委员会、人民法院、人民检察院在办理案件中，认为有关规范性文件不合法，依法向制定机关提出监察建议、司法建议、检察建议的，应当抄送接受规范性文件备案的常务委员会。
条件履责分支核对
-/
def check_40a96db71e92_70 : Rule := ⟨"本市各级监察委员会、人民法院、人民检察院在办理案件中，认为有关规范性文件不合法，依法向制定机关提出监察建议、司法建议、检察建议的", .caseFact, "", .duty, "抄送接受规范性文件备案的常务委员会"⟩
theorem rule_40a96db71e92_70 (e : Evidence) :
    favorable (review check_40a96db71e92_70 e) ↔ supported check_40a96db71e92_70 e :=
  review_iff check_40a96db71e92_70 e
example : tests check_40a96db71e92_70 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第七十二条（节选）　常务委员会会议审议议案和有关报告时，本级人民政府或者有关部门、监察委员会、人民法院、人民检察院应当派有关负责人员到会，听取意见，回答询问。
当时履责分支核对
-/
def check_40a96db71e92_72 : Rule := ⟨"常务委员会会议审议议案和有关报告时", .atEvent, "本级人民政府或者有关部门、监察委员会、人民法院、人民检察院", .duty, "派有关负责人员到会，听取意见，回答询问"⟩
theorem rule_40a96db71e92_72 (e : Evidence) :
    favorable (review check_40a96db71e92_72 e) ↔ supported check_40a96db71e92_72 e :=
  review_iff check_40a96db71e92_72 e
example : tests check_40a96db71e92_72 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第六十二条（节选）　居民委员会、业主委员会、村民委员会和物业服务企业发现本区域内违法建设行为的，应当予以劝阻，并报告街道办事处、乡镇人民政府或者其他执法机关。
条件履责分支核对
-/
def check_6265f046b122_62 : Rule := ⟨"居民委员会、业主委员会、村民委员会和物业服务企业发现本区域内违法建设行为的", .caseFact, "", .duty, "予以劝阻，并报告街道办事处、乡镇人民政府或者其他执法机关"⟩
theorem rule_6265f046b122_62 (e : Evidence) :
    favorable (review check_6265f046b122_62 e) ↔ supported check_6265f046b122_62 e :=
  review_iff check_6265f046b122_62 e
example : tests check_6265f046b122_62 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第六十七条（节选）　查处违法建设过程中，实施查封或者强制拆除的，执法机关应当通知违法建设当事人清理违法建设内的物品；
条件履责分支核对
-/
def check_6265f046b122_67 : Rule := ⟨"查处违法建设过程中，实施查封或者强制拆除的", .caseFact, "执法机关", .duty, "通知违法建设当事人清理违法建设内的物品"⟩
theorem rule_6265f046b122_67 (e : Evidence) :
    favorable (review check_6265f046b122_67 e) ↔ supported check_6265f046b122_67 e :=
  review_iff check_6265f046b122_67 e
example : tests check_6265f046b122_67 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第十二条（节选）　对接国际高标准经贸规则，实施外商投资试验性政策措施，需要暂时调整适用有关法律、行政法规、国务院文件、部门规章的，市有关部门应当加强与国家有关部门的沟通，主动协助开展相关工作。
条件履责分支核对
-/
def check_2139762f0f55_12 : Rule := ⟨"对接国际高标准经贸规则，实施外商投资试验性政策措施，需要暂时调整适用有关法律、行政法规、国务院文件、部门规章的", .caseFact, "市有关部门", .duty, "加强与国家有关部门的沟通，主动协助开展相关工作"⟩
theorem rule_2139762f0f55_12 (e : Evidence) :
    favorable (review check_2139762f0f55_12 e) ↔ supported check_2139762f0f55_12 e :=
  review_iff check_2139762f0f55_12 e
example : tests check_2139762f0f55_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第三十七条（节选）　需要办理投资项目核准、备案的，应当按照国家和本市有关规定，向发展改革部门、北京经济技术开发区管理委员会、北京城市副中心管理委员会、北京大兴国际机场临空经济区（大兴）管理委员会等具有外商投资项目核准、备案权限的部门申请。
条件履责分支核对
-/
def check_2139762f0f55_37 : Rule := ⟨"需要办理投资项目核准、备案的", .caseFact, "", .duty, "按照国家和本市有关规定，向发展改革部门、北京经济技术开发区管理委员会、北京城市副中心管理委员会、北京大兴国际机场临空经济区（大兴）管理委员会等具有外商投资项目核准、备案权限的部门申请"⟩
theorem rule_2139762f0f55_37 (e : Evidence) :
    favorable (review check_2139762f0f55_37 e) ↔ supported check_2139762f0f55_37 e :=
  review_iff check_2139762f0f55_37 e
example : tests check_2139762f0f55_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第九条（节选）　大型活动由主办者委托其他单位承办的，应当选择有资质、具备相应能力和条件的承办单位，接受委托的承办单位履行承办者的安全职责。
条件履责分支核对
-/
def check_6975d7e377d9_9 : Rule := ⟨"大型活动由主办者委托其他单位承办的", .caseFact, "", .duty, "选择有资质、具备相应能力和条件的承办单位，接受委托的承办单位履行承办者的安全职责"⟩
theorem rule_6975d7e377d9_9 (e : Evidence) :
    favorable (review check_6975d7e377d9_9 e) ↔ supported check_6975d7e377d9_9 e :=
  review_iff check_6975d7e377d9_9 e
example : tests check_6975d7e377d9_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第四十六条（节选）　通过减量替代获得大气污染物排放总量指标的建设项目，在替代的排放量未削减完成前，不得投入生产。
事前禁令分支核对
-/
def check_070b03337fb1_46 : Rule := ⟨"通过减量替代获得大气污染物排放总量指标的建设项目，在替代的排放量未削减完成前", .before, "", .ban, "投入生产"⟩
theorem rule_070b03337fb1_46 (e : Evidence) :
    favorable (review check_070b03337fb1_46 e) ↔ supported check_070b03337fb1_46 e :=
  review_iff check_070b03337fb1_46 e
example : tests check_070b03337fb1_46 =
    [.pending, .forbiddenAct, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第七十三条（节选）　在学校、宾馆、商场、公园、办公场所、社区、医院的周边和停车场等不影响车辆正常行驶的地段，机动车驾驶员在停车三分钟以上时，应当熄灭发动机。
当时履责分支核对
-/
def check_070b03337fb1_73 : Rule := ⟨"在学校、宾馆、商场、公园、办公场所、社区、医院的周边和停车场等不影响车辆正常行驶的地段，机动车驾驶员在停车三分钟以上时", .atEvent, "", .duty, "熄灭发动机"⟩
theorem rule_070b03337fb1_73 (e : Evidence) :
    favorable (review check_070b03337fb1_73 e) ↔ supported check_070b03337fb1_73 e :=
  review_iff check_070b03337fb1_73 e
example : tests check_070b03337fb1_73 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第二十二条（节选）　宗教活动场所符合法人条件的，经宗教团体同意，并报所在地的区宗教事务部门审查同意后，可以到民政部门办理法人登记。
事后授权分支核对
-/
def check_30bb351ee42a_22 : Rule := ⟨"宗教活动场所符合法人条件的，经宗教团体同意，并报所在地的区宗教事务部门审查同意后", .after, "", .permission, "到民政部门办理法人登记"⟩
theorem rule_30bb351ee42a_22 (e : Evidence) :
    favorable (review check_30bb351ee42a_22 e) ↔ supported check_30bb351ee42a_22 e :=
  review_iff check_30bb351ee42a_22 e
example : tests check_30bb351ee42a_22 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第五十条（节选）　农民专业合作社成员违反农民专业合作社章程及财务管理制度，造成本社或者其他成员财产损失的，应当依法承担民事责任。
条件履责分支核对
-/
def check_964a54902e2e_50 : Rule := ⟨"农民专业合作社成员违反农民专业合作社章程及财务管理制度，造成本社或者其他成员财产损失的", .caseFact, "", .duty, "依法承担民事责任"⟩
theorem rule_964a54902e2e_50 (e : Evidence) :
    favorable (review check_964a54902e2e_50 e) ↔ supported check_964a54902e2e_50 e :=
  review_iff check_964a54902e2e_50 e
example : tests check_964a54902e2e_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第二十五条（节选）　企业、事业单位、社会组织发生非法扣留职工合法证件以及对职工侮辱、虐待、体罚、非法搜身等侵害职工人身权益的情况时，工会应当予以制止，要求纠正；
当时履责分支核对
-/
def check_b6dee3f2f244_25 : Rule := ⟨"企业、事业单位、社会组织发生非法扣留职工合法证件以及对职工侮辱、虐待、体罚、非法搜身等侵害职工人身权益的情况时", .atEvent, "工会", .duty, "予以制止，要求纠正"⟩
theorem rule_b6dee3f2f244_25 (e : Evidence) :
    favorable (review check_b6dee3f2f244_25 e) ↔ supported check_b6dee3f2f244_25 e :=
  review_iff check_b6dee3f2f244_25 e
example : tests check_b6dee3f2f244_25 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第四十八条（节选）　工会主席任期届满或者在任期内离任的，工会应当按照规定对其进行经济责任审计。
条件履责分支核对
-/
def check_b6dee3f2f244_48 : Rule := ⟨"工会主席任期届满或者在任期内离任的", .caseFact, "工会", .duty, "按照规定对其进行经济责任审计"⟩
theorem rule_b6dee3f2f244_48 (e : Evidence) :
    favorable (review check_b6dee3f2f244_48 e) ↔ supported check_b6dee3f2f244_48 e :=
  review_iff check_b6dee3f2f244_48 e
example : tests check_b6dee3f2f244_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第十六条（节选）　持捕捞许可证从事捕捞生产的，应当缴纳渔业资源增殖保护费，收费标准和办法按国家和本市的规定执行。
条件履责分支核对
-/
def check_a9d6f84a4a88_16 : Rule := ⟨"持捕捞许可证从事捕捞生产的", .caseFact, "", .duty, "缴纳渔业资源增殖保护费，收费标准和办法按国家和本市的规定执行"⟩
theorem rule_a9d6f84a4a88_16 (e : Evidence) :
    favorable (review check_a9d6f84a4a88_16 e) ↔ supported check_a9d6f84a4a88_16 e :=
  review_iff check_a9d6f84a4a88_16 e
example : tests check_a9d6f84a4a88_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第三十四条（节选）　居住建筑以外的其他既有民用建筑不符合民用建筑节能强制性标准的，在进行扩建、改建时，应当同步进行节能改造。
当时履责分支核对
-/
def check_5f0023bddd78_34 : Rule := ⟨"居住建筑以外的其他既有民用建筑不符合民用建筑节能强制性标准的，在进行扩建、改建时", .atEvent, "", .duty, "同步进行节能改造"⟩
theorem rule_5f0023bddd78_34 (e : Evidence) :
    favorable (review check_5f0023bddd78_34 e) ↔ supported check_5f0023bddd78_34 e :=
  review_iff check_5f0023bddd78_34 e
example : tests check_5f0023bddd78_34 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第十二条（节选）　在本市办理机动车注册登记期间，机动车需要临时在道路上行驶的，应当取得临时通行牌证。
条件履责分支核对
-/
def check_b63be49b9f98_12 : Rule := ⟨"在本市办理机动车注册登记期间，机动车需要临时在道路上行驶的", .caseFact, "", .duty, "取得临时通行牌证"⟩
theorem rule_b63be49b9f98_12 (e : Evidence) :
    favorable (review check_b63be49b9f98_12 e) ↔ supported check_b63be49b9f98_12 e :=
  review_iff check_b63be49b9f98_12 e
example : tests check_b63be49b9f98_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第四十三条（节选）　机动车通过有交通信号灯控制的交叉路口，遇放行信号时，应当让先于本放行信号放行的车辆先行。
当时履责分支核对
-/
def check_b63be49b9f98_43 : Rule := ⟨"机动车通过有交通信号灯控制的交叉路口，遇放行信号时", .atEvent, "", .duty, "让先于本放行信号放行的车辆先行"⟩
theorem rule_b63be49b9f98_43 (e : Evidence) :
    favorable (review check_b63be49b9f98_43 e) ↔ supported check_b63be49b9f98_43 e :=
  review_iff check_b63be49b9f98_43 e
example : tests check_b63be49b9f98_43 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第十条（节选）　审计机关对本条规定的建设项目和重大公共工程项目审计时，可以对直接有关的项目勘察、设计、施工、监理、代理、供货等单位或者个人取得建设项目资金的真实性、合法性进行调查。
当时授权分支核对
-/
def check_acffbde165ae_10 : Rule := ⟨"审计机关对本条规定的建设项目和重大公共工程项目审计时", .atEvent, "", .permission, "对直接有关的项目勘察、设计、施工、监理、代理、供货等单位或者个人取得建设项目资金的真实性、合法性进行调查"⟩
theorem rule_acffbde165ae_10 (e : Evidence) :
    favorable (review check_acffbde165ae_10 e) ↔ supported check_acffbde165ae_10 e :=
  review_iff check_acffbde165ae_10 e
example : tests check_acffbde165ae_10 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第十二条（节选）　本市各级国家机关、各类企业和事业单位，在招收、招聘、录用人员时，不得歧视少数民族公民。
当时禁令分支核对
-/
def check_3a418b23f3a3_12 : Rule := ⟨"本市各级国家机关、各类企业和事业单位，在招收、招聘、录用人员时", .atEvent, "", .ban, "歧视少数民族公民"⟩
theorem rule_3a418b23f3a3_12 (e : Evidence) :
    favorable (review check_3a418b23f3a3_12 e) ↔ supported check_3a418b23f3a3_12 e :=
  review_iff check_3a418b23f3a3_12 e
example : tests check_3a418b23f3a3_12 =
    [.pending, .pending, .pending, .forbiddenAct, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第三十二条（节选）　建筑拆除时，建设单位或者其他拆除单位应当制定建筑垃圾治理方案，明确处置方式和清运措施等，督促施工单位采取扬尘控制等绿色施工措施。
当时履责分支核对
-/
def check_869b4067cc8c_32 : Rule := ⟨"建筑拆除时", .atEvent, "建设单位或者其他拆除单位", .duty, "制定建筑垃圾治理方案，明确处置方式和清运措施等，督促施工单位采取扬尘控制等绿色施工措施"⟩
theorem rule_869b4067cc8c_32 (e : Evidence) :
    favorable (review check_869b4067cc8c_32 e) ↔ supported check_869b4067cc8c_32 e :=
  review_iff check_869b4067cc8c_32 e
example : tests check_869b4067cc8c_32 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第二条（节选）　在本市行政区域内从事建设工程新建、改建、扩建、修缮等活动及对建设工程质量实施监督管理的，应当遵守本条例。
条件履责分支核对
-/
def check_635dcb8af2d1_2 : Rule := ⟨"在本市行政区域内从事建设工程新建、改建、扩建、修缮等活动及对建设工程质量实施监督管理的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_635dcb8af2d1_2 (e : Evidence) :
    favorable (review check_635dcb8af2d1_2 e) ↔ supported check_635dcb8af2d1_2 e :=
  review_iff check_635dcb8af2d1_2 e
example : tests check_635dcb8af2d1_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第五十三条（节选）　工程竣工验收前，建设单位应当设置永久性标识，载明工程名称和建设、勘察、设计、施工、监理等单位名称以及项目负责人姓名等内容。
事前履责分支核对
-/
def check_635dcb8af2d1_53 : Rule := ⟨"工程竣工验收前", .before, "建设单位", .duty, "设置永久性标识，载明工程名称和建设、勘察、设计、施工、监理等单位名称以及项目负责人姓名等内容"⟩
theorem rule_635dcb8af2d1_53 (e : Evidence) :
    favorable (review check_635dcb8af2d1_53 e) ↔ supported check_635dcb8af2d1_53 e :=
  review_iff check_635dcb8af2d1_53 e
example : tests check_635dcb8af2d1_53 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第二十一条（节选）　经抽查，合格率低于95％的，应当对体格检查合格人员全部进行复查。
条件履责分支核对
-/
def check_c8e0383d6045_21 : Rule := ⟨"经抽查，合格率低于95％的", .caseFact, "", .duty, "对体格检查合格人员全部进行复查"⟩
theorem rule_c8e0383d6045_21 (e : Evidence) :
    favorable (review check_c8e0383d6045_21 e) ↔ supported check_c8e0383d6045_21 e :=
  review_iff check_c8e0383d6045_21 e
example : tests check_c8e0383d6045_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第三十六条（节选）　义务兵退出现役后，报考国家公务员、高等学校和中等专业学校的，应当予以优待。
条件履责分支核对
-/
def check_c8e0383d6045_36 : Rule := ⟨"义务兵退出现役后，报考国家公务员、高等学校和中等专业学校的", .caseFact, "", .duty, "予以优待"⟩
theorem rule_c8e0383d6045_36 (e : Evidence) :
    favorable (review check_c8e0383d6045_36 e) ↔ supported check_c8e0383d6045_36 e :=
  review_iff check_c8e0383d6045_36 e
example : tests check_c8e0383d6045_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第三十五条（节选）　设置固定式牌匾标识和车身标识的，所有人应当根据固定式牌匾标识和车身标识设置规范编制设置方案，上传至综合服务信息系统，并向社会公开。
条件履责分支核对
-/
def check_a7be32fafc73_35 : Rule := ⟨"设置固定式牌匾标识和车身标识的", .caseFact, "所有人", .duty, "根据固定式牌匾标识和车身标识设置规范编制设置方案，上传至综合服务信息系统，并向社会公开"⟩
theorem rule_a7be32fafc73_35 (e : Evidence) :
    favorable (review check_a7be32fafc73_35 e) ↔ supported check_a7be32fafc73_35 e :=
  review_iff check_a7be32fafc73_35 e
example : tests check_a7be32fafc73_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第二十二条（节选）　投标截止时间届满时，投标人少于三个的，招标人应当依法重新招标。
条件履责分支核对
-/
def check_2acedd4bc502_22 : Rule := ⟨"投标截止时间届满时，投标人少于三个的", .caseFact, "招标人", .duty, "依法重新招标"⟩
theorem rule_2acedd4bc502_22 (e : Evidence) :
    favorable (review check_2acedd4bc502_22 e) ↔ supported check_2acedd4bc502_22 e :=
  review_iff check_2acedd4bc502_22 e
example : tests check_2acedd4bc502_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第三十三条（节选）　投标人资格条件不符合国家有关规定和招标文件要求的，或者不按照要求对投标文件进行澄清和说明的，评标委员会可以否决其投标。
条件授权分支核对
-/
def check_2acedd4bc502_33 : Rule := ⟨"投标人资格条件不符合国家有关规定和招标文件要求的，或者不按照要求对投标文件进行澄清和说明的", .caseFact, "评标委员会", .permission, "否决其投标"⟩
theorem rule_2acedd4bc502_33 (e : Evidence) :
    favorable (review check_2acedd4bc502_33 e) ↔ supported check_2acedd4bc502_33 e :=
  review_iff check_2acedd4bc502_33 e
example : tests check_2acedd4bc502_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第三十四条（节选）　评标委员会根据本条例第三十二条、第三十三条规定否决不合格投标或者认定为废标后，有效投标不足三个的，可以否决全部投标。
条件授权分支核对
-/
def check_2acedd4bc502_34 : Rule := ⟨"评标委员会根据本条例第三十二条、第三十三条规定否决不合格投标或者认定为废标后，有效投标不足三个的", .caseFact, "", .permission, "否决全部投标"⟩
theorem rule_2acedd4bc502_34 (e : Evidence) :
    favorable (review check_2acedd4bc502_34 e) ↔ supported check_2acedd4bc502_34 e :=
  review_iff check_2acedd4bc502_34 e
example : tests check_2acedd4bc502_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第五十四条（节选）　旅馆业经营者允许旅行社在其经营场所设立分社或者服务网点的，应当查验旅行社相关许可文件，并要求旅行社在营业场所张贴、悬挂相关许可、登记证件。
条件履责分支核对
-/
def check_4c578a87a59e_54 : Rule := ⟨"旅馆业经营者允许旅行社在其经营场所设立分社或者服务网点的", .caseFact, "", .duty, "查验旅行社相关许可文件，并要求旅行社在营业场所张贴、悬挂相关许可、登记证件"⟩
theorem rule_4c578a87a59e_54 (e : Evidence) :
    favorable (review check_4c578a87a59e_54 e) ↔ supported check_4c578a87a59e_54 e :=
  review_iff check_4c578a87a59e_54 e
example : tests check_4c578a87a59e_54 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第三十二条（节选）　组织残疾人、老年人等社会成员参加选举的，应当在场地、设施、材料提供方面充分考虑其无障碍需求，根据需要提供盲文、大字选票。
条件履责分支核对
-/
def check_79c697495497_32 : Rule := ⟨"组织残疾人、老年人等社会成员参加选举的", .caseFact, "", .duty, "在场地、设施、材料提供方面充分考虑其无障碍需求，根据需要提供盲文、大字选票"⟩
theorem rule_79c697495497_32 (e : Evidence) :
    favorable (review check_79c697495497_32 e) ↔ supported check_79c697495497_32 e :=
  review_iff check_79c697495497_32 e
example : tests check_79c697495497_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第五十八条（节选）　未成年人合法权益受到侵犯，相关组织和个人未代为提起诉讼的，人民检察院可以督促、支持其提起诉讼，并提供法律咨询、协助申请法律援助、协助收集证据、协助申请减免案件受理费等帮助；
条件授权分支核对
-/
def check_1885527c062b_58 : Rule := ⟨"未成年人合法权益受到侵犯，相关组织和个人未代为提起诉讼的", .caseFact, "人民检察院", .permission, "督促、支持其提起诉讼，并提供法律咨询、协助申请法律援助、协助收集证据、协助申请减免案件受理费等帮助"⟩
theorem rule_1885527c062b_58 (e : Evidence) :
    favorable (review check_1885527c062b_58 e) ↔ supported check_1885527c062b_58 e :=
  review_iff check_1885527c062b_58 e
example : tests check_1885527c062b_58 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第三十一条（节选）　开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌植被，降低或者丧失原有水土保持功能的，生产建设单位应当按照国家规定缴纳水土保持补偿费。
条件履责分支核对
-/
def check_59c897e1fced_31 : Rule := ⟨"开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌植被，降低或者丧失原有水土保持功能的", .caseFact, "生产建设单位", .duty, "按照国家规定缴纳水土保持补偿费"⟩
theorem rule_59c897e1fced_31 (e : Evidence) :
    favorable (review check_59c897e1fced_31 e) ↔ supported check_59c897e1fced_31 e :=
  review_iff check_59c897e1fced_31 e
example : tests check_59c897e1fced_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第六十七条（节选）　水务部门在制定水资源利用规划或者进行水资源调配时，应当统筹考虑再生水与地表水、地下水的利用，在保障城乡居民生活用水的基础上，统筹兼顾生态环境、工业、农业用水。
当时履责分支核对
-/
def check_c07088b7d566_67 : Rule := ⟨"水务部门在制定水资源利用规划或者进行水资源调配时", .atEvent, "", .duty, "统筹考虑再生水与地表水、地下水的利用，在保障城乡居民生活用水的基础上，统筹兼顾生态环境、工业、农业用水"⟩
theorem rule_c07088b7d566_67 (e : Evidence) :
    favorable (review check_c07088b7d566_67 e) ↔ supported check_c07088b7d566_67 e :=
  review_iff check_c07088b7d566_67 e
example : tests check_c07088b7d566_67 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第七十一条（节选）　跨河流调配水资源的，应当充分论证，统筹兼顾水资源利用和水污染防治的需要，防止对生态环境产生不利影响。
条件履责分支核对
-/
def check_c07088b7d566_71 : Rule := ⟨"跨河流调配水资源的", .caseFact, "", .duty, "充分论证，统筹兼顾水资源利用和水污染防治的需要，防止对生态环境产生不利影响"⟩
theorem rule_c07088b7d566_71 (e : Evidence) :
    favorable (review check_c07088b7d566_71 e) ↔ supported check_c07088b7d566_71 e :=
  review_iff check_c07088b7d566_71 e
example : tests check_c07088b7d566_71 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第五十六条（节选）　本市制定涉及永定河的地方性法规、政府规章、重大政策以及编制相关规划时，应当加强与流域上下游地区的沟通协作，推动机制制度、监管措施等相协调。
当时履责分支核对
-/
def check_a1d28a3cc3d7_56 : Rule := ⟨"本市制定涉及永定河的地方性法规、政府规章、重大政策以及编制相关规划时", .atEvent, "", .duty, "加强与流域上下游地区的沟通协作，推动机制制度、监管措施等相协调"⟩
theorem rule_a1d28a3cc3d7_56 (e : Evidence) :
    favorable (review check_a1d28a3cc3d7_56 e) ↔ supported check_a1d28a3cc3d7_56 e :=
  review_iff check_a1d28a3cc3d7_56 e
example : tests check_a1d28a3cc3d7_56 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第三十一条（节选）　利用河湖进行开发利用活动，法律、行政法规设立了行政许可的，必须报有管辖权的水行政主管部门批准；
条件履责分支核对
-/
def check_67ba9cb96090_31 : Rule := ⟨"利用河湖进行开发利用活动，法律、行政法规设立了行政许可的", .caseFact, "", .duty, "报有管辖权的水行政主管部门批准"⟩
theorem rule_67ba9cb96090_31 (e : Evidence) :
    favorable (review check_67ba9cb96090_31 e) ↔ supported check_67ba9cb96090_31 e :=
  review_iff check_67ba9cb96090_31 e
example : tests check_67ba9cb96090_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第十四条（节选）　公诉人出庭公诉的案件，被告人因经济困难或者其他原因没有委托辩护人，人民法院为被告人指定辩护时，法律援助机构应当提供法律援助。
当时履责分支核对
-/
def check_6e07009da71d_14 : Rule := ⟨"公诉人出庭公诉的案件，被告人因经济困难或者其他原因没有委托辩护人，人民法院为被告人指定辩护时", .atEvent, "法律援助机构", .duty, "提供法律援助"⟩
theorem rule_6e07009da71d_14 (e : Evidence) :
    favorable (review check_6e07009da71d_14 e) ↔ supported check_6e07009da71d_14 e :=
  review_iff check_6e07009da71d_14 e
example : tests check_6e07009da71d_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第三十六条（节选）　设置永久性测量标志，需要依法使用土地或者在建筑物上建设永久性测量标志的，有关单位或者个人不得干扰和阻挠。
条件禁令分支核对
-/
def check_c48ba73bd3a9_36 : Rule := ⟨"设置永久性测量标志，需要依法使用土地或者在建筑物上建设永久性测量标志的", .caseFact, "有关单位或者个人", .ban, "干扰和阻挠"⟩
theorem rule_c48ba73bd3a9_36 (e : Evidence) :
    favorable (review check_c48ba73bd3a9_36 e) ↔ supported check_c48ba73bd3a9_36 e :=
  review_iff check_c48ba73bd3a9_36 e
example : tests check_c48ba73bd3a9_36 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第十六条（节选）　新开发建设项目的土地使用权划拨、出让前，住房和城乡建设主管部门应当就物业管理区域的划分提出意见，纳入区域规划综合实施方案、土地出让合同或者划拨文件，并向社会公布。
事前履责分支核对
-/
def check_f6387d871123_16 : Rule := ⟨"新开发建设项目的土地使用权划拨、出让前", .before, "住房和城乡建设主管部门", .duty, "就物业管理区域的划分提出意见，纳入区域规划综合实施方案、土地出让合同或者划拨文件，并向社会公布"⟩
theorem rule_f6387d871123_16 (e : Evidence) :
    favorable (review check_f6387d871123_16 e) ↔ supported check_f6387d871123_16 e :=
  review_iff check_f6387d871123_16 e
example : tests check_f6387d871123_16 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第四十八条（节选）　一个任期内，出现业主委员会委员经递补人数仍不足总数的二分之一等无法正常履行职责的情形，或者业主委员会拒不履行职责的，物业所在地的居民委员会、村民委员会或者街道办事处、乡镇人民政府应当组织召开业主大会临时会议，重新选举业主委员会。
条件履责分支核对
-/
def check_f6387d871123_48 : Rule := ⟨"一个任期内，出现业主委员会委员经递补人数仍不足总数的二分之一等无法正常履行职责的情形，或者业主委员会拒不履行职责的", .caseFact, "物业所在地的居民委员会、村民委员会或者街道办事处、乡镇人民政府", .duty, "组织召开业主大会临时会议，重新选举业主委员会"⟩
theorem rule_f6387d871123_48 (e : Evidence) :
    favorable (review check_f6387d871123_48 e) ↔ supported check_f6387d871123_48 e :=
  review_iff check_f6387d871123_48 e
example : tests check_f6387d871123_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第八十二条（节选）　国家实施专项维修资金制度之前的未售公房，没有专项维修资金的，产权单位应当按照规定建立并足额交纳专项维修资金。
条件履责分支核对
-/
def check_f6387d871123_82 : Rule := ⟨"国家实施专项维修资金制度之前的未售公房，没有专项维修资金的", .caseFact, "产权单位", .duty, "按照规定建立并足额交纳专项维修资金"⟩
theorem rule_f6387d871123_82 (e : Evidence) :
    favorable (review check_f6387d871123_82 e) ↔ supported check_f6387d871123_82 e :=
  review_iff check_f6387d871123_82 e
example : tests check_f6387d871123_82 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第三十四条（节选）　企业事业单位、社会组织不依法履行知识产权保护义务，造成不良影响的，知识产权保护管理部门可以对其法定代表人或者主要负责人进行约谈，督促整改。
条件授权分支核对
-/
def check_37cf4ece56e5_34 : Rule := ⟨"企业事业单位、社会组织不依法履行知识产权保护义务，造成不良影响的", .caseFact, "知识产权保护管理部门", .permission, "对其法定代表人或者主要负责人进行约谈，督促整改"⟩
theorem rule_37cf4ece56e5_34 (e : Evidence) :
    favorable (review check_37cf4ece56e5_34 e) ↔ supported check_37cf4ece56e5_34 e :=
  review_iff check_37cf4ece56e5_34 e
example : tests check_37cf4ece56e5_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第三十二条（节选）　生产经营者申请注销种子生产经营许可证，且不违反法律法规规定的，农业农村、园林绿化部门应当办理种子生产经营许可证注销手续，并予以公告。
条件履责分支核对
-/
def check_ea7d5f1b9db0_32 : Rule := ⟨"生产经营者申请注销种子生产经营许可证，且不违反法律法规规定的", .caseFact, "农业农村、园林绿化部门", .duty, "办理种子生产经营许可证注销手续，并予以公告"⟩
theorem rule_ea7d5f1b9db0_32 (e : Evidence) :
    favorable (review check_ea7d5f1b9db0_32 e) ↔ supported check_ea7d5f1b9db0_32 e :=
  review_iff check_ea7d5f1b9db0_32 e
example : tests check_ea7d5f1b9db0_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第二十五条（节选）　居住区、居住小区附属绿化工程竣工后，建设单位应当制作绿地平面图标牌，在居住区、居住小区的显著位置进行永久公示。
事后履责分支核对
-/
def check_0073d439641f_25 : Rule := ⟨"居住区、居住小区附属绿化工程竣工后", .after, "建设单位", .duty, "制作绿地平面图标牌，在居住区、居住小区的显著位置进行永久公示"⟩
theorem rule_0073d439641f_25 (e : Evidence) :
    favorable (review check_0073d439641f_25 e) ↔ supported check_0073d439641f_25 e :=
  review_iff check_0073d439641f_25 e
example : tests check_0073d439641f_25 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第五十四条（节选）　村民委员会、居民委员会发现本区域内违反本条例行为的，应当予以制止或者向有关部门报告。
条件履责分支核对
-/
def check_0073d439641f_54 : Rule := ⟨"村民委员会、居民委员会发现本区域内违反本条例行为的", .caseFact, "", .duty, "予以制止或者向有关部门报告"⟩
theorem rule_0073d439641f_54 (e : Evidence) :
    favorable (review check_0073d439641f_54 e) ↔ supported check_0073d439641f_54 e :=
  review_iff check_0073d439641f_54 e
example : tests check_0073d439641f_54 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第二十二条（节选）　供水管网超过使用年限或者工艺、材质不合格的，市、区人民政府应当制定改造计划，组织供水单位、物业服务人、用水户等有关单位和个人实施。
条件履责分支核对
-/
def check_a06122e15e49_22 : Rule := ⟨"供水管网超过使用年限或者工艺、材质不合格的", .caseFact, "市、区人民政府", .duty, "制定改造计划，组织供水单位、物业服务人、用水户等有关单位和个人实施"⟩
theorem rule_a06122e15e49_22 (e : Evidence) :
    favorable (review check_a06122e15e49_22 e) ↔ supported check_a06122e15e49_22 e :=
  review_iff check_a06122e15e49_22 e
example : tests check_a06122e15e49_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第十七条（节选）　对因见义勇为牺牲或者致残丧失劳动能力的人员，其家属没有生活来源的，所在区人民政府应当采取帮助其家庭成员就业等增加收入的措施解决。
条件履责分支核对
-/
def check_3a47361a5cba_17 : Rule := ⟨"对因见义勇为牺牲或者致残丧失劳动能力的人员，其家属没有生活来源的", .caseFact, "所在区人民政府", .duty, "采取帮助其家庭成员就业等增加收入的措施解决"⟩
theorem rule_3a47361a5cba_17 (e : Evidence) :
    favorable (review check_3a47361a5cba_17 e) ↔ supported check_3a47361a5cba_17 e :=
  review_iff check_3a47361a5cba_17 e
example : tests check_3a47361a5cba_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第四十七条（节选）　集体合同双方经协商变更集体合同相关内容的，应当按照本条例第四十六条的规定报送劳动保障行政部门。
条件履责分支核对
-/
def check_6c4a53bd9021_47 : Rule := ⟨"集体合同双方经协商变更集体合同相关内容的", .caseFact, "", .duty, "按照本条例第四十六条的规定报送劳动保障行政部门"⟩
theorem rule_6c4a53bd9021_47 (e : Evidence) :
    favorable (review check_6c4a53bd9021_47 e) ↔ supported check_6c4a53bd9021_47 e :=
  review_iff check_6c4a53bd9021_47 e
example : tests check_6c4a53bd9021_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
