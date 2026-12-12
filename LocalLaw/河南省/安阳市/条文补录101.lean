import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文
第十八条　城管执法部门在调查、检查及实施行政强制措施时，执法人员不得少于两人，并应当主动向当事人或者有关人员出示执法证件。未出示执法证件的，当事人或者有关人员有权拒绝。
数量下限 · 「不得少于两人」
-/
def check_075d1a84ec31_18 := floorMet 2
theorem rule_075d1a84ec31_18 (actual : Nat) : check_075d1a84ec31_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_075d1a84ec31_18 1, check_075d1a84ec31_18 2, check_075d1a84ec31_18 3) = (false, true, true) := by decide

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文
第十五条　城市带状公园、街旁绿地设置应当符合下列规定：
（一）规划建设区内的新建区域中，坑塘沟渠两侧带状绿地宽度不少于二十米；
（二）临城市快速路、主干路两侧绿化带宽度不少于二十米；临高速公路两侧防护绿地不少于五十米，临铁路两侧防护绿地不少于三十米；
（三）在新区建设中，城市主干道与主干道交叉口，公园绿地不少于二千平方米；城市次干道与主干道、次干道交叉口，公园绿地不少于一千平方米。
旧城改造中城市带状公园、街旁绿地设置标准，由市人民政府根据实际情况依法确定。
数量下限 · 「不少于五十米」
-/
def check_8fc54c951ed8_15 := floorMet 50
theorem rule_8fc54c951ed8_15 (actual : Nat) : check_8fc54c951ed8_15 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_8fc54c951ed8_15 49, check_8fc54c951ed8_15 50, check_8fc54c951ed8_15 51) = (false, true, true) := by decide

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文
第二十五条　园林绿化工程的养护管理期自竣工验收之日起不得低于一年。
数量下限 · 「不得低于一年」
-/
def check_8fc54c951ed8_25 := floorMet 1
theorem rule_8fc54c951ed8_25 (actual : Nat) : check_8fc54c951ed8_25 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_8fc54c951ed8_25 0, check_8fc54c951ed8_25 1, check_8fc54c951ed8_25 2) = (false, true, true) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第五十二条　违反本条例第三十条第二款规定，无证（照）或者证照不齐建设经营加油站（点）的，由商务主管部门会同公安、城市管理综合执法等部门取缔并拆除；利用流动加油车等方式违法销售机动车燃油的，由商务主管部门会同市场监督、公安等部门依据相关规定予以处罚；销售假冒伪劣或者不符合国家标准的成品油的，由市场监督管理部门责令改正，没收成品油和违法所得，并处货值金额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_69e1f0ff1adc_52 := scaledBand 1 3
theorem rule_69e1f0ff1adc_52 (base paid : Nat) :
    check_69e1f0ff1adc_52 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_69e1f0ff1adc_52 101 100, check_69e1f0ff1adc_52 101 101, check_69e1f0ff1adc_52 101 303, check_69e1f0ff1adc_52 101 304, check_69e1f0ff1adc_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文
第四十条　不动产登记实行登记、交易和缴税一窗受理、信息共享、并行办理，办理时间为一个工作日，最多不超过三个工作日。
出让合同、土地出让价款缴纳凭证、规划核实、土地测绘等材料或者能够通过信息共享获取、核验的材料，不得要求申请人提交。
申请人办理不动产登记时，可以申请水、电、气、暖过户等关联业务同步办理。
数量上限 · 「不超过三个工作日」
-/
def check_d835a1b409e5_40 := ceilingMet 3
theorem rule_d835a1b409e5_40 (actual : Nat) : check_d835a1b409e5_40 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d835a1b409e5_40 2, check_d835a1b409e5_40 3, check_d835a1b409e5_40 4) = (true, true, false) := by decide

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文
第十七条　餐厨垃圾收集、运输、处理者不得擅自停业、歇业。确需停业、歇业的，应当提前六个月向所在地市、县（市）城市管理部门报告，并提交停业、歇业后餐厨垃圾的收运、处理预案，经同意后方可停业或者歇业。
收集、运输、处理者因设施设备检修、更换等事由需要暂停收运、处理的，应当提前十五日向所在地市、县（市）城市管理部门报告并提交应急处理方案。
收集、运输、处理者因突发事件暂停收运、处理的，应当立即采取应急处理措施并向所在地市、县（市）城市管理部门报告。
提前量 · 「提前六个月」
-/
def check_e2ec6d5a174b_17 := leadDifference 6
theorem rule_e2ec6d5a174b_17 (actual : Nat) : check_e2ec6d5a174b_17 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_e2ec6d5a174b_17 5, check_e2ec6d5a174b_17 6, check_e2ec6d5a174b_17 7) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
