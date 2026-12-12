import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文
第二十四条　单位违反本条例规定，消防设施、器材或者消防安全标志的配置、设置不符合国家标准、行业标准，或者未保持完好有效的，由消防救援机构责令改正，处以五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181927f127601965c6e2b8e1808 := inBand 500000 5000000
theorem rule_ff808181927f127601965c6e2b8e1808 (fen : Nat) :
    fine_ff808181927f127601965c6e2b8e1808 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181927f127601965c6e2b8e1808 499999, fine_ff808181927f127601965c6e2b8e1808 500000, fine_ff808181927f127601965c6e2b8e1808 5000000, fine_ff808181927f127601965c6e2b8e1808 5000001) =
    (false, true, true, false) := by decide

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文
第三十条　违反本条例第十三条第二款规定，拆除、覆盖、擅自移动界碑、界桩、警示标志和隔离防护等农村饮用水水源保护设施的，由市人民政府生态环境主管部门或者县(市、区)人民政府水行政主管部门根据职责分工，责令改正，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081817e8f99c0017e957414a13605 := inBand 200000 1000000
theorem rule_ff8081817e8f99c0017e957414a13605 (fen : Nat) :
    fine_ff8081817e8f99c0017e957414a13605 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081817e8f99c0017e957414a13605 199999, fine_ff8081817e8f99c0017e957414a13605 200000, fine_ff8081817e8f99c0017e957414a13605 1000000, fine_ff8081817e8f99c0017e957414a13605 1000001) =
    (false, true, true, false) := by decide

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文
第二十八条　违反本条例第二十五条规定的，由城市园林绿化行政主管部门责令停止侵害，并按照以下规定予以处罚；造成损失的，依法承担赔偿责任；应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚；构成犯罪的，依法追究刑事责任：
（一）违反第一项至第六项和第八项规定的，可以处二百元以上二千元以下罚款；导致树木死亡的，可以处每株一千元以上一万元以下罚款；
（二）违反第七项规定的，责令限期退还、恢复原状，并可以按照占用面积处以每平方米三百元以上六百元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081818d736e08018dcac7b1585aa1 := inBand 100000 1000000
theorem rule_ff8081818d736e08018dcac7b1585aa1 (fen : Nat) :
    fine_ff8081818d736e08018dcac7b1585aa1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818d736e08018dcac7b1585aa1 99999, fine_ff8081818d736e08018dcac7b1585aa1 100000, fine_ff8081818d736e08018dcac7b1585aa1 1000000, fine_ff8081818d736e08018dcac7b1585aa1 1000001) =
    (false, true, true, false) := by decide

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文
第三十四条　违反本条例第十三条规定，由环境卫生行政主管部门按照职责责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff80808177e75f880178fda1840c514a := inBand 1000000 10000000
theorem rule_ff80808177e75f880178fda1840c514a (fen : Nat) :
    fine_ff80808177e75f880178fda1840c514a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff80808177e75f880178fda1840c514a 999999, fine_ff80808177e75f880178fda1840c514a 1000000, fine_ff80808177e75f880178fda1840c514a 10000000, fine_ff80808177e75f880178fda1840c514a 10000001) =
    (false, true, true, false) := by decide

