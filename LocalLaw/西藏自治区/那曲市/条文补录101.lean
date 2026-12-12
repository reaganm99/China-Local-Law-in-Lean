import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文
第八条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
常务委员会举行会议时，常务委员会组成人员应当按时出席会议。因病或者其他特殊原因不能出席会议的，应当通过常务委员会办事机构向主任或者主持工作的副主任书面请假。
常务委员会办事机构应当将每次会议常务委员会组成人员出席会议的情况、缺席会议的原因，向主任或者主持工作的副主任报告，并印发常务委员会组成人员。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_a5cd4a92aa86_8 := moreThanHalf
theorem rule_a5cd4a92aa86_8 (total yes : Nat) :
    check_a5cd4a92aa86_8 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a5cd4a92aa86_8 6 3, check_a5cd4a92aa86_8 6 4, check_a5cd4a92aa86_8 5 3, check_a5cd4a92aa86_8 5 6, check_a5cd4a92aa86_8 0 0) =
    (false, true, true, false, false) := by decide

/- 《那曲市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a798a8210f3
原文
第三十八条　常务委员会会议表决议案，由常务委员会全体组成人员的过半数通过。表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_a5cd4a92aa86_38 := moreThanHalf
theorem rule_a5cd4a92aa86_38 (total yes : Nat) :
    check_a5cd4a92aa86_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a5cd4a92aa86_38 6 3, check_a5cd4a92aa86_38 6 4, check_a5cd4a92aa86_38 5 3, check_a5cd4a92aa86_38 5 6, check_a5cd4a92aa86_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文
第三十三条　地方性法规草案修改稿经各代表团审议，由市人民代表大会法制委员会根据审议意见进行修改，向主席团提出地方性法规草案表决稿。
地方性法规草案表决稿由主席团提请市人民代表大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ad4a4313dbf9_33 := moreThanHalf
theorem rule_ad4a4313dbf9_33 (total yes : Nat) :
    check_ad4a4313dbf9_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ad4a4313dbf9_33 6 3, check_ad4a4313dbf9_33 6 4, check_ad4a4313dbf9_33 5 3, check_ad4a4313dbf9_33 5 6, check_ad4a4313dbf9_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文
第四十九条　地方性法规草案修改稿经市人民代表大会常务委员会会议审议，由市人民代表大会法制委员会根据市人民代表大会常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请市人民代表大会常务委员会全体会议表决，由市人民代表大会常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_ad4a4313dbf9_49 := moreThanHalf
theorem rule_ad4a4313dbf9_49 (total yes : Nat) :
    check_ad4a4313dbf9_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ad4a4313dbf9_49 6 3, check_ad4a4313dbf9_49 6 4, check_ad4a4313dbf9_49 5 3, check_ad4a4313dbf9_49 5 6, check_ad4a4313dbf9_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文
第六十四条　地方性法规解释草案表决稿由市人民代表大会常务委员会全体组成人员的过半数通过，由市人民代表大会常务委员会发布公告，予以公布。
过半数 · 「过半数」
-/
def check_ad4a4313dbf9_64 := moreThanHalf
theorem rule_ad4a4313dbf9_64 (total yes : Nat) :
    check_ad4a4313dbf9_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ad4a4313dbf9_64 6 3, check_ad4a4313dbf9_64 6 4, check_ad4a4313dbf9_64 5 3, check_ad4a4313dbf9_64 5 6, check_ad4a4313dbf9_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文
第五十二条　违反本条例第十四条、第十六条、第二十四条、第三十八条、第三十九条规定，有下列行为之一者，由市容环境卫生主管部门责令停止违法行为、采取补救措施，给予警告，可以并处罚款：
（一）随地吐痰、便溺，乱扔果皮、纸屑、烟蒂、口香糖、包装袋（盒）等废弃物的；
（二）在城市建筑物、设施以及树木上涂写、刻画或者未经批准张挂、张贴宣传品等的；
（三）在临街建筑物阳台、窗外堆放、吊挂、安装有碍市容的物品以及饰物的，屋顶、外走廊堆放杂物的；
（四）临街外立面设置外置式排烟管道的，装修封闭阳台、设置外置式管线、安装空调外挂机、遮阳篷等设施不统一规范，影响市容的；
（五）随意倾倒污水、粪便的；
（六）不履行卫生责任区清扫保洁义务的；
（七）运输液体、散装货物不作密封、包扎、覆盖，造成泄漏、遗撒的。
有前款第一项行为的，处以五十元以下罚款；有前款第二项、第三项、第五项、第六项行为的，处以二百元以下的罚款；有前款第四项、第七项行为的，处以五百元以下的罚款。
罚款上限 · 「五十元以下罚款」
-/
def check_758078a36296_52 := ceilingMet 5000
theorem rule_758078a36296_52 (actual : Nat) : check_758078a36296_52 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_758078a36296_52 4999, check_758078a36296_52 5000, check_758078a36296_52 5001) = (true, true, false) := by decide

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文
第五十四条　违反本条例第二十九条规定，非机动车未按照划定的位置停放的，由市容和环境卫生主管部门或者公安机关交通管理部门责令改正；拒不改正的，给予警告，可以并处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_758078a36296_54 := ceilingMet 20000
theorem rule_758078a36296_54 (actual : Nat) : check_758078a36296_54 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_758078a36296_54 19999, check_758078a36296_54 20000, check_758078a36296_54 20001) = (true, true, false) := by decide

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文
第五十五条　违反本条例第二十条规定，有下列情形之一，影响市容和环境卫生的，由市容和环境卫生主管部门责令限期改正；逾期不改正的，给予警告，可以并处二百元以下罚款：
（一）临街商户超出经营场所经营作业的；
（二）擅自设置地桩、地锁、隔离墩等障碍物的；
（三）擅自涂改停车泊位标线的；
（四）在护栏、树木等处晾晒或者吊挂物品的。
罚款上限 · 「二百元以下罚款」
-/
def check_758078a36296_55 := ceilingMet 20000
theorem rule_758078a36296_55 (actual : Nat) : check_758078a36296_55 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_758078a36296_55 19999, check_758078a36296_55 20000, check_758078a36296_55 20001) = (true, true, false) := by decide

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文
第三十三条　违反本条例规定，伪造、倒卖、转让采集证等批准文件的，由林业草原主管部门或者市场监督管理部门按照职责分工予以收缴，没收违法所得，可以并处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_5972f075a288_33 := ceilingMet 5000000
theorem rule_5972f075a288_33 (actual : Nat) : check_5972f075a288_33 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_5972f075a288_33 4999999, check_5972f075a288_33 5000000, check_5972f075a288_33 5000001) = (true, true, false) := by decide

end LocalLaw.Supplement
