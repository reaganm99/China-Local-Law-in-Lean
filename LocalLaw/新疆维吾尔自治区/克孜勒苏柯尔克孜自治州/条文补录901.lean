import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第十条（节选）　自治州人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面以及法律规定的其他事项制定地方性法规。
主体许可行为
-/
def check_f8464127ec6a_10 : Rule := ⟨.may, none, some "自治州人民代表大会及其常务委员会", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面以及法律规定的其他事项制定地方性法规"⟩
theorem rule_f8464127ec6a_10 (x : Request) :
    basis check_f8464127ec6a_10 x = .allowed ↔ established check_f8464127ec6a_10 x :=
  basis_iff check_f8464127ec6a_10 x
example : tests check_f8464127ec6a_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第三十二条（节选）　常务委员会审议法规案时，可以邀请有关的自治州人民代表大会代表列席会议。
条件许可行为
-/
def check_f8464127ec6a_32 : Rule := ⟨.may, some "常务委员会审议法规案时", none, "邀请有关的自治州人民代表大会代表列席会议"⟩
theorem rule_f8464127ec6a_32 (x : Request) :
    basis check_f8464127ec6a_32 x = .allowed ↔ established check_f8464127ec6a_32 x :=
  basis_iff check_f8464127ec6a_32 x
example : tests check_f8464127ec6a_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第二十条（节选）　自治州人民代表大会举行全体会议时，可以设立旁听席。
条件许可行为
-/
def check_073362df1073_20 : Rule := ⟨.may, some "自治州人民代表大会举行全体会议时", none, "设立旁听席"⟩
theorem rule_073362df1073_20 (x : Request) :
    basis check_073362df1073_20 x = .allowed ↔ established check_073362df1073_20 x :=
  basis_iff check_073362df1073_20 x
example : tests check_073362df1073_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第三十八条（节选）　不同的选举单位选出的代表可以酝酿、联合提出候选人。
主体许可行为
-/
def check_073362df1073_38 : Rule := ⟨.may, none, some "不同的选举单位选出的代表", "酝酿、联合提出候选人"⟩
theorem rule_073362df1073_38 (x : Request) :
    basis check_073362df1073_38 x = .allowed ↔ established check_073362df1073_38 x :=
  basis_iff check_073362df1073_38 x
example : tests check_073362df1073_38 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第五十一条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_073362df1073_51 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_073362df1073_51 (x : Request) :
    basis check_073362df1073_51 x = .allowed ↔ established check_073362df1073_51 x :=
  basis_iff check_073362df1073_51 x
example : tests check_073362df1073_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
