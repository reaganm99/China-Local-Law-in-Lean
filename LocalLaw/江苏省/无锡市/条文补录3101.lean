import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第十二条（节选）　因法律关系复杂，难以确定权利人的，登记机构可以委托专业机构核查。
可选委托、授权及邀请
-/
def check_adf5ac18c003_12 : Rule := ⟨"因法律关系复杂，难以确定权利人的，登记机构", none, none, .entrust, "委托", "专业机构核查"⟩
theorem rule_adf5ac18c003_12 (e : Evidence) (c : Claim) :
    review check_adf5ac18c003_12 e c = .supported ↔ supported check_adf5ac18c003_12 e c :=
  supported_iff check_adf5ac18c003_12 e c
example : tests check_adf5ac18c003_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第十八条（节选）　依法取得国有建设用地使用权，可以申请国有建设用地使用权登记。
可选申请及提议
-/
def check_adf5ac18c003_18 : Rule := ⟨"依法取得国有建设用地使用权，", none, none, .request, "申请", "国有建设用地使用权登记"⟩
theorem rule_adf5ac18c003_18 (e : Evidence) (c : Claim) :
    review check_adf5ac18c003_18 e c = .supported ↔ supported check_adf5ac18c003_18 e c :=
  supported_iff check_adf5ac18c003_18 e c
example : tests check_adf5ac18c003_18 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第二十九条（节选）　依法取得集体建设用地使用权，可以申请集体建设用地使用权登记。
可选申请及提议
-/
def check_adf5ac18c003_29 : Rule := ⟨"依法取得集体建设用地使用权，", none, none, .request, "申请", "集体建设用地使用权登记"⟩
theorem rule_adf5ac18c003_29 (e : Evidence) (c : Claim) :
    review check_adf5ac18c003_29 e c = .supported ↔ supported check_adf5ac18c003_29 e c :=
  supported_iff check_adf5ac18c003_29 e c
example : tests check_adf5ac18c003_29 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第三十八条（节选）　按照约定设定地役权，当事人可以申请地役权首次登记。
可选申请及提议
-/
def check_adf5ac18c003_38 : Rule := ⟨"按照约定设定地役权，当事人", none, none, .request, "申请", "地役权首次登记"⟩
theorem rule_adf5ac18c003_38 (e : Evidence) (c : Claim) :
    review check_adf5ac18c003_38 e c = .supported ↔ supported check_adf5ac18c003_38 e c :=
  supported_iff check_adf5ac18c003_38 e c
example : tests check_adf5ac18c003_38 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第四十六条（节选）　因主债权消灭、抵押权人放弃抵押权、抵押权已经实现等情形致使抵押权消灭的，抵押权人可以申请抵押权注销登记。
可选申请及提议
-/
def check_adf5ac18c003_46 : Rule := ⟨"因主债权消灭、抵押权人放弃抵押权、抵押权已经实现等情形致使抵押权消灭的，抵押权人", none, none, .request, "申请", "抵押权注销登记"⟩
theorem rule_adf5ac18c003_46 (e : Evidence) (c : Claim) :
    review check_adf5ac18c003_46 e c = .supported ↔ supported check_adf5ac18c003_46 e c :=
  supported_iff check_adf5ac18c003_46 e c
example : tests check_adf5ac18c003_46 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第十三条（节选）　首席协商代表由法定代表人或者主要负责人担任，法定代表人或者主要负责人因故不能担任的，可以书面委托本企业其他负责人担任。
可选委托、授权及邀请
-/
def check_6678eb062d16_13 : Rule := ⟨"首席协商代表由法定代表人或者主要负责人担任，法定代表人或者主要负责人因故不能担任的，", none, some "书面", .entrust, "委托", "本企业其他负责人担任"⟩
theorem rule_6678eb062d16_13 (e : Evidence) (c : Claim) :
    review check_6678eb062d16_13 e c = .supported ↔ supported check_6678eb062d16_13 e c :=
  supported_iff check_6678eb062d16_13 e c
example : tests check_6678eb062d16_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第四十二条（节选）　协商不成的，任何一方都可以依法申请仲裁、提起诉讼。
可选申请及提议
-/
def check_6678eb062d16_42 : Rule := ⟨"协商不成的，任何一方都", none, some "依法", .request, "申请", "仲裁、提起诉讼"⟩
theorem rule_6678eb062d16_42 (e : Evidence) (c : Claim) :
    review check_6678eb062d16_42 e c = .supported ↔ supported check_6678eb062d16_42 e c :=
  supported_iff check_6678eb062d16_42 e c
