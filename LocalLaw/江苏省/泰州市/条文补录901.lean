import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第四十一条（节选）　交接时，可以邀请住宅物业所在地村民委员会、居民委员会参加。
条件许可行为
-/
def check_c919c7221288_41 : Rule := ⟨.may, some "交接时", none, "邀请住宅物业所在地村民委员会、居民委员会参加"⟩
theorem rule_c919c7221288_41 (x : Request) :
    basis check_c919c7221288_41 x = .allowed ↔ established check_c919c7221288_41 x :=
  basis_iff check_c919c7221288_41 x
example : tests check_c919c7221288_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第四十五条（节选）　违反住宅物业管理区域内公共停车管理规定的，业主委员会或者物业服务人可以请求公安机关、消防救援机构协助处理。
条件许可行为
-/
def check_c919c7221288_45 : Rule := ⟨.may, some "违反住宅物业管理区域内公共停车管理规定的", some "业主委员会或者物业服务人", "请求公安机关、消防救援机构协助处理"⟩
theorem rule_c919c7221288_45 (x : Request) :
    basis check_c919c7221288_45 x = .allowed ↔ established check_c919c7221288_45 x :=
  basis_iff check_c919c7221288_45 x
example : tests check_c919c7221288_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第五十七条（节选）　逾期仍不交纳的，业主委员会可以依法向人民法院提起诉讼。
条件许可行为
-/
def check_c919c7221288_57 : Rule := ⟨.may, some "逾期仍不交纳的", some "业主委员会", "依法向人民法院提起诉讼"⟩
theorem rule_c919c7221288_57 (x : Request) :
    basis check_c919c7221288_57 x = .allowed ↔ established check_c919c7221288_57 x :=
  basis_iff check_c919c7221288_57 x
example : tests check_c919c7221288_57 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第八条（节选）　农村集体经济组织可以依法以集体经营性建设用地使用权入股、联营等方式与其他单位和个人共建养老服务设施。
主体许可行为
-/
def check_7ba8c41acfe3_8 : Rule := ⟨.may, none, some "农村集体经济组织", "依法以集体经营性建设用地使用权入股、联营等方式与其他单位和个人共建养老服务设施"⟩
theorem rule_7ba8c41acfe3_8 (x : Request) :
    basis check_7ba8c41acfe3_8 x = .allowed ↔ established check_7ba8c41acfe3_8 x :=
  basis_iff check_7ba8c41acfe3_8 x
example : tests check_7ba8c41acfe3_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第三十八条（节选）　养老服务组织投保综合责任险或者意外伤害险的，市、县级市（区）人民政府可以给予相应补贴。
条件许可行为
-/
def check_7ba8c41acfe3_38 : Rule := ⟨.may, some "养老服务组织投保综合责任险或者意外伤害险的", some "市、县级市（区）人民政府", "给予相应补贴"⟩
theorem rule_7ba8c41acfe3_38 (x : Request) :
    basis check_7ba8c41acfe3_38 x = .allowed ↔ established check_7ba8c41acfe3_38 x :=
  basis_iff check_7ba8c41acfe3_38 x
example : tests check_7ba8c41acfe3_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第三十五条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_d069e9d7b926_35 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_d069e9d7b926_35 (x : Request) :
    basis check_d069e9d7b926_35 x = .allowed ↔ established check_d069e9d7b926_35 x :=
  basis_iff check_d069e9d7b926_35 x
example : tests check_d069e9d7b926_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第七十六条（节选）　专门委员会、常务委员会工作机构可以组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_d069e9d7b926_76 : Rule := ⟨.may, none, some "专门委员会、常务委员会工作机构", "组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_d069e9d7b926_76 (x : Request) :
    basis check_d069e9d7b926_76 x = .allowed ↔ established check_d069e9d7b926_76 x :=
  basis_iff check_d069e9d7b926_76 x
example : tests check_d069e9d7b926_76 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第三十四条（节选）　保护责任人可以要求有关主管部门派员到现场提供必要的技术指导。
主体许可行为
-/
def check_906544868dc1_34 : Rule := ⟨.may, none, some "保护责任人", "要求有关主管部门派员到现场提供必要的技术指导"⟩
theorem rule_906544868dc1_34 (x : Request) :
    basis check_906544868dc1_34 x = .allowed ↔ established check_906544868dc1_34 x :=
  basis_iff check_906544868dc1_34 x
