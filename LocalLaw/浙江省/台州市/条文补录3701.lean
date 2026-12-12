import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第七条（节选）　各级国家机关在履行职责过程中，应当普及企业信用知识，加强企业信用教育。
期间履责分支核对
-/
def check_e1917e0f8ae2_7 : Rule := ⟨"各级国家机关在履行职责过程中", .during, "", .duty, "普及企业信用知识，加强企业信用教育"⟩
theorem rule_e1917e0f8ae2_7 (e : Evidence) :
    favorable (review check_e1917e0f8ae2_7 e) ↔ supported check_e1917e0f8ae2_7 e :=
  review_iff check_e1917e0f8ae2_7 e
example : tests check_e1917e0f8ae2_7 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第十九条（节选）　各级国家机关制定、修改、废除规范性文件或者作出决策涉及企业的，应当听取有关企业和行业协会的意见、建议，科学评估对各类企业、行业信用建设可能产生的影响。
条件履责分支核对
-/
def check_e1917e0f8ae2_19 : Rule := ⟨"各级国家机关制定、修改、废除规范性文件或者作出决策涉及企业的", .caseFact, "", .duty, "听取有关企业和行业协会的意见、建议，科学评估对各类企业、行业信用建设可能产生的影响"⟩
theorem rule_e1917e0f8ae2_19 (e : Evidence) :
    favorable (review check_e1917e0f8ae2_19 e) ↔ supported check_e1917e0f8ae2_19 e :=
  review_iff check_e1917e0f8ae2_19 e
example : tests check_e1917e0f8ae2_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《台州市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c565239e0827
原文节选
第二十三条（节选）　各级行政机关在办理适用信用承诺制的行政许可事项时，申请企业承诺符合审批条件并提交有关材料的，应当予以即时办理。
条件履责分支核对
-/
def check_e1917e0f8ae2_23 : Rule := ⟨"各级行政机关在办理适用信用承诺制的行政许可事项时，申请企业承诺符合审批条件并提交有关材料的", .caseFact, "", .duty, "予以即时办理"⟩
theorem rule_e1917e0f8ae2_23 (e : Evidence) :
    favorable (review check_e1917e0f8ae2_23 e) ↔ supported check_e1917e0f8ae2_23 e :=
  review_iff check_e1917e0f8ae2_23 e
example : tests check_e1917e0f8ae2_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第八条（节选）　以欺骗、贿赂等不正当手段取得共富工坊认定，或者取得共富工坊认定后出现不符合有关标准规范或者具体认定条件的，县（市、区）共富工坊主管部门应当会同相关单位取消认定结果，并及时向社会公布。
条件履责分支核对
-/
def check_b7a5371a28f7_8 : Rule := ⟨"以欺骗、贿赂等不正当手段取得共富工坊认定，或者取得共富工坊认定后出现不符合有关标准规范或者具体认定条件的", .caseFact, "县（市、区）共富工坊主管部门", .duty, "会同相关单位取消认定结果，并及时向社会公布"⟩
theorem rule_b7a5371a28f7_8 (e : Evidence) :
    favorable (review check_b7a5371a28f7_8 e) ↔ supported check_b7a5371a28f7_8 e :=
  review_iff check_b7a5371a28f7_8 e
example : tests check_b7a5371a28f7_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第三十八条（节选）　拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_53d701852949_38 : Rule := ⟨"拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_53d701852949_38 (e : Evidence) :
    favorable (review check_53d701852949_38 e) ↔ supported check_53d701852949_38 e :=
  review_iff check_53d701852949_38 e
example : tests check_53d701852949_38 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第五十四条（节选）　国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与宪法、法律、行政法规和省的地方性法规相抵触，或者与本市其他地方性法规不协调，或者不适应新的形势要求的，可以向市人民代表大会常务委员会提出修改和废止的意见、建议。
条件授权分支核对
-/
def check_53d701852949_54 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与宪法、法律、行政法规和省的地方性法规相抵触，或者与本市其他地方性法规不协调，或者不适应新的形势要求的", .caseFact, "", .permission, "向市人民代表大会常务委员会提出修改和废止的意见、建议"⟩
theorem rule_53d701852949_54 (e : Evidence) :
    favorable (review check_53d701852949_54 e) ↔ supported check_53d701852949_54 e :=
  review_iff check_53d701852949_54 e
