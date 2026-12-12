import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第十条（节选）　企业利用自身优势和创新能力参与制定国际技术标准、国家技术标准和行业技术标准经费不足的，可以向当地科技行政管理部门申请科技三项费用资助。
条件许可行为
-/
def check_e5b6c16f48c5_10 : Rule := ⟨.may, some "企业利用自身优势和创新能力参与制定国际技术标准、国家技术标准和行业技术标准经费不足的", none, "向当地科技行政管理部门申请科技三项费用资助"⟩
theorem rule_e5b6c16f48c5_10 (x : Request) :
    basis check_e5b6c16f48c5_10 x = .allowed ↔ established check_e5b6c16f48c5_10 x :=
  basis_iff check_e5b6c16f48c5_10 x
example : tests check_e5b6c16f48c5_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第二十八条（节选）　不愿协商或者协商不成的，企业可以申请科技或者工商行政管理部门处理；
条件许可行为
-/
def check_e5b6c16f48c5_28 : Rule := ⟨.may, some "不愿协商或者协商不成的", some "企业", "申请科技或者工商行政管理部门处理"⟩
theorem rule_e5b6c16f48c5_28 (x : Request) :
    basis check_e5b6c16f48c5_28 x = .allowed ↔ established check_e5b6c16f48c5_28 x :=
  basis_iff check_e5b6c16f48c5_28 x
example : tests check_e5b6c16f48c5_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市促进企业科技进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c4f795d72
原文节选
第三十二条（节选）　企业对有关行政管理部门的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_e5b6c16f48c5_32 : Rule := ⟨.may, some "企业对有关行政管理部门的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_e5b6c16f48c5_32 (x : Request) :
    basis check_e5b6c16f48c5_32 x = .allowed ↔ established check_e5b6c16f48c5_32 x :=
  basis_iff check_e5b6c16f48c5_32 x
example : tests check_e5b6c16f48c5_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第二十一条（节选）　景区经营企业可以以经营权或者门票收入等进行合法融资。
主体许可行为
-/
def check_7d91180beef9_21 : Rule := ⟨.may, none, some "景区经营企业", "以经营权或者门票收入等进行合法融资"⟩
theorem rule_7d91180beef9_21 (x : Request) :
    basis check_7d91180beef9_21 x = .allowed ↔ established check_7d91180beef9_21 x :=
  basis_iff check_7d91180beef9_21 x
example : tests check_7d91180beef9_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第四十四条（节选）　旅游经营者可以依法成立或者加入旅游行业组织。
主体许可行为
-/
def check_7d91180beef9_44 : Rule := ⟨.may, none, some "旅游经营者", "依法成立或者加入旅游行业组织"⟩
theorem rule_7d91180beef9_44 (x : Request) :
    basis check_7d91180beef9_44 x = .allowed ↔ established check_7d91180beef9_44 x :=
  basis_iff check_7d91180beef9_44 x
example : tests check_7d91180beef9_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第五十条（节选）　旅游经营者有权拒绝没有合法依据的行政检查、收费、处罚、集资、摊派、无偿服务等；
主体权利行使
-/
def check_7d91180beef9_50 : Rule := ⟨.right, none, some "旅游经营者", "拒绝没有合法依据的行政检查、收费、处罚、集资、摊派、无偿服务等"⟩
theorem rule_7d91180beef9_50 (x : Request) :
    basis check_7d91180beef9_50 x = .entitled ↔ established check_7d91180beef9_50 x :=
  basis_iff check_7d91180beef9_50 x
example : tests check_7d91180beef9_50 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第三十四条（节选）　当事人对行政机关的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_3a09da08384f_34 : Rule := ⟨.may, some "当事人对行政机关的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_3a09da08384f_34 (x : Request) :
    basis check_3a09da08384f_34 x = .allowed ↔ established check_3a09da08384f_34 x :=
  basis_iff check_3a09da08384f_34 x
example : tests check_3a09da08384f_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第十六条（节选）　各级农经管理部门和乡（镇）人民政府可以派代表列席集体经济组织成员会议或者成员代表会议。
主体许可行为
-/
def check_0ddfff664a6d_16 : Rule := ⟨.may, none, some "各级农经管理部门和乡（镇）人民政府", "派代表列席集体经济组织成员会议或者成员代表会议"⟩
theorem rule_0ddfff664a6d_16 (x : Request) :
    basis check_0ddfff664a6d_16 x = .allowed ↔ established check_0ddfff664a6d_16 x :=
  basis_iff check_0ddfff664a6d_16 x
