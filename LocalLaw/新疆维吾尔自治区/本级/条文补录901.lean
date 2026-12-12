import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第七十二条（节选）　制定或者修改的地方性法规实施满两年的，有关的专门委员会、常务委员会有关工作机构可以自行或者委托第三方进行立法后评估。
条件许可行为
-/
def check_a43a4efdddf9_72 : Rule := ⟨.may, some "制定或者修改的地方性法规实施满两年的", some "有关的专门委员会、常务委员会有关工作机构", "自行或者委托第三方进行立法后评估"⟩
theorem rule_a43a4efdddf9_72 (x : Request) :
    basis check_a43a4efdddf9_72 x = .allowed ↔ established check_a43a4efdddf9_72 x :=
  basis_iff check_a43a4efdddf9_72 x
example : tests check_a43a4efdddf9_72 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第十九条（节选）　自治区人民代表大会举行全体会议时，可以设立旁听席。
条件许可行为
-/
def check_f8fbae7d799a_19 : Rule := ⟨.may, some "自治区人民代表大会举行全体会议时", none, "设立旁听席"⟩
theorem rule_f8fbae7d799a_19 (x : Request) :
    basis check_f8fbae7d799a_19 x = .allowed ↔ established check_f8fbae7d799a_19 x :=
  basis_iff check_f8fbae7d799a_19 x
example : tests check_f8fbae7d799a_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第五十二条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_f8fbae7d799a_52 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_f8fbae7d799a_52 (x : Request) :
    basis check_f8fbae7d799a_52 x = .allowed ↔ established check_f8fbae7d799a_52 x :=
  basis_iff check_f8fbae7d799a_52 x
example : tests check_f8fbae7d799a_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第三十五条（节选）　民商事仲裁机构对纠纷作出裁决前，可以引导当事人和解或者调解。
条件许可行为
-/
def check_ddd6bba47abd_35 : Rule := ⟨.may, some "民商事仲裁机构对纠纷作出裁决前", none, "引导当事人和解或者调解"⟩
theorem rule_ddd6bba47abd_35 (x : Request) :
    basis check_ddd6bba47abd_35 x = .allowed ↔ established check_ddd6bba47abd_35 x :=
  basis_iff check_ddd6bba47abd_35 x
example : tests check_ddd6bba47abd_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区通信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de7c64f6522
原文节选
第二十条（节选）　公民、法人和其他组织对检测结果仍有异议的，可以向环境保护行政主管部门投诉。
条件许可行为
-/
def check_3afcb192b6e7_20 : Rule := ⟨.may, some "公民、法人和其他组织对检测结果仍有异议的", none, "向环境保护行政主管部门投诉"⟩
theorem rule_3afcb192b6e7_20 (x : Request) :
    basis check_3afcb192b6e7_20 x = .allowed ↔ established check_3afcb192b6e7_20 x :=
  basis_iff check_3afcb192b6e7_20 x
example : tests check_3afcb192b6e7_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
