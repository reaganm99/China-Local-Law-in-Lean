import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第十五条（节选）　赛里木湖管理机构应当会同州林业和草原行政部门制定专项保护规划，
会同办理
-/
def check_3f5eb158991d_15 : Rule := ⟨.joint, "赛里木湖管理机构", "会同州林业和草原行政部门", "制定专项保护规划"⟩
theorem rule_3f5eb158991d_15 (e : Evidence) :
    review check_3f5eb158991d_15 e = .complete ↔ fulfilled check_3f5eb158991d_15 e :=
  complete_iff check_3f5eb158991d_15 e
example : tests check_3f5eb158991d_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
