import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《吉林市中小学校校园校舍管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e
原文节选
第二十八条（节选）　当事人对处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_ee55bc2ed5d7_28 : Rule := ⟨.may, some "当事人对处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_ee55bc2ed5d7_28 (x : Request) :
    basis check_ee55bc2ed5d7_28 x = .allowed ↔ established check_ee55bc2ed5d7_28 x :=
  basis_iff check_ee55bc2ed5d7_28 x
example : tests check_ee55bc2ed5d7_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第三十一条（节选）　不同选举单位选出的代表可以酝酿、联合提出候选人。
主体许可行为
-/
def check_f5f90def05f0_31 : Rule := ⟨.may, none, some "不同选举单位选出的代表", "酝酿、联合提出候选人"⟩
theorem rule_f5f90def05f0_31 (x : Request) :
    basis check_f5f90def05f0_31 x = .allowed ↔ established check_f5f90def05f0_31 x :=
  basis_iff check_f5f90def05f0_31 x
example : tests check_f5f90def05f0_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第四十二条（节选）　特定问题调查委员会可以聘请有关专家参加调查和咨询工作。
主体许可行为
-/
def check_f5f90def05f0_42 : Rule := ⟨.may, none, some "特定问题调查委员会", "聘请有关专家参加调查和咨询工作"⟩
theorem rule_f5f90def05f0_42 (x : Request) :
    basis check_f5f90def05f0_42 x = .allowed ↔ established check_f5f90def05f0_42 x :=
  basis_iff check_f5f90def05f0_42 x
example : tests check_f5f90def05f0_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第四十五条（节选）　市人民代表大会会议对议案和有关报告进行审议时，代表可以向有关机关提出询问。
条件许可行为
-/
def check_f5f90def05f0_45 : Rule := ⟨.may, some "市人民代表大会会议对议案和有关报告进行审议时", some "代表", "向有关机关提出询问"⟩
theorem rule_f5f90def05f0_45 (x : Request) :
    basis check_f5f90def05f0_45 x = .allowed ↔ established check_f5f90def05f0_45 x :=
  basis_iff check_f5f90def05f0_45 x
example : tests check_f5f90def05f0_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第四十八条（节选）　市人民代表大会会议期间，代表有权对本级国家机关所管理的各方面工作提出建议、批评和意见。
条件权利行使
-/
def check_f5f90def05f0_48 : Rule := ⟨.right, some "市人民代表大会会议期间", some "代表", "对本级国家机关所管理的各方面工作提出建议、批评和意见"⟩
theorem rule_f5f90def05f0_48 (x : Request) :
    basis check_f5f90def05f0_48 x = .entitled ↔ established check_f5f90def05f0_48 x :=
  basis_iff check_f5f90def05f0_48 x
example : tests check_f5f90def05f0_48 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第四十八条（节选）　协商不成的，可以委托评估机构通过评估确定。
条件许可行为
-/
def check_8504fb5c92d5_48 : Rule := ⟨.may, some "协商不成的", none, "委托评估机构通过评估确定"⟩
theorem rule_8504fb5c92d5_48 (x : Request) :
    basis check_8504fb5c92d5_48 x = .allowed ↔ established check_8504fb5c92d5_48 x :=
  basis_iff check_8504fb5c92d5_48 x
example : tests check_8504fb5c92d5_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第六十一条（节选）　市、县（市）人民政府可以根据本级国民经济和社会发展状况予以调整并公布差价结算、临时安置费（含越冬采暖补助费）、停产停业损失补偿费、搬迁费、搬迁奖励、违约金等标准。
主体许可行为
-/
def check_8504fb5c92d5_61 : Rule := ⟨.may, none, some "市、县（市）人民政府", "根据本级国民经济和社会发展状况予以调整并公布差价结算、临时安置费（含越冬采暖补助费）、停产停业损失补偿费、搬迁费、搬迁奖励、违约金等标准"⟩
theorem rule_8504fb5c92d5_61 (x : Request) :
    basis check_8504fb5c92d5_61 x = .allowed ↔ established check_8504fb5c92d5_61 x :=
  basis_iff check_8504fb5c92d5_61 x
