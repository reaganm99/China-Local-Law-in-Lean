import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《云南省西双版纳傣族自治州自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d
原文
第十八条　违反本条例规定，在自然保护区内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动的单位和个人，除可以依照有关法律、行政法规规定给予处罚的以外，由县级以上人民政府有关自然保护区行政主管部门或者其授权的自然保护区管理机构没收违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施；对自然保护区造成破坏的，可以处300元以上1万元以下罚款**。
罚款区间 · 「300元以上1万元以下罚款」
-/
def check_345e838f8ecd_18 := inBand 30000 1000000
theorem rule_345e838f8ecd_18 (fen : Nat) :
    check_345e838f8ecd_18 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 970000 :=
  offset_iff 30000 1000000 fen (by decide)
example : (check_345e838f8ecd_18 29999, check_345e838f8ecd_18 30000, check_345e838f8ecd_18 1000000, check_345e838f8ecd_18 1000001) =
    (false, true, true, false) := by decide

/- 《西双版纳傣族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c3dc1d37370
原文
第四十三条　经省人民代表大会常务委员会批准的法规，常务委员会应当在30日内发布公告予以公布，法规文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报、自治州人民代表大会常务委员会门户网站和州内主要媒体上刊载，以常务委员会公报上刊登的法规文本为标准文本。
法规被修改的，应当公布新的法规文本；法规被废止的，除由其他法规规定废止该法规的以外，由常务委员会发布公告予以公布。
日数余量 · 「30日内」
-/
def check_652c6102c8f6_43 := remaining .day 30
theorem rule_652c6102c8f6_43 (used : Nat) :
    (∃ r : Int, check_652c6102c8f6_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_652c6102c8f6_43 .day 29, check_652c6102c8f6_43 .day 30, check_652c6102c8f6_43 .day 31, check_652c6102c8f6_43 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西双版纳傣族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c3dc1d37370
原文
第四十四条　常务委员会在法规公布后15日内将公告、法规文本、草案的说明等有关材料报送省人民代表大会常务委员会。自治条例和单行条例对法律、行政法规、地方性法规作出变通规定的，应当说明变通的情况。
日数余量 · 「15日内」
-/
def check_652c6102c8f6_44 := remaining .day 15
theorem rule_652c6102c8f6_44 (used : Nat) :
    (∃ r : Int, check_652c6102c8f6_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_652c6102c8f6_44 .day 14, check_652c6102c8f6_44 .day 15, check_652c6102c8f6_44 .day 16, check_652c6102c8f6_44 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement
