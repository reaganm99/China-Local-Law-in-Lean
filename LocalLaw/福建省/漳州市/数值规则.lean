import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文
第二十九条　违反本条例第二十三条第三项、第四项规定，由城市管理部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，处五万元以上二十万元以下的罚款，并可以报经有批准权的人民政府批准，责令停业。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a047d29a420f4d := inBand 5000000 20000000
theorem rule_ff8081819ff541ea01a047d29a420f4d (fen : Nat) :
    fine_ff8081819ff541ea01a047d29a420f4d fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081819ff541ea01a047d29a420f4d 4999999, fine_ff8081819ff541ea01a047d29a420f4d 5000000, fine_ff8081819ff541ea01a047d29a420f4d 20000000, fine_ff8081819ff541ea01a047d29a420f4d 20000001) =
    (false, true, true, false) := by decide

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文
第二十二条　违反本办法第十二条规定，农药经营者未建立农药采购或者销售台账，或者未按照规定保存台账的，由农业农村主管部门责令改正；拒不改正或者情节严重的，处二千元以上二万元以下的罚款，并由发证机关吊销农药经营许可证。
违反本办法第十二条规定，化肥、农用薄膜经营者未建立化肥、农用薄膜采购或者销售台账，或者未按照规定保存台账的，由农业农村主管部门责令改正；拒不改正或者情节严重的，处二百元以上二千元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff8081819ff541ea01a047d5a1490f58 := inBand 200000 2000000
theorem rule_ff8081819ff541ea01a047d5a1490f58 (fen : Nat) :
    fine_ff8081819ff541ea01a047d5a1490f58 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a047d5a1490f58 199999, fine_ff8081819ff541ea01a047d5a1490f58 200000, fine_ff8081819ff541ea01a047d5a1490f58 2000000, fine_ff8081819ff541ea01a047d5a1490f58 2000001) =
    (false, true, true, false) := by decide

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文
第三十六条　违反本条例第二十九条第二款规定，通过下水管道或者地沟排放油烟的，由市、县（区）人民政府确定的监督管理部门责令改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081819ff54ab801a047d15e680226 := inBand 500000 5000000
theorem rule_ff8081819ff54ab801a047d15e680226 (fen : Nat) :
    fine_ff8081819ff54ab801a047d15e680226 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081819ff54ab801a047d15e680226 499999, fine_ff8081819ff54ab801a047d15e680226 500000, fine_ff8081819ff54ab801a047d15e680226 5000000, fine_ff8081819ff54ab801a047d15e680226 5000001) =
    (false, true, true, false) := by decide

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文
第二十一条　在市区内河从事洗涤、游泳等可能污染水体活动的，由市生态环境主管部门责令停止违法行为，并处五十元以上五百元以下的罚款。
在界桩、标识牌上张贴、涂污、刻划的，由市区内河行政主管部门责令限期改正，并处五十元以上二百元以下的罚款。
移动、拆除、损毁界桩、标识牌的，由市区内河行政主管部门责令限期改正，并处五百元以上五千元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff8081819ff541ea01a047ce0a150f22 := inBand 5000 20000
theorem rule_ff8081819ff541ea01a047ce0a150f22 (fen : Nat) :
    fine_ff8081819ff541ea01a047ce0a150f22 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff541ea01a047ce0a150f22 4999, fine_ff8081819ff541ea01a047ce0a150f22 5000, fine_ff8081819ff541ea01a047ce0a150f22 20000, fine_ff8081819ff541ea01a047ce0a150f22 20001) =
    (false, true, true, false) := by decide

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文
第十八条　单位或者个人在责任区内，有下列行为之一的，由市城市管理行政执法部门和县（区）人民政府确定的城市管理主管部门责令改正，并按照下列规定处以罚款：
（一）违反规定超出门窗、外墙经营的，处五百元以上二千元以下的罚款；
（二）违反规定实施搭建、放置、悬挂、张贴、涂写、刻画等行为的，处二百元以上一千元以下的罚款；
（三）户外广告、招牌设置不符合国家城市容貌标准的，处五百元以上二千元以下的罚款；
（四）违反规定占用绿地、损毁苗木、采摘花果的，处五十元以上五百元以下的罚款；
（五）借助树木架线、拴系物品的，处五十元以上五百元以下的罚款；
（六）设置或者使用管理的夜景灯光和广告招牌亮化设施缺损、断亮不及时修复的，处五百元以上二千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54ab801a047cc0266020b := inBand 20000 100000
theorem rule_ff8081819ff54ab801a047cc0266020b (fen : Nat) :
    fine_ff8081819ff54ab801a047cc0266020b fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a047cc0266020b 19999, fine_ff8081819ff54ab801a047cc0266020b 20000, fine_ff8081819ff54ab801a047cc0266020b 100000, fine_ff8081819ff54ab801a047cc0266020b 100001) =
    (false, true, true, false) := by decide

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文
第二十九条　违反本办法第十八条规定，个人从事建筑垃圾运输的，由城市管理主管部门责令限期改正，给予警告，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081819ff54ab801a047d0c7fd021f := inBand 1000000 3000000
theorem rule_ff8081819ff54ab801a047d0c7fd021f (fen : Nat) :
    fine_ff8081819ff54ab801a047d0c7fd021f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a047d0c7fd021f 999999, fine_ff8081819ff54ab801a047d0c7fd021f 1000000, fine_ff8081819ff54ab801a047d0c7fd021f 3000000, fine_ff8081819ff54ab801a047d0c7fd021f 3000001) =
    (false, true, true, false) := by decide

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文
第三十一条　违反本办法第十六条第一款规定的，由城市管理部门责令改正，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819ff54ab801a047d1f3330236 := inBand 100000 500000
theorem rule_ff8081819ff54ab801a047d1f3330236 (fen : Nat) :
    fine_ff8081819ff54ab801a047d1f3330236 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a047d1f3330236 99999, fine_ff8081819ff54ab801a047d1f3330236 100000, fine_ff8081819ff54ab801a047d1f3330236 500000, fine_ff8081819ff54ab801a047d1f3330236 500001) =
    (false, true, true, false) := by decide

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文
第二十四条　违反本办法第十五条第四项规定，使用泡沫制品、塑料瓶以及其他不符合海洋生态环境保护要求的材料建造海域养殖设施的，由行使海洋环境监督管理权的部门责令改正，限期拆除养殖设施；拒不改正的，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a047d6682e40f1 := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a047d6682e40f1 (fen : Nat) :
    fine_ff8081819ff54a6401a047d6682e40f1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a047d6682e40f1 999999, fine_ff8081819ff54a6401a047d6682e40f1 1000000, fine_ff8081819ff54a6401a047d6682e40f1 10000000, fine_ff8081819ff54a6401a047d6682e40f1 10000001) =
    (false, true, true, false) := by decide

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文
第二十七条　海绵城市设施运行维护责任人违反本条例第十八条规定，造成海绵城市设施损坏或者无法发挥正常功能的，由海绵城市建设主管部门或者相关主管部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f12760192b7157e942754 := inBand 1000000 5000000
theorem rule_ff808181927f12760192b7157e942754 (fen : Nat) :
    fine_ff808181927f12760192b7157e942754 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f12760192b7157e942754 999999, fine_ff808181927f12760192b7157e942754 1000000, fine_ff808181927f12760192b7157e942754 5000000, fine_ff808181927f12760192b7157e942754 5000001) =
    (false, true, true, false) := by decide

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文
第三十二条　违反本办法第二十条规定，生活垃圾分类投放和分类收集管理责任人未履行工作责任的，由市人民政府城市管理主管部门或者住房和城乡建设主管部门、县级人民政府生活垃圾监督管理部门责令限期改正；逾期不改正的，对单位处一千元以上五千元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819ff541ea01a047cfe8730f2b := inBand 100000 500000
theorem rule_ff8081819ff541ea01a047cfe8730f2b (fen : Nat) :
    fine_ff8081819ff541ea01a047cfe8730f2b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a047cfe8730f2b 99999, fine_ff8081819ff541ea01a047cfe8730f2b 100000, fine_ff8081819ff541ea01a047cfe8730f2b 500000, fine_ff8081819ff541ea01a047cfe8730f2b 500001) =
    (false, true, true, false) := by decide

/- 《漳州市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047cf1d1140af
原文
第二十一条　违反本办法第十一条第一款第五项的规定，在饮用水水源保护范围内建设畜禽养殖场、养殖区域的，由市人民政府生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三万元以上十万元以下的罚款，并报市、县（区）人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a047cf1d1140af := inBand 3000000 10000000
theorem rule_ff8081819ff54a6401a047cf1d1140af (fen : Nat) :
    fine_ff8081819ff54a6401a047cf1d1140af fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a047cf1d1140af 2999999, fine_ff8081819ff54a6401a047cf1d1140af 3000000, fine_ff8081819ff54a6401a047cf1d1140af 10000000, fine_ff8081819ff54a6401a047cf1d1140af 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
