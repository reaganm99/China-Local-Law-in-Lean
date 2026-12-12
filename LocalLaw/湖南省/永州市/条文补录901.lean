import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第四十七条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作委员会可以组织对地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_bb2df585d2b3_47 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会法制工作委员会", "组织对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_bb2df585d2b3_47 (x : Request) :
    basis check_bb2df585d2b3_47 x = .allowed ↔ established check_bb2df585d2b3_47 x :=
  basis_iff check_bb2df585d2b3_47 x
example : tests check_bb2df585d2b3_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第三十二条（节选）　对不听劝阻的，可以拒绝提供有关服务。
条件许可行为
-/
def check_3ac8cd2d41a5_32 : Rule := ⟨.may, some "对不听劝阻的", none, "拒绝提供有关服务"⟩
theorem rule_3ac8cd2d41a5_32 (x : Request) :
    basis check_3ac8cd2d41a5_32 x = .allowed ↔ established check_3ac8cd2d41a5_32 x :=
  basis_iff check_3ac8cd2d41a5_32 x
example : tests check_3ac8cd2d41a5_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《永州市网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626
原文节选
第十三条（节选）　乡镇人民政府、街道办事处承担责任后，可以向有故意或者重大过失的网格员追责。
条件许可行为
-/
def check_1fbc785466e6_13 : Rule := ⟨.may, some "乡镇人民政府、街道办事处承担责任后", none, "向有故意或者重大过失的网格员追责"⟩
theorem rule_1fbc785466e6_13 (x : Request) :
    basis check_1fbc785466e6_13 x = .allowed ↔ established check_1fbc785466e6_13 x :=
  basis_iff check_1fbc785466e6_13 x
example : tests check_1fbc785466e6_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
