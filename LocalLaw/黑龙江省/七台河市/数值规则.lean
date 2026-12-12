import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文
第七十四条　市人民代表大会及其常务委员会制定、修改、废止、解释的地方性法规，应当在批准后七个工作日内报省人民代表大会常务委员会备案。
常务委员会应当按要求提交备案所需材料，并同时报送相关电子文本。
期限余量 · 「七个工作日内」
-/
def left_ff808181927f09310193667ab1a2461d := remaining .workday 7
theorem rule_ff808181927f09310193667ab1a2461d (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193667ab1a2461d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181927f09310193667ab1a2461d .workday 6, left_ff808181927f09310193667ab1a2461d .workday 7, left_ff808181927f09310193667ab1a2461d .workday 8, left_ff808181927f09310193667ab1a2461d .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文
第三十三条　倭肯河沿岸餐饮经营者将餐厨废弃物排入河流的，由生态环境主管部门对单位处十万元以上一百万元以下罚款；对个人处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff808181a0bc9b0a01a143c14f0d6413 := inBand 10000 100000
theorem rule_ff808181a0bc9b0a01a143c14f0d6413 (fen : Nat) :
    fine_ff808181a0bc9b0a01a143c14f0d6413 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a143c14f0d6413 9999, fine_ff808181a0bc9b0a01a143c14f0d6413 10000, fine_ff808181a0bc9b0a01a143c14f0d6413 100000, fine_ff808181a0bc9b0a01a143c14f0d6413 100001) =
    (false, true, true, false) := by decide

/- 《七台河市医疗废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2e8206435
原文
第十二条　医疗卫生机构、医疗废物集中处置单位违反本规定，有下列情形之一的，由县级以上人民政府卫生健康主管部门或者生态环境主管部门按照各自的职责责令限期改正，给予警告；逾期不改正的，处2000元以上5000元以下罚款：
（一）对使用后的医疗废物周转箱或者运输车辆未在指定地点及时进行消毒和清洁的；
（二）未及时收集、贮存、移交医疗废物的。
罚款区间 · 「2000元以上5000元以下罚款」
-/
def fine_ff808181a0bc9b0a01a143c2e8206435 := inBand 200000 500000
theorem rule_ff808181a0bc9b0a01a143c2e8206435 (fen : Nat) :
    fine_ff808181a0bc9b0a01a143c2e8206435 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a143c2e8206435 199999, fine_ff808181a0bc9b0a01a143c2e8206435 200000, fine_ff808181a0bc9b0a01a143c2e8206435 500000, fine_ff808181a0bc9b0a01a143c2e8206435 500001) =
    (false, true, true, false) := by decide

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文
第三十五条　违反本条例第十四条第一款规定的，由市国土行政主管部门责令限期改正，恢复原状，并按占用土地面积处每平方米二元以上、十元以下的罚款。
罚款区间 · 「二元以上、十元以下的罚款」
-/
def fine_2c90e5b96214c5010164ac50a6846d0b := inBand 200 1000
theorem rule_2c90e5b96214c5010164ac50a6846d0b (fen : Nat) :
    fine_2c90e5b96214c5010164ac50a6846d0b fen = true ↔ 200 ≤ fen ∧ fen - 200 ≤ 800 :=
  offset_iff 200 1000 fen (by decide)
