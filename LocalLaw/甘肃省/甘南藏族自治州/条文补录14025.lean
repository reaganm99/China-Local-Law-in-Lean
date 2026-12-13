import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第十五条（节选）　供热期内城镇集中供热设施发生故障或者因其他原因预计停热时间超过二十四小时以上的，供热单位应当及时告知热用户，
及时办理
-/
def check_8b75c0677101_15 : Rule := ⟨.time, "供热期内城镇集中供热设施发生故障或者因其他原因预计停热时间超过二十四小时以上的，供热单位", "及时", "告知热用户"⟩
theorem rule_8b75c0677101_15 (e : Evidence) :
    review check_8b75c0677101_15 e = .complete ↔ fulfilled check_8b75c0677101_15 e :=
  complete_iff check_8b75c0677101_15 e
example : tests check_8b75c0677101_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
