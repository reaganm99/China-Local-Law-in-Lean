import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文
第三十条　违反本条例第十八条第三项规定，使用炸鱼、毒鱼、电鱼、灯光诱捕、抬网、地笼网、底拖网、拦河网、迷魂阵、水下射鱼枪等破坏渔业资源的捕捞方法或者渔具进行捕捞的，由农业农村主管部门没收渔获物和违法所得，并处二千元以上一万元以下罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船；构成犯罪的，依法追究刑事责任。
违反本条例第十八条第五项规定，擅自搭建钓鱼平台、钓鱼棚进行垂钓的，由水行政主管部门责令停止违法行为，限期拆除违法设施，恢复原状；逾期不拆除、不恢复原状的，处五百元以上五千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181862eda2a01863a4209e941b5 := inBand 200000 1000000
theorem rule_ff808181862eda2a01863a4209e941b5 (fen : Nat) :
    fine_ff808181862eda2a01863a4209e941b5 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181862eda2a01863a4209e941b5 199999, fine_ff808181862eda2a01863a4209e941b5 200000, fine_ff808181862eda2a01863a4209e941b5 1000000, fine_ff808181862eda2a01863a4209e941b5 1000001) =
    (false, true, true, false) := by decide

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文
第三十八条　违反本条例第二十四条规定，有下列情形之一的，由城市管理监督、住房和城乡建设部门按照职责责令限期改正；逾期不改正的，处二百元以上一千元以下罚款：
（一）未在停车场出入口显著位置设置停车指引、停车场标志和信息公示牌的；
（二）未在停车场内施划停车泊位线，设置出入口标志、减速带、行驶导向标志、弯道安全照视镜、坡（通）道防滑线的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_2c90e5b96c128b4c016ce225cb1c1d83 := inBand 20000 100000
theorem rule_2c90e5b96c128b4c016ce225cb1c1d83 (fen : Nat) :
    fine_2c90e5b96c128b4c016ce225cb1c1d83 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_2c90e5b96c128b4c016ce225cb1c1d83 19999, fine_2c90e5b96c128b4c016ce225cb1c1d83 20000, fine_2c90e5b96c128b4c016ce225cb1c1d83 100000, fine_2c90e5b96c128b4c016ce225cb1c1d83 100001) =
    (false, true, true, false) := by decide

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文
第二十六条　农贸市场开办者、经营管理者违反本条例第十八条规定，实施影响经营的市场升级改造、维修等行为时，未提前三十日告知经营者的，由市场监督管理部门责令改正，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819b5e239c019b68fbbce133d9 := inBand 100000 1000000
theorem rule_ff8081819b5e239c019b68fbbce133d9 (fen : Nat) :
    fine_ff8081819b5e239c019b68fbbce133d9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819b5e239c019b68fbbce133d9 99999, fine_ff8081819b5e239c019b68fbbce133d9 100000, fine_ff8081819b5e239c019b68fbbce133d9 1000000, fine_ff8081819b5e239c019b68fbbce133d9 1000001) =
    (false, true, true, false) := by decide

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文
第三十九条　违反本条例第二十一条第二款规定，在限养区内擅自新增水产养殖项目或者扩大养殖规模的，由农业农村主管部门责令停止违法行为，限期拆除养殖设施，可以处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819b5e239c019b69091de434df := inBand 100000 1000000
theorem rule_ff8081819b5e239c019b69091de434df (fen : Nat) :
    fine_ff8081819b5e239c019b69091de434df fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819b5e239c019b69091de434df 99999, fine_ff8081819b5e239c019b69091de434df 100000, fine_ff8081819b5e239c019b69091de434df 1000000, fine_ff8081819b5e239c019b69091de434df 1000001) =
    (false, true, true, false) := by decide

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文
第十三条　城市建设工程项目附属绿化工程应当与主体工程同步设计、同步验收。
绿化工程竣工后，建设单位应当依法组织验收，并自竣工验收合格之日起十五日内，将竣工验收文件报城市绿化行政主管部门备案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff808181844230ec018552d5dbc3525a := remaining .day 15
theorem rule_ff808181844230ec018552d5dbc3525a (used : Nat) :
    (∃ r : Int, left_ff808181844230ec018552d5dbc3525a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181844230ec018552d5dbc3525a .day 14, left_ff808181844230ec018552d5dbc3525a .day 15, left_ff808181844230ec018552d5dbc3525a .day 16, left_ff808181844230ec018552d5dbc3525a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文
第三十七条　违反本条例第十六条第四款规定，管理者未及时清除废弃管（杆）线、箱等设施的，由市容环境卫生行政主管部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819b5e239c019b690039a3343c := inBand 100000 1000000
theorem rule_ff8081819b5e239c019b690039a3343c (fen : Nat) :
    fine_ff8081819b5e239c019b690039a3343c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819b5e239c019b690039a3343c 99999, fine_ff8081819b5e239c019b690039a3343c 100000, fine_ff8081819b5e239c019b690039a3343c 1000000, fine_ff8081819b5e239c019b690039a3343c 1000001) =
    (false, true, true, false) := by decide

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文
第二十六条　违反本条例第十六条第一款第一项规定，在城市建成区内未采取密闭化运输的，由城市管理行政主管部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff808181813ca99901814814db923c57 := inBand 200000 2000000
theorem rule_ff808181813ca99901814814db923c57 (fen : Nat) :
    fine_ff808181813ca99901814814db923c57 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808181813ca99901814814db923c57 199999, fine_ff808181813ca99901814814db923c57 200000, fine_ff808181813ca99901814814db923c57 2000000, fine_ff808181813ca99901814814db923c57 2000001) =
    (false, true, true, false) := by decide

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文
第二十九条　违反本条例第十六条第二款第八项规定，建设畜禽养殖场、养殖小区的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下罚款，并报县级以上人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff8081817a8ab2c4017a8e4fb0180419 := inBand 3000000 10000000
theorem rule_ff8081817a8ab2c4017a8e4fb0180419 (fen : Nat) :
    fine_ff8081817a8ab2c4017a8e4fb0180419 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081817a8ab2c4017a8e4fb0180419 2999999, fine_ff8081817a8ab2c4017a8e4fb0180419 3000000, fine_ff8081817a8ab2c4017a8e4fb0180419 10000000, fine_ff8081817a8ab2c4017a8e4fb0180419 10000001) =
    (false, true, true, false) := by decide

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文
第二十九条　违反本条例第十六条第一项规定，船舶非防汛、抢险救灾、水质监测保护或者水利工程管理需要驶入水库饮用水水源一级保护区的，由生态环境主管部门责令驶离并给予警告；仍不驶离的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819b5e239c019b68486c282aa0 := inBand 200000 2000000
theorem rule_ff8081819b5e239c019b68486c282aa0 (fen : Nat) :
    fine_ff8081819b5e239c019b68486c282aa0 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819b5e239c019b68486c282aa0 199999, fine_ff8081819b5e239c019b68486c282aa0 200000, fine_ff8081819b5e239c019b68486c282aa0 2000000, fine_ff8081819b5e239c019b68486c282aa0 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
