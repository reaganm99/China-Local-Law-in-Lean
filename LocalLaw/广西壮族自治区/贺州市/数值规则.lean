import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文
第四十八条　违反本条例第三十二条第二款规定，擅自施划、撤除、占用道路停车泊位或者设置影响道路停车泊位使用的障碍物，由市公安机关交通管理部门责令限期改正，可以并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_2c90e5ba67fb093a01680c7123d0009a := inBand 20000 100000
theorem rule_2c90e5ba67fb093a01680c7123d0009a (fen : Nat) :
    fine_2c90e5ba67fb093a01680c7123d0009a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_2c90e5ba67fb093a01680c7123d0009a 19999, fine_2c90e5ba67fb093a01680c7123d0009a 20000, fine_2c90e5ba67fb093a01680c7123d0009a 100000, fine_2c90e5ba67fb093a01680c7123d0009a 100001) =
    (false, true, true, false) := by decide

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文
第三十条　场内经营者违反本条例第二十条第三项规定，未按照划行归市要求在指定的地点或者区域从事经营活动的，由城市管理部门责令改正，拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8080816eb1afb8016eb6d20a144b3e := inBand 5000 20000
theorem rule_ff8080816eb1afb8016eb6d20a144b3e (fen : Nat) :
    fine_ff8080816eb1afb8016eb6d20a144b3e fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8080816eb1afb8016eb6d20a144b3e 4999, fine_ff8080816eb1afb8016eb6d20a144b3e 5000, fine_ff8080816eb1afb8016eb6d20a144b3e 20000, fine_ff8080816eb1afb8016eb6d20a144b3e 20001) =
    (false, true, true, false) := by decide

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文
第四十三条　违反本条例第十七条第二款规定，擅自设置、移动、涂改或者损毁历史建筑保护标志的，由城市管理主管部门责令限期改正；逾期不改正的，对单位处两千元以上一万元以下的罚款，对个人处两百元以上一千元以下的罚款。
罚款区间 · 「两千元以上一万元以下的罚款」
-/
def fine_ff8081817f420ac8017f531af52b6b8e := inBand 200000 1000000
theorem rule_ff8081817f420ac8017f531af52b6b8e (fen : Nat) :
    fine_ff8081817f420ac8017f531af52b6b8e fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081817f420ac8017f531af52b6b8e 199999, fine_ff8081817f420ac8017f531af52b6b8e 200000, fine_ff8081817f420ac8017f531af52b6b8e 1000000, fine_ff8081817f420ac8017f531af52b6b8e 1000001) =
    (false, true, true, false) := by decide

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文
第三十三条　地下管线出现故障、险情时，管线单位应当及时组织抢修，同时通知城市管理主管部门。抢修需要挖掘道路、影响交通或者占用绿地的，还应当同时通知道路、公安、园林等主管部门，并在二十四小时内按照规定及时补办相关手续。
抢修后管位变化或者管线迁移的，管线单位应当自抢修结束之日起十五日内将有关信息资料报送相关地下管线行业主管部门和城建档案管理主管部门。
期限余量 · 「自抢修结束之日起十五日内」
-/
def left_ff8081818c24df58018c4752458e7000 := remaining .day 15
theorem rule_ff8081818c24df58018c4752458e7000 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018c4752458e7000 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818c24df58018c4752458e7000 .day 14, left_ff8081818c24df58018c4752458e7000 .day 15, left_ff8081818c24df58018c4752458e7000 .day 16, left_ff8081818c24df58018c4752458e7000 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文
第三十六条　违反本条例第二十九条规定行为之一的，由城市绿化行政主管部门责令停止侵害，可以并处二百元以上二千元以下罚款；造成损失的，应当依法承担赔偿责任。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff80808177e75f880178436c34445fd6 := inBand 20000 200000
theorem rule_ff80808177e75f880178436c34445fd6 (fen : Nat) :
    fine_ff80808177e75f880178436c34445fd6 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff80808177e75f880178436c34445fd6 19999, fine_ff80808177e75f880178436c34445fd6 20000, fine_ff80808177e75f880178436c34445fd6 200000, fine_ff80808177e75f880178436c34445fd6 200001) =
    (false, true, true, false) := by decide

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文
第十二条　大型户外广告设置许可有效期最长不超过五年。许可期限届满需要继续设置的，设置人应当于期限届满三十日前向原许可的城市管理主管部门申请办理延续手续。
大型户外广告设置许可期限届满或者申请延续未获批准或者被撤销、注销的，设置人应当自许可期限届满或者被撤销、注销之日起十日内将大型户外广告拆除、清理。
举办活动时设置的临时大型户外广告的许可期限与活动期限相适应，最长不超过一年，设置人应当自许可期限届满之日起三日内将临时大型户外广告拆除、清理。
期限余量 · 「自许可期限届满之日起三日内」
-/
def left_ff808181927f0e7b0195b7c9deab7437 := remaining .day 3
theorem rule_ff808181927f0e7b0195b7c9deab7437 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0195b7c9deab7437 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181927f0e7b0195b7c9deab7437 .day 2, left_ff808181927f0e7b0195b7c9deab7437 .day 3, left_ff808181927f0e7b0195b7c9deab7437 .day 4, left_ff808181927f0e7b0195b7c9deab7437 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文
第五十三条　市人民代表大会及其常务委员会通过的法规，应当自通过之日起三十日内，由常务委员会报请自治区人民代表大会常务委员会批准。
报请批准法规的书面报告、法规文本及其说明、有关资料的准备和报送工作，由常务委员会法制工作机构负责。
期限余量 · 「自通过之日起三十日内」
-/
def left_ff8081819ff54a6401a0225f447869ba := remaining .day 30
theorem rule_ff8081819ff54a6401a0225f447869ba (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a0225f447869ba .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54a6401a0225f447869ba .day 29, left_ff8081819ff54a6401a0225f447869ba .day 30, left_ff8081819ff54a6401a0225f447869ba .day 31, left_ff8081819ff54a6401a0225f447869ba .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文
第十三条　防控查处机关对违法建设进行立案调查后，需要自然资源部门对建设行为是否办理规划许可、违法建设是否可以采取改正措施消除对规划实施的影响及自然资源部门依职权认定的其他专业性问题出具确认意见的，自然资源部门应当自收到协助函件之日起七个工作日内出具明确的认定意见；情况复杂不能按时提供的，应当以书面形式说明理由并明确答复期限。
期限余量 · 「自然资源部门应当自收到协助函件之日起七个工作日内」
-/
def left_ff80818187c29b140187f09ab1870bc6 := remaining .workday 7
theorem rule_ff80818187c29b140187f09ab1870bc6 (used : Nat) :
    (∃ r : Int, left_ff80818187c29b140187f09ab1870bc6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80818187c29b140187f09ab1870bc6 .workday 6, left_ff80818187c29b140187f09ab1870bc6 .workday 7, left_ff80818187c29b140187f09ab1870bc6 .workday 8, left_ff80818187c29b140187f09ab1870bc6 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文
第二十七条　违反本条例第十五条第一款规定，在禁止销售烟花爆竹的区域或者地点销售烟花爆竹的，由市、县（区）人民政府应急部门责令停止销售，处二万元以上十万元以下罚款，并没收违法所得。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081818c24da9e018ccd1cd15d0362 := inBand 2000000 10000000
theorem rule_ff8081818c24da9e018ccd1cd15d0362 (fen : Nat) :
    fine_ff8081818c24da9e018ccd1cd15d0362 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818c24da9e018ccd1cd15d0362 1999999, fine_ff8081818c24da9e018ccd1cd15d0362 2000000, fine_ff8081818c24da9e018ccd1cd15d0362 10000000, fine_ff8081818c24da9e018ccd1cd15d0362 10000001) =
    (false, true, true, false) := by decide

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文
第四十一条　违反本条例第二十四条规定，擅自驾驶车辆进入核心保护区的，由古镇管理机构责令改正，可以处五十元以上五百元以下罚款。对不听引导、劝说的，由当地公安机关依法进行处置。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_2c90e5bb6200722a01638a6402e24ac5 := inBand 5000 50000
theorem rule_2c90e5bb6200722a01638a6402e24ac5 (fen : Nat) :
    fine_2c90e5bb6200722a01638a6402e24ac5 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_2c90e5bb6200722a01638a6402e24ac5 4999, fine_2c90e5bb6200722a01638a6402e24ac5 5000, fine_2c90e5bb6200722a01638a6402e24ac5 50000, fine_2c90e5bb6200722a01638a6402e24ac5 50001) =
    (false, true, true, false) := by decide

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文
第十八条　违反本规定第九条第一款第一项规定，在一级保护区内组织进行捕捞活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款。个人在一级保护区内捕捞的，由生态环境主管部门责令停止违法行为，可以处五百元以下罚款。
违反本规定第九条第一款第三项规定，在二级保护区、准保护区内使用灯光诱捕、拖网等捕捞方法破坏渔业资源的，由渔业行政主管部门没收渔获物和违法所得，并处二千元以上一万元以下罚款；情节严重的，没收渔具，吊销捕捞许可证；情节特别严重的，可以没收渔船。
违反本规定第九条第一款第四项规定，在水库消落区驶入车辆、烧烤、野炊、露营的，由龟石水库管理机构责令停止违法行为；拒不改正的，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181971b89730197bfed45be7b9f := inBand 10000 50000
theorem rule_ff808181971b89730197bfed45be7b9f (fen : Nat) :
    fine_ff808181971b89730197bfed45be7b9f fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181971b89730197bfed45be7b9f 9999, fine_ff808181971b89730197bfed45be7b9f 10000, fine_ff808181971b89730197bfed45be7b9f 50000, fine_ff808181971b89730197bfed45be7b9f 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
