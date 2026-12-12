import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第四十条（节选）　代表视察时，可以向被视察单位提出建议、批评和意见，但不直接处理问题。
当时授权分支核对
-/
def check_271db2382d6f_40 : Rule := ⟨"代表视察时", .atEvent, "", .permission, "向被视察单位提出建议、批评和意见，但不直接处理问题"⟩
theorem rule_271db2382d6f_40 (e : Evidence) :
    favorable (review check_271db2382d6f_40 e) ↔ supported check_271db2382d6f_40 e :=
  review_iff check_271db2382d6f_40 e
example : tests check_271db2382d6f_40 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第十九条（节选）　市人民政府向市人民代表大会或者常务委员会提出地方性法规案，在提请审议前，应当对涉及地方性法规草案的不同意见协调一致。
事前履责分支核对
-/
def check_6d9f1df4566d_19 : Rule := ⟨"市人民政府向市人民代表大会或者常务委员会提出地方性法规案，在提请审议前", .before, "", .duty, "对涉及地方性法规草案的不同意见协调一致"⟩
theorem rule_6d9f1df4566d_19 (e : Evidence) :
    favorable (review check_6d9f1df4566d_19 e) ↔ supported check_6d9f1df4566d_19 e :=
  review_iff check_6d9f1df4566d_19 e
example : tests check_6d9f1df4566d_19 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第三十三条（节选）　有关的专门委员会或者常务委员会有关工作机构审查地方性法规案时，应当邀请有关的专门委员会和有关部门成员列席会议，发表意见。
当时履责分支核对
-/
def check_6d9f1df4566d_33 : Rule := ⟨"有关的专门委员会或者常务委员会有关工作机构审查地方性法规案时", .atEvent, "", .duty, "邀请有关的专门委员会和有关部门成员列席会议，发表意见"⟩
theorem rule_6d9f1df4566d_33 (e : Evidence) :
    favorable (review check_6d9f1df4566d_33 e) ↔ supported check_6d9f1df4566d_33 e :=
  review_iff check_6d9f1df4566d_33 e
example : tests check_6d9f1df4566d_33 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第十一条（节选）　常务委员会分组会议审议议案或者有关工作报告时，应当通知有关部门派人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_225dcff0277c_11 : Rule := ⟨"常务委员会分组会议审议议案或者有关工作报告时", .atEvent, "", .duty, "通知有关部门派人到会，听取意见，回答询问"⟩
theorem rule_225dcff0277c_11 (e : Evidence) :
    favorable (review check_225dcff0277c_11 e) ↔ supported check_225dcff0277c_11 e :=
  review_iff check_225dcff0277c_11 e
example : tests check_225dcff0277c_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第四十七条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
当时履责分支核对
-/
def check_c55ad1cb84af_47 : Rule := ⟨"如遇票数相等不能确定当选人时", .atEvent, "", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_c55ad1cb84af_47 (e : Evidence) :
    favorable (review check_c55ad1cb84af_47 e) ↔ supported check_c55ad1cb84af_47 e :=
  review_iff check_c55ad1cb84af_47 e
example : tests check_c55ad1cb84af_47 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第九条（节选）　新建、改建、扩建的建设项目，在再生水管网覆盖范围内具备使用条件的，应当建设再生水利用设施；
条件履责分支核对
-/
def check_f939f8f6d0f4_9 : Rule := ⟨"新建、改建、扩建的建设项目，在再生水管网覆盖范围内具备使用条件的", .caseFact, "", .duty, "建设再生水利用设施"⟩
theorem rule_f939f8f6d0f4_9 (e : Evidence) :
    favorable (review check_f939f8f6d0f4_9 e) ↔ supported check_f939f8f6d0f4_9 e :=
  review_iff check_f939f8f6d0f4_9 e
