import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文
第三十七条　市人民代表大会及其常务委员会表决通过的地方性法规，应当自通过之日起十五日内由常务委员会书面报请省人民代表大会常务委员会批准，未经批准，不得施行。
期限余量 · 「自通过之日起十五日内」
-/
def left_ff808181971b89730197e3c5a0b37929 := remaining .day 15
theorem rule_ff808181971b89730197e3c5a0b37929 (used : Nat) :
    (∃ r : Int, left_ff808181971b89730197e3c5a0b37929 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181971b89730197e3c5a0b37929 .day 14, left_ff808181971b89730197e3c5a0b37929 .day 15, left_ff808181971b89730197e3c5a0b37929 .day 16, left_ff808181971b89730197e3c5a0b37929 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文
第二十条　农村村民住房建设完工后，应当向乡镇人民政府申请规划核实，乡镇人民政府应当自收到核实申请之日起五个工作日内，组织相关人员到现场进行检查核实。核实合格的，出具规划核实证明。
期限余量 · 「自收到核实申请之日起五个工作日内」
-/
def left_ff8081817d283474017d30fbbda2174d := remaining .workday 5
theorem rule_ff8081817d283474017d30fbbda2174d (used : Nat) :
    (∃ r : Int, left_ff8081817d283474017d30fbbda2174d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817d283474017d30fbbda2174d .workday 4, left_ff8081817d283474017d30fbbda2174d .workday 5, left_ff8081817d283474017d30fbbda2174d .workday 6, left_ff8081817d283474017d30fbbda2174d .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文
第三十七条　在实施城市综合管理区域内违反本条例第十五条、第十六条、第十七条之规定，未落实扬尘污染防治要求的，由城市管理和综合执法主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
在实施城市综合管理区域外违反本条例第十五条、第十六条、第十七条之规定，未落实扬尘污染防治要求的，由住房和城乡建设主管部门按照前款规定给予处罚。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff808081752b7d4301766a1002957c5d := inBand 1000000 10000000
theorem rule_ff808081752b7d4301766a1002957c5d (fen : Nat) :
    fine_ff808081752b7d4301766a1002957c5d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808081752b7d4301766a1002957c5d 999999, fine_ff808081752b7d4301766a1002957c5d 1000000, fine_ff808081752b7d4301766a1002957c5d 10000000, fine_ff808081752b7d4301766a1002957c5d 10000001) =
    (false, true, true, false) := by decide

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文
第二十六条　违反本条例第十条第九项之规定，在室内公共场所和公共交通工具内等禁止吸烟的场所吸烟的，由卫生健康主管部门或者市、县（市、区）人民政府确定的行政执法主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081817a388fca017a5afb1e521d1a := inBand 5000 20000
theorem rule_ff8081817a388fca017a5afb1e521d1a (fen : Nat) :
    fine_ff8081817a388fca017a5afb1e521d1a fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081817a388fca017a5afb1e521d1a 4999, fine_ff8081817a388fca017a5afb1e521d1a 5000, fine_ff8081817a388fca017a5afb1e521d1a 20000, fine_ff8081817a388fca017a5afb1e521d1a 20001) =
    (false, true, true, false) := by decide

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文
第十五条　机动车驾驶人停放车辆应当遵守下列规定：
（一）遵守停车设施管理规定，按照标志、标线有序停放，不得跨车位停车；
（二）在免费的公共停车场内或者免费的道路临时停车泊位，持续停放时间不得超过七十二小时；
（三）非残疾人驾驶的机动车不得占用残疾人专用停车泊位，非充电状态下不得占用充电停车泊位；
（四）不得在盲道、消防车通道、住宅小区出入通道和其他未设置停车泊位的城市道路上停放机动车；
（五）法律、法规关于机动车停放的其他规定。
违反前款第二项规定，由公安机关交通管理部门和城市管理部门按照职责分工责令改正；拒不改正的，处五十元以上二百元以下罚款，并可以将机动车拖移至指定的地点停放。拖车不得向当事人收取费用，并应当及时告知当事人停放地点。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808181927f0e7b01951d8a14d16603 := inBand 5000 20000
theorem rule_ff808181927f0e7b01951d8a14d16603 (fen : Nat) :
    fine_ff808181927f0e7b01951d8a14d16603 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181927f0e7b01951d8a14d16603 4999, fine_ff808181927f0e7b01951d8a14d16603 5000, fine_ff808181927f0e7b01951d8a14d16603 20000, fine_ff808181927f0e7b01951d8a14d16603 20001) =
    (false, true, true, false) := by decide

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文
第二十八条　违反本条例第二十四条第一款规定，个人和未取得特许经营权的单位从事餐厨垃圾收集、运输和处置的，由城市管理和综合执法主管部门或者乡镇人民政府、街道办事处责令改正，有违法所得的，没收违法所得；拒不改正的，对单位处十万元以上五十万元以下罚款，对个人处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181842c261c018456174fa67dd5 := inBand 10000 50000
theorem rule_ff808181842c261c018456174fa67dd5 (fen : Nat) :
    fine_ff808181842c261c018456174fa67dd5 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181842c261c018456174fa67dd5 9999, fine_ff808181842c261c018456174fa67dd5 10000, fine_ff808181842c261c018456174fa67dd5 50000, fine_ff808181842c261c018456174fa67dd5 50001) =
    (false, true, true, false) := by decide

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文
第三十八条　违反本条例第二十一条规定，未建立畜禽养殖污染物处理台账或者未保存记载事项的原始记录的，由生态环境主管部门责令限期改正；逾期不改正的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff80808172b5f6e30172bfff862105d5 := inBand 200000 1000000
theorem rule_ff80808172b5f6e30172bfff862105d5 (fen : Nat) :
    fine_ff80808172b5f6e30172bfff862105d5 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80808172b5f6e30172bfff862105d5 199999, fine_ff80808172b5f6e30172bfff862105d5 200000, fine_ff80808172b5f6e30172bfff862105d5 1000000, fine_ff80808172b5f6e30172bfff862105d5 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
