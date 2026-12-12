import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第十条（节选）　立法建议项目列入五年立法规划和年度立法计划前，可以邀请相关领域专家学者、市人民代表大会代表、市政协委员和有关单位负责人等参加立法建议项目的论证。
条件许可行为
-/
def check_637dda4ef60e_10 : Rule := ⟨.may, some "立法建议项目列入五年立法规划和年度立法计划前", none, "邀请相关领域专家学者、市人民代表大会代表、市政协委员和有关单位负责人等参加立法建议项目的论证"⟩
theorem rule_637dda4ef60e_10 (x : Request) :
    basis check_637dda4ef60e_10 x = .allowed ↔ established check_637dda4ef60e_10 x :=
  basis_iff check_637dda4ef60e_10 x
example : tests check_637dda4ef60e_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第三十七条（节选）　常务委员会审议法规案时，可以采取分组会议、联组会议、全体会议的形式进行。
条件许可行为
-/
def check_637dda4ef60e_37 : Rule := ⟨.may, some "常务委员会审议法规案时", none, "采取分组会议、联组会议、全体会议的形式进行"⟩
theorem rule_637dda4ef60e_37 (x : Request) :
    basis check_637dda4ef60e_37 x = .allowed ↔ established check_637dda4ef60e_37 x :=
  basis_iff check_637dda4ef60e_37 x
example : tests check_637dda4ef60e_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第十五条（节选）　当事人可以依法自主选择和解、调解、仲裁、行政复议、行政裁决、诉讼以及法律、法规规定的其他途径化解纠纷。
主体许可行为
-/
def check_8818c79ee13a_15 : Rule := ⟨.may, none, some "当事人", "依法自主选择和解、调解、仲裁、行政复议、行政裁决、诉讼以及法律、法规规定的其他途径化解纠纷"⟩
theorem rule_8818c79ee13a_15 (x : Request) :
    basis check_8818c79ee13a_15 x = .allowed ↔ established check_8818c79ee13a_15 x :=
  basis_iff check_8818c79ee13a_15 x
example : tests check_8818c79ee13a_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
