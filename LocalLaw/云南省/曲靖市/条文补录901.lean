import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文节选
第十二条（节选）　任何单位和个人有权对损害万峰湖生态环境的行为进行劝阻、举报和控告。
主体权利行使
-/
def check_4495c8815c41_12 : Rule := ⟨.right, none, some "任何单位和个人", "对损害万峰湖生态环境的行为进行劝阻、举报和控告"⟩
theorem rule_4495c8815c41_12 (x : Request) :
    basis check_4495c8815c41_12 x = .entitled ↔ established check_4495c8815c41_12 x :=
  basis_iff check_4495c8815c41_12 x
example : tests check_4495c8815c41_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第十条（节选）　尚未编制立法规划前，可以实行立法项目库管理。
条件许可行为
-/
def check_79d7e9ae22cb_10 : Rule := ⟨.may, some "尚未编制立法规划前", none, "实行立法项目库管理"⟩
theorem rule_79d7e9ae22cb_10 (x : Request) :
    basis check_79d7e9ae22cb_10 x = .allowed ↔ established check_79d7e9ae22cb_10 x :=
  basis_iff check_79d7e9ae22cb_10 x
example : tests check_79d7e9ae22cb_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第七十六条（节选）　有关委员会可以组织或者委托第三方对市地方性法规及其有关规定进行立法后评估。
主体许可行为
-/
def check_79d7e9ae22cb_76 : Rule := ⟨.may, none, some "有关委员会", "组织或者委托第三方对市地方性法规及其有关规定进行立法后评估"⟩
theorem rule_79d7e9ae22cb_76 (x : Request) :
    basis check_79d7e9ae22cb_76 x = .allowed ↔ established check_79d7e9ae22cb_76 x :=
  basis_iff check_79d7e9ae22cb_76 x
example : tests check_79d7e9ae22cb_76 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第七十九条（节选）　市人民代表大会及其常务委员会会议审议地方性法规案时，可以邀请市人大常委会立法咨询专家和基层立法联系点负责人列席会议。
条件许可行为
-/
def check_79d7e9ae22cb_79 : Rule := ⟨.may, some "市人民代表大会及其常务委员会会议审议地方性法规案时", none, "邀请市人大常委会立法咨询专家和基层立法联系点负责人列席会议"⟩
theorem rule_79d7e9ae22cb_79 (x : Request) :
    basis check_79d7e9ae22cb_79 x = .allowed ↔ established check_79d7e9ae22cb_79 x :=
  basis_iff check_79d7e9ae22cb_79 x
example : tests check_79d7e9ae22cb_79 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《曲靖市会泽历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0ba5898371ce
原文节选
第十九条（节选）　不能通过上述两种方式处理的，会泽县人民政府可以依法征收。
条件许可行为
-/
def check_0fee583408cd_19 : Rule := ⟨.may, some "不能通过上述两种方式处理的", some "会泽县人民政府", "依法征收"⟩
theorem rule_0fee583408cd_19 (x : Request) :
    basis check_0fee583408cd_19 x = .allowed ↔ established check_0fee583408cd_19 x :=
  basis_iff check_0fee583408cd_19 x
example : tests check_0fee583408cd_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第十三条（节选）　当事人或者利害关系人对行政处罚或者行政强制不服的，有权依法申请行政复议或者提起行政诉讼。
条件权利行使
-/
def check_41f9608dc501_13 : Rule := ⟨.right, some "当事人或者利害关系人对行政处罚或者行政强制不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_41f9608dc501_13 (x : Request) :
    basis check_41f9608dc501_13 x = .entitled ↔ established check_41f9608dc501_13 x :=
  basis_iff check_41f9608dc501_13 x
example : tests check_41f9608dc501_13 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第二十条（节选）　当事人在调解过程中就全部或者部分争议事项达成协议的，调解组织可以制作调解协议；
条件许可行为
-/
def check_4a84919ae7a7_20 : Rule := ⟨.may, some "当事人在调解过程中就全部或者部分争议事项达成协议的", some "调解组织", "制作调解协议"⟩
theorem rule_4a84919ae7a7_20 (x : Request) :
    basis check_4a84919ae7a7_20 x = .allowed ↔ established check_4a84919ae7a7_20 x :=
  basis_iff check_4a84919ae7a7_20 x
example : tests check_4a84919ae7a7_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第三十二条（节选）　当事人认为行政机关的具体行政行为侵犯其合法权益的，可以向行政复议机关提出行政复议申请。
条件许可行为
-/
def check_4a84919ae7a7_32 : Rule := ⟨.may, some "当事人认为行政机关的具体行政行为侵犯其合法权益的", none, "向行政复议机关提出行政复议申请"⟩
theorem rule_4a84919ae7a7_32 (x : Request) :
    basis check_4a84919ae7a7_32 x = .allowed ↔ established check_4a84919ae7a7_32 x :=
  basis_iff check_4a84919ae7a7_32 x
example : tests check_4a84919ae7a7_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《曲靖市建设工程施工现场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643add290976fc
原文节选
第十条（节选）　建设工程开工前，建设单位可以委托具备相应资质的机构对施工影响范围内的建筑物、构筑物和地下管线等进行保全鉴定。
条件许可行为
-/
def check_cb872867fa85_10 : Rule := ⟨.may, some "建设工程开工前", some "建设单位", "委托具备相应资质的机构对施工影响范围内的建筑物、构筑物和地下管线等进行保全鉴定"⟩
theorem rule_cb872867fa85_10 (x : Request) :
    basis check_cb872867fa85_10 x = .allowed ↔ established check_cb872867fa85_10 x :=
  basis_iff check_cb872867fa85_10 x
example : tests check_cb872867fa85_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第十一条（节选）　公民、法人和其他组织可以向市、县（市、区）文化和旅游（文物）、退役军人事务等部门提出列入红色资源名录的建议。
主体许可行为
-/
def check_aa0101900a5b_11 : Rule := ⟨.may, none, some "公民、法人和其他组织", "向市、县（市、区）文化和旅游（文物）、退役军人事务等部门提出列入红色资源名录的建议"⟩
theorem rule_aa0101900a5b_11 (x : Request) :
    basis check_aa0101900a5b_11 x = .allowed ↔ established check_aa0101900a5b_11 x :=
  basis_iff check_aa0101900a5b_11 x
example : tests check_aa0101900a5b_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
