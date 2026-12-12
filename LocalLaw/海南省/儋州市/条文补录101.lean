import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文
第二十八条　地方性法规草案修改稿经代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_739ad2d3b121_28 := moreThanHalf
theorem rule_739ad2d3b121_28 (total yes : Nat) :
    check_739ad2d3b121_28 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_739ad2d3b121_28 6 3, check_739ad2d3b121_28 6 4, check_739ad2d3b121_28 5 3, check_739ad2d3b121_28 5 6, check_739ad2d3b121_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文
第四十二条　列入市人大常委会会议议程的地方性法规案，应当在市人大常委会会议后将地方性法规草案及其起草说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于二十日。征求意见的情况应当予以反馈。
数量下限 · 「不少于二十日」
-/
def check_739ad2d3b121_42 := floorMet 20
theorem rule_739ad2d3b121_42 (actual : Nat) : check_739ad2d3b121_42 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_739ad2d3b121_42 19, check_739ad2d3b121_42 20, check_739ad2d3b121_42 21) = (false, true, true) := by decide

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文
第四十五条　地方性法规草案修改稿经市人大常委会会议审议，意见基本一致的，由法制委员会根据市人大常委会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请市人大常委会全体会议表决，由市人大常委会全体组成人员的过半数通过。
地方性法规草案表决稿交付市人大常委会会议表决前，主任会议根据市人大常委会会议审议的情况，可以决定对个别意见分歧较大的重要条款进行单独表决，并根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会进一步审议。
过半数 · 「过半数」
-/
def check_739ad2d3b121_45 := moreThanHalf
theorem rule_739ad2d3b121_45 (total yes : Nat) :
    check_739ad2d3b121_45 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_739ad2d3b121_45 6 3, check_739ad2d3b121_45 6 4, check_739ad2d3b121_45 5 3, check_739ad2d3b121_45 5 6, check_739ad2d3b121_45 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
