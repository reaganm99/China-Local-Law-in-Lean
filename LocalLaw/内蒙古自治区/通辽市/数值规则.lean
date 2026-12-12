import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文
第九条　住宅小区公共休闲场地用电设施竣工后，建设单位应当组织设计单位、施工单位、监理单位、物业服务人、业主代表进行验收。验收不合格的，建设单位应当限期整改，整改完成后重新验收。
建设单位应当将用电设施的设计文件、施工记录、验收报告、产品合格证明、产权分界说明等资料，在验收合格后三十日内移交物业服务人。
建设单位应当在住宅小区交付使用时，将住宅小区公共休闲场地用电设施完整移交给物业服务人，移交双方应当办理书面移交手续，明确运行维护责任。
在保修范围和保修期限内发生质量问题的，由施工单位履行保修义务，并对造成的损失依法承担赔偿责任。
期限余量 · 「三十日内」
-/
def left_ff8081819ff54a6401a056f7c19a7a52 := remaining .day 30
theorem rule_ff8081819ff54a6401a056f7c19a7a52 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a056f7c19a7a52 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54a6401a056f7c19a7a52 .day 29, left_ff8081819ff54a6401a056f7c19a7a52 .day 30, left_ff8081819ff54a6401a056f7c19a7a52 .day 31, left_ff8081819ff54a6401a056f7c19a7a52 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文
第九条　城市供水设施和二次供水设施建设、改造工程竣工时，建设单位应当按照国家有关规定组织验收，验收时，应当通知城市供水单位参加，并于验收合格后十五日内将有关供水设施竣工验收资料报本级人民政府住房和城乡建设主管部门备案。未经验收或者验收不合格的，不得投入使用。
期限余量 · 「十五日内」
-/
def left_ff8081818c24da9e018caf3a10142526 := remaining .day 15
theorem rule_ff8081818c24da9e018caf3a10142526 (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018caf3a10142526 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818c24da9e018caf3a10142526 .day 14, left_ff8081818c24da9e018caf3a10142526 .day 15, left_ff8081818c24da9e018caf3a10142526 .day 16, left_ff8081818c24da9e018caf3a10142526 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文
第四十八条　违反本条例规定，有下列行为之一的，责令限期改正、清理或者拆除；逾期不改正、不清理或者不拆除的，依法清理拆除，处200元以上500元以下罚款：
（一）擅自在店外经营、作业、展示或者堆放商品；
（二）便民市场开办者未按照规定的时间、位置组织入市、撤市或者经营；
（三）未按照批准的位置、规格和期限设置大型户外广告；
（四）在依法设置或者施划的临时停车泊位上设置地桩、地锁或者其他障碍物；
（五）环境卫生作业单位将垃圾扫入或者倒入排水管网、绿化带等非指定地点；
（六）车辆带泥运行。
罚款区间 · 「200元以上500元以下罚款」
-/
def fine_ff80818198a7eafa0198cbcc5c4944d3 := inBand 20000 50000
theorem rule_ff80818198a7eafa0198cbcc5c4944d3 (fen : Nat) :
    fine_ff80818198a7eafa0198cbcc5c4944d3 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff80818198a7eafa0198cbcc5c4944d3 19999, fine_ff80818198a7eafa0198cbcc5c4944d3 20000, fine_ff80818198a7eafa0198cbcc5c4944d3 50000, fine_ff80818198a7eafa0198cbcc5c4944d3 50001) =
    (false, true, true, false) := by decide

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文
第十六条　城市排水管网及其配套的新建、改建、扩建工程，在工程覆土前，建设单位应当委托有资质的工程测量单位进行竣工测量，形成准确的竣工测量数据文件和竣工测量图。
城市排水设施建设工程竣工后，建设单位应当依法组织竣工验收，并通知排水主管部门参加。竣工验收合格的，方可交付使用，并自竣工验收合格之日起十五日内，将竣工验收报告、竣工测量图及相关资料报排水主管部门备案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff8081819ff54ab801a0570342383830 := remaining .day 15
theorem rule_ff8081819ff54ab801a0570342383830 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0570342383830 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819ff54ab801a0570342383830 .day 14, left_ff8081819ff54ab801a0570342383830 .day 15, left_ff8081819ff54ab801a0570342383830 .day 16, left_ff8081819ff54ab801a0570342383830 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通辽市城市行道树管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7
原文
第十四条　更换、移植、砍伐行道树的，按照下列权限审批，并在现场公示更换、移植、砍伐的原因、数量、审批机关及批准文号，接受公众监督：
（一）更换、移植、砍伐行道树不满五十株的，由旗县级人民政府城市绿化主管部门批准；其中纳入相对集中行政许可权的地区，由旗县级人民政府行政审批部门批准。审批部门应当自作出批准决定之日起七个工作日内，向市人民政府城市绿化主管部门备案；
（二）更换、移植、砍伐行道树五十株以上不满二百株的，由市人民政府城市绿化主管部门批准；
（三）更换、移植、砍伐行道树二百株以上的，由市人民政府城市绿化主管部门提出审核意见，报市人民政府批准。
移植、砍伐行道树五十株以上，或者涉及历史文化街区、重点商业区、大型居住区等区域的，城市绿化主管部门应当组织专家进行必要性和可行性论证并公开征求意见，必要时应当组织听证。
不得通过拆分株数、拆分批次、拆分区域等方式规避法定审批权限。
期限余量 · 「自作出批准决定之日起七个工作日内」
-/
def left_ff8081819cf9f588019dadad18bc01f7 := remaining .workday 7
theorem rule_ff8081819cf9f588019dadad18bc01f7 (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f588019dadad18bc01f7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819cf9f588019dadad18bc01f7 .workday 6, left_ff8081819cf9f588019dadad18bc01f7 .workday 7, left_ff8081819cf9f588019dadad18bc01f7 .workday 8, left_ff8081819cf9f588019dadad18bc01f7 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文
第二十五条　违反本条例第十七条规定，气象预报风速达到七级以上，进行土石方施工、拆迁施工、露天采矿和其他易产生扬尘作业的，按照监督管理职责，由相关主管部门责令改正，处1万元以上10万元以下罚款。
罚款区间 · 「1万元以上10万元以下罚款」
-/
def fine_ff8081819ff54ab801a0570166b03815 := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a0570166b03815 (fen : Nat) :
    fine_ff8081819ff54ab801a0570166b03815 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0570166b03815 999999, fine_ff8081819ff54ab801a0570166b03815 1000000, fine_ff8081819ff54ab801a0570166b03815 10000000, fine_ff8081819ff54ab801a0570166b03815 10000001) =
    (false, true, true, false) := by decide

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文
第二十二条　校外托管机构及其工作人员违反本条例第十六条第二项规定，以诱导方式向托管学生推销商品或者服务的，由市场监督管理部门责令改正，处1000元以上5000元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_ff80818199e72aa4019a29a343731138 := inBand 100000 500000
theorem rule_ff80818199e72aa4019a29a343731138 (fen : Nat) :
    fine_ff80818199e72aa4019a29a343731138 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818199e72aa4019a29a343731138 99999, fine_ff80818199e72aa4019a29a343731138 100000, fine_ff80818199e72aa4019a29a343731138 500000, fine_ff80818199e72aa4019a29a343731138 500001) =
    (false, true, true, false) := by decide

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文
第十二条　违反本条例规定，在保护区进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、探矿、开矿、采石、挖沙、取土、采挖林木等活动的单位和个人，由保护区管理机构没收违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施，并处以罚款。其中，对保护区造成破坏情节较轻的，处以300元以上1000元以下罚款；情节严重的，处以1000元以上3000元以下罚款；情节特别严重的，处以3000元以上1万元以下罚款。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def fine_ff808181927f0e7b0196618f7a9f1e02 := inBand 100000 300000
theorem rule_ff808181927f0e7b0196618f7a9f1e02 (fen : Nat) :
    fine_ff808181927f0e7b0196618f7a9f1e02 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808181927f0e7b0196618f7a9f1e02 99999, fine_ff808181927f0e7b0196618f7a9f1e02 100000, fine_ff808181927f0e7b0196618f7a9f1e02 300000, fine_ff808181927f0e7b0196618f7a9f1e02 300001) =
    (false, true, true, false) := by decide

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文
第十八条　违反本条例第十三条规定，未经批准或者同意，擅自摄影、摄像和录音的，市、旗县级文化和旅游主管部门给予警告，责令其改正，没收其违法获得的影像资料；情节严重的，处5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def fine_ff80818190734f1d0190952c593616d1 := inBand 500000 2000000
theorem rule_ff80818190734f1d0190952c593616d1 (fen : Nat) :
    fine_ff80818190734f1d0190952c593616d1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80818190734f1d0190952c593616d1 499999, fine_ff80818190734f1d0190952c593616d1 500000, fine_ff80818190734f1d0190952c593616d1 2000000, fine_ff80818190734f1d0190952c593616d1 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
