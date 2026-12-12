import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第二十条（节选）　市人民代表大会举行全体会议时，可以设立旁听席。
条件许可行为
-/
def check_e0cec71978f7_20 : Rule := ⟨.may, some "市人民代表大会举行全体会议时", none, "设立旁听席"⟩
theorem rule_e0cec71978f7_20 (x : Request) :
    basis check_e0cec71978f7_20 x = .allowed ↔ established check_e0cec71978f7_20 x :=
  basis_iff check_e0cec71978f7_20 x
example : tests check_e0cec71978f7_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第二十五条（节选）　有关专门委员会审议时，可以邀请提议案的代表列席会议、发表意见。
条件许可行为
-/
def check_e0cec71978f7_25 : Rule := ⟨.may, some "有关专门委员会审议时", none, "邀请提议案的代表列席会议、发表意见"⟩
theorem rule_e0cec71978f7_25 (x : Request) :
    basis check_e0cec71978f7_25 x = .allowed ↔ established check_e0cec71978f7_25 x :=
  basis_iff check_e0cec71978f7_25 x
example : tests check_e0cec71978f7_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第五十四条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_e0cec71978f7_54 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_e0cec71978f7_54 (x : Request) :
    basis check_e0cec71978f7_54 x = .allowed ↔ established check_e0cec71978f7_54 x :=
  basis_iff check_e0cec71978f7_54 x
example : tests check_e0cec71978f7_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第六十三条（节选）　制定或者修改的地方性法规实施满两年的，有关专门委员会、常务委员会有关工作机构可以自行或者委托第三方进行立法后评估。
条件许可行为
-/
def check_6a70113aa015_63 : Rule := ⟨.may, some "制定或者修改的地方性法规实施满两年的", some "有关专门委员会、常务委员会有关工作机构", "自行或者委托第三方进行立法后评估"⟩
theorem rule_6a70113aa015_63 (x : Request) :
    basis check_6a70113aa015_63 x = .allowed ↔ established check_6a70113aa015_63 x :=
  basis_iff check_6a70113aa015_63 x
example : tests check_6a70113aa015_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
