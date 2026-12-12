import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第三十三条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_b1817d99a17d_33 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_b1817d99a17d_33 (x : Request) :
    basis check_b1817d99a17d_33 x = .allowed ↔ established check_b1817d99a17d_33 x :=
  basis_iff check_b1817d99a17d_33 x
example : tests check_b1817d99a17d_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第三十七条（节选）　各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_b1817d99a17d_37 : Rule := ⟨.may, some "各方面的意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_b1817d99a17d_37 (x : Request) :
    basis check_b1817d99a17d_37 x = .allowed ↔ established check_b1817d99a17d_37 x :=
  basis_iff check_b1817d99a17d_37 x
example : tests check_b1817d99a17d_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第五十九条（节选）　有关的专门委员会、常务委员会工作机构可以组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_b1817d99a17d_59 : Rule := ⟨.may, none, some "有关的专门委员会、常务委员会工作机构", "组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_b1817d99a17d_59 (x : Request) :
    basis check_b1817d99a17d_59 x = .allowed ↔ established check_b1817d99a17d_59 x :=
  basis_iff check_b1817d99a17d_59 x
example : tests check_b1817d99a17d_59 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第二十九条（节选）　市、县（区）人民政府及其有关部门可以通过报刊、广播、电视、网络等传播媒介依法开展文明行为正面宣传和负面曝光。
主体许可行为
-/
def check_e4ea37d0610d_29 : Rule := ⟨.may, none, some "市、县（区）人民政府及其有关部门", "通过报刊、广播、电视、网络等传播媒介依法开展文明行为正面宣传和负面曝光"⟩
theorem rule_e4ea37d0610d_29 (x : Request) :
    basis check_e4ea37d0610d_29 x = .allowed ↔ established check_e4ea37d0610d_29 x :=
  basis_iff check_e4ea37d0610d_29 x
example : tests check_e4ea37d0610d_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