example : tests check_8504fb5c92d5_61 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第七十一条（节选）　吉林市人民政府可以根据经济和社会发展情况调整对被征收人的补助和奖励办法。
主体许可行为
-/
def check_8504fb5c92d5_71 : Rule := ⟨.may, none, some "吉林市人民政府", "根据经济和社会发展情况调整对被征收人的补助和奖励办法"⟩
theorem rule_8504fb5c92d5_71 (x : Request) :
    basis check_8504fb5c92d5_71 x = .allowed ↔ established check_8504fb5c92d5_71 x :=
  basis_iff check_8504fb5c92d5_71 x
example : tests check_8504fb5c92d5_71 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第十七条（节选）　由主席团、常务委员会或专门委员会提请的，可以直接提交会议审议。
条件许可行为
-/
def check_e18200e5f990_17 : Rule := ⟨.may, some "由主席团、常务委员会或专门委员会提请的", none, "直接提交会议审议"⟩
theorem rule_e18200e5f990_17 (x : Request) :
    basis check_e18200e5f990_17 x = .allowed ↔ established check_e18200e5f990_17 x :=
  basis_iff check_e18200e5f990_17 x
example : tests check_e18200e5f990_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第二十五条（节选）　主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_e18200e5f990_25 : Rule := ⟨.may, some "主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_e18200e5f990_25 (x : Request) :
    basis check_e18200e5f990_25 x = .allowed ↔ established check_e18200e5f990_25 x :=
  basis_iff check_e18200e5f990_25 x
example : tests check_e18200e5f990_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第二十八条（节选）　由主任会议或专门委员会提请的，可以直接提交会议审议。
条件许可行为
-/
def check_e18200e5f990_28 : Rule := ⟨.may, some "由主任会议或专门委员会提请的", none, "直接提交会议审议"⟩
theorem rule_e18200e5f990_28 (x : Request) :
    basis check_e18200e5f990_28 x = .allowed ↔ established check_e18200e5f990_28 x :=
  basis_iff check_e18200e5f990_28 x
example : tests check_e18200e5f990_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第五十五条（节选）　市人民代表大会有权改变或者撤销它的常务委员会制定的不适当的地方性法规。
主体权利行使
-/
def check_e18200e5f990_55 : Rule := ⟨.right, none, some "市人民代表大会", "改变或者撤销它的常务委员会制定的不适当的地方性法规"⟩
theorem rule_e18200e5f990_55 (x : Request) :
    basis check_e18200e5f990_55 x = .entitled ↔ established check_e18200e5f990_55 x :=
  basis_iff check_e18200e5f990_55 x
example : tests check_e18200e5f990_55 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第十六条（节选）　市人民政府可以在本市城市建成区设立一至二个犬只交易的场所。
主体许可行为
-/
def check_c3481f729050_16 : Rule := ⟨.may, none, some "市人民政府", "在本市城市建成区设立一至二个犬只交易的场所"⟩
theorem rule_c3481f729050_16 (x : Request) :
    basis check_c3481f729050_16 x = .allowed ↔ established check_c3481f729050_16 x :=
  basis_iff check_c3481f729050_16 x
example : tests check_c3481f729050_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第二十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_64316005f936_22 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_64316005f936_22 (x : Request) :
    basis check_64316005f936_22 x = .allowed ↔ established check_64316005f936_22 x :=
  basis_iff check_64316005f936_22 x
example : tests check_64316005f936_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第三十条（节选）　客运出租汽车管理执法人员在查处非法、违法经营行为时，可以采取合法有效的方式进行。
条件许可行为
-/
def check_0c7313950453_30 : Rule := ⟨.may, some "客运出租汽车管理执法人员在查处非法、违法经营行为时", none, "采取合法有效的方式进行"⟩
theorem rule_0c7313950453_30 (x : Request) :
    basis check_0c7313950453_30 x = .allowed ↔ established check_0c7313950453_30 x :=
  basis_iff check_0c7313950453_30 x
