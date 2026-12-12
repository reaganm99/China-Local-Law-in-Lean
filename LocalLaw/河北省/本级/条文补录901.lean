import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第四十条（节选）　符合条件的北京、天津企业将注册地变更至自贸试验区后，可以继续使用原企业名称。
条件许可行为
-/
def check_655c23a0381a_40 : Rule := ⟨.may, some "符合条件的北京、天津企业将注册地变更至自贸试验区后", none, "继续使用原企业名称"⟩
theorem rule_655c23a0381a_40 (x : Request) :
    basis check_655c23a0381a_40 x = .allowed ↔ established check_655c23a0381a_40 x :=
  basis_iff check_655c23a0381a_40 x
example : tests check_655c23a0381a_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第五十一条（节选）　公民、法人和非法人组织对行政行为有异议或者不服的，可以通过投诉、行政调解、行政复议或者行政诉讼等方式解决。
条件许可行为
-/
def check_655c23a0381a_51 : Rule := ⟨.may, some "公民、法人和非法人组织对行政行为有异议或者不服的", none, "通过投诉、行政调解、行政复议或者行政诉讼等方式解决"⟩
theorem rule_655c23a0381a_51 (x : Request) :
    basis check_655c23a0381a_51 x = .allowed ↔ established check_655c23a0381a_51 x :=
  basis_iff check_655c23a0381a_51 x
example : tests check_655c23a0381a_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第三十四条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_110a8015eabd_34 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_110a8015eabd_34 (x : Request) :
    basis check_110a8015eabd_34 x = .allowed ↔ established check_110a8015eabd_34 x :=
  basis_iff check_110a8015eabd_34 x
example : tests check_110a8015eabd_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第三十条（节选）　管理专利工作的部门可以根据当事人的请求调解专利纠纷。
主体许可行为
-/
def check_d0d27f7af7c3_30 : Rule := ⟨.may, none, some "管理专利工作的部门", "根据当事人的请求调解专利纠纷"⟩
theorem rule_d0d27f7af7c3_30 (x : Request) :
    basis check_d0d27f7af7c3_30 x = .allowed ↔ established check_d0d27f7af7c3_30 x :=
  basis_iff check_d0d27f7af7c3_30 x
example : tests check_d0d27f7af7c3_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第五十七条（节选）　中小企业有权要求拖欠方支付拖欠款并要求对拖欠造成的损失进行赔偿。
主体权利行使
-/
def check_8d41e432a84e_57 : Rule := ⟨.right, none, some "中小企业", "要求拖欠方支付拖欠款并要求对拖欠造成的损失进行赔偿"⟩
theorem rule_8d41e432a84e_57 (x : Request) :
    basis check_8d41e432a84e_57 x = .entitled ↔ established check_8d41e432a84e_57 x :=
  basis_iff check_8d41e432a84e_57 x
example : tests check_8d41e432a84e_57 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第十六条（节选）　被认定为国家、省级人力资源服务产业园的，县级以上人民政府可以按照省有关规定给予补助。
条件许可行为
-/
def check_5e84e09d7002_16 : Rule := ⟨.may, some "被认定为国家、省级人力资源服务产业园的", some "县级以上人民政府", "按照省有关规定给予补助"⟩
theorem rule_5e84e09d7002_16 (x : Request) :
    basis check_5e84e09d7002_16 x = .allowed ↔ established check_5e84e09d7002_16 x :=
  basis_iff check_5e84e09d7002_16 x
example : tests check_5e84e09d7002_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第五十条（节选）　县级以上人民政府人力资源社会保障主管部门可以依法公示或者引导经营性人力资源服务机构依法公示年度报告的有关内容。
主体许可行为
-/
def check_5e84e09d7002_50 : Rule := ⟨.may, none, some "县级以上人民政府人力资源社会保障主管部门", "依法公示或者引导经营性人力资源服务机构依法公示年度报告的有关内容"⟩
theorem rule_5e84e09d7002_50 (x : Request) :
    basis check_5e84e09d7002_50 x = .allowed ↔ established check_5e84e09d7002_50 x :=
  basis_iff check_5e84e09d7002_50 x
example : tests check_5e84e09d7002_50 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第十四条（节选）　常务委员会可以决定撤销个别副省长的职务；
主体许可行为
-/
def check_ed6cacded8fd_14 : Rule := ⟨.may, none, some "常务委员会", "决定撤销个别副省长的职务"⟩
theorem rule_ed6cacded8fd_14 (x : Request) :
    basis check_ed6cacded8fd_14 x = .allowed ↔ established check_ed6cacded8fd_14 x :=
  basis_iff check_ed6cacded8fd_14 x
example : tests check_ed6cacded8fd_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第十九条（节选）　提请人不能到会说明的，可以委托其他人员到会说明。
条件许可行为
-/
def check_ed6cacded8fd_19 : Rule := ⟨.may, some "提请人不能到会说明的", none, "委托其他人员到会说明"⟩
theorem rule_ed6cacded8fd_19 (x : Request) :
    basis check_ed6cacded8fd_19 x = .allowed ↔ established check_ed6cacded8fd_19 x :=
  basis_iff check_ed6cacded8fd_19 x
example : tests check_ed6cacded8fd_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第二十一条（节选）　环境保护主管部门可以组织住房和城乡建设、交通运输、国土资源、公安等有关部门实施联合执法检查。
主体许可行为
-/
def check_0f9c5f9df0f8_21 : Rule := ⟨.may, none, some "环境保护主管部门", "组织住房和城乡建设、交通运输、国土资源、公安等有关部门实施联合执法检查"⟩
theorem rule_0f9c5f9df0f8_21 (x : Request) :
    basis check_0f9c5f9df0f8_21 x = .allowed ↔ established check_0f9c5f9df0f8_21 x :=
  basis_iff check_0f9c5f9df0f8_21 x
example : tests check_0f9c5f9df0f8_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第十六条（节选）　常务委员会可以组织省人民代表大会代表、常务委员会组成人员旁听庭审、见证执行、参加司法开放日等活动。
主体许可行为
-/
def check_65abac0ec069_16 : Rule := ⟨.may, none, some "常务委员会", "组织省人民代表大会代表、常务委员会组成人员旁听庭审、见证执行、参加司法开放日等活动"⟩
theorem rule_65abac0ec069_16 (x : Request) :
    basis check_65abac0ec069_16 x = .allowed ↔ established check_65abac0ec069_16 x :=
  basis_iff check_65abac0ec069_16 x
example : tests check_65abac0ec069_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第二十条（节选）　逾期不改正的，可以依法撤销其决定、命令。
条件许可行为
-/
def check_f9c78d68042c_20 : Rule := ⟨.may, some "逾期不改正的", none, "依法撤销其决定、命令"⟩
theorem rule_f9c78d68042c_20 (x : Request) :
    basis check_f9c78d68042c_20 x = .allowed ↔ established check_f9c78d68042c_20 x :=
  basis_iff check_f9c78d68042c_20 x
example : tests check_f9c78d68042c_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第十三条（节选）　常务委员会举行会议时，可以邀请驻冀全国人民代表大会代表、省人民代表大会代表、县级人民代表大会常务委员会主任和乡（镇）人民代表大会主席列席会议。
条件许可行为
-/
def check_f3694bfb8133_13 : Rule := ⟨.may, some "常务委员会举行会议时", none, "邀请驻冀全国人民代表大会代表、省人民代表大会代表、县级人民代表大会常务委员会主任和乡（镇）人民代表大会主席列席会议"⟩
theorem rule_f3694bfb8133_13 (x : Request) :
    basis check_f3694bfb8133_13 x = .allowed ↔ established check_f3694bfb8133_13 x :=
  basis_iff check_f3694bfb8133_13 x
example : tests check_f3694bfb8133_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第十四条（节选）　常务委员会举行会议时，可以邀请公民旁听全体会议或者联组会议。
条件许可行为
-/
def check_f3694bfb8133_14 : Rule := ⟨.may, some "常务委员会举行会议时", none, "邀请公民旁听全体会议或者联组会议"⟩
theorem rule_f3694bfb8133_14 (x : Request) :
    basis check_f3694bfb8133_14 x = .allowed ↔ established check_f3694bfb8133_14 x :=
  basis_iff check_f3694bfb8133_14 x
example : tests check_f3694bfb8133_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第三十四条（节选）　专门委员会可以决定举行秘密会议。
主体许可行为
-/
def check_e331197abdc3_34 : Rule := ⟨.may, none, some "专门委员会", "决定举行秘密会议"⟩
theorem rule_e331197abdc3_34 (x : Request) :
    basis check_e331197abdc3_34 x = .allowed ↔ established check_e331197abdc3_34 x :=
  basis_iff check_e331197abdc3_34 x
example : tests check_e331197abdc3_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第五十八条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_e331197abdc3_58 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_e331197abdc3_58 (x : Request) :
    basis check_e331197abdc3_58 x = .allowed ↔ established check_e331197abdc3_58 x :=
  basis_iff check_e331197abdc3_58 x
example : tests check_e331197abdc3_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第三十三条（节选）　企业可以通过民主恳谈会的形式就职工关心的问题和重大事项定期听取职工意见。
主体许可行为
-/
def check_0137303619b7_33 : Rule := ⟨.may, none, some "企业", "通过民主恳谈会的形式就职工关心的问题和重大事项定期听取职工意见"⟩
theorem rule_0137303619b7_33 (x : Request) :
    basis check_0137303619b7_33 x = .allowed ↔ established check_0137303619b7_33 x :=
  basis_iff check_0137303619b7_33 x
example : tests check_0137303619b7_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第三十四条（节选）　企业可以通过劳资协商会的形式就企业经营管理和涉及职工切身利益的问题定期沟通协商。
主体许可行为
-/
def check_0137303619b7_34 : Rule := ⟨.may, none, some "企业", "通过劳资协商会的形式就企业经营管理和涉及职工切身利益的问题定期沟通协商"⟩
theorem rule_0137303619b7_34 (x : Request) :
    basis check_0137303619b7_34 x = .allowed ↔ established check_0137303619b7_34 x :=
  basis_iff check_0137303619b7_34 x
