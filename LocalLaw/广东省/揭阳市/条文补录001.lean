import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文
第四十七条　违反本条例第二十九条第一项、第二项规定，在历史文化街区、历史建筑、历史风貌区保护范围内占用揭阳古城保护规划确定保留的园林绿地、河湖水系、道路等，或者修建生产和储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等的，由市人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，市人民政府城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五十万元以上一百万元以下的罚款，对个人并处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十九条第三项规定，在历史建筑上刻划、涂污的，由市人民政府城乡规划主管部门责令恢复原状或者采取其他补救措施，并处五十元的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_be9b879c95b4_47 := inBand 50000000 100000000
theorem rule_be9b879c95b4_47 (fen : Nat) :
    check_be9b879c95b4_47 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_be9b879c95b4_47 49999999, check_be9b879c95b4_47 50000000, check_be9b879c95b4_47 100000000, check_be9b879c95b4_47 100000001) =
    (false, true, true, false) := by decide

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文
第四十八条　违反本条例第三十条第一款规定，未经批准对历史建筑进行外部修缮装饰、添加设施或者改变历史建筑的结构、使用性质的，由市人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，市人民政府城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_be9b879c95b4_48 := inBand 5000000 10000000
theorem rule_be9b879c95b4_48 (fen : Nat) :
    check_be9b879c95b4_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_be9b879c95b4_48 4999999, check_be9b879c95b4_48 5000000, check_be9b879c95b4_48 10000000, check_be9b879c95b4_48 10000001) =
    (false, true, true, false) := by decide

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文
第四十九条　违反本条例第三十一条第一款规定，损坏或者擅自迁移、拆除纳入保护名录的历史建筑的，由市人民政府城乡规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，市人民政府城乡规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_be9b879c95b4_49 := inBand 20000000 50000000
theorem rule_be9b879c95b4_49 (fen : Nat) :
    check_be9b879c95b4_49 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_be9b879c95b4_49 19999999, check_be9b879c95b4_49 20000000, check_be9b879c95b4_49 50000000, check_be9b879c95b4_49 50000001) =
    (false, true, true, false) := by decide

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文
第五十条　违反本条例第三十四条第二款规定，擅自设置、移动、涂改或者损毁保护标志的，由市人民政府城乡规划主管部门责令停止违法行为并限期改正，逾期不改正的，对单位处以一万元以上五万元以下的罚款，对个人处以一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_be9b879c95b4_50 := inBand 1000000 5000000
theorem rule_be9b879c95b4_50 (fen : Nat) :
    check_be9b879c95b4_50 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_be9b879c95b4_50 999999, check_be9b879c95b4_50 1000000, check_be9b879c95b4_50 5000000, check_be9b879c95b4_50 5000001) =
    (false, true, true, false) := by decide

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文
第五十二条　本条例自2019年8月1日起施行。
施行日 · 「本条例自2019年8月1日起施行。」
-/
def check_be9b879c95b4_52 := reached 20190801
theorem rule_be9b879c95b4_52 (d : Nat) (h : check_be9b879c95b4_52 d) (later : Nat) (le : d ≤ later) :
    check_be9b879c95b4_52 later := reached_later h le
example : ¬ check_be9b879c95b4_52 20190731 ∧ check_be9b879c95b4_52 20190801 := by
  unfold check_be9b879c95b4_52 reached
  decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第十三条　物业管理区域符合本条例第十二条第二项规定情形的，建设单位应当在三十日内书面报告物业所在地的乡镇人民政府（街道办事处），并在物业管理区域的显著位置公告三十日以上。