example : tests check_0c7313950453_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第三十五条（节选）　当事人对行政处罚不服的，可以依照法律、法规的有关规定申请行政复议或者向人民法院起诉。
条件许可行为
-/
def check_0c7313950453_35 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依照法律、法规的有关规定申请行政复议或者向人民法院起诉"⟩
theorem rule_0c7313950453_35 (x : Request) :
    basis check_0c7313950453_35 x = .allowed ↔ established check_0c7313950453_35 x :=
  basis_iff check_0c7313950453_35 x
example : tests check_0c7313950453_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第六十三条（节选）　当事人对处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_0ecadfda04d0_63 : Rule := ⟨.may, some "当事人对处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_0ecadfda04d0_63 (x : Request) :
    basis check_0ecadfda04d0_63 x = .allowed ↔ established check_0ecadfda04d0_63 x :=
  basis_iff check_0ecadfda04d0_63 x
example : tests check_0ecadfda04d0_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第十九条（节选）　单位和个人可以向人才服务机构申请寄存、托管人事档案。
主体许可行为
-/
def check_b19f1ba95a1e_19 : Rule := ⟨.may, none, some "单位和个人", "向人才服务机构申请寄存、托管人事档案"⟩
theorem rule_b19f1ba95a1e_19 (x : Request) :
    basis check_b19f1ba95a1e_19 x = .allowed ↔ established check_b19f1ba95a1e_19 x :=
  basis_iff check_b19f1ba95a1e_19 x
example : tests check_b19f1ba95a1e_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第二十八条（节选）　单位或者个人可以无偿利用其移交、捐赠、寄存在档案馆的档案。
主体许可行为
-/
def check_b19f1ba95a1e_28 : Rule := ⟨.may, none, some "单位或者个人", "无偿利用其移交、捐赠、寄存在档案馆的档案"⟩
theorem rule_b19f1ba95a1e_28 (x : Request) :
    basis check_b19f1ba95a1e_28 x = .allowed ↔ established check_b19f1ba95a1e_28 x :=
  basis_iff check_b19f1ba95a1e_28 x
example : tests check_b19f1ba95a1e_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第三十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_b19f1ba95a1e_34 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_b19f1ba95a1e_34 (x : Request) :
    basis check_b19f1ba95a1e_34 x = .allowed ↔ established check_b19f1ba95a1e_34 x :=
  basis_iff check_b19f1ba95a1e_34 x
example : tests check_b19f1ba95a1e_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第三十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_ccb04b3dc651_36 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_ccb04b3dc651_36 (x : Request) :
    basis check_ccb04b3dc651_36 x = .allowed ↔ established check_ccb04b3dc651_36 x :=
  basis_iff check_ccb04b3dc651_36 x
example : tests check_ccb04b3dc651_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第二十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_2db5647f2741_23 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_2db5647f2741_23 (x : Request) :
    basis check_2db5647f2741_23 x = .allowed ↔ established check_2db5647f2741_23 x :=
  basis_iff check_2db5647f2741_23 x
example : tests check_2db5647f2741_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第三十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_a3f4c0a03ef0_37 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_a3f4c0a03ef0_37 (x : Request) :
    basis check_a3f4c0a03ef0_37 x = .allowed ↔ established check_a3f4c0a03ef0_37 x :=
  basis_iff check_a3f4c0a03ef0_37 x
example : tests check_a3f4c0a03ef0_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第二十八条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_68580fe61262_28 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_68580fe61262_28 (x : Request) :
    basis check_68580fe61262_28 x = .allowed ↔ established check_68580fe61262_28 x :=
  basis_iff check_68580fe61262_28 x
example : tests check_68580fe61262_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第八十三条（节选）　投诉人对县（市）区物业行政主管部门处理不服的，可以向市物业行政主管部门投诉。
条件许可行为
-/
def check_eb7a7c354e0f_83 : Rule := ⟨.may, some "投诉人对县（市）区物业行政主管部门处理不服的", none, "向市物业行政主管部门投诉"⟩
theorem rule_eb7a7c354e0f_83 (x : Request) :
    basis check_eb7a7c354e0f_83 x = .allowed ↔ established check_eb7a7c354e0f_83 x :=
  basis_iff check_eb7a7c354e0f_83 x
