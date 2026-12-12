import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文
第三十九条　违反本条例第十二条第二款规定，保护管理责任单位未按要求补建绿地的，责令限期改正；逾期未改正的，按照不足绿地面积，处每平方米300元以上1000元以下罚款。
罚款区间 · 「300元以上1000元以下罚款」
-/
def fine_ff8081817cbae2b2017cbb6f6d5004e0 := inBand 30000 100000
theorem rule_ff8081817cbae2b2017cbb6f6d5004e0 (fen : Nat) :
    fine_ff8081817cbae2b2017cbb6f6d5004e0 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 70000 :=
  offset_iff 30000 100000 fen (by decide)
example : (fine_ff8081817cbae2b2017cbb6f6d5004e0 29999, fine_ff8081817cbae2b2017cbb6f6d5004e0 30000, fine_ff8081817cbae2b2017cbb6f6d5004e0 100000, fine_ff8081817cbae2b2017cbb6f6d5004e0 100001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文
第三十二条　在两湖流域拦截入湖水源、未经依法批准擅自截水的，由市以及两湖流域所在地旗县级人民政府水行政主管部门，责令其停止违法行为，限期采取补救措施，处2万元以上10万元以下的罚款。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def fine_ff8081819ff54ab801a05715fdea397c := inBand 2000000 10000000
theorem rule_ff8081819ff54ab801a05715fdea397c (fen : Nat) :
    fine_ff8081819ff54ab801a05715fdea397c fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a05715fdea397c 1999999, fine_ff8081819ff54ab801a05715fdea397c 2000000, fine_ff8081819ff54ab801a05715fdea397c 10000000, fine_ff8081819ff54ab801a05715fdea397c 10000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文
第十八条　从事物业服务活动的企业应当具有独立的法人资格，依法办理设立登记并领取企业法人营业执照。
物业服务企业应当自领取企业法人营业执照之日起三十日内，到物业项目所在地旗县级人民政府物业行政主管部门备案。
期限余量 · 「自领取企业法人营业执照之日起三十日内」
-/
def left_ff80818199e72d6e019a29b13b2e756b := remaining .day 30
theorem rule_ff80818199e72d6e019a29b13b2e756b (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a29b13b2e756b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72d6e019a29b13b2e756b .day 29, left_ff80818199e72d6e019a29b13b2e756b .day 30, left_ff80818199e72d6e019a29b13b2e756b .day 31, left_ff80818199e72d6e019a29b13b2e756b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文
第二十八条　违反本条例第九条规定，企业拒不执行停产、限产、限排、分时段运输等重污染天气应急措施的，由市人民政府生态环境主管部门责令改正，处5万元以上10万元以下罚款。
罚款区间 · 「5万元以上10万元以下罚款」
-/
def fine_ff808181a1cf04ce01a21043f8920479 := inBand 5000000 10000000
theorem rule_ff808181a1cf04ce01a21043f8920479 (fen : Nat) :
    fine_ff808181a1cf04ce01a21043f8920479 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a21043f8920479 4999999, fine_ff808181a1cf04ce01a21043f8920479 5000000, fine_ff808181a1cf04ce01a21043f8920479 10000000, fine_ff808181a1cf04ce01a21043f8920479 10000001) =
    (false, true, true, false) := by decide

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文
第二十一条　违反本条例第十七条第八项规定，违反草原防火、生态环境保护等规定，在草原上搭建帐篷、停放机动车辆、野炊、明火取暖等野外活动的，由市人民政府林业和草原行政主管部门责令停止违法行为，立即移除违法机动车辆、设施设备，熄灭火源等，限期恢复草原植被，并处500元以上1000元以下罚款。
罚款区间 · 「500元以上1000元以下罚款」
-/
def fine_ff80818198a7eafa0198cf58c9544d88 := inBand 50000 100000
theorem rule_ff80818198a7eafa0198cf58c9544d88 (fen : Nat) :
    fine_ff80818198a7eafa0198cf58c9544d88 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff80818198a7eafa0198cf58c9544d88 49999, fine_ff80818198a7eafa0198cf58c9544d88 50000, fine_ff80818198a7eafa0198cf58c9544d88 100000, fine_ff80818198a7eafa0198cf58c9544d88 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
