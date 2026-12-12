import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文
第二十九条　违反本条例规定，在固原北朝隋唐墓地保护范围和建设控制地带内，未经批准，进行建设工程或者爆破、钻探、挖掘等作业的，由原州区文物行政主管部门责令建设单位拆除违法建筑，恢复原状，造成严重后果的处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_2c90e5bb65c68cfd0167975f005e1ddb := inBand 5000000 50000000
theorem rule_2c90e5bb65c68cfd0167975f005e1ddb (fen : Nat) :
    fine_2c90e5bb65c68cfd0167975f005e1ddb fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167975f005e1ddb 4999999, fine_2c90e5bb65c68cfd0167975f005e1ddb 5000000, fine_2c90e5bb65c68cfd0167975f005e1ddb 50000000, fine_2c90e5bb65c68cfd0167975f005e1ddb 50000001) =
    (false, true, true, false) := by decide

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文
第十九条　违反本条例第十条第九项规定，餐饮服务从业人员未按规定佩戴清洁口罩的，由县级以上人民政府市场监督管理部门责令改正，对个体工商户处五十元罚款，对其他餐饮经营主体处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff80818189b5beeb018a0263fc4a613a := inBand 20000 100000
theorem rule_ff80818189b5beeb018a0263fc4a613a (fen : Nat) :
    fine_ff80818189b5beeb018a0263fc4a613a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80818189b5beeb018a0263fc4a613a 19999, fine_ff80818189b5beeb018a0263fc4a613a 20000, fine_ff80818189b5beeb018a0263fc4a613a 100000, fine_ff80818189b5beeb018a0263fc4a613a 100001) =
    (false, true, true, false) := by decide

/- 《固原市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652f0a96d02bc
原文
第十四条　未经许可举办焰火晚会以及其他大型焰火燃放活动的，由公安部门责令停止燃放，对责任单位处一万元以上五万元以下的罚款。 
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_2c90e5b965c6ae13016652f0a96d02bc := inBand 1000000 5000000
theorem rule_2c90e5b965c6ae13016652f0a96d02bc (fen : Nat) :
    fine_2c90e5b965c6ae13016652f0a96d02bc fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5b965c6ae13016652f0a96d02bc 999999, fine_2c90e5b965c6ae13016652f0a96d02bc 1000000, fine_2c90e5b965c6ae13016652f0a96d02bc 5000000, fine_2c90e5b965c6ae13016652f0a96d02bc 5000001) =
    (false, true, true, false) := by decide

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文
第三十八条　违反本条例，有下列行为之一的，由县（区）人民政府文化行政主管部门责令改正，给予警告，并处五十元以上二百元以下罚款：
（一）在红色文化遗址上及其附属设施上刻划、涂污或者张贴广告的；
（二）污损、损坏或者擅自移动、拆除保护标志的；
（三）在红色文化遗址保护范围内倾倒、焚烧垃圾或者其它废弃物的。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8080816f21a161016f36d6f28a64f3 := inBand 5000 20000
theorem rule_ff8080816f21a161016f36d6f28a64f3 (fen : Nat) :
    fine_ff8080816f21a161016f36d6f28a64f3 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8080816f21a161016f36d6f28a64f3 4999, fine_ff8080816f21a161016f36d6f28a64f3 5000, fine_ff8080816f21a161016f36d6f28a64f3 20000, fine_ff8080816f21a161016f36d6f28a64f3 20001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
