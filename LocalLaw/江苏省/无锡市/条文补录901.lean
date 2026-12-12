import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第三十四条（节选）　因土地灭失、权利人放弃不动产权利、土地被国家依法征收或者被集体经济组织依法收回等情形致使不动产权利消灭的，当事人可以申请注销登记。
条件许可行为
-/
def check_adf5ac18c003_34 : Rule := ⟨.may, some "因土地灭失、权利人放弃不动产权利、土地被国家依法征收或者被集体经济组织依法收回等情形致使不动产权利消灭的", some "当事人", "申请注销登记"⟩
theorem rule_adf5ac18c003_34 (x : Request) :
    basis check_adf5ac18c003_34 x = .allowed ↔ established check_adf5ac18c003_34 x :=
  basis_iff check_adf5ac18c003_34 x
example : tests check_adf5ac18c003_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第三十五条（节选）　依法以承包方式在土地上从事种植业或者养殖业等生产活动的，可以申请土地承包经营权的首次登记。
条件许可行为
-/
def check_adf5ac18c003_35 : Rule := ⟨.may, some "依法以承包方式在土地上从事种植业或者养殖业等生产活动的", none, "申请土地承包经营权的首次登记"⟩
theorem rule_adf5ac18c003_35 (x : Request) :
    basis check_adf5ac18c003_35 x = .allowed ↔ established check_adf5ac18c003_35 x :=
  basis_iff check_adf5ac18c003_35 x
example : tests check_adf5ac18c003_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第三十七条（节选）　已经登记的土地承包经营权发生转移、变更或者消灭的，当事人可以向登记机构申请土地承包经营权转移、变更或者注销登记。
条件许可行为
-/
def check_adf5ac18c003_37 : Rule := ⟨.may, some "已经登记的土地承包经营权发生转移、变更或者消灭的", some "当事人", "向登记机构申请土地承包经营权转移、变更或者注销登记"⟩
theorem rule_adf5ac18c003_37 (x : Request) :
    basis check_adf5ac18c003_37 x = .allowed ↔ established check_adf5ac18c003_37 x :=
  basis_iff check_adf5ac18c003_37 x
example : tests check_adf5ac18c003_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第三十九条（节选）　已经登记的地役权发生转移、变更或者消灭的，当事人可以申请地役权转移、变更或者注销登记。
条件许可行为
-/
def check_adf5ac18c003_39 : Rule := ⟨.may, some "已经登记的地役权发生转移、变更或者消灭的", some "当事人", "申请地役权转移、变更或者注销登记"⟩
theorem rule_adf5ac18c003_39 (x : Request) :
    basis check_adf5ac18c003_39 x = .allowed ↔ established check_adf5ac18c003_39 x :=
  basis_iff check_adf5ac18c003_39 x
example : tests check_adf5ac18c003_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第四十五条（节选）　因主债权转让导致抵押权转让的，当事人可以申请抵押权转移登记。
条件许可行为
-/
def check_adf5ac18c003_45 : Rule := ⟨.may, some "因主债权转让导致抵押权转让的", some "当事人", "申请抵押权转移登记"⟩
theorem rule_adf5ac18c003_45 (x : Request) :
    basis check_adf5ac18c003_45 x = .allowed ↔ established check_adf5ac18c003_45 x :=
  basis_iff check_adf5ac18c003_45 x
example : tests check_adf5ac18c003_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第十九条（节选）　公民、法人或者其他组织发现产品质量违法行为的，有权向产品质量监督部门、工商行政管理部门及有关部门举报。
条件权利行使
-/
def check_c211ec5f449d_19 : Rule := ⟨.right, some "公民、法人或者其他组织发现产品质量违法行为的", none, "向产品质量监督部门、工商行政管理部门及有关部门举报"⟩
theorem rule_c211ec5f449d_19 (x : Request) :
    basis check_c211ec5f449d_19 x = .entitled ↔ established check_c211ec5f449d_19 x :=
  basis_iff check_c211ec5f449d_19 x
example : tests check_c211ec5f449d_19 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第四十条（节选）　当事人对具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_c211ec5f449d_40 : Rule := ⟨.may, some "当事人对具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_c211ec5f449d_40 (x : Request) :
    basis check_c211ec5f449d_40 x = .allowed ↔ established check_c211ec5f449d_40 x :=
  basis_iff check_c211ec5f449d_40 x
