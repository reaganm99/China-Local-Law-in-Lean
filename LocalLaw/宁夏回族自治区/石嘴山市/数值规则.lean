import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文
第三十六条　违反本条例规定，未经设立登记从事停车服务经营活动的，由县（区）人民政府市场监督管理部门责令改正，没收违法所得；拒不改正的，处一万元以上十万元以下罚款；情节严重的，依法责令关闭停业，并处十万元以上五十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819aedd494019b30d47cc763fd := inBand 1000000 10000000
theorem rule_ff8081819aedd494019b30d47cc763fd (fen : Nat) :
    fine_ff8081819aedd494019b30d47cc763fd fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819aedd494019b30d47cc763fd 999999, fine_ff8081819aedd494019b30d47cc763fd 1000000, fine_ff8081819aedd494019b30d47cc763fd 10000000, fine_ff8081819aedd494019b30d47cc763fd 10000001) =
    (false, true, true, false) := by decide

/- 《石嘴山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a28a1b573be
原文
第三十条　违反本条例规定，有下列行为之一的，由城市管理部门责令改正；拒不改正的，处一千元以上五千元以下罚款，并没收犬只。
1.  住宅区内从事犬只经营活动的；
（二）占用道路、桥梁、人行天桥等公共场所从事犬只经营活动的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808081736ba74201742a28a1b573be := inBand 100000 500000
theorem rule_ff808081736ba74201742a28a1b573be (fen : Nat) :
    fine_ff808081736ba74201742a28a1b573be fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808081736ba74201742a28a1b573be 99999, fine_ff808081736ba74201742a28a1b573be 100000, fine_ff808081736ba74201742a28a1b573be 500000, fine_ff808081736ba74201742a28a1b573be 500001) =
    (false, true, true, false) := by decide

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文
第二十八条　违反本条例第二十条规定，擅自设置影响城市公园设施和景观的广告宣传等牌匾或者横幅的，由城市公园行政主管部门责令限期拆除，逾期未拆除的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181844232f70184a92ae7753e08 := inBand 50000 200000
theorem rule_ff808181844232f70184a92ae7753e08 (fen : Nat) :
    fine_ff808181844232f70184a92ae7753e08 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181844232f70184a92ae7753e08 49999, fine_ff808181844232f70184a92ae7753e08 50000, fine_ff808181844232f70184a92ae7753e08 200000, fine_ff808181844232f70184a92ae7753e08 200001) =
    (false, true, true, false) := by decide

