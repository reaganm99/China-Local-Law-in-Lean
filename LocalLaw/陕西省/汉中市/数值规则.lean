import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文
第十七条　物业服务合同应当包括下列内容：
（一）物业服务区域的基本情况；
（二）委托方和受托方的权利义务；
（三）物业服务事项、服务质量等级和服务标准；
（四）物业服务费用、停车费等收费标准和收取办法；
（五）物业服务区域的养护和维修；
（六）合同的期限、变更和解除；
（七）合同终止时物业资料、财物以及服务的交接；
（八）维修资金的管理和使用；
（九）物业服务用房的管理和使用；
（十）违约责任及解决纠纷的途径；
（十一）双方当事人约定的其他内容。
物业服务人公开作出的有利于业主的服务承诺，视为物业服务合同的组成部分。
物业服务人在履行好物业服务合同约定的服务事项基础上，可以根据业主需要，提供物业服务合同约定之外的高品质、多样化服务，并按照市场价格收取服务费用。
物业服务人应当自与业主委员会或者物业管理委员会签订合同之日起十五日内，将物业服务合同报县（区）住房和城乡建设主管部门备案。
期限余量 · 「自与业主委员会或者物业管理委员会签订合同之日起十五日内」
-/
def left_ff808181971b86bf0197e93a0986207e := remaining .day 15
theorem rule_ff808181971b86bf0197e93a0986207e (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf0197e93a0986207e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181971b86bf0197e93a0986207e .day 14, left_ff808181971b86bf0197e93a0986207e .day 15, left_ff808181971b86bf0197e93a0986207e .day 16, left_ff808181971b86bf0197e93a0986207e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文
第十条　重点管理区内个人饲养犬只的，每户不得超过一只。
盲人和肢体重残人饲养导盲犬或者助残犬的，每人不得超过一只。
鼓励对犬只实施绝育措施。
违反第一款、第二款规定的，由公安机关责令限期改正，每超养一只处二百元以上一千元以下的罚款；逾期不改正的，由公安机关没收超过限养数量的犬只。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff8081817f420ac8017f79fc1e7307ed := inBand 20000 100000
theorem rule_ff8081817f420ac8017f79fc1e7307ed (fen : Nat) :
    fine_ff8081817f420ac8017f79fc1e7307ed fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081817f420ac8017f79fc1e7307ed 19999, fine_ff8081817f420ac8017f79fc1e7307ed 20000, fine_ff8081817f420ac8017f79fc1e7307ed 100000, fine_ff8081817f420ac8017f79fc1e7307ed 100001) =
    (false, true, true, false) := by decide

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文
第二十八条　用水户应当按照供用水合同约定支付水费，逾期未支付水费的，供水单位可以催告；自催告之日起三十日内仍不支付的，在事先通知该用水户和不损害其他用水户权益的前提下，供水单位可以中止供水。
被中止供水的用水户按照供用水合同支付水费后，供水单位应当在十二小时内恢复供水。
期限余量 · 「自催告之日起三十日内」
-/
def left_ff8081819fad31e2019fd681af453914 := remaining .day 30
theorem rule_ff8081819fad31e2019fd681af453914 (used : Nat) :
    (∃ r : Int, left_ff8081819fad31e2019fd681af453914 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819fad31e2019fd681af453914 .day 29, left_ff8081819fad31e2019fd681af453914 .day 30, left_ff8081819fad31e2019fd681af453914 .day 31, left_ff8081819fad31e2019fd681af453914 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文
第五十五条　违反本条例规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门处警告或者一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_ff8081819fad3f6e019fd681dec235be := inBand 10000 20000
theorem rule_ff8081819fad3f6e019fd681dec235be (fen : Nat) :
    fine_ff8081819fad3f6e019fd681dec235be fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff8081819fad3f6e019fd681dec235be 9999, fine_ff8081819fad3f6e019fd681dec235be 10000, fine_ff8081819fad3f6e019fd681dec235be 20000, fine_ff8081819fad3f6e019fd681dec235be 20001) =
    (false, true, true, false) := by decide

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文
第二十五条　违反本条例第十条第一项规定，在文物及其保护设施上张贴、涂写、刻划、攀登、踩踏，损坏文物尚不严重的，由公安机关或者城固县文物行政主管部门给予警告，可以并处一百元以上二百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def fine_ff8081819fad4019019fd6813e2c4c68 := inBand 10000 20000
theorem rule_ff8081819fad4019019fd6813e2c4c68 (fen : Nat) :
    fine_ff8081819fad4019019fd6813e2c4c68 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff8081819fad4019019fd6813e2c4c68 9999, fine_ff8081819fad4019019fd6813e2c4c68 10000, fine_ff8081819fad4019019fd6813e2c4c68 20000, fine_ff8081819fad4019019fd6813e2c4c68 20001) =
    (false, true, true, false) := by decide

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文
第二十三条　公共停车场、经营性专用停车场的经营管理者应当自停车场投入使用之日起十五日内，持下列资料到所在辖区城市管理主管部门进行备案：
（一）营业执照；
（二）合法使用场地的资料；
（三）停车场平面示意图及相关设施清单；
（四）停车服务、安全管理等制度；
（五）法律、法规规定的其他资料。
期限余量 · 「自停车场投入使用之日起十五日内」
-/
def left_ff8081818d6d9371018d7333eeb212bf := remaining .day 15
theorem rule_ff8081818d6d9371018d7333eeb212bf (used : Nat) :
    (∃ r : Int, left_ff8081818d6d9371018d7333eeb212bf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818d6d9371018d7333eeb212bf .day 14, left_ff8081818d6d9371018d7333eeb212bf .day 15, left_ff8081818d6d9371018d7333eeb212bf .day 16, left_ff8081818d6d9371018d7333eeb212bf .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文
第四十六条　违反本条例第二十八条第二款、第二十九条第一款规定，城镇污水集中处理设施的运营单位或者污泥处理处置单位，处理处置后的污泥不符合国家标准，或者对污泥去向等未进行记录的，由城市管理行政主管部门责令限期采取治理措施，给予警告；造成严重后果的，处十万元以上二十万元以下罚款；逾期不采取治理措施的，城市管理行政主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def fine_ff8081819ff54a6401a021b8ca656057 := inBand 10000000 20000000
theorem rule_ff8081819ff54a6401a021b8ca656057 (fen : Nat) :
    fine_ff8081819ff54a6401a021b8ca656057 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_ff8081819ff54a6401a021b8ca656057 9999999, fine_ff8081819ff54a6401a021b8ca656057 10000000, fine_ff8081819ff54a6401a021b8ca656057 20000000, fine_ff8081819ff54a6401a021b8ca656057 20000001) =
    (false, true, true, false) := by decide

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文
第十一条　本条例施行前在用的符合登记条件的电动车，电动车所有人应当自本条例施行之日起三十日内，向公安机关交通管理部门申请办理登记。
期限余量 · 「自本条例施行之日起三十日内」
-/
def left_ff80818186024faf01860b14d4323b03 := remaining .day 30
theorem rule_ff80818186024faf01860b14d4323b03 (used : Nat) :
    (∃ r : Int, left_ff80818186024faf01860b14d4323b03 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818186024faf01860b14d4323b03 .day 29, left_ff80818186024faf01860b14d4323b03 .day 30, left_ff80818186024faf01860b14d4323b03 .day 31, left_ff80818186024faf01860b14d4323b03 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