example : tests check_6678eb062d16_42 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第四十三条（节选）　对社会投资的低风险工程建设项目，建设工程规划许可和施工许可可以合并办理。
可选办理方式
-/
def check_fdb5285a6d90_43 : Rule := ⟨"对社会投资的低风险工程建设项目，建设工程规划许可和施工许可", none, none, .method, "合并", "办理"⟩
theorem rule_fdb5285a6d90_43 (e : Evidence) (c : Claim) :
    review check_fdb5285a6d90_43 e c = .supported ↔ supported check_fdb5285a6d90_43 e c :=
  supported_iff check_fdb5285a6d90_43 e c
example : tests check_fdb5285a6d90_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第四十六条（节选）　各级人民政府可以根据实际情况委托第三方机构定期组织开展中小企业发展环境评估，
可选委托、授权及邀请
-/
def check_f3e718aa6b43_46 : Rule := ⟨"各级人民政府", none, some "根据实际情况", .entrust, "委托", "第三方机构定期组织开展中小企业发展环境评估"⟩
theorem rule_f3e718aa6b43_46 (e : Evidence) (c : Claim) :
    review check_f3e718aa6b43_46 e c = .supported ↔ supported check_f3e718aa6b43_46 e c :=
  supported_iff check_f3e718aa6b43_46 e c
example : tests check_f3e718aa6b43_46 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第五十八条（节选）　拒不卸（驳）载的，交通运输主管部门可以组织代为卸（驳）载，
可选组织及规划
-/
def check_583625fa1c80_58 : Rule := ⟨"拒不卸（驳）载的，交通运输主管部门", none, none, .organization, "组织", "代为卸（驳）载"⟩
theorem rule_583625fa1c80_58 (e : Evidence) (c : Claim) :
    review check_583625fa1c80_58 e c = .supported ↔ supported check_583625fa1c80_58 e c :=
  supported_iff check_583625fa1c80_58 e c
example : tests check_583625fa1c80_58 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第二十八条（节选）　车辆租赁服务经营企业与用户签订租赁合同时，可以要求用户提交有关证明或者证件，
可选申请及提议
-/
def check_75b813b18933_28 : Rule := ⟨"车辆租赁服务经营企业与用户签订租赁合同时，", none, none, .request, "要求", "用户提交有关证明或者证件"⟩
theorem rule_75b813b18933_28 (e : Evidence) (c : Claim) :
    review check_75b813b18933_28 e c = .supported ↔ supported check_75b813b18933_28 e c :=
  supported_iff check_75b813b18933_28 e c
example : tests check_75b813b18933_28 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第十四条（节选）　负责地方性法规起草的机关和联名提出地方性法规案的市人民代表大会代表或者常务委员会组成人员可以自行组织起草，
可选组织及规划
-/
def check_277a9dd402aa_14 : Rule := ⟨"负责地方性法规起草的机关和联名提出地方性法规案的市人民代表大会代表或者常务委员会组成人员", none, some "自行", .organization, "组织", "起草"⟩
theorem rule_277a9dd402aa_14 (e : Evidence) (c : Claim) :
    review check_277a9dd402aa_14 e c = .supported ↔ supported check_277a9dd402aa_14 e c :=
  supported_iff check_277a9dd402aa_14 e c
example : tests check_277a9dd402aa_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第二十四条（节选）　必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_277a9dd402aa_24 : Rule := ⟨"必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_277a9dd402aa_24 (e : Evidence) (c : Claim) :
    review check_277a9dd402aa_24 e c = .supported ↔ supported check_277a9dd402aa_24 e c :=
  supported_iff check_277a9dd402aa_24 e c
example : tests check_277a9dd402aa_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第三十条（节选）　有关专门委员会、常务委员会工作机构审议或者审查地方性法规案时，根据需要，可以要求有关机关、组织派有关负责人说明情况，
可选申请及提议
-/
def check_277a9dd402aa_30 : Rule := ⟨"有关专门委员会、常务委员会工作机构审议或者审查地方性法规案时，根据需要，", some "根据需要", none, .request, "要求", "有关机关、组织派有关负责人说明情况"⟩
theorem rule_277a9dd402aa_30 (e : Evidence) (c : Claim) :
    review check_277a9dd402aa_30 e c = .supported ↔ supported check_277a9dd402aa_30 e c :=
  supported_iff check_277a9dd402aa_30 e c
example : tests check_277a9dd402aa_30 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第三十八条（节选）　法律关系复杂或者存在重大意见分歧的法规草案，常务委员会可以召开专题立法协商会议，
可选议事与提交程序
-/
def check_277a9dd402aa_38 : Rule := ⟨"法律关系复杂或者存在重大意见分歧的法规草案，常务委员会", none, none, .convene, "召开", "专题立法协商会议"⟩
theorem rule_277a9dd402aa_38 (e : Evidence) (c : Claim) :
    review check_277a9dd402aa_38 e c = .supported ↔ supported check_277a9dd402aa_38 e c :=
  supported_iff check_277a9dd402aa_38 e c
