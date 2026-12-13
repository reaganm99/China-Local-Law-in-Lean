import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第十一条（节选）　举办中医诊所应当按照国家规定履行备案手续，
依指定依据办理
-/
def check_76a53ed93c63_11 : Rule := ⟨.basis, "举办中医诊所", "按照国家规定", "履行备案手续"⟩
theorem rule_76a53ed93c63_11 (e : Evidence) :
    review check_76a53ed93c63_11 e = .complete ↔ fulfilled check_76a53ed93c63_11 e :=
  complete_iff check_76a53ed93c63_11 e
example : tests check_76a53ed93c63_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
