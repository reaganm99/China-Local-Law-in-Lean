import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文
第三十二条　违反本条例第二十九条规定，车辆擅自进入公园，或者进入公园的车辆未按照规定行驶、停放的，由园林绿化主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819150415e01919b9e51075fcd := inBand 5000 20000
theorem rule_ff8081819150415e01919b9e51075fcd (fen : Nat) :
    fine_ff8081819150415e01919b9e51075fcd fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819150415e01919b9e51075fcd 4999, fine_ff8081819150415e01919b9e51075fcd 5000, fine_ff8081819150415e01919b9e51075fcd 20000, fine_ff8081819150415e01919b9e51075fcd 20001) =
    (false, true, true, false) := by decide

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文
第四十九条　违反本条例第二十一条规定，擅自堆放、晾晒、悬挂有碍市容物品的，处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081819ff54ab801a06f7964c347d7 := inBand 10000 50000
theorem rule_ff8081819ff54ab801a06f7964c347d7 (fen : Nat) :
    fine_ff8081819ff54ab801a06f7964c347d7 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54ab801a06f7964c347d7 9999, fine_ff8081819ff54ab801a06f7964c347d7 10000, fine_ff8081819ff54ab801a06f7964c347d7 50000, fine_ff8081819ff54ab801a06f7964c347d7 50001) =
    (false, true, true, false) := by decide

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文
第十八条　建设工程项目附属绿化工程自竣工验收合格之日起十五日内，建设单位应当向市、县(市、区）城市绿化行政主管部门报送有关绿化资料。
居住区附属绿化工程验收合格后，建设单位应当制作绿地平面图标牌，在显著位置进行永久公示。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff8080816f8ed853016fa38f04282665 := remaining .day 15
theorem rule_ff8080816f8ed853016fa38f04282665 (used : Nat) :
    (∃ r : Int, left_ff8080816f8ed853016fa38f04282665 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816f8ed853016fa38f04282665 .day 14, left_ff8080816f8ed853016fa38f04282665 .day 15, left_ff8080816f8ed853016fa38f04282665 .day 16, left_ff8080816f8ed853016fa38f04282665 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文
第四十三条　违反本条例第三十三条第二款规定的，由农业农村部门责令改正，并可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081819ff54ab801a06f721bad47a0 := inBand 50000 200000
theorem rule_ff8081819ff54ab801a06f721bad47a0 (fen : Nat) :
    fine_ff8081819ff54ab801a06f721bad47a0 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819ff54ab801a06f721bad47a0 49999, fine_ff8081819ff54ab801a06f721bad47a0 50000, fine_ff8081819ff54ab801a06f721bad47a0 200000, fine_ff8081819ff54ab801a06f721bad47a0 200001) =
    (false, true, true, false) := by decide

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文
第三十五条　违反本条例第十一条第一项规定，在禁止吸烟的场所吸烟的，由卫生健康部门处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff54a6401a06f7b5bc22520 := inBand 5000 20000
theorem rule_ff8081819ff54a6401a06f7b5bc22520 (fen : Nat) :
    fine_ff8081819ff54a6401a06f7b5bc22520 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54a6401a06f7b5bc22520 4999, fine_ff8081819ff54a6401a06f7b5bc22520 5000, fine_ff8081819ff54a6401a06f7b5bc22520 20000, fine_ff8081819ff54a6401a06f7b5bc22520 20001) =
    (false, true, true, false) := by decide

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文
第二十五条　违反本条例第十六条第二款规定，未依照取水许可规定取水或者擅自变更取水许可事项的，责令停止违法行为，限期改正，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff808181857bc62f0185818841090b5a := inBand 2000000 10000000
theorem rule_ff808181857bc62f0185818841090b5a (fen : Nat) :
    fine_ff808181857bc62f0185818841090b5a fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff808181857bc62f0185818841090b5a 1999999, fine_ff808181857bc62f0185818841090b5a 2000000, fine_ff808181857bc62f0185818841090b5a 10000000, fine_ff808181857bc62f0185818841090b5a 10000001) =
    (false, true, true, false) := by decide

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文
第四十条　违反本条例第十三条规定进行建设活动的，责令停止违法行为，限期恢复原状，并处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a06f745b7747b7 := inBand 2000000 20000000
theorem rule_ff8081819ff54ab801a06f745b7747b7 (fen : Nat) :
    fine_ff8081819ff54ab801a06f745b7747b7 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06f745b7747b7 1999999, fine_ff8081819ff54ab801a06f745b7747b7 2000000, fine_ff8081819ff54ab801a06f745b7747b7 20000000, fine_ff8081819ff54ab801a06f745b7747b7 20000001) =
    (false, true, true, false) := by decide

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文
第五十五条　违反本条例第三十七条第二款规定，责令限期改正；逾期不改正的，对经营人处五千元以上五万元以下罚款，对责任船员处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081817e9b236f017ed929cb64047c := inBand 20000 200000
theorem rule_ff8081817e9b236f017ed929cb64047c (fen : Nat) :
    fine_ff8081817e9b236f017ed929cb64047c fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081817e9b236f017ed929cb64047c 19999, fine_ff8081817e9b236f017ed929cb64047c 20000, fine_ff8081817e9b236f017ed929cb64047c 200000, fine_ff8081817e9b236f017ed929cb64047c 200001) =
    (false, true, true, false) := by decide

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文
第二十五条　特种设备安全监督主管部门应当建立电梯事故公示制度。自事故调查处理结束之日起三十日内向社会公布电梯事故发生情况，包括事故发生主要原因，发生事故的电梯编号、时间、地点，以及对事故发生负有责任的电梯制造单位、使用单位、维护保养单位等。
期限余量 · 「自事故调查处理结束之日起三十日内」
-/
def left_ff8081818364da14018383649d460764 := remaining .day 30
theorem rule_ff8081818364da14018383649d460764 (used : Nat) :
    (∃ r : Int, left_ff8081818364da14018383649d460764 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818364da14018383649d460764 .day 29, left_ff8081818364da14018383649d460764 .day 30, left_ff8081818364da14018383649d460764 .day 31, left_ff8081818364da14018383649d460764 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文
第五十一条　违反本条例第三十六条第二款规定的，由水行政主管部门责令停止违法行为，限期拆除或者恢复原状；逾期不拆除、不恢复原状的，强行拆除，所需费用由违法单位或者个人承担，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54ab801a06f7656eb47cb := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a06f7656eb47cb (fen : Nat) :
    fine_ff8081819ff54ab801a06f7656eb47cb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06f7656eb47cb 999999, fine_ff8081819ff54ab801a06f7656eb47cb 1000000, fine_ff8081819ff54ab801a06f7656eb47cb 10000000, fine_ff8081819ff54ab801a06f7656eb47cb 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