example : tests check_277a9dd402aa_38 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第四十四条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_277a9dd402aa_44 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_277a9dd402aa_44 (e : Evidence) (c : Claim) :
    review check_277a9dd402aa_44 e c = .supported ↔ supported check_277a9dd402aa_44 e c :=
  supported_iff check_277a9dd402aa_44 e c
example : tests check_277a9dd402aa_44 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第四十五条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_277a9dd402aa_45 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_277a9dd402aa_45 (e : Evidence) (c : Claim) :
    review check_277a9dd402aa_45 e c = .supported ↔ supported check_277a9dd402aa_45 e c :=
  supported_iff check_277a9dd402aa_45 e c
example : tests check_277a9dd402aa_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第十条（节选）　人大常委会会议可以听取视察和执法检查情况报告，
可选议事与提交程序
-/
def check_1a3fe46da0c2_10 : Rule := ⟨"人大常委会会议", none, none, .convene, "听取", "视察和执法检查情况报告"⟩
theorem rule_1a3fe46da0c2_10 (e : Evidence) (c : Claim) :
    review check_1a3fe46da0c2_10 e c = .supported ↔ supported check_1a3fe46da0c2_10 e c :=
  supported_iff check_1a3fe46da0c2_10 e c
example : tests check_1a3fe46da0c2_10 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第二十一条（节选）　人大常委会对于秉公执法并在执法工作中有显著成绩的司法机关工作人员，可以决定授予地方荣誉称号。
可选决策程序
-/
def check_1a3fe46da0c2_21 : Rule := ⟨"人大常委会对于秉公执法并在执法工作中有显著成绩的司法机关工作人员，", none, none, .decision, "决定", "授予地方荣誉称号"⟩
theorem rule_1a3fe46da0c2_21 (e : Evidence) (c : Claim) :
    review check_1a3fe46da0c2_21 e c = .supported ↔ supported check_1a3fe46da0c2_21 e c :=
  supported_iff check_1a3fe46da0c2_21 e c
example : tests check_1a3fe46da0c2_21 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第九条（节选）　大型居民区可以设立分区。
可选组织及规划
-/
def check_38bfce2b8504_9 : Rule := ⟨"大型居民区", none, none, .organization, "设立", "分区"⟩
theorem rule_38bfce2b8504_9 (e : Evidence) (c : Claim) :
    review check_38bfce2b8504_9 e c = .supported ↔ supported check_38bfce2b8504_9 e c :=
  supported_iff check_38bfce2b8504_9 e c
example : tests check_38bfce2b8504_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第三十九条（节选）　其他地名可以根据实际需要和环境条件设置地名标志。
可选组织及规划
-/
def check_38bfce2b8504_39 : Rule := ⟨"其他地名", none, some "根据实际需要和环境条件", .organization, "设置", "地名标志"⟩
theorem rule_38bfce2b8504_39 (e : Evidence) (c : Claim) :
    review check_38bfce2b8504_39 e c = .supported ↔ supported check_38bfce2b8504_39 e c :=
  supported_iff check_38bfce2b8504_39 e c
example : tests check_38bfce2b8504_39 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第二十五条（节选）　自行补植有困难的，可以委托城市绿化行政主管部门或者专业绿化养护单位进行补植，
可选委托、授权及邀请
-/
def check_de93a6ce8d7a_25 : Rule := ⟨"自行补植有困难的，", none, none, .entrust, "委托", "城市绿化行政主管部门或者专业绿化养护单位进行补植"⟩
theorem rule_de93a6ce8d7a_25 (e : Evidence) (c : Claim) :
    review check_de93a6ce8d7a_25 e c = .supported ↔ supported check_de93a6ce8d7a_25 e c :=
  supported_iff check_de93a6ce8d7a_25 e c
example : tests check_de93a6ce8d7a_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第七十二条（节选）　未造成人员伤亡的一般事故，事故发生地县级市、区人民政府可以委托事故发生单位组织调查。
可选委托、授权及邀请
-/
def check_3f1138a69e6d_72 : Rule := ⟨"未造成人员伤亡的一般事故，事故发生地县级市、区人民政府", none, none, .entrust, "委托", "事故发生单位组织调查"⟩
theorem rule_3f1138a69e6d_72 (e : Evidence) (c : Claim) :
    review check_3f1138a69e6d_72 e c = .supported ↔ supported check_3f1138a69e6d_72 e c :=
  supported_iff check_3f1138a69e6d_72 e c