example : tests check_0ddfff664a6d_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第三十六条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_0ddfff664a6d_36 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_0ddfff664a6d_36 (x : Request) :
    basis check_0ddfff664a6d_36 x = .allowed ↔ established check_0ddfff664a6d_36 x :=
  basis_iff check_0ddfff664a6d_36 x
example : tests check_0ddfff664a6d_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第二十五条（节选）　取得巡游出租汽车驾驶员证的，可以从事网约车营运服务；
条件许可行为
-/
def check_339beb2e424b_25 : Rule := ⟨.may, some "取得巡游出租汽车驾驶员证的", none, "从事网约车营运服务"⟩
theorem rule_339beb2e424b_25 (x : Request) :
    basis check_339beb2e424b_25 x = .allowed ↔ established check_339beb2e424b_25 x :=
  basis_iff check_339beb2e424b_25 x
example : tests check_339beb2e424b_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第九条（节选）　本市各级国家机关、政党、人民团体、社会组织和公民可以向常委会提出制定、修改或者废止法规的意见和建议。
主体许可行为
-/
def check_f42f8f9dbd44_9 : Rule := ⟨.may, none, some "本市各级国家机关、政党、人民团体、社会组织和公民", "向常委会提出制定、修改或者废止法规的意见和建议"⟩
theorem rule_f42f8f9dbd44_9 (x : Request) :
    basis check_f42f8f9dbd44_9 x = .allowed ↔ established check_f42f8f9dbd44_9 x :=
  basis_iff check_f42f8f9dbd44_9 x
example : tests check_f42f8f9dbd44_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第三十二条（节选）　对于材料不齐全或者不符合要求的，可以要求提案人补充完善材料。
条件许可行为
-/
def check_f42f8f9dbd44_32 : Rule := ⟨.may, some "对于材料不齐全或者不符合要求的", none, "要求提案人补充完善材料"⟩
theorem rule_f42f8f9dbd44_32 (x : Request) :
    basis check_f42f8f9dbd44_32 x = .allowed ↔ established check_f42f8f9dbd44_32 x :=
  basis_iff check_f42f8f9dbd44_32 x
example : tests check_f42f8f9dbd44_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abb6f423d32
原文节选
第四十八条（节选）　市政府、市监察委员会、市中级法院、市检察院和专门委员会以及各县（市、区）人大常委会可以书面向常委会提出法规解释的要求。
主体许可行为
-/
def check_f42f8f9dbd44_48 : Rule := ⟨.may, none, some "市政府、市监察委员会、市中级法院、市检察院和专门委员会以及各县（市、区）人大常委会", "书面向常委会提出法规解释的要求"⟩
theorem rule_f42f8f9dbd44_48 (x : Request) :
    basis check_f42f8f9dbd44_48 x = .allowed ↔ established check_f42f8f9dbd44_48 x :=
  basis_iff check_f42f8f9dbd44_48 x
example : tests check_f42f8f9dbd44_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第七十七条（节选）　不停止建设或者逾期不改正的，可以依法拆除。
条件许可行为
-/
def check_67ab0d795a1d_77 : Rule := ⟨.may, some "不停止建设或者逾期不改正的", none, "依法拆除"⟩
theorem rule_67ab0d795a1d_77 (x : Request) :
    basis check_67ab0d795a1d_77 x = .allowed ↔ established check_67ab0d795a1d_77 x :=
  basis_iff check_67ab0d795a1d_77 x
example : tests check_67ab0d795a1d_77 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第七十八条（节选）　县级以上人民政府可以责成有关部门或者镇人民政府采取查封施工现场、强制拆除等措施；
主体许可行为
-/
def check_67ab0d795a1d_78 : Rule := ⟨.may, none, some "县级以上人民政府", "责成有关部门或者镇人民政府采取查封施工现场、强制拆除等措施"⟩
theorem rule_67ab0d795a1d_78 (x : Request) :
    basis check_67ab0d795a1d_78 x = .allowed ↔ established check_67ab0d795a1d_78 x :=
  basis_iff check_67ab0d795a1d_78 x
