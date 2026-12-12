import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文
第二十三条　法规经市人民代表大会或者常务委员会通过后，应当在十五日内按照规定报请省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_4028abcc612777930161282bcf466ed8 := remaining .day 15
theorem rule_4028abcc612777930161282bcf466ed8 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282bcf466ed8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161282bcf466ed8 .day 14, left_4028abcc612777930161282bcf466ed8 .day 15, left_4028abcc612777930161282bcf466ed8 .day 16, left_4028abcc612777930161282bcf466ed8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文
第二十七条　实行信用信息异议处理和信用修复机制。有关单位对市场主体提出异议的信用信息，经核查属实的，应当在一个工作日内作出处理。鼓励市场主体通过主动履行义务、纠正失信行为、消除不利影响等方式，修复自身信用。
期限余量 · 「一个工作日内」
-/
def left_ff808181927f0e7b01941b1917c26598 := remaining .workday 1
theorem rule_ff808181927f0e7b01941b1917c26598 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01941b1917c26598 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff808181927f0e7b01941b1917c26598 .workday 0, left_ff808181927f0e7b01941b1917c26598 .workday 1, left_ff808181927f0e7b01941b1917c26598 .workday 2, left_ff808181927f0e7b01941b1917c26598 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文
第十五条　城市管理执法人员有下列情形之一的，应当自行回避：
（一）是本案的当事人或者当事人的近亲属的；
（二）与本案有利害关系的；
（三）与本案当事人有其他关系，可能影响案件公正处理的。
有前款规定情形之一的，当事人有权申请回避，并说明理由。
对当事人提出的回避申请，城市管理行政执法部门应当在收到申请之日起三个工作日内作出决定并告知申请人。
期限余量 · 「三个工作日内」
-/
def left_ff808081752b7d430176cc507b69534b := remaining .workday 3
theorem rule_ff808081752b7d430176cc507b69534b (used : Nat) :
    (∃ r : Int, left_ff808081752b7d430176cc507b69534b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff808081752b7d430176cc507b69534b .workday 2, left_ff808081752b7d430176cc507b69534b .workday 3, left_ff808081752b7d430176cc507b69534b .workday 4, left_ff808081752b7d430176cc507b69534b .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文
第二十七条　违反本条例第二十三条第一款规定，擅自砍伐城市树木的，由城市管理部门责令停止侵害，按照规定补植或者采取其他补救措施，可以并处每棵二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081818b6b8423018b848d1c31536e := inBand 200000 1000000
theorem rule_ff8081818b6b8423018b848d1c31536e (fen : Nat) :
    fine_ff8081818b6b8423018b848d1c31536e fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818b6b8423018b848d1c31536e 199999, fine_ff8081818b6b8423018b848d1c31536e 200000, fine_ff8081818b6b8423018b848d1c31536e 1000000, fine_ff8081818b6b8423018b848d1c31536e 1000001) =
    (false, true, true, false) := by decide

/- 《六安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760787f41237ad
原文
第三十六条　违反本条例第二十一条第三项规定，以私装地锁、地桩，堆放物品等方式占用公共停车位的，由城市管理部门或者公安机关责令改正，拒不改正的，处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_ff808081752b7d4301760787f41237ad := inBand 2000 20000
theorem rule_ff808081752b7d4301760787f41237ad (fen : Nat) :
    fine_ff808081752b7d4301760787f41237ad fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff808081752b7d4301760787f41237ad 1999, fine_ff808081752b7d4301760787f41237ad 2000, fine_ff808081752b7d4301760787f41237ad 20000, fine_ff808081752b7d4301760787f41237ad 20001) =
    (false, true, true, false) := by decide

/- 《六安市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e31900254537
原文
第十五条　违反本条例第五条第三款的规定，物业服务企业、宾馆、酒店等单位对服务区域或者责任区域内发生的违法燃放烟花爆竹行为，不劝阻或者劝阻无效后不举报的，由公安机关处一千元以上二千元以下的罚款。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def fine_2c90e5bb65c68cfd0167e31900254537 := inBand 100000 200000
theorem rule_2c90e5bb65c68cfd0167e31900254537 (fen : Nat) :
    fine_2c90e5bb65c68cfd0167e31900254537 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167e31900254537 99999, fine_2c90e5bb65c68cfd0167e31900254537 100000, fine_2c90e5bb65c68cfd0167e31900254537 200000, fine_2c90e5bb65c68cfd0167e31900254537 200001) =
    (false, true, true, false) := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文