日数余量 · 「三十日内」
-/
def check_a0526a89e243_13 := remaining .day 30
theorem rule_a0526a89e243_13 (used : Nat) :
    (∃ r : Int, check_a0526a89e243_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a0526a89e243_13 .day 29, check_a0526a89e243_13 .day 30, check_a0526a89e243_13 .day 31, check_a0526a89e243_13 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第十四条　在接到业主书面要求之日起三十日内，县（市、区）人民政府住房城乡建设主管部门和乡镇人民政府（街道办事处）应当依法提供业务指导，并协助业主推荐产生业主大会筹备组中的业主代表。
日数余量 · 「三十日内」
-/
def check_a0526a89e243_14 := remaining .day 30
theorem rule_a0526a89e243_14 (used : Nat) :
    (∃ r : Int, check_a0526a89e243_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a0526a89e243_14 .day 29, check_a0526a89e243_14 .day 30, check_a0526a89e243_14 .day 31, check_a0526a89e243_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第十五条　业主大会筹备组的人员组成、工作要求以及工作职责等按照《广东省物业管理条例》的相关规定执行。
业主大会筹备组的组长由乡镇人民政府（街道办事处）代表担任。
业主大会筹备组中的业主代表可以由五名以上业主联名推荐，也可以由乡镇人民政府（街道办事处）组织业主联名推荐；业主代表按照联名推荐的业主人数多少进行确定。
业主大会筹备组成员名单和简历，应当自业主大会筹备组成立之日起七日内在物业管理区域的显著位置公示。业主对筹备组成员有异议的，由乡镇人民政府（街道办事处）协调解决。
建设单位未派员参加业主大会筹备组的，不影响筹备组的成立。
日数余量 · 「自业主大会筹备组成立之日起七日内」
-/
def check_a0526a89e243_15 := remaining .day 7
theorem rule_a0526a89e243_15 (used : Nat) :
    (∃ r : Int, check_a0526a89e243_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a0526a89e243_15 .day 6, check_a0526a89e243_15 .day 7, check_a0526a89e243_15 .day 8, check_a0526a89e243_15 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第二十条　业主大会会议表决结束后，应当形成书面文件，载明表决事项、同意票数、反对票数、弃权票数以及表决结果，并于会议结束之日起七日内在物业管理区域的显著位置予以公示，公示期不少于十五日。
业主委员会逾期未公示业主大会会议表决结果，或者公示内容不符合前款规定的，由乡镇人民政府（街道办事处）责令限期改正并向全体业主通告。
业主对业主大会会议表决结果有异议的，可以在表决结果公示期间实名以书面形式向乡镇人民政府（街道办事处）提出，由乡镇人民政府（街道办事处）核实处理，并答复异议提出人。经核实异议成立的，由乡镇人民政府（街道办事处）责令重新统计表决结果或者重新组织表决。
日数余量 · 「七日内」
-/
def check_a0526a89e243_20 := remaining .day 7
theorem rule_a0526a89e243_20 (used : Nat) :
    (∃ r : Int, check_a0526a89e243_20 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a0526a89e243_20 .day 6, check_a0526a89e243_20 .day 7, check_a0526a89e243_20 .day 8, check_a0526a89e243_20 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第二十四条　业主委员会应当自产生之日起三十日内，向物业所在地的县（市、区）人民政府住房城乡建设主管部门备案，按规定提交相关材料。
县（市、区）人民政府住房城乡建设主管部门应当自收到备案材料后五个工作日内发出备案回执，同时将备案回执和资料抄送乡镇人民政府（街道办事处）。
业主委员会凭备案回执，向公安机关申请刻制业主大会、业主委员会印章，依照有关规定开立业主大会银行账户，并按照业主大会议事规则的规定和业主大会的决定进行使用和管理。
管理规约、业主大会议事规则修改，或者业主委员会委员、候补委员更换的，业主委员会应当自变更之日起十五日内向原备案机关办理变更备案。
日数余量 · 「自产生之日起三十日内」
-/
def check_a0526a89e243_24 := remaining .day 30
theorem rule_a0526a89e243_24 (used : Nat) :
    (∃ r : Int, check_a0526a89e243_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_a0526a89e243_24 .day 29, check_a0526a89e243_24 .day 30, check_a0526a89e243_24 .day 31, check_a0526a89e243_24 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第二十五条　业主委员会会议应当按照业主大会议事规则的规定定期召开；经业主委员会主任或者三分之一以上业主委员会委员提议，可以召开业主委员会临时会议。
业主委员会应当于会议召开七日前，将会议议题告知所在地的村（居）民委员会，并在物业管理区域的显著位置公告。村（居）民委员会可以根据情况派员参加。
业主委员会会议应当有过半数委员出席，作出决定必须经全体委员过半数同意并签字确认。业主委员会会议作出的决定，应当自决定作出之日起七日内，在物业管理区域的显著位置公告，公告期不少于十日。
日数余量 · 「自决定作出之日起七日内」
-/
def check_a0526a89e243_25 := remaining .day 7
theorem rule_a0526a89e243_25 (used : Nat) :
    (∃ r : Int, check_a0526a89e243_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a0526a89e243_25 .day 6, check_a0526a89e243_25 .day 7, check_a0526a89e243_25 .day 8, check_a0526a89e243_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第二十九条　业主委员会应当及时将下列信息在物业管理区域的显著位置公示，并及时更新：
（一）业主委员会委员和专职工作人员名单、职责分工和联系方式；
（二）管理规约、业主大会议事规则；
（三）业主大会、业主委员会的决定；
（四）物业服务合同；
（五）业主大会、业主委员会每半年的工作经费收支情况和业主委员会委员工作津贴、专职工作人员报酬等费用情况；
（六）占用业主共有的道路、场地用于停放机动车的车位位置和数量；
（七）物业共用部位、共用设施设备以及住宅专项维修资金的使用情况；
（八）其他应当向业主公示的信息。
前款第一项内容应当长期公示，第二项至第八项内容公示时间不得少于九十日。前款规定的资料和信息有变更的，业主委员会应当自变更之日起七日内公布。
业主委员会未按照本条规定公布相关资料和信息的，由乡镇人民政府（街道办事处）责令其限期公布，并通告全体业主。
日数余量 · 「自变更之日起七日内」
-/
def check_a0526a89e243_29 := remaining .day 7
theorem rule_a0526a89e243_29 (used : Nat) :
    (∃ r : Int, check_a0526a89e243_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a0526a89e243_29 .day 6, check_a0526a89e243_29 .day 7, check_a0526a89e243_29 .day 8, check_a0526a89e243_29 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第三十条　有下列情形之一的，占物业管理区域业主总人数百分之十以上的业主可以联名向物业所在地的乡镇人民政府（街道办事处）提出书面要求，由乡镇人民政府（街道办事处）组织成立物业管理委员会：
（一）具备成立业主大会条件，经业主大会筹备组组织以及县（市、区）人民政府住房城乡建设主管部门和乡镇人民政府（街道办事处）指导后仍不能成立的；
（二）业主大会成立后，未能选举产生业主委员会，或者需要换届选举业主委员会，经县（市、区）人民政府住房城乡建设主管部门和乡镇人民政府（街道办事处）指导后仍不能选举产生的；
（三）出现委员缺额、集体辞职等情形，业主委员会无法履行职责需要重新选举，经县（市、区）人民政府住房城乡建设主管部门和乡镇人民政府（街道办事处）指导后仍不能选举产生的。
任一情形 · 「有下列情形之一的，占物业管理区域业主总人数百分之十以上的业主可以联名向物业所在地的乡镇人民政府（街道办事处）提出书面要求，由乡镇人民政府（街道办事处）组织成立物业管理委员会：」
-/
def check_a0526a89e243_30 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a0526a89e243_30 (x1 x2 x3 : Bool) :
    check_a0526a89e243_30 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a0526a89e243_30, and_assoc]
example : (check_a0526a89e243_30 false false false, check_a0526a89e243_30 false false true, check_a0526a89e243_30 true false false) =
    (false, true, true) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第三十五条　物业管理委员会会议由主任或者受主任委托的副主任召集和主持；经三分之一以上成员提议的，可以召开物业管理委员会临时会议。
物业管理委员会会议应当有过半数成员出席，作出决定应当经物业管理委员会全体成员过半数同意并签字确认。
物业管理委员会应当自作出决定之日起七日内，将会议情况和决定事项在物业管理区域的显著位置公告，公告期不少于十日。
公示期间，业主对物业管理委员会决定的事项有异议的，应当以书面形式实名提出，由所在地的乡镇人民政府（街道办事处）研究处理并作出答复。
日数余量 · 「自作出决定之日起七日内」
-/
def check_a0526a89e243_35 := remaining .day 7
theorem rule_a0526a89e243_35 (used : Nat) :
    (∃ r : Int, check_a0526a89e243_35 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_a0526a89e243_35 .day 6, check_a0526a89e243_35 .day 7, check_a0526a89e243_35 .day 8, check_a0526a89e243_35 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第三十六条　物业管理委员会应当自业主委员会选举产生之日起停止履行职责，并于十日内向业主委员会移交相关资料和财物，移交后自行解散。
日数余量 · 「十日内」
-/
def check_a0526a89e243_36 := remaining .day 10
theorem rule_a0526a89e243_36 (used : Nat) :
    (∃ r : Int, check_a0526a89e243_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_a0526a89e243_36 .day 9, check_a0526a89e243_36 .day 10, check_a0526a89e243_36 .day 11, check_a0526a89e243_36 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第三十八条　物业管理区域依法成立业主大会之前，建设单位应当通过公开招投标的方式选聘物业服务人提供前期物业服务，并签订书面的前期物业服务合同。投标人少于三个或者住宅小区总建筑面积小于五万平方米的，经县（市、区）人民政府住房城乡建设主管部门批准，可以采取协议方式选聘物业服务人。
物业服务人应当自前期物业服务合同签订之日起十五日内，将合同向物业所在地的县（市、区）人民政府住房城乡建设主管部门和乡镇人民政府（街道办事处）备案。
前期物业服务招标投标管理的具体办法，由市人民政府住房城乡建设主管部门制定公布。
日数余量 · 「自前期物业服务合同签订之日起十五日内」
-/
def check_a0526a89e243_38 := remaining .day 15
theorem rule_a0526a89e243_38 (used : Nat) :
    (∃ r : Int, check_a0526a89e243_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a0526a89e243_38 .day 14, check_a0526a89e243_38 .day 15, check_a0526a89e243_38 .day 16, check_a0526a89e243_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第四十四条　业主委员会应当与物业服务人依法签订物业服务合同，经业主大会同意，物业服务合同可以对公共收益的使用管理、物业服务人使用公共设施的要求等进行约定。
签订物业服务合同前，业主委员会应当将拟签订的物业服务合同文本等在物业管理区域的显著位置公示。
物业服务合同对全体业主具有法律约束力。物业服务合同签订后，业主有权进行查询。
物业服务人公开作出的有利于业主的服务承诺，为物业服务合同的组成部分。
物业服务合同签订之日起十五日内，物业服务人应当将物业服务合同向所在地的县（市、区）住房城乡建设主管部门和乡镇人民政府（街道办事处）备案。
日数余量 · 「十五日内」
-/
def check_a0526a89e243_44 := remaining .day 15
theorem rule_a0526a89e243_44 (used : Nat) :
    (∃ r : Int, check_a0526a89e243_44 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a0526a89e243_44 .day 14, check_a0526a89e243_44 .day 15, check_a0526a89e243_44 .day 16, check_a0526a89e243_44 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第六十五条　建设单位违反本条例规定，有下列行为之一的，由有关主管部门按照下列规定予以处罚：
（一）违反本条例第十三条规定，建设单位未向物业所在地的乡镇人民政府（街道办事处）报告并在物业管理区域公告的，由市、县（市、区）人民政府住房城乡建设主管部门责令限期改正；逾期不改正的，可以处五万元以下的罚款；
（二）违反本条例第三十八条第一款规定，建设单位未通过招投标的方式选聘物业服务人或者未经批准，擅自采用协议方式选聘物业服务人的，由市、县（市、区）人民政府住房城乡建设主管部门责令限期改正，给予警告，可以并处五万元以上十万元以下的罚款；
（三）违反本条例第四十一条第一款规定，建设单位不移交有关资料的，由市、县（市、区）人民政府住房城乡建设主管部门责令限期改正；逾期仍不移交有关资料的，作为不良经营行为予以通报，并处一万元以上十万元以下的罚款。
任一情形 · 「建设单位违反本条例规定，有下列行为之一的，由有关主管部门按照下列规定予以处罚：」
-/
def check_a0526a89e243_65 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a0526a89e243_65 (x1 x2 x3 : Bool) :
    check_a0526a89e243_65 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a0526a89e243_65, and_assoc]
example : (check_a0526a89e243_65 false false false, check_a0526a89e243_65 false false true, check_a0526a89e243_65 true false false) =
    (false, true, true) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第六十六条　违反本条例规定，物业服务人有下列情形之一的，由有关主管部门按照下列规定予以处罚：
（一）违反本条例第三十八条第二款规定，物业服务人未进行前期物业服务合同备案的，由市、县（市、区）人民政府住房城乡建设主管部门责令限期改正；逾期未改正的，处一万元的罚款；
（二）违反本条例第五十一条规定，物业服务人不移交物业承接查验有关资料的，由市、县（市、区）人民政府住房城乡建设主管部门责令限期改正；逾期仍不移交有关资料的，作为不良经营行为予以通报，并处一万元以上十万元以下的罚款；
（三）违反本条例第五十四条规定，物业服务人擅自利用物业共用部位、共用设施设备进行经营活动的，由市、县（市、区）人民政府住房城乡建设主管部门责令限期改正，给予警告，对个人并处一千元以上一万元以下的罚款，对单位并处五万元以上二十万元以下的罚款；所得收益，用于物业管理区域内物业共用部位、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
任一情形 · 「违反本条例规定，物业服务人有下列情形之一的，由有关主管部门按照下列规定予以处罚：」
-/
def check_a0526a89e243_66 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_a0526a89e243_66 (x1 x2 x3 : Bool) :
    check_a0526a89e243_66 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_a0526a89e243_66, and_assoc]
example : (check_a0526a89e243_66 false false false, check_a0526a89e243_66 false false true, check_a0526a89e243_66 true false false) =
    (false, true, true) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第六十七条　违反本条例第六十二条第一款规定，由有关主管部门按照下列规定予以处罚；给他人造成损害的，依法承担民事责任，构成犯罪的，依法追究刑事责任：
（一）违反第一项规定的，由市、县（市、区）人民政府住房城乡建设主管部门责令限期改正，处五万元以上十万元以下的罚款；
（二）违反第三项规定的，由市、县（市、区）人民政府住房城乡建设主管部门责令限期拆除，并对业主、物业使用人处一千元以上五千元以下的罚款，对装饰装修企业处五千元以上五万元以下的罚款；
（三）违反第二项、第四项、第五项规定的，由市、县（市、区）人民政府城乡规划主管部门依照有关法律法规的规定查处；
（四）违反第六项、第七项规定的，由市、县（市、区）人民政府住房城乡建设主管部门责令限期改正，给予警告；对个人可以处一万元以下的罚款，对单位可以处二十万元以下的罚款；
（五）违反第八项至第十六项规定的，由相关主管部门依法查处。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_a0526a89e243_67 := inBand 5000000 10000000
theorem rule_a0526a89e243_67 (fen : Nat) :
    check_a0526a89e243_67 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a0526a89e243_67 4999999, check_a0526a89e243_67 5000000, check_a0526a89e243_67 10000000, check_a0526a89e243_67 10000001) =
    (false, true, true, false) := by decide

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文
第六十九条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_a0526a89e243_69 := reached 20231101
theorem rule_a0526a89e243_69 (d : Nat) (h : check_a0526a89e243_69 d) (later : Nat) (le : d ≤ later) :
    check_a0526a89e243_69 later := reached_later h le
example : ¬ check_a0526a89e243_69 20231031 ∧ check_a0526a89e243_69 20231101 := by
  unfold check_a0526a89e243_69 reached
  decide

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文
第二十一条　公共停车场经营者应当根据公安机关等相关部门的规定实施停车场的智能化建设，并依托信息化手段集中管理相关停车信息。
公共停车场经营者应当在停车场投入使用之日起十日内，向所在地的县（市、区）人民政府公安机关交通管理部门报送停车场的名称、位置、经营者名称或者姓名、车位数量、收费标准等信息，并按照公安机关交通管理部门指引配建停车信息管理系统，经调试合格后接入全市停车信息系统。
鼓励前款规定以外的其他非经营性公共停车场，配建停车信息管理系统，并将停车数据信息接入全市停车信息系统。
日数余量 · 「十日内」
-/
def check_218ae6f58736_21 := remaining .day 10
theorem rule_218ae6f58736_21 (used : Nat) :
    (∃ r : Int, check_218ae6f58736_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_218ae6f58736_21 .day 9, check_218ae6f58736_21 .day 10, check_218ae6f58736_21 .day 11, check_218ae6f58736_21 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文
第三十九条　禁止在道路临时停车泊位实施下列行为：
（一）以设置地桩、地锁或者其他障碍物等方式违规占用停车泊位，阻挠、妨碍他人使用停车泊位；
（二）违规占用无障碍停车泊位；
（三）在限制时段的道路临时停车泊位，超出规定时间停放机动车；
（四）法律、法规禁止的其他行为。
禁止行为 · 「禁止在道路临时停车泊位实施下列行为：」
-/
def check_218ae6f58736_39 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_218ae6f58736_39 (x1 x2 x3 x4 : Bool) :
    check_218ae6f58736_39 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_218ae6f58736_39, and_assoc]
example : (check_218ae6f58736_39 false false false false, check_218ae6f58736_39 false false false true, check_218ae6f58736_39 true false false false) =
    (false, true, true) := by decide

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文
第四十四条　违反本条例第十九条第一项至第三项的规定，公共停车场的经营者未履行规定义务的，由市、县（市、区）人民政府城市管理和综合执法部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款。
违反本条例第十九条第五项的规定，公共停车场的经营者未按照规定确保停车场信息管理系统设施、设备正常运行并及时上传停车信息的，由市、县（市、区）人民政府公安机关交通管理部门按照前款规定予以处罚。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_218ae6f58736_44 := inBand 100000 500000
theorem rule_218ae6f58736_44 (fen : Nat) :
    check_218ae6f58736_44 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_218ae6f58736_44 99999, check_218ae6f58736_44 100000, check_218ae6f58736_44 500000, check_218ae6f58736_44 500001) =
    (false, true, true, false) := by decide

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文
第四十七条　违反本条例第三十三条的规定，实行收费的道路临时停车泊位的经营者，存在以下情形的，由有关部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款：
（一）未按照规定设置公示牌的，由市、县（市、区）人民政府城市管理和综合执法部门予以处罚；
（二）未按照规定确保停车场信息管理系统设施、设备正常运行并及时上传停车信息，或者未按照规定报送停车场信息、配建停车场信息管理系统并接入全市停车信息系统的，由市、县（市、区）人民政府公安机关交通管理部门予以处罚。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_218ae6f58736_47 := inBand 100000 500000
theorem rule_218ae6f58736_47 (fen : Nat) :
    check_218ae6f58736_47 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_218ae6f58736_47 99999, check_218ae6f58736_47 100000, check_218ae6f58736_47 500000, check_218ae6f58736_47 500001) =
    (false, true, true, false) := by decide

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文
第四十八条　违反本条例第三十九条第一项的规定，存在以下情形的，由有关部门责令限期改正；逾期不改正的，对单位处一千元以上五千元以下的罚款，对个人处一百元以上五百元以下的罚款：
（一）违规占用机动车道、非机动车道上的停车泊位，阻挠、妨碍他人使用停车泊位的，由市、县（市、区）人民政府公安机关交通管理部门予以处罚；
（二）违规占用人行道上的停车泊位，阻挠、妨碍他人使用停车泊位的，由市、县（市、区）人民政府城市管理和综合执法部门予以处罚。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def check_218ae6f58736_48 := inBand 100000 500000
theorem rule_218ae6f58736_48 (fen : Nat) :
    check_218ae6f58736_48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_218ae6f58736_48 99999, check_218ae6f58736_48 100000, check_218ae6f58736_48 500000, check_218ae6f58736_48 500001) =
    (false, true, true, false) := by decide

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文
第二十条　在全民义务植树活动中有下列情形之一，由市、县（市、区）人民政府按照国家有关规定给予表彰奖励：
（一）完成义务植树任务成绩显著的；
（二）管护树木、造林绿化设施成绩显著的；
（三）无偿提供义务植树资金或者种苗有突出贡献的；
（四）其他成绩显著或者突出贡献的。
任一情形 · 「在全民义务植树活动中有下列情形之一，由市、县（市、区）人民政府按照国家有关规定给予表彰奖励：」
-/
def check_1c6400d2e016_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_1c6400d2e016_20 (x1 x2 x3 x4 : Bool) :
    check_1c6400d2e016_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_1c6400d2e016_20, and_assoc]
example : (check_1c6400d2e016_20 false false false false, check_1c6400d2e016_20 false false false true, check_1c6400d2e016_20 true false false false) =
    (false, true, true) := by decide

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文
第二十二条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_1c6400d2e016_22 := reached 20250701
theorem rule_1c6400d2e016_22 (d : Nat) (h : check_1c6400d2e016_22 d) (later : Nat) (le : d ≤ later) :
    check_1c6400d2e016_22 later := reached_later h le
example : ¬ check_1c6400d2e016_22 20250630 ∧ check_1c6400d2e016_22 20250701 := by
  unfold check_1c6400d2e016_22 reached
  decide

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文
第三十五条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_83cae6f57241_35 := reached 20250301
theorem rule_83cae6f57241_35 (d : Nat) (h : check_83cae6f57241_35 d) (later : Nat) (le : d ≤ later) :
    check_83cae6f57241_35 later := reached_later h le
example : ¬ check_83cae6f57241_35 20250228 ∧ check_83cae6f57241_35 20250301 := by
  unfold check_83cae6f57241_35 reached
  decide

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文
第十七条　年度立法计划由主任会议通过并向社会公布。
年度立法计划应当在通过后十五日内抄送省人民代表大会常务委员会法制工作机构。
日数余量 · 「十五日内」
-/
def check_7c8889f3aa24_17 := remaining .day 15
theorem rule_7c8889f3aa24_17 (used : Nat) :
    (∃ r : Int, check_7c8889f3aa24_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7c8889f3aa24_17 .day 14, check_7c8889f3aa24_17 .day 15, check_7c8889f3aa24_17 .day 16, check_7c8889f3aa24_17 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文
第六十五条　市人民代表大会及其常务委员会制定的地方性法规，应当在通过后三十日内报省人民代表大会常务委员会批准。
报请批准地方性法规的报告应当同时提交法规文本及其说明，并提供相关资料。
修改地方性法规的，还应当提交修改前后的对照文本。
日数余量 · 「三十日内」
-/
def check_7c8889f3aa24_65 := remaining .day 30
theorem rule_7c8889f3aa24_65 (used : Nat) :
    (∃ r : Int, check_7c8889f3aa24_65 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7c8889f3aa24_65 .day 29, check_7c8889f3aa24_65 .day 30, check_7c8889f3aa24_65 .day 31, check_7c8889f3aa24_65 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文
第六十七条　市人民代表大会常务委员会应当在地方性法规公布后的十五日内将市人民代表大会常务委员会发布的公告、法规文本及其说明的纸质版本和电子版本报送省人民代表大会常务委员会，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
日数余量 · 「十五日内」
-/
def check_7c8889f3aa24_67 := remaining .day 15
theorem rule_7c8889f3aa24_67 (used : Nat) :
    (∃ r : Int, check_7c8889f3aa24_67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7c8889f3aa24_67 .day 14, check_7c8889f3aa24_67 .day 15, check_7c8889f3aa24_67 .day 16, check_7c8889f3aa24_67 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文
第七十三条　法规解释草案表决稿由主任会议提请市人民代表大会常务委员会全体会议表决，经市人民代表大会常务委员会全体组成人员的过半数通过后，由市人民代表大会常务委员会发布公告予以公布，并在解释作出后的十五日内报省人民代表大会常务委员会备案。
日数余量 · 「十五日内」
-/
def check_7c8889f3aa24_73 := remaining .day 15
theorem rule_7c8889f3aa24_73 (used : Nat) :
    (∃ r : Int, check_7c8889f3aa24_73 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7c8889f3aa24_73 .day 14, check_7c8889f3aa24_73 .day 15, check_7c8889f3aa24_73 .day 16, check_7c8889f3aa24_73 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文
第三十三条　违反本条例第十四条规定，建（构）筑物和其他设施不符合城市容貌标准的，由市容主管部门会同城市规划主管部门，责令有关单位和个人限期改造或者拆除；逾期未改造或者未拆除的，经县级以上人民政府批准，由市容主管部门或者城市规划主管部门组织强制拆除，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_08d869833df1_33 := inBand 50000 500000
theorem rule_08d869833df1_33 (fen : Nat) :
    check_08d869833df1_33 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_08d869833df1_33 49999, check_08d869833df1_33 50000, check_08d869833df1_33 500000, check_08d869833df1_33 500001) =
    (false, true, true, false) := by decide

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文
第三十八条　违反本条例第二十七条第一款和第二款规定，未经批准擅自在街道两侧和公共场地堆放物料，搭建建（构）筑物或者其他设施，影响市容的，由市容主管部门责令停止违法行为，限期清理、拆除或者采取其他补救措施，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_08d869833df1_38 := inBand 50000 500000
theorem rule_08d869833df1_38 (fen : Nat) :
    check_08d869833df1_38 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_08d869833df1_38 49999, check_08d869833df1_38 50000, check_08d869833df1_38 500000, check_08d869833df1_38 500001) =
    (false, true, true, false) := by decide

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文
第三十九条　违反本条例第二十八条规定，临街建（构）筑物和广场周边的商场、商店、餐馆等擅自超出门窗或者墙体外立面进行店外生产、作业、摆卖、摆放、展示、促销、宣传等活动的，由市容主管部门责令改正；拒不改正的，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_08d869833df1_39 := inBand 20000 200000
theorem rule_08d869833df1_39 (fen : Nat) :
    check_08d869833df1_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_08d869833df1_39 19999, check_08d869833df1_39 20000, check_08d869833df1_39 200000, check_08d869833df1_39 200001) =
    (false, true, true, false) := by decide

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文
第四十条　违反本条例第三十一条第四款规定，擅自占用城市道路、过街天桥、地下通道或者其他公共场地摆摊设点、兜售物品的，由市容主管部门责令改正；拒不改正的，处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def check_08d869833df1_40 := inBand 5000 20000
theorem rule_08d869833df1_40 (fen : Nat) :
    check_08d869833df1_40 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_08d869833df1_40 4999, check_08d869833df1_40 5000, check_08d869833df1_40 20000, check_08d869833df1_40 20001) =
    (false, true, true, false) := by decide

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文
第二十六条　违反本条例第十二条规定，施工单位未采取洒水、喷雾、覆盖等抑尘降尘措施的，由县级以上人民政府城市管理和综合执法、交通运输等部门按照职责责令改正，处五万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_0657ce3964f6_26 := inBand 5000000 10000000
theorem rule_0657ce3964f6_26 (fen : Nat) :
    check_0657ce3964f6_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_0657ce3964f6_26 4999999, check_0657ce3964f6_26 5000000, check_0657ce3964f6_26 10000000, check_0657ce3964f6_26 10000001) =
    (false, true, true, false) := by decide

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文
第二十七条　违反本条例第十三条规定，预拌混凝土生产单位未采取密闭或者半密闭、围挡、遮盖、清扫、洒水等防尘措施的，由县级以上人民政府环境保护主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_0657ce3964f6_27 := inBand 2000000 20000000
theorem rule_0657ce3964f6_27 (fen : Nat) :
    check_0657ce3964f6_27 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_0657ce3964f6_27 1999999, check_0657ce3964f6_27 2000000, check_0657ce3964f6_27 20000000, check_0657ce3964f6_27 20000001) =
    (false, true, true, false) := by decide

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文
第二十八条　违反本条例第十四条规定，运输垃圾、渣土、砂石、土方、灰浆等易产生扬尘物料的车辆，未采取密闭或者其他措施防止物料遗撒的，由县级以上人民政府交通运输主管部门责令改正，处一万元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def check_0657ce3964f6_28 := inBand 1000000 2000000
theorem rule_0657ce3964f6_28 (fen : Nat) :
    check_0657ce3964f6_28 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (check_0657ce3964f6_28 999999, check_0657ce3964f6_28 1000000, check_0657ce3964f6_28 2000000, check_0657ce3964f6_28 2000001) =
    (false, true, true, false) := by decide

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文
第二十九条　违反本条例第十五条规定，物料堆场未采取密闭、围挡、喷淋等抑尘防尘措施的，由县级以上人民政府环境保护等主管部门按照职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0657ce3964f6_29 := inBand 1000000 10000000
theorem rule_0657ce3964f6_29 (fen : Nat) :
    check_0657ce3964f6_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0657ce3964f6_29 999999, check_0657ce3964f6_29 1000000, check_0657ce3964f6_29 10000000, check_0657ce3964f6_29 10000001) =
    (false, true, true, false) := by decide

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文
第三十条　违反本条例第十七条规定，城市道路园林绿化单位未采取覆盖、洒水等降尘抑尘措施的，由县级以上人民政府城市绿化等主管部门按照职责责令改正，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_0657ce3964f6_30 := inBand 500000 3000000
theorem rule_0657ce3964f6_30 (fen : Nat) :
    check_0657ce3964f6_30 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_0657ce3964f6_30 499999, check_0657ce3964f6_30 500000, check_0657ce3964f6_30 3000000, check_0657ce3964f6_30 3000001) =
    (false, true, true, false) := by decide

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文
第三十一条　违反本条例第十九条规定，矿山企业未采取清扫、洒水等除尘防尘抑尘措施的，由县级以上人民政府国土资源主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_0657ce3964f6_31 := inBand 1000000 10000000
theorem rule_0657ce3964f6_31 (fen : Nat) :
    check_0657ce3964f6_31 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_0657ce3964f6_31 999999, check_0657ce3964f6_31 1000000, check_0657ce3964f6_31 10000000, check_0657ce3964f6_31 10000001) =
    (false, true, true, false) := by decide

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文
第三十三条　违反本条例第二十三条规定，以拒绝进入现场等方式拒不接受现场监督检查，或者在接受监督检查时弄虚作假的，由县级以上人民政府环境保护主管部门或者其他负有扬尘污染防治监督管理职责的部门责令改正，处二万元以上二十万元以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_0657ce3964f6_33 := inBand 2000000 20000000
theorem rule_0657ce3964f6_33 (fen : Nat) :
    check_0657ce3964f6_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_0657ce3964f6_33 1999999, check_0657ce3964f6_33 2000000, check_0657ce3964f6_33 20000000, check_0657ce3964f6_33 20000001) =
    (false, true, true, false) := by decide

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文
第三十五条　本条例自2017年5月1日起施行。
施行日 · 「本条例自2017年5月1日起施行。」
-/
def check_0657ce3964f6_35 := reached 20170501
theorem rule_0657ce3964f6_35 (d : Nat) (h : check_0657ce3964f6_35 d) (later : Nat) (le : d ≤ later) :
    check_0657ce3964f6_35 later := reached_later h le
