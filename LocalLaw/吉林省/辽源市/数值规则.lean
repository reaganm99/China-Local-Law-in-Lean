import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《辽源市养犬条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f45a20e0d2772
原文
第四十一条　自本条例实施之日起四十日内，养犬人饲养的烈性犬只、大型犬只以及超过限定数量的犬只，由养犬人自行处理。
本条例实施前，养犬人已饲养的符合规定的犬只，自条例实施之日起四十日内，依照本条例规定办理养犬登记。
期限余量 · 「自本条例实施之日起四十日内」
-/
def left_ff8080816f3cbb3c016f45a20e0d2772 := remaining .day 40
theorem rule_ff8080816f3cbb3c016f45a20e0d2772 (used : Nat) :
    (∃ r : Int, left_ff8080816f3cbb3c016f45a20e0d2772 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (left_ff8080816f3cbb3c016f45a20e0d2772 .day 39, left_ff8080816f3cbb3c016f45a20e0d2772 .day 40, left_ff8080816f3cbb3c016f45a20e0d2772 .day 41, left_ff8080816f3cbb3c016f45a20e0d2772 .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文
第三十二条　违反本条例规定，随处便溺、随意倾倒生活污水的，由乡（镇）人民政府处二十元以上五十元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff8081819b697249019b6e30fd7a233f := inBand 2000 5000
theorem rule_ff8081819b697249019b6e30fd7a233f (fen : Nat) :
    fine_ff8081819b697249019b6e30fd7a233f fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff8081819b697249019b6e30fd7a233f 1999, fine_ff8081819b697249019b6e30fd7a233f 2000, fine_ff8081819b697249019b6e30fd7a233f 5000, fine_ff8081819b697249019b6e30fd7a233f 5001) =
    (false, true, true, false) := by decide

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文
第二十四条　申请从事供热经营的企业，应当向市城市供热主管部门提出申请。市城市供热主管部门应当自收到申请材料之日起七个工作日内审核完毕。对符合条件的，依法核发供热经营许可，不符合条件的，书面告知申请人并说明理由。
供热经营企业需要延续供热经营有效期的，应当在有效期届满三十日前向市城市供热主管部门提出申请，市城市供热主管部门应当在有效期届满前作出是否准予延续的决定。
期限余量 · 「自收到申请材料之日起七个工作日内」
-/
def left_ff808181842c261c01843c93eb2829dd := remaining .workday 7
theorem rule_ff808181842c261c01843c93eb2829dd (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01843c93eb2829dd .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181842c261c01843c93eb2829dd .workday 6, left_ff808181842c261c01843c93eb2829dd .workday 7, left_ff808181842c261c01843c93eb2829dd .workday 8, left_ff808181842c261c01843c93eb2829dd .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文
第二十四条　违反本条例规定，擅自在建筑外立面开门开窗的，由市城市市容行政主管部门责令限期改正；逾期不改正的，处以五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff80818189b5c3300189bf6907ce1d7f := inBand 50000 500000
theorem rule_ff80818189b5c3300189bf6907ce1d7f (fen : Nat) :
    fine_ff80818189b5c3300189bf6907ce1d7f fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff80818189b5c3300189bf6907ce1d7f 49999, fine_ff80818189b5c3300189bf6907ce1d7f 50000, fine_ff80818189b5c3300189bf6907ce1d7f 500000, fine_ff80818189b5c3300189bf6907ce1d7f 500001) =
    (false, true, true, false) := by decide

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文
第二十九条　违反本条例规定，从事生活垃圾分类经营性收集、运输、处理企业未经批准擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，由市、县（区）人民政府环境卫生主管部门责令改正，没收违法所得，并处十万元以上一百万元以下罚款。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff808181a1440bbc01a175fbc6db54e4 := inBand 10000000 100000000
theorem rule_ff808181a1440bbc01a175fbc6db54e4 (fen : Nat) :
    fine_ff808181a1440bbc01a175fbc6db54e4 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff808181a1440bbc01a175fbc6db54e4 9999999, fine_ff808181a1440bbc01a175fbc6db54e4 10000000, fine_ff808181a1440bbc01a175fbc6db54e4 100000000, fine_ff808181a1440bbc01a175fbc6db54e4 100000001) =
    (false, true, true, false) := by decide

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文
第三十七条　违反本条例第二十四条规定，未经批准占用城市绿地的，由城市绿化行政主管部门责令归还，恢复原状，并处以每平方米一百元以上三百元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「一百元以上三百元以下罚款」
-/
def fine_ff80818189b5beeb0189bf6f70171fc8 := inBand 10000 30000
theorem rule_ff80818189b5beeb0189bf6f70171fc8 (fen : Nat) :
    fine_ff80818189b5beeb0189bf6f70171fc8 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 20000 :=
  offset_iff 10000 30000 fen (by decide)