example : tests check_f939f8f6d0f4_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第十二条（节选）　因城乡建设确需拆除博物馆，或者改变其功能、用途的，应当依照有关法律、行政法规的规定重建或者迁建。
条件履责分支核对
-/
def check_088866b86a31_12 : Rule := ⟨"因城乡建设确需拆除博物馆，或者改变其功能、用途的", .caseFact, "", .duty, "依照有关法律、行政法规的规定重建或者迁建"⟩
theorem rule_088866b86a31_12 (e : Evidence) :
    favorable (review check_088866b86a31_12 e) ↔ supported check_088866b86a31_12 e :=
  review_iff check_088866b86a31_12 e
example : tests check_088866b86a31_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第十一条（节选）　市、旗县人民政府组织编制的总体规划，在报上一级人民政府审批前，应当先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理。
事前履责分支核对
-/
def check_24cb41f81f3e_11 : Rule := ⟨"市、旗县人民政府组织编制的总体规划，在报上一级人民政府审批前", .before, "", .duty, "先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理"⟩
theorem rule_24cb41f81f3e_11 (e : Evidence) :
    favorable (review check_24cb41f81f3e_11 e) ↔ supported check_24cb41f81f3e_11 e :=
  review_iff check_24cb41f81f3e_11 e
example : tests check_24cb41f81f3e_11 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第三十二条（节选）　按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供土地使用权的，建设单位或者个人在报送有关部门批准或者核准前，应当向城乡规划主管部门申请核发建设项目选址意见书。
事前履责分支核对
-/
def check_24cb41f81f3e_32 : Rule := ⟨"按照国家规定需要有关部门批准或者核准的建设项目，以划拨方式提供土地使用权的，建设单位或者个人在报送有关部门批准或者核准前", .before, "", .duty, "向城乡规划主管部门申请核发建设项目选址意见书"⟩
theorem rule_24cb41f81f3e_32 (e : Evidence) :
    favorable (review check_24cb41f81f3e_32 e) ↔ supported check_24cb41f81f3e_32 e :=
  review_iff check_24cb41f81f3e_32 e
example : tests check_24cb41f81f3e_32 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第十条（节选）　现有中小学、幼儿园用地面积未达到本条例规定标准的，在城市建设改造时，规划行政主管部门应当根据中小学、幼儿园建设的需要统筹预留学校用地。
当时履责分支核对
-/
def check_c2c3829f3f39_10 : Rule := ⟨"现有中小学、幼儿园用地面积未达到本条例规定标准的，在城市建设改造时", .atEvent, "规划行政主管部门", .duty, "根据中小学、幼儿园建设的需要统筹预留学校用地"⟩
theorem rule_c2c3829f3f39_10 (e : Evidence) :
    favorable (review check_c2c3829f3f39_10 e) ↔ supported check_c2c3829f3f39_10 e :=
  review_iff check_c2c3829f3f39_10 e
example : tests check_c2c3829f3f39_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第十七条（节选）　城市供水水源不能满足城市供水需求的，市人民政府水行政主管部门应当及时调整，保证城市供水需求。
条件履责分支核对
-/
def check_b3d531296679_17 : Rule := ⟨"城市供水水源不能满足城市供水需求的", .caseFact, "市人民政府水行政主管部门", .duty, "及时调整，保证城市供水需求"⟩
theorem rule_b3d531296679_17 (e : Evidence) :
    favorable (review check_b3d531296679_17 e) ↔ supported check_b3d531296679_17 e :=
  review_iff check_b3d531296679_17 e
example : tests check_b3d531296679_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第四十八条（节选）　新建、改建、扩建工程，对水压要求超过供水水压的，建设单位或者产权单位应当配套建设二次供水设施。
条件履责分支核对
-/
def check_b3d531296679_48 : Rule := ⟨"新建、改建、扩建工程，对水压要求超过供水水压的", .caseFact, "建设单位或者产权单位", .duty, "配套建设二次供水设施"⟩
theorem rule_b3d531296679_48 (e : Evidence) :
    favorable (review check_b3d531296679_48 e) ↔ supported check_b3d531296679_48 e :=
  review_iff check_b3d531296679_48 e