example : ¬ check_0657ce3964f6_35 20170430 ∧ check_0657ce3964f6_35 20170501 := by
  unfold check_0657ce3964f6_35 reached
  decide

/- 《揭阳市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9522c59c2e9c
原文
第二十五条　本条例自2022年1月1日起施行。
施行日 · 「本条例自2022年1月1日起施行。」
-/
def check_2b20791d0025_25 := reached 20220101
theorem rule_2b20791d0025_25 (d : Nat) (h : check_2b20791d0025_25 d) (later : Nat) (le : d ≤ later) :
    check_2b20791d0025_25 later := reached_later h le
example : ¬ check_2b20791d0025_25 20211231 ∧ check_2b20791d0025_25 20220101 := by
  unfold check_2b20791d0025_25 reached
  decide

/- 《揭阳市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
原文
第十七条　有下列情形之一的，由公安机关责令停止燃放，处一百元以上五百元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚：
（一）违反本条例第七条、第八条规定，在禁止燃放的区域或者场所内燃放烟花爆竹的；
（二）违反本条例第九条规定，在禁止燃放的时间燃放烟花爆竹的；
（三）违反本条例第十二条第一款规定，不遵守安全燃放规定的。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def check_8d1266d5c659_17 := inBand 10000 50000
theorem rule_8d1266d5c659_17 (fen : Nat) :
    check_8d1266d5c659_17 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_8d1266d5c659_17 9999, check_8d1266d5c659_17 10000, check_8d1266d5c659_17 50000, check_8d1266d5c659_17 50001) =
    (false, true, true, false) := by decide