example : tests check_0137303619b7_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第五十三条（节选）　任何组织和个人有权对行政审批工作中的违法违规行为进行投诉举报。
主体权利行使
-/
def check_cf896130120c_53 : Rule := ⟨.right, none, some "任何组织和个人", "对行政审批工作中的违法违规行为进行投诉举报"⟩
theorem rule_cf896130120c_53 (x : Request) :
    basis check_cf896130120c_53 x = .entitled ↔ established check_cf896130120c_53 x :=
  basis_iff check_cf896130120c_53 x
example : tests check_cf896130120c_53 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第十三条（节选）　企业可以通过自建、兼并或者收购等多种途径建立研发机构。
主体许可行为
-/
def check_7f143edc13b5_13 : Rule := ⟨.may, none, some "企业", "通过自建、兼并或者收购等多种途径建立研发机构"⟩
theorem rule_7f143edc13b5_13 (x : Request) :
    basis check_7f143edc13b5_13 x = .allowed ↔ established check_7f143edc13b5_13 x :=
  basis_iff check_7f143edc13b5_13 x
example : tests check_7f143edc13b5_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
原文节选
第五条（节选）　公民可以采用当面举报、电话举报、信函举报或者委托他人举报等方式进行。
主体许可行为
-/
def check_d731baccf2d4_5 : Rule := ⟨.may, none, some "公民", "采用当面举报、电话举报、信函举报或者委托他人举报等方式进行"⟩
theorem rule_d731baccf2d4_5 (x : Request) :
    basis check_d731baccf2d4_5 x = .allowed ↔ established check_d731baccf2d4_5 x :=
  basis_iff check_d731baccf2d4_5 x
example : tests check_d731baccf2d4_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第五十一条（节选）　个人发现网络运营者违反法律、行政法规的规定或者双方的约定收集、使用其个人信息的，有权要求网络运营者删除其个人信息；
条件权利行使
-/
def check_c9b994ca9f88_51 : Rule := ⟨.right, some "个人发现网络运营者违反法律、行政法规的规定或者双方的约定收集、使用其个人信息的", none, "要求网络运营者删除其个人信息"⟩
theorem rule_c9b994ca9f88_51 (x : Request) :
    basis check_c9b994ca9f88_51 x = .entitled ↔ established check_c9b994ca9f88_51 x :=
  basis_iff check_c9b994ca9f88_51 x
example : tests check_c9b994ca9f88_51 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第三十五条（节选）　当事人之间达不成协议的，可以向农村土地承包仲裁委员会申请仲裁或者向人民法院提起诉讼。
条件许可行为
-/
def check_178af47c225c_35 : Rule := ⟨.may, some "当事人之间达不成协议的", none, "向农村土地承包仲裁委员会申请仲裁或者向人民法院提起诉讼"⟩
theorem rule_178af47c225c_35 (x : Request) :
    basis check_178af47c225c_35 x = .allowed ↔ established check_178af47c225c_35 x :=
  basis_iff check_178af47c225c_35 x
example : tests check_178af47c225c_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第四十四条（节选）　农村土地承包经营纠纷案件当事人确因生活困难需要代理仲裁或者诉讼的，可以依法向其住所地的法律援助机构申请法律援助。
条件许可行为
-/
def check_178af47c225c_44 : Rule := ⟨.may, some "农村土地承包经营纠纷案件当事人确因生活困难需要代理仲裁或者诉讼的", none, "依法向其住所地的法律援助机构申请法律援助"⟩
theorem rule_178af47c225c_44 (x : Request) :
    basis check_178af47c225c_44 x = .allowed ↔ established check_178af47c225c_44 x :=
  basis_iff check_178af47c225c_44 x
example : tests check_178af47c225c_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第四十八条（节选）　农民工认为有关行政部门的具体行政行为侵犯其合法权益的，可以依法申请行政复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_452f45bcf5e9_48 : Rule := ⟨.may, some "农民工认为有关行政部门的具体行政行为侵犯其合法权益的", none, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_452f45bcf5e9_48 (x : Request) :
    basis check_452f45bcf5e9_48 x = .allowed ↔ established check_452f45bcf5e9_48 x :=
  basis_iff check_452f45bcf5e9_48 x
example : tests check_452f45bcf5e9_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第八条（节选）　上级劳动和社会保障行政部门可以直接查处下级劳动和社会保障行政部门管辖的案件；
主体许可行为
-/
def check_d625ad9909b8_8 : Rule := ⟨.may, none, some "上级劳动和社会保障行政部门", "直接查处下级劳动和社会保障行政部门管辖的案件"⟩
theorem rule_d625ad9909b8_8 (x : Request) :
    basis check_d625ad9909b8_8 x = .allowed ↔ established check_d625ad9909b8_8 x :=
  basis_iff check_d625ad9909b8_8 x
example : tests check_d625ad9909b8_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第三十条（节选）　因行政机关违法行政给予行政处罚使其受到经济损失的，当事人有权提出赔偿要求。
条件权利行使
-/
def check_d625ad9909b8_30 : Rule := ⟨.right, some "因行政机关违法行政给予行政处罚使其受到经济损失的", some "当事人", "提出赔偿要求"⟩
theorem rule_d625ad9909b8_30 (x : Request) :
    basis check_d625ad9909b8_30 x = .entitled ↔ established check_d625ad9909b8_30 x :=
  basis_iff check_d625ad9909b8_30 x
example : tests check_d625ad9909b8_30 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第二十九条（节选）　申请人可以通过书面、网络平台、口头或者电话等方式申请调解。
主体许可行为
-/
def check_fe38963de0b1_29 : Rule := ⟨.may, none, some "申请人", "通过书面、网络平台、口头或者电话等方式申请调解"⟩
theorem rule_fe38963de0b1_29 (x : Request) :
    basis check_fe38963de0b1_29 x = .allowed ↔ established check_fe38963de0b1_29 x :=
  basis_iff check_fe38963de0b1_29 x
example : tests check_fe38963de0b1_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第四十九条（节选）　医务人员在诊疗服务中人身安全受到威胁或者侵害的，可以依法采取避险保护措施。
条件许可行为
-/
def check_fe38963de0b1_49 : Rule := ⟨.may, some "医务人员在诊疗服务中人身安全受到威胁或者侵害的", none, "依法采取避险保护措施"⟩
theorem rule_fe38963de0b1_49 (x : Request) :
    basis check_fe38963de0b1_49 x = .allowed ↔ established check_fe38963de0b1_49 x :=
  basis_iff check_fe38963de0b1_49 x
example : tests check_fe38963de0b1_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第十六条（节选）　市区内的大单位可以划一个或几个选区；
主体许可行为
-/
def check_8cc259167bfe_16 : Rule := ⟨.may, none, some "市区内的大单位", "划一个或几个选区"⟩
theorem rule_8cc259167bfe_16 (x : Request) :
    basis check_8cc259167bfe_16 x = .allowed ↔ established check_8cc259167bfe_16 x :=
  basis_iff check_8cc259167bfe_16 x
example : tests check_8cc259167bfe_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第二十七条（节选）　上级监督检查部门可以委托下级监督检查部门调查有关案情。
主体许可行为
-/
def check_6cd6b81ec9d7_27 : Rule := ⟨.may, none, some "上级监督检查部门", "委托下级监督检查部门调查有关案情"⟩
theorem rule_6cd6b81ec9d7_27 (x : Request) :
    basis check_6cd6b81ec9d7_27 x = .allowed ↔ established check_6cd6b81ec9d7_27 x :=
  basis_iff check_6cd6b81ec9d7_27 x
example : tests check_6cd6b81ec9d7_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第三十四条（节选）　被侵害的经营者的合法权益受到不正当竞争行为损害的，可以向监督检查部门投诉或者向人民法院提起诉讼。
条件许可行为
-/
def check_6cd6b81ec9d7_34 : Rule := ⟨.may, some "被侵害的经营者的合法权益受到不正当竞争行为损害的", none, "向监督检查部门投诉或者向人民法院提起诉讼"⟩
theorem rule_6cd6b81ec9d7_34 (x : Request) :
    basis check_6cd6b81ec9d7_34 x = .allowed ↔ established check_6cd6b81ec9d7_34 x :=
  basis_iff check_6cd6b81ec9d7_34 x
example : tests check_6cd6b81ec9d7_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第五十条（节选）　当事人对监督检查部门作出的处罚决定不服的，可以在收到处罚决定后依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_6cd6b81ec9d7_50 : Rule := ⟨.may, some "当事人对监督检查部门作出的处罚决定不服的", none, "在收到处罚决定后依法申请行政复议或者提起行政诉讼"⟩
theorem rule_6cd6b81ec9d7_50 (x : Request) :
    basis check_6cd6b81ec9d7_50 x = .allowed ↔ established check_6cd6b81ec9d7_50 x :=
  basis_iff check_6cd6b81ec9d7_50 x
example : tests check_6cd6b81ec9d7_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第二十条（节选）　移送时，可以提出研究处理的意见和建议。
条件许可行为
-/
def check_947ea75fd192_20 : Rule := ⟨.may, some "移送时", none, "提出研究处理的意见和建议"⟩
theorem rule_947ea75fd192_20 (x : Request) :
    basis check_947ea75fd192_20 x = .allowed ↔ established check_947ea75fd192_20 x :=
  basis_iff check_947ea75fd192_20 x
example : tests check_947ea75fd192_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1521feb24267d
原文节选
第二十九条（节选）　设区的市人民政府可以根据实际对本行政区域内哲学社会科学领域的优秀成果和做出突出贡献的组织、个人给予褒扬和激励。
主体许可行为
-/
def check_c6ceb3512dff_29 : Rule := ⟨.may, none, some "设区的市人民政府", "根据实际对本行政区域内哲学社会科学领域的优秀成果和做出突出贡献的组织、个人给予褒扬和激励"⟩
theorem rule_c6ceb3512dff_29 (x : Request) :
    basis check_c6ceb3512dff_29 x = .allowed ↔ established check_c6ceb3512dff_29 x :=
  basis_iff check_c6ceb3512dff_29 x
