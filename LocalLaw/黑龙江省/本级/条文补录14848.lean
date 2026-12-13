import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第四十四条（节选）　当事人对处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_32b7abce4e02_44 : Rule := ⟨.may, some "当事人对处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_32b7abce4e02_44 (x : Request) :
    basis check_32b7abce4e02_44 x = .allowed ↔ established check_32b7abce4e02_44 x :=
  basis_iff check_32b7abce4e02_44 x
example : tests check_32b7abce4e02_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第四十一条（节选）　当事人对行政处罚不服的，可以依法申请行政复议或向人民法院提起行政诉讼。
条件许可行为
-/
def check_b37d833d52df_41 : Rule := ⟨.may, some "当事人对行政处罚不服的", none, "依法申请行政复议或向人民法院提起行政诉讼"⟩
theorem rule_b37d833d52df_41 (x : Request) :
    basis check_b37d833d52df_41 x = .allowed ↔ established check_b37d833d52df_41 x :=
  basis_iff check_b37d833d52df_41 x
example : tests check_b37d833d52df_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