example : tests check_b3d531296679_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第八条（节选）　城市绿地系统规划报批前，编制部门应当将规划草案予以公示，并采取论证会、听证会或者其他形式征求有关部门、社会公众和专家的意见。
事前履责分支核对
-/
def check_e4c762e9c138_8 : Rule := ⟨"城市绿地系统规划报批前", .before, "编制部门", .duty, "将规划草案予以公示，并采取论证会、听证会或者其他形式征求有关部门、社会公众和专家的意见"⟩
theorem rule_e4c762e9c138_8 (e : Evidence) :
    favorable (review check_e4c762e9c138_8 e) ↔ supported check_e4c762e9c138_8 e :=
  review_iff check_e4c762e9c138_8 e
example : tests check_e4c762e9c138_8 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第八条（节选）　市和旗县区人民政府在编制土地利用总体规划和城乡规划时，应当单独编制基本菜田建设规划，明确布局安排、数量指标和质量要求。
当时履责分支核对
-/
def check_e87c20c9ba9e_8 : Rule := ⟨"市和旗县区人民政府在编制土地利用总体规划和城乡规划时", .atEvent, "", .duty, "单独编制基本菜田建设规划，明确布局安排、数量指标和质量要求"⟩
theorem rule_e87c20c9ba9e_8 (e : Evidence) :
    favorable (review check_e87c20c9ba9e_8 e) ↔ supported check_e87c20c9ba9e_8 e :=
  review_iff check_e87c20c9ba9e_8 e
example : tests check_e87c20c9ba9e_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第二十三条（节选）　新建、改建或者扩建工程项目，可能对基本菜田保护区造成环境影响的，应当依法向环境保护行政主管部门报批环境影响评价文件。
条件履责分支核对
-/
def check_e87c20c9ba9e_23 : Rule := ⟨"新建、改建或者扩建工程项目，可能对基本菜田保护区造成环境影响的", .caseFact, "", .duty, "依法向环境保护行政主管部门报批环境影响评价文件"⟩
theorem rule_e87c20c9ba9e_23 (e : Evidence) :
    favorable (review check_e87c20c9ba9e_23 e) ↔ supported check_e87c20c9ba9e_23 e :=
  review_iff check_e87c20c9ba9e_23 e
example : tests check_e87c20c9ba9e_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第八条（节选）　市、旗县区人民政府在制定产业、投资、财政、金融及其区域发展等政策时，应当与促进就业政策协调联动，提高发展的就业带动力。
当时履责分支核对
-/
def check_b867e2a67988_8 : Rule := ⟨"市、旗县区人民政府在制定产业、投资、财政、金融及其区域发展等政策时", .atEvent, "", .duty, "与促进就业政策协调联动，提高发展的就业带动力"⟩
theorem rule_b867e2a67988_8 (e : Evidence) :
    favorable (review check_b867e2a67988_8 e) ↔ supported check_b867e2a67988_8 e :=
  review_iff check_b867e2a67988_8 e
example : tests check_b867e2a67988_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第十五条（节选）　招标人对已发出的资格预审文件、招标文件进行必要的澄清或者修改且澄清或者修改的内容可能影响资格预审申请文件或者投标文件编制的，应当在法定时限内，通过招标投标交易平台公告澄清或者修改的内容，并以有效方式通知所有已下载资格预审文件的申请人或者已下载招标文件的潜在投标人。
条件履责分支核对
-/
def check_ec59706402f5_15 : Rule := ⟨"招标人对已发出的资格预审文件、招标文件进行必要的澄清或者修改且澄清或者修改的内容可能影响资格预审申请文件或者投标文件编制的", .caseFact, "", .duty, "在法定时限内，通过招标投标交易平台公告澄清或者修改的内容，并以有效方式通知所有已下载资格预审文件的申请人或者已下载招标文件的潜在投标人"⟩
theorem rule_ec59706402f5_15 (e : Evidence) :
    favorable (review check_ec59706402f5_15 e) ↔ supported check_ec59706402f5_15 e :=
  review_iff check_ec59706402f5_15 e
