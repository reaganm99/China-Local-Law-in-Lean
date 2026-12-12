import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《宁德市公筷公勺使用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b89eaf2d3b8a
原文节选
第三条（节选）　餐饮服务提供者未提供公筷公勺的，合餐人员有权要求其提供。
条件权利行使
-/
def check_d3f8e51faa1d_3 : Rule := ⟨.right, some "餐饮服务提供者未提供公筷公勺的", some "合餐人员", "要求其提供"⟩
theorem rule_d3f8e51faa1d_3 (x : Request) :
    basis check_d3f8e51faa1d_3 x = .entitled ↔ established check_d3f8e51faa1d_3 x :=
  basis_iff check_d3f8e51faa1d_3 x
example : tests check_d3f8e51faa1d_3 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第十二条（节选）　当事人可以依法自主选择和解、调解、仲裁、行政裁决、行政复议、诉讼和法律、法规规定的其他途径化解矛盾纠纷。
主体许可行为
-/
def check_cc412dd96e5b_12 : Rule := ⟨.may, none, some "当事人", "依法自主选择和解、调解、仲裁、行政裁决、行政复议、诉讼和法律、法规规定的其他途径化解矛盾纠纷"⟩
theorem rule_cc412dd96e5b_12 (x : Request) :
    basis check_cc412dd96e5b_12 x = .allowed ↔ established check_cc412dd96e5b_12 x :=
  basis_iff check_cc412dd96e5b_12 x
example : tests check_cc412dd96e5b_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第十五条（节选）　公民、法人或者其他组织认为行政机关行政行为侵犯其合法权益的，可以依法向行政复议机关申请行政复议。
条件许可行为
-/
def check_cc412dd96e5b_15 : Rule := ⟨.may, some "公民、法人或者其他组织认为行政机关行政行为侵犯其合法权益的", none, "依法向行政复议机关申请行政复议"⟩
theorem rule_cc412dd96e5b_15 (x : Request) :
    basis check_cc412dd96e5b_15 x = .allowed ↔ established check_cc412dd96e5b_15 x :=
  basis_iff check_cc412dd96e5b_15 x
example : tests check_cc412dd96e5b_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
