import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第二十七条（节选）　测评结果不满意的，可以要求报告机关再次报告。
条件许可行为
-/
def check_a5cd4a92aa86_27 : Rule := ⟨.may, some "测评结果不满意的", none, "要求报告机关再次报告"⟩
theorem rule_a5cd4a92aa86_27 (x : Request) :
    basis check_a5cd4a92aa86_27 x = .allowed ↔ established check_a5cd4a92aa86_27 x :=
  basis_iff check_a5cd4a92aa86_27 x
example : tests check_a5cd4a92aa86_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文节选
第二十九条（节选）　常务委员会在审议议案和有关报告时，可以就相关工作开展专题询问。
条件许可行为
-/
def check_a5cd4a92aa86_29 : Rule := ⟨.may, some "常务委员会在审议议案和有关报告时", none, "就相关工作开展专题询问"⟩
theorem rule_a5cd4a92aa86_29 (x : Request) :
    basis check_a5cd4a92aa86_29 x = .allowed ↔ established check_a5cd4a92aa86_29 x :=
  basis_iff check_a5cd4a92aa86_29 x
example : tests check_a5cd4a92aa86_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第三十四条（节选）　如果主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向市人民代表大会常务委员会提出。
条件许可行为
-/
def check_ad4a4313dbf9_34 : Rule := ⟨.may, some "如果主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向市人民代表大会常务委员会提出"⟩
theorem rule_ad4a4313dbf9_34 (x : Request) :
    basis check_ad4a4313dbf9_34 x = .allowed ↔ established check_ad4a4313dbf9_34 x :=
  basis_iff check_ad4a4313dbf9_34 x
example : tests check_ad4a4313dbf9_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第六十一条（节选）　社会团体、企业事业单位、其他组织和公民可以向市人民代表大会常务委员会提出对地方性法规进行解释的建议。
主体许可行为
-/
def check_ad4a4313dbf9_61 : Rule := ⟨.may, none, some "社会团体、企业事业单位、其他组织和公民", "向市人民代表大会常务委员会提出对地方性法规进行解释的建议"⟩
theorem rule_ad4a4313dbf9_61 (x : Request) :
    basis check_ad4a4313dbf9_61 x = .allowed ↔ established check_ad4a4313dbf9_61 x :=
  basis_iff check_ad4a4313dbf9_61 x
example : tests check_ad4a4313dbf9_61 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
