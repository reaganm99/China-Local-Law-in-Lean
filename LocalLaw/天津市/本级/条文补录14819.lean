import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第四十条（节选）　当事人对卫生计生行政部门的行政处罚决定不服的，可以依法申请行政复议或者向人民法院起诉。
条件许可行为
-/
def check_2f6c88a4c174_40 : Rule := ⟨.may, some "当事人对卫生计生行政部门的行政处罚决定不服的", none, "依法申请行政复议或者向人民法院起诉"⟩
theorem rule_2f6c88a4c174_40 (x : Request) :
    basis check_2f6c88a4c174_40 x = .allowed ↔ established check_2f6c88a4c174_40 x :=
  basis_iff check_2f6c88a4c174_40 x
example : tests check_2f6c88a4c174_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
