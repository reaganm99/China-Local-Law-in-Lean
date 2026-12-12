import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文
第六十条　市人民代表大会及其常务委员会制定的地方性法规，应当自公布之日起七日内，由常务委员会将有关备案材料送省人民代表大会常务委员会。
期限余量 · 「自公布之日起七日内」
-/
def left_ff8081819aedd494019b59f348111ecc := remaining .day 7
theorem rule_ff8081819aedd494019b59f348111ecc (used : Nat) :
    (∃ r : Int, left_ff8081819aedd494019b59f348111ecc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819aedd494019b59f348111ecc .day 6, left_ff8081819aedd494019b59f348111ecc .day 7, left_ff8081819aedd494019b59f348111ecc .day 8, left_ff8081819aedd494019b59f348111ecc .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文
第二十三条　前期物业服务企业应当自物业承接查验完成之日起三十日内，持下列资料向房屋行政主管部门备案：
（一）前期物业服务合同；
（二）临时管理规约；
（三）物业承接查验协议；
（四）建设单位移交资料清单；
（五）查验、交接记录；
（六）其他有关承接查验资料。
期限余量 · 「自物业承接查验完成之日起三十日内」
-/
def left_ff808181798d809101799c26d4940681 := remaining .day 30
theorem rule_ff808181798d809101799c26d4940681 (used : Nat) :
    (∃ r : Int, left_ff808181798d809101799c26d4940681 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181798d809101799c26d4940681 .day 29, left_ff808181798d809101799c26d4940681 .day 30, left_ff808181798d809101799c26d4940681 .day 31, left_ff808181798d809101799c26d4940681 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文
第二十二条　公共停车场、经营性专用停车场、道路停车泊位的经营者应当自领取营业执照之日起十五日内，持相关材料向城市管理执法部门备案。
办理停车场备案手续需提供营业执照、经营地址、停车场权属证明、停车场平面示意图和方位图等材料。
备案事项发生变更的，经营者应当自变更之日起十日内到原备案机关变更备案信息。
期限余量 · 「自变更之日起十日内」
-/
def left_ff80818199e72d6e019a71e9cbbc04d6 := remaining .day 10
theorem rule_ff80818199e72d6e019a71e9cbbc04d6 (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e019a71e9cbbc04d6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818199e72d6e019a71e9cbbc04d6 .day 9, left_ff80818199e72d6e019a71e9cbbc04d6 .day 10, left_ff80818199e72d6e019a71e9cbbc04d6 .day 11, left_ff80818199e72d6e019a71e9cbbc04d6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文
第二十六条　城乡规划主管部门应当自受理选址申请之日起二十日内进行审查并作出决定。对符合规划要求的，核发选址意见书；对不符合规划要求的，不予核发并书面说明理由。
选址意见书有效期为二年。确需延期的，应当在期满前三十日内提出申请，符合原许可条件的，可以延期一年。
期限余量 · 「自受理选址申请之日起二十日内」
-/
def left_ff8081819ff54ab801a0329dcb160842 := remaining .day 20
theorem rule_ff8081819ff54ab801a0329dcb160842 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0329dcb160842 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819ff54ab801a0329dcb160842 .day 19, left_ff8081819ff54ab801a0329dcb160842 .day 20, left_ff8081819ff54ab801a0329dcb160842 .day 21, left_ff8081819ff54ab801a0329dcb160842 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文
第五十四条　城市管理主管部门应当与有关部门建立行政执法信息互通共享机制。城市管理主管部门查处违法行为，需要有关部门提供专业意见的，有关部门应当自收到协助函件之日起七个工作日内出具书面意见；情况复杂需要延期的，应当书面说明理由并明确答复期限。
期限余量 · 「自收到协助函件之日起七个工作日内」
-/
def left_ff8081819ff54ab801a0329e71ba084c := remaining .workday 7
theorem rule_ff8081819ff54ab801a0329e71ba084c (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0329e71ba084c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819ff54ab801a0329e71ba084c .workday 6, left_ff8081819ff54ab801a0329e71ba084c .workday 7, left_ff8081819ff54ab801a0329e71ba084c .workday 8, left_ff8081819ff54ab801a0329e71ba084c .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文
第三十条　城市绿化主管部门应当加强城市绿化的资源调查、监测，建立健全城市绿化管理信息系统。
下列城市绿化规划、建设、养护和管理等信息应当自形成或者批准之日起二十日内向社会公开：
（一）经依法批准或者批准修改的城市绿地系统规划；
（二）经依法划定或者调整的城市绿线；
（三）城市绿化行政许可条件、程序及依法作出的行政许可决定；
（四）城市绿化监督检查的情况及处理结果；
（五）其他依法应当公开的信息。
期限余量 · 「自形成或者批准之日起二十日内」
-/
def left_ff8081819ff541ea01a0329e9d201162 := remaining .day 20
theorem rule_ff8081819ff541ea01a0329e9d201162 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a0329e9d201162 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819ff541ea01a0329e9d201162 .day 19, left_ff8081819ff541ea01a0329e9d201162 .day 20, left_ff8081819ff541ea01a0329e9d201162 .day 21, left_ff8081819ff541ea01a0329e9d201162 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf9252b713e
原文
第四十八条　违反本条例第二十三条第四款规定，在河道内清洗机动车的，由生态环境主管部门责令停止违法行为，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808181927f093101941bf9252b713e := inBand 5000 20000
theorem rule_ff808181927f093101941bf9252b713e (fen : Nat) :
    fine_ff808181927f093101941bf9252b713e fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808181927f093101941bf9252b713e 4999, fine_ff808181927f093101941bf9252b713e 5000, fine_ff808181927f093101941bf9252b713e 20000, fine_ff808181927f093101941bf9252b713e 20001) =
    (false, true, true, false) := by decide

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文
第三十六条　违反本条例第十一条第四项规定，携带犬只出户未使用束犬绳（链）牵引的，由公安机关责令改正，拒不改正的，处五百元以上一千元以下罚款；未即时清除犬只粪便的，由城市管理部门责令予以清除，可以并处警告、五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081818c24df58018cae28738675b7 := inBand 5000 20000
theorem rule_ff8081818c24df58018cae28738675b7 (fen : Nat) :
    fine_ff8081818c24df58018cae28738675b7 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081818c24df58018cae28738675b7 4999, fine_ff8081818c24df58018cae28738675b7 5000, fine_ff8081818c24df58018cae28738675b7 20000, fine_ff8081818c24df58018cae28738675b7 20001) =
    (false, true, true, false) := by decide

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文
第二十条　电梯投入使用前或者投入使用后三十日内，电梯使用管理单位或者加装人应当向市场监督管理部门申请使用登记，取得使用登记证书。登记标志应当置于电梯的显著位置。
期限余量 · 「三十日内」
-/
def left_ff80818198a7eafa019936a885247a75 := remaining .day 30
theorem rule_ff80818198a7eafa019936a885247a75 (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa019936a885247a75 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818198a7eafa019936a885247a75 .day 29, left_ff80818198a7eafa019936a885247a75 .day 30, left_ff80818198a7eafa019936a885247a75 .day 31, left_ff80818198a7eafa019936a885247a75 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文
第三十二条　违反本条例第二十二条第二款规定，损坏或者擅自移动海绵城市设施警示标识标牌的，由城市管理部门责令限期改正；逾期未改正的，处二百元以上五百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8081818ba42296018bb19320145069 := inBand 20000 50000
theorem rule_ff8081818ba42296018bb19320145069 (fen : Nat) :
    fine_ff8081818ba42296018bb19320145069 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081818ba42296018bb19320145069 19999, fine_ff8081818ba42296018bb19320145069 20000, fine_ff8081818ba42296018bb19320145069 50000, fine_ff8081818ba42296018bb19320145069 50001) =
    (false, true, true, false) := by decide

/- 《孝感市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d037022c75d8e
原文
第十二条　电动自行车应当经公安机关交通管理部门登记，取得行驶证并悬挂号牌后，方可上道路行驶。
电动自行车所有人应当自购车之日起三十日内，向公安机关交通管理部门申请车辆登记。在申请办理登记期限届满前，可以凭购车发票或者其他合法来历凭证临时上道路行驶。
期限余量 · 「自行车所有人应当自购车之日起三十日内」
-/
def left_ff8081817cea682c017d037022c75d8e := remaining .day 30
theorem rule_ff8081817cea682c017d037022c75d8e (used : Nat) :
    (∃ r : Int, left_ff8081817cea682c017d037022c75d8e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817cea682c017d037022c75d8e .day 29, left_ff8081817cea682c017d037022c75d8e .day 30, left_ff8081817cea682c017d037022c75d8e .day 31, left_ff8081817cea682c017d037022c75d8e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《孝感市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0329eb79026b9
原文
第三十三条　违反本条例规定，在饮用水水源一级保护区内停靠与保护水源无关的船舶的，由交通运输主管部门责令驶离；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819ff54a6401a0329eb79026b9 := inBand 200000 1000000
theorem rule_ff8081819ff54a6401a0329eb79026b9 (fen : Nat) :
    fine_ff8081819ff54a6401a0329eb79026b9 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0329eb79026b9 199999, fine_ff8081819ff54a6401a0329eb79026b9 200000, fine_ff8081819ff54a6401a0329eb79026b9 1000000, fine_ff8081819ff54a6401a0329eb79026b9 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