example : tests check_c6ceb3512dff_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第四十二条（节选）　公民、法人和其他组织有权向县级以上人民政府及其有关部门投诉、举报破坏国土资源环境的行为。
主体权利行使
-/
def check_205d0eab00a0_42 : Rule := ⟨.right, none, some "公民、法人和其他组织", "向县级以上人民政府及其有关部门投诉、举报破坏国土资源环境的行为"⟩
theorem rule_205d0eab00a0_42 (x : Request) :
    basis check_205d0eab00a0_42 x = .entitled ↔ established check_205d0eab00a0_42 x :=
  basis_iff check_205d0eab00a0_42 x
example : tests check_205d0eab00a0_42 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第六十一条（节选）　没有违法所得的，可以并处五万元罚款；
条件许可行为
-/
def check_205d0eab00a0_61 : Rule := ⟨.may, some "没有违法所得的", none, "并处五万元罚款"⟩
theorem rule_205d0eab00a0_61 (x : Request) :
    basis check_205d0eab00a0_61 x = .allowed ↔ established check_205d0eab00a0_61 x :=
  basis_iff check_205d0eab00a0_61 x
example : tests check_205d0eab00a0_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第四条（节选）　省人大常委会在审议议案和作出决议、决定之前，可以将草案印发有关代表征求意见。
条件许可行为
-/
def check_595d2e57a812_4 : Rule := ⟨.may, some "省人大常委会在审议议案和作出决议、决定之前", none, "将草案印发有关代表征求意见"⟩
theorem rule_595d2e57a812_4 (x : Request) :
    basis check_595d2e57a812_4 x = .allowed ↔ established check_595d2e57a812_4 x :=
  basis_iff check_595d2e57a812_4 x
example : tests check_595d2e57a812_4 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第十四条（节选）　省人大常委会组成人员到基层视察、执法检查或者调查研究时，可以邀请当地的省人大代表参加；
条件许可行为
-/
def check_595d2e57a812_14 : Rule := ⟨.may, some "省人大常委会组成人员到基层视察、执法检查或者调查研究时", none, "邀请当地的省人大代表参加"⟩
theorem rule_595d2e57a812_14 (x : Request) :
    basis check_595d2e57a812_14 x = .allowed ↔ established check_595d2e57a812_14 x :=
  basis_iff check_595d2e57a812_14 x
example : tests check_595d2e57a812_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第二十五条（节选）　设区的市和县级人民代表大会及其常务委员会召开会议时，可以邀请本单位选出或者在当地的省人大代表列席会议。
条件许可行为
-/
def check_595d2e57a812_25 : Rule := ⟨.may, some "设区的市和县级人民代表大会及其常务委员会召开会议时", none, "邀请本单位选出或者在当地的省人大代表列席会议"⟩
theorem rule_595d2e57a812_25 (x : Request) :
    basis check_595d2e57a812_25 x = .allowed ↔ established check_595d2e57a812_25 x :=
  basis_iff check_595d2e57a812_25 x
example : tests check_595d2e57a812_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第三十八条（节选）　省人民代表大会常务委员会可以听取省人民政府关于重大工程项目建设情况的专项工作报告。
主体许可行为
-/
def check_d0deee9a156b_38 : Rule := ⟨.may, none, some "省人民代表大会常务委员会", "听取省人民政府关于重大工程项目建设情况的专项工作报告"⟩
theorem rule_d0deee9a156b_38 (x : Request) :
    basis check_d0deee9a156b_38 x = .allowed ↔ established check_d0deee9a156b_38 x :=
  basis_iff check_d0deee9a156b_38 x
example : tests check_d0deee9a156b_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第三十四条（节选）　各级人民政府及其有关部门可以根据实际情况组织实施土壤污染风险管控和修复。
主体许可行为
-/
def check_81c1a6dd6b79_34 : Rule := ⟨.may, none, some "各级人民政府及其有关部门", "根据实际情况组织实施土壤污染风险管控和修复"⟩
theorem rule_81c1a6dd6b79_34 (x : Request) :
    basis check_81c1a6dd6b79_34 x = .allowed ↔ established check_81c1a6dd6b79_34 x :=
  basis_iff check_81c1a6dd6b79_34 x
example : tests check_81c1a6dd6b79_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第五十八条（节选）　省人民代表大会常务委员会法制工作委员会初步审查报请批准的地方性法规或者省人民代表大会民族侨务外事委员会审议报请批准的自治条例和单行条例时，可以征求省人民代表大会有关的专门委员会、常务委员会有关工作机构、省人民政府有关部门和其他有关单位的意见；
条件许可行为
-/
def check_acb76ce5812d_58 : Rule := ⟨.may, some "省人民代表大会常务委员会法制工作委员会初步审查报请批准的地方性法规或者省人民代表大会民族侨务外事委员会审议报请批准的自治条例和单行条例时", none, "征求省人民代表大会有关的专门委员会、常务委员会有关工作机构、省人民政府有关部门和其他有关单位的意见"⟩
theorem rule_acb76ce5812d_58 (x : Request) :
    basis check_acb76ce5812d_58 x = .allowed ↔ established check_acb76ce5812d_58 x :=
  basis_iff check_acb76ce5812d_58 x
example : tests check_acb76ce5812d_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第四十八条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_edd9a7f1d50c_48 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_edd9a7f1d50c_48 (x : Request) :
    basis check_edd9a7f1d50c_48 x = .allowed ↔ established check_edd9a7f1d50c_48 x :=
  basis_iff check_edd9a7f1d50c_48 x
example : tests check_edd9a7f1d50c_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第三十五条（节选）　生活垃圾收集、运输单位发现交付的生活垃圾不符合分类要求的，有权要求生活垃圾分类投放管理责任人改正；
条件权利行使
-/
def check_8b9a2175b1ed_35 : Rule := ⟨.right, some "生活垃圾收集、运输单位发现交付的生活垃圾不符合分类要求的", none, "要求生活垃圾分类投放管理责任人改正"⟩
theorem rule_8b9a2175b1ed_35 (x : Request) :
    basis check_8b9a2175b1ed_35 x = .entitled ↔ established check_8b9a2175b1ed_35 x :=
  basis_iff check_8b9a2175b1ed_35 x
example : tests check_8b9a2175b1ed_35 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第五十四条（节选）　生活垃圾管理部门可以委托专业机构、行业协会等对生活垃圾分类处理数量、服务质量以及运营情况、处理效果进行调查、统计和评估。
主体许可行为
-/
def check_8b9a2175b1ed_54 : Rule := ⟨.may, none, some "生活垃圾管理部门", "委托专业机构、行业协会等对生活垃圾分类处理数量、服务质量以及运营情况、处理效果进行调查、统计和评估"⟩
theorem rule_8b9a2175b1ed_54 (x : Request) :
    basis check_8b9a2175b1ed_54 x = .allowed ↔ established check_8b9a2175b1ed_54 x :=
  basis_iff check_8b9a2175b1ed_54 x
example : tests check_8b9a2175b1ed_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第五十六条（节选）　任何单位和个人有权举报生活垃圾分类投放、分类收集、分类运输、分类处理过程中的违法行为。
主体权利行使
-/
def check_8b9a2175b1ed_56 : Rule := ⟨.right, none, some "任何单位和个人", "举报生活垃圾分类投放、分类收集、分类运输、分类处理过程中的违法行为"⟩
theorem rule_8b9a2175b1ed_56 (x : Request) :
    basis check_8b9a2175b1ed_56 x = .entitled ↔ established check_8b9a2175b1ed_56 x :=
  basis_iff check_8b9a2175b1ed_56 x
example : tests check_8b9a2175b1ed_56 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第五十五条（节选）　调解组织可以在平台设立调解工作室。
主体许可行为
-/
def check_e8c1c5396bf2_55 : Rule := ⟨.may, none, some "调解组织", "在平台设立调解工作室"⟩
theorem rule_e8c1c5396bf2_55 (x : Request) :
    basis check_e8c1c5396bf2_55 x = .allowed ↔ established check_e8c1c5396bf2_55 x :=
  basis_iff check_e8c1c5396bf2_55 x
example : tests check_e8c1c5396bf2_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第六十六条（节选）　公证机构、商事调解组织、律师事务所等按照市场化方式提供化解纠纷服务的，可以依据有关规定收取费用。
条件许可行为
-/
def check_e8c1c5396bf2_66 : Rule := ⟨.may, some "公证机构、商事调解组织、律师事务所等按照市场化方式提供化解纠纷服务的", none, "依据有关规定收取费用"⟩
theorem rule_e8c1c5396bf2_66 (x : Request) :
    basis check_e8c1c5396bf2_66 x = .allowed ↔ established check_e8c1c5396bf2_66 x :=
  basis_iff check_e8c1c5396bf2_66 x
example : tests check_e8c1c5396bf2_66 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第六十六条（节选）　县级以上人民政府生态环境主管部门和其他有关部门有权对管辖范围内的排污单位进行现场检查。
主体权利行使
-/
def check_72943cdb3206_66 : Rule := ⟨.right, none, some "县级以上人民政府生态环境主管部门和其他有关部门", "对管辖范围内的排污单位进行现场检查"⟩
theorem rule_72943cdb3206_66 (x : Request) :
    basis check_72943cdb3206_66 x = .entitled ↔ established check_72943cdb3206_66 x :=
  basis_iff check_72943cdb3206_66 x
example : tests check_72943cdb3206_66 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第五十四条（节选）　省人民政府文化和旅游、文物主管部门可以对未履行大运河文化遗产保护职责或者履行职责不到位造成恶劣社会影响的设区的市、县（市、区）人民政府负责人进行约谈。
主体许可行为
-/
def check_c9a2d7f9d701_54 : Rule := ⟨.may, none, some "省人民政府文化和旅游、文物主管部门", "对未履行大运河文化遗产保护职责或者履行职责不到位造成恶劣社会影响的设区的市、县（市、区）人民政府负责人进行约谈"⟩
theorem rule_c9a2d7f9d701_54 (x : Request) :
    basis check_c9a2d7f9d701_54 x = .allowed ↔ established check_c9a2d7f9d701_54 x :=
  basis_iff check_c9a2d7f9d701_54 x