/- 《揭阳市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
原文
第二十一条　本条例自2021年6月1日起施行。
施行日 · 「本条例自2021年6月1日起施行。」
-/
def check_8d1266d5c659_21 := reached 20210601
theorem rule_8d1266d5c659_21 (d : Nat) (h : check_8d1266d5c659_21 d) (later : Nat) (le : d ≤ later) :
    check_8d1266d5c659_21 later := reached_later h le
example : ¬ check_8d1266d5c659_21 20210531 ∧ check_8d1266d5c659_21 20210601 := by
  unfold check_8d1266d5c659_21 reached
  decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文
第四十八条　违反本条例第十八条的规定，未在指定的地点分类投放生活垃圾，或者未按分类规定将体积较大的废弃物品预约处理或者投放到专门收集点的，由市、县（市、区）人民政府环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_f77949ce1559_48 := inBand 5000000 50000000
theorem rule_f77949ce1559_48 (fen : Nat) :
    check_f77949ce1559_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_f77949ce1559_48 4999999, check_f77949ce1559_48 5000000, check_f77949ce1559_48 50000000, check_f77949ce1559_48 50000001) =
    (false, true, true, false) := by decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文
第四十九条　违反本条例第二十条第一款的规定，单位擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾的，由市、县（市、区）人民政府环境卫生主管部门、生态环境主管部门、城镇排水主管部门按照职责分工责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾的，由市、县（市、区）人民政府环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_f77949ce1559_49 := inBand 10000000 100000000
theorem rule_f77949ce1559_49 (fen : Nat) :
    check_f77949ce1559_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_f77949ce1559_49 9999999, check_f77949ce1559_49 10000000, check_f77949ce1559_49 100000000, check_f77949ce1559_49 100000001) =
    (false, true, true, false) := by decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文
