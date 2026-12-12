import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文
第二十条　学生人身伤害事故发生后，学校应当及时成立事故处理小组或者指派专人负责事故处理工作并通知保险公司参与。学校无法调查处理的，报请教育行政部门和其他有关部门组织调查，学校应当提供真实情况和证据。
发生重大学生人身伤害事故，由学校所在地县级以上人民政府组织有关部门组成联合调查组进行事故调查处理，并在事故发生之日起三十日内提出事故调查处理意见。法律、法规另有规定的，从其规定。
受人身伤害学生的父母或者其他监护人有权了解学生人身伤害事故的调查处理情况，事故调查组或者学校应当如实告知。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127ea3fee29b8 := remaining .day 30
theorem rule_4028abcc61277793016127ea3fee29b8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ea3fee29b8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127ea3fee29b8 .day 29, left_4028abcc61277793016127ea3fee29b8 .day 30, left_4028abcc61277793016127ea3fee29b8 .day 31, left_4028abcc61277793016127ea3fee29b8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文
第二十条　法规经市人民代表大会通过后，常务委员会法制工作委员会应当在通过后十五日内按照规定报请省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_4028abcc612777930161285696fa15f0 := remaining .day 15
theorem rule_4028abcc612777930161285696fa15f0 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285696fa15f0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161285696fa15f0 .day 14, left_4028abcc612777930161285696fa15f0 .day 15, left_4028abcc612777930161285696fa15f0 .day 16, left_4028abcc612777930161285696fa15f0 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文
第二十七条　物业服务企业应当按照物业服务合同的约定向物业管理区域派驻负责人员和必要的工作人员，履行下列义务：
（一）按照物业服务合同约定，提供清洁卫生、绿化补植养护、秩序维护等基本服务；
（二）依法维护、管理物业管理区域内的消防、电梯等共用设施设备；
（三）建立日常管理档案及共有部分的资料档案；
（四）及时向业主、物业使用人告知安全合理使用物业的注意事项，采取合理措施保护业主、物业使用人的人身、财产安全；
（五）按照规定每年公布物业服务费收支情况；
（六）接受业主和业主委员会的监督，定期听取业主的意见和建议，改进和完善服务；
（七）协助有关部门提供社区服务，开展社区文化活动；
（八）法律、法规规定和物业服务合同约定的其他义务。
物业服务企业不得强制业主、物业使用人通过提供人脸、指纹等生物信息方式进入物业管理区域或者使用共有部分，不得泄露在物业服务中获取的业主、物业使用人个人信息，不得强制业主、物业使用人购买其提供或者指定的商品或者服务，不得侵害业主、物业使用人的人身、财产权利。
物业服务企业应当通过本市物业管理信息系统或者其他约定方式，听取业主、物业使用人的意见和建议，并建立投诉受理制度，公开投诉电话等投诉方式，及时接受业主、物业使用人投诉。物业服务企业应当自收到投诉之日起十日内作出答复。投诉人对答复有异议的，可以向街道办事处、乡镇人民政府或者住房和城乡建设管理部门等有关部门投诉。
期限余量 · 「自收到投诉之日起十日内」
-/
def left_ff8081818073c77c018074862f42122f := remaining .day 10
theorem rule_ff8081818073c77c018074862f42122f (used : Nat) :
    (∃ r : Int, left_ff8081818073c77c018074862f42122f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818073c77c018074862f42122f .day 9, left_ff8081818073c77c018074862f42122f .day 10, left_ff8081818073c77c018074862f42122f .day 11, left_ff8081818073c77c018074862f42122f .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文
第十条　县、区见义勇为工作机构一般应当自收到申报材料之日起2个月内完成调查、核实和初步确认工作，报市见义勇为工作机构审核确认。符合本条例第七条规定情形的，由市见义勇为工作机构出具见义勇为行为确认书；不符合规定的，向申请人书面说明理由。申报人对确认结果有异议的，可以在收到通知书之日起15日内向市见义勇为工作机构申请复核。复核决定应当在30日内作出。
期限余量 · 「15日内」
-/
def left_4028abcc612777930161284072c77ff4 := remaining .day 15
theorem rule_4028abcc612777930161284072c77ff4 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284072c77ff4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161284072c77ff4 .day 14, left_4028abcc612777930161284072c77ff4 .day 15, left_4028abcc612777930161284072c77ff4 .day 16, left_4028abcc612777930161284072c77ff4 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文
第三十一条　违反本条例第十八条第二款规定，擅自设置、撤除、占用道路停车泊位或者设置停车障碍的，由公安机关交通管理部门责令限期改正，并处以二百元以上一千元以下的罚款；有违法所得的，没收违法所得。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff8081817a389105017a5052a70d1498 := inBand 20000 100000
theorem rule_ff8081817a389105017a5052a70d1498 (fen : Nat) :
    fine_ff8081817a389105017a5052a70d1498 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081817a389105017a5052a70d1498 19999, fine_ff8081817a389105017a5052a70d1498 20000, fine_ff8081817a389105017a5052a70d1498 100000, fine_ff8081817a389105017a5052a70d1498 100001) =
    (false, true, true, false) := by decide

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
原文
第二十一条　公共资源交易项目单位应当自公共资源交易合同签订之日起七日内，向公共资源交易监督管理机构备案。使用财政性资金的公共资源交易项目，未经备案不得办理资金拨付等手续。
公共资源交易项目单位，应当及时确认交易信息，按照招标文件或者采购文件要求收取履约保证金，履行交易项目验收等职责。
期限余量 · 「自公共资源交易合同签订之日起七日内」
-/
def left_ff80818194a5cf290194da288cd84850 := remaining .day 7
theorem rule_ff80818194a5cf290194da288cd84850 (used : Nat) :
    (∃ r : Int, left_ff80818194a5cf290194da288cd84850 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818194a5cf290194da288cd84850 .day 6, left_ff80818194a5cf290194da288cd84850 .day 7, left_ff80818194a5cf290194da288cd84850 .day 8, left_ff80818194a5cf290194da288cd84850 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文
第三十条　违反本条例第二十八条规定，车辆擅自进入公园，或者准许进入公园的车辆未按照公园管理单位规定行驶、停放的，由公园管理单位责令改正；拒不改正的，由城市管理行政执法部门处以五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_4028abcc612777930161282dfc9a7152 := inBand 5000 20000
theorem rule_4028abcc612777930161282dfc9a7152 (fen : Nat) :
    fine_4028abcc612777930161282dfc9a7152 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc612777930161282dfc9a7152 4999, fine_4028abcc612777930161282dfc9a7152 5000, fine_4028abcc612777930161282dfc9a7152 20000, fine_4028abcc612777930161282dfc9a7152 20001) =
    (false, true, true, false) := by decide

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文
第十四条　养犬人变更住所地、联系方式的，应当自变更之日起三十日内办理变更手续。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8080816fbc57c1016fcb247a151a6c := remaining .day 30
theorem rule_ff8080816fbc57c1016fcb247a151a6c (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1016fcb247a151a6c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816fbc57c1016fcb247a151a6c .day 29, left_ff8080816fbc57c1016fcb247a151a6c .day 30, left_ff8080816fbc57c1016fcb247a151a6c .day 31, left_ff8080816fbc57c1016fcb247a151a6c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文
第二十一条　违反本条例第十六条规定，广播电台、电视台、网络音视频服务提供者制作、发布、传播宣扬量大多吃、暴饮暴食等节目或者音视频信息的，由广播电视、互联网信息管理等部门按照各自职责责令改正，给予警告；拒不改正或者情节严重的，处一万元以上十万元以下罚款，并可以责令暂停相关业务、停业整顿，对直接负责的主管人员和其他直接责任人员依法追究法律责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081818b6b80c1018b84855953404d := inBand 1000000 10000000
theorem rule_ff8081818b6b80c1018b84855953404d (fen : Nat) :
    fine_ff8081818b6b80c1018b84855953404d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818b6b80c1018b84855953404d 999999, fine_ff8081818b6b80c1018b84855953404d 1000000, fine_ff8081818b6b80c1018b84855953404d 10000000, fine_ff8081818b6b80c1018b84855953404d 10000001) =
    (false, true, true, false) := by decide

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文
第十一条　市、县地名主管部门应当自受理地名命名申请之日起二十日内提出书面审核意见报市、县人民政府审批；组织专家论证或者向社会征求意见的，最长不得超过六十日。
公安机关应当自受理门牌号编排申请之日起二十日内完成编排和审定工作。
期限余量 · 「自受理地名命名申请之日起二十日内」
-/
def left_4028abcc61277793016127ca6e600af7 := remaining .day 20
theorem rule_4028abcc61277793016127ca6e600af7 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ca6e600af7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127ca6e600af7 .day 19, left_4028abcc61277793016127ca6e600af7 .day 20, left_4028abcc61277793016127ca6e600af7 .day 21, left_4028abcc61277793016127ca6e600af7 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文
第二十条　需要市、县有关部门批准或者核准的建设项目，以划拨方式提供国有土地使用权的，建设单位在报送有关部门批准或者核准前，应当持相关材料向市、县城乡规划主管部门申请核发选址意见书。
城乡规划主管部门应当自收到申请之日起三十日内作出决定。符合城乡规划的，核发选址意见书；不符合城乡规划的，不予核发选址意见书，书面告知申请人，并说明理由。
建设项目所依据的批准、核准文件被依法撤销、撤回、吊销或者失效的，以及土地使用权被依法收回的，相应的项目选址意见书自行失效。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_4028abcc61277793016127e7adbf26dd := remaining .day 30
theorem rule_4028abcc61277793016127e7adbf26dd (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e7adbf26dd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e7adbf26dd .day 29, left_4028abcc61277793016127e7adbf26dd .day 30, left_4028abcc61277793016127e7adbf26dd .day 31, left_4028abcc61277793016127e7adbf26dd .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文
第九条　因工程建设确需改装、拆除或者迁移城市公共供水设施的，建设单位应当将工程改造和应急供水方案等报送公用事业行政主管部门批准，并按批准的方案采取相应补救措施。
公用事业行政主管部门应当自受理建设单位申请之日起十五个工作日内予以书面答复。
期限余量 · 「自受理建设单位申请之日起十五个工作日内」
-/
def left_ff8081819ff54ab801a0855a77542eb8 := remaining .workday 15
theorem rule_ff8081819ff54ab801a0855a77542eb8 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0855a77542eb8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081819ff54ab801a0855a77542eb8 .workday 14, left_ff8081819ff54ab801a0855a77542eb8 .workday 15, left_ff8081819ff54ab801a0855a77542eb8 .workday 16, left_ff8081819ff54ab801a0855a77542eb8 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文
第三十三条　依照本条例的规定或者承租人的要求收回保障性住房的，由市房地产行政主管部门无偿收回。承租人在承租期间擅自对住房进行的装修等不予补偿。
原承租或者购买保障性住房的家庭应当自收到解除合同通知之日起三十日内搬迁，并办理相关手续；因正当理由确需延长搬迁期限的，可以向市房地产行政主管部门申请不超过三个月的延长期，并按照商品住房市场租赁价格缴纳延长期间的租金。
期限余量 · 「自收到解除合同通知之日起三十日内」
-/
def left_ff8080816ecb2302016ed020fa7f2d7d := remaining .day 30
theorem rule_ff8080816ecb2302016ed020fa7f2d7d (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ed020fa7f2d7d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816ecb2302016ed020fa7f2d7d .day 29, left_ff8080816ecb2302016ed020fa7f2d7d .day 30, left_ff8080816ecb2302016ed020fa7f2d7d .day 31, left_ff8080816ecb2302016ed020fa7f2d7d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文
第二十三条　禁止商场、店铺超出门窗和外墙设摊经营。
违反规定的，责令改正；拒不改正的，处以一百元以上五百元以下的罚款。
罚款区间 · 「一百元以上五百元以下的罚款」
-/
def fine_ff8081819ff54ab801a0855a339b2eb0 := inBand 10000 50000
theorem rule_ff8081819ff54ab801a0855a339b2eb0 (fen : Nat) :
    fine_ff8081819ff54ab801a0855a339b2eb0 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8081819ff54ab801a0855a339b2eb0 9999, fine_ff8081819ff54ab801a0855a339b2eb0 10000, fine_ff8081819ff54ab801a0855a339b2eb0 50000, fine_ff8081819ff54ab801a0855a339b2eb0 50001) =
    (false, true, true, false) := by decide

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文
第三十五条　本条例施行前已验收合格的工程，其工程档案未向市城市建设档案管理机构移交的，由建设单位自本条例施行之日起九十日内向市城市建设档案管理机构移交。
期限余量 · 「自本条例施行之日起九十日内」
-/
def left_4028abcc61277793016127df558a1e31 := remaining .day 90
theorem rule_4028abcc61277793016127df558a1e31 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127df558a1e31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_4028abcc61277793016127df558a1e31 .day 89, left_4028abcc61277793016127df558a1e31 .day 90, left_4028abcc61277793016127df558a1e31 .day 91, left_4028abcc61277793016127df558a1e31 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文
第四十四条　查处城市管理违法行为需要向有关部门查询资料的，有关部门应当依照法律、法规规定予以配合。
调查取证需要有关部门认定违法行为、非法物品和就专业、技术等问题作出解释或者提供专业意见的，应当出具协助通知书。有关部门应当自收到协助通知书之日起十日内出具书面决定或者意见；情况复杂需要延期的，应当以书面形式说明理由并明确答复期限；需要补充资料的，应当及时告知。需要听证、检验、检测、检疫、鉴定和专家评审的，所需时间不计算在规定的期限内。
期限余量 · 「自收到协助通知书之日起十日内」
-/
def left_ff8081819ff54ab801a0855bc80c2ed0 := remaining .day 10
theorem rule_ff8081819ff54ab801a0855bc80c2ed0 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0855bc80c2ed0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff54ab801a0855bc80c2ed0 .day 9, left_ff8081819ff54ab801a0855bc80c2ed0 .day 10, left_ff8081819ff54ab801a0855bc80c2ed0 .day 11, left_ff8081819ff54ab801a0855bc80c2ed0 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文
第二十一条　城市管理行政执法部门在证据可能灭失或者以后难以取得的情况下，经城市管理行政执法部门负责人批准，可以先行登记保存。
对先行登记保存的证据，城市管理行政执法部门应当在七个工作日内作出处理决定；逾期未作出处理决定的，先行登记保存措施自动解除。
期限余量 · 「七个工作日内」
-/
def left_2c90e5ba6a291d8f016a66de08050675 := remaining .workday 7
theorem rule_2c90e5ba6a291d8f016a66de08050675 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016a66de08050675 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_2c90e5ba6a291d8f016a66de08050675 .workday 6, left_2c90e5ba6a291d8f016a66de08050675 .workday 7, left_2c90e5ba6a291d8f016a66de08050675 .workday 8, left_2c90e5ba6a291d8f016a66de08050675 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文
第三十条　违反本条例第二十二条规定，擅自砍伐城市树木的，由城市绿化行政主管部门责令停止侵害，按照规定补植或者采取其他补救措施，可以并处每棵二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181927f0e7b0194da20e166752c := inBand 200000 1000000
theorem rule_ff808181927f0e7b0194da20e166752c (fen : Nat) :
    fine_ff808181927f0e7b0194da20e166752c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181927f0e7b0194da20e166752c 199999, fine_ff808181927f0e7b0194da20e166752c 200000, fine_ff808181927f0e7b0194da20e166752c 1000000, fine_ff808181927f0e7b0194da20e166752c 1000001) =
    (false, true, true, false) := by decide

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文
第三十三条　违反本条例第二十八条规定，损坏城市供热设施和影响供热设施安全的，由供热行政主管部门责令限期改正，并可以对单位处五千元以上三万元以下罚款，对个人处一千元以下罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8080816ecb2302016ed02778422e39 := inBand 500000 3000000
theorem rule_ff8080816ecb2302016ed02778422e39 (fen : Nat) :
    fine_ff8080816ecb2302016ed02778422e39 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8080816ecb2302016ed02778422e39 499999, fine_ff8080816ecb2302016ed02778422e39 500000, fine_ff8080816ecb2302016ed02778422e39 3000000, fine_ff8080816ecb2302016ed02778422e39 3000001) =
    (false, true, true, false) := by decide

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文
第十条　举办学前教育机构应当向县（区）教育行政部门提出申请，教育行政部门应当自受理行政许可申请之日起三十日内，对符合举办条件的公办学前教育机构予以登记注册，对符合举办条件的民办学前教育机构颁发办学许可证。对不予许可的，应当书面说明理由。
民办学前教育机构在取得办学许可证后，应当按照有关法律、法规向县（区）民政部门申请登记。
期限余量 · 「自受理行政许可申请之日起三十日内」
-/
def left_4028abcc61277793016127e4177c231d := remaining .day 30
theorem rule_4028abcc61277793016127e4177c231d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e4177c231d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e4177c231d .day 29, left_4028abcc61277793016127e4177c231d .day 30, left_4028abcc61277793016127e4177c231d .day 31, left_4028abcc61277793016127e4177c231d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文
第二十六条　违反本条例第十九条关于机动车限制通行、禁止通行规定的，由寿县人民政府公安机关交通管理部门处以二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819ff54a6401a0855b0433151e := inBand 20000 200000
theorem rule_ff8081819ff54a6401a0855b0433151e (fen : Nat) :
    fine_ff8081819ff54a6401a0855b0433151e fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a0855b0433151e 19999, fine_ff8081819ff54a6401a0855b0433151e 20000, fine_ff8081819ff54a6401a0855b0433151e 200000, fine_ff8081819ff54a6401a0855b0433151e 200001) =
    (false, true, true, false) := by decide

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文
第四十八条　违反本条例第三十七条第二款、第三十八条第三款规定，擅自设置、撤除、侵占城市道路临时停车泊位，将城市道路临时停车泊位作为单位或者个人专用停车泊位的，责令限期改正，可以并处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8080816ecb2302016ed037aa17303a := inBand 20000 100000
theorem rule_ff8080816ecb2302016ed037aa17303a (fen : Nat) :
    fine_ff8080816ecb2302016ed037aa17303a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8080816ecb2302016ed037aa17303a 19999, fine_ff8080816ecb2302016ed037aa17303a 20000, fine_ff8080816ecb2302016ed037aa17303a 100000, fine_ff8080816ecb2302016ed037aa17303a 100001) =
    (false, true, true, false) := by decide

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文
第二十六条　违反本条例第十九条第一项规定，预拌混凝土和砂浆生产企业未采取扬尘污染防治措施的，由城市管理行政执法部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081819ff54ab801a0855b8e9e2ecd := inBand 2000000 10000000
theorem rule_ff8081819ff54ab801a0855b8e9e2ecd (fen : Nat) :
    fine_ff8081819ff54ab801a0855b8e9e2ecd fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0855b8e9e2ecd 1999999, fine_ff8081819ff54ab801a0855b8e9e2ecd 2000000, fine_ff8081819ff54ab801a0855b8e9e2ecd 10000000, fine_ff8081819ff54ab801a0855b8e9e2ecd 10000001) =
    (false, true, true, false) := by decide

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文
第二十五条　违反本条例第十六条规定，机动车排放检验机构有下列行为之一的，由生态环境行政主管部门责令停止违法行为，限期改正，并按照下列规定予以处罚：
（一）出具虚假检验报告的，没收违法所得，处以十万元以上五十万元以下罚款；情节严重的，由负责资质认定的部门取消其检验资格；
（二）拒绝参加生态环境行政主管部门组织的比对试验，处以两千元以上一万元以下罚款；
（三）未实时向市生态环境行政主管部门传送检验数据，或者未建立机动车环保检验档案并按规定保存检验信息的，处以两千元以上一万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff80808176f4df3701773d8b5a5e5e26 := inBand 10000000 50000000
theorem rule_ff80808176f4df3701773d8b5a5e5e26 (fen : Nat) :
    fine_ff80808176f4df3701773d8b5a5e5e26 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff80808176f4df3701773d8b5a5e5e26 9999999, fine_ff80808176f4df3701773d8b5a5e5e26 10000000, fine_ff80808176f4df3701773d8b5a5e5e26 50000000, fine_ff80808176f4df3701773d8b5a5e5e26 50000001) =
    (false, true, true, false) := by decide

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文
第二十六条　违反本条例第十四条第一款规定，未安装计量设施的，责令限期安装，并按照日最大取水能力计算的取水量和水资源费征收标准计征水资源费，处五千元以上二万元以下罚款；情节严重的，吊销取水许可证。计量设施不合格或者运行不正常的，责令限期更换或者修复；逾期不更换或者不修复的，按照日最大取水能力计算的取水量和水资源费征收标准计征水资源费，可以处一万元以下罚款；情节严重的，吊销取水许可证。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808181927f093101941b0b2fa5688d := inBand 500000 2000000
theorem rule_ff808181927f093101941b0b2fa5688d (fen : Nat) :
    fine_ff808181927f093101941b0b2fa5688d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181927f093101941b0b2fa5688d 499999, fine_ff808181927f093101941b0b2fa5688d 500000, fine_ff808181927f093101941b0b2fa5688d 2000000, fine_ff808181927f093101941b0b2fa5688d 2000001) =
    (false, true, true, false) := by decide