example : tests check_ec59706402f5_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第二十条（节选）　投标人在招标文件规定的投标截止时间前，可以补充、修改或者撤回已提交的投标文件，以投标截止时间前最后一次提交成功的投标文件为准。
事前授权分支核对
-/
def check_ec59706402f5_20 : Rule := ⟨"投标人在招标文件规定的投标截止时间前", .before, "", .permission, "补充、修改或者撤回已提交的投标文件，以投标截止时间前最后一次提交成功的投标文件为准"⟩
theorem rule_ec59706402f5_20 (e : Evidence) :
    favorable (review check_ec59706402f5_20 e) ↔ supported check_ec59706402f5_20 e :=
  review_iff check_ec59706402f5_20 e
example : tests check_ec59706402f5_20 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第二十六条（节选）　在城市房屋拆迁中，盲人和重度肢残的被拆迁人选择产权调换的，应当安置方便残疾人居住的房屋。
条件履责分支核对
-/
def check_b0f34160bb11_26 : Rule := ⟨"在城市房屋拆迁中，盲人和重度肢残的被拆迁人选择产权调换的", .caseFact, "", .duty, "安置方便残疾人居住的房屋"⟩
theorem rule_b0f34160bb11_26 (e : Evidence) :
    favorable (review check_b0f34160bb11_26 e) ↔ supported check_b0f34160bb11_26 e :=
  review_iff check_b0f34160bb11_26 e
example : tests check_b0f34160bb11_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第十一条（节选）　市、旗县区人民政府自然资源主管部门供应城市建设用地时，应当明确海绵城市建设内容和指标要求，并将其纳入建设项目选址意见书或者建设用地规划条件书、建设用地规划许可证、建设工程规划许可证。
当时履责分支核对
-/
def check_ca3361116b48_11 : Rule := ⟨"市、旗县区人民政府自然资源主管部门供应城市建设用地时", .atEvent, "", .duty, "明确海绵城市建设内容和指标要求，并将其纳入建设项目选址意见书或者建设用地规划条件书、建设用地规划许可证、建设工程规划许可证"⟩
theorem rule_ca3361116b48_11 (e : Evidence) :
    favorable (review check_ca3361116b48_11 e) ↔ supported check_ca3361116b48_11 e :=
  review_iff check_ca3361116b48_11 e
example : tests check_ca3361116b48_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第十四条（节选）　因湿地生态保护等公共利益需要，造成湿地所有者或者使用者合法权益受到损害的，市、旗县区人民政府应当给予补偿。
条件履责分支核对
-/
def check_73999f8dd6fe_14 : Rule := ⟨"因湿地生态保护等公共利益需要，造成湿地所有者或者使用者合法权益受到损害的", .caseFact, "市、旗县区人民政府", .duty, "给予补偿"⟩
theorem rule_73999f8dd6fe_14 (e : Evidence) :
    favorable (review check_73999f8dd6fe_14 e) ↔ supported check_73999f8dd6fe_14 e :=
  review_iff check_73999f8dd6fe_14 e
example : tests check_73999f8dd6fe_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第二十二条（节选）　新建、改建、扩建的建设项目，在再生水管网覆盖范围内具备使用条件的，应当建设再生水利用设施；
条件履责分支核对
-/
def check_f1a076bad943_22 : Rule := ⟨"新建、改建、扩建的建设项目，在再生水管网覆盖范围内具备使用条件的", .caseFact, "", .duty, "建设再生水利用设施"⟩
theorem rule_f1a076bad943_22 (e : Evidence) :
    favorable (review check_f1a076bad943_22 e) ↔ supported check_f1a076bad943_22 e :=
  review_iff check_f1a076bad943_22 e
example : tests check_f1a076bad943_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
