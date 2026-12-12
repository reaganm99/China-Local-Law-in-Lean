import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文
第十一条　城乡规划主管部门应当将绿地率纳入建设项目规划条件。建设项目绿地率应当达到下列标准：
（一）新建居住区不低于百分之三十，旧城改造居住区不低于百分之二十五；
（二）行政办公、公共文化设施、教育科研、体育等建设项目不低于百分之三十；
（三）医院、疗养院不低于百分之三十五；
（四）有大气、噪声污染的工矿企业，应当按照国家、省规定设立防护林带;
（五）道路、公路、铁路、江河两岸，应当按规划和技术规范进行绿化。
除前款规定外的其他建设项目的绿地率，国家、省已有规定的，从其规定。
比例下限 · 「不低于百分之二十五」
-/
def check_7d6264079e64_11 := fractionMin 25 100
theorem rule_7d6264079e64_11 (total part : Nat) :
    check_7d6264079e64_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 25 * total - 100 * part = 0 :=
  fraction_min_gap 25 100 total part
example : (check_7d6264079e64_11 100 24, check_7d6264079e64_11 100 25, check_7d6264079e64_11 100 26, check_7d6264079e64_11 0 0, check_7d6264079e64_11 100 101) =
    (false, true, true, false, false) := by decide

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文
第十四条　鼓励采用体现本市观花、观果特色的乔木、灌木用于绿化项目建设。采用乡土乔木树种的比例应当占建设项目绿地乔木树种总量的百分之六十以上；乔木、灌木覆盖率达百分之六十以上。人行道的乔木覆盖率不得低于百分之七十。
前款所称乡土乔木、灌木树种的具体名录，由市城市绿化主管部门拟定、公布。
比例下限 · 「不得低于百分之七十」
-/
def check_7d6264079e64_14 := fractionMin 70 100
theorem rule_7d6264079e64_14 (total part : Nat) :
    check_7d6264079e64_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_7d6264079e64_14 100 69, check_7d6264079e64_14 100 70, check_7d6264079e64_14 100 71, check_7d6264079e64_14 0 0, check_7d6264079e64_14 100 101) =
    (false, true, true, false, false) := by decide

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文
第十七条　城市绿化工程和建设项目的附属绿化工程竣工验收合格后，建设单位应当按照绿地养护技术规范与施工单位约定不少于一年的施工养护期。施工养护期内的绿化设施、树木花草养护由施工单位负责。
施工养护期满后，施工单位应当按照合同规定向建设单位移交城市绿化工程和建设项目的附属绿化工程及相关资料。
城市绿化工程和建设项目的附属绿化工程按照事权划分移交相应绿化管护单位。
数量下限 · 「不少于一年」
-/
def check_7d6264079e64_17 := floorMet 1
theorem rule_7d6264079e64_17 (actual : Nat) : check_7d6264079e64_17 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_7d6264079e64_17 0, check_7d6264079e64_17 1, check_7d6264079e64_17 2) = (false, true, true) := by decide

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文
第二十四条　城市绿化专项规划确定的城市绿化规划用地和已建城市绿地，任何单位和个人不得擅自占用。
因工程建设等特殊原因确需临时占用城市绿地的，应当经城市绿化主管部门同意，并按照有关规定办理临时用地手续，限期恢复原状。
临时占用城市绿地不得超过一年。因特殊需要超过一年的，应当重新办理审批手续。
临时占用城市绿地期满后，临时占用人应当按照规定的时间恢复城市绿地原状，并移交管护主体。
数量上限 · 「不得超过一年」
-/
def check_7d6264079e64_24 := ceilingMet 1
theorem rule_7d6264079e64_24 (actual : Nat) : check_7d6264079e64_24 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_7d6264079e64_24 0, check_7d6264079e64_24 1, check_7d6264079e64_24 2) = (true, true, false) := by decide

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文
第三十条　违反本条例第二十三条规定，擅自砍伐、移植树木，或者管护主体未补植树木的，由城市绿化主管部门责令停止违法行为，造成损失的，责令赔偿损失，并视其情节轻重给予批评教育或者并处赔偿金额的一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_7d6264079e64_30 := scaledBand 1 2
theorem rule_7d6264079e64_30 (base paid : Nat) :
    check_7d6264079e64_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_7d6264079e64_30 101 100, check_7d6264079e64_30 101 101, check_7d6264079e64_30 101 202, check_7d6264079e64_30 101 203, check_7d6264079e64_30 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