example : tests check_c9a2d7f9d701_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第二十条（节选）　机关、团体、企业、事业单位和其他组织可以对本单位的见义勇为行为人予以适当奖励。
主体许可行为
-/
def check_98777e5c8912_20 : Rule := ⟨.may, none, some "机关、团体、企业、事业单位和其他组织", "对本单位的见义勇为行为人予以适当奖励"⟩
theorem rule_98777e5c8912_20 (x : Request) :
    basis check_98777e5c8912_20 x = .allowed ↔ established check_98777e5c8912_20 x :=
  basis_iff check_98777e5c8912_20 x
example : tests check_98777e5c8912_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第四十三条（节选）　女方因经济困难无房居住的，可以要求男方提供临时住房或者给予适当资助。
条件许可行为
-/
def check_efb3addc320f_43 : Rule := ⟨.may, some "女方因经济困难无房居住的", none, "要求男方提供临时住房或者给予适当资助"⟩
theorem rule_efb3addc320f_43 (x : Request) :
    basis check_efb3addc320f_43 x = .allowed ↔ established check_efb3addc320f_43 x :=
  basis_iff check_efb3addc320f_43 x
example : tests check_efb3addc320f_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a9a55cf64db
原文节选
第三十二条（节选）　当事人对人民防空主管部门或者行政审批部门作出的行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_028a31227bda_32 : Rule := ⟨.may, some "当事人对人民防空主管部门或者行政审批部门作出的行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_028a31227bda_32 (x : Request) :
    basis check_028a31227bda_32 x = .allowed ↔ established check_028a31227bda_32 x :=
  basis_iff check_028a31227bda_32 x
example : tests check_028a31227bda_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第十四条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_ba99343dfed8_14 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_ba99343dfed8_14 (x : Request) :
    basis check_ba99343dfed8_14 x = .allowed ↔ established check_ba99343dfed8_14 x :=
  basis_iff check_ba99343dfed8_14 x
example : tests check_ba99343dfed8_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第十六条（节选）　提出质询案的代表半数以上对答复不满意的，可以要求受质询机关再作答复。
条件许可行为
-/
def check_ba99343dfed8_16 : Rule := ⟨.may, some "提出质询案的代表半数以上对答复不满意的", none, "要求受质询机关再作答复"⟩
theorem rule_ba99343dfed8_16 (x : Request) :
    basis check_ba99343dfed8_16 x = .allowed ↔ established check_ba99343dfed8_16 x :=
  basis_iff check_ba99343dfed8_16 x
example : tests check_ba99343dfed8_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第二十二条（节选）　代表可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求。
主体许可行为
-/
def check_ba99343dfed8_22 : Rule := ⟨.may, none, some "代表", "通过多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_ba99343dfed8_22 (x : Request) :
    basis check_ba99343dfed8_22 x = .allowed ↔ established check_ba99343dfed8_22 x :=
  basis_iff check_ba99343dfed8_22 x
example : tests check_ba99343dfed8_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第二十六条（节选）　代表在参加人民代表大会常务委员会或者乡镇的人民代表大会主席团组织安排的视察活动时，可以提出约见本级或者下级有关国家机关负责人。
条件许可行为
-/
def check_ba99343dfed8_26 : Rule := ⟨.may, some "代表在参加人民代表大会常务委员会或者乡镇的人民代表大会主席团组织安排的视察活动时", none, "提出约见本级或者下级有关国家机关负责人"⟩
theorem rule_ba99343dfed8_26 (x : Request) :
    basis check_ba99343dfed8_26 x = .allowed ↔ established check_ba99343dfed8_26 x :=
  basis_iff check_ba99343dfed8_26 x
example : tests check_ba99343dfed8_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第三十一条（节选）　县级人民代表大会代表可以列席原选区所在的乡镇的人民代表大会会议。
主体许可行为
-/
def check_ba99343dfed8_31 : Rule := ⟨.may, none, some "县级人民代表大会代表", "列席原选区所在的乡镇的人民代表大会会议"⟩
theorem rule_ba99343dfed8_31 (x : Request) :
    basis check_ba99343dfed8_31 x = .allowed ↔ established check_ba99343dfed8_31 x :=
  basis_iff check_ba99343dfed8_31 x
example : tests check_ba99343dfed8_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第四十九条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_ba99343dfed8_49 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_ba99343dfed8_49 (x : Request) :
    basis check_ba99343dfed8_49 x = .entitled ↔ established check_ba99343dfed8_49 x :=
  basis_iff check_ba99343dfed8_49 x
example : tests check_ba99343dfed8_49 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文节选
第十六条（节选）　农业技术推广人员有权抵制和检举违反农业技术推广程序以及其他影响农业技术推广工作的非法干预。
主体权利行使
-/
def check_f2771b2e03d4_16 : Rule := ⟨.right, none, some "农业技术推广人员", "抵制和检举违反农业技术推广程序以及其他影响农业技术推广工作的非法干预"⟩
theorem rule_f2771b2e03d4_16 (x : Request) :
    basis check_f2771b2e03d4_16 x = .entitled ↔ established check_f2771b2e03d4_16 x :=
  basis_iff check_f2771b2e03d4_16 x
example : tests check_f2771b2e03d4_16 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第二十条（节选）　县级以上人民政府语言文字工作主管部门可以聘请语言文字工作监督员。
主体许可行为
-/
def check_e8c2bda906c2_20 : Rule := ⟨.may, none, some "县级以上人民政府语言文字工作主管部门", "聘请语言文字工作监督员"⟩
theorem rule_e8c2bda906c2_20 (x : Request) :
    basis check_e8c2bda906c2_20 x = .allowed ↔ established check_e8c2bda906c2_20 x :=
  basis_iff check_e8c2bda906c2_20 x
example : tests check_e8c2bda906c2_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第十八条（节选）　不设区的市、市辖区人民政府的派出机关可以给予适当补贴；
主体许可行为
-/
def check_a2f8cfbacd3c_18 : Rule := ⟨.may, none, some "不设区的市、市辖区人民政府的派出机关", "给予适当补贴"⟩
theorem rule_a2f8cfbacd3c_18 (x : Request) :
    basis check_a2f8cfbacd3c_18 x = .allowed ↔ established check_a2f8cfbacd3c_18 x :=
  basis_iff check_a2f8cfbacd3c_18 x
example : tests check_a2f8cfbacd3c_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第二十条（节选）　企业、实行企业化管理的事业单位、社会组织可以设立劳动争议调解委员会。
主体许可行为
-/
def check_a3679e52960b_20 : Rule := ⟨.may, none, some "企业、实行企业化管理的事业单位、社会组织", "设立劳动争议调解委员会"⟩
theorem rule_a3679e52960b_20 (x : Request) :
    basis check_a3679e52960b_20 x = .allowed ↔ established check_a3679e52960b_20 x :=
  basis_iff check_a3679e52960b_20 x
example : tests check_a3679e52960b_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第三十六条（节选）　县级以上工会组织可以向非公有制企业兼职工会主席发放履职补贴。
主体许可行为
-/
def check_a3679e52960b_36 : Rule := ⟨.may, none, some "县级以上工会组织", "向非公有制企业兼职工会主席发放履职补贴"⟩
theorem rule_a3679e52960b_36 (x : Request) :
    basis check_a3679e52960b_36 x = .allowed ↔ established check_a3679e52960b_36 x :=
  basis_iff check_a3679e52960b_36 x
example : tests check_a3679e52960b_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第四十八条（节选）　拒不执行支付令的，可以依法申请人民法院强制执行。
条件许可行为
-/
def check_a3679e52960b_48 : Rule := ⟨.may, some "拒不执行支付令的", none, "依法申请人民法院强制执行"⟩
theorem rule_a3679e52960b_48 (x : Request) :
    basis check_a3679e52960b_48 x = .allowed ↔ established check_a3679e52960b_48 x :=
  basis_iff check_a3679e52960b_48 x
example : tests check_a3679e52960b_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第三十二条（节选）　在评标过程中，评标委员会可以书面方式要求投标人对投标文件中含义不明确、对同类问题表述不一致或者有明显文字和计算错误的内容作必要的澄清、说明或者补正。
条件许可行为
-/
def check_8362e02d1fea_32 : Rule := ⟨.may, some "在评标过程中", some "评标委员会", "书面方式要求投标人对投标文件中含义不明确、对同类问题表述不一致或者有明显文字和计算错误的内容作必要的澄清、说明或者补正"⟩
theorem rule_8362e02d1fea_32 (x : Request) :
    basis check_8362e02d1fea_32 x = .allowed ↔ established check_8362e02d1fea_32 x :=
  basis_iff check_8362e02d1fea_32 x
example : tests check_8362e02d1fea_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第三十五条（节选）　招标人可以授权评标委员会直接确定中标人。
主体许可行为
-/
def check_8362e02d1fea_35 : Rule := ⟨.may, none, some "招标人", "授权评标委员会直接确定中标人"⟩
theorem rule_8362e02d1fea_35 (x : Request) :
    basis check_8362e02d1fea_35 x = .allowed ↔ established check_8362e02d1fea_35 x :=
  basis_iff check_8362e02d1fea_35 x
example : tests check_8362e02d1fea_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第二十五条（节选）　中专以上学历的毕业生凡在乡以下和坝上、深山高寒区中小学校从事教育教学工作的，可以直接定级；
条件许可行为
-/
def check_63b1c111e238_25 : Rule := ⟨.may, some "中专以上学历的毕业生凡在乡以下和坝上、深山高寒区中小学校从事教育教学工作的", none, "直接定级"⟩
theorem rule_63b1c111e238_25 (x : Request) :
    basis check_63b1c111e238_25 x = .allowed ↔ established check_63b1c111e238_25 x :=
  basis_iff check_63b1c111e238_25 x
example : tests check_63b1c111e238_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第十一条（节选）　对难以判明是否未成年人的，上述场所工作人员有权要求其出示身份证件。
条件权利行使
-/
def check_49adac10ca29_11 : Rule := ⟨.right, some "对难以判明是否未成年人的", some "上述场所工作人员", "要求其出示身份证件"⟩
theorem rule_49adac10ca29_11 (x : Request) :
    basis check_49adac10ca29_11 x = .entitled ↔ established check_49adac10ca29_11 x :=
  basis_iff check_49adac10ca29_11 x
