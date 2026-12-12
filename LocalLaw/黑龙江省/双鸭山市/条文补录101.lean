import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文
第四十五条　违反第二十三条规定，由市政工程行政主管部门或者其他有关部门责令限期改正，可以并处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_b51ae05c5074_45 := ceilingMet 2000000
theorem rule_b51ae05c5074_45 (actual : Nat) : check_b51ae05c5074_45 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_b51ae05c5074_45 1999999, check_b51ae05c5074_45 2000000, check_b51ae05c5074_45 2000001) = (true, true, false) := by decide

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文
第三十六条　地方性法规案草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_51f6c3c38542_36 := moreThanHalf
theorem rule_51f6c3c38542_36 (total yes : Nat) :
    check_51f6c3c38542_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_51f6c3c38542_36 6 3, check_51f6c3c38542_36 6 4, check_51f6c3c38542_36 5 3, check_51f6c3c38542_36 5 6, check_51f6c3c38542_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文
第四十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将法规草案、法规草案修改稿及其起草、修改的说明等向有关部门和专家、基层立法联系点等征求意见，并向社会公布，实行一次审议或者常务委员会主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_51f6c3c38542_48 := floorMet 15
theorem rule_51f6c3c38542_48 (actual : Nat) : check_51f6c3c38542_48 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_51f6c3c38542_48 14, check_51f6c3c38542_48 15, check_51f6c3c38542_48 16) = (false, true, true) := by decide

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文
第五十二条　地方性法规草案修改稿经常务委员会会议审议，由常务委员会法制工作机构根据常务委员会组成人员的审议意见进行修改，经法制委员会审议提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不交付表决，交法制委员会进一步审议。
过半数 · 「过半数」
-/
def check_51f6c3c38542_52 := moreThanHalf
theorem rule_51f6c3c38542_52 (total yes : Nat) :
    check_51f6c3c38542_52 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_51f6c3c38542_52 6 3, check_51f6c3c38542_52 6 4, check_51f6c3c38542_52 5 3, check_51f6c3c38542_52 5 6, check_51f6c3c38542_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文
第七十条　地方性法规解释表决稿由主任会议提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过，经省人民代表大会常务委员会批准后，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_51f6c3c38542_70 := moreThanHalf
theorem rule_51f6c3c38542_70 (total yes : Nat) :
    check_51f6c3c38542_70 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_51f6c3c38542_70 6 3, check_51f6c3c38542_70 6 4, check_51f6c3c38542_70 5 3, check_51f6c3c38542_70 5 6, check_51f6c3c38542_70 0 0) =
    (false, true, true, false, false) := by decide

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文
第十二条　禁止在水源保护区、自然保护地、永久基本农田集中区、生态保护红线和其他需要特别保护的区域内建设煤矸石堆放场（库）。
禁止建设永久性煤矸石堆放场（库），确需建设临时性堆放场（库）的，其占地规模应当与煤炭生产和洗选加工能力相匹配，原则上占地规模按不超过3年储矸量设计，且必须有后续综合利用方案。
煤矸石临时性堆放场（库）选址、设计、建设以及运行管理，应当符合国家环境保护标准。临时性堆放场（库）达到设计贮存量后，不得擅自封场（库）或废弃，不得另行新建堆放场（库）。
数量上限 · 「不超过3年」
-/
def check_b9de4df9ca9e_12 := ceilingMet 3
theorem rule_b9de4df9ca9e_12 (actual : Nat) : check_b9de4df9ca9e_12 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_b9de4df9ca9e_12 2, check_b9de4df9ca9e_12 3, check_b9de4df9ca9e_12 4) = (true, true, false) := by decide

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文
第十一条　餐厨垃圾收集、运输单位应当遵守下列规定：
（一）与餐厨垃圾产生单位签订餐厨垃圾收运合同，约定收运时间、地点、方式等事项，并报送县级市容环境卫生行政主管部门备案；
（二）及时收运餐厨垃圾，收运间隔时限不得超过二十四小时；
（三）使用专用车辆密闭运输餐厨垃圾，运输设备和容器应当具有餐厨垃圾标识，保持车况良好、车容整洁；
（四）执行环境卫生作业标准和规范，保持收运作业区环境整洁，不得随意倾倒、遗撒、丢弃餐厨垃圾；
（五）将餐厨垃圾交由取得特许经营权的处置企业进行处置；
（六）法律、法规的其他规定。
数量上限 · 「不得超过二十四小时」
-/
def check_0a4ac5aa7591_11 := ceilingMet 24
theorem rule_0a4ac5aa7591_11 (actual : Nat) : check_0a4ac5aa7591_11 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_0a4ac5aa7591_11 23, check_0a4ac5aa7591_11 24, check_0a4ac5aa7591_11 25) = (true, true, false) := by decide

end LocalLaw.Supplement
