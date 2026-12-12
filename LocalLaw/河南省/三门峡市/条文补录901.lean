import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第二十四条（节选）　生态环境主管部门可以在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测；
主体许可行为
-/
def check_6706978b09b5_24 : Rule := ⟨.may, none, some "生态环境主管部门", "在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测"⟩
theorem rule_6706978b09b5_24 (x : Request) :
    basis check_6706978b09b5_24 x = .allowed ↔ established check_6706978b09b5_24 x :=
  basis_iff check_6706978b09b5_24 x
example : tests check_6706978b09b5_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文节选
第八条（节选）　电梯使用单位可以单独或者联合投保电梯安全责任保险。
主体许可行为
-/
def check_15acfa3d6f96_8 : Rule := ⟨.may, none, some "电梯使用单位", "单独或者联合投保电梯安全责任保险"⟩
theorem rule_15acfa3d6f96_8 (x : Request) :
    basis check_15acfa3d6f96_8 x = .allowed ↔ established check_15acfa3d6f96_8 x :=
  basis_iff check_15acfa3d6f96_8 x
example : tests check_15acfa3d6f96_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
