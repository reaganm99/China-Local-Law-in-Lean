import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第三十二条（节选）　农业灌溉取用地下水暂不具备计量条件的，可以采用以电折水等间接方式进行计量。
条件许可行为
-/
def check_c03a27a1bde6_32 : Rule := ⟨.may, some "农业灌溉取用地下水暂不具备计量条件的", none, "采用以电折水等间接方式进行计量"⟩
theorem rule_c03a27a1bde6_32 (x : Request) :
    basis check_c03a27a1bde6_32 x = .allowed ↔ established check_c03a27a1bde6_32 x :=
  basis_iff check_c03a27a1bde6_32 x
example : tests check_c03a27a1bde6_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第九条（节选）　责任人可以委托相关专业服务公司承担责任区的日常管理服务工作。
主体许可行为
-/
def check_9967c2792ecc_9 : Rule := ⟨.may, none, some "责任人", "委托相关专业服务公司承担责任区的日常管理服务工作"⟩
theorem rule_9967c2792ecc_9 (x : Request) :
    basis check_9967c2792ecc_9 x = .allowed ↔ established check_9967c2792ecc_9 x :=
  basis_iff check_9967c2792ecc_9 x
example : tests check_9967c2792ecc_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第十三条（节选）　配套设备设施能够分割并独立使用的，可以分别划定物业管理区域；
条件许可行为
-/
def check_56d1cfab6dd6_13 : Rule := ⟨.may, some "配套设备设施能够分割并独立使用的", none, "分别划定物业管理区域"⟩
theorem rule_56d1cfab6dd6_13 (x : Request) :
    basis check_56d1cfab6dd6_13 x = .allowed ↔ established check_56d1cfab6dd6_13 x :=
  basis_iff check_56d1cfab6dd6_13 x
example : tests check_56d1cfab6dd6_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第五十四条（节选）　物业服务人向业主提供停车管理服务的，可以按照物业服务合同约定的标准收取停车服务费。
条件许可行为
-/
def check_56d1cfab6dd6_54 : Rule := ⟨.may, some "物业服务人向业主提供停车管理服务的", none, "按照物业服务合同约定的标准收取停车服务费"⟩
theorem rule_56d1cfab6dd6_54 (x : Request) :
    basis check_56d1cfab6dd6_54 x = .allowed ↔ established check_56d1cfab6dd6_54 x :=
  basis_iff check_56d1cfab6dd6_54 x
example : tests check_56d1cfab6dd6_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第十条（节选）　市、县（市、区）人民政府可以将本级非物质文化遗产代表性项目向上一级人民政府文化主管部门推荐列入上一级名录。
主体许可行为
-/
def check_21ca395ce06e_10 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "将本级非物质文化遗产代表性项目向上一级人民政府文化主管部门推荐列入上一级名录"⟩
theorem rule_21ca395ce06e_10 (x : Request) :
    basis check_21ca395ce06e_10 x = .allowed ↔ established check_21ca395ce06e_10 x :=
  basis_iff check_21ca395ce06e_10 x
example : tests check_21ca395ce06e_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第五条（节选）　市政府有关主管部门可以委托自然保护区管理机构负责自然保护区内衡水湖水质保护行政执法工作。
主体许可行为
-/
def check_d15d64d8fec7_5 : Rule := ⟨.may, none, some "市政府有关主管部门", "委托自然保护区管理机构负责自然保护区内衡水湖水质保护行政执法工作"⟩
theorem rule_d15d64d8fec7_5 (x : Request) :
    basis check_d15d64d8fec7_5 x = .allowed ↔ established check_d15d64d8fec7_5 x :=
  basis_iff check_d15d64d8fec7_5 x
example : tests check_d15d64d8fec7_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
