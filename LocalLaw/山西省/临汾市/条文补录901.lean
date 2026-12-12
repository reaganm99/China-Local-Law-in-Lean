import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第三十二条（节选）　专门委员会审议议案时，可以邀请提案人列席会议、发表意见。
条件许可行为
-/
def check_b6a7b4277352_32 : Rule := ⟨.may, some "专门委员会审议议案时", none, "邀请提案人列席会议、发表意见"⟩
theorem rule_b6a7b4277352_32 (x : Request) :
    basis check_b6a7b4277352_32 x = .allowed ↔ established check_b6a7b4277352_32 x :=
  basis_iff check_b6a7b4277352_32 x
example : tests check_b6a7b4277352_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第五十三条（节选）　各代表团审议议案和有关报告时，代表可以向有关国家机关提出询问。
条件许可行为
-/
def check_b6a7b4277352_53 : Rule := ⟨.may, some "各代表团审议议案和有关报告时", some "代表", "向有关国家机关提出询问"⟩
theorem rule_b6a7b4277352_53 (x : Request) :
    basis check_b6a7b4277352_53 x = .allowed ↔ established check_b6a7b4277352_53 x :=
  basis_iff check_b6a7b4277352_53 x
example : tests check_b6a7b4277352_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门可以采取政府购买服务等方式支持经营性体育设施免费或者优惠向社会开放。
主体许可行为
-/
def check_b331c9de7f92_21 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其有关部门", "采取政府购买服务等方式支持经营性体育设施免费或者优惠向社会开放"⟩
theorem rule_b331c9de7f92_21 (x : Request) :
    basis check_b331c9de7f92_21 x = .allowed ↔ established check_b331c9de7f92_21 x :=
  basis_iff check_b331c9de7f92_21 x
example : tests check_b331c9de7f92_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第二十九条（节选）　代表可以对法规草案的有关问题进行调查研究。
主体许可行为
-/
def check_832ca0ef4d41_29 : Rule := ⟨.may, none, some "代表", "对法规草案的有关问题进行调查研究"⟩
theorem rule_832ca0ef4d41_29 (x : Request) :
    basis check_832ca0ef4d41_29 x = .allowed ↔ established check_832ca0ef4d41_29 x :=
  basis_iff check_832ca0ef4d41_29 x
example : tests check_832ca0ef4d41_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第三十七条（节选）　主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改后再向常务委员会提出。
条件许可行为
-/
def check_832ca0ef4d41_37 : Rule := ⟨.may, some "主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改后再向常务委员会提出"⟩
theorem rule_832ca0ef4d41_37 (x : Request) :
    basis check_832ca0ef4d41_37 x = .allowed ↔ established check_832ca0ef4d41_37 x :=
  basis_iff check_832ca0ef4d41_37 x
example : tests check_832ca0ef4d41_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第二十九条（节选）　任何单位和个人有权对违反城市生活垃圾分类管理规定的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_fd6de7a768f1_29 : Rule := ⟨.right, none, some "任何单位和个人", "对违反城市生活垃圾分类管理规定的行为进行劝阻、投诉和举报"⟩
theorem rule_fd6de7a768f1_29 (x : Request) :
    basis check_fd6de7a768f1_29 x = .entitled ↔ established check_fd6de7a768f1_29 x :=
  basis_iff check_fd6de7a768f1_29 x
example : tests check_fd6de7a768f1_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第二十六条（节选）　煤矸石产生单位可以委托具有相应资质的第三方主体对煤矸石进行处置、治理；
主体许可行为
-/
def check_d442be7e0010_26 : Rule := ⟨.may, none, some "煤矸石产生单位", "委托具有相应资质的第三方主体对煤矸石进行处置、治理"⟩
theorem rule_d442be7e0010_26 (x : Request) :
    basis check_d442be7e0010_26 x = .allowed ↔ established check_d442be7e0010_26 x :=
  basis_iff check_d442be7e0010_26 x
example : tests check_d442be7e0010_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
