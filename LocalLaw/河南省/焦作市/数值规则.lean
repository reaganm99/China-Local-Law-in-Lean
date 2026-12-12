import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文
第三十一条　开发建设单位应当自竣工验收备案手续办理完毕之日起三十日内，按照协议约定将校舍、场地和相关建设资料无偿移交给教育主管部门，并协助办理不动产登记手续。教育主管部门应当及时办理接收手续。
期限余量 · 「自竣工验收备案手续办理完毕之日起三十日内」
-/
def left_2c90e5b96c128b4c016c761af377094f := remaining .day 30
theorem rule_2c90e5b96c128b4c016c761af377094f (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016c761af377094f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96c128b4c016c761af377094f .day 29, left_2c90e5b96c128b4c016c761af377094f .day 30, left_2c90e5b96c128b4c016c761af377094f .day 31, left_2c90e5b96c128b4c016c761af377094f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《焦作市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484
原文
第六十三条　违反本条例第六十一条第一项规定，未取得旅行社业务经营许可从事经营性旅游业务的，由文化和旅游主管部门责令改正，没收违法所得，并处二万元以上十万元以下罚款，对有关责任人员，处五千元以上二万元以下罚款；违法所得十万元以上的，并处违法所得一倍以上五倍以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例第六十一条第二项规定，以尾随、阻拦、言语反复纠缠等方式招揽旅游者乘车、住宿、购物或者推销其他旅游项目，扰乱公共秩序的，由公安部门责令立即改正，处一百元以上五百元以下罚款。
违反本条例第六十一条第三项规定，组织游客逃票的，由公安机关依法处理。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808081752b7d43017670d7a6dd0484 := inBand 10000 50000
theorem rule_ff808081752b7d43017670d7a6dd0484 (fen : Nat) :
    fine_ff808081752b7d43017670d7a6dd0484 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808081752b7d43017670d7a6dd0484 9999, fine_ff808081752b7d43017670d7a6dd0484 10000, fine_ff808081752b7d43017670d7a6dd0484 50000, fine_ff808081752b7d43017670d7a6dd0484 50001) =
    (false, true, true, false) := by decide

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文
第三十五条　违反本条例第二十七条第一款规定，擅自在公园内举办活动的，责令立即改正；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081817bf35874017c178d804a3cfa := inBand 200000 1000000
theorem rule_ff8081817bf35874017c178d804a3cfa (fen : Nat) :
    fine_ff8081817bf35874017c178d804a3cfa fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081817bf35874017c178d804a3cfa 199999, fine_ff8081817bf35874017c178d804a3cfa 200000, fine_ff8081817bf35874017c178d804a3cfa 1000000, fine_ff8081817bf35874017c178d804a3cfa 1000001) =
    (false, true, true, false) := by decide

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文
第四十一条　违反本条例第十六条规定，擅自移动、毁损、破坏保护区域标志、标识和保护设施的，由生态环境主管部门责令改正，限期恢复原状，可以处二百元以上五百元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def fine_ff8081819ff541ea01a06f31ab9d54d7 := inBand 20000 50000
theorem rule_ff8081819ff541ea01a06f31ab9d54d7 (fen : Nat) :
    fine_ff8081819ff541ea01a06f31ab9d54d7 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081819ff541ea01a06f31ab9d54d7 19999, fine_ff8081819ff541ea01a06f31ab9d54d7 20000, fine_ff8081819ff541ea01a06f31ab9d54d7 50000, fine_ff8081819ff541ea01a06f31ab9d54d7 50001) =
    (false, true, true, false) := by decide

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文
第三十六条　建设工程竣工验收前，建设单位或者个人应当提出规划土地核实申请。自然资源和规划主管部门应当自受理申请之日起十个工作日内进行核实。对符合要求的，出具建设工程规划土地核实意见确认书。
期限余量 · 「自然资源和规划主管部门应当自受理申请之日起十个工作日内」
-/
def left_ff8081819dba0be4019dbd47160207f9 := remaining .workday 10
theorem rule_ff8081819dba0be4019dbd47160207f9 (used : Nat) :
    (∃ r : Int, left_ff8081819dba0be4019dbd47160207f9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819dba0be4019dbd47160207f9 .workday 9, left_ff8081819dba0be4019dbd47160207f9 .workday 10, left_ff8081819dba0be4019dbd47160207f9 .workday 11, left_ff8081819dba0be4019dbd47160207f9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文
第四十九条　违反本条例第三十八条第二款规定的，由市容环境卫生行政主管部门责令停止违法经营，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8081819ff54a6401a06f346edf2361 := inBand 500000 3000000
theorem rule_ff8081819ff54a6401a06f346edf2361 (fen : Nat) :
    fine_ff8081819ff54a6401a06f346edf2361 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081819ff54a6401a06f346edf2361 499999, fine_ff8081819ff54a6401a06f346edf2361 500000, fine_ff8081819ff54a6401a06f346edf2361 3000000, fine_ff8081819ff54a6401a06f346edf2361 3000001) =
    (false, true, true, false) := by decide

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文
第三十五条　违反本条例第二十二条第五项规定的，责令限
期改正，逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_2c90e5ba65c68cf70167f93eb7fe6bd0 := inBand 200000 1000000
theorem rule_2c90e5ba65c68cf70167f93eb7fe6bd0 (fen : Nat) :
    fine_2c90e5ba65c68cf70167f93eb7fe6bd0 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167f93eb7fe6bd0 199999, fine_2c90e5ba65c68cf70167f93eb7fe6bd0 200000, fine_2c90e5ba65c68cf70167f93eb7fe6bd0 1000000, fine_2c90e5ba65c68cf70167f93eb7fe6bd0 1000001) =
    (false, true, true, false) := by decide

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文
第三十七条　违反本条例第十五条规定的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款，拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff8081819ff54ab801a06f2d986d45f1 := inBand 2000000 20000000
theorem rule_ff8081819ff54ab801a06f2d986d45f1 (fen : Nat) :
    fine_ff8081819ff54ab801a06f2d986d45f1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06f2d986d45f1 1999999, fine_ff8081819ff54ab801a06f2d986d45f1 2000000, fine_ff8081819ff54ab801a06f2d986d45f1 20000000, fine_ff8081819ff54ab801a06f2d986d45f1 20000001) =
    (false, true, true, false) := by decide

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文
第四十一条　违反本条例第十八条第二款规定，在工程竣工后未及时拆除施工围堰或者临时阻水设施的，由水行政主管部门责令限期拆除，恢复原状；逾期不拆除、不恢复原状的，强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a06f394ec95522 := inBand 1000000 10000000
theorem rule_ff8081819ff541ea01a06f394ec95522 (fen : Nat) :
    fine_ff8081819ff541ea01a06f394ec95522 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06f394ec95522 999999, fine_ff8081819ff541ea01a06f394ec95522 1000000, fine_ff8081819ff541ea01a06f394ec95522 10000000, fine_ff8081819ff541ea01a06f394ec95522 10000001) =
    (false, true, true, false) := by decide

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文
第五十五条　违反本条例第三十二条第三项规定，不具备相应资质条件的单位对厨余垃圾进行资源化、无害化处理的，由环境卫生主管部门责令改正，处十万元以上一百万元以下罚款，没收违法所得。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff8081819ff541ea01a06f374eff5505 := inBand 10000000 100000000
theorem rule_ff8081819ff541ea01a06f374eff5505 (fen : Nat) :
    fine_ff8081819ff541ea01a06f374eff5505 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06f374eff5505 9999999, fine_ff8081819ff541ea01a06f374eff5505 10000000, fine_ff8081819ff541ea01a06f374eff5505 100000000, fine_ff8081819ff541ea01a06f374eff5505 100000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
