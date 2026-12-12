import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文
第二十四条　违反本条例第十二条的规定，擅自在农贸市场设立活禽宰杀点的，由农业农村部门责令改正；拒不改正的，对市场开办者处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff808181927f0e7b01940626334620d9 := inBand 300000 3000000
theorem rule_ff808181927f0e7b01940626334620d9 (fen : Nat) :
    fine_ff808181927f0e7b01940626334620d9 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff808181927f0e7b01940626334620d9 299999, fine_ff808181927f0e7b01940626334620d9 300000, fine_ff808181927f0e7b01940626334620d9 3000000, fine_ff808181927f0e7b01940626334620d9 3000001) =
    (false, true, true, false) := by decide

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文
第二十条　市、县（市、区）城市管理和行政执法行政主管部门对下列行为进行处罚：
（一）未经批准或者未按批准的城市园林绿化规划设计进行施工的，责令停止施工，限期改正或者采取其他补救措施；
（二）未经批准改变城市园林绿化规划用地性质或者擅自占用城市园林绿化用地的，责令改正，限期退还，恢复原状，赔偿损失，可以并处赔偿金额一至三倍罚款；
（三）擅自砍伐、损坏城市树竹花草或者损毁城市园林绿地的，责令改正、赔偿损失，可以并处赔偿金额二倍以下的罚款；
（四）损坏城市园林绿化设施的，责令停止侵害，赔偿损失，可以并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_2c90e5ba65c68cf70167ee72e2974ab9 := inBand 200000 1000000
theorem rule_2c90e5ba65c68cf70167ee72e2974ab9 (fen : Nat) :
    fine_2c90e5ba65c68cf70167ee72e2974ab9 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167ee72e2974ab9 199999, fine_2c90e5ba65c68cf70167ee72e2974ab9 200000, fine_2c90e5ba65c68cf70167ee72e2974ab9 1000000, fine_2c90e5ba65c68cf70167ee72e2974ab9 1000001) =
    (false, true, true, false) := by decide

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文
第二十八条　违反本条例第十三条第四款规定，擅自设置障碍物阻碍机动车停放的，由市容和环境卫生行政主管部门责令停止违法行为，恢复原状，并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_2c90e5b96c128b4c016e01e4053153a1 := inBand 5000 20000
theorem rule_2c90e5b96c128b4c016e01e4053153a1 (fen : Nat) :
    fine_2c90e5b96c128b4c016e01e4053153a1 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5b96c128b4c016e01e4053153a1 4999, fine_2c90e5b96c128b4c016e01e4053153a1 5000, fine_2c90e5b96c128b4c016e01e4053153a1 20000, fine_2c90e5b96c128b4c016e01e4053153a1 20001) =
    (false, true, true, false) := by decide

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文
第三十一条　违反本条例第二十三条规定，未公告不同类别生活垃圾的投放地点、方式等，未规范设置生活垃圾分类投放点及收集容器的，由城市管理行政主管部门责令限期改正；逾期不改正的，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081819ff54a6401a0429757370f67 := inBand 50000 200000
theorem rule_ff8081819ff54a6401a0429757370f67 (fen : Nat) :
    fine_ff8081819ff54a6401a0429757370f67 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a0429757370f67 49999, fine_ff8081819ff54a6401a0429757370f67 50000, fine_ff8081819ff54a6401a0429757370f67 200000, fine_ff8081819ff54a6401a0429757370f67 200001) =
    (false, true, true, false) := by decide

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文
第二十七条　违反本条例第十九条规定的，由城市管理行政执法主管部门责令改正，没收违法所得，并处三千元以上一万元以下罚款。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def fine_ff808081752b7d430176929b609e2209 := inBand 300000 1000000
theorem rule_ff808081752b7d430176929b609e2209 (fen : Nat) :
    fine_ff808081752b7d430176929b609e2209 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_ff808081752b7d430176929b609e2209 299999, fine_ff808081752b7d430176929b609e2209 300000, fine_ff808081752b7d430176929b609e2209 1000000, fine_ff808081752b7d430176929b609e2209 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