example : tests check_49adac10ca29_11 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第二十八条（节选）　当事人逾期不申请复议、不起诉又不履行处罚决定的，作出行政处罚决定的机关可以申请人民法院强制执行。
条件许可行为
-/
def check_49adac10ca29_28 : Rule := ⟨.may, some "当事人逾期不申请复议、不起诉又不履行处罚决定的", some "作出行政处罚决定的机关", "申请人民法院强制执行"⟩
theorem rule_49adac10ca29_28 (x : Request) :
    basis check_49adac10ca29_28 x = .allowed ↔ established check_49adac10ca29_28 x :=
  basis_iff check_49adac10ca29_28 x
example : tests check_49adac10ca29_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第六十五条（节选）　行人、乘车人、非机动车驾驶人、机动车驾驶人有权对公安机关交通管理部门及其交通警察的违法行为提出检举和控告；
主体权利行使
-/
def check_50416c5d08e1_65 : Rule := ⟨.right, none, some "行人、乘车人、非机动车驾驶人、机动车驾驶人", "对公安机关交通管理部门及其交通警察的违法行为提出检举和控告"⟩
theorem rule_50416c5d08e1_65 (x : Request) :
    basis check_50416c5d08e1_65 x = .entitled ↔ established check_50416c5d08e1_65 x :=
  basis_iff check_50416c5d08e1_65 x
example : tests check_50416c5d08e1_65 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省封山育林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
原文节选
第十二条（节选）　护林组织可以聘用护林员。
主体许可行为
-/
def check_d9a14071480b_12 : Rule := ⟨.may, none, some "护林组织", "聘用护林员"⟩
theorem rule_d9a14071480b_12 (x : Request) :
    basis check_d9a14071480b_12 x = .allowed ↔ established check_d9a14071480b_12 x :=
  basis_iff check_d9a14071480b_12 x
example : tests check_d9a14071480b_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第二十条（节选）　合同对工程结算时间没有约定或者约定不明确的，当事人可以协议补充；
条件许可行为
-/
def check_71241f330ea1_20 : Rule := ⟨.may, some "合同对工程结算时间没有约定或者约定不明确的", some "当事人", "协议补充"⟩
theorem rule_71241f330ea1_20 (x : Request) :
    basis check_71241f330ea1_20 x = .allowed ↔ established check_71241f330ea1_20 x :=
  basis_iff check_71241f330ea1_20 x
example : tests check_71241f330ea1_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第二十三条（节选）　应征公民为普通高等学校的全日制在校生、应届毕业生的，可以在入学前户籍所在地或者学校所在地应征。
条件许可行为
-/
def check_e6db9c955604_23 : Rule := ⟨.may, some "应征公民为普通高等学校的全日制在校生、应届毕业生的", none, "在入学前户籍所在地或者学校所在地应征"⟩
theorem rule_e6db9c955604_23 (x : Request) :
    basis check_e6db9c955604_23 x = .allowed ↔ established check_e6db9c955604_23 x :=
  basis_iff check_e6db9c955604_23 x
example : tests check_e6db9c955604_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第四十四条（节选）　律师认为办案机关及其工作人员阻碍其依法行使执业权利的，可以向其所执业律师事务所所在地的设区的市司法行政部门、律师协会申请维护执业权利。
条件许可行为
-/
def check_bc4e25ffa328_44 : Rule := ⟨.may, some "律师认为办案机关及其工作人员阻碍其依法行使执业权利的", none, "向其所执业律师事务所所在地的设区的市司法行政部门、律师协会申请维护执业权利"⟩
theorem rule_bc4e25ffa328_44 (x : Request) :
    basis check_bc4e25ffa328_44 x = .allowed ↔ established check_bc4e25ffa328_44 x :=
  basis_iff check_bc4e25ffa328_44 x
example : tests check_bc4e25ffa328_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第五十四条（节选）　律师事务所赔偿后，可以向有故意或者重大过失行为的律师追偿。
条件许可行为
-/
def check_bc4e25ffa328_54 : Rule := ⟨.may, some "律师事务所赔偿后", none, "向有故意或者重大过失行为的律师追偿"⟩
theorem rule_bc4e25ffa328_54 (x : Request) :
    basis check_bc4e25ffa328_54 x = .allowed ↔ established check_bc4e25ffa328_54 x :=
  basis_iff check_bc4e25ffa328_54 x
example : tests check_bc4e25ffa328_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第十四条（节选）　志愿服务组织可以采取社会团体、社会服务机构、基金会等组织形式。
主体许可行为
-/
def check_7e0768fe959d_14 : Rule := ⟨.may, none, some "志愿服务组织", "采取社会团体、社会服务机构、基金会等组织形式"⟩
theorem rule_7e0768fe959d_14 (x : Request) :
    basis check_7e0768fe959d_14 x = .allowed ↔ established check_7e0768fe959d_14 x :=
  basis_iff check_7e0768fe959d_14 x
example : tests check_7e0768fe959d_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第二十二条（节选）　当事人对技术合同认定登记机构的认定结论有异议的，可以按照《中华人民共和国行政复议法》的规定申请行政复议。
条件许可行为
-/
def check_e3ca36c8df5f_22 : Rule := ⟨.may, some "当事人对技术合同认定登记机构的认定结论有异议的", none, "按照《中华人民共和国行政复议法》的规定申请行政复议"⟩
theorem rule_e3ca36c8df5f_22 (x : Request) :
    basis check_e3ca36c8df5f_22 x = .allowed ↔ established check_e3ca36c8df5f_22 x :=
  basis_iff check_e3ca36c8df5f_22 x
example : tests check_e3ca36c8df5f_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第二十九条（节选）　公民、法人或者其他组织有权向科学技术行政部门或者其他有关部门举报、投诉技术交易和技术交易服务中的违法行为。
主体权利行使
-/
def check_e3ca36c8df5f_29 : Rule := ⟨.right, none, some "公民、法人或者其他组织", "向科学技术行政部门或者其他有关部门举报、投诉技术交易和技术交易服务中的违法行为"⟩
theorem rule_e3ca36c8df5f_29 (x : Request) :
    basis check_e3ca36c8df5f_29 x = .entitled ↔ established check_e3ca36c8df5f_29 x :=
  basis_iff check_e3ca36c8df5f_29 x
example : tests check_e3ca36c8df5f_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第三十七条（节选）　行为人拒不提供的，执法部门可以提请公安机关予以协助。
条件许可行为
-/
def check_011995cd4a72_37 : Rule := ⟨.may, some "行为人拒不提供的", some "执法部门", "提请公安机关予以协助"⟩
theorem rule_011995cd4a72_37 (x : Request) :
    basis check_011995cd4a72_37 x = .allowed ↔ established check_011995cd4a72_37 x :=
  basis_iff check_011995cd4a72_37 x
example : tests check_011995cd4a72_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第五十条（节选）　被处罚人对行政执法部门作出的处罚决定不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_011995cd4a72_50 : Rule := ⟨.may, some "被处罚人对行政执法部门作出的处罚决定不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_011995cd4a72_50 (x : Request) :
    basis check_011995cd4a72_50 x = .allowed ↔ established check_011995cd4a72_50 x :=
  basis_iff check_011995cd4a72_50 x
example : tests check_011995cd4a72_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第四十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_8a75f6250797_42 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_8a75f6250797_42 (x : Request) :
    basis check_8a75f6250797_42 x = .allowed ↔ established check_8a75f6250797_42 x :=
  basis_iff check_8a75f6250797_42 x
example : tests check_8a75f6250797_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4
原文节选
第十三条（节选）　对拒不改正或者情节严重的，村民可以依照《中华人民共和国村民委员会组织法》的规定罢免村民委员会主要责任人的职务。
条件许可行为
-/
def check_d9248bd9d7f8_13 : Rule := ⟨.may, some "对拒不改正或者情节严重的", some "村民", "依照《中华人民共和国村民委员会组织法》的规定罢免村民委员会主要责任人的职务"⟩
theorem rule_d9248bd9d7f8_13 (x : Request) :
    basis check_d9248bd9d7f8_13 x = .allowed ↔ established check_d9248bd9d7f8_13 x :=
  basis_iff check_d9248bd9d7f8_13 x
example : tests check_d9248bd9d7f8_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第二十三条（节选）　选举村民委员会成员时，可以一次投票分别选举主任、副主任和委员；
条件许可行为
-/
def check_861609c9625e_23 : Rule := ⟨.may, some "选举村民委员会成员时", none, "一次投票分别选举主任、副主任和委员"⟩
theorem rule_861609c9625e_23 (x : Request) :
    basis check_861609c9625e_23 x = .allowed ↔ established check_861609c9625e_23 x :=
  basis_iff check_861609c9625e_23 x
example : tests check_861609c9625e_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第十五条（节选）　档案专业人员可以按照国家有关规定评定专业技术职称。
主体许可行为
-/
def check_eba6ccc7c2d7_15 : Rule := ⟨.may, none, some "档案专业人员", "按照国家有关规定评定专业技术职称"⟩
theorem rule_eba6ccc7c2d7_15 (x : Request) :
    basis check_eba6ccc7c2d7_15 x = .allowed ↔ established check_eba6ccc7c2d7_15 x :=
  basis_iff check_eba6ccc7c2d7_15 x
example : tests check_eba6ccc7c2d7_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第五十九条（节选）　档案服务企业在提供服务过程中明知存在档案安全隐患而不采取措施的，档案主管部门可以采取约谈、责令限期改正等措施。
条件许可行为
-/
def check_eba6ccc7c2d7_59 : Rule := ⟨.may, some "档案服务企业在提供服务过程中明知存在档案安全隐患而不采取措施的", some "档案主管部门", "采取约谈、责令限期改正等措施"⟩
theorem rule_eba6ccc7c2d7_59 (x : Request) :
    basis check_eba6ccc7c2d7_59 x = .allowed ↔ established check_eba6ccc7c2d7_59 x :=
  basis_iff check_eba6ccc7c2d7_59 x
example : tests check_eba6ccc7c2d7_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第四十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_78aeaaba71f9_43 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_78aeaaba71f9_43 (x : Request) :
    basis check_78aeaaba71f9_43 x = .allowed ↔ established check_78aeaaba71f9_43 x :=
  basis_iff check_78aeaaba71f9_43 x
