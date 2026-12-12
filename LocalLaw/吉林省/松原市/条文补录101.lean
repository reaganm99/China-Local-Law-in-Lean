import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文
第四十六条　违反本条例规定，有下列行为之一的，由乡（镇）人民政府给予警告，责令限期改正；逾期不改正的，处二百元以下罚款；造成损失的，依法予以赔偿。
（一）随处便溺、乱扔杂物；
（二）随处张贴和喷涂广告；
（三）侵占、损毁公共绿地、广场、道路及其配套设施。
罚款上限 · 「二百元以下罚款」
-/
def check_9ba7285563b9_46 := ceilingMet 20000
theorem rule_9ba7285563b9_46 (actual : Nat) : check_9ba7285563b9_46 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_9ba7285563b9_46 19999, check_9ba7285563b9_46 20000, check_9ba7285563b9_46 20001) = (true, true, false) := by decide

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文
第四十七条　违反本条例规定，擅自采伐农村公路护路林的，由县级公路管理机构责令补种，没收违法所得，并处采伐树木价值三倍以上五倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_9ba7285563b9_47 := scaledBand 3 5
theorem rule_9ba7285563b9_47 (base paid : Nat) :
    check_9ba7285563b9_47 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_9ba7285563b9_47 101 302, check_9ba7285563b9_47 101 303, check_9ba7285563b9_47 101 505, check_9ba7285563b9_47 101 506, check_9ba7285563b9_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文
第二十四条　法规草案修改稿经各代表团审议，各代表团和有关专门委员会的审议意见比较一致的，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_d308f6e77b95_24 := moreThanHalf
theorem rule_d308f6e77b95_24 (total yes : Nat) :
    check_d308f6e77b95_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d308f6e77b95_24 6 3, check_d308f6e77b95_24 6 4, check_d308f6e77b95_24 5 3, check_d308f6e77b95_24 5 6, check_d308f6e77b95_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文
第三十七条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，表决以常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
过半数 · 「过半数」
-/
def check_d308f6e77b95_37 := moreThanHalf
theorem rule_d308f6e77b95_37 (total yes : Nat) :
    check_d308f6e77b95_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d308f6e77b95_37 6 3, check_d308f6e77b95_37 6 4, check_d308f6e77b95_37 5 3, check_d308f6e77b95_37 5 6, check_d308f6e77b95_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文
第四十九条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过。
地方性法规解释的报批、公布和备案，适用本条例第五章的有关规定。
过半数 · 「过半数」
-/
def check_d308f6e77b95_49 := moreThanHalf
theorem rule_d308f6e77b95_49 (total yes : Nat) :
    check_d308f6e77b95_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_d308f6e77b95_49 6 3, check_d308f6e77b95_49 6 4, check_d308f6e77b95_49 5 3, check_d308f6e77b95_49 5 6, check_d308f6e77b95_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文
第五十条　违反本条例规定，热经营企业推迟开始供热或者提前停止供热的，由城市供热主管部门处以应当供热而未供热期间热费总额二倍以上十倍以下的罚款。
倍数罚款 · 「二倍以上十倍以下的罚款」
-/
def check_940757cafb8c_50 := scaledBand 2 10
theorem rule_940757cafb8c_50 (base paid : Nat) :
    check_940757cafb8c_50 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_940757cafb8c_50 101 201, check_940757cafb8c_50 101 202, check_940757cafb8c_50 101 1010, check_940757cafb8c_50 101 1011, check_940757cafb8c_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文
第三十条　违反本条例第十七条第一款规定，建设单位委托未取得相应资质证书的设计单位从事绿化工程设计的，对设计单位处以工程设计合同价款一倍以上二倍以下罚款，对建设单位处以工程设计合同价款百分之二以上百分之四以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_30543a89d603_30 := scaledBand 1 2
theorem rule_30543a89d603_30 (base paid : Nat) :
    check_30543a89d603_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_30543a89d603_30 101 100, check_30543a89d603_30 101 101, check_30543a89d603_30 101 202, check_30543a89d603_30 101 203, check_30543a89d603_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文
第三十一条　城市绿化养护管理的责任人违反本条例第十九条第五项之规定，发现园林病虫害后，未及时向所在地城市绿化主管部门报告、隐瞒或者虚报的，处以二千元以下的罚款；未按照要求做好消杀、防治的，责令限期治理，逾期不治理的，由所在地城市绿化主管部门委托专业单位治理，所需费用由管理单位承担。
罚款上限 · 「二千元以下的罚款」
-/
def check_30543a89d603_31 := ceilingMet 200000
theorem rule_30543a89d603_31 (actual : Nat) : check_30543a89d603_31 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_30543a89d603_31 199999, check_30543a89d603_31 200000, check_30543a89d603_31 200001) = (true, true, false) := by decide

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文
第三十五条　对违反本条例第二十六条规定，进入城市规划区内用于城市绿化的植物未经所在地检疫主管部门检疫合格或者论证通过的，处以一万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款上限 · 「一万元以下的罚款」
-/
def check_30543a89d603_35 := ceilingMet 1000000
theorem rule_30543a89d603_35 (actual : Nat) : check_30543a89d603_35 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_30543a89d603_35 999999, check_30543a89d603_35 1000000, check_30543a89d603_35 1000001) = (true, true, false) := by decide

end LocalLaw.Supplement