example : tests check_3f1138a69e6d_72 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第二十七条（节选）　在集中管理的建筑或者单位中，包含多个排水户的，产权单位或者管理单位可以申请统一办理排水许可证，
可选申请及提议
-/
def check_949201351e5f_27 : Rule := ⟨"在集中管理的建筑或者单位中，包含多个排水户的，产权单位或者管理单位", none, none, .request, "申请", "统一办理排水许可证"⟩
theorem rule_949201351e5f_27 (e : Evidence) (c : Claim) :
    review check_949201351e5f_27 e c = .supported ↔ supported check_949201351e5f_27 e c :=
  supported_iff check_949201351e5f_27 e c
example : tests check_949201351e5f_27 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第四十一条（节选）　承担文明行为促进工作职责的有关部门和单位，可以聘请文明行为劝导员、监督员，
可选委托、授权及邀请
-/
def check_f8e4ccbfedfb_41 : Rule := ⟨"承担文明行为促进工作职责的有关部门和单位，", none, none, .entrust, "聘请", "文明行为劝导员、监督员"⟩
theorem rule_f8e4ccbfedfb_41 (e : Evidence) (c : Claim) :
    review check_f8e4ccbfedfb_41 e c = .supported ↔ supported check_f8e4ccbfedfb_41 e c :=
  supported_iff check_f8e4ccbfedfb_41 e c
example : tests check_f8e4ccbfedfb_41 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文节选
第十一条（节选）　各级人民政府批准设立的各类开发区、园区、度假区等经济功能区，可以开展水土保持区域评估。
可选组织及规划
-/
def check_75a4bf7afca4_11 : Rule := ⟨"各级人民政府批准设立的各类开发区、园区、度假区等经济功能区，", none, none, .organization, "开展", "水土保持区域评估"⟩
theorem rule_75a4bf7afca4_11 (e : Evidence) (c : Claim) :
    review check_75a4bf7afca4_11 e c = .supported ↔ supported check_75a4bf7afca4_11 e c :=
  supported_iff check_75a4bf7afca4_11 e c
example : tests check_75a4bf7afca4_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第二十六条（节选）　海绵城市设施可以委托第三方运行维护。
可选委托、授权及邀请
-/
def check_7af869af640b_26 : Rule := ⟨"海绵城市设施", none, none, .entrust, "委托", "第三方运行维护"⟩
theorem rule_7af869af640b_26 (e : Evidence) (c : Claim) :
    review check_7af869af640b_26 e c = .supported ↔ supported check_7af869af640b_26 e c :=
  supported_iff check_7af869af640b_26 e c
example : tests check_7af869af640b_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第三十九条（节选）　保险人可以按照合同约定对保险标的的消防安全状况进行检查，
可选办理方式
-/
def check_93335003cc38_39 : Rule := ⟨"保险人", none, some "按照合同约定对保险标的的消防安全状况", .method, "进行", "检查"⟩
theorem rule_93335003cc38_39 (e : Evidence) (c : Claim) :
    review check_93335003cc38_39 e c = .supported ↔ supported check_93335003cc38_39 e c :=
  supported_iff check_93335003cc38_39 e c
example : tests check_93335003cc38_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第五十二条（节选）　造成人员死亡或者产生社会影响的一般及以上火灾事故，市、县级市、区人民政府依法组织调查处理的，可以授权消防救援机构组织实施。
可选委托、授权及邀请
-/
def check_93335003cc38_52 : Rule := ⟨"造成人员死亡或者产生社会影响的一般及以上火灾事故，市、县级市、区人民政府依法组织调查处理的，", none, none, .entrust, "授权", "消防救援机构组织实施"⟩
theorem rule_93335003cc38_52 (e : Evidence) (c : Claim) :
    review check_93335003cc38_52 e c = .supported ↔ supported check_93335003cc38_52 e c :=
  supported_iff check_93335003cc38_52 e c
example : tests check_93335003cc38_52 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第十条（节选）　划分为一个物业管理区域的分期开发建设项目，先期开发部分符合法定条件的，可以成立业主大会，
可选组织及规划
-/
def check_0ff0fc08b1af_10 : Rule := ⟨"划分为一个物业管理区域的分期开发建设项目，先期开发部分符合法定条件的，", none, none, .organization, "成立", "业主大会"⟩
theorem rule_0ff0fc08b1af_10 (e : Evidence) (c : Claim) :
    review check_0ff0fc08b1af_10 e c = .supported ↔ supported check_0ff0fc08b1af_10 e c :=
  supported_iff check_0ff0fc08b1af_10 e c
example : tests check_0ff0fc08b1af_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
