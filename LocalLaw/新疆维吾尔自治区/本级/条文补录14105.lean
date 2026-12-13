import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第四十七条（节选）　没有违法所得的，可以处一万元以下罚款；
条件许可行为
-/
def check_2cee74f49287_47 : Rule := ⟨.may, some "没有违法所得的", none, "处一万元以下罚款"⟩
theorem rule_2cee74f49287_47 (x : Request) :
    basis check_2cee74f49287_47 x = .allowed ↔ established check_2cee74f49287_47 x :=
  basis_iff check_2cee74f49287_47 x
example : tests check_2cee74f49287_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第四十七条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_d1a373923578_47 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_d1a373923578_47 (x : Request) :
    basis check_d1a373923578_47 x = .allowed ↔ established check_d1a373923578_47 x :=
  basis_iff check_d1a373923578_47 x
example : tests check_d1a373923578_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第三十七条（节选）　具备条件的，可以利用可变情报板、可变交通标志等设施进行发布。
条件许可行为
-/
def check_da3c012ad40b_37 : Rule := ⟨.may, some "具备条件的", none, "利用可变情报板、可变交通标志等设施进行发布"⟩
theorem rule_da3c012ad40b_37 (x : Request) :
    basis check_da3c012ad40b_37 x = .allowed ↔ established check_da3c012ad40b_37 x :=
  basis_iff check_da3c012ad40b_37 x
example : tests check_da3c012ad40b_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
