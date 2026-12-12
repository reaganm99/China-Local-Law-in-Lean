import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第十条（节选）　公民、法人或者其他组织可以向常务委员会提出立法建议。
主体许可行为
-/
def check_d7c735d0cee7_10 : Rule := ⟨.may, none, some "公民、法人或者其他组织", "向常务委员会提出立法建议"⟩
theorem rule_d7c735d0cee7_10 (x : Request) :
    basis check_d7c735d0cee7_10 x = .allowed ↔ established check_d7c735d0cee7_10 x :=
  basis_iff check_d7c735d0cee7_10 x
example : tests check_d7c735d0cee7_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第四十九条（节选）　有关委员会可以组织对地方性法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_d7c735d0cee7_49 : Rule := ⟨.may, none, some "有关委员会", "组织对地方性法规或者法规中有关规定进行立法后评估"⟩
theorem rule_d7c735d0cee7_49 (x : Request) :
    basis check_d7c735d0cee7_49 x = .allowed ↔ established check_d7c735d0cee7_49 x :=
  basis_iff check_d7c735d0cee7_49 x
example : tests check_d7c735d0cee7_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第七条（节选）　公民、法人和其他组织有权对破坏古茶树资源及其保护设施的行为进行举报。
主体权利行使
-/
def check_c20b556d0919_7 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对破坏古茶树资源及其保护设施的行为进行举报"⟩
theorem rule_c20b556d0919_7 (x : Request) :
    basis check_c20b556d0919_7 x = .entitled ↔ established check_c20b556d0919_7 x :=
  basis_iff check_c20b556d0919_7 x
example : tests check_c20b556d0919_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《普洱市古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9
原文节选
第二十三条（节选）　利害关系人对评估、鉴定意见有异议的，可以向林业行政部门申请重新评估、鉴定。
条件许可行为
-/
def check_c20b556d0919_23 : Rule := ⟨.may, some "利害关系人对评估、鉴定意见有异议的", none, "向林业行政部门申请重新评估、鉴定"⟩
theorem rule_c20b556d0919_23 (x : Request) :
    basis check_c20b556d0919_23 x = .allowed ↔ established check_c20b556d0919_23 x :=
  basis_iff check_c20b556d0919_23 x
example : tests check_c20b556d0919_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《普洱市思茅城区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815
原文节选
第七条（节选）　任何单位和个人有权对违反思茅城区河道管理法律法规的行为进行投诉和举报。
主体权利行使
-/
def check_c0f3b68a7826_7 : Rule := ⟨.right, none, some "任何单位和个人", "对违反思茅城区河道管理法律法规的行为进行投诉和举报"⟩
theorem rule_c0f3b68a7826_7 (x : Request) :
    basis check_c0f3b68a7826_7 x = .entitled ↔ established check_c0f3b68a7826_7 x :=
  basis_iff check_c0f3b68a7826_7 x
example : tests check_c0f3b68a7826_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第五条（节选）　任何单位和个人有权对违法采砂行为进行投诉、举报。
主体权利行使
-/
def check_4f12ed2a15e7_5 : Rule := ⟨.right, none, some "任何单位和个人", "对违法采砂行为进行投诉、举报"⟩
theorem rule_4f12ed2a15e7_5 (x : Request) :
    basis check_4f12ed2a15e7_5 x = .entitled ↔ established check_4f12ed2a15e7_5 x :=
  basis_iff check_4f12ed2a15e7_5 x
example : tests check_4f12ed2a15e7_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第十三条（节选）　业主可以委托代理人参加业主大会会议。
主体许可行为
-/
def check_445492ab2ce7_13 : Rule := ⟨.may, none, some "业主", "委托代理人参加业主大会会议"⟩
theorem rule_445492ab2ce7_13 (x : Request) :
    basis check_445492ab2ce7_13 x = .allowed ↔ established check_445492ab2ce7_13 x :=
  basis_iff check_445492ab2ce7_13 x
example : tests check_445492ab2ce7_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第十四条（节选）　业主委员会可以设立候补委员。
主体许可行为
-/
def check_445492ab2ce7_14 : Rule := ⟨.may, none, some "业主委员会", "设立候补委员"⟩
theorem rule_445492ab2ce7_14 (x : Request) :
    basis check_445492ab2ce7_14 x = .allowed ↔ established check_445492ab2ce7_14 x :=
  basis_iff check_445492ab2ce7_14 x
example : tests check_445492ab2ce7_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
