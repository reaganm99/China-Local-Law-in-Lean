import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第十三条（节选）　国家机关、政党、团体、组织以及公民可以向常务委员会提出制定、修改、废止地方性法规的立法建议。
主体许可行为
-/
def check_0e62c40738f6_13 : Rule := ⟨.may, none, some "国家机关、政党、团体、组织以及公民", "向常务委员会提出制定、修改、废止地方性法规的立法建议"⟩
theorem rule_0e62c40738f6_13 (x : Request) :
    basis check_0e62c40738f6_13 x = .allowed ↔ established check_0e62c40738f6_13 x :=
  basis_iff check_0e62c40738f6_13 x
example : tests check_0e62c40738f6_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第三十六条（节选）　常务委员会其他组成人员可以发表意见；
主体许可行为
-/
def check_0e62c40738f6_36 : Rule := ⟨.may, none, some "常务委员会其他组成人员", "发表意见"⟩
theorem rule_0e62c40738f6_36 (x : Request) :
    basis check_0e62c40738f6_36 x = .allowed ↔ established check_0e62c40738f6_36 x :=
  basis_iff check_0e62c40738f6_36 x
example : tests check_0e62c40738f6_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第七条（节选）　村（居）民委员会可以根据相关自律公约设立相应的环境卫生设施以及告示牌。
主体许可行为
-/
def check_ed78a2cbabdc_7 : Rule := ⟨.may, none, some "村（居）民委员会", "根据相关自律公约设立相应的环境卫生设施以及告示牌"⟩
theorem rule_ed78a2cbabdc_7 (x : Request) :
    basis check_ed78a2cbabdc_7 x = .allowed ↔ established check_ed78a2cbabdc_7 x :=
  basis_iff check_ed78a2cbabdc_7 x
example : tests check_ed78a2cbabdc_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第四十条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_4cf09c1a358b_40 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_4cf09c1a358b_40 (x : Request) :
    basis check_4cf09c1a358b_40 x = .allowed ↔ established check_4cf09c1a358b_40 x :=
  basis_iff check_4cf09c1a358b_40 x
example : tests check_4cf09c1a358b_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第三十条（节选）　涉河跨区域单位之间对涉河管理事项有争议的，可以协调确定；
条件许可行为
-/
def check_749cfb72197b_30 : Rule := ⟨.may, some "涉河跨区域单位之间对涉河管理事项有争议的", none, "协调确定"⟩
theorem rule_749cfb72197b_30 (x : Request) :
    basis check_749cfb72197b_30 x = .allowed ↔ established check_749cfb72197b_30 x :=
  basis_iff check_749cfb72197b_30 x
example : tests check_749cfb72197b_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
