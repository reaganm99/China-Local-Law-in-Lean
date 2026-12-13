import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第五条（节选）　单位和个人发现特种行业经营者及其从业人员有违法犯罪行为的，有权制止和举报；
条件权利行使
-/
def check_a57812cb04a6_5 : Rule := ⟨.right, some "单位和个人发现特种行业经营者及其从业人员有违法犯罪行为的", none, "制止和举报"⟩
theorem rule_a57812cb04a6_5 (x : Request) :
    basis check_a57812cb04a6_5 x = .entitled ↔ established check_a57812cb04a6_5 x :=
  basis_iff check_a57812cb04a6_5 x
example : tests check_a57812cb04a6_5 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