example : tests check_c211ec5f449d_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第四十八条（节选）　先予支付后，低空安全保障基金管理机构可以依法追偿。
条件许可行为
-/
def check_87fabaf35add_48 : Rule := ⟨.may, some "先予支付后", some "低空安全保障基金管理机构", "依法追偿"⟩
theorem rule_87fabaf35add_48 (x : Request) :
    basis check_87fabaf35add_48 x = .allowed ↔ established check_87fabaf35add_48 x :=
  basis_iff check_87fabaf35add_48 x
example : tests check_87fabaf35add_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第三十六条（节选）　供水企业可以委托其他单位代为抄录结算水表、收取水费。
主体许可行为
-/
def check_6c0c2b241c1d_36 : Rule := ⟨.may, none, some "供水企业", "委托其他单位代为抄录结算水表、收取水费"⟩
theorem rule_6c0c2b241c1d_36 (x : Request) :
    basis check_6c0c2b241c1d_36 x = .allowed ↔ established check_6c0c2b241c1d_36 x :=
  basis_iff check_6c0c2b241c1d_36 x
example : tests check_6c0c2b241c1d_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第三十七条（节选）　用户对水表准确度有异议的，可以申请校验。
条件许可行为
-/
def check_6c0c2b241c1d_37 : Rule := ⟨.may, some "用户对水表准确度有异议的", none, "申请校验"⟩
theorem rule_6c0c2b241c1d_37 (x : Request) :
    basis check_6c0c2b241c1d_37 x = .allowed ↔ established check_6c0c2b241c1d_37 x :=
  basis_iff check_6c0c2b241c1d_37 x
example : tests check_6c0c2b241c1d_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第十一条（节选）　行业协会可以通过收取会费、接受捐赠、开展服务或者承办法律、法规授权以及政府工作部门委托事项等途径筹措活动经费。
主体许可行为
-/
def check_67a330f6da48_11 : Rule := ⟨.may, none, some "行业协会", "通过收取会费、接受捐赠、开展服务或者承办法律、法规授权以及政府工作部门委托事项等途径筹措活动经费"⟩
theorem rule_67a330f6da48_11 (x : Request) :
    basis check_67a330f6da48_11 x = .allowed ↔ established check_67a330f6da48_11 x :=
  basis_iff check_67a330f6da48_11 x
example : tests check_67a330f6da48_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第二十一条（节选）　行业协会会员对行业协会实施行业规则、行业自律措施或者其他决定有异议的，可以提请行业协会进行复核或者依法提请政府有关工作部门处理。
条件许可行为
-/
def check_67a330f6da48_21 : Rule := ⟨.may, some "行业协会会员对行业协会实施行业规则、行业自律措施或者其他决定有异议的", none, "提请行业协会进行复核或者依法提请政府有关工作部门处理"⟩
theorem rule_67a330f6da48_21 (x : Request) :
    basis check_67a330f6da48_21 x = .allowed ↔ established check_67a330f6da48_21 x :=
  basis_iff check_67a330f6da48_21 x
example : tests check_67a330f6da48_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第六十条（节选）　专门委员会、常务委员会工作机构可以组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_277a9dd402aa_60 : Rule := ⟨.may, none, some "专门委员会、常务委员会工作机构", "组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_277a9dd402aa_60 (x : Request) :
    basis check_277a9dd402aa_60 x = .allowed ↔ established check_277a9dd402aa_60 x :=
  basis_iff check_277a9dd402aa_60 x
example : tests check_277a9dd402aa_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第八条（节选）　人大常委会会议期间，其组成人员可以依法提出对司法机关的质询案。
条件许可行为
-/
def check_1a3fe46da0c2_8 : Rule := ⟨.may, some "人大常委会会议期间", some "其组成人员", "依法提出对司法机关的质询案"⟩
theorem rule_1a3fe46da0c2_8 (x : Request) :
    basis check_1a3fe46da0c2_8 x = .allowed ↔ established check_1a3fe46da0c2_8 x :=
  basis_iff check_1a3fe46da0c2_8 x
