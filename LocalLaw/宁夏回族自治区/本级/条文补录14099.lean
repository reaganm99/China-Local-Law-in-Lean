import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第三十六条（节选）　逾期不改正的，可以处十万元以下罚款。
条件许可行为
-/
def check_3496d91579d0_36 : Rule := ⟨.may, some "逾期不改正的", none, "处十万元以下罚款"⟩
theorem rule_3496d91579d0_36 (x : Request) :
    basis check_3496d91579d0_36 x = .allowed ↔ established check_3496d91579d0_36 x :=
  basis_iff check_3496d91579d0_36 x
example : tests check_3496d91579d0_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第四十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_1db3dfbe6d54_46 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_1db3dfbe6d54_46 (x : Request) :
    basis check_1db3dfbe6d54_46 x = .allowed ↔ established check_1db3dfbe6d54_46 x :=
  basis_iff check_1db3dfbe6d54_46 x
example : tests check_1db3dfbe6d54_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第四十七条（节选）　农业投入品使用者为个人的，可以处二百元以上二千元以下的罚款。
条件许可行为
-/
def check_92d345c53998_47 : Rule := ⟨.may, some "农业投入品使用者为个人的", none, "处二百元以上二千元以下的罚款"⟩
theorem rule_92d345c53998_47 (x : Request) :
    basis check_92d345c53998_47 x = .allowed ↔ established check_92d345c53998_47 x :=
  basis_iff check_92d345c53998_47 x
example : tests check_92d345c53998_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e4c29919e6
原文节选
第三十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼；
条件许可行为
-/
def check_70da0b228b39_34 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_70da0b228b39_34 (x : Request) :
    basis check_70da0b228b39_34 x = .allowed ↔ established check_70da0b228b39_34 x :=
  basis_iff check_70da0b228b39_34 x
example : tests check_70da0b228b39_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第五十五条（节选）　当事人对行政处罚机关作出的行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼；
条件许可行为
-/
def check_0422c44dafe8_55 : Rule := ⟨.may, some "当事人对行政处罚机关作出的行政处罚决定不服的", none, "依法申请行政复议或提起行政诉讼"⟩
theorem rule_0422c44dafe8_55 (x : Request) :
    basis check_0422c44dafe8_55 x = .allowed ↔ established check_0422c44dafe8_55 x :=
  basis_iff check_0422c44dafe8_55 x
example : tests check_0422c44dafe8_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8141c89c1fa6
原文节选
第三十八条（节选）　上级审计机关认为下级审计机关作出的审计决定违反国家有关规定的，可以责令下级审计机关予以变更或者撤销；
条件许可行为
-/
def check_4fb2fbdb2a09_38 : Rule := ⟨.may, some "上级审计机关认为下级审计机关作出的审计决定违反国家有关规定的", none, "责令下级审计机关予以变更或者撤销"⟩
theorem rule_4fb2fbdb2a09_38 (x : Request) :
    basis check_4fb2fbdb2a09_38 x = .allowed ↔ established check_4fb2fbdb2a09_38 x :=
  basis_iff check_4fb2fbdb2a09_38 x
example : tests check_4fb2fbdb2a09_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第四十二条（节选）　单位和个人对行政机关作出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_dc8ed44634e3_42 : Rule := ⟨.may, some "单位和个人对行政机关作出的行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_dc8ed44634e3_42 (x : Request) :
    basis check_dc8ed44634e3_42 x = .allowed ↔ established check_dc8ed44634e3_42 x :=
  basis_iff check_dc8ed44634e3_42 x
example : tests check_dc8ed44634e3_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a491a00643a0
原文节选
第四十五条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_1c7120a31bcb_45 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_1c7120a31bcb_45 (x : Request) :
    basis check_1c7120a31bcb_45 x = .allowed ↔ established check_1c7120a31bcb_45 x :=
  basis_iff check_1c7120a31bcb_45 x
example : tests check_1c7120a31bcb_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第四十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_cde6c0e0527e_47 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_cde6c0e0527e_47 (x : Request) :
    basis check_cde6c0e0527e_47 x = .allowed ↔ established check_cde6c0e0527e_47 x :=
  basis_iff check_cde6c0e0527e_47 x
example : tests check_cde6c0e0527e_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第十六条（节选）　审计机关进行审计时，有权检查被审计单位的会计凭证、会计账簿、会计报表以及与审计内容有关的文件、资料、电子数据、银行账户等；
条件权利行使
-/
def check_4cfc2a16b61d_16 : Rule := ⟨.right, some "审计机关进行审计时", none, "检查被审计单位的会计凭证、会计账簿、会计报表以及与审计内容有关的文件、资料、电子数据、银行账户等"⟩
theorem rule_4cfc2a16b61d_16 (x : Request) :
    basis check_4cfc2a16b61d_16 x = .entitled ↔ established check_4cfc2a16b61d_16 x :=
  basis_iff check_4cfc2a16b61d_16 x
example : tests check_4cfc2a16b61d_16 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第十八条（节选）　对被审计单位可能转移、隐匿、篡改、毁弃会计凭证、会计账簿、会计报表以及其他与社会保障资金有关的资料、电子数据的，审计机关有权采取复制、拍照等取证措施；
条件权利行使
-/
def check_4cfc2a16b61d_18 : Rule := ⟨.right, some "对被审计单位可能转移、隐匿、篡改、毁弃会计凭证、会计账簿、会计报表以及其他与社会保障资金有关的资料、电子数据的", some "审计机关", "采取复制、拍照等取证措施"⟩
theorem rule_4cfc2a16b61d_18 (x : Request) :
    basis check_4cfc2a16b61d_18 x = .entitled ↔ established check_4cfc2a16b61d_18 x :=
  basis_iff check_4cfc2a16b61d_18 x
example : tests check_4cfc2a16b61d_18 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac0606f02341
原文节选
第二十一条（节选）　被监督对象对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_19302e142b0f_21 : Rule := ⟨.may, some "被监督对象对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_19302e142b0f_21 (x : Request) :
    basis check_19302e142b0f_21 x = .allowed ↔ established check_19302e142b0f_21 x :=
  basis_iff check_19302e142b0f_21 x
example : tests check_19302e142b0f_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第五十条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_3e211e1dfab8_50 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_3e211e1dfab8_50 (x : Request) :
    basis check_3e211e1dfab8_50 x = .allowed ↔ established check_3e211e1dfab8_50 x :=
  basis_iff check_3e211e1dfab8_50 x
example : tests check_3e211e1dfab8_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第五十二条（节选）　当事人对行政处罚决定和其他具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_4014c059d9c5_52 : Rule := ⟨.may, some "当事人对行政处罚决定和其他具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_4014c059d9c5_52 (x : Request) :
    basis check_4014c059d9c5_52 x = .allowed ↔ established check_4014c059d9c5_52 x :=
  basis_iff check_4014c059d9c5_52 x
example : tests check_4014c059d9c5_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第四十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_e821804081ee_42 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_e821804081ee_42 (x : Request) :
    basis check_e821804081ee_42 x = .allowed ↔ established check_e821804081ee_42 x :=
  basis_iff check_e821804081ee_42 x
example : tests check_e821804081ee_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