/- 《石嘴山市城市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016652e4379402de
原文
第二十二条　餐厨垃圾产生单位和个体经营者违反本条例规定，有下列行为之一的，由县（区）城市管理主管部门责令限期改正，并视其情节按以下规定予以处罚；造成损失的，依法承担赔偿责任：
未建立台账，或者未如实登记餐厨垃圾产生种类、数量、流向的，处五百元以上二千元以下罚款；
未将餐厨垃圾单独收集或者密闭存放的，处五百元以上三千元以下罚款；
（三）将餐厨垃圾排入雨水管道、污水管道、河道、沟渠、公共厕所等地方的，处五百元以上二千元以下罚款；
（四）将餐厨垃圾交由无餐厨垃圾收运和处置特许经营许可证的单位或者个人收集和处置的，处一千元以上五千元以下罚款；
（五）将餐厨垃圾随意倾倒、抛撒、丢弃的，处五千元以上五万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_2c90e5bb65c68cfd016652e4379402de := inBand 100000 500000
theorem rule_2c90e5bb65c68cfd016652e4379402de (fen : Nat) :
    fine_2c90e5bb65c68cfd016652e4379402de fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_2c90e5bb65c68cfd016652e4379402de 99999, fine_2c90e5bb65c68cfd016652e4379402de 100000, fine_2c90e5bb65c68cfd016652e4379402de 500000, fine_2c90e5bb65c68cfd016652e4379402de 500001) =
    (false, true, true, false) := by decide

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文
第二十七条　违反本条例规定，擅自向社会发布重污染天气预报预警信息，构成违反治安管理行为的，由公安机关依法予以处罚。
拒不采取重污染天气应急响应措施的工业企业，由生态环境主管部门或者其他负有相关监督管理职责部门处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a037f8425e2687 := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a037f8425e2687 (fen : Nat) :
    fine_ff8081819ff54ab801a037f8425e2687 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a037f8425e2687 999999, fine_ff8081819ff54ab801a037f8425e2687 1000000, fine_ff8081819ff54ab801a037f8425e2687 10000000, fine_ff8081819ff54ab801a037f8425e2687 10000001) =
    (false, true, true, false) := by decide

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文
第三十条　违反本条例规定，工业固体废物处置单位接收、处置超出处置范围或者不符合处置要求固体废物的，由生态环境主管部门责令改正，没收违法所得，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a037f9f88326a1 := inBand 2000000 10000000
theorem rule_ff8081819ff54ab801a037f9f88326a1 (fen : Nat) :
    fine_ff8081819ff54ab801a037f9f88326a1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a037f9f88326a1 1999999, fine_ff8081819ff54ab801a037f9f88326a1 2000000, fine_ff8081819ff54ab801a037f9f88326a1 10000000, fine_ff8081819ff54ab801a037f9f88326a1 10000001) =
    (false, true, true, false) := by decide

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文
第三十二条　违反本条例第二十一条第三项、第四项规定的，由所在地人民政府工业和信息化主管部门责令改正，造成严重后果的，处一万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081818b288414018b41ef79cc7e13 := inBand 1000000 10000000
theorem rule_ff8081818b288414018b41ef79cc7e13 (fen : Nat) :
    fine_ff8081818b288414018b41ef79cc7e13 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818b288414018b41ef79cc7e13 999999, fine_ff8081818b288414018b41ef79cc7e13 1000000, fine_ff8081818b288414018b41ef79cc7e13 10000000, fine_ff8081818b288414018b41ef79cc7e13 10000001) =
    (false, true, true, false) := by decide

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文
第四十八条　违反本条例第二十条第二款规定的，由市容和环境卫生管理部门责令违法行为人限期改正，给予警告；逾期拒不改正的，处以一百元至一千元的罚款；情节严重的，处以五百元至二千元的罚款。违反第三款规定的，由市容和环境卫生管理部门责令限期改正，给予警告；逾期拒不改正的，处二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff8081819ff541ea01a037f98abf3059 := inBand 2000 5000
theorem rule_ff8081819ff541ea01a037f98abf3059 (fen : Nat) :
    fine_ff8081819ff541ea01a037f98abf3059 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff8081819ff541ea01a037f98abf3059 1999, fine_ff8081819ff541ea01a037f98abf3059 2000, fine_ff8081819ff541ea01a037f98abf3059 5000, fine_ff8081819ff541ea01a037f98abf3059 5001) =
    (false, true, true, false) := by decide

/- 《石嘴山市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940725430e25f3
原文
第十七条　违反本条例规定，有下列行为之一的，由县（区）人民政府自然资源主管部门予以处罚：
（一）擅自设置、移动、损毁湿地保护标志的，责令限期改正；逾期未改正的，处以五百元以上五千元以下罚款；
（二）擅自移动、改变或者侵占、损毁湿地监测设施和设备的，责令停止违法行为，限期恢复原状；逾期未恢复的，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808181927f093101940725430e25f3 := inBand 500000 2000000
theorem rule_ff808181927f093101940725430e25f3 (fen : Nat) :
    fine_ff808181927f093101940725430e25f3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181927f093101940725430e25f3 499999, fine_ff808181927f093101940725430e25f3 500000, fine_ff808181927f093101940725430e25f3 2000000, fine_ff808181927f093101940725430e25f3 2000001) =
    (false, true, true, false) := by decide

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文
第二十五条　筹备组应当自成立之日起十五日内组织召开首次筹备工作会议，六十日内组织召开首次业主大会会议。
业主委员会成立后，筹备组自行解散。
期限余量 · 「自成立之日起十五日内」
-/
def left_ff8081817c635ffe017c6e90508f4827 := remaining .day 15
theorem rule_ff8081817c635ffe017c6e90508f4827 (used : Nat) :
    (∃ r : Int, left_ff8081817c635ffe017c6e90508f4827 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817c635ffe017c6e90508f4827 .day 14, left_ff8081817c635ffe017c6e90508f4827 .day 15, left_ff8081817c635ffe017c6e90508f4827 .day 16, left_ff8081817c635ffe017c6e90508f4827 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文
第三十一条　违反本条例第九条第二款规定的，由市人民政府生态环境主管部门责令限期改正；逾期不改正的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff8081819ff54ab801a037f8f138268e := inBand 50000 500000
theorem rule_ff8081819ff54ab801a037f8f138268e (fen : Nat) :
    fine_ff8081819ff54ab801a037f8f138268e fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a037f8f138268e 49999, fine_ff8081819ff54ab801a037f8f138268e 50000, fine_ff8081819ff54ab801a037f8f138268e 500000, fine_ff8081819ff54ab801a037f8f138268e 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