example : tests check_1a3fe46da0c2_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第十三条（节选）　人大常委会可以组织对本级人民代表大会及其常务委员会选举、任命的司法机关工作人员进行任前法律知识考试。
主体许可行为
-/
def check_1a3fe46da0c2_13 : Rule := ⟨.may, none, some "人大常委会", "组织对本级人民代表大会及其常务委员会选举、任命的司法机关工作人员进行任前法律知识考试"⟩
theorem rule_1a3fe46da0c2_13 (x : Request) :
    basis check_1a3fe46da0c2_13 x = .allowed ↔ established check_1a3fe46da0c2_13 x :=
  basis_iff check_1a3fe46da0c2_13 x
example : tests check_1a3fe46da0c2_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文节选
第二十一条（节选）　用餐单位员工发现本单位向未取得集体用餐配送食品经营许可的生产经营者订购外送快餐的，有权向食品药品监督管理部门举报。
条件权利行使
-/
def check_4d530027a2df_21 : Rule := ⟨.right, some "用餐单位员工发现本单位向未取得集体用餐配送食品经营许可的生产经营者订购外送快餐的", none, "向食品药品监督管理部门举报"⟩
theorem rule_4d530027a2df_21 (x : Request) :
    basis check_4d530027a2df_21 x = .entitled ↔ established check_4d530027a2df_21 x :=
  basis_iff check_4d530027a2df_21 x
example : tests check_4d530027a2df_21 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第二十条（节选）　见义勇为行为人死亡且无近亲属的，县级市、区公安机关可以依照职权进行调查、核实并直接作出确认决定。
条件许可行为
-/
def check_58f8394d5e5b_20 : Rule := ⟨.may, some "见义勇为行为人死亡且无近亲属的", some "县级市、区公安机关", "依照职权进行调查、核实并直接作出确认决定"⟩
theorem rule_58f8394d5e5b_20 (x : Request) :
    basis check_58f8394d5e5b_20 x = .allowed ↔ established check_58f8394d5e5b_20 x :=
  basis_iff check_58f8394d5e5b_20 x
example : tests check_58f8394d5e5b_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第六十四条（节选）　任何单位和个人发现生产安全事故隐患或者违法行为的，可以通过政府公共服务热线或者网站、来信来访等方式向负有安全生产监督管理职责的部门报告或者举报。
条件许可行为
-/
def check_3f1138a69e6d_64 : Rule := ⟨.may, some "任何单位和个人发现生产安全事故隐患或者违法行为的", none, "通过政府公共服务热线或者网站、来信来访等方式向负有安全生产监督管理职责的部门报告或者举报"⟩
theorem rule_3f1138a69e6d_64 (x : Request) :
    basis check_3f1138a69e6d_64 x = .allowed ↔ established check_3f1138a69e6d_64 x :=
  basis_iff check_3f1138a69e6d_64 x
example : tests check_3f1138a69e6d_64 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文节选
第十一条（节选）　集会、游行、示威的负责人对主管机关不许可决定不服的，可以依法申请复议。
条件许可行为
-/
def check_f5dd9a29fb18_11 : Rule := ⟨.may, some "集会、游行、示威的负责人对主管机关不许可决定不服的", none, "依法申请复议"⟩
theorem rule_f5dd9a29fb18_11 (x : Request) :
    basis check_f5dd9a29fb18_11 x = .allowed ↔ established check_f5dd9a29fb18_11 x :=
  basis_iff check_f5dd9a29fb18_11 x
example : tests check_f5dd9a29fb18_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第二十一条（节选）　劳动者发现用人单位违反劳动法律、法规的，可以向工会及其劳动法律监督组织或者有关行政部门举报和投诉。
条件许可行为
-/
def check_1537a836cdbf_21 : Rule := ⟨.may, some "劳动者发现用人单位违反劳动法律、法规的", none, "向工会及其劳动法律监督组织或者有关行政部门举报和投诉"⟩
theorem rule_1537a836cdbf_21 (x : Request) :
    basis check_1537a836cdbf_21 x = .allowed ↔ established check_1537a836cdbf_21 x :=
  basis_iff check_1537a836cdbf_21 x