example : (fine_2c90e5b96214c5010164ac50a6846d0b 199, fine_2c90e5b96214c5010164ac50a6846d0b 200, fine_2c90e5b96214c5010164ac50a6846d0b 1000, fine_2c90e5b96214c5010164ac50a6846d0b 1001) =
    (false, true, true, false) := by decide

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文
第三十三条　违反本条例第二十三条规定，城市绿化管理责任人未尽到养护管理责任致使绿化设施损毁或者树木花草死亡的，由城市绿化行政主管部门责令限期改正；逾期不改正的，处以二百元以上一千元以下罚款；造成损失的，应当负赔偿责任。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff80818188c8b06b01894cbbf3432742 := inBand 20000 100000
theorem rule_ff80818188c8b06b01894cbbf3432742 (fen : Nat) :
    fine_ff80818188c8b06b01894cbbf3432742 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80818188c8b06b01894cbbf3432742 19999, fine_ff80818188c8b06b01894cbbf3432742 20000, fine_ff80818188c8b06b01894cbbf3432742 100000, fine_ff80818188c8b06b01894cbbf3432742 100001) =
    (false, true, true, false) := by decide

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文
第二十八条　违反本条例第十六条规定，装饰装修垃圾管理责任人未依法履行职责的，由城市管理主管部门责令改正；拒不改正的，处二百元以上两千元以下罚款。
罚款区间 · 「二百元以上两千元以下罚款」
-/
def fine_ff80818198a7eafa0198dfee617204f2 := inBand 20000 200000
theorem rule_ff80818198a7eafa0198dfee617204f2 (fen : Nat) :
    fine_ff80818198a7eafa0198dfee617204f2 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff80818198a7eafa0198dfee617204f2 19999, fine_ff80818198a7eafa0198dfee617204f2 20000, fine_ff80818198a7eafa0198dfee617204f2 200000, fine_ff80818198a7eafa0198dfee617204f2 200001) =
    (false, true, true, false) := by decide

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文
第十四条　在禁止区域内抛撒祭祀用品的，由城市管理主管部门责令改正，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff808181a0bc9b0a01a143c2235f6425 := inBand 10000 100000
theorem rule_ff808181a0bc9b0a01a143c2235f6425 (fen : Nat) :
    fine_ff808181a0bc9b0a01a143c2235f6425 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808181a0bc9b0a01a143c2235f6425 9999, fine_ff808181a0bc9b0a01a143c2235f6425 10000, fine_ff808181a0bc9b0a01a143c2235f6425 100000, fine_ff808181a0bc9b0a01a143c2235f6425 100001) =
    (false, true, true, false) := by decide

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文
第二十八条　违反本条例第二十三条有关规定，实施相关禁止性行为的，按照下列规定予以处罚：
（一）擅自在车行道停车泊位设置地桩、地锁或其他障碍物的，由公安机关交通管理部门责令停止违法行为、恢复原状；拒不改正的，处二百元罚款；
（二）擅自在人行道停车泊位和其他公共区域以及未取得专属使用权的停车泊位设置地桩、地锁或其他障碍物的，由城市管理主管部门责令停止违法行为、恢复原状；拒不改正的，处二百元罚款；
（三）在公共停车设施、道路停车泊位堆放物品、摆摊设点的，由城市管理主管部门责令限期改正；逾期未改正的，处二百元罚款；
（四）在公共停车设施、道路停车泊位从事经营性清洗、维修车辆的，由城市管理主管部门责令改正，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081818364da140183d3ffcc155ca1 := inBand 50000 200000
theorem rule_ff8081818364da140183d3ffcc155ca1 (fen : Nat) :
    fine_ff8081818364da140183d3ffcc155ca1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081818364da140183d3ffcc155ca1 49999, fine_ff8081818364da140183d3ffcc155ca1 50000, fine_ff8081818364da140183d3ffcc155ca1 200000, fine_ff8081818364da140183d3ffcc155ca1 200001) =
    (false, true, true, false) := by decide

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文
第二十八条　违反本条例规定，存放煤矸石未采取防燃措施的，由县级以上人民政府生态环境等主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a143c05f4d6c75 := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a143c05f4d6c75 (fen : Nat) :
    fine_ff8081819ff54ab801a143c05f4d6c75 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a143c05f4d6c75 999999, fine_ff8081819ff54ab801a143c05f4d6c75 1000000, fine_ff8081819ff54ab801a143c05f4d6c75 10000000, fine_ff8081819ff54ab801a143c05f4d6c75 10000001) =
    (false, true, true, false) := by decide

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文
第三十四条　违反本条例第二十九条第六项规定，随处张贴、喷涂广告或者乱刻乱画的，由环境卫生主管部门或者乡（镇）人民政府责令清除，拒不改正的，处以每处二百元以上五百元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def fine_ff8081818bd2739d018bf0aab88b736b := inBand 20000 50000
theorem rule_ff8081818bd2739d018bf0aab88b736b (fen : Nat) :
    fine_ff8081818bd2739d018bf0aab88b736b fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081818bd2739d018bf0aab88b736b 19999, fine_ff8081818bd2739d018bf0aab88b736b 20000, fine_ff8081818bd2739d018bf0aab88b736b 50000, fine_ff8081818bd2739d018bf0aab88b736b 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