第五十条　违反本条例第二十六条第二项、第四项的规定，混合收集、运输已分类生活垃圾，或者在运输过程中滴漏污水的，由市、县（市、区）人民政府环境卫生主管部门责令限期改正，并处五万元以上五十万元以下的罚款。
违反本条例第二十六条第七项的规定，在生活垃圾收集完毕后不进行生活垃圾收集容器复位、保洁或者清扫作业场地的，由市、县（市、区）人民政府环境卫生主管部门责令限期改正，可以并处五千元以上三万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_f77949ce1559_50 := inBand 5000000 50000000
theorem rule_f77949ce1559_50 (fen : Nat) :
    check_f77949ce1559_50 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_f77949ce1559_50 4999999, check_f77949ce1559_50 5000000, check_f77949ce1559_50 50000000, check_f77949ce1559_50 50000001) =
    (false, true, true, false) := by decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文
第五十一条　违反本条例第二十七条第一款第二项的规定，产生、收集厨余垃圾的单位和其他生产经营者未将厨余垃圾交由具备相应资质条件的单位进行无害化处理的，由市、县（市、区）人民政府环境卫生主管部门责令改正，没收违法所得，并对单位处十万元以上一百万元以下的罚款，对个人处一百元以上五百元以下的罚款。
畜禽养殖场利用未经无害化处理的厨余垃圾饲喂畜禽的，由市、县（市、区）人民政府环境卫生主管部门责令改正，可以处十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_f77949ce1559_51 := inBand 10000000 100000000
theorem rule_f77949ce1559_51 (fen : Nat) :
    check_f77949ce1559_51 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_f77949ce1559_51 9999999, check_f77949ce1559_51 10000000, check_f77949ce1559_51 100000000, check_f77949ce1559_51 100000001) =
    (false, true, true, false) := by decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文