example : tests check_78aeaaba71f9_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第十五条（节选）　居住建筑项目竣工后，建设单位可以按照国家有关规定申请建筑能源利用效率测评。
条件许可行为
-/
def check_b8f215997880_15 : Rule := ⟨.may, some "居住建筑项目竣工后", some "建设单位", "按照国家有关规定申请建筑能源利用效率测评"⟩
theorem rule_b8f215997880_15 (x : Request) :
    basis check_b8f215997880_15 x = .allowed ↔ established check_b8f215997880_15 x :=
  basis_iff check_b8f215997880_15 x
example : tests check_b8f215997880_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第三十五条（节选）　民营经济组织依法取得工业用地后，可以按照有关规定和合同约定进行工业物业产权分割。
条件许可行为
-/
def check_f6a8a87281b7_35 : Rule := ⟨.may, some "民营经济组织依法取得工业用地后", none, "按照有关规定和合同约定进行工业物业产权分割"⟩
theorem rule_f6a8a87281b7_35 (x : Request) :
    basis check_f6a8a87281b7_35 x = .allowed ↔ established check_f6a8a87281b7_35 x :=
  basis_iff check_f6a8a87281b7_35 x
example : tests check_f6a8a87281b7_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第十七条（节选）　水行政主管部门在审查新建、扩建、改建建设项目申请时，可以根据国家有关规定要求申请者提供对水利工程功能影响的报告和防洪评价报告。
条件许可行为
-/
def check_7c2b09fcee1e_17 : Rule := ⟨.may, some "水行政主管部门在审查新建、扩建、改建建设项目申请时", none, "根据国家有关规定要求申请者提供对水利工程功能影响的报告和防洪评价报告"⟩
theorem rule_7c2b09fcee1e_17 (x : Request) :
    basis check_7c2b09fcee1e_17 x = .allowed ↔ established check_7c2b09fcee1e_17 x :=
  basis_iff check_7c2b09fcee1e_17 x
example : tests check_7c2b09fcee1e_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第四十九条（节选）　当事人对行政处罚决定不服的，可以依法申请复议或者提起诉讼。
条件许可行为
-/
def check_7c2b09fcee1e_49 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_7c2b09fcee1e_49 (x : Request) :
    basis check_7c2b09fcee1e_49 x = .allowed ↔ established check_7c2b09fcee1e_49 x :=
  basis_iff check_7c2b09fcee1e_49 x
example : tests check_7c2b09fcee1e_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第十条（节选）　省人民政府可以对国家水生态环境质量标准和水污染物排放标准中未作规定的项目制定地方标准；
主体许可行为
-/
def check_2fc163dd2369_10 : Rule := ⟨.may, none, some "省人民政府", "对国家水生态环境质量标准和水污染物排放标准中未作规定的项目制定地方标准"⟩
theorem rule_2fc163dd2369_10 (x : Request) :
    basis check_2fc163dd2369_10 x = .allowed ↔ established check_2fc163dd2369_10 x :=
  basis_iff check_2fc163dd2369_10 x
example : tests check_2fc163dd2369_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第五十二条（节选）　河（湖）长制工作机构可以聘请公民参与河湖巡查工作。
主体许可行为
-/
def check_35e914854612_52 : Rule := ⟨.may, none, some "河（湖）长制工作机构", "聘请公民参与河湖巡查工作"⟩
theorem rule_35e914854612_52 (x : Request) :
    basis check_35e914854612_52 x = .allowed ↔ established check_35e914854612_52 x :=
  basis_iff check_35e914854612_52 x
example : tests check_35e914854612_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第二十条（节选）　符合解除合同条件的，消费者有权解除合同。
条件权利行使
-/
def check_e832468b6ebf_20 : Rule := ⟨.right, some "符合解除合同条件的", some "消费者", "解除合同"⟩
theorem rule_e832468b6ebf_20 (x : Request) :
    basis check_e832468b6ebf_20 x = .entitled ↔ established check_e832468b6ebf_20 x :=
  basis_iff check_e832468b6ebf_20 x
example : tests check_e832468b6ebf_20 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第二十七条（节选）　已经收取的，消费者有权要求退还。
条件权利行使
-/
def check_e832468b6ebf_27 : Rule := ⟨.right, some "已经收取的", some "消费者", "要求退还"⟩
theorem rule_e832468b6ebf_27 (x : Request) :
    basis check_e832468b6ebf_27 x = .entitled ↔ established check_e832468b6ebf_27 x :=
  basis_iff check_e832468b6ebf_27 x
example : tests check_e832468b6ebf_27 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第五十二条（节选）　设区的市、县（市、区）消费者权益保护委员会可以向省消费者权益保护委员会提出公益诉讼的建议。
主体许可行为
-/
def check_e832468b6ebf_52 : Rule := ⟨.may, none, some "设区的市、县（市、区）消费者权益保护委员会", "向省消费者权益保护委员会提出公益诉讼的建议"⟩
theorem rule_e832468b6ebf_52 (x : Request) :
    basis check_e832468b6ebf_52 x = .allowed ↔ established check_e832468b6ebf_52 x :=
  basis_iff check_e832468b6ebf_52 x
example : tests check_e832468b6ebf_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第五条（节选）　县级以上人民政府渔业行政主管部门可以在重要的渔业水域、渔港设渔政监督管理机构。
主体许可行为
-/
def check_02a90266dee8_5 : Rule := ⟨.may, none, some "县级以上人民政府渔业行政主管部门", "在重要的渔业水域、渔港设渔政监督管理机构"⟩
theorem rule_02a90266dee8_5 (x : Request) :
    basis check_02a90266dee8_5 x = .allowed ↔ established check_02a90266dee8_5 x :=
  basis_iff check_02a90266dee8_5 x
example : tests check_02a90266dee8_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第九条（节选）　任何单位和个人发现违反渔业船舶管理法律、法规行为的，有权向县级以上人民政府渔业行政主管部门和其他有关部门举报；
条件权利行使
-/
def check_aadfa7586b43_9 : Rule := ⟨.right, some "任何单位和个人发现违反渔业船舶管理法律、法规行为的", none, "向县级以上人民政府渔业行政主管部门和其他有关部门举报"⟩
theorem rule_aadfa7586b43_9 (x : Request) :
    basis check_aadfa7586b43_9 x = .entitled ↔ established check_aadfa7586b43_9 x :=
  basis_iff check_aadfa7586b43_9 x
example : tests check_aadfa7586b43_9 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省港口条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8c45bf311be
原文节选
第二十五条（节选）　港口所在地设区的市人民政府港口行政管理部门在审批前，可以委托不低于原施工图编制单位资质等级的另一设计单位审查施工图设计文件中涉及公共利益、公众安全、工程建设强制性标准的内容。
条件许可行为
-/
def check_eec7fa385f1c_25 : Rule := ⟨.may, some "港口所在地设区的市人民政府港口行政管理部门在审批前", none, "委托不低于原施工图编制单位资质等级的另一设计单位审查施工图设计文件中涉及公共利益、公众安全、工程建设强制性标准的内容"⟩
theorem rule_eec7fa385f1c_25 (x : Request) :
    basis check_eec7fa385f1c_25 x = .allowed ↔ established check_eec7fa385f1c_25 x :=
  basis_iff check_eec7fa385f1c_25 x
example : tests check_eec7fa385f1c_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第四十一条（节选）　负有港口污染防治监督管理职责的部门可以通过现场检查、视频监控等方法对港口污染防治情况进行监督检查。
主体许可行为
-/
def check_abfd3a490c9c_41 : Rule := ⟨.may, none, some "负有港口污染防治监督管理职责的部门", "通过现场检查、视频监控等方法对港口污染防治情况进行监督检查"⟩
theorem rule_abfd3a490c9c_41 (x : Request) :
    basis check_abfd3a490c9c_41 x = .allowed ↔ established check_abfd3a490c9c_41 x :=
  basis_iff check_abfd3a490c9c_41 x
example : tests check_abfd3a490c9c_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第三十七条（节选）　燃气用户对燃气计量装置准确度有异议的，可以向法定计量检定机构申请检定。
条件许可行为
-/
def check_b321c6bf1871_37 : Rule := ⟨.may, some "燃气用户对燃气计量装置准确度有异议的", none, "向法定计量检定机构申请检定"⟩
theorem rule_b321c6bf1871_37 (x : Request) :
    basis check_b321c6bf1871_37 x = .allowed ↔ established check_b321c6bf1871_37 x :=
  basis_iff check_b321c6bf1871_37 x
example : tests check_b321c6bf1871_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第十六条（节选）　生态环境主管部门和其他负有生态环境保护监督管理职责的部门可以通过现场检查、自动监测、遥感监测、无人机巡查、远红外摄像等方式对排放污染物的企业事业单位和其他生产经营者进行监督检查。
主体许可行为
-/
def check_11bc839b1335_16 : Rule := ⟨.may, none, some "生态环境主管部门和其他负有生态环境保护监督管理职责的部门", "通过现场检查、自动监测、遥感监测、无人机巡查、远红外摄像等方式对排放污染物的企业事业单位和其他生产经营者进行监督检查"⟩
theorem rule_11bc839b1335_16 (x : Request) :
    basis check_11bc839b1335_16 x = .allowed ↔ established check_11bc839b1335_16 x :=
  basis_iff check_11bc839b1335_16 x
example : tests check_11bc839b1335_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第六十一条（节选）　公民、法人和其他组织发现任何单位和个人有污染环境和破坏生态行为的，有权向生态环境主管部门或者其他负有生态环境保护监督管理职责的部门举报。
条件权利行使
-/
def check_11bc839b1335_61 : Rule := ⟨.right, some "公民、法人和其他组织发现任何单位和个人有污染环境和破坏生态行为的", none, "向生态环境主管部门或者其他负有生态环境保护监督管理职责的部门举报"⟩
theorem rule_11bc839b1335_61 (x : Request) :
    basis check_11bc839b1335_61 x = .entitled ↔ established check_11bc839b1335_61 x :=
  basis_iff check_11bc839b1335_61 x
