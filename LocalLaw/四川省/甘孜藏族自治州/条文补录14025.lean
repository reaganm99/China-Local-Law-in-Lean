import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第十八条（节选）　县（市）人民政府住房城乡建设主管部门应当会同文化、档案等部门对本行政区域内传统村落历史、文化、文物、民俗、红色资源等开展详细调查，
会同办理
-/
def check_1a9fd1a0ccfc_18 : Rule := ⟨.joint, "县（市）人民政府住房城乡建设主管部门", "会同文化、档案等部门", "对本行政区域内传统村落历史、文化、文物、民俗、红色资源等开展详细调查"⟩
theorem rule_1a9fd1a0ccfc_18 (e : Evidence) :
    review check_1a9fd1a0ccfc_18 e = .complete ↔ fulfilled check_1a9fd1a0ccfc_18 e :=
  complete_iff check_1a9fd1a0ccfc_18 e
example : tests check_1a9fd1a0ccfc_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
