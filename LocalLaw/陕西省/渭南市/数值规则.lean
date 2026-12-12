import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文
第十四条　传统村落保护规划由市人民政府审批。保护规划应当自批准之日起三十日内公布，并报省住房和城乡建设主管部门、省文物主管部门和省自然资源主管部门备案。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff8081819fad3f6e019fd65de08b350b := remaining .day 30
theorem rule_ff8081819fad3f6e019fd65de08b350b (used : Nat) :
    (∃ r : Int, left_ff8081819fad3f6e019fd65de08b350b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819fad3f6e019fd65de08b350b .day 29, left_ff8081819fad3f6e019fd65de08b350b .day 30, left_ff8081819fad3f6e019fd65de08b350b .day 31, left_ff8081819fad3f6e019fd65de08b350b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文
第五十九条　违反本条例第四十条规定的，由有关主管部门责令拆除，恢复原状，处以五十万元以上二百万元以下罚款。
罚款区间 · 「五十万元以上二百万元以下罚款」
-/
def fine_ff8081818d170bdb018d1b6c14fa11d9 := inBand 50000000 200000000
theorem rule_ff8081818d170bdb018d1b6c14fa11d9 (fen : Nat) :
    fine_ff8081818d170bdb018d1b6c14fa11d9 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 150000000 :=
  offset_iff 50000000 200000000 fen (by decide)
example : (fine_ff8081818d170bdb018d1b6c14fa11d9 49999999, fine_ff8081818d170bdb018d1b6c14fa11d9 50000000, fine_ff8081818d170bdb018d1b6c14fa11d9 200000000, fine_ff8081818d170bdb018d1b6c14fa11d9 200000001) =
    (false, true, true, false) := by decide

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文
第二十四条　户外广告设施应当按照规划规范设置，保持安全、整洁、完好。违反规定的，责令限期改正，可以并处一千元以上三万元以下罚款。
罚款区间 · 「一千元以上三万元以下罚款」
-/
def fine_ff8081819fad3f6e019fd66b8cd43559 := inBand 100000 3000000
theorem rule_ff8081819fad3f6e019fd66b8cd43559 (fen : Nat) :
    fine_ff8081819fad3f6e019fd66b8cd43559 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (fine_ff8081819fad3f6e019fd66b8cd43559 99999, fine_ff8081819fad3f6e019fd66b8cd43559 100000, fine_ff8081819fad3f6e019fd66b8cd43559 3000000, fine_ff8081819fad3f6e019fd66b8cd43559 3000001) =
    (false, true, true, false) := by decide

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文
第二十六条　违反第二十条规定，二次供水运行管理单位未按规定对供水设施清洗消毒，或者二次供水水质不符合国家标准的，由供水行政主管部门责令改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff80818187c29b14018828e7fbfd15df := inBand 500000 2000000
theorem rule_ff80818187c29b14018828e7fbfd15df (fen : Nat) :
    fine_ff80818187c29b14018828e7fbfd15df fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80818187c29b14018828e7fbfd15df 499999, fine_ff80818187c29b14018828e7fbfd15df 500000, fine_ff80818187c29b14018828e7fbfd15df 2000000, fine_ff80818187c29b14018828e7fbfd15df 2000001) =
    (false, true, true, false) := by decide

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文
第四十一条　违反本条例第三十七条第一款规定，在禁止燃放的时段和区域内燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8081819fad3f6e019fd6697bd23548 := inBand 10000 50000
theorem rule_ff8081819fad3f6e019fd6697bd23548 (fen : Nat) :
    fine_ff8081819fad3f6e019fd6697bd23548 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819fad3f6e019fd6697bd23548 9999, fine_ff8081819fad3f6e019fd6697bd23548 10000, fine_ff8081819fad3f6e019fd6697bd23548 50000, fine_ff8081819fad3f6e019fd6697bd23548 50001) =
    (false, true, true, false) := by decide

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文
第二十三条　违反本条例第十一条规定，进行营利性治沙活动，造成土地沙化加重的，由大荔县林业行政主管部门责令其停止违法行为，可以并处每公顷五千元以上五万元以下的罚款；造成固定、半固定沙地退化为流动沙地的，责令其停止违法行为，并处每公顷三万元以上五万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def fine_ff808181927f0e7b01943acbeaaf3cd0 := inBand 3000000 5000000
theorem rule_ff808181927f0e7b01943acbeaaf3cd0 (fen : Nat) :
    fine_ff808181927f0e7b01943acbeaaf3cd0 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b01943acbeaaf3cd0 2999999, fine_ff808181927f0e7b01943acbeaaf3cd0 3000000, fine_ff808181927f0e7b01943acbeaaf3cd0 5000000, fine_ff808181927f0e7b01943acbeaaf3cd0 5000001) =
    (false, true, true, false) := by decide

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文
第十七条　违反本条例第九条第（四）项规定，建设单位未对暂时不能开工的建设用地的裸露地面进行覆盖，或者未对超过三个月不能开工的建设用地的裸露地面进行绿化、铺装或者遮盖的，由建筑工地扬尘污染防治行政主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819fad4019019fd669fefe4bce := inBand 1000000 10000000
theorem rule_ff8081819fad4019019fd669fefe4bce (fen : Nat) :
    fine_ff8081819fad4019019fd669fefe4bce fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819fad4019019fd669fefe4bce 999999, fine_ff8081819fad4019019fd669fefe4bce 1000000, fine_ff8081819fad4019019fd669fefe4bce 10000000, fine_ff8081819fad4019019fd669fefe4bce 10000001) =
    (false, true, true, false) := by decide

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文
第十五条　韩城古城保护规划应当报省人民政府审批，自批准之日起三十日内公布，并报省住房和城乡建设主管部门、省文物主管部门和省自然资源主管部门备案。
依法批准和备案的保护规划应当及时在韩城市人民政府网站或者主要新闻媒体上公布。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff80818199e72d6e019a76d185fd1d24 := remaining .day 30
theorem rule_ff80818199e72d6e019a76d185fd1d24 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a76d185fd1d24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72d6e019a76d185fd1d24 .day 29, left_ff80818199e72d6e019a76d185fd1d24 .day 30, left_ff80818199e72d6e019a76d185fd1d24 .day 31, left_ff80818199e72d6e019a76d185fd1d24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
