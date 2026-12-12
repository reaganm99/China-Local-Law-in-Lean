import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第四十条（节选）　居（村）民委员会可以组织居（村）民对供水、供电、供气、环境卫生、园林绿化等公共服务单位的服务情况进行评议。
主体许可行为
-/
def check_81363e7a7b78_40 : Rule := ⟨.may, none, some "居（村）民委员会", "组织居（村）民对供水、供电、供气、环境卫生、园林绿化等公共服务单位的服务情况进行评议"⟩
theorem rule_81363e7a7b78_40 (x : Request) :
    basis check_81363e7a7b78_40 x = .allowed ↔ established check_81363e7a7b78_40 x :=
  basis_iff check_81363e7a7b78_40 x
example : tests check_81363e7a7b78_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽源市电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410b28f5e484a
原文节选
第十六条（节选）　任何单位和个人有权利对违反本规定的停放充电行为予以劝阻、举报。
主体权利行使
-/
def check_cf05b6d92fd0_16 : Rule := ⟨.right, none, some "任何单位和个人", "利对违反本规定的停放充电行为予以劝阻、举报"⟩
theorem rule_cf05b6d92fd0_16 (x : Request) :
    basis check_cf05b6d92fd0_16 x = .entitled ↔ established check_cf05b6d92fd0_16 x :=
  basis_iff check_cf05b6d92fd0_16 x
example : tests check_cf05b6d92fd0_16 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