/- 《韶关市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8
原文
第二十六条　违反第十八条第一款、第十九条第一款或者第二十一条规定的，由公安部门责令停止燃放，处一百元以上五百元以下的罚款;构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_2c90e5bb681ce12801686069dd7715a8 := inBand 10000 50000
theorem rule_2c90e5bb681ce12801686069dd7715a8 (fen : Nat) :
    fine_2c90e5bb681ce12801686069dd7715a8 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_2c90e5bb681ce12801686069dd7715a8 9999, fine_2c90e5bb681ce12801686069dd7715a8 10000, fine_2c90e5bb681ce12801686069dd7715a8 50000, fine_2c90e5bb681ce12801686069dd7715a8 50001) =
    (false, true, true, false) := by decide

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文
第二十条　管道燃气经营者在向用户供气前应当检查用户燃气使用场所是否符合安全使用条件，对具备条件的用户，管道燃气经营者应当自完成管道安装并办理开户手续之日起三日内供气。对不具备条件的用户，管道燃气经营者应当自收到使用申请之日起七日内予以说明，并指导用户按照安全使用标准进行改造。
期限余量 · 「自完成管道安装并办理开户手续之日起三日内」
-/
def left_ff8081819b697249019bda5fc4cd6f6b := remaining .day 3
theorem rule_ff8081819b697249019bda5fc4cd6f6b (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019bda5fc4cd6f6b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819b697249019bda5fc4cd6f6b .day 2, left_ff8081819b697249019bda5fc4cd6f6b .day 3, left_ff8081819b697249019bda5fc4cd6f6b .day 4, left_ff8081819b697249019bda5fc4cd6f6b .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文
第三十条　违反本条例第二十三条第一项规定的，由南雄市城乡规划行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处二十万元以上五十万元以下罚款，对个人并处十万元以上二十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第二十三条第二项、第三项规定，砍伐、擅自迁移、损坏古树名木或者在古树名木上涂写、刻画，擅自张贴广告、标语等宣传品的，由南雄市古树名木行政主管部门依照《广东省森林保护管理条例》的有关规定处理。
违反本条例第二十三条第三项规定，在古巷、古驿道、古楼、古塔等建筑物上涂写、刻画，擅自张贴广告、标语等宣传品的，由南雄市人民政府确定的行政主管部门责令恢复原状或者采取其他补救措施，处五十元罚款。
违反本条例第二十三条第四项规定的，由南雄市城乡规划行政主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
违反本条例第二十三条第五项规定的，由南雄市人民政府确定的行政主管部门依照《中华人民共和国噪声污染防治法》的有关规定处理。
违反本条例第二十三条第六项规定的，由南雄市市容环境卫生行政主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818f19d612018f4cec938161b5 := inBand 1000000 5000000
theorem rule_ff8081818f19d612018f4cec938161b5 (fen : Nat) :
    fine_ff8081818f19d612018f4cec938161b5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818f19d612018f4cec938161b5 999999, fine_ff8081818f19d612018f4cec938161b5 1000000, fine_ff8081818f19d612018f4cec938161b5 5000000, fine_ff8081818f19d612018f4cec938161b5 5000001) =
    (false, true, true, false) := by decide

/- 《韶关市皇岗山芙蓉山莲花山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2
原文
第二十四条　违反本条例第二十条规定，在指定区域以外进行经营活动的，由市林业主管部门责令停止经营活动，并处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_2c90e5bb6a291f86016bdbd3490e30d2 := inBand 50000 500000
theorem rule_2c90e5bb6a291f86016bdbd3490e30d2 (fen : Nat) :
    fine_2c90e5bb6a291f86016bdbd3490e30d2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_2c90e5bb6a291f86016bdbd3490e30d2 49999, fine_2c90e5bb6a291f86016bdbd3490e30d2 50000, fine_2c90e5bb6a291f86016bdbd3490e30d2 500000, fine_2c90e5bb6a291f86016bdbd3490e30d2 500001) =
    (false, true, true, false) := by decide

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文
第十九条　违反本条例第十条规定，由县级以上人民政府生态环境保护行政主管部门责令改正，并可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_2c90e5bb65c68cfd0167f9293f426955 := inBand 50000 200000
theorem rule_2c90e5bb65c68cfd0167f9293f426955 (fen : Nat) :
    fine_2c90e5bb65c68cfd0167f9293f426955 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167f9293f426955 49999, fine_2c90e5bb65c68cfd0167f9293f426955 50000, fine_2c90e5bb65c68cfd0167f9293f426955 200000, fine_2c90e5bb65c68cfd0167f9293f426955 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