/- 《淮南市燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f610b6a612bc
原文
第十四条　庆典、婚庆、殡仪等服务经营者和物业服务、宾馆、酒店等单位，对服务对象或者服务区域违反规定燃放烟花爆竹行为不劝阻或者不报告的，由公安机关处以一千元以上二千元以下的罚款。
罚款区间 · 「一千元以上二千元以下的罚款」
-/
def fine_2c90e5ba65c68cf70166f610b6a612bc := inBand 100000 200000
theorem rule_2c90e5ba65c68cf70166f610b6a612bc (fen : Nat) :
    fine_2c90e5ba65c68cf70166f610b6a612bc fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_2c90e5ba65c68cf70166f610b6a612bc 99999, fine_2c90e5ba65c68cf70166f610b6a612bc 100000, fine_2c90e5ba65c68cf70166f610b6a612bc 200000, fine_2c90e5ba65c68cf70166f610b6a612bc 200001) =
    (false, true, true, false) := by decide

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
原文
第二十一条　违反本条例第十八条规定，新建、改建、扩建坟墓的，风景区管理机构、风景区内的权属单位、护林员应当及时发现，立即进行劝阻，并向林业行政主管部门报告；对不听劝阻的由林业行政主管部门责令停止违法行为、限期恢复原状，并处一千元以上一万元以下罚款；对逾期未恢复原状，经催告仍不履行的，由林业行政主管部门代为履行或者委托没有利益关系的第三人代为履行，代为履行所需费用由违法者承担。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081818d170bdb018d1f5fcbdf1dd1 := inBand 100000 1000000
theorem rule_ff8081818d170bdb018d1f5fcbdf1dd1 (fen : Nat) :
    fine_ff8081818d170bdb018d1f5fcbdf1dd1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081818d170bdb018d1f5fcbdf1dd1 99999, fine_ff8081818d170bdb018d1f5fcbdf1dd1 100000, fine_ff8081818d170bdb018d1f5fcbdf1dd1 1000000, fine_ff8081818d170bdb018d1f5fcbdf1dd1 1000001) =
    (false, true, true, false) := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文
第十三条　电动自行车所有人应当自购车之日起三十日内持本人身份证明、车辆来历证明和车辆出厂合格证明到公安机关交通管理部门办理登记手续。
公安机关交通管理部门应当自受理登记申请之日起三个工作日内完成登记工作。准予登记的，应当发给车辆登记证和号牌；不予登记的，应当向申请人说明不予登记的理由。
未依法登记的电动自行车，不得上道路行驶。
期限余量 · 「自受理登记申请之日起三个工作日内」
-/
def left_4028abcc61277793016127d1dbf0116d := remaining .workday 3
theorem rule_4028abcc61277793016127d1dbf0116d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d1dbf0116d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc61277793016127d1dbf0116d .workday 2, left_4028abcc61277793016127d1dbf0116d .workday 3, left_4028abcc61277793016127d1dbf0116d .workday 4, left_4028abcc61277793016127d1dbf0116d .day 3) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
