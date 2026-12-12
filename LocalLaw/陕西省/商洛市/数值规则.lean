import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文
第十八条　业主大会筹备组人数应当为单数，其中业主代表人数不低于筹备组人数的二分之一。由业主代表、镇人民政府或者街道办事处、社区党组织、建设单位、居民委员会或者村民委员会等代表组成。
业主大会筹备组组长由镇人民政府或者街道办事处工作人员担任，业主代表由业主推选产生；业主推选不能达成共同意见的，可以由社区党组织推荐产生。
业主大会筹备组应当自成立之日起七日内，将筹备组成员名单在物业服务区域内显著位置公示。业主对筹备组成员有异议的，由镇人民政府或者街道办事处协调解决。
业主大会筹备组正式开展筹备工作前，物业管理行政主管部门及镇人民政府或者街道办事处应当对筹备组成员进行物业管理相关知识的培训。
期限余量 · 「自成立之日起七日内」
-/
def left_ff80818199e72c4f019a2997df740558 := remaining .day 7
theorem rule_ff80818199e72c4f019a2997df740558 (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a2997df740558 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818199e72c4f019a2997df740558 .day 6, left_ff80818199e72c4f019a2997df740558 .day 7, left_ff80818199e72c4f019a2997df740558 .day 8, left_ff80818199e72c4f019a2997df740558 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文
第三十七条　  本条例施行前，饲养犬只种类和数量不符合本条例规定的，养犬人应当自本条例施行之日起六十日内自行处置。逾期未处置的，按照本条例第二十六条、第二十七条规定处理。
期限余量 · 「自本条例施行之日起六十日内」
-/
def left_ff80818187c29b5001882903facf24f0 := remaining .day 60
theorem rule_ff80818187c29b5001882903facf24f0 (used : Nat) :
    (∃ r : Int, left_ff80818187c29b5001882903facf24f0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff80818187c29b5001882903facf24f0 .day 59, left_ff80818187c29b5001882903facf24f0 .day 60, left_ff80818187c29b5001882903facf24f0 .day 61, left_ff80818187c29b5001882903facf24f0 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市农村居民饮水安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feada332b1a8b
原文
第三十九条　违反本条例规定有下列行为之一，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，由县（区）以上人民政府水行政主管部门依据职权，责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；违反治安管理处罚条例的，由公安机关依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任：
（一）侵占、毁坏农村居民饮水安全工程等有关设施的；
（二）在农村居民饮水安全工程保护范围内，从事影响农村居民饮水安全工程运行和危害农村居民饮水安全工程安全的爆破、打井、采石、取土等活动的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819fad4019019feada332b1a8b := inBand 1000000 5000000
theorem rule_ff8081819fad4019019feada332b1a8b (fen : Nat) :
    fine_ff8081819fad4019019feada332b1a8b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819fad4019019feada332b1a8b 999999, fine_ff8081819fad4019019feada332b1a8b 1000000, fine_ff8081819fad4019019feada332b1a8b 5000000, fine_ff8081819fad4019019feada332b1a8b 5000001) =
    (false, true, true, false) := by decide

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文
第十五条　建设工程竣工后，建设单位应当按照有关规定，同时组织城市排水设施验收。城市排水设施竣工验收合格的，方可交付使用。未经验收或者验收不合格的城市排水设施，不得投入生产或者使用。
建设单位应当建立完整的排水设施相关档案资料。自竣工验收合格之日起十五日内，将竣工验收报告及相关资料报城市排水设施主管部门备案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff8081819fad31e2019feada49ad7fcf := remaining .day 15
theorem rule_ff8081819fad31e2019feada49ad7fcf (used : Nat) :
    (∃ r : Int, left_ff8081819fad31e2019feada49ad7fcf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819fad31e2019feada49ad7fcf .day 14, left_ff8081819fad31e2019feada49ad7fcf .day 15, left_ff8081819fad31e2019feada49ad7fcf .day 16, left_ff8081819fad31e2019feada49ad7fcf .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文
第七十条　违反本条例规定，擅自向社会发布重污染天气预报预警信息，构成违反治安管理行为的，由公安机关依法予以处罚。
违反本条例规定，拒不执行停止工地土石方作业或者建筑物拆除施工等重污染天气应对措施的，由市、县（区）人民政府确定的监督管理部门处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8081819fad4019019feae26cc81ac9 := inBand 1000000 10000000
theorem rule_ff8081819fad4019019feae26cc81ac9 (fen : Nat) :
    fine_ff8081819fad4019019feae26cc81ac9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819fad4019019feae26cc81ac9 999999, fine_ff8081819fad4019019feae26cc81ac9 1000000, fine_ff8081819fad4019019feae26cc81ac9 10000000, fine_ff8081819fad4019019feae26cc81ac9 10000001) =
    (false, true, true, false) := by decide

/- 《商洛市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1
原文
第十七条　对违反条例第十三条规定，未经许可举办焰火晚会以及其他大型焰火燃放活动，或者焰火晚会以及其他大型焰火燃放活动作业单位和作业人员违反焰火燃放安全规程、燃放作业方案进行燃放作业的，由公安机关责令停止燃放，对责任单位处三万元以上五万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def fine_ff8081819fad31e2019feada5a687fd1 := inBand 3000000 5000000
theorem rule_ff8081819fad31e2019feada5a687fd1 (fen : Nat) :
    fine_ff8081819fad31e2019feada5a687fd1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff8081819fad31e2019feada5a687fd1 2999999, fine_ff8081819fad31e2019feada5a687fd1 3000000, fine_ff8081819fad31e2019feada5a687fd1 5000000, fine_ff8081819fad31e2019feada5a687fd1 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
