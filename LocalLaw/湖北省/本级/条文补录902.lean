import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第十九条（节选）　用户对电力行政主管部门和其他行政主管机关的行政处罚不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
条件许可行为
-/
def check_a86c08691218_19 : Rule := ⟨.may, some "用户对电力行政主管部门和其他行政主管机关的行政处罚不服的", none, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_a86c08691218_19 (x : Request) :
    basis check_a86c08691218_19 x = .allowed ↔ established check_a86c08691218_19 x :=
  basis_iff check_a86c08691218_19 x
example : tests check_a86c08691218_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第三十五条（节选）　对拒不改正或者情节严重的，学校可以根据情况依法予以处分或者采取相应管理教育措施。
条件许可行为
-/
def check_cfc90dae5a2f_35 : Rule := ⟨.may, some "对拒不改正或者情节严重的", some "学校", "根据情况依法予以处分或者采取相应管理教育措施"⟩
theorem rule_cfc90dae5a2f_35 (x : Request) :
    basis check_cfc90dae5a2f_35 x = .allowed ↔ established check_cfc90dae5a2f_35 x :=
  basis_iff check_cfc90dae5a2f_35 x
example : tests check_cfc90dae5a2f_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第二十条（节选）　高速公路经营管理者有权查询本单位的收费结算信息。
主体权利行使
-/
def check_b3ba3e7c2f82_20 : Rule := ⟨.right, none, some "高速公路经营管理者", "查询本单位的收费结算信息"⟩
theorem rule_b3ba3e7c2f82_20 (x : Request) :
    basis check_b3ba3e7c2f82_20 x = .entitled ↔ established check_b3ba3e7c2f82_20 x :=
  basis_iff check_b3ba3e7c2f82_20 x
example : tests check_b3ba3e7c2f82_20 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
