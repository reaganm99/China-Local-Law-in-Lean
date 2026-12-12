import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文
第三十九条　违反本条例第三十二条规定的，由县级以上人民政府非物质文化遗产主管部门责令停止违法行为，有违法所得的，没收违法所得，并可以处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a060e3548040bc := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a060e3548040bc (fen : Nat) :
    fine_ff8081819ff54a6401a060e3548040bc fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a060e3548040bc 999999, fine_ff8081819ff54a6401a060e3548040bc 1000000, fine_ff8081819ff54a6401a060e3548040bc 10000000, fine_ff8081819ff54a6401a060e3548040bc 10000001) =
    (false, true, true, false) := by decide

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文
第三十八条　违反本条例第十四条第一款规定的，由县级人民政府交通运输主管部门责令停止违法行为，限期恢复原状，可处以2000元以上2万元以下的罚款；逾期不恢复原状的，依法拆除，费用由违法行为人承担。
罚款区间 · 「2000元以上2万元以下的罚款」
-/
def fine_ff8081818ba41cb4018badae645b3154 := inBand 200000 2000000
theorem rule_ff8081818ba41cb4018badae645b3154 (fen : Nat) :
    fine_ff8081818ba41cb4018badae645b3154 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081818ba41cb4018badae645b3154 199999, fine_ff8081818ba41cb4018badae645b3154 200000, fine_ff8081818ba41cb4018badae645b3154 2000000, fine_ff8081818ba41cb4018badae645b3154 2000001) =
    (false, true, true, false) := by decide

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文
第三十二条　违反本条例第十五条规定的，由县级以上人民政府水行政主管部门或者城市综合行政执法部门按照下列规定予以处罚：
（一）违反第二款规定的，责令停止违法行为，对单位处以1万元以上5万元以下罚款，对个人处以100元以上1000元以下罚款；
（二）违反第三款规定的，责令停止违法行为，对单位处以2万元以上10万元以下罚款，对个人处以2000元以上2万元以下罚款。
罚款区间 · 「100元以上1000元以下罚款」
-/
def fine_ff808181842c261c018488671caa52ff := inBand 10000 100000
theorem rule_ff808181842c261c018488671caa52ff (fen : Nat) :
    fine_ff808181842c261c018488671caa52ff fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff808181842c261c018488671caa52ff 9999, fine_ff808181842c261c018488671caa52ff 10000, fine_ff808181842c261c018488671caa52ff 100000, fine_ff808181842c261c018488671caa52ff 100001) =
    (false, true, true, false) := by decide

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文
第四十三条　违反本条例第二十一条第二款规定的，责令改正或者采取补救措施，限期补植，可以处减少的绿地面积每平方米五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_ff8081819ff54ab801a060e23a0973ee := inBand 5000 20000
theorem rule_ff8081819ff54ab801a060e23a0973ee (fen : Nat) :
    fine_ff8081819ff54ab801a060e23a0973ee fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a060e23a0973ee 4999, fine_ff8081819ff54ab801a060e23a0973ee 5000, fine_ff8081819ff54ab801a060e23a0973ee 20000, fine_ff8081819ff54ab801a060e23a0973ee 20001) =
    (false, true, true, false) := by decide

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文
第三十七条　违反本条例第二十五条第一项、第四项规定的，由有关主管部门责令改正；拒不改正的，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff8081819ff54ab801a060e2c46773f2 := inBand 20000 100000
theorem rule_ff8081819ff54ab801a060e2c46773f2 (fen : Nat) :
    fine_ff8081819ff54ab801a060e2c46773f2 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a060e2c46773f2 19999, fine_ff8081819ff54ab801a060e2c46773f2 20000, fine_ff8081819ff54ab801a060e2c46773f2 100000, fine_ff8081819ff54ab801a060e2c46773f2 100001) =
    (false, true, true, false) := by decide

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文
第三十九条　违反本条例第二十二条规定的，由乡级人民政府责令停止建设、限期拆除；逾期不拆除的，可以依法拆除，并可处以5000元以上5万元以下罚款。
罚款区间 · 「5000元以上5万元以下罚款」
-/
def fine_ff80808177e75f88017848672182677b := inBand 500000 5000000
theorem rule_ff80808177e75f88017848672182677b (fen : Nat) :
    fine_ff80808177e75f88017848672182677b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80808177e75f88017848672182677b 499999, fine_ff80808177e75f88017848672182677b 500000, fine_ff80808177e75f88017848672182677b 5000000, fine_ff80808177e75f88017848672182677b 5000001) =
    (false, true, true, false) := by decide

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文
第三十一条　违反本条例第二十二条第一款规定的，由住房和城乡建设、水务、城市管理等部门按照职责分工责令限期改正。
违反本条例第二十二条第二款规定的，由住房和城乡建设、水务、城市管理等部门按照职责分工责令停止违法行为，恢复原状，处一百元以上一千元以下罚款；造成损失的，应当承担赔偿责任。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8081819150458d019196a5c98d20a9 := inBand 10000 100000
theorem rule_ff8081819150458d019196a5c98d20a9 (fen : Nat) :
    fine_ff8081819150458d019196a5c98d20a9 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819150458d019196a5c98d20a9 9999, fine_ff8081819150458d019196a5c98d20a9 10000, fine_ff8081819150458d019196a5c98d20a9 100000, fine_ff8081819150458d019196a5c98d20a9 100001) =
    (false, true, true, false) := by decide

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文
第二十七条　违反本条例第二十一条规定的，由虹山湖公园管理机构或者有关行政主管部门责令改正，限期恢复原状，没收违法所得，可以处一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081819ff54ab801a060e176b273dc := inBand 10000 50000
theorem rule_ff8081819ff54ab801a060e176b273dc (fen : Nat) :
    fine_ff8081819ff54ab801a060e176b273dc fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54ab801a060e176b273dc 9999, fine_ff8081819ff54ab801a060e176b273dc 10000, fine_ff8081819ff54ab801a060e176b273dc 50000, fine_ff8081819ff54ab801a060e176b273dc 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