example : tests check_11bc839b1335_61 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第六十二条（节选）　污染环境、破坏生态损害国家利益、社会公共利益的，检察机关和社会组织可以依法向人民法院提起生态环境公益诉讼。
条件许可行为
-/
def check_11bc839b1335_62 : Rule := ⟨.may, some "污染环境、破坏生态损害国家利益、社会公共利益的", some "检察机关和社会组织", "依法向人民法院提起生态环境公益诉讼"⟩
theorem rule_11bc839b1335_62 (x : Request) :
    basis check_11bc839b1335_62 x = .allowed ↔ established check_11bc839b1335_62 x :=
  basis_iff check_11bc839b1335_62 x
example : tests check_11bc839b1335_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第二十五条（节选）　知识产权权利人可以依法采取入股、转让、许可、质押等方式运用知识产权。
主体许可行为
-/
def check_e6bc2931737d_25 : Rule := ⟨.may, none, some "知识产权权利人", "依法采取入股、转让、许可、质押等方式运用知识产权"⟩
theorem rule_e6bc2931737d_25 (x : Request) :
    basis check_e6bc2931737d_25 x = .allowed ↔ established check_e6bc2931737d_25 x :=
  basis_iff check_e6bc2931737d_25 x
example : tests check_e6bc2931737d_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第五十条（节选）　发生知识产权纠纷时，当事人可以自行协商和解。
条件许可行为
-/
def check_e6bc2931737d_50 : Rule := ⟨.may, some "发生知识产权纠纷时", some "当事人", "自行协商和解"⟩
theorem rule_e6bc2931737d_50 (x : Request) :
    basis check_e6bc2931737d_50 x = .allowed ↔ established check_e6bc2931737d_50 x :=
  basis_iff check_e6bc2931737d_50 x
example : tests check_e6bc2931737d_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第五十二条（节选）　受处罚当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_b5e7776a47e1_52 : Rule := ⟨.may, some "受处罚当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_b5e7776a47e1_52 (x : Request) :
    basis check_b5e7776a47e1_52 x = .allowed ↔ established check_b5e7776a47e1_52 x :=
  basis_iff check_b5e7776a47e1_52 x
example : tests check_b5e7776a47e1_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第十七条（节选）　行业协会和平台企业可以根据管理和服务需要依法记录会员企业、入驻商户等的市场信用信息。
主体许可行为
-/
def check_c80fa973b298_17 : Rule := ⟨.may, none, some "行业协会和平台企业", "根据管理和服务需要依法记录会员企业、入驻商户等的市场信用信息"⟩
theorem rule_c80fa973b298_17 (x : Request) :
    basis check_c80fa973b298_17 x = .allowed ↔ established check_c80fa973b298_17 x :=
  basis_iff check_c80fa973b298_17 x
example : tests check_c80fa973b298_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第三十八条（节选）　金融机构可以对守信主体在融资授信、利率费率、还款方式等方面给予优惠或者便利；
主体许可行为
-/
def check_c80fa973b298_38 : Rule := ⟨.may, none, some "金融机构", "对守信主体在融资授信、利率费率、还款方式等方面给予优惠或者便利"⟩
theorem rule_c80fa973b298_38 (x : Request) :
    basis check_c80fa973b298_38 x = .allowed ↔ established check_c80fa973b298_38 x :=
  basis_iff check_c80fa973b298_38 x
example : tests check_c80fa973b298_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省社区矫正若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1
原文节选
第四条（节选）　社区矫正机构可以委托司法所承担社区矫正相关工作。
主体许可行为
-/
def check_6a4ee9848080_4 : Rule := ⟨.may, none, some "社区矫正机构", "委托司法所承担社区矫正相关工作"⟩
theorem rule_6a4ee9848080_4 (x : Request) :
    basis check_6a4ee9848080_4 x = .allowed ↔ established check_6a4ee9848080_4 x :=
  basis_iff check_6a4ee9848080_4 x
example : tests check_6a4ee9848080_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省社区矫正若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b45eb733d72d1
原文节选
第二十九条（节选）　社区矫正对象无其他基本医疗保障的，可以按照规定参加所在地的城乡居民基本医疗保险。
条件许可行为
-/
def check_6a4ee9848080_29 : Rule := ⟨.may, some "社区矫正对象无其他基本医疗保障的", none, "按照规定参加所在地的城乡居民基本医疗保险"⟩
theorem rule_6a4ee9848080_29 (x : Request) :
    basis check_6a4ee9848080_29 x = .allowed ↔ established check_6a4ee9848080_29 x :=
  basis_iff check_6a4ee9848080_29 x
example : tests check_6a4ee9848080_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第七条（节选）　公民有权劝阻、制止、检举和揭发赌博活动。
主体权利行使
-/
def check_993d59fb52a0_7 : Rule := ⟨.right, none, some "公民", "劝阻、制止、检举和揭发赌博活动"⟩
theorem rule_993d59fb52a0_7 (x : Request) :
    basis check_993d59fb52a0_7 x = .entitled ↔ established check_993d59fb52a0_7 x :=
  basis_iff check_993d59fb52a0_7 x
example : tests check_993d59fb52a0_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第二十三条（节选）　对公安机关作出的处罚裁决不服的，可以依法向上一级公安机关申请复议；
条件许可行为
-/
def check_993d59fb52a0_23 : Rule := ⟨.may, some "对公安机关作出的处罚裁决不服的", none, "依法向上一级公安机关申请复议"⟩
theorem rule_993d59fb52a0_23 (x : Request) :
    basis check_993d59fb52a0_23 x = .allowed ↔ established check_993d59fb52a0_23 x :=
  basis_iff check_993d59fb52a0_23 x
example : tests check_993d59fb52a0_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第三十三条（节选）　吸毒人员可以自愿到戒毒医疗机构接受戒毒治疗。
主体许可行为
-/
def check_4797477adf6c_33 : Rule := ⟨.may, none, some "吸毒人员", "自愿到戒毒医疗机构接受戒毒治疗"⟩
theorem rule_4797477adf6c_33 (x : Request) :
    basis check_4797477adf6c_33 x = .allowed ↔ established check_4797477adf6c_33 x :=
  basis_iff check_4797477adf6c_33 x
example : tests check_4797477adf6c_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第二十二条（节选）　省人民政府农业农村主管部门可以引导现代种业园区合理布局。
主体许可行为
-/
def check_072129e34398_22 : Rule := ⟨.may, none, some "省人民政府农业农村主管部门", "引导现代种业园区合理布局"⟩
theorem rule_072129e34398_22 (x : Request) :
    basis check_072129e34398_22 x = .allowed ↔ established check_072129e34398_22 x :=
  basis_iff check_072129e34398_22 x
example : tests check_072129e34398_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第六十六条（节选）　种业高层次人才、急需紧缺人才、长期在艰苦边远地区和基层一线工作的种业技术人才参加职称评审时，可以按照有关规定放宽资历、年限等限制。
条件许可行为
-/
def check_072129e34398_66 : Rule := ⟨.may, some "种业高层次人才、急需紧缺人才、长期在艰苦边远地区和基层一线工作的种业技术人才参加职称评审时", none, "按照有关规定放宽资历、年限等限制"⟩
theorem rule_072129e34398_66 (x : Request) :
    basis check_072129e34398_66 x = .allowed ↔ established check_072129e34398_66 x :=
  basis_iff check_072129e34398_66 x
example : tests check_072129e34398_66 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第七十二条（节选）　县级以上人民政府农业农村、林业草原、渔业主管部门可以委托具有法定资质的质量检验机构开展抽（扦）样和样品检验。
主体许可行为
-/
def check_072129e34398_72 : Rule := ⟨.may, none, some "县级以上人民政府农业农村、林业草原、渔业主管部门", "委托具有法定资质的质量检验机构开展抽（扦）样和样品检验"⟩
theorem rule_072129e34398_72 (x : Request) :
    basis check_072129e34398_72 x = .allowed ↔ established check_072129e34398_72 x :=
  basis_iff check_072129e34398_72 x
example : tests check_072129e34398_72 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第五十二条（节选）　创业投资机构、融资性担保机构、融资租赁机构为企业技术创新融资提供服务的，可以依法享受税收优惠。
条件许可行为
-/
def check_cbd3cffa2f55_52 : Rule := ⟨.may, some "创业投资机构、融资性担保机构、融资租赁机构为企业技术创新融资提供服务的", none, "依法享受税收优惠"⟩
theorem rule_cbd3cffa2f55_52 (x : Request) :
    basis check_cbd3cffa2f55_52 x = .allowed ↔ established check_cbd3cffa2f55_52 x :=
  basis_iff check_cbd3cffa2f55_52 x
example : tests check_cbd3cffa2f55_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第八条（节选）　公民、法人和其他组织有权劝阻、投诉和举报妨碍绿化、破坏生态环境的行为。
主体权利行使
-/
def check_9227b2ae6c0c_8 : Rule := ⟨.right, none, some "公民、法人和其他组织", "劝阻、投诉和举报妨碍绿化、破坏生态环境的行为"⟩
theorem rule_9227b2ae6c0c_8 (x : Request) :
    basis check_9227b2ae6c0c_8 x = .entitled ↔ established check_9227b2ae6c0c_8 x :=
  basis_iff check_9227b2ae6c0c_8 x
example : tests check_9227b2ae6c0c_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第三十九条（节选）　有条件的单位可以在当地人民政府绿化委员会的指导下建立义务植树基地。
主体许可行为
-/
def check_9227b2ae6c0c_39 : Rule := ⟨.may, none, some "有条件的单位", "在当地人民政府绿化委员会的指导下建立义务植树基地"⟩
theorem rule_9227b2ae6c0c_39 (x : Request) :
    basis check_9227b2ae6c0c_39 x = .allowed ↔ established check_9227b2ae6c0c_39 x :=
  basis_iff check_9227b2ae6c0c_39 x
example : tests check_9227b2ae6c0c_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第十八条（节选）　取水许可机关可以对项目工程建设期和运行期用水量分别进行核定。
主体许可行为
-/
def check_353a25516855_18 : Rule := ⟨.may, none, some "取水许可机关", "对项目工程建设期和运行期用水量分别进行核定"⟩
theorem rule_353a25516855_18 (x : Request) :
    basis check_353a25516855_18 x = .allowed ↔ established check_353a25516855_18 x :=
  basis_iff check_353a25516855_18 x