example : tests check_67ab0d795a1d_78 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第三十二条（节选）　由于用户责任造成无法抄表计量的，供水单位可以在合同中约定计收水费的标准。
条件许可行为
-/
def check_8f7c494d0a49_32 : Rule := ⟨.may, some "由于用户责任造成无法抄表计量的", some "供水单位", "在合同中约定计收水费的标准"⟩
theorem rule_8f7c494d0a49_32 (x : Request) :
    basis check_8f7c494d0a49_32 x = .allowed ↔ established check_8f7c494d0a49_32 x :=
  basis_iff check_8f7c494d0a49_32 x
example : tests check_8f7c494d0a49_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第八条（节选）　公民、法人和其他组织有权对破坏、损坏等危害工业遗产的行为依法进行劝阻、举报。
主体权利行使
-/
def check_ea45c1d5c9d0_8 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对破坏、损坏等危害工业遗产的行为依法进行劝阻、举报"⟩
theorem rule_ea45c1d5c9d0_8 (x : Request) :
    basis check_ea45c1d5c9d0_8 x = .entitled ↔ established check_ea45c1d5c9d0_8 x :=
  basis_iff check_ea45c1d5c9d0_8 x
example : tests check_ea45c1d5c9d0_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第十四条（节选）　志愿服务组织可以根据志愿服务的内容为志愿者办理相应的人身保险。
主体许可行为
-/
def check_871dc37d252a_14 : Rule := ⟨.may, none, some "志愿服务组织", "根据志愿服务的内容为志愿者办理相应的人身保险"⟩
theorem rule_871dc37d252a_14 (x : Request) :
    basis check_871dc37d252a_14 x = .allowed ↔ established check_871dc37d252a_14 x :=
  basis_iff check_871dc37d252a_14 x
example : tests check_871dc37d252a_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第三十四条（节选）　冒用志愿服务组织的名义、标识和有关资料进行违法活动或者非公益性活动的，志愿服务组织有权要求有关机关依法追究其相应的法律责任。
条件权利行使
-/
def check_871dc37d252a_34 : Rule := ⟨.right, some "冒用志愿服务组织的名义、标识和有关资料进行违法活动或者非公益性活动的", some "志愿服务组织", "要求有关机关依法追究其相应的法律责任"⟩
theorem rule_871dc37d252a_34 (x : Request) :
    basis check_871dc37d252a_34 x = .entitled ↔ established check_871dc37d252a_34 x :=
  basis_iff check_871dc37d252a_34 x
example : tests check_871dc37d252a_34 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第二十三条（节选）　对于没有取得合法手续或者没有按照规定公示有关资料销售商品房的，可以向房地产主管部门投诉或者举报。
条件许可行为
-/
def check_988c0010ec3c_23 : Rule := ⟨.may, some "对于没有取得合法手续或者没有按照规定公示有关资料销售商品房的", none, "向房地产主管部门投诉或者举报"⟩
theorem rule_988c0010ec3c_23 (x : Request) :
    basis check_988c0010ec3c_23 x = .allowed ↔ established check_988c0010ec3c_23 x :=
  basis_iff check_988c0010ec3c_23 x
example : tests check_988c0010ec3c_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第二十三条（节选）　在查处违法的不文明行为时，行政执法人员有权要求违法行为人提供姓名、地址及联系电话等信息。
条件权利行使
-/
def check_0630051f09c8_23 : Rule := ⟨.right, some "在查处违法的不文明行为时", some "行政执法人员", "要求违法行为人提供姓名、地址及联系电话等信息"⟩
theorem rule_0630051f09c8_23 (x : Request) :
    basis check_0630051f09c8_23 x = .entitled ↔ established check_0630051f09c8_23 x :=
  basis_iff check_0630051f09c8_23 x
example : tests check_0630051f09c8_23 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第十二条（节选）　外方和香港、澳门、台湾方需要利用档案的，保存档案单位可以提供档案复制件。
条件许可行为
-/
def check_1ee9238dac74_12 : Rule := ⟨.may, some "外方和香港、澳门、台湾方需要利用档案的", some "保存档案单位", "提供档案复制件"⟩
theorem rule_1ee9238dac74_12 (x : Request) :
    basis check_1ee9238dac74_12 x = .allowed ↔ established check_1ee9238dac74_12 x :=
  basis_iff check_1ee9238dac74_12 x
example : tests check_1ee9238dac74_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第十八条（节选）　单位和个人可以利用已开放的档案。
主体许可行为
-/
def check_1ee9238dac74_18 : Rule := ⟨.may, none, some "单位和个人", "利用已开放的档案"⟩
theorem rule_1ee9238dac74_18 (x : Request) :
    basis check_1ee9238dac74_18 x = .allowed ↔ established check_1ee9238dac74_18 x :=
  basis_iff check_1ee9238dac74_18 x
