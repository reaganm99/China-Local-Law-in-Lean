import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文
第十条　市人大常委会对提请审议的重大事项，应当自收到有关议案或者报告之日起六十日内进行审议。列入年度计划的，按照计划进行审议。
期限余量 · 「自收到有关议案或者报告之日起六十日内」
-/
def left_2c90e5bb6200722a0162b79b3e8c3804 := remaining .day 60
theorem rule_2c90e5bb6200722a0162b79b3e8c3804 (used : Nat) :
    (∃ r : Int, left_2c90e5bb6200722a0162b79b3e8c3804 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_2c90e5bb6200722a0162b79b3e8c3804 .day 59, left_2c90e5bb6200722a0162b79b3e8c3804 .day 60, left_2c90e5bb6200722a0162b79b3e8c3804 .day 61, left_2c90e5bb6200722a0162b79b3e8c3804 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市人民防空警报通信管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638fdeb5c851ae
原文
第二十四条　违反本条例规定，有下列情形之一的，由市、县（市）人民防空主管部门对当事人给予警告，并责令限期改正，可以对个人处以500元以上5000元以下罚款，对单位处以1万元以上5万元以下罚款；造成损失的，应当依法赔偿损失：
（一）阻挠安装防空警报通信设施，拒不改正的；
（二）擅自拆除防空警报通信设施的；
（三）占用防空通信专用频率、使用与防空警报相同的音响信号的。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_2c90e5ba6200715a01638fdeb5c851ae := inBand 1000000 5000000
theorem rule_2c90e5ba6200715a01638fdeb5c851ae (fen : Nat) :
    fine_2c90e5ba6200715a01638fdeb5c851ae fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5ba6200715a01638fdeb5c851ae 999999, fine_2c90e5ba6200715a01638fdeb5c851ae 1000000, fine_2c90e5ba6200715a01638fdeb5c851ae 5000000, fine_2c90e5ba6200715a01638fdeb5c851ae 5000001) =
    (false, true, true, false) := by decide

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文
第十六条　侵害非公有制经济组织及其从业人员的合法权益的行为不属于行政复议或者行政诉讼范围的，非公有制经济组织及其从业人员可以向非公有制经济发展投诉中心举报、投诉。非公有制经济发展投诉中心在接到举报、投诉后，应当为举报、投诉者保密，并在规定期限内将处理结果告知举报、投诉人。
前款规定期限，法律、法规有规定的，从其规定；没有规定的，不得超过30日。非公有制经济发展投诉中心认为不属于本中心职责的，应当在接到举报、投诉后7日内移送具体承办部门，
不得以本中心职责为由拒绝接受举报、投诉。
期限余量 · 「7日内」
-/
def left_4028abcc6127779301612821f01963c5 := remaining .day 7
theorem rule_4028abcc6127779301612821f01963c5 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612821f01963c5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc6127779301612821f01963c5 .day 6, left_4028abcc6127779301612821f01963c5 .day 7, left_4028abcc6127779301612821f01963c5 .day 8, left_4028abcc6127779301612821f01963c5 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文
第二十二条　开办经营性停车场的，应当有符合规定要求的停车场设施和经营管理设施，并在取得营业执照后三十日内向公安机关交通管理部门备案。经营管理者应当对所提交材料真实性和合法性负责。
停车场经营管理者变更登记事项的，应当按照规定向相关部门办理变更手续，并自变更登记之日起十五个工作日内向公安机关交通管理部门变更备案，相应调整停车场标志牌。
停车场经营管理者终止营业的，应当提前十五个工作日告知公安机关交通管理部门，并及时向社会公布，拆除停车场标志牌。
期限余量 · 「自变更登记之日起十五个工作日内」
-/
def left_ff80818198a7eafa0198f3b36f616b18 := remaining .workday 15
theorem rule_ff80818198a7eafa0198f3b36f616b18 (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198f3b36f616b18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818198a7eafa0198f3b36f616b18 .workday 14, left_ff80818198a7eafa0198f3b36f616b18 .workday 15, left_ff80818198a7eafa0198f3b36f616b18 .workday 16, left_ff80818198a7eafa0198f3b36f616b18 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文
第二十五条　公共体育设施管理单位应当自公共体育设施竣工验收合格之日起三十日内，将该设施的名称、地址、服务项目、收费标准等内容报所在地县（市）区体育主管部门备案。
期限余量 · 「自公共体育设施竣工验收合格之日起三十日内」
-/
def left_2c90e5b96c128b4c016c746d70c408eb := remaining .day 30
theorem rule_2c90e5b96c128b4c016c746d70c408eb (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016c746d70c408eb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96c128b4c016c746d70c408eb .day 29, left_2c90e5b96c128b4c016c746d70c408eb .day 30, left_2c90e5b96c128b4c016c746d70c408eb .day 31, left_2c90e5b96c128b4c016c746d70c408eb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825d79b6846
原文
第十三条　卫生行政部门或受委托监督管理的组织有权对公共场所吸烟情况进行监督和管理，对下列行为进行处罚：
（一）禁止吸烟公共场所的所在单位不履行第十条规定职责的，予以警告、限期改正；对逾期不改正的，处以一千元以上五千元以下罚款。
（二）在禁止吸烟的公共场所吸烟经劝阻拒不改正的处以五十元罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc6127779301612825d79b6846 := inBand 100000 500000
theorem rule_4028abcc6127779301612825d79b6846 (fen : Nat) :
    fine_4028abcc6127779301612825d79b6846 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc6127779301612825d79b6846 99999, fine_4028abcc6127779301612825d79b6846 100000, fine_4028abcc6127779301612825d79b6846 500000, fine_4028abcc6127779301612825d79b6846 500001) =
    (false, true, true, false) := by decide

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
原文
第十六条　建设单位应当在监控报警系统竣工验收后六十日内，将系统设计技术方案、系统检测和竣工验收的有关材料，报所在地公安机关备案。
本条例施行前已经建成的，使用单位应当自本条例施行之日起九十日内将有关材料报所在地公安机关备案。
期限余量 · 「自本条例施行之日起九十日内」
-/
def left_4028abcc612777930161281fd0f56150 := remaining .day 90
theorem rule_4028abcc612777930161281fd0f56150 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281fd0f56150 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_4028abcc612777930161281fd0f56150 .day 89, left_4028abcc612777930161281fd0f56150 .day 90, left_4028abcc612777930161281fd0f56150 .day 91, left_4028abcc612777930161281fd0f56150 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
原文
第十八条　违反本条例规定，有下列行为之一的，由公安机关消防机构责令改正，对单位处以五千元以上五万元以下的罚款；对个人处以二百元以上五百元以下的罚款。
（一）损坏、挪用、擅自拆除、改变或者停用公共消火栓、消防车取水设施的；
（二）埋压、圈占公共消火栓的；
（三）在公共消火栓、消防车取水设施5米的范围内堆物、设摊、停车和建造建（构）筑物影响灭火救援的；
有前款第二项、第三项行为之一的，经责令改正拒不改正的，强制执行，所需费用由违法行为人承担。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def fine_4028abcc612777930161282033f161c4 := inBand 20000 50000
theorem rule_4028abcc612777930161282033f161c4 (fen : Nat) :
    fine_4028abcc612777930161282033f161c4 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_4028abcc612777930161282033f161c4 19999, fine_4028abcc612777930161282033f161c4 20000, fine_4028abcc612777930161282033f161c4 50000, fine_4028abcc612777930161282033f161c4 50001) =
    (false, true, true, false) := by decide

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文
第三十四条　违反本条例第三十条规定的，由公园管理机构责令改正；拒不改正的，由林业主管部门处以二十元以上二百元以下罚款；造成损失的，依法承担赔偿责任；法律法规另有规定的，从其规定。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_4028abcc6127779301612825de06684e := inBand 2000 20000
theorem rule_4028abcc6127779301612825de06684e (fen : Nat) :
    fine_4028abcc6127779301612825de06684e fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_4028abcc6127779301612825de06684e 1999, fine_4028abcc6127779301612825de06684e 2000, fine_4028abcc6127779301612825de06684e 20000, fine_4028abcc6127779301612825de06684e 20001) =
    (false, true, true, false) := by decide

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文
第十四条　准养的犬只繁殖幼犬的，养犬人应当自幼犬出生之日起60日内对其妥善处理。鼓励养犬人对所养犬只实施绝育措施。
准养犬只遗失、转让、赠与或者随养犬人迁移的，养犬人应当自发生之日起30日内到县（市）区人民政府综合执法部门办理注销或者变更登记手续。
准养犬只死亡的，养犬人应当对犬只尸体自行或者交由专业机构进行无害化处理，并到县（市）区人民政府综合执法部门办理注销手续。准养犬只病死或者死因不明的，养犬人应当及时向所在地动物卫生监督机构报告，由所在地动物卫生监督机构监督处理。禁止丢弃、售卖死亡犬只。
养犬人放弃所养犬只且无法自行安置的，应当送交犬只留检（收容）所，并到县（市）区人民政府综合执法部门办理注销手续。
期限余量 · 「自发生之日起30日内」
-/
def left_ff8080817217c6df017236bb6c40101d := remaining .day 30
theorem rule_ff8080817217c6df017236bb6c40101d (used : Nat) :
    (∃ r : Int, left_ff8080817217c6df017236bb6c40101d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080817217c6df017236bb6c40101d .day 29, left_ff8080817217c6df017236bb6c40101d .day 30, left_ff8080817217c6df017236bb6c40101d .day 31, left_ff8080817217c6df017236bb6c40101d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文
第二十三条　人力资源和社会保障主管部门对立案查处的案件，应当自立案之日起六十个工作日内结案；对情况复杂的，经人力资源和社会保障主管部门负责人批准，可以延长三十个工作日。
期限余量 · 「自立案之日起六十个工作日内」
-/
def left_4028abcc6127779301612885c91b3d89 := remaining .workday 60
theorem rule_4028abcc6127779301612885c91b3d89 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612885c91b3d89 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (left_4028abcc6127779301612885c91b3d89 .workday 59, left_4028abcc6127779301612885c91b3d89 .workday 60, left_4028abcc6127779301612885c91b3d89 .workday 61, left_4028abcc6127779301612885c91b3d89 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文
第十五条　历史文化名城保护规划、历史文化街区保护规划、历史建筑保护和利用规划应当自批准之日起三十日内，在政府网站和本市主要新闻媒体上公布。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff8081818c24da9e018c814c7f18300d := remaining .day 30
theorem rule_ff8081818c24da9e018c814c7f18300d (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018c814c7f18300d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24da9e018c814c7f18300d .day 29, left_ff8081818c24da9e018c814c7f18300d .day 30, left_ff8081818c24da9e018c814c7f18300d .day 31, left_ff8081818c24da9e018c814c7f18300d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文
第二十条　违反本条例规定，擅自砍伐或迁移古树名木的，由古树名木管理部门责令其停止砍伐或迁移，并处以五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_4028abcc61277793016127e2c0fa21b7 := inBand 500000 3000000
theorem rule_4028abcc61277793016127e2c0fa21b7 (fen : Nat) :
    fine_4028abcc61277793016127e2c0fa21b7 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127e2c0fa21b7 499999, fine_4028abcc61277793016127e2c0fa21b7 500000, fine_4028abcc61277793016127e2c0fa21b7 3000000, fine_4028abcc61277793016127e2c0fa21b7 3000001) =
    (false, true, true, false) := by decide

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文
第二十七条　在噪声敏感建筑物集中区域禁止二十二时至次日六时进行产生噪声的施工作业，但是抢修、抢险施工作业，因生产工艺要求或者其他特殊需要必须连续施工作业的除外。
因特殊需要必须连续施工作业的，应当向建设工程行业主管部门提出申请取得证明，并在施工现场显著位置公示或者以其他方式提前公告附近居民。
住房和城乡建设、水务、城市管理等建设工程行业主管部门对符合规定的申请，应当自受理之日起一个工作日内出具证明。
期限余量 · 「自受理之日起一个工作日内」
-/
def left_ff8081819ff541ea01a037c251812d4a := remaining .workday 1
theorem rule_ff8081819ff541ea01a037c251812d4a (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a037c251812d4a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff8081819ff541ea01a037c251812d4a .workday 0, left_ff8081819ff541ea01a037c251812d4a .workday 1, left_ff8081819ff541ea01a037c251812d4a .workday 2, left_ff8081819ff541ea01a037c251812d4a .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文
第十三条　新建、改建、扩建地下管线工程，建设单位申请办理建设工程规划许可，应当向规划主管部门提交土地使用的有关说明文件、建设工程设计方案等材料。规划主管部门应当自接到申请之日起十日内作出决定。建设单位取得建设工程规划许可后，方可办理开工手续。
期限余量 · 「自接到申请之日起十日内」
-/
def left_4028abcc6127779301612815eaf556b5 := remaining .day 10
theorem rule_4028abcc6127779301612815eaf556b5 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612815eaf556b5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612815eaf556b5 .day 9, left_4028abcc6127779301612815eaf556b5 .day 10, left_4028abcc6127779301612815eaf556b5 .day 11, left_4028abcc6127779301612815eaf556b5 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文
第十八条　按照国家规定需要批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送批准或者核准前，应当持书面申请、拟建项目情况说明、现状地形图等材料，向自然资源主管部门申请核发选址意见书。
自然资源主管部门应当自受理之日起二十日内审查完毕。对符合城乡规划的，核发选址意见书；对不符合城乡规划的，书面答复并说明理由。
期限余量 · 「自然资源主管部门应当自受理之日起二十日内」
-/
def left_ff8081817c636282017c6e2ef3426f2c := remaining .day 20
theorem rule_ff8081817c636282017c6e2ef3426f2c (used : Nat) :
    (∃ r : Int, left_ff8081817c636282017c6e2ef3426f2c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081817c636282017c6e2ef3426f2c .day 19, left_ff8081817c636282017c6e2ef3426f2c .day 20, left_ff8081817c636282017c6e2ef3426f2c .day 21, left_ff8081817c636282017c6e2ef3426f2c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文
第三十七条　用水单位变更或者停止用水的，应当自变更或者停止用水之日起十五日内到市城市用水管理机构或者县（市）城市供水节水主管部门办理变更或者注销手续。
期限余量 · 「自变更或者停止用水之日起十五日内」
-/
def left_ff808181927f09310192d7339cb1354c := remaining .day 15
theorem rule_ff808181927f09310192d7339cb1354c (used : Nat) :
    (∃ r : Int, left_ff808181927f09310192d7339cb1354c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f09310192d7339cb1354c .day 14, left_ff808181927f09310192d7339cb1354c .day 15, left_ff808181927f09310192d7339cb1354c .day 16, left_ff808181927f09310192d7339cb1354c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文
第三十九条　供热单位擅自处置热源和供热共用管网的产权和经营权的，由供热行政主管部门责令改正，并处以三万元以上十万元以下的罚款，造成损失的承担赔偿责任。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_2c90e5b96214c50101638fe39e3b3ae3 := inBand 3000000 10000000
theorem rule_2c90e5b96214c50101638fe39e3b3ae3 (fen : Nat) :
    fine_2c90e5b96214c50101638fe39e3b3ae3 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_2c90e5b96214c50101638fe39e3b3ae3 2999999, fine_2c90e5b96214c50101638fe39e3b3ae3 3000000, fine_2c90e5b96214c50101638fe39e3b3ae3 10000000, fine_2c90e5b96214c50101638fe39e3b3ae3 10000001) =
    (false, true, true, false) := by decide

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文
第八条　从事出租汽车客运经营的，应当向交通运输主管部门提出申请。对符合本条例第六条规定条件的，交通运输主管部门应当自受理申请之日起20日内，作出许可或者不予许可的决定。予以许可的，依法发放道路运输经营许可证，对车辆核发道路运输证；不予许可的，应当书面通知申请人并说明理由。
期限余量 · 「自受理申请之日起20日内」
-/
def left_ff8081818d736dae018dd02ec0212d36 := remaining .day 20
theorem rule_ff8081818d736dae018dd02ec0212d36 (used : Nat) :
    (∃ r : Int, left_ff8081818d736dae018dd02ec0212d36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818d736dae018dd02ec0212d36 .day 19, left_ff8081818d736dae018dd02ec0212d36 .day 20, left_ff8081818d736dae018dd02ec0212d36 .day 21, left_ff8081818d736dae018dd02ec0212d36 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文
第三十六条　预售商品房的购买人应当自商品房交付使用之日起90日内，办理不动产登记手续；现售商品房的购买人应当自销售合同签订之日起90日内，办理不动产登记手续。房地产开发企业应当协助商品房购买人办理不动产登记手续，并提供必要的证明文件。
期限余量 · 「自商品房交付使用之日起90日内」
-/
def left_ff808181927f09310194072170bc25be := remaining .day 90
theorem rule_ff808181927f09310194072170bc25be (used : Nat) :
    (∃ r : Int, left_ff808181927f09310194072170bc25be .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff808181927f09310194072170bc25be .day 89, left_ff808181927f09310194072170bc25be .day 90, left_ff808181927f09310194072170bc25be .day 91, left_ff808181927f09310194072170bc25be .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
原文
第二十条　违反本条例第十一条规定，损害城市绿化和设施的，由县（市、区）城市绿化行政主管部门责令停止违法行为、恢复原状，可以处五十元以上五百元以下的罚款；造成损失的，依法赔偿损失；构成违反治安管理行为的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def fine_ff808181a1440cda01a15da5891a7749 := inBand 5000 50000
theorem rule_ff808181a1440cda01a15da5891a7749 (fen : Nat) :
    fine_ff808181a1440cda01a15da5891a7749 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff808181a1440cda01a15da5891a7749 4999, fine_ff808181a1440cda01a15da5891a7749 5000, fine_ff808181a1440cda01a15da5891a7749 50000, fine_ff808181a1440cda01a15da5891a7749 50001) =
    (false, true, true, false) := by decide

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文
第四十七条　违反本条例第十八条第三项规定的，由市政设施主管部门责令限期改正，可以处二万元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第十八条第六项规定的，由市政设施主管部门责令限期改正，处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817c636282017c6d5dc2ca4af6 := inBand 1000000 5000000
theorem rule_ff8081817c636282017c6d5dc2ca4af6 (fen : Nat) :
    fine_ff8081817c636282017c6d5dc2ca4af6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817c636282017c6d5dc2ca4af6 999999, fine_ff8081817c636282017c6d5dc2ca4af6 1000000, fine_ff8081817c636282017c6d5dc2ca4af6 5000000, fine_ff8081817c636282017c6d5dc2ca4af6 5000001) =
    (false, true, true, false) := by decide

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文
第三十条　违反本条例规定，涂改、倒卖、出租、出借或者以其他形式非法转让建筑垃圾处置证和建筑垃圾运输车辆专用牌的，由城市管理部门责令改正，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff8081819ff54ab801a037e0822225a5 := inBand 500000 2000000
theorem rule_ff8081819ff54ab801a037e0822225a5 (fen : Nat) :
    fine_ff8081819ff54ab801a037e0822225a5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a037e0822225a5 499999, fine_ff8081819ff54ab801a037e0822225a5 500000, fine_ff8081819ff54ab801a037e0822225a5 2000000, fine_ff8081819ff54ab801a037e0822225a5 2000001) =
    (false, true, true, false) := by decide

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文
第三十八条　违反本条例规定，建筑节能工程施工技术方案未经监理单位审查批准，施工单位擅自施工的，由县级以上人民政府建设主管部门责令改正，并处三万元以上五万元以下的罚款。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def fine_4028abcc61277793016128152b5a55d8 := inBand 3000000 5000000
theorem rule_4028abcc61277793016128152b5a55d8 (fen : Nat) :
    fine_4028abcc61277793016128152b5a55d8 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016128152b5a55d8 2999999, fine_4028abcc61277793016128152b5a55d8 3000000, fine_4028abcc61277793016128152b5a55d8 5000000, fine_4028abcc61277793016128152b5a55d8 5000001) =
    (false, true, true, false) := by decide

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
原文
第十一条　市城市管理部门、县（市）人民政府负责户外广告设施设置管理的部门应当自受理申请之日起十个工作日内进行审查核实、现场勘察、征求有关部门意见并作出决定；对准予设置的，核发户外广告设施设置许可证；对不予设置的，应当书面说明理由。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_ff8080816eea6bee016ef416f6ce27be := remaining .workday 10
theorem rule_ff8080816eea6bee016ef416f6ce27be (used : Nat) :
    (∃ r : Int, left_ff8080816eea6bee016ef416f6ce27be .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8080816eea6bee016ef416f6ce27be .workday 9, left_ff8080816eea6bee016ef416f6ce27be .workday 10, left_ff8080816eea6bee016ef416f6ce27be .workday 11, left_ff8080816eea6bee016ef416f6ce27be .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文
第五条　房地产经纪机构变更名称、法定代表人或者负责人、经营场所、注册资本等事项或者歇业、撤销的，应当到工商行政管理部门办理变更或者注销登记手续，自变更或者注销登记之日起三十日内，报原备案的房产行政主管部门备案。
期限余量 · 「自变更或者注销登记之日起三十日内」
-/
def left_4028abcc6127779301612820f21b629c := remaining .day 30
theorem rule_4028abcc6127779301612820f21b629c (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612820f21b629c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612820f21b629c .day 29, left_4028abcc6127779301612820f21b629c .day 30, left_4028abcc6127779301612820f21b629c .day 31, left_4028abcc6127779301612820f21b629c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文
第二十八条　违反本条例第十三条规定的，由房产管理部门责令限期改正，逾期不改正的，可处以五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_4028abcc61277793016128568c2715e3 := inBand 500000 3000000
theorem rule_4028abcc61277793016128568c2715e3 (fen : Nat) :
    fine_4028abcc61277793016128568c2715e3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc61277793016128568c2715e3 499999, fine_4028abcc61277793016128568c2715e3 500000, fine_4028abcc61277793016128568c2715e3 3000000, fine_4028abcc61277793016128568c2715e3 3000001) =
    (false, true, true, false) := by decide

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
原文
第二十七条　违反本条例规定，旅游集散（客运站）经营者擅自接纳未经批准经营旅游线路的交通工具进站营运的，由交通运输主管部门责令改正，并处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081817c63656c017c6e37bd0d13f5 := inBand 1000000 3000000
theorem rule_ff8081817c63656c017c6e37bd0d13f5 (fen : Nat) :
    fine_ff8081817c63656c017c6e37bd0d13f5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081817c63656c017c6e37bd0d13f5 999999, fine_ff8081817c63656c017c6e37bd0d13f5 1000000, fine_ff8081817c63656c017c6e37bd0d13f5 3000000, fine_ff8081817c63656c017c6e37bd0d13f5 3000001) =
    (false, true, true, false) := by decide

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文
第四十一条　非法采集、销售涉及国家利益、公共安全和军工科研生产等数据的，按照有关法律法规的规定处罚。
非法采集、销售涉及商业秘密或者个人隐私的数据，尚不构成犯罪的，由市、县（市）区人民政府有关部门没收违法所得，并可以处违法所得一倍以上十倍以下罚款；没有违法所得的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_4028abcc6127779301612816a76a574f := inBand 1000000 10000000
theorem rule_4028abcc6127779301612816a76a574f (fen : Nat) :
    fine_4028abcc6127779301612816a76a574f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612816a76a574f 999999, fine_4028abcc6127779301612816a76a574f 1000000, fine_4028abcc6127779301612816a76a574f 10000000, fine_4028abcc6127779301612816a76a574f 10000001) =
    (false, true, true, false) := by decide

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文
第十八条　违反本条例规定，机动车排放检验机构未使用符合法律、行政法规规定和国家标准的设施、设备，或者未遵守有关技术规范导致数据失真的，由负有生态环境保护监督管理职责的部门、机构责令改正，没收违法所得，并处二万元以上二十万元以下的罚款；拒不改正的，报经有批准权的人民政府批准，责令停业。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff54a6401a037cb1c2a474b := inBand 2000000 20000000
theorem rule_ff8081819ff54a6401a037cb1c2a474b (fen : Nat) :
    fine_ff8081819ff54a6401a037cb1c2a474b fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54a6401a037cb1c2a474b 1999999, fine_ff8081819ff54a6401a037cb1c2a474b 2000000, fine_ff8081819ff54a6401a037cb1c2a474b 20000000, fine_ff8081819ff54a6401a037cb1c2a474b 20000001) =
    (false, true, true, false) := by decide

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文
第四十五条　建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，由县（市、区）人民政府水行政主管部门责令停止使用，限期改正，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a037fc261826b3 := inBand 5000000 10000000
theorem rule_ff8081819ff54ab801a037fc261826b3 (fen : Nat) :
    fine_ff8081819ff54ab801a037fc261826b3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a037fc261826b3 4999999, fine_ff8081819ff54ab801a037fc261826b3 5000000, fine_ff8081819ff54ab801a037fc261826b3 10000000, fine_ff8081819ff54ab801a037fc261826b3 10000001) =
    (false, true, true, false) := by decide