第五十二条　违反本条例第二十八条第二项的规定，生活垃圾处理单位未按照工程技术规范、操作规程、污染控制标准处理生活垃圾或者产生的废水、废气、废渣等的，由市、县（市、区）人民政府环境卫生、生态环境等主管部门根据职责分工责令限期整改，并处三万元以上十万元以下的罚款。法律、法规有处罚规定的，按照其规定处罚。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def check_f77949ce1559_52 := inBand 3000000 10000000
theorem rule_f77949ce1559_52 (fen : Nat) :
    check_f77949ce1559_52 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_f77949ce1559_52 2999999, check_f77949ce1559_52 3000000, check_f77949ce1559_52 10000000, check_f77949ce1559_52 10000001) =
    (false, true, true, false) := by decide

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文
第五十三条　违反本条例第三十六条的规定，擅自关闭、闲置、拆除生活垃圾处理设施、场所的单位，由市、县（市、区）人民政府环境卫生主管部门责令改正，没收违法所得，并处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_f77949ce1559_53 := inBand 10000000 100000000
theorem rule_f77949ce1559_53 (fen : Nat) :
    check_f77949ce1559_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_f77949ce1559_53 9999999, check_f77949ce1559_53 10000000, check_f77949ce1559_53 100000000, check_f77949ce1559_53 100000001) =
    (false, true, true, false) := by decide

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文
第十九条　在不可移动红色资源本体及其保护范围内，禁止下列行为：
（一）刻划、涂污、损坏红色资源；
（二）刻划、涂污、损毁或者擅自移动、拆除红色资源保护标志；
（三）生产、存储或者经营危害红色资源安全的爆炸性、易燃性、腐蚀性物品等；
（四）开展与红色资源环境氛围不相协调的经营、娱乐等活动；
（五）翻爬、骑坐等亵渎、损害红色资源形象的行为；
（六）法律、法规规定的其他可能破坏红色资源环境和危害红色资源安全的行为。 
禁止行为 · 「在不可移动红色资源本体及其保护范围内，禁止下列行为：」
-/
def check_07b05795941d_19 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_07b05795941d_19 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_07b05795941d_19 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_07b05795941d_19, and_assoc]
example : (check_07b05795941d_19 false false false false false false, check_07b05795941d_19 false false false false false true, check_07b05795941d_19 true false false false false false) =
    (false, true, true) := by decide

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文
第三十一条　本条例自2021年10月1日起施行。
施行日 · 「本条例自2021年10月1日起施行。」
-/
def check_07b05795941d_31 := reached 20211001
theorem rule_07b05795941d_31 (d : Nat) (h : check_07b05795941d_31 d) (later : Nat) (le : d ≤ later) :
    check_07b05795941d_31 later := reached_later h le
