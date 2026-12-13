import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第二十九条（节选）　受理投诉、举报的部门应当向社会公开不文明行为投诉举报方式、受理程序和办结时限，
社会公开
-/
def check_118e54c98881_29 : Rule := ⟨.publicNotice, "受理投诉、举报的部门", "向社会", "公开不文明行为投诉举报方式、受理程序和办结时限"⟩
theorem rule_118e54c98881_29 (e : Evidence) :
    review check_118e54c98881_29 e = .complete ↔ fulfilled check_118e54c98881_29 e :=
  complete_iff check_118e54c98881_29 e
example : tests check_118e54c98881_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
