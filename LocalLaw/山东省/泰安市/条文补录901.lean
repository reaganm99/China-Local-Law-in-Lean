import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第二十三条（节选）　允许犬只进入的，可以设置犬只活动区域。
条件许可行为
-/
def check_c99f1a381330_23 : Rule := ⟨.may, some "允许犬只进入的", none, "设置犬只活动区域"⟩
theorem rule_c99f1a381330_23 (x : Request) :
    basis check_c99f1a381330_23 x = .allowed ↔ established check_c99f1a381330_23 x :=
  basis_iff check_c99f1a381330_23 x
example : tests check_c99f1a381330_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第三十二条（节选）　市、县（市、区）人民政府可以采取政府购买服务等方式向社会购买犬只收容留检服务。
主体许可行为
-/
def check_c99f1a381330_32 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "采取政府购买服务等方式向社会购买犬只收容留检服务"⟩
theorem rule_c99f1a381330_32 (x : Request) :
    basis check_c99f1a381330_32 x = .allowed ↔ established check_c99f1a381330_32 x :=
  basis_iff check_c99f1a381330_32 x
example : tests check_c99f1a381330_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第三十一条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_deea71102baa_31 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_deea71102baa_31 (x : Request) :
    basis check_deea71102baa_31 x = .allowed ↔ established check_deea71102baa_31 x :=
  basis_iff check_deea71102baa_31 x
example : tests check_deea71102baa_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第三十一条（节选）　法律援助机构为经济困难符合法定条件的老年人提供法律援助服务时，可以通过信息共享查询或者申请人进行个人诚信承诺等方式核查其经济状况。
条件许可行为
-/
def check_640fdb30557a_31 : Rule := ⟨.may, some "法律援助机构为经济困难符合法定条件的老年人提供法律援助服务时", none, "通过信息共享查询或者申请人进行个人诚信承诺等方式核查其经济状况"⟩
theorem rule_640fdb30557a_31 (x : Request) :
    basis check_640fdb30557a_31 x = .allowed ↔ established check_640fdb30557a_31 x :=
  basis_iff check_640fdb30557a_31 x
example : tests check_640fdb30557a_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第三十一条（节选）　高等学校、中等职业学校可以将学生参与志愿服务活动纳入实践学分管理。
主体许可行为
-/
def check_bac16612ad55_31 : Rule := ⟨.may, none, some "高等学校、中等职业学校", "将学生参与志愿服务活动纳入实践学分管理"⟩
theorem rule_bac16612ad55_31 (x : Request) :
    basis check_bac16612ad55_31 x = .allowed ↔ established check_bac16612ad55_31 x :=
  basis_iff check_bac16612ad55_31 x
example : tests check_bac16612ad55_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第四十四条（节选）　任何单位和个人有权劝阻、制止不文明行为；
主体权利行使
-/
def check_b547e52de0d2_44 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻、制止不文明行为"⟩
theorem rule_b547e52de0d2_44 (x : Request) :
    basis check_b547e52de0d2_44 x = .entitled ↔ established check_b547e52de0d2_44 x :=
  basis_iff check_b547e52de0d2_44 x
example : tests check_b547e52de0d2_44 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第三十四条（节选）　市、县（市、区）人民代表大会常务委员会可以采取听取工作报告、执法检查、专题调研、视察、质询、询问等方式对新型工业化促进工作进行监督。
主体许可行为
-/
def check_54774c10cd03_34 : Rule := ⟨.may, none, some "市、县（市、区）人民代表大会常务委员会", "采取听取工作报告、执法检查、专题调研、视察、质询、询问等方式对新型工业化促进工作进行监督"⟩
theorem rule_54774c10cd03_34 (x : Request) :
    basis check_54774c10cd03_34 x = .allowed ↔ established check_54774c10cd03_34 x :=
  basis_iff check_54774c10cd03_34 x
example : tests check_54774c10cd03_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee
原文节选
第十六条（节选）　任何单位和个人有权对违法燃放、经营、储存烟花爆竹的行为向公安机关、安监部门进行举报。
主体权利行使
-/
def check_c8210db2d647_16 : Rule := ⟨.right, none, some "任何单位和个人", "对违法燃放、经营、储存烟花爆竹的行为向公安机关、安监部门进行举报"⟩
theorem rule_c8210db2d647_16 (x : Request) :
    basis check_c8210db2d647_16 x = .entitled ↔ established check_c8210db2d647_16 x :=
  basis_iff check_c8210db2d647_16 x
example : tests check_c8210db2d647_16 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第十九条（节选）　献血者累计献血一千毫升以上的，可以终身享受无限量的免费用血。
条件许可行为
-/
def check_9d554cd35a04_19 : Rule := ⟨.may, some "献血者累计献血一千毫升以上的", none, "终身享受无限量的免费用血"⟩
theorem rule_9d554cd35a04_19 (x : Request) :
    basis check_9d554cd35a04_19 x = .allowed ↔ established check_9d554cd35a04_19 x :=
  basis_iff check_9d554cd35a04_19 x
example : tests check_9d554cd35a04_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