example : (fine_ff80818189b5beeb0189bf6f70171fc8 9999, fine_ff80818189b5beeb0189bf6f70171fc8 10000, fine_ff80818189b5beeb0189bf6f70171fc8 30000, fine_ff80818189b5beeb0189bf6f70171fc8 30001) =
    (false, true, true, false) := by decide

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文
第四十三条　违反本条例第二十一条第二款规定，耕种市、县人民政府依法征收和收回后禁止耕种的土地的，由市、县人民政府水行政部门责令停止违法行为，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff808181a1440bbc01a175fdac5b5518 := inBand 100000 500000
theorem rule_ff808181a1440bbc01a175fdac5b5518 (fen : Nat) :
    fine_ff808181a1440bbc01a175fdac5b5518 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181a1440bbc01a175fdac5b5518 99999, fine_ff808181a1440bbc01a175fdac5b5518 100000, fine_ff808181a1440bbc01a175fdac5b5518 500000, fine_ff808181a1440bbc01a175fdac5b5518 500001) =
    (false, true, true, false) := by decide

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文
第四十二条　违反本条例第二十二条第一款规定的，由县（区）人民政府农业主管部门处以每亩五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def fine_ff8081818364d9f6018418bae9f432fa := inBand 5000 10000
theorem rule_ff8081818364d9f6018418bae9f432fa (fen : Nat) :
    fine_ff8081818364d9f6018418bae9f432fa fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (fine_ff8081818364d9f6018418bae9f432fa 4999, fine_ff8081818364d9f6018418bae9f432fa 5000, fine_ff8081818364d9f6018418bae9f432fa 10000, fine_ff8081818364d9f6018418bae9f432fa 10001) =
    (false, true, true, false) := by decide

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文
第二十二条　违反本条例规定，在河道管理相邻区擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧建筑垃圾、生活垃圾等固体废物的，由生态环境主管部门、城镇排水主管部门、环境卫生主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人在河道管理相邻区擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾、建筑垃圾的，由环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff808181a1440bbc01a175fcd7ca5504 := inBand 10000 100000
theorem rule_ff808181a1440bbc01a175fcd7ca5504 (fen : Nat) :
    fine_ff808181a1440bbc01a175fcd7ca5504 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808181a1440bbc01a175fcd7ca5504 9999, fine_ff808181a1440bbc01a175fcd7ca5504 10000, fine_ff808181a1440bbc01a175fcd7ca5504 100000, fine_ff808181a1440bbc01a175fcd7ca5504 100001) =
    (false, true, true, false) := by decide

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文
第三十八条　违反本条例第三十条规定，保护责任人未按规定配备必要的灭火、避雷设施的，由市人民政府文化主管部门责令限期改正；逾期未改正的，处以一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_2c90e5bb6200722a01637201bae94692 := inBand 100000 300000
theorem rule_2c90e5bb6200722a01637201bae94692 (fen : Nat) :
    fine_2c90e5bb6200722a01637201bae94692 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_2c90e5bb6200722a01637201bae94692 99999, fine_2c90e5bb6200722a01637201bae94692 100000, fine_2c90e5bb6200722a01637201bae94692 300000, fine_2c90e5bb6200722a01637201bae94692 300001) =
    (false, true, true, false) := by decide

/- 《辽源市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d
原文
第十四条　违反本条例第十条第二款规定，在禁养区内新建、扩建畜禽养殖场、养殖小区的，由市人民政府生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下罚款，并报市人民政府责令拆除或者关闭。在饮用水水源保护区新建、扩建畜禽养殖场、养殖小区的，由市人民政府生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff8081818c24e05b018c8a1bcdc1059d := inBand 3000000 10000000
theorem rule_ff8081818c24e05b018c8a1bcdc1059d (fen : Nat) :
    fine_ff8081818c24e05b018c8a1bcdc1059d fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081818c24e05b018c8a1bcdc1059d 2999999, fine_ff8081818c24e05b018c8a1bcdc1059d 3000000, fine_ff8081818c24e05b018c8a1bcdc1059d 10000000, fine_ff8081818c24e05b018c8a1bcdc1059d 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
