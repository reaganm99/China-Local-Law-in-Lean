import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文
第九条　实行企业开办集成办理，涉及事项一网填报、合并申请、一次办理。除依法需要实质审查、前置许可外，开办企业手续齐全的应当在一个工作日内办结。实行市场主体住所（经营场所）登记申报承诺制，推进商事登记确认制和市场准营承诺即入制改革。
优化企业注销办理流程，精简企业注销申请材料，压缩办理时限，降低注销成本。
期限余量 · 「一个工作日内」
-/
def left_ff808181927f127601941b3327b877ce := remaining .workday 1
theorem rule_ff808181927f127601941b3327b877ce (used : Nat) :
    (∃ r : Int, left_ff808181927f127601941b3327b877ce .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff808181927f127601941b3327b877ce .workday 0, left_ff808181927f127601941b3327b877ce .workday 1, left_ff808181927f127601941b3327b877ce .workday 2, left_ff808181927f127601941b3327b877ce .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文
第二十一条　有下列情形之一的，由公安机关予以处罚：
（一）违反本条例第九条第一款规定，每户饲养犬只超过一只的，责令限期改正，给予警告；逾期未改正的，按照超养犬只数量处以每只五百元以上一千元以下罚款。
违反本条例第九条第二款规定，在限养区内饲养烈性犬的，予以没收。
（二）违反本条例第十一条第一款规定，在限养区内饲养犬只未办理养犬登记的，责令限期改正，给予警告；逾期未改正的，对个人处以五百元以上一千元以下罚款，对单位处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081817e5815dc017e7016ae657205 := inBand 100000 500000
theorem rule_ff8081817e5815dc017e7016ae657205 (fen : Nat) :
    fine_ff8081817e5815dc017e7016ae657205 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817e5815dc017e7016ae657205 99999, fine_ff8081817e5815dc017e7016ae657205 100000, fine_ff8081817e5815dc017e7016ae657205 500000, fine_ff8081817e5815dc017e7016ae657205 500001) =
    (false, true, true, false) := by decide

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文
第四十四条　违反本条例第二十一条第一款规定，在生产装置上进行新工艺的中试和工业化实验的，由应急管理部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819ff541ea01a08a50df795c02 := inBand 1000000 3000000
theorem rule_ff8081819ff541ea01a08a50df795c02 (fen : Nat) :
    fine_ff8081819ff541ea01a08a50df795c02 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08a50df795c02 999999, fine_ff8081819ff541ea01a08a50df795c02 1000000, fine_ff8081819ff541ea01a08a50df795c02 3000000, fine_ff8081819ff541ea01a08a50df795c02 3000001) =
    (false, true, true, false) := by decide

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文
第四十一条　被扣押的物品属于非法物品的，应当移送有关部门处理。
被扣押的物品易腐烂、变质的，有关行政主管部门应当及时通知当事人在二日内到指定地点接受处理；逾期不接受处理的，可以在登记后依法予以处置。
解除扣押后，有关行政主管部门应当及时通知当事人认领。无法通知当事人或者当事人逾期不认领的，有关行政主管部门应当及时发布认领公告，自公告发布之日起六十日内无人认领的，有关行政主管部门应当依法予以处置。
期限余量 · 「自公告发布之日起六十日内」
-/
def left_ff8081819ff54ab801a08a55d0ba4fc0 := remaining .day 60
theorem rule_ff8081819ff54ab801a08a55d0ba4fc0 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a08a55d0ba4fc0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819ff54ab801a08a55d0ba4fc0 .day 59, left_ff8081819ff54ab801a08a55d0ba4fc0 .day 60, left_ff8081819ff54ab801a08a55d0ba4fc0 .day 61, left_ff8081819ff54ab801a08a55d0ba4fc0 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文
第三十九条　违反本条例第二十八条规定的，由管理机构责令拆除或者清除相关标识标牌、设施、宣传品；拒不改正的处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff54a6401a08a56544038ce := inBand 5000 20000
theorem rule_ff8081819ff54a6401a08a56544038ce (fen : Nat) :
    fine_ff8081819ff54a6401a08a56544038ce fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54a6401a08a56544038ce 4999, fine_ff8081819ff54a6401a08a56544038ce 5000, fine_ff8081819ff54a6401a08a56544038ce 20000, fine_ff8081819ff54a6401a08a56544038ce 20001) =
    (false, true, true, false) := by decide

/- 《安庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df
原文
第十五条　违反本条例第九条规定的，由公安部门责令停止燃放，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808081752b7d4301761ce1e0d147df := inBand 10000 50000
theorem rule_ff808081752b7d4301761ce1e0d147df (fen : Nat) :
    fine_ff808081752b7d4301761ce1e0d147df fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808081752b7d4301761ce1e0d147df 9999, fine_ff808081752b7d4301761ce1e0d147df 10000, fine_ff808081752b7d4301761ce1e0d147df 50000, fine_ff808081752b7d4301761ce1e0d147df 50001) =
    (false, true, true, false) := by decide

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文
第三十七条　违反本条例第二十三条规定的，由风景区管理机构责令拆除或者清除相关标识标牌、设施、宣传品；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff54ab801a08a5696b44fe4 := inBand 5000 20000
theorem rule_ff8081819ff54ab801a08a5696b44fe4 (fen : Nat) :
    fine_ff8081819ff54ab801a08a5696b44fe4 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a08a5696b44fe4 4999, fine_ff8081819ff54ab801a08a5696b44fe4 5000, fine_ff8081819ff54ab801a08a5696b44fe4 20000, fine_ff8081819ff54ab801a08a5696b44fe4 20001) =
    (false, true, true, false) := by decide

/- 《安庆市菱湖风景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
原文
第二十七条　有下列行为之一的，由城市管理行政执法部门责令纠正违法行为，恢复原状，可以给予警告，并可以按照下列规定处罚：
（一）违反本条例第十二条第三项、第四项规定，在景物或者设施、设备上刻划、涂污、粘贴宣传品，或者攀折、刻划、钉拴树木，采摘花果的，处一百元以上二百元以下罚款；
（二）违反本条例第十二条第六项规定，在禁钓区垂钓的，没收渔获物，可以并处二百元罚款；在风景区水体洗涤、在风景区随地便溺的，处十元以上五十元以下的罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_ff8081819ff541ea01a08a56da7a5c95 := inBand 10000 20000
theorem rule_ff8081819ff541ea01a08a56da7a5c95 (fen : Nat) :
    fine_ff8081819ff541ea01a08a56da7a5c95 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff8081819ff541ea01a08a56da7a5c95 9999, fine_ff8081819ff541ea01a08a56da7a5c95 10000, fine_ff8081819ff541ea01a08a56da7a5c95 20000, fine_ff8081819ff541ea01a08a56da7a5c95 20001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