/- 《银川市治理乱涂写乱刻画乱张贴办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152dc555dc
原文
第九条　对组织或者利用乱涂写、乱刻画、乱张贴等形式发布信息的单位和个人，由城市管理部门没收非法财物和违法所得，并处以三万元以上十万元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016128152dc555dc := inBand 3000000 10000000
theorem rule_4028abcc61277793016128152dc555dc (fen : Nat) :
    fine_4028abcc61277793016128152dc555dc fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016128152dc555dc 2999999, fine_4028abcc61277793016128152dc555dc 3000000, fine_4028abcc61277793016128152dc555dc 10000000, fine_4028abcc61277793016128152dc555dc 10000001) =
    (false, true, true, false) := by decide

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文
第二十七条　违反本条例第十七条规定，海绵城市设施运行维护主体未履行维护责任，造成海绵城市设施损坏或者无法发挥正常功能的，由住房和城乡建设部门或者相关主管部门责令限期改正；逾期未改正或者造成严重后果的，对单位处五千元以上五万元以下罚款，对个人处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff808181927f12760194071e20c9373e := inBand 200000 500000
theorem rule_ff808181927f12760194071e20c9373e (fen : Nat) :
    fine_ff808181927f12760194071e20c9373e fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff808181927f12760194071e20c9373e 199999, fine_ff808181927f12760194071e20c9373e 200000, fine_ff808181927f12760194071e20c9373e 500000, fine_ff808181927f12760194071e20c9373e 500001) =
    (false, true, true, false) := by decide

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文
第十四条　燃气设施建设工程应当按照国家有关规定进行安全评价。项目竣工投入生产或者使用前，建设单位应当组织设计、施工、监理等有关单位对安全设施进行验收；未经验收或者验收不合格的，不得投入生产和使用。
燃气设施建设工程自竣工验收合格之日起十五日内，建设单位应当将竣工验收情况报燃气管理部门备案，并在三个月内向城建档案管理机构移交建设项目档案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff8081819014e99a01902f5ab01e0781 := remaining .day 15
theorem rule_ff8081819014e99a01902f5ab01e0781 (used : Nat) :
    (∃ r : Int, left_ff8081819014e99a01902f5ab01e0781 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819014e99a01902f5ab01e0781 .day 14, left_ff8081819014e99a01902f5ab01e0781 .day 15, left_ff8081819014e99a01902f5ab01e0781 .day 16, left_ff8081819014e99a01902f5ab01e0781 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
原文
第十三条　设置牌匾标识的单位有下列情形之一的，由城市管理部门责令限期改正，逾期拒不改正的，强制拆除，并处以五十元以上五百元以下罚款：
(一)未按批准的位置、朝向、形式、规格、内容设置牌匾标识的；
(二)牌匾标识出现结构性损伤、画面污损、字体残缺、灯光显示不完整等影响市容市貌，未清理、维修或者更换的；
(三)发现有安全隐患未及时排除的。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def fine_4028abcc6127779301612820fa2d62a4 := inBand 5000 50000
theorem rule_4028abcc6127779301612820fa2d62a4 (fen : Nat) :
    fine_4028abcc6127779301612820fa2d62a4 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_4028abcc6127779301612820fa2d62a4 4999, fine_4028abcc6127779301612820fa2d62a4 5000, fine_4028abcc6127779301612820fa2d62a4 50000, fine_4028abcc6127779301612820fa2d62a4 50001) =
    (false, true, true, false) := by decide

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文
第二十一条　同一物业管理区域内，交付的专有部分建筑面积达到建筑物总面积百分之五十以上，建设单位或者百分之二十以上的业主公开联名向街道办事处、乡（镇）人民政府提出成立业主大会书面申请的，街道办事处、乡（镇）人民政府应当自接到申请之日起六十日内，负责组织、指导成立首次业主大会会议筹备组（以下简称筹备组）。
首次业主大会的费用由建设单位承担。
期限余量 · 「自接到申请之日起六十日内」
-/
def left_ff808181927f09310192d731a668352a := remaining .day 60
theorem rule_ff808181927f09310192d731a668352a (used : Nat) :
    (∃ r : Int, left_ff808181927f09310192d731a668352a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808181927f09310192d731a668352a .day 59, left_ff808181927f09310192d731a668352a .day 60, left_ff808181927f09310192d731a668352a .day 61, left_ff808181927f09310192d731a668352a .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文
第四十八条　违反本条例规定，生活垃圾经营性收集、运输企业在运输过程中沿途丢弃、遗撒生活垃圾的，由县（市、区）综合执法部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081819ff54a6401a037de5aef4984 := inBand 10000000 100000000
theorem rule_ff8081819ff54a6401a037de5aef4984 (fen : Nat) :
    fine_ff8081819ff54a6401a037de5aef4984 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff54a6401a037de5aef4984 9999999, fine_ff8081819ff54a6401a037de5aef4984 10000000, fine_ff8081819ff54a6401a037de5aef4984 100000000, fine_ff8081819ff54a6401a037de5aef4984 100000001) =
    (false, true, true, false) := by decide

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文
第三十六条　违反本条例规定，擅自驾驶车辆进入遗产区（保护范围）的，由文物行政部门责令改正，可以处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff8081819e48b3aa019ed9f62ac3533f := inBand 50000 500000
theorem rule_ff8081819e48b3aa019ed9f62ac3533f (fen : Nat) :
    fine_ff8081819e48b3aa019ed9f62ac3533f fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081819e48b3aa019ed9f62ac3533f 49999, fine_ff8081819e48b3aa019ed9f62ac3533f 50000, fine_ff8081819e48b3aa019ed9f62ac3533f 500000, fine_ff8081819e48b3aa019ed9f62ac3533f 500001) =
    (false, true, true, false) := by decide

