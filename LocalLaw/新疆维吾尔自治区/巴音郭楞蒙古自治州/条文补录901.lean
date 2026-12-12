import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第十九条（节选）　自治州人民代表大会举行全体会议时，可以设立旁听席。
条件许可行为
-/
def check_ff1f610a09ca_19 : Rule := ⟨.may, some "自治州人民代表大会举行全体会议时", none, "设立旁听席"⟩
theorem rule_ff1f610a09ca_19 (x : Request) :
    basis check_ff1f610a09ca_19 x = .allowed ↔ established check_ff1f610a09ca_19 x :=
  basis_iff check_ff1f610a09ca_19 x
example : tests check_ff1f610a09ca_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第五十二条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_ff1f610a09ca_52 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_ff1f610a09ca_52 (x : Request) :
    basis check_ff1f610a09ca_52 x = .allowed ↔ established check_ff1f610a09ca_52 x :=
  basis_iff check_ff1f610a09ca_52 x
example : tests check_ff1f610a09ca_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246
原文节选
第十八条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_587681fe5ce2_18 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_587681fe5ce2_18 (x : Request) :
    basis check_587681fe5ce2_18 x = .allowed ↔ established check_587681fe5ce2_18 x :=
  basis_iff check_587681fe5ce2_18 x
example : tests check_587681fe5ce2_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
