import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第十五条（节选）　业主委员会可以委托第三方机构实施审计。
主体许可行为
-/
def check_469875f9e9c1_15 : Rule := ⟨.may, none, some "业主委员会", "委托第三方机构实施审计"⟩
theorem rule_469875f9e9c1_15 (x : Request) :
    basis check_469875f9e9c1_15 x = .allowed ↔ established check_469875f9e9c1_15 x :=
  basis_iff check_469875f9e9c1_15 x
example : tests check_469875f9e9c1_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第三十二条（节选）　城市管理主管部门可以实施法律法规规定的、与行政处罚权有关的行政强制措施。
主体许可行为
-/
def check_574d7433afa3_32 : Rule := ⟨.may, none, some "城市管理主管部门", "实施法律法规规定的、与行政处罚权有关的行政强制措施"⟩
theorem rule_574d7433afa3_32 (x : Request) :
    basis check_574d7433afa3_32 x = .allowed ↔ established check_574d7433afa3_32 x :=
  basis_iff check_574d7433afa3_32 x
example : tests check_574d7433afa3_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第四十条（节选）　采取直接、留置、邮寄、委托、转交等方式无法送达的，可以通过当地报纸、门户网站等方式公告送达。
条件许可行为
-/
def check_574d7433afa3_40 : Rule := ⟨.may, some "采取直接、留置、邮寄、委托、转交等方式无法送达的", none, "通过当地报纸、门户网站等方式公告送达"⟩
theorem rule_574d7433afa3_40 (x : Request) :
    basis check_574d7433afa3_40 x = .allowed ↔ established check_574d7433afa3_40 x :=
  basis_iff check_574d7433afa3_40 x
example : tests check_574d7433afa3_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