example : tests check_353a25516855_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第二十三条（节选）　有关行业协会等社会团体可以协调相关市场主体共同制定团体节水标准。
主体许可行为
-/
def check_353a25516855_23 : Rule := ⟨.may, none, some "有关行业协会等社会团体", "协调相关市场主体共同制定团体节水标准"⟩
theorem rule_353a25516855_23 (x : Request) :
    basis check_353a25516855_23 x = .allowed ↔ established check_353a25516855_23 x :=
  basis_iff check_353a25516855_23 x
example : tests check_353a25516855_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第三十五条（节选）　设区的市人民政府节能主管部门可以根据本地实际确定本行政区域内的重点用能单位。
主体许可行为
-/
def check_4c37fd95da13_35 : Rule := ⟨.may, none, some "设区的市人民政府节能主管部门", "根据本地实际确定本行政区域内的重点用能单位"⟩
theorem rule_4c37fd95da13_35 (x : Request) :
    basis check_4c37fd95da13_35 x = .allowed ↔ established check_4c37fd95da13_35 x :=
  basis_iff check_4c37fd95da13_35 x
example : tests check_4c37fd95da13_35 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第二十三条（节选）　行政执法监督机关认为行政执法监督事项涉及被监督机关以外单位职责的，可以提请有关单位予以协助。
条件许可行为
-/
def check_a9b7f9daf9b9_23 : Rule := ⟨.may, some "行政执法监督机关认为行政执法监督事项涉及被监督机关以外单位职责的", none, "提请有关单位予以协助"⟩
theorem rule_a9b7f9daf9b9_23 (x : Request) :
    basis check_a9b7f9daf9b9_23 x = .allowed ↔ established check_a9b7f9daf9b9_23 x :=
  basis_iff check_a9b7f9daf9b9_23 x
example : tests check_a9b7f9daf9b9_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第四十六条（节选）　当事人对行政处罚决定或者行政强制措施决定不服的，可以依法申请行政复议或者向人民法院起诉。
条件许可行为
-/
def check_e319d6a5d829_46 : Rule := ⟨.may, some "当事人对行政处罚决定或者行政强制措施决定不服的", none, "依法申请行政复议或者向人民法院起诉"⟩
theorem rule_e319d6a5d829_46 (x : Request) :
    basis check_e319d6a5d829_46 x = .allowed ↔ established check_e319d6a5d829_46 x :=
  basis_iff check_e319d6a5d829_46 x
example : tests check_e319d6a5d829_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第四十四条（节选）　初次创办小微企业需要租用经营场地的，可以按照规定享受场地租金补贴。
条件许可行为
-/
def check_9542cafb405c_44 : Rule := ⟨.may, some "初次创办小微企业需要租用经营场地的", none, "按照规定享受场地租金补贴"⟩
theorem rule_9542cafb405c_44 (x : Request) :
    basis check_9542cafb405c_44 x = .allowed ↔ established check_9542cafb405c_44 x :=
  basis_iff check_9542cafb405c_44 x
example : tests check_9542cafb405c_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第七十四条（节选）　退役军人对省人民政府退役军人工作主管部门作出的中止、降低或者取消其退役相关待遇的决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_9542cafb405c_74 : Rule := ⟨.may, some "退役军人对省人民政府退役军人工作主管部门作出的中止、降低或者取消其退役相关待遇的决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_9542cafb405c_74 (x : Request) :
    basis check_9542cafb405c_74 x = .allowed ↔ established check_9542cafb405c_74 x :=
  basis_iff check_9542cafb405c_74 x
example : tests check_9542cafb405c_74 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第三十一条（节选）　公民、法人或者其他组织有权揭发、检举司法、行政执法机关及其工作人员执法违法的行为。
主体权利行使
-/
def check_cf68aa3299a4_31 : Rule := ⟨.right, none, some "公民、法人或者其他组织", "揭发、检举司法、行政执法机关及其工作人员执法违法的行为"⟩
theorem rule_cf68aa3299a4_31 (x : Request) :
    basis check_cf68aa3299a4_31 x = .entitled ↔ established check_cf68aa3299a4_31 x :=
  basis_iff check_cf68aa3299a4_31 x
example : tests check_cf68aa3299a4_31 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第四十九条（节选）　省人民政府文物主管部门可以对未履行长城保护职责或者履行职责不到位造成恶劣社会影响的设区的市、县（市、区）人民政府进行约谈。
主体许可行为
-/
def check_ef59704e481b_49 : Rule := ⟨.may, none, some "省人民政府文物主管部门", "对未履行长城保护职责或者履行职责不到位造成恶劣社会影响的设区的市、县（市、区）人民政府进行约谈"⟩
theorem rule_ef59704e481b_49 (x : Request) :
    basis check_ef59704e481b_49 x = .allowed ↔ established check_ef59704e481b_49 x :=
  basis_iff check_ef59704e481b_49 x
example : tests check_ef59704e481b_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第五十五条（节选）　符合法律规定的国家机关和社会组织对破坏长城、造成损害的，可以依法提起公益诉讼。
条件许可行为
-/
def check_ef59704e481b_55 : Rule := ⟨.may, some "符合法律规定的国家机关和社会组织对破坏长城、造成损害的", none, "依法提起公益诉讼"⟩
theorem rule_ef59704e481b_55 (x : Request) :
    basis check_ef59704e481b_55 x = .allowed ↔ established check_ef59704e481b_55 x :=
  basis_iff check_ef59704e481b_55 x
example : tests check_ef59704e481b_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第十条（节选）　公民、法人或者其他组织认为某项非物质文化遗产项目体现当地优秀传统文化且具有历史、文学、艺术、科学价值的，可以向县级以上人民政府文化主管部门提出列入非物质文化遗产代表性项目名录的建议。
条件许可行为
-/
def check_0930f9e5febf_10 : Rule := ⟨.may, some "公民、法人或者其他组织认为某项非物质文化遗产项目体现当地优秀传统文化且具有历史、文学、艺术、科学价值的", none, "向县级以上人民政府文化主管部门提出列入非物质文化遗产代表性项目名录的建议"⟩
theorem rule_0930f9e5febf_10 (x : Request) :
    basis check_0930f9e5febf_10 x = .allowed ↔ established check_0930f9e5febf_10 x :=
  basis_iff check_0930f9e5febf_10 x
example : tests check_0930f9e5febf_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第四十六条（节选）　审计查出的突出问题涉及下级人民政府的，可以与下级人民代表大会常务委员会协同开展跟踪监督。
条件许可行为
-/
def check_7de628630cf4_46 : Rule := ⟨.may, some "审计查出的突出问题涉及下级人民政府的", none, "与下级人民代表大会常务委员会协同开展跟踪监督"⟩
theorem rule_7de628630cf4_46 (x : Request) :
    basis check_7de628630cf4_46 x = .allowed ↔ established check_7de628630cf4_46 x :=
  basis_iff check_7de628630cf4_46 x
example : tests check_7de628630cf4_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第二十七条（节选）　干预未成年人不良行为遇到困难的，可以向有关国家机关、人民团体、学校、居民委员会、村民委员会或者有关社会组织等寻求帮助；
条件许可行为
-/
def check_b7359f663cf3_27 : Rule := ⟨.may, some "干预未成年人不良行为遇到困难的", none, "向有关国家机关、人民团体、学校、居民委员会、村民委员会或者有关社会组织等寻求帮助"⟩
theorem rule_b7359f663cf3_27 (x : Request) :
    basis check_b7359f663cf3_27 x = .allowed ↔ established check_b7359f663cf3_27 x :=
  basis_iff check_b7359f663cf3_27 x
example : tests check_b7359f663cf3_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第八条（节选）　省人民政府卫生健康主管部门可以会同市场监督管理部门组织制定小作坊、小餐饮、小摊点相关食品安全地方标准。
主体许可行为
-/
def check_aa22771d1c87_8 : Rule := ⟨.may, none, some "省人民政府卫生健康主管部门", "会同市场监督管理部门组织制定小作坊、小餐饮、小摊点相关食品安全地方标准"⟩
theorem rule_aa22771d1c87_8 (x : Request) :
    basis check_aa22771d1c87_8 x = .allowed ↔ established check_aa22771d1c87_8 x :=
  basis_iff check_aa22771d1c87_8 x
example : tests check_aa22771d1c87_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a94ad265fc0
原文节选
第六条（节选）　任何单位和个人发现餐饮服务从业人员未佩戴口罩或者未规范佩戴口罩的，有权向市场监督管理部门举报。
条件权利行使
-/
def check_cadbf7215281_6 : Rule := ⟨.right, some "任何单位和个人发现餐饮服务从业人员未佩戴口罩或者未规范佩戴口罩的", none, "向市场监督管理部门举报"⟩
theorem rule_cadbf7215281_6 (x : Request) :
    basis check_cadbf7215281_6 x = .entitled ↔ established check_cadbf7215281_6 x :=
  basis_iff check_cadbf7215281_6 x
example : tests check_cadbf7215281_6 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第十条（节选）　对雄安新区内县级人民政府有关部门作出的行政行为不服的，可以向该县级人民政府申请行政复议；
条件许可行为
-/
def check_c3cbbfd622d8_10 : Rule := ⟨.may, some "对雄安新区内县级人民政府有关部门作出的行政行为不服的", none, "向该县级人民政府申请行政复议"⟩
theorem rule_c3cbbfd622d8_10 (x : Request) :
    basis check_c3cbbfd622d8_10 x = .allowed ↔ established check_c3cbbfd622d8_10 x :=
  basis_iff check_c3cbbfd622d8_10 x
example : tests check_c3cbbfd622d8_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第七十一条（节选）　白洋淀流域县级以上人民政府可以通过设立公益岗位、成立专门管护队伍以及通过政府购买服务方式加强对白洋淀流域生态环境的巡查和保护工作。
主体许可行为
-/
def check_907bf1a50a3d_71 : Rule := ⟨.may, none, some "白洋淀流域县级以上人民政府", "通过设立公益岗位、成立专门管护队伍以及通过政府购买服务方式加强对白洋淀流域生态环境的巡查和保护工作"⟩
theorem rule_907bf1a50a3d_71 (x : Request) :
    basis check_907bf1a50a3d_71 x = .allowed ↔ established check_907bf1a50a3d_71 x :=
  basis_iff check_907bf1a50a3d_71 x
example : tests check_907bf1a50a3d_71 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