example : tests check_906544868dc1_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第二十三条（节选）　任何单位和个人发现房屋存在安全隐患的，有权向房屋所在地乡镇人民政府、街道办事处报告。
条件权利行使
-/
def check_37e02e8eeca7_23 : Rule := ⟨.right, some "任何单位和个人发现房屋存在安全隐患的", none, "向房屋所在地乡镇人民政府、街道办事处报告"⟩
theorem rule_37e02e8eeca7_23 (x : Request) :
    basis check_37e02e8eeca7_23 x = .entitled ↔ established check_37e02e8eeca7_23 x :=
  basis_iff check_37e02e8eeca7_23 x
example : tests check_37e02e8eeca7_23 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第二十三条（节选）　行政执法人员在查处不文明行为时，有权要求行为人提供姓名、住址、联系方式等基本信息。
条件权利行使
-/
def check_d81e3b84bb66_23 : Rule := ⟨.right, some "行政执法人员在查处不文明行为时", none, "要求行为人提供姓名、住址、联系方式等基本信息"⟩
theorem rule_d81e3b84bb66_23 (x : Request) :
    basis check_d81e3b84bb66_23 x = .entitled ↔ established check_d81e3b84bb66_23 x :=
  basis_iff check_d81e3b84bb66_23 x
example : tests check_d81e3b84bb66_23 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第三十五条（节选）　企业制定、执行的标准达到国际、国内先进水平的，可以在政府质量奖评选、专项资金支持等方面予以激励。
条件许可行为
-/
def check_8b345bf64c37_35 : Rule := ⟨.may, some "企业制定、执行的标准达到国际、国内先进水平的", none, "在政府质量奖评选、专项资金支持等方面予以激励"⟩
theorem rule_8b345bf64c37_35 (x : Request) :
    basis check_8b345bf64c37_35 x = .allowed ↔ established check_8b345bf64c37_35 x :=
  basis_iff check_8b345bf64c37_35 x
example : tests check_8b345bf64c37_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第三十九条（节选）　任何单位和个人有权向标准化行政主管部门和有关行政主管部门举报、投诉标准化工作中的违法行为。
主体权利行使
-/
def check_8b345bf64c37_39 : Rule := ⟨.right, none, some "任何单位和个人", "向标准化行政主管部门和有关行政主管部门举报、投诉标准化工作中的违法行为"⟩
theorem rule_8b345bf64c37_39 (x : Request) :
    basis check_8b345bf64c37_39 x = .entitled ↔ established check_8b345bf64c37_39 x :=
  basis_iff check_8b345bf64c37_39 x
example : tests check_8b345bf64c37_39 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932
原文节选
第二十八条（节选）　高等学校学生在校期间参加无偿献血或者捐献造血干细胞的，学校可以给予德育学分考核加分和适当奖励。
条件许可行为
-/
def check_75d69d44958f_28 : Rule := ⟨.may, some "高等学校学生在校期间参加无偿献血或者捐献造血干细胞的", some "学校", "给予德育学分考核加分和适当奖励"⟩
theorem rule_75d69d44958f_28 (x : Request) :
    basis check_75d69d44958f_28 x = .allowed ↔ established check_75d69d44958f_28 x :=
  basis_iff check_75d69d44958f_28 x
example : tests check_75d69d44958f_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第七条（节选）　任何单位和个人有权依法对破坏绿化成果和绿化设施的行为进行制止、投诉和举报。
主体权利行使
-/
def check_737f61e9ffd7_7 : Rule := ⟨.right, none, some "任何单位和个人", "依法对破坏绿化成果和绿化设施的行为进行制止、投诉和举报"⟩
theorem rule_737f61e9ffd7_7 (x : Request) :
    basis check_737f61e9ffd7_7 x = .entitled ↔ established check_737f61e9ffd7_7 x :=
  basis_iff check_737f61e9ffd7_7 x
example : tests check_737f61e9ffd7_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
