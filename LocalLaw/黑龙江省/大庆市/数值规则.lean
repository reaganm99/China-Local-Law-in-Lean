import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文
第二十六条　市数据行政主管部门应当统筹建立健全公共数据校核纠错机制。
公共管理和服务机构应当依照本单位职责，建立公共数据校核纠错规则，提供纠错渠道。公共数据需求部门应当记录公共数据使用状态，发现公共数据不准确或者不完整的，应当及时向公共数据提供部门提出公共数据校核申请。公共数据提供部门应当自收到公共数据校核申请之日起10个工作日内予以核实、更正并反馈校核处理结果。
期限余量 · 「自收到公共数据校核申请之日起10个工作日内」
-/
def left_ff8081819cf9f6cf019d85d128b87aca := remaining .workday 10
theorem rule_ff8081819cf9f6cf019d85d128b87aca (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f6cf019d85d128b87aca .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081819cf9f6cf019d85d128b87aca .workday 9, left_ff8081819cf9f6cf019d85d128b87aca .workday 10, left_ff8081819cf9f6cf019d85d128b87aca .workday 11, left_ff8081819cf9f6cf019d85d128b87aca .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文
第二十八条　停车场经营者应当依法办理营业执照等手续，在停车场投入使用前十五日内向所在辖区的市、县城市管理部门备案，提供下列材料：
（一）营业执照和经营者身份信息；
（二）公共停车场、路内停车泊位的设施设备清单和平面示意图；
（三）经营管理制度和突发公共事件应急预案；
（四）场地使用权属材料；
（五）法律、法规规定的其他材料。
备案事项发生变更，或者因故停业、歇业等经营状态发生改变的，应当自发生变更或者改变之日起十五日内向原备案机关备案。
期限余量 · 「自发生变更或者改变之日起十五日内」
-/
def left_ff8080817703add2017705119d8b05be := remaining .day 15
theorem rule_ff8080817703add2017705119d8b05be (used : Nat) :
    (∃ r : Int, left_ff8080817703add2017705119d8b05be .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080817703add2017705119d8b05be .day 14, left_ff8080817703add2017705119d8b05be .day 15, left_ff8080817703add2017705119d8b05be .day 16, left_ff8080817703add2017705119d8b05be .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文
第十七条　违反本条例第八条规定的，由交通运输主管部门责令改正，没收专用或者相类似号牌、营运标识和设施设备，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff8081818bd2739d018bf0a78a777322 := inBand 500000 2000000
theorem rule_ff8081818bd2739d018bf0a78a777322 (fen : Nat) :
    fine_ff8081818bd2739d018bf0a78a777322 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081818bd2739d018bf0a78a777322 499999, fine_ff8081818bd2739d018bf0a78a777322 500000, fine_ff8081818bd2739d018bf0a78a777322 2000000, fine_ff8081818bd2739d018bf0a78a777322 2000001) =
    (false, true, true, false) := by decide

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文
第三十三条　违反本条例第二十五条第二项规定，擅自移动、拆除、损毁海绵城市设施的警示标识、监测预警装置的，由住房和城乡建设主管部门或者其他有关部门按照职责分工责令限期恢复或者采取其他补救措施；逾期不恢复或者未采取补救措施的，处二百元以上五百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff80818191d6169401920e266d0918e4 := inBand 20000 50000
theorem rule_ff80818191d6169401920e266d0918e4 (fen : Nat) :
    fine_ff80818191d6169401920e266d0918e4 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff80818191d6169401920e266d0918e4 19999, fine_ff80818191d6169401920e266d0918e4 20000, fine_ff80818191d6169401920e266d0918e4 50000, fine_ff80818191d6169401920e266d0918e4 50001) =
    (false, true, true, false) := by decide

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文
第二十条　筹备组应当自成立之日起九十日内完成筹备工作，组织召开首次业主大会会议。首次业主大会会议结束时，筹备组自动解散。
期限余量 · 「自成立之日起九十日内」
-/
def left_ff80818198a7eafa0198dfe8468c0477 := remaining .day 90
theorem rule_ff80818198a7eafa0198dfe8468c0477 (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198dfe8468c0477 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff80818198a7eafa0198dfe8468c0477 .day 89, left_ff80818198a7eafa0198dfe8468c0477 .day 90, left_ff80818198a7eafa0198dfe8468c0477 .day 91, left_ff80818198a7eafa0198dfe8468c0477 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文
第十七条　违反本条例第十一条规定，未按照规定时间经营的，由县级以上人民政府城市管理部门责令限期改正；逾期未改正的，处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_2c90e5bb6a291f86016b214a995119bc := inBand 5000 20000
theorem rule_2c90e5bb6a291f86016b214a995119bc (fen : Nat) :
    fine_2c90e5bb6a291f86016b214a995119bc fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5bb6a291f86016b214a995119bc 4999, fine_2c90e5bb6a291f86016b214a995119bc 5000, fine_2c90e5bb6a291f86016b214a995119bc 20000, fine_2c90e5bb6a291f86016b214a995119bc 20001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