example : tests check_53d701852949_54 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第二十三条（节选）　开通初期运营前，城市轨道交通建设单位应当向城市轨道交通运营单位提供安全保护区平面图，并设置保护区提示或者警示标志。
事前履责分支核对
-/
def check_b709531ec42e_23 : Rule := ⟨"开通初期运营前", .before, "城市轨道交通建设单位", .duty, "向城市轨道交通运营单位提供安全保护区平面图，并设置保护区提示或者警示标志"⟩
theorem rule_b709531ec42e_23 (e : Evidence) :
    favorable (review check_b709531ec42e_23 e) ↔ supported check_b709531ec42e_23 e :=
  review_iff check_b709531ec42e_23 e
example : tests check_b709531ec42e_23 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第十二条（节选）　已经确定为一个物业管理区域，且物业管理区域内的配套设施设备和物业服务用房无法独立分割的，不得划定为多个物业管理区域。
条件禁令分支核对
-/
def check_2a6797460486_12 : Rule := ⟨"已经确定为一个物业管理区域，且物业管理区域内的配套设施设备和物业服务用房无法独立分割的", .caseFact, "", .ban, "划定为多个物业管理区域"⟩
theorem rule_2a6797460486_12 (e : Evidence) :
    favorable (review check_2a6797460486_12 e) ↔ supported check_2a6797460486_12 e :=
  review_iff check_2a6797460486_12 e
example : tests check_2a6797460486_12 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第十一条（节选）　单一家庭自用的电梯，未经特种设备检验机构监督检验或者监督检验不合格的，不得改作公共使用。
条件禁令分支核对
-/
def check_8fe19cdc3d45_11 : Rule := ⟨"单一家庭自用的电梯，未经特种设备检验机构监督检验或者监督检验不合格的", .caseFact, "", .ban, "改作公共使用"⟩
theorem rule_8fe19cdc3d45_11 (e : Evidence) :
    favorable (review check_8fe19cdc3d45_11 e) ↔ supported check_8fe19cdc3d45_11 e :=
  review_iff check_8fe19cdc3d45_11 e
example : tests check_8fe19cdc3d45_11 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《台州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
原文节选
第十六条（节选）　企业人员在校企合作中取得的教育教学成果，符合规定条件的，可以认定为技术或者科研成果。
条件授权分支核对
-/
def check_1893699d781c_16 : Rule := ⟨"企业人员在校企合作中取得的教育教学成果，符合规定条件的", .caseFact, "", .permission, "认定为技术或者科研成果"⟩
theorem rule_1893699d781c_16 (e : Evidence) :
    favorable (review check_1893699d781c_16 e) ↔ supported check_1893699d781c_16 e :=
  review_iff check_1893699d781c_16 e
example : tests check_1893699d781c_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第十四条（节选）　涉及保护范围内和建设控制地带的建设活动，临海市自然资源和规划部门依法核发建设项目用地预审与选址意见书、提出规划条件或者核定规划要求前，应当征求临海市文物行政部门的意见。
事前履责分支核对
-/
def check_898bf84f1a66_14 : Rule := ⟨"涉及保护范围内和建设控制地带的建设活动，临海市自然资源和规划部门依法核发建设项目用地预审与选址意见书、提出规划条件或者核定规划要求前", .before, "", .duty, "征求临海市文物行政部门的意见"⟩
theorem rule_898bf84f1a66_14 (e : Evidence) :
    favorable (review check_898bf84f1a66_14 e) ↔ supported check_898bf84f1a66_14 e :=
  review_iff check_898bf84f1a66_14 e
example : tests check_898bf84f1a66_14 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
