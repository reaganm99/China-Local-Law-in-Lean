import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文
第三十八条　违反本条例第十八条规定，在中小学校校园边界任意一点向外沿直线延伸二百米范围内燃放烟花爆竹的，由公安机关责令停止燃放，处一百元以上五百元以下罚款；构成违反治安管理行为的，依法给予治安管理处罚。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff808181857bc62f018594dfce542cd6 := inBand 10000 50000
theorem rule_ff808181857bc62f018594dfce542cd6 (fen : Nat) :
    fine_ff808181857bc62f018594dfce542cd6 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff808181857bc62f018594dfce542cd6 9999, fine_ff808181857bc62f018594dfce542cd6 10000, fine_ff808181857bc62f018594dfce542cd6 50000, fine_ff808181857bc62f018594dfce542cd6 50001) =
    (false, true, true, false) := by decide

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文
第七十二条　市人民代表大会及其常务委员会制定、修改、废止、解释的地方性法规，应当在批准后七个工作日内报省人民代表大会常务委员会备案。
常务委员会应当按要求提交备案所需材料，并同时报送相关电子文本。
期限余量 · 「七个工作日内」
-/
def left_ff808181927f0e7b0196a36d45192a79 := remaining .workday 7
theorem rule_ff808181927f0e7b0196a36d45192a79 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0196a36d45192a79 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181927f0e7b0196a36d45192a79 .workday 6, left_ff808181927f0e7b0196a36d45192a79 .workday 7, left_ff808181927f0e7b0196a36d45192a79 .workday 8, left_ff808181927f0e7b0196a36d45192a79 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文
第二十条　违反本规定，在松花江新发饮用水水源一级保护区内使用化肥的，由农业农村主管部门责令改正，对单位处五万元以上十万元以下的罚款；对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808181971b897301979a72e57a56e2 := inBand 100000 1000000
theorem rule_ff808181971b897301979a72e57a56e2 (fen : Nat) :
    fine_ff808181971b897301979a72e57a56e2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181971b897301979a72e57a56e2 99999, fine_ff808181971b897301979a72e57a56e2 100000, fine_ff808181971b897301979a72e57a56e2 1000000, fine_ff808181971b897301979a72e57a56e2 1000001) =
    (false, true, true, false) := by decide

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文
第二十七条　供水单位应当公示业务受理范围、办事程序、服务承诺，接受社会公众监督，建立投诉处理制度，并自受理投诉之日起5个工作日内进行处理，及时答复用户。
用户对供水单位的投诉处理有异议的，可以向城市供水行政主管部门或者其他相关行政管理部门投诉；城市供水行政主管部门或者相关行政管理部门应当自受理投诉之日起15日内作出处理，并向投诉人答复。
期限余量 · 「自受理投诉之日起15日内」
-/
def left_ff8081818c24e05b018d0acd229f39d9 := remaining .day 15
theorem rule_ff8081818c24e05b018d0acd229f39d9 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018d0acd229f39d9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818c24e05b018d0acd229f39d9 .day 14, left_ff8081818c24e05b018d0acd229f39d9 .day 15, left_ff8081818c24e05b018d0acd229f39d9 .day 16, left_ff8081818c24e05b018d0acd229f39d9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文
第三十六条　违反本条例第二十六条规定的，由城市公园行政主管部门依据相关法律、法规予以处罚；法律、法规没有规定的给予警告，并责令改正，拒不改正的，处以20元以上200元以下罚款。
罚款区间 · 「20元以上200元以下罚款」
-/
def fine_2c90e5bb681ce12801682749d2a00163 := inBand 2000 20000
theorem rule_2c90e5bb681ce12801682749d2a00163 (fen : Nat) :
    fine_2c90e5bb681ce12801682749d2a00163 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_2c90e5bb681ce12801682749d2a00163 1999, fine_2c90e5bb681ce12801682749d2a00163 2000, fine_2c90e5bb681ce12801682749d2a00163 20000, fine_2c90e5bb681ce12801682749d2a00163 20001) =
    (false, true, true, false) := by decide

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文
第五十二条　违反第三十七条第一款规定的，由市容环境主管部门责令改正，处以二百元以上五百元以下罚款；
违反第三十七条第二款规定的，由公安部门依照有关规定依法处理。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff808081736ba74201736ffd072a03ff := inBand 20000 50000
theorem rule_ff808081736ba74201736ffd072a03ff (fen : Nat) :
    fine_ff808081736ba74201736ffd072a03ff fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff808081736ba74201736ffd072a03ff 19999, fine_ff808081736ba74201736ffd072a03ff 20000, fine_ff808081736ba74201736ffd072a03ff 50000, fine_ff808081736ba74201736ffd072a03ff 50001) =
    (false, true, true, false) := by decide

/- 《绥化市小型农田水利设施建设与管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f
原文
第十七条　管护责任人应当对小型农田水利设施开展日常巡查和维护。
对巡查发现的沟渠堵塞、杂草淤积、设备轻微损坏等可自行处置的问题应当及时处置，并记录处置情况。
对巡查发现的小型农田水利设施严重损坏等无法自行处置的问题，可向所在地乡（镇）人民政府申请协调解决。自收到申请后，乡（镇）人民政府应当在十个工作日内进行现场核查并提出处理意见。
期限余量 · 「十个工作日内」
-/
def left_ff8081819bdff260019be9d148ef4e6f := remaining .workday 10
theorem rule_ff8081819bdff260019be9d148ef4e6f (used : Nat) :
    (∃ r : Int, left_ff8081819bdff260019be9d148ef4e6f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819bdff260019be9d148ef4e6f .workday 9, left_ff8081819bdff260019be9d148ef4e6f .workday 10, left_ff8081819bdff260019be9d148ef4e6f .workday 11, left_ff8081819bdff260019be9d148ef4e6f .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《绥化市规模以下畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014
原文
第二十条　违反本条例第十一条第一款规定，畜禽养殖专业户、畜禽养殖散户未及时收集、贮存和清运畜禽养殖废弃物的，由所在地乡（镇）人民政府或者街道办事处责令限期改正，并给予批评教育。
违反本条例规定，畜禽养殖专业户、畜禽养殖散户有第十六条禁止行为的，法律、法规已有法律责任规定的，从其规定。未有法律责任规定的，由所在地乡（镇）人民政府或者街道办事处责令限期改正；逾期拒不改正的，处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff808181927f0e7b019467bb0e5e6014 := inBand 20000 100000
theorem rule_ff808181927f0e7b019467bb0e5e6014 (fen : Nat) :
    fine_ff808181927f0e7b019467bb0e5e6014 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808181927f0e7b019467bb0e5e6014 19999, fine_ff808181927f0e7b019467bb0e5e6014 20000, fine_ff808181927f0e7b019467bb0e5e6014 100000, fine_ff808181927f0e7b019467bb0e5e6014 100001) =
    (false, true, true, false) := by decide

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文
第三十条　畜禽养殖场、养殖小区违反本条例第二十三条第四项规定的，由县级以上人民政府农业农村主管部门责令改正，处十万元以上一百万元以下的罚款。
个人违反本条例第二十三条第四项规定的，由县级以上人民政府农业农村主管部门责令改正，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff8080817703add201770536ead5080c := inBand 500000 5000000
theorem rule_ff8080817703add201770536ead5080c (fen : Nat) :
    fine_ff8080817703add201770536ead5080c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8080817703add201770536ead5080c 499999, fine_ff8080817703add201770536ead5080c 500000, fine_ff8080817703add201770536ead5080c 5000000, fine_ff8080817703add201770536ead5080c 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