第十三条　筹备组应当自成立之日起十五日内，将筹备组成员名单和工作职责在物业管理区域内显著位置公告，公告时间不得少于七日。业主对筹备组成员有异议的，由街道办事处、乡镇人民政府协调解决。
期限余量 · 「自成立之日起十五日内」
-/
def left_ff808181842c261c018560d6fdb37ed8 := remaining .day 15
theorem rule_ff808181842c261c018560d6fdb37ed8 (used : Nat) :
    (∃ r : Int, left_ff808181842c261c018560d6fdb37ed8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181842c261c018560d6fdb37ed8 .day 14, left_ff808181842c261c018560d6fdb37ed8 .day 15, left_ff808181842c261c018560d6fdb37ed8 .day 16, left_ff808181842c261c018560d6fdb37ed8 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文
第二十二条　违反本条例第十二条第一款规定，未按照分类要求将生活垃圾投放至相应收集容器或者收集场所的，由生活垃圾分类监督管理部门责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8081819ff54ab801a08a1f1bed4cb9 := inBand 10000 100000
theorem rule_ff8081819ff54ab801a08a1f1bed4cb9 (fen : Nat) :
    fine_ff8081819ff54ab801a08a1f1bed4cb9 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a08a1f1bed4cb9 9999, fine_ff8081819ff54ab801a08a1f1bed4cb9 10000, fine_ff8081819ff54ab801a08a1f1bed4cb9 100000, fine_ff8081819ff54ab801a08a1f1bed4cb9 100001) =
    (false, true, true, false) := by decide

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文
第十七条　违反本条例第五条第三项规定，机房未安装空气调节器等通风、降温设施的，由市场监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f0e7b01932d7363a10250 := inBand 1000000 5000000
theorem rule_ff808181927f0e7b01932d7363a10250 (fen : Nat) :
    fine_ff808181927f0e7b01932d7363a10250 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b01932d7363a10250 999999, fine_ff808181927f0e7b01932d7363a10250 1000000, fine_ff808181927f0e7b01932d7363a10250 5000000, fine_ff808181927f0e7b01932d7363a10250 5000001) =
    (false, true, true, false) := by decide

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文
第三十一条　有下列行为之一的，由文化和旅游部门责令改正；造成严重损害的，处五万元以上二十万元以下罚款：
（一）违反本条例第十六条规定，在不属于文物保护单位或者烈士纪念设施的革命遗址遗迹的保护范围内进行工程建设，其工程设计方案未经相应文化和旅游部门同意，对革命遗址遗迹的历史风貌造成破坏的；
（二）违反本条例第十八条第二款规定，损坏或者擅自改建、扩建、迁移、拆除不属于文物保护单位或者烈士纪念设施的革命遗址遗迹的。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_ff80818182fddda501831c043f7f6f15 := inBand 5000000 20000000
theorem rule_ff80818182fddda501831c043f7f6f15 (fen : Nat) :
    fine_ff80818182fddda501831c043f7f6f15 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff80818182fddda501831c043f7f6f15 4999999, fine_ff80818182fddda501831c043f7f6f15 5000000, fine_ff80818182fddda501831c043f7f6f15 20000000, fine_ff80818182fddda501831c043f7f6f15 20000001) =
    (false, true, true, false) := by decide

/- 《六安市饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a1ea4b659b6
原文
第二十九条　违反本条例第十八条第二款规定，未按照河道采砂许可证载明的采砂方式作业造成水体污染的，由县级以上人民政府水行政主管部门责令停止违法行为，处二千元以上一万元以下的罚款；情节严重的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819ff541ea01a08a1ea4b659b6 := inBand 1000000 5000000
theorem rule_ff8081819ff541ea01a08a1ea4b659b6 (fen : Nat) :
    fine_ff8081819ff541ea01a08a1ea4b659b6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08a1ea4b659b6 999999, fine_ff8081819ff541ea01a08a1ea4b659b6 1000000, fine_ff8081819ff541ea01a08a1ea4b659b6 5000000, fine_ff8081819ff541ea01a08a1ea4b659b6 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