example : tests check_1ee9238dac74_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第二十八条（节选）　当事人对档案行政管理部门作出的处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_1ee9238dac74_28 : Rule := ⟨.may, some "当事人对档案行政管理部门作出的处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_1ee9238dac74_28 (x : Request) :
    basis check_1ee9238dac74_28 x = .allowed ↔ established check_1ee9238dac74_28 x :=
  basis_iff check_1ee9238dac74_28 x
example : tests check_1ee9238dac74_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第八条（节选）　水行政主管部门有权参与工程的设计审查、施工监督和竣工验收。
主体权利行使
-/
def check_1e9999bb8be1_8 : Rule := ⟨.right, none, some "水行政主管部门", "参与工程的设计审查、施工监督和竣工验收"⟩
theorem rule_1e9999bb8be1_8 (x : Request) :
    basis check_1e9999bb8be1_8 x = .entitled ↔ established check_1e9999bb8be1_8 x :=
  basis_iff check_1e9999bb8be1_8 x
example : tests check_1e9999bb8be1_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第三十一条（节选）　唐山市人民政府可以根据本办法制定实施细则。
主体许可行为
-/
def check_1e9999bb8be1_31 : Rule := ⟨.may, none, some "唐山市人民政府", "根据本办法制定实施细则"⟩
theorem rule_1e9999bb8be1_31 (x : Request) :
    basis check_1e9999bb8be1_31 x = .allowed ↔ established check_1e9999bb8be1_31 x :=
  basis_iff check_1e9999bb8be1_31 x
example : tests check_1e9999bb8be1_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第十二条（节选）　配套设施设备能够分割并独立使用的，可以分别划定物业管理区域。
条件许可行为
-/
def check_25c00395baee_12 : Rule := ⟨.may, some "配套设施设备能够分割并独立使用的", none, "分别划定物业管理区域"⟩
theorem rule_25c00395baee_12 (x : Request) :
    basis check_25c00395baee_12 x = .allowed ↔ established check_25c00395baee_12 x :=
  basis_iff check_25c00395baee_12 x
example : tests check_25c00395baee_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第二十七条（节选）　首套房屋出售并交付使用满两年的，可以召开首次业主大会会议。
条件许可行为
-/
def check_25c00395baee_27 : Rule := ⟨.may, some "首套房屋出售并交付使用满两年的", none, "召开首次业主大会会议"⟩
theorem rule_25c00395baee_27 (x : Request) :
    basis check_25c00395baee_27 x = .allowed ↔ established check_25c00395baee_27 x :=
  basis_iff check_25c00395baee_27 x
example : tests check_25c00395baee_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第六十一条（节选）　业主欠交物业服务费的，物业服务人、业主委员会、物业管理委员会可以催告其在合理期限内支付；
条件许可行为
-/
def check_25c00395baee_61 : Rule := ⟨.may, some "业主欠交物业服务费的", some "物业服务人、业主委员会、物业管理委员会", "催告其在合理期限内支付"⟩
theorem rule_25c00395baee_61 (x : Request) :
    basis check_25c00395baee_61 x = .allowed ↔ established check_25c00395baee_61 x :=
  basis_iff check_25c00395baee_61 x
example : tests check_25c00395baee_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第六十六条（节选）　满足业主需要后仍有空余的，可以临时提供给物业管理区域外的其他人使用。
条件许可行为
-/
def check_25c00395baee_66 : Rule := ⟨.may, some "满足业主需要后仍有空余的", none, "临时提供给物业管理区域外的其他人使用"⟩
theorem rule_25c00395baee_66 (x : Request) :
    basis check_25c00395baee_66 x = .allowed ↔ established check_25c00395baee_66 x :=
  basis_iff check_25c00395baee_66 x
example : tests check_25c00395baee_66 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第八十七条（节选）　业主大会或者业主委员会作出的决定侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
条件许可行为
-/
def check_25c00395baee_87 : Rule := ⟨.may, some "业主大会或者业主委员会作出的决定侵害业主合法权益的", some "受侵害的业主", "请求人民法院予以撤销"⟩
theorem rule_25c00395baee_87 (x : Request) :
    basis check_25c00395baee_87 x = .allowed ↔ established check_25c00395baee_87 x :=
  basis_iff check_25c00395baee_87 x