example : tests check_1537a836cdbf_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第四十四条（节选）　城市管理综合行政执法部门依法查处违法停车行为的，可以通过公安交通安全综合服务管理平台实施行政处罚。
条件许可行为
-/
def check_c19bf90261c5_44 : Rule := ⟨.may, some "城市管理综合行政执法部门依法查处违法停车行为的", none, "通过公安交通安全综合服务管理平台实施行政处罚"⟩
theorem rule_c19bf90261c5_44 (x : Request) :
    basis check_c19bf90261c5_44 x = .allowed ↔ established check_c19bf90261c5_44 x :=
  basis_iff check_c19bf90261c5_44 x
example : tests check_c19bf90261c5_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第五条（节选）　住房城乡建设、市政园林、人民防空等部门可以委托建设工程质量监督机构具体实施建设工程质量监督管理工作。
主体许可行为
-/
def check_baea46f1855e_5 : Rule := ⟨.may, none, some "住房城乡建设、市政园林、人民防空等部门", "委托建设工程质量监督机构具体实施建设工程质量监督管理工作"⟩
theorem rule_baea46f1855e_5 (x : Request) :
    basis check_baea46f1855e_5 x = .allowed ↔ established check_baea46f1855e_5 x :=
  basis_iff check_baea46f1855e_5 x
example : tests check_baea46f1855e_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第四十条（节选）　施工单位拒不改正的，可以要求暂停施工。
条件许可行为
-/
def check_baea46f1855e_40 : Rule := ⟨.may, some "施工单位拒不改正的", none, "要求暂停施工"⟩
theorem rule_baea46f1855e_40 (x : Request) :
    basis check_baea46f1855e_40 x = .allowed ↔ established check_baea46f1855e_40 x :=
  basis_iff check_baea46f1855e_40 x
example : tests check_baea46f1855e_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第三十三条（节选）　房屋安全责任人无力承担或者无法全部承担的，可以向房屋所在地的县级市、区人民政府提出救助申请。
条件许可行为
-/
def check_f073d67d341c_33 : Rule := ⟨.may, some "房屋安全责任人无力承担或者无法全部承担的", none, "向房屋所在地的县级市、区人民政府提出救助申请"⟩
theorem rule_f073d67d341c_33 (x : Request) :
    basis check_f073d67d341c_33 x = .allowed ↔ established check_f073d67d341c_33 x :=
  basis_iff check_f073d67d341c_33 x
example : tests check_f073d67d341c_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第四十六条（节选）　数据共享开放、流通交易、开发利用、安全治理等过程中产生争议的，可以提请数据主管部门协调解决。
条件许可行为
-/
def check_e2b87a45285a_46 : Rule := ⟨.may, some "数据共享开放、流通交易、开发利用、安全治理等过程中产生争议的", none, "提请数据主管部门协调解决"⟩
theorem rule_e2b87a45285a_46 (x : Request) :
    basis check_e2b87a45285a_46 x = .allowed ↔ established check_e2b87a45285a_46 x :=
  basis_iff check_e2b87a45285a_46 x
example : tests check_e2b87a45285a_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第二十六条（节选）　行政执法人员在查处列入重点治理清单的不文明行为时，有权要求行为人提供姓名、住址、联系方式等基本信息。
条件权利行使
-/
def check_f8e4ccbfedfb_26 : Rule := ⟨.right, some "行政执法人员在查处列入重点治理清单的不文明行为时", none, "要求行为人提供姓名、住址、联系方式等基本信息"⟩
theorem rule_f8e4ccbfedfb_26 (x : Request) :
    basis check_f8e4ccbfedfb_26 x = .entitled ↔ established check_f8e4ccbfedfb_26 x :=
  basis_iff check_f8e4ccbfedfb_26 x
example : tests check_f8e4ccbfedfb_26 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第二十七条（节选）　对不听劝阻的，可以向政府公共服务热线投诉举报。
条件许可行为
-/
def check_f8e4ccbfedfb_27 : Rule := ⟨.may, some "对不听劝阻的", none, "向政府公共服务热线投诉举报"⟩
theorem rule_f8e4ccbfedfb_27 (x : Request) :
    basis check_f8e4ccbfedfb_27 x = .allowed ↔ established check_f8e4ccbfedfb_27 x :=
  basis_iff check_f8e4ccbfedfb_27 x
