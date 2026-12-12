import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文
第四十五条　违反本条例第三十八条规定，建筑垃圾消纳场受纳工业垃圾、生活垃圾和有毒有害垃圾的，由城市市容和环境卫生主管部门责令限期改正，给予警告，处五千元以上一万元以下罚款；未实施分区作业并采取有效措施防治扬尘污染的，由生态环境等主管部门按照职责责令改正，并处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a0423da4dd5e16 := inBand 1000000 10000000
theorem rule_ff8081819ff541ea01a0423da4dd5e16 (fen : Nat) :
    fine_ff8081819ff541ea01a0423da4dd5e16 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0423da4dd5e16 999999, fine_ff8081819ff541ea01a0423da4dd5e16 1000000, fine_ff8081819ff541ea01a0423da4dd5e16 10000000, fine_ff8081819ff541ea01a0423da4dd5e16 10000001) =
    (false, true, true, false) := by decide

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文
第二十九条　违反本条例第二十一条规定，不按照国家、省和市养护技术规范和标准养护的，由城市绿化主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc6127779301612828ccd96b9a := inBand 100000 500000
theorem rule_4028abcc6127779301612828ccd96b9a (fen : Nat) :
    fine_4028abcc6127779301612828ccd96b9a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc6127779301612828ccd96b9a 99999, fine_4028abcc6127779301612828ccd96b9a 100000, fine_4028abcc6127779301612828ccd96b9a 500000, fine_4028abcc6127779301612828ccd96b9a 500001) =
    (false, true, true, false) := by decide

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文
第六十九条　违反本条例第十八条第一款规定，在安宁河干流和珍稀特有鱼类洄游的主要支流进行水电开发等影响河流自然流淌的工程建设活动的，由安宁河流域县级以上地方人民政府水行政主管部门责令停止违法行为，限期拆除相关设施，恢复原状，处十万元以上一百万元以下罚款；逾期不拆除的，依法强制拆除，所需费用由建设单位承担。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff8081818ba420dc018ba78d78680b19 := inBand 10000000 100000000
theorem rule_ff8081818ba420dc018ba78d78680b19 (fen : Nat) :
    fine_ff8081818ba420dc018ba78d78680b19 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081818ba420dc018ba78d78680b19 9999999, fine_ff8081818ba420dc018ba78d78680b19 10000000, fine_ff8081818ba420dc018ba78d78680b19 100000000, fine_ff8081818ba420dc018ba78d78680b19 100000001) =
    (false, true, true, false) := by decide

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文
第四十八条　违反本条例第二十五条规定，拒不遵守政府发布的禁火令的，由市、县（区）人民政府林业和草原行政主管部门责令停止违法行为，给予警告，对个人并处五百元以上三千元以下罚款，对单位并处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff808081752b7d430176928d1edb2149 := inBand 2000000 5000000
theorem rule_ff808081752b7d430176928d1edb2149 (fen : Nat) :
    fine_ff808081752b7d430176928d1edb2149 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff808081752b7d430176928d1edb2149 1999999, fine_ff808081752b7d430176928d1edb2149 2000000, fine_ff808081752b7d430176928d1edb2149 5000000, fine_ff808081752b7d430176928d1edb2149 5000001) =
    (false, true, true, false) := by decide

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文
第二十二条　违反本规定第十四条第一款规定的，由市、观音岩引水工程沿线县（区）水行政主管部门责令改正，可处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081817bdd7f8c017be8dd8fdd4895 := inBand 50000 200000
theorem rule_ff8081817bdd7f8c017be8dd8fdd4895 (fen : Nat) :
    fine_ff8081817bdd7f8c017be8dd8fdd4895 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081817bdd7f8c017be8dd8fdd4895 49999, fine_ff8081817bdd7f8c017be8dd8fdd4895 50000, fine_ff8081817bdd7f8c017be8dd8fdd4895 200000, fine_ff8081817bdd7f8c017be8dd8fdd4895 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
