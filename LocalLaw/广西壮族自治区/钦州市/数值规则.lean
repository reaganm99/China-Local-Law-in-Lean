import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文
第二十条　政府投资建设的绿化工程养护期满之日起十个工作日内，建设单位应当依法组织竣工验收，并自验收合格之日起十五日内，将验收材料报绿化主管部门备案。
期限余量 · 「自验收合格之日起十五日内」
-/
def left_ff8081817dfa0ec0017dfb08c3d204e4 := remaining .day 15
theorem rule_ff8081817dfa0ec0017dfb08c3d204e4 (used : Nat) :
    (∃ r : Int, left_ff8081817dfa0ec0017dfb08c3d204e4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817dfa0ec0017dfb08c3d204e4 .day 14, left_ff8081817dfa0ec0017dfb08c3d204e4 .day 15, left_ff8081817dfa0ec0017dfb08c3d204e4 .day 16, left_ff8081817dfa0ec0017dfb08c3d204e4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文
第十三条　县（区）人民政府应当自传统村落保护发展规划批准之日起二十日内向社会公布。法律法规规定不得公开的内容除外。
县（区）人民政府应当在传统村落的公共场所设置展示牌，公示传统村落保护发展规划。
期限余量 · 「自传统村落保护发展规划批准之日起二十日内」
-/
def left_ff8081817a8ab219017a8e672e130431 := remaining .day 20
theorem rule_ff8081817a8ab219017a8e672e130431 (used : Nat) :
    (∃ r : Int, left_ff8081817a8ab219017a8e672e130431 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817a8ab219017a8e672e130431 .day 19, left_ff8081817a8ab219017a8e672e130431 .day 20, left_ff8081817a8ab219017a8e672e130431 .day 21, left_ff8081817a8ab219017a8e672e130431 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文
第三十四条　违反本条例规定，有下列情形之一的，由城市管理部门责令限期改正；逾期不改正的，处五百元以上五千元以下罚款：
（一）违反本条例第二十条第三项规定，未记录机动车出入信息或者未妥善保管机动车出入、视频监控等记录的；
（二）违反本条例第二十条第六项、第二十八条第六项规定，未按照规定向停车信息管理和服务系统上传停车泊位实时变化等相关信息的。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081818ada9fbf018b0826802d2ae3 := inBand 50000 500000
theorem rule_ff8081818ada9fbf018b0826802d2ae3 (fen : Nat) :
    fine_ff8081818ada9fbf018b0826802d2ae3 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081818ada9fbf018b0826802d2ae3 49999, fine_ff8081818ada9fbf018b0826802d2ae3 50000, fine_ff8081818ada9fbf018b0826802d2ae3 500000, fine_ff8081818ada9fbf018b0826802d2ae3 500001) =
    (false, true, true, false) := by decide

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文
第二十五条　违反本条例第八条第二款规定，新建、改建和扩建的农贸市场不符合农贸市场建设标准的，由市场监督管理部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff808181842c261c01847a78233f3683 := inBand 500000 3000000
theorem rule_ff808181842c261c01847a78233f3683 (fen : Nat) :
    fine_ff808181842c261c01847a78233f3683 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181842c261c01847a78233f3683 499999, fine_ff808181842c261c01847a78233f3683 500000, fine_ff808181842c261c01847a78233f3683 3000000, fine_ff808181842c261c01847a78233f3683 3000001) =
    (false, true, true, false) := by decide

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文
第三十六条　违反本条例第十三条的规定，损坏其他具有保护价值的建筑外立面的，由市住房和城乡建设主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8080816eb1afb8016eb6daaa1d4c64 := inBand 1000000 10000000
theorem rule_ff8080816eb1afb8016eb6daaa1d4c64 (fen : Nat) :
    fine_ff8080816eb1afb8016eb6daaa1d4c64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016eb6daaa1d4c64 999999, fine_ff8080816eb1afb8016eb6daaa1d4c64 1000000, fine_ff8080816eb1afb8016eb6daaa1d4c64 10000000, fine_ff8080816eb1afb8016eb6daaa1d4c64 10000001) =
    (false, true, true, false) := by decide

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文
第十七条　对属于市、县（区）人民政府国土资源主管部门审批登记权限的采矿许可证办理申请，市、县（区）人民政府国土资源主管部门应当自收到申请之日起四十日内，作出准予登记或者不予登记的决定，并书面通知采矿权申请人。需要采矿权申请人修改或者补充材料的，市、县（区）人民政府国土资源主管部门应当通知采矿权申请人限期修改或者补充；申请时间从修改或者补充材料齐全之日起计算。
准予登记的，采矿权申请人应当自收到通知之日起三十日内，依法缴纳采矿权使用费和采矿权价款，办理登记手续，领取采矿许可证，成为采矿权人。逾期不办理的，视为放弃申请。
不予登记的，市、县（区）人民政府国土资源主管部门应当向采矿权申请人说明理由。
期限余量 · 「自收到申请之日起四十日内」
-/
def left_4028abcc6127779301612824dc52672c := remaining .day 40
theorem rule_4028abcc6127779301612824dc52672c (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612824dc52672c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (left_4028abcc6127779301612824dc52672c .day 39, left_4028abcc6127779301612824dc52672c .day 40, left_4028abcc6127779301612824dc52672c .day 41, left_4028abcc6127779301612824dc52672c .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文
第五十四条　违反本条例第三十一条规定，饲养人或者管理人未即时清除犬只在道路和其他公共场所产生的粪便的，责令立即清除；拒不清除的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_2c90e5bb6a291f86016ade82b44f0ef9 := inBand 5000 20000
theorem rule_2c90e5bb6a291f86016ade82b44f0ef9 (fen : Nat) :
    fine_2c90e5bb6a291f86016ade82b44f0ef9 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5bb6a291f86016ade82b44f0ef9 4999, fine_2c90e5bb6a291f86016ade82b44f0ef9 5000, fine_2c90e5bb6a291f86016ade82b44f0ef9 20000, fine_2c90e5bb6a291f86016ade82b44f0ef9 20001) =
    (false, true, true, false) := by decide

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文
第十六条　绩效管理工作机构、考评单位应当建立绩效跟踪反馈机制，将年度绩效目标推进过程中发现的问题及时反馈至责任单位。
责任单位应当自收到问题反馈之日起十五个工作日内作出情况说明，提出整改意见并及时向绩效管理工作机构、考评单位反馈整改结果。
期限余量 · 「自收到问题反馈之日起十五个工作日内」
-/
def left_ff8081818c24da9e018c475dd18c0d2e := remaining .workday 15
theorem rule_ff8081818c24da9e018c475dd18c0d2e (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018c475dd18c0d2e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081818c24da9e018c475dd18c0d2e .workday 14, left_ff8081818c24da9e018c475dd18c0d2e .workday 15, left_ff8081818c24da9e018c475dd18c0d2e .workday 16, left_ff8081818c24da9e018c475dd18c0d2e .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文
第二十九条　违反本条例第十三条的规定，擅自改变渠道走向、截断渠道或者覆盖渠道的，由水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808176f4de080176fa05f7a10697 := inBand 1000000 5000000
theorem rule_ff80808176f4de080176fa05f7a10697 (fen : Nat) :
    fine_ff80808176f4de080176fa05f7a10697 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808176f4de080176fa05f7a10697 999999, fine_ff80808176f4de080176fa05f7a10697 1000000, fine_ff80808176f4de080176fa05f7a10697 5000000, fine_ff80808176f4de080176fa05f7a10697 5000001) =
    (false, true, true, false) := by decide

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文
第三十条　有下列行为之一的，由县级以上人民政府环境保护主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目或者设施；
（二）在饮用水水源二级保护区内新建、改建、扩建有排放污染物的建设项目或者设施。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_2c90e5bb65c68cfd0166536c692d03e3 := inBand 10000000 50000000
theorem rule_2c90e5bb65c68cfd0166536c692d03e3 (fen : Nat) :
    fine_2c90e5bb65c68cfd0166536c692d03e3 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0166536c692d03e3 9999999, fine_2c90e5bb65c68cfd0166536c692d03e3 10000000, fine_2c90e5bb65c68cfd0166536c692d03e3 50000000, fine_2c90e5bb65c68cfd0166536c692d03e3 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