example : tests check_eb7a7c354e0f_83 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第二十三条（节选）　不具备自行检测能力的，可以委托符合条件的维护保养单位或者电梯检验、检测机构承担检测工作。
条件许可行为
-/
def check_757531087719_23 : Rule := ⟨.may, some "不具备自行检测能力的", none, "委托符合条件的维护保养单位或者电梯检验、检测机构承担检测工作"⟩
theorem rule_757531087719_23 (x : Request) :
    basis check_757531087719_23 x = .allowed ↔ established check_757531087719_23 x :=
  basis_iff check_757531087719_23 x
example : tests check_757531087719_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第二十八条（节选）　学术造诣较深、贡献突出的科学技术人员可以破格评定专业技术职务任职资格。
主体许可行为
-/
def check_86bf61c1e355_28 : Rule := ⟨.may, none, some "学术造诣较深、贡献突出的科学技术人员", "破格评定专业技术职务任职资格"⟩
theorem rule_86bf61c1e355_28 (x : Request) :
    basis check_86bf61c1e355_28 x = .allowed ↔ established check_86bf61c1e355_28 x :=
  basis_iff check_86bf61c1e355_28 x
example : tests check_86bf61c1e355_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第三十八条（节选）　企业内设的技术开发机构可以对外进行技术开发、技术转让、技术咨询、技术服务。
主体许可行为
-/
def check_86bf61c1e355_38 : Rule := ⟨.may, none, some "企业内设的技术开发机构", "对外进行技术开发、技术转让、技术咨询、技术服务"⟩
theorem rule_86bf61c1e355_38 (x : Request) :
    basis check_86bf61c1e355_38 x = .allowed ↔ established check_86bf61c1e355_38 x :=
  basis_iff check_86bf61c1e355_38 x
example : tests check_86bf61c1e355_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第四十四条（节选）　单位价值在三十万元以上的，可以采取适当缩短固定资产折旧年限或者加速折旧的政策。
条件许可行为
-/
def check_86bf61c1e355_44 : Rule := ⟨.may, some "单位价值在三十万元以上的", none, "采取适当缩短固定资产折旧年限或者加速折旧的政策"⟩
theorem rule_86bf61c1e355_44 (x : Request) :
    basis check_86bf61c1e355_44 x = .allowed ↔ established check_86bf61c1e355_44 x :=
  basis_iff check_86bf61c1e355_44 x
example : tests check_86bf61c1e355_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第四十五条（节选）　以技术转让方式实施转化的，可以按照不低于技术转让费用百分之五十的比例用于一次性奖励和报酬；
条件许可行为
-/
def check_86bf61c1e355_45 : Rule := ⟨.may, some "以技术转让方式实施转化的", none, "按照不低于技术转让费用百分之五十的比例用于一次性奖励和报酬"⟩
theorem rule_86bf61c1e355_45 (x : Request) :
    basis check_86bf61c1e355_45 x = .allowed ↔ established check_86bf61c1e355_45 x :=
  basis_iff check_86bf61c1e355_45 x
example : tests check_86bf61c1e355_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第二十三条（节选）　当事人对人民政府的处理决定不服的，可以依法向人民法院起诉。
条件许可行为
-/
def check_97a3e3e7b107_23 : Rule := ⟨.may, some "当事人对人民政府的处理决定不服的", none, "依法向人民法院起诉"⟩
theorem rule_97a3e3e7b107_23 (x : Request) :
    basis check_97a3e3e7b107_23 x = .allowed ↔ established check_97a3e3e7b107_23 x :=
  basis_iff check_97a3e3e7b107_23 x
example : tests check_97a3e3e7b107_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第三十四条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_97a3e3e7b107_34 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_97a3e3e7b107_34 (x : Request) :
    basis check_97a3e3e7b107_34 x = .allowed ↔ established check_97a3e3e7b107_34 x :=
  basis_iff check_97a3e3e7b107_34 x
example : tests check_97a3e3e7b107_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文节选
第十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_d67817f844a9_14 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_d67817f844a9_14 (x : Request) :
    basis check_d67817f844a9_14 x = .allowed ↔ established check_d67817f844a9_14 x :=
  basis_iff check_d67817f844a9_14 x
example : tests check_d67817f844a9_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
