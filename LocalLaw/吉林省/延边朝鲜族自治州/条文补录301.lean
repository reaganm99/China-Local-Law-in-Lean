import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文
第四十一条　法规有下列情形之一的，应当予以修改或者废止：
（一）与宪法、法律、行政法规和吉林省地方性法规相抵触的；
（二）已不适应实际需要的；
（三）其他情况需要修改或者废止的。
法规的修改和废止程序，适用制定程序。
列举情形之一 · 「法规有下列情形之一的，应当予以修改或者废止：」
-/
def check_820c4fada633_41 := review .alternative 3
theorem rule_820c4fada633_41 (xs : List Item) :
    check_820c4fada633_41 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_820c4fada633_41 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_820c4fada633_41 (List.replicate 3 .no) = .clear := by decide
example : check_820c4fada633_41 (List.replicate 3 .unknown) = .pending := by decide
example : check_820c4fada633_41 (List.replicate 2 .yes) = .wrongCount := by decide

end LocalLaw.Supplement
