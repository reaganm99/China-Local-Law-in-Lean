import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第十八条（节选）　擅自搭挂电力线路的，供电企业有权要求搭挂方拆除搭挂；
条件权利行使
-/
def check_0ce5bdf6fc37_18 : Rule := ⟨.right, some "擅自搭挂电力线路的", some "供电企业", "要求搭挂方拆除搭挂"⟩
theorem rule_0ce5bdf6fc37_18 (x : Request) :
    basis check_0ce5bdf6fc37_18 x = .entitled ↔ established check_0ce5bdf6fc37_18 x :=
  basis_iff check_0ce5bdf6fc37_18 x
example : tests check_0ce5bdf6fc37_18 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第二十四条（节选）　市、县（市、区）人民政府电力管理部门可以配备电力监督检查人员。
主体许可行为
-/
def check_0ce5bdf6fc37_24 : Rule := ⟨.may, none, some "市、县（市、区）人民政府电力管理部门", "配备电力监督检查人员"⟩
theorem rule_0ce5bdf6fc37_24 (x : Request) :
    basis check_0ce5bdf6fc37_24 x = .allowed ↔ established check_0ce5bdf6fc37_24 x :=
  basis_iff check_0ce5bdf6fc37_24 x
example : tests check_0ce5bdf6fc37_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第十七条（节选）　历史建筑保护责任人按照保护规划和保护图则的要求对历史建筑进行修缮且已验收合格的，市、县（市、区）人民政府可以根据其维护修缮的面积、程度和质量等情况给予资金补助。
条件许可行为
-/
def check_89a2459f3a48_17 : Rule := ⟨.may, some "历史建筑保护责任人按照保护规划和保护图则的要求对历史建筑进行修缮且已验收合格的", some "市、县（市、区）人民政府", "根据其维护修缮的面积、程度和质量等情况给予资金补助"⟩
theorem rule_89a2459f3a48_17 (x : Request) :
    basis check_89a2459f3a48_17 x = .allowed ↔ established check_89a2459f3a48_17 x :=
  basis_iff check_89a2459f3a48_17 x
example : tests check_89a2459f3a48_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第十九条（节选）　市、县（市、区）人民政府可以通过收购、产权置换、租赁等方式对非国有历史建筑进行合理利用。
主体许可行为
-/
def check_89a2459f3a48_19 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "通过收购、产权置换、租赁等方式对非国有历史建筑进行合理利用"⟩
theorem rule_89a2459f3a48_19 (x : Request) :
    basis check_89a2459f3a48_19 x = .allowed ↔ established check_89a2459f3a48_19 x :=
  basis_iff check_89a2459f3a48_19 x
example : tests check_89a2459f3a48_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第八条（节选）　任何单位和个人有权对影响市容和环境卫生的行为进行劝阻、举报和投诉。
主体权利行使
-/
def check_6d9a4a2ff15a_8 : Rule := ⟨.right, none, some "任何单位和个人", "对影响市容和环境卫生的行为进行劝阻、举报和投诉"⟩
theorem rule_6d9a4a2ff15a_8 (x : Request) :
    basis check_6d9a4a2ff15a_8 x = .entitled ↔ established check_6d9a4a2ff15a_8 x :=
  basis_iff check_6d9a4a2ff15a_8 x
example : tests check_6d9a4a2ff15a_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第二十二条（节选）　市、县（市、区）人民政府可以采取投资补助、贷款贴息等方式支持建设城市生活垃圾分类收运处理设施。
主体许可行为
-/
def check_6b16d6615c3e_22 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "采取投资补助、贷款贴息等方式支持建设城市生活垃圾分类收运处理设施"⟩
theorem rule_6b16d6615c3e_22 (x : Request) :
    basis check_6b16d6615c3e_22 x = .allowed ↔ established check_6b16d6615c3e_22 x :=
  basis_iff check_6b16d6615c3e_22 x
example : tests check_6b16d6615c3e_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
