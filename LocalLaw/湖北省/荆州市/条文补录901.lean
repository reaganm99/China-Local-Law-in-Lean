import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第八条（节选）　任何单位和个人有权对破坏古城的行为进行劝阻、制止和举报。
主体权利行使
-/
def check_be6abbd573cf_8 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏古城的行为进行劝阻、制止和举报"⟩
theorem rule_be6abbd573cf_8 (x : Request) :
    basis check_be6abbd573cf_8 x = .entitled ↔ established check_be6abbd573cf_8 x :=
  basis_iff check_be6abbd573cf_8 x
example : tests check_be6abbd573cf_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第二十七条（节选）　对不听劝阻的，可以要求立即驶离停车场或者拒绝提供停车服务。
条件许可行为
-/
def check_e7e4a3396f0b_27 : Rule := ⟨.may, some "对不听劝阻的", none, "要求立即驶离停车场或者拒绝提供停车服务"⟩
theorem rule_e7e4a3396f0b_27 (x : Request) :
    basis check_e7e4a3396f0b_27 x = .allowed ↔ established check_e7e4a3396f0b_27 x :=
  basis_iff check_e7e4a3396f0b_27 x
example : tests check_e7e4a3396f0b_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第十一条（节选）　国家机关、政党、团体、组织以及公民可以向常务委员会提出制定地方性法规的建议和意见。
主体许可行为
-/
def check_76a43f957cc2_11 : Rule := ⟨.may, none, some "国家机关、政党、团体、组织以及公民", "向常务委员会提出制定地方性法规的建议和意见"⟩
theorem rule_76a43f957cc2_11 (x : Request) :
    basis check_76a43f957cc2_11 x = .allowed ↔ established check_76a43f957cc2_11 x :=
  basis_iff check_76a43f957cc2_11 x
example : tests check_76a43f957cc2_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第三十四条（节选）　常务委员会其他组成人员可以发表意见；
主体许可行为
-/
def check_76a43f957cc2_34 : Rule := ⟨.may, none, some "常务委员会其他组成人员", "发表意见"⟩
theorem rule_76a43f957cc2_34 (x : Request) :
    basis check_76a43f957cc2_34 x = .allowed ↔ established check_76a43f957cc2_34 x :=
  basis_iff check_76a43f957cc2_34 x
example : tests check_76a43f957cc2_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