example : tests check_25c00395baee_87 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文节选
第三十五条（节选）　相对人对具体行政行为不服的，可以依法申请复议或者提起行政诉讼；
条件许可行为
-/
def check_effd397e1e1c_35 : Rule := ⟨.may, some "相对人对具体行政行为不服的", none, "依法申请复议或者提起行政诉讼"⟩
theorem rule_effd397e1e1c_35 (x : Request) :
    basis check_effd397e1e1c_35 x = .allowed ↔ established check_effd397e1e1c_35 x :=
  basis_iff check_effd397e1e1c_35 x
example : tests check_effd397e1e1c_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第四十四条（节选）　有关机关可以依照国家规定向人民法院提起生态环境损害赔偿诉讼。
主体许可行为
-/
def check_f9474c35c808_44 : Rule := ⟨.may, none, some "有关机关", "依照国家规定向人民法院提起生态环境损害赔偿诉讼"⟩
theorem rule_f9474c35c808_44 (x : Request) :
    basis check_f9474c35c808_44 x = .allowed ↔ established check_f9474c35c808_44 x :=
  basis_iff check_f9474c35c808_44 x
example : tests check_f9474c35c808_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第四十五条（节选）　公民、法人和其他组织发现各级人民政府、生态环境主管部门和其他负有生态环境保护监督管理职责的部门不依法履行职责的，有权向其上级机关或者监察机关举报。
条件权利行使
-/
def check_f9474c35c808_45 : Rule := ⟨.right, some "公民、法人和其他组织发现各级人民政府、生态环境主管部门和其他负有生态环境保护监督管理职责的部门不依法履行职责的", none, "向其上级机关或者监察机关举报"⟩
theorem rule_f9474c35c808_45 (x : Request) :
    basis check_f9474c35c808_45 x = .entitled ↔ established check_f9474c35c808_45 x :=
  basis_iff check_f9474c35c808_45 x
example : tests check_f9474c35c808_45 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第四条（节选）　不具备上述条件的，可以以乡镇、街道或者村、社区为单位开展区域工资集体协商。
条件许可行为
-/
def check_eebbfd0624f9_4 : Rule := ⟨.may, some "不具备上述条件的", none, "以乡镇、街道或者村、社区为单位开展区域工资集体协商"⟩
theorem rule_eebbfd0624f9_4 (x : Request) :
    basis check_eebbfd0624f9_4 x = .allowed ↔ established check_eebbfd0624f9_4 x :=
  basis_iff check_eebbfd0624f9_4 x
example : tests check_eebbfd0624f9_4 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第三十六条（节选）　对逾期不改正的，可以向同级人民政府及其人力资源社会保障行政部门提出工会劳动法律监督处理建议书。
条件许可行为
-/
def check_eebbfd0624f9_36 : Rule := ⟨.may, some "对逾期不改正的", none, "向同级人民政府及其人力资源社会保障行政部门提出工会劳动法律监督处理建议书"⟩
theorem rule_eebbfd0624f9_36 (x : Request) :
    basis check_eebbfd0624f9_36 x = .allowed ↔ established check_eebbfd0624f9_36 x :=
  basis_iff check_eebbfd0624f9_36 x
example : tests check_eebbfd0624f9_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第四十条（节选）　对仲裁裁决不服的，可以依法向人民法院提起诉讼。
条件许可行为
-/
def check_eebbfd0624f9_40 : Rule := ⟨.may, some "对仲裁裁决不服的", none, "依法向人民法院提起诉讼"⟩
theorem rule_eebbfd0624f9_40 (x : Request) :
    basis check_eebbfd0624f9_40 x = .allowed ↔ established check_eebbfd0624f9_40 x :=
  basis_iff check_eebbfd0624f9_40 x
example : tests check_eebbfd0624f9_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第二十九条（节选）　公安机关在对未成年人进行矫治教育时，可以根据需要邀请学校、村（居）民委员会以及社会工作服务机构等社会组织参与。
条件许可行为
-/
def check_81ba530044de_29 : Rule := ⟨.may, some "公安机关在对未成年人进行矫治教育时", none, "根据需要邀请学校、村（居）民委员会以及社会工作服务机构等社会组织参与"⟩
theorem rule_81ba530044de_29 (x : Request) :
    basis check_81ba530044de_29 x = .allowed ↔ established check_81ba530044de_29 x :=
  basis_iff check_81ba530044de_29 x
example : tests check_81ba530044de_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
