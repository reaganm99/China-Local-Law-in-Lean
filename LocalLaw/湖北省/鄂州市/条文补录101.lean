import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文
第二十九条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_0e62c40738f6_29 := moreThanHalf
theorem rule_0e62c40738f6_29 (total yes : Nat) :
    check_0e62c40738f6_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0e62c40738f6_29 6 3, check_0e62c40738f6_29 6 4, check_0e62c40738f6_29 5 3, check_0e62c40738f6_29 5 6, check_0e62c40738f6_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文
第三十三条　拟提请常务委员会会议审议的法规草案，应当在常务委员会会议举行的十五日前报送常务委员会，常务委员会工作机构应当及时送交有关专门委员会。未能提前十五日报送的，一般不列入本次常务委员会会议议程。
列入常务委员会会议议程的法规案，应当在会议举行的七日前将法规草案以及说明等相关材料发给常务委员会组成人员。
提前量 · 「提前十五日」
-/
def check_0e62c40738f6_33 := leadDifference 15
theorem rule_0e62c40738f6_33 (actual : Nat) : check_0e62c40738f6_33 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_0e62c40738f6_33 14, check_0e62c40738f6_33 15, check_0e62c40738f6_33 16) = (-1, 0, 1) := by decide

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文
第四十一条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。
常务委员会工作机构应当将法规草案发送各区人民代表大会常务委员会、相关领域的市人民代表大会代表以及有关部门、团体、组织、基层立法联系点和专家征求意见。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_0e62c40738f6_41 := floorMet 30
theorem rule_0e62c40738f6_41 (actual : Nat) : check_0e62c40738f6_41 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0e62c40738f6_41 29, check_0e62c40738f6_41 30, check_0e62c40738f6_41 31) = (false, true, true) := by decide

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文
第四十八条　法规草案修改稿经常务委员会会议审议，拟提请常务委员会会议表决的，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
表决前，由法制委员会向常务委员会全体会议作关于法规草案修改情况的说明。
过半数 · 「过半数」
-/
def check_0e62c40738f6_48 := moreThanHalf
theorem rule_0e62c40738f6_48 (total yes : Nat) :
    check_0e62c40738f6_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0e62c40738f6_48 6 3, check_0e62c40738f6_48 6 4, check_0e62c40738f6_48 5 3, check_0e62c40738f6_48 5 6, check_0e62c40738f6_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文
第五十八条　常务委员会报请省人民代表大会常务委员会批准法规，应当提供法规文本、法规说明和必要的参阅资料。
法规经批准后，由常务委员会发布公告予以公布。常务委员会公告应当载明该法规的制定机关、批准机关和通过、批准、施行的日期；经过修改的法规，应当依次载明修改、批准机关和修改、批准日期。
对涉及公民、法人和其他组织权利义务以及其他重要事项的法规，从公布到施行的日期，一般不得少于六十日。
法规经批准后，常务委员会工作机构应当及时将常务委员会公告、法规文本等在常务委员会公报、鄂州人大网、《鄂州日报》上刊登。
在常务委员会公报上刊登的法规文本为标准文本。
数量下限 · 「不得少于六十日」
-/
def check_0e62c40738f6_58 := floorMet 60
theorem rule_0e62c40738f6_58 (actual : Nat) : check_0e62c40738f6_58 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_0e62c40738f6_58 59, check_0e62c40738f6_58 60, check_0e62c40738f6_58 61) = (false, true, true) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第十八条　户外广告设置许可期限：
（一）大型立柱式广告和电子显示牌（屏）不超过五年；
（二）其他户外广告不超过三年。
期满需延长设置时间的，应当于期满前三十日内向原审批部门申请办理延期手续。
数量上限 · 「不超过五年」
-/
def check_4cf09c1a358b_18 := ceilingMet 5
theorem rule_4cf09c1a358b_18 (actual : Nat) : check_4cf09c1a358b_18 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_4cf09c1a358b_18 4, check_4cf09c1a358b_18 5, check_4cf09c1a358b_18 6) = (true, true, false) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第十九条　举办文化、旅游、体育、公益活动或者商品交易会、展销会、促销活动等需要设置临时户外广告的，应当提前五个工作日向审批部门提出申请，并提交临时户外广告设置申请表、营业执照或者其他主体资格证明文件以及临时户外广告设置形式、范围和期限的书面说明等材料。
提前量 · 「提前五个工作日」
-/
def check_4cf09c1a358b_19 := leadDifference 5
theorem rule_4cf09c1a358b_19 (actual : Nat) : check_4cf09c1a358b_19 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_4cf09c1a358b_19 4, check_4cf09c1a358b_19 5, check_4cf09c1a358b_19 6) = (-1, 0, 1) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第二十二条　商业广告中应当以所占面积或者时间不低于百分之二十的比例统筹安排公益广告。
自取得户外广告设置许可之日起，户外广告设施空置超过十五日的，设置人应当按照城市管理部门的要求发布公益广告。
比例下限 · 「不低于百分之二十」
-/
def check_4cf09c1a358b_22 := fractionMin 20 100
theorem rule_4cf09c1a358b_22 (total part : Nat) :
    check_4cf09c1a358b_22 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_4cf09c1a358b_22 100 19, check_4cf09c1a358b_22 100 20, check_4cf09c1a358b_22 100 21, check_4cf09c1a358b_22 0 0, check_4cf09c1a358b_22 100 101) =
    (false, true, true, false, false) := by decide

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文
第十二条　市、区人民政府应当按照划定的湖泊保护范围实施湖泊保护。湖泊保护范围包括湖泊保护区和湖泊控制区。
湖泊保护区按照湖泊设计洪水位线或者历史最高水位线外延至不少于50米的区域划定。
湖泊控制区在湖泊保护区外围根据湖泊保护的需要划定，不少于湖泊保护区外围500米的范围。
数量下限 · 「不少于50米」
-/
def check_2def3514f422_12 := floorMet 50
theorem rule_2def3514f422_12 (actual : Nat) : check_2def3514f422_12 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_2def3514f422_12 49, check_2def3514f422_12 50, check_2def3514f422_12 51) = (false, true, true) := by decide

end LocalLaw.Supplement