example : tests check_f8e4ccbfedfb_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第四十八条（节选）　在公共场所大声喧哗的，公共场所的管理单位或者经营单位有权劝阻、制止；
条件权利行使
-/
def check_f8e4ccbfedfb_48 : Rule := ⟨.right, some "在公共场所大声喧哗的", some "公共场所的管理单位或者经营单位", "劝阻、制止"⟩
theorem rule_f8e4ccbfedfb_48 (x : Request) :
    basis check_f8e4ccbfedfb_48 x = .entitled ↔ established check_f8e4ccbfedfb_48 x :=
  basis_iff check_f8e4ccbfedfb_48 x
example : tests check_f8e4ccbfedfb_48 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第四十九条（节选）　国家机关工作人员因实施列入重点治理清单的不文明行为受到行政处罚且拒不履行处罚决定的，作出处罚决定的机关可以将有关情况告知其所在单位。
条件许可行为
-/
def check_f8e4ccbfedfb_49 : Rule := ⟨.may, some "国家机关工作人员因实施列入重点治理清单的不文明行为受到行政处罚且拒不履行处罚决定的", some "作出处罚决定的机关", "将有关情况告知其所在单位"⟩
theorem rule_f8e4ccbfedfb_49 (x : Request) :
    basis check_f8e4ccbfedfb_49 x = .allowed ↔ established check_f8e4ccbfedfb_49 x :=
  basis_iff check_f8e4ccbfedfb_49 x
example : tests check_f8e4ccbfedfb_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第三十一条（节选）　单位或者个人对各级各类档案馆拒绝提供利用档案有异议的，可以向同级档案行政管理部门或者有关主管部门申诉。
条件许可行为
-/
def check_494774c1e335_31 : Rule := ⟨.may, some "单位或者个人对各级各类档案馆拒绝提供利用档案有异议的", none, "向同级档案行政管理部门或者有关主管部门申诉"⟩
theorem rule_494774c1e335_31 (x : Request) :
    basis check_494774c1e335_31 x = .allowed ↔ established check_494774c1e335_31 x :=
  basis_iff check_494774c1e335_31 x
example : tests check_494774c1e335_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文节选
第十五条（节选）　任何单位和个人有权对水土保持违法行为进行劝阻、制止和举报。
主体权利行使
-/
def check_75a4bf7afca4_15 : Rule := ⟨.right, none, some "任何单位和个人", "对水土保持违法行为进行劝阻、制止和举报"⟩
theorem rule_75a4bf7afca4_15 (x : Request) :
    basis check_75a4bf7afca4_15 x = .entitled ↔ established check_75a4bf7afca4_15 x :=
  basis_iff check_75a4bf7afca4_15 x
example : tests check_75a4bf7afca4_15 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第五十七条（节选）　负有水生态环境监督管理职责的部门有权依法对污染环境、破坏生态等的企业事业单位和其他生产经营者以及生态环境技术服务机构等进行现场检查。
主体权利行使
-/
def check_163d6b0a7b41_57 : Rule := ⟨.right, none, some "负有水生态环境监督管理职责的部门", "依法对污染环境、破坏生态等的企业事业单位和其他生产经营者以及生态环境技术服务机构等进行现场检查"⟩
theorem rule_163d6b0a7b41_57 (x : Request) :
    basis check_163d6b0a7b41_57 x = .entitled ↔ established check_163d6b0a7b41_57 x :=
  basis_iff check_163d6b0a7b41_57 x
example : tests check_163d6b0a7b41_57 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第六十五条（节选）　经磋商达成生态环境损害赔偿协议的，当事人可以向人民法院申请司法确认；
条件许可行为
-/
def check_163d6b0a7b41_65 : Rule := ⟨.may, some "经磋商达成生态环境损害赔偿协议的", some "当事人", "向人民法院申请司法确认"⟩
theorem rule_163d6b0a7b41_65 (x : Request) :
    basis check_163d6b0a7b41_65 x = .allowed ↔ established check_163d6b0a7b41_65 x :=
  basis_iff check_163d6b0a7b41_65 x
