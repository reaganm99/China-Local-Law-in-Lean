import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文
第五十条　常务委员会通过的法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准。
期限余量 · 「自通过之日起十五日内」
-/
def left_ff8081819ff54a6401a08aaf63183d4c := remaining .day 15
theorem rule_ff8081819ff54a6401a08aaf63183d4c (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a08aaf63183d4c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54a6401a08aaf63183d4c .day 14, left_ff8081819ff54a6401a08aaf63183d4c .day 15, left_ff8081819ff54a6401a08aaf63183d4c .day 16, left_ff8081819ff54a6401a08aaf63183d4c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文
第二十六条　城市管理执法部门应当会同相关部门，加强巡查，及时将流浪犬、狂犬送犬类留检场所。任何组织和个人发现流浪犬、狂犬，可以将其送交犬类留检场所或者报告城市管理执法部门进行处置。对公众报告正在攻击、伤害他人的疑似狂犬，城市管理执法、公安等相关部门应当及时到现场处置。
能够查明养犬人身份信息的流浪犬，犬类留检场所应当及时通知养犬人认领。养犬人应当自收到通知之日起三个工作日内认领，并承担犬只在犬类留检场所发生的饲养、医疗等费用。养犬人逾期不认领的，按照无主犬只处理。
期限余量 · 「自收到通知之日起三个工作日内」
-/
def left_ff80818181cdd7a70181d7f794ca424c := remaining .workday 3
theorem rule_ff80818181cdd7a70181d7f794ca424c (used : Nat) :
    (∃ r : Int, left_ff80818181cdd7a70181d7f794ca424c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80818181cdd7a70181d7f794ca424c .workday 2, left_ff80818181cdd7a70181d7f794ca424c .workday 3, left_ff80818181cdd7a70181d7f794ca424c .workday 4, left_ff80818181cdd7a70181d7f794ca424c .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文
第三十七条　违反本条例第二十六条第一款规定，建筑垃圾利用和处置单位无正当理由拒绝接收建筑垃圾的，由城市管理主管部门责令限期改正；逾期不改正的，处1万元以上3万元以下罚款。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_ff8081819ff54a6401a08df4bb1447da := inBand 1000000 3000000
theorem rule_ff8081819ff54a6401a08df4bb1447da (fen : Nat) :
    fine_ff8081819ff54a6401a08df4bb1447da fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08df4bb1447da 999999, fine_ff8081819ff54a6401a08df4bb1447da 1000000, fine_ff8081819ff54a6401a08df4bb1447da 3000000, fine_ff8081819ff54a6401a08df4bb1447da 3000001) =
    (false, true, true, false) := by decide

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文
第三十条　设置人搬迁、变更、歇业、解散或者被注销的，应当自搬迁、变更、歇业、解散或者被注销之日起七日内自行拆除原设置招牌，并将载体恢复原状。
期限余量 · 「自搬迁、变更、歇业、解散或者被注销之日起七日内」
-/
def left_4028abcc612777930161281773dc5800 := remaining .day 7
theorem rule_4028abcc612777930161281773dc5800 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281773dc5800 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161281773dc5800 .day 6, left_4028abcc612777930161281773dc5800 .day 7, left_4028abcc612777930161281773dc5800 .day 8, left_4028abcc612777930161281773dc5800 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文
第二十八条　违反本条例第十六条第一款第二项规定，堆放的物料未密闭的，或者未设置高于堆放物高度的硬质密闭围挡并进行覆盖的，由生态环境等主管部门按照职责责令改正，处1万元以上10万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff8081819ff54a6401a08df5053c47e5 := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a08df5053c47e5 (fen : Nat) :
    fine_ff8081819ff54a6401a08df5053c47e5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08df5053c47e5 999999, fine_ff8081819ff54a6401a08df5053c47e5 1000000, fine_ff8081819ff54a6401a08df5053c47e5 10000000, fine_ff8081819ff54a6401a08df5053c47e5 10000001) =
    (false, true, true, false) := by decide

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文
第三十三条　违反本条例第九条第(四)项规定，从建筑物、构筑物内向外抛掷物品的，由城市管理主管部门责令改正，处50元以上500元以下罚款。
罚款区间 · 「50元以上500元以下罚款」
-/
def fine_4028abcc6127779301612830253f73ac := inBand 5000 50000
theorem rule_4028abcc6127779301612830253f73ac (fen : Nat) :
    fine_4028abcc6127779301612830253f73ac fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_4028abcc6127779301612830253f73ac 4999, fine_4028abcc6127779301612830253f73ac 5000, fine_4028abcc6127779301612830253f73ac 50000, fine_4028abcc6127779301612830253f73ac 50001) =
    (false, true, true, false) := by decide

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文
第四十八条　违反本条例第十条第二款规定，损坏或者擅自移动湖泊界碑、界桩、公示牌以及其他与湖泊保护相关的设施的，由水行政主管部门责令限期恢复原状，赔偿损失，并处3000元以上1万元以下罚款。
罚款区间 · 「3000元以上1万元以下罚款」
-/
def fine_ff8081819ff54ab801a08df46c325fd5 := inBand 300000 1000000
theorem rule_ff8081819ff54ab801a08df46c325fd5 (fen : Nat) :
    fine_ff8081819ff54ab801a08df46c325fd5 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08df46c325fd5 299999, fine_ff8081819ff54ab801a08df46c325fd5 300000, fine_ff8081819ff54ab801a08df46c325fd5 1000000, fine_ff8081819ff54ab801a08df46c325fd5 1000001) =
    (false, true, true, false) := by decide

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文
第三十七条　违反本条例第十八条第四项规定，在长港河管理范围内违法建设畜禽养殖场的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处3万元以上10万元以下罚款，并报同级人民政府责令拆除或者关闭。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def fine_ff8081819ff54ab801a08df582a45fed := inBand 3000000 10000000
theorem rule_ff8081819ff54ab801a08df582a45fed (fen : Nat) :
    fine_ff8081819ff54ab801a08df582a45fed fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08df582a45fed 2999999, fine_ff8081819ff54ab801a08df582a45fed 3000000, fine_ff8081819ff54ab801a08df582a45fed 10000000, fine_ff8081819ff54ab801a08df582a45fed 10000001) =
    (false, true, true, false) := by decide

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文
第二十四条　违反本条例第十三条规定，在居民住宅楼内、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层等场所新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由城市管理主管部门责令改正；拒不改正的，责令关闭，并处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff8081819ff541ea01a08df547be6ae0 := inBand 1000000 10000000
theorem rule_ff8081819ff541ea01a08df547be6ae0 (fen : Nat) :
    fine_ff8081819ff541ea01a08df547be6ae0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08df547be6ae0 999999, fine_ff8081819ff541ea01a08df547be6ae0 1000000, fine_ff8081819ff541ea01a08df547be6ae0 10000000, fine_ff8081819ff541ea01a08df547be6ae0 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
