import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《汕头市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa
原文节选
第二十三条（节选）　专利权转让合同、专利申请权转让合同、专利实施许可合同经依法认定登记的，当事人可以依法享受有关税费优惠。
条件许可行为
-/
def check_6ee21cddb671_23 : Rule := ⟨.may, some "专利权转让合同、专利申请权转让合同、专利实施许可合同经依法认定登记的", some "当事人", "依法享受有关税费优惠"⟩
theorem rule_6ee21cddb671_23 (x : Request) :
    basis check_6ee21cddb671_23 x = .allowed ↔ established check_6ee21cddb671_23 x :=
  basis_iff check_6ee21cddb671_23 x
example : tests check_6ee21cddb671_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第八条（节选）　专门委员会、工作委员会可以单独或联合举行听证会。
主体许可行为
-/
def check_273e78f1c4f8_8 : Rule := ⟨.may, none, some "专门委员会、工作委员会", "单独或联合举行听证会"⟩
theorem rule_273e78f1c4f8_8 (x : Request) :
    basis check_273e78f1c4f8_8 x = .allowed ↔ established check_273e78f1c4f8_8 x :=
  basis_iff check_273e78f1c4f8_8 x
example : tests check_273e78f1c4f8_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第十三条（节选）　公民、法人或其他组织可以按照公告规定报名参加听证会。
主体许可行为
-/
def check_273e78f1c4f8_13 : Rule := ⟨.may, none, some "公民、法人或其他组织", "按照公告规定报名参加听证会"⟩
theorem rule_273e78f1c4f8_13 (x : Request) :
    basis check_273e78f1c4f8_13 x = .allowed ↔ established check_273e78f1c4f8_13 x :=
  basis_iff check_273e78f1c4f8_13 x
example : tests check_273e78f1c4f8_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第三十一条（节选）　拒不改正的，可以责令其离开会场。
条件许可行为
-/
def check_273e78f1c4f8_31 : Rule := ⟨.may, some "拒不改正的", none, "责令其离开会场"⟩
theorem rule_273e78f1c4f8_31 (x : Request) :
    basis check_273e78f1c4f8_31 x = .allowed ↔ established check_273e78f1c4f8_31 x :=
  basis_iff check_273e78f1c4f8_31 x
example : tests check_273e78f1c4f8_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第四十五条（节选）　调查委员会可以聘请有关专家参加调查工作。
主体许可行为
-/
def check_bc010170df86_45 : Rule := ⟨.may, none, some "调查委员会", "聘请有关专家参加调查工作"⟩
theorem rule_bc010170df86_45 (x : Request) :
    basis check_bc010170df86_45 x = .allowed ↔ established check_bc010170df86_45 x :=
  basis_iff check_bc010170df86_45 x
example : tests check_bc010170df86_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第四十七条（节选）　当事人对市政设施管理行政主管部门、城市管理行政执法部门或者其他行政管理部门作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_cd6c3d1270a5_47 : Rule := ⟨.may, some "当事人对市政设施管理行政主管部门、城市管理行政执法部门或者其他行政管理部门作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_cd6c3d1270a5_47 (x : Request) :
    basis check_cd6c3d1270a5_47 x = .allowed ↔ established check_cd6c3d1270a5_47 x :=
  basis_iff check_cd6c3d1270a5_47 x
example : tests check_cd6c3d1270a5_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第三十八条（节选）　当事人对行政处罚等具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_f739e30f605d_38 : Rule := ⟨.may, some "当事人对行政处罚等具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_f739e30f605d_38 (x : Request) :
    basis check_f739e30f605d_38 x = .allowed ↔ established check_f739e30f605d_38 x :=
  basis_iff check_f739e30f605d_38 x
