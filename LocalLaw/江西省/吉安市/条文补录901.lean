import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第四十条（节选）　物业服务企业拒不承担的，业主委员会可以依法提起诉讼。
条件许可行为
-/
def check_a557d4ea7abe_40 : Rule := ⟨.may, some "物业服务企业拒不承担的", some "业主委员会", "依法提起诉讼"⟩
theorem rule_a557d4ea7abe_40 (x : Request) :
    basis check_a557d4ea7abe_40 x = .allowed ↔ established check_a557d4ea7abe_40 x :=
  basis_iff check_a557d4ea7abe_40 x
example : tests check_a557d4ea7abe_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第三十四条（节选）　常务委员会审议地方性法规草案过程中，可以根据需要征求省人民代表大会常务委员会法制工作机构的意见。
条件许可行为
-/
def check_66c67b599b06_34 : Rule := ⟨.may, some "常务委员会审议地方性法规草案过程中", none, "根据需要征求省人民代表大会常务委员会法制工作机构的意见"⟩
theorem rule_66c67b599b06_34 (x : Request) :
    basis check_66c67b599b06_34 x = .allowed ↔ established check_66c67b599b06_34 x :=
  basis_iff check_66c67b599b06_34 x
example : tests check_66c67b599b06_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第六十四条（节选）　有关的专门委员会、常务委员会工作机构可以组织对地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_66c67b599b06_64 : Rule := ⟨.may, none, some "有关的专门委员会、常务委员会工作机构", "组织对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_66c67b599b06_64 (x : Request) :
    basis check_66c67b599b06_64 x = .allowed ↔ established check_66c67b599b06_64 x :=
  basis_iff check_66c67b599b06_64 x
example : tests check_66c67b599b06_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第二十条（节选）　任何单位和个人有权投诉、举报破坏吉安武功山景区景观、资源、环境和公共设施的行为。
主体权利行使
-/
def check_1c5f80e3536d_20 : Rule := ⟨.right, none, some "任何单位和个人", "投诉、举报破坏吉安武功山景区景观、资源、环境和公共设施的行为"⟩
theorem rule_1c5f80e3536d_20 (x : Request) :
    basis check_1c5f80e3536d_20 x = .entitled ↔ established check_1c5f80e3536d_20 x :=
  basis_iff check_1c5f80e3536d_20 x
example : tests check_1c5f80e3536d_20 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第三十六条（节选）　市人民政府、安福县人民政府有关部门可以在其法定权限内授权或者书面委托安福武功山管委会实施行政处罚。
主体许可行为
-/
def check_1c5f80e3536d_36 : Rule := ⟨.may, none, some "市人民政府、安福县人民政府有关部门", "在其法定权限内授权或者书面委托安福武功山管委会实施行政处罚"⟩
theorem rule_1c5f80e3536d_36 (x : Request) :
    basis check_1c5f80e3536d_36 x = .allowed ↔ established check_1c5f80e3536d_36 x :=
  basis_iff check_1c5f80e3536d_36 x
example : tests check_1c5f80e3536d_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