example : tests check_163d6b0a7b41_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第二十二条（节选）　市以及有条件的县级市、区人民政府可以采取给予补助等方式支持合同节水管理项目。
主体许可行为
-/
def check_27c77244cd8b_22 : Rule := ⟨.may, none, some "市以及有条件的县级市、区人民政府", "采取给予补助等方式支持合同节水管理项目"⟩
theorem rule_27c77244cd8b_22 (x : Request) :
    basis check_27c77244cd8b_22 x = .allowed ↔ established check_27c77244cd8b_22 x :=
  basis_iff check_27c77244cd8b_22 x
example : tests check_27c77244cd8b_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第八条（节选）　任何单位和个人有权对破坏河道及其配套工程、危害河道水生态环境的行为进行劝阻、制止和举报。
主体权利行使
-/
def check_5aba2b9d4b26_8 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏河道及其配套工程、危害河道水生态环境的行为进行劝阻、制止和举报"⟩
theorem rule_5aba2b9d4b26_8 (x : Request) :
    basis check_5aba2b9d4b26_8 x = .entitled ↔ established check_5aba2b9d4b26_8 x :=
  basis_iff check_5aba2b9d4b26_8 x
example : tests check_5aba2b9d4b26_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第三十八条（节选）　大中专院校学生在校期间参加献血或者捐献造血干细胞的，学校可以给予奖励和优待。
条件许可行为
-/
def check_9dd445fd9ce9_38 : Rule := ⟨.may, some "大中专院校学生在校期间参加献血或者捐献造血干细胞的", some "学校", "给予奖励和优待"⟩
theorem rule_9dd445fd9ce9_38 (x : Request) :
    basis check_9dd445fd9ce9_38 x = .allowed ↔ established check_9dd445fd9ce9_38 x :=
  basis_iff check_9dd445fd9ce9_38 x
example : tests check_9dd445fd9ce9_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第二十九条（节选）　住宅小区电梯需要改造、修理、更新的，可以按照规定申请使用住宅专项维修资金。
条件许可行为
-/
def check_899c1a097606_29 : Rule := ⟨.may, some "住宅小区电梯需要改造、修理、更新的", none, "按照规定申请使用住宅专项维修资金"⟩
theorem rule_899c1a097606_29 (x : Request) :
    basis check_899c1a097606_29 x = .allowed ↔ established check_899c1a097606_29 x :=
  basis_iff check_899c1a097606_29 x
example : tests check_899c1a097606_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第十七条（节选）　单位和个人发现群众聚集公共场所、群众聚集活动存在安全隐患的，有权向所在地人民政府或者公安机关报告。
条件权利行使
-/
def check_db966d46a0bc_17 : Rule := ⟨.right, some "单位和个人发现群众聚集公共场所、群众聚集活动存在安全隐患的", none, "向所在地人民政府或者公安机关报告"⟩
theorem rule_db966d46a0bc_17 (x : Request) :
    basis check_db966d46a0bc_17 x = .entitled ↔ established check_db966d46a0bc_17 x :=
  basis_iff check_db966d46a0bc_17 x
example : tests check_db966d46a0bc_17 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第二十五条（节选）　科技成果完成单位可以规定或者与科技人员约定奖励和报酬的方式、数额和时限。
主体许可行为
-/
def check_89eadd110cc4_25 : Rule := ⟨.may, none, some "科技成果完成单位", "规定或者与科技人员约定奖励和报酬的方式、数额和时限"⟩
theorem rule_89eadd110cc4_25 (x : Request) :
    basis check_89eadd110cc4_25 x = .allowed ↔ established check_89eadd110cc4_25 x :=
  basis_iff check_89eadd110cc4_25 x
example : tests check_89eadd110cc4_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第二十五条（节选）　精神障碍社区康复机构可以依托残疾人之家、基层医疗卫生机构、托养机构等进行建设。
主体许可行为
-/
def check_e19c0cc1029a_25 : Rule := ⟨.may, none, some "精神障碍社区康复机构", "依托残疾人之家、基层医疗卫生机构、托养机构等进行建设"⟩
theorem rule_e19c0cc1029a_25 (x : Request) :
    basis check_e19c0cc1029a_25 x = .allowed ↔ established check_e19c0cc1029a_25 x :=
  basis_iff check_e19c0cc1029a_25 x
example : tests check_e19c0cc1029a_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