example : tests check_f739e30f605d_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第二十五条（节选）　任何单位和个人有权对发现的河湖治理管护问题向各级河长或者河长制工作机构、相关部门投诉、举报。
主体权利行使
-/
def check_41ed45dc8920_25 : Rule := ⟨.right, none, some "任何单位和个人", "对发现的河湖治理管护问题向各级河长或者河长制工作机构、相关部门投诉、举报"⟩
theorem rule_41ed45dc8920_25 (x : Request) :
    basis check_41ed45dc8920_25 x = .entitled ↔ established check_41ed45dc8920_25 x :=
  basis_iff check_41ed45dc8920_25 x
example : tests check_41ed45dc8920_25 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕头市潮汕菜特色品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3
原文节选
第七条（节选）　潮汕菜经营者可以申请评定潮汕菜特色品牌。
主体许可行为
-/
def check_ec445cf7a004_7 : Rule := ⟨.may, none, some "潮汕菜经营者", "申请评定潮汕菜特色品牌"⟩
theorem rule_ec445cf7a004_7 (x : Request) :
    basis check_ec445cf7a004_7 x = .allowed ↔ established check_ec445cf7a004_7 x :=
  basis_iff check_ec445cf7a004_7 x
example : tests check_ec445cf7a004_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第十一条（节选）　任何单位和个人有权向生态环境主管部门、各级河长及河长制工作机构或者其他负有练江水污染防治监督管理职责的部门投诉、举报练江污染问题。
主体权利行使
-/
def check_1a86ba00de2b_11 : Rule := ⟨.right, none, some "任何单位和个人", "向生态环境主管部门、各级河长及河长制工作机构或者其他负有练江水污染防治监督管理职责的部门投诉、举报练江污染问题"⟩
theorem rule_1a86ba00de2b_11 (x : Request) :
    basis check_1a86ba00de2b_11 x = .entitled ↔ established check_1a86ba00de2b_11 x :=
  basis_iff check_1a86ba00de2b_11 x
example : tests check_1a86ba00de2b_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第三十六条（节选）　青年志愿者有故意或者重大过失的，青年志愿服务组织可以依法向其追偿。
条件许可行为
-/
def check_5c67d4ab7ea2_36 : Rule := ⟨.may, some "青年志愿者有故意或者重大过失的", some "青年志愿服务组织", "依法向其追偿"⟩
theorem rule_5c67d4ab7ea2_36 (x : Request) :
    basis check_5c67d4ab7ea2_36 x = .allowed ↔ established check_5c67d4ab7ea2_36 x :=
  basis_iff check_5c67d4ab7ea2_36 x
example : tests check_5c67d4ab7ea2_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第八条（节选）　任何单位和个人有权制止和检举窃电行为。
主体权利行使
-/
def check_a2babab9d3f5_8 : Rule := ⟨.right, none, some "任何单位和个人", "制止和检举窃电行为"⟩
theorem rule_a2babab9d3f5_8 (x : Request) :
    basis check_a2babab9d3f5_8 x = .entitled ↔ established check_a2babab9d3f5_8 x :=
  basis_iff check_a2babab9d3f5_8 x
example : tests check_a2babab9d3f5_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第二十条（节选）　用户认为其合法权益受到窃电行为侵害的，可以向电力行政主管部门投诉或者向公安部门报案；
条件许可行为
-/
def check_a2babab9d3f5_20 : Rule := ⟨.may, some "用户认为其合法权益受到窃电行为侵害的", none, "向电力行政主管部门投诉或者向公安部门报案"⟩
theorem rule_a2babab9d3f5_20 (x : Request) :
    basis check_a2babab9d3f5_20 x = .allowed ↔ established check_a2babab9d3f5_20 x :=
  basis_iff check_a2babab9d3f5_20 x
example : tests check_a2babab9d3f5_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第三十一条（节选）　当事人对行政管理部门的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_a2babab9d3f5_31 : Rule := ⟨.may, some "当事人对行政管理部门的行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_a2babab9d3f5_31 (x : Request) :
    basis check_a2babab9d3f5_31 x = .allowed ↔ established check_a2babab9d3f5_31 x :=
  basis_iff check_a2babab9d3f5_31 x
example : tests check_a2babab9d3f5_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
