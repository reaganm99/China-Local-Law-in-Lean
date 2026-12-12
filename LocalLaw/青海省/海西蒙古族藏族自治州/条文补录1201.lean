import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第十条（节选）　任何单位和个人都有保护生态旅游资源的义务，发现破坏生态旅游资源的行为，应当及时向文化和旅游主管部门举报，
及时办理
-/
def check_4c63a627c2ee_10 : Rule := ⟨.time, "任何单位和个人都有保护生态旅游资源的义务，发现破坏生态旅游资源的行为，", "及时", "向文化和旅游主管部门举报"⟩
theorem rule_4c63a627c2ee_10 (e : Evidence) :
    review check_4c63a627c2ee_10 e = .complete ↔ fulfilled check_4c63a627c2ee_10 e :=
  complete_iff check_4c63a627c2ee_10 e
example : tests check_4c63a627c2ee_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第四十二条（节选）　旅游景区（点）应当按照国家和省州有关规定实行门票减免政策。
依指定依据办理
-/
def check_4c63a627c2ee_42 : Rule := ⟨.basis, "旅游景区（点）", "按照国家和省州有关规定", "实行门票减免政策"⟩
theorem rule_4c63a627c2ee_42 (e : Evidence) :
    review check_4c63a627c2ee_42 e = .complete ↔ fulfilled check_4c63a627c2ee_42 e :=
  complete_iff check_4c63a627c2ee_42 e
example : tests check_4c63a627c2ee_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