/- 《银川市防空地下室建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36
原文
第十五条　防空地下室竣工验收实行备案制度。自防空地下室竣工验收合格之日起十五日内，建设单位应当向市人防主管部门报送防空地下室竣工验收报告和竣工验收备案资料。
期限余量 · 「自防空地下室竣工验收合格之日起十五日内」
-/
def left_ff8081818d736ac1018dd02dc0153a36 := remaining .day 15
theorem rule_ff8081818d736ac1018dd02dc0153a36 (used : Nat) :
    (∃ r : Int, left_ff8081818d736ac1018dd02dc0153a36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818d736ac1018dd02dc0153a36 .day 14, left_ff8081818d736ac1018dd02dc0153a36 .day 15, left_ff8081818d736ac1018dd02dc0153a36 .day 16, left_ff8081818d736ac1018dd02dc0153a36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文
第二十八条　餐厨垃圾产生单位违反本条例第十四条第一项、第四项规定的，由县（市、区）餐厨垃圾主管部门责令改正，处一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_ff8081819ff54ab801a037cc43d32434 := inBand 100000 300000
theorem rule_ff8081819ff54ab801a037cc43d32434 (fen : Nat) :
    fine_ff8081819ff54ab801a037cc43d32434 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081819ff54ab801a037cc43d32434 99999, fine_ff8081819ff54ab801a037cc43d32434 100000, fine_ff8081819ff54ab801a037cc43d32434 300000, fine_ff8081819ff54ab801a037cc43d32434 300001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
