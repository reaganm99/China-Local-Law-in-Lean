import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《凉山彝族自治州艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
原文节选
第三十条（节选）　直接从事艾滋病防治工作的医疗卫生人员、公安、监狱和司法强制戒毒所的人民警察等人员，应当每年到指定的艾滋病检测机构进行免费艾滋病检测，
逐年办理
-/
def check_24060305691a_30 : Rule := ⟨.period, "直接从事艾滋病防治工作的医疗卫生人员、公安、监狱和司法强制戒毒所的人民警察等人员，", "每年", "到指定的艾滋病检测机构进行免费艾滋病检测"⟩
theorem rule_24060305691a_30 (e : Evidence) :
    review check_24060305691a_30 e = .complete ↔ fulfilled check_24060305691a_30 e :=
  complete_iff check_24060305691a_30 e
example : tests check_24060305691a_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