example : ¬ check_07b05795941d_31 20210930 ∧ check_07b05795941d_31 20211001 := by
  unfold check_07b05795941d_31 reached
  decide

/- 《揭阳市练江流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ab63d43c343b
原文
第十三条　本规定自2025年6月18日起施行。
施行日 · 「本规定自2025年6月18日起施行。」
-/
def check_7b6eb2075263_13 := reached 20250618
theorem rule_7b6eb2075263_13 (d : Nat) (h : check_7b6eb2075263_13 d) (later : Nat) (le : d ≤ later) :
    check_7b6eb2075263_13 later := reached_later h le
example : ¬ check_7b6eb2075263_13 20250617 ∧ check_7b6eb2075263_13 20250618 := by
  unfold check_7b6eb2075263_13 reached
  decide

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文
第四十四条　任何单位和个人有权举报破坏重点流域水环境的违法行为。县级以上人民政府生态环境主管部门应当向社会公布举报电话、电子邮箱等，明确受理范围和职责。
生态环境主管部门接到举报后，应当及时予以受理；对不属于本部门管辖的，应当及时移送有管辖权的部门，并将移送情况告知举报人；有权处理的部门应当在办理期限内依法予以核查处理，并在处理完毕后十五个工作日内回复举报人。有关部门应当对举报人信息予以保密，举报事项经查证属实的，可以对举报人给予表彰或者奖励。
工作日数余量 · 「十五个工作日内」
-/
def check_ff3fc6fe5f77_44 := remaining .workday 15
theorem rule_ff3fc6fe5f77_44 (used : Nat) :
    (∃ r : Int, check_ff3fc6fe5f77_44 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_ff3fc6fe5f77_44 .workday 14, check_ff3fc6fe5f77_44 .workday 15, check_ff3fc6fe5f77_44 .workday 16, check_ff3fc6fe5f77_44 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文
第四十七条　违反本条例第二十二条第一款规定，排水单位和个人向城镇排水设施以外排放污水的，由有管辖权的县级以上人民政府住房和城乡建设主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下的罚款，对个人处二万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十二条第二款规定，企业事业单位和其他生产经营者未按照污水排入排水管网许可证的要求排放污水的，由有管辖权的县级以上人民政府住房和城乡建设主管部门责令停止违法行为，限期改正，可以处五万元以下的罚款；造成严重后果的，吊销污水排入排水管网许可证，并处五万元以上五十万元以下的罚款，可以向社会予以通报；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第二十二条第三款规定，城镇污水集中处理设施的运营单位擅自停运城镇污水集中处理设施，未按照规定事先报告或者采取应急处理措施的，由有管辖权的县级以上人民政府住房和城乡建设主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_ff3fc6fe5f77_47 := inBand 10000000 20000000
theorem rule_ff3fc6fe5f77_47 (fen : Nat) :
    check_ff3fc6fe5f77_47 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_ff3fc6fe5f77_47 9999999, check_ff3fc6fe5f77_47 10000000, check_ff3fc6fe5f77_47 20000000, check_ff3fc6fe5f77_47 20000001) =
    (false, true, true, false) := by decide

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文
第四十八条　违反本条例第二十四条第三款规定，将雨水管网、污水管网相互混接的，由有管辖权的县级以上人民政府住房和城乡建设主管部门责令改正，处五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。将污水排入雨水管网的，由有管辖权的县级以上人民政府住房和城乡建设主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，对单位处十万元以上二十万元以下的罚款，对个人处二万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_ff3fc6fe5f77_48 := inBand 5000000 10000000
theorem rule_ff3fc6fe5f77_48 (fen : Nat) :
    check_ff3fc6fe5f77_48 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_ff3fc6fe5f77_48 4999999, check_ff3fc6fe5f77_48 5000000, check_ff3fc6fe5f77_48 10000000, check_ff3fc6fe5f77_48 10000001) =
    (false, true, true, false) := by decide

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文
第五十二条　本条例自2019年3月1日起施行。
施行日 · 「本条例自2019年3月1日起施行。」
-/
def check_ff3fc6fe5f77_52 := reached 20190301
theorem rule_ff3fc6fe5f77_52 (d : Nat) (h : check_ff3fc6fe5f77_52 d) (later : Nat) (le : d ≤ later) :
    check_ff3fc6fe5f77_52 later := reached_later h le
example : ¬ check_ff3fc6fe5f77_52 20190228 ∧ check_ff3fc6fe5f77_52 20190301 := by
  unfold check_ff3fc6fe5f77_52 reached
  decide

end LocalLaw.Supplement
