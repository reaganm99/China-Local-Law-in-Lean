import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第二十九条　业主委员会应当向业主公布下列情况和资料：
（一）业主委员会成员姓名、职责分工和联系方式；
（二）管理规约、业主大会议事规则、物业服务合同；
（三）业主大会和业主委员会的决定和决议；
（四）物业专项维修资金的筹集、使用情况；
（五）共有资金的收支和使用情况；
（六）占用业主共有道路或者其他场地用于停放汽车的车位处分使用情况；
（七）业主大会和业主委员会工作经费的收支情况、业主委员会成员工作补贴等费用情况；
（八）其他应当向业主公开的情况和资料。
前款第四项至第七项应当每半年在住宅物业管理区域显著位置公布一次，公布时间不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_80715d826da0_29 := floorMet 15
theorem rule_80715d826da0_29 (actual : Nat) : check_80715d826da0_29 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_80715d826da0_29 14, check_80715d826da0_29 15, check_80715d826da0_29 16) = (false, true, true) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第三十四条　成立物业管理委员会的，应当由物业所在地街道办事处（镇人民政府）、社区党组织、社区居（村）民委员会、社区服务机构、业主代表等组成，一般为七至十三人的单数。其中业主代表应当不少于物业管理委员会成员人数的二分之一，由街道办事处（镇人民政府）通过听取业主意见、召开座谈会等方式，在自愿参加的业主中确定。
物业管理委员会成员名单应当在住宅物业管理区域内显著位置公示，公示时间不少于七日。
数量下限 · 「不少于七日」
-/
def check_80715d826da0_34 := floorMet 7
theorem rule_80715d826da0_34 (actual : Nat) : check_80715d826da0_34 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_80715d826da0_34 6, check_80715d826da0_34 7, check_80715d826da0_34 8) = (false, true, true) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第四十一条　物业服务企业承接物业前，应当与建设单位按照合同约定共同对住宅物业管理区域内的物业共用部位、共用设施设备进行承接查验，并可以邀请物业所在地县（市）、区物业管理主管部门、街道办事处（镇人民政府）、部分业主参加。
建设单位应当在现场查验二十日前向物业服务企业移交下列资料：
（一）规划、竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图等竣工验收资料；
（二）共用设施设备的清单及安装、使用和维护保养等技术资料；
（三）物业质量保修文件和物业使用说明文件；
（四）业主名册；
（五）物业服务所必需的其他资料。
未能全部移交前款所列资料的，建设单位应当列出未移交资料的详细清单，并书面承诺补交的具体期限，最长不超过十日。
承接查验后，建设单位应当与物业服务企业签订物业承接查验协议，对物业承接查验基本情况、存在问题、解决方法及其时限、双方权利义务、违约责任等事项作出约定。
物业交接后，发现存在隐蔽工程质量问题，影响房屋结构安全和正常使用的，建设单位应当负责修复；给业主造成损失的，依法承担赔偿责任。物业服务企业擅自承接未经查验的物业，因物业共用部位、共用设施设备缺陷给业主造成损害的，依法承担相应的责任。
数量上限 · 「不超过十日」
-/
def check_80715d826da0_41 := ceilingMet 10
theorem rule_80715d826da0_41 (actual : Nat) : check_80715d826da0_41 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_80715d826da0_41 9, check_80715d826da0_41 10, check_80715d826da0_41 11) = (true, true, false) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第五十二条　物业费可以采取包干制或者酬金制等方式，具体收费方式由物业服务合同约定。
实行酬金制的，业主委员会预收的物业服务资金除支付物业服务企业的酬金外，其余部分用于物业服务合同约定的支出，由物业服务企业申请使用，据实列支，结余由业主享有，不足由业主承担。
实行酬金制的物业服务企业应当向业主大会或者全体业主公布物业服务资金年度预决算，每年不少于一次公布物业服务资金的收支情况。
数量下限 · 「不少于一次」
-/
def check_80715d826da0_52 := floorMet 1
theorem rule_80715d826da0_52 (actual : Nat) : check_80715d826da0_52 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_80715d826da0_52 0, check_80715d826da0_52 1, check_80715d826da0_52 2) = (false, true, true) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第五十三条　业主委员会应当在物业服务合同期限届满九十日前组织召开业主大会会议，决定是否续聘物业服务企业，并将决定书面告知物业服务企业。双方续约的，应当重新签订物业服务合同。
物业服务企业决定不再续签物业服务合同的，应当在物业服务合同期限届满前九十日书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外；同时书面告知物业所在地物业管理主管部门和街道办事处（镇人民政府），并在住宅物业管理区域显著位置公告。
物业服务期限届满后，业主没有依法作出续聘或者另聘物业服务企业的决定，物业服务企业继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。当事人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知对方。
物业服务合同终止后，在业主或者业主大会选聘的新物业服务企业或者决定自行管理的业主接管之前，原物业服务企业应当继续处理物业服务事项，维持正常的物业管理秩序，并可以请求业主支付该期间的物业费。
提前量 · 「提前六十日」
-/
def check_80715d826da0_53 := leadDifference 60
theorem rule_80715d826da0_53 (actual : Nat) : check_80715d826da0_53 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_80715d826da0_53 59, check_80715d826da0_53 60, check_80715d826da0_53 61) = (-1, 0, 1) := by decide

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
原文
第六十九条　物业保修期限届满后，发生下列危及房屋安全以及人身、财产安全的紧急情况，物业服务企业应当先行采取应急防范措施，业主大会或者业主委员会可以依法申请使用物业专项维修资金：
（一）外墙、屋面渗漏的；
（二）电梯发生故障危及人身安全的；
（三）公共护（围）栏破损严重，危及人身安全的；
（四）楼顶、楼体外立面有脱落危险的；
（五）专用排水设施因坍塌、堵塞、爆裂等造成功能障碍的；
（六）消防设施出现功能障碍，住宅物业管理区域存在重大火灾隐患的；
（七）危及房屋安全或者人身安全的其他情形。
应急维修工程竣工验收后，应当将经过审计的物业专项维修资金使用总额以及业主分摊情况在住宅物业管理区域内显著位置公示，公示期限不少于十五日。
数量下限 · 「不少于十五日」
-/
def check_80715d826da0_69 := floorMet 15
theorem rule_80715d826da0_69 (actual : Nat) : check_80715d826da0_69 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_80715d826da0_69 14, check_80715d826da0_69 15, check_80715d826da0_69 16) = (false, true, true) := by decide

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文
第三十一条　在道路停车泊位停放车辆的，应当按照规定停放，持续占用免费道路停车泊位不得超过四十八小时。
数量上限 · 「不得超过四十八小时」
-/
def check_afc6089e8fc8_31 := ceilingMet 48
theorem rule_afc6089e8fc8_31 (actual : Nat) : check_afc6089e8fc8_31 actual = true ↔ actual - 48 = 0 :=
  ceiling_excess 48 actual
example : (check_afc6089e8fc8_31 47, check_afc6089e8fc8_31 48, check_afc6089e8fc8_31 49) = (true, true, false) := by decide

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文
第三十一条　违反本条例第十八条第一款第三项规定的，由城市管理部门责令改正，可以对养犬人处以二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_eec5fca10179_31 := ceilingMet 20000
theorem rule_eec5fca10179_31 (actual : Nat) : check_eec5fca10179_31 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_eec5fca10179_31 19999, check_eec5fca10179_31 20000, check_eec5fca10179_31 20001) = (true, true, false) := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文
第二十五条　拟向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第五章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
常务委员会依照前款规定审议地方性法规案，应当通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈；专门委员会、常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
常务委员会对拟提请市人民代表大会审议的地方性法规案，应当将法规草案向社会公布，广泛征求意见。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
数量下限 · 「不少于三十日」
-/
def check_c2deb917b3d7_25 := floorMet 30
theorem rule_c2deb917b3d7_25 (actual : Nat) : check_c2deb917b3d7_25 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c2deb917b3d7_25 29, check_c2deb917b3d7_25 30, check_c2deb917b3d7_25 31) = (false, true, true) := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文
第三十三条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_c2deb917b3d7_33 := moreThanHalf
theorem rule_c2deb917b3d7_33 (total yes : Nat) :
    check_c2deb917b3d7_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c2deb917b3d7_33 6 3, check_c2deb917b3d7_33 6 4, check_c2deb917b3d7_33 5 3, check_c2deb917b3d7_33 5 6, check_c2deb917b3d7_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文
第四十八条　地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将法规草案、对法规草案的说明及相关资料报送省人民代表大会常务委员会，发送县（市）、区人民代表大会常务委员会、有关机关、组织、基层立法联系点和专家等方面征求意见，并将法规草案及其说明等向社会公布，广泛征求意见，向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
各机关、组织、公民等方面提出的意见送法制工作委员会，由法制工作委员会将意见整理后送有关专门委员会或者常务委员会工作机构，并根据需要，印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_c2deb917b3d7_48 := floorMet 30
theorem rule_c2deb917b3d7_48 (actual : Nat) : check_c2deb917b3d7_48 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c2deb917b3d7_48 29, check_c2deb917b3d7_48 30, check_c2deb917b3d7_48 31) = (false, true, true) := by decide

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文
第五十三条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c2deb917b3d7_53 := moreThanHalf
theorem rule_c2deb917b3d7_53 (total yes : Nat) :
    check_c2deb917b3d7_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c2deb917b3d7_53 6 3, check_c2deb917b3d7_53 6 4, check_c2deb917b3d7_53 5 3, check_c2deb917b3d7_53 5 6, check_c2deb917b3d7_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文
第十七条　市、县（市、区）人民政府应当自历史文化名城、街区、名镇、名村、传统村落批准公布之日起一年内组织编制完成相应保护规划，并依法报请批准。
编制历史文化名城、街区、名镇、名村、传统村落保护规划应当与国土空间规划相衔接，维护历史文化遗产的真实性、完整性，保护和延续传统格局、历史风貌和空间尺度，保护与其相互依存的人文景观、自然景观和背景环境，加强建筑高度和建筑形态、景观视廊以及其他相关要素的管控、引导，实施整体保护、系统保护、全面保护。
保护规划草案应当依法予以公示，公示时间不少于三十日，可以采取论证会、听证会等方式征求有关部门、专家、利害关系人和社会公众意见。保护规划报送审批文件中应当附具意见采纳情况及理由；经过听证的，还应当附具听证笔录。
保护规划经批准后，按照法定程序公布。
数量下限 · 「不少于三十日」
-/
def check_ce53811ab09c_17 := floorMet 30
theorem rule_ce53811ab09c_17 (actual : Nat) : check_ce53811ab09c_17 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ce53811ab09c_17 29, check_ce53811ab09c_17 30, check_ce53811ab09c_17 31) = (false, true, true) := by decide

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文
第五十八条　违反本条例规定，损毁历史建筑保护标志的，由住房和城乡建设部门给予警告，可以并处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_ce53811ab09c_58 := ceilingMet 50000
theorem rule_ce53811ab09c_58 (actual : Nat) : check_ce53811ab09c_58 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_ce53811ab09c_58 49999, check_ce53811ab09c_58 50000, check_ce53811ab09c_58 50001) = (true, true, false) := by decide

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
原文
第二十五条　居民住宅二次供水运营、维护和管理单位应当定期对水质进行检测，每半年至少一次对二次供水设施进行清洗、消毒，保证二次供水水质符合国家规定的标准。
数量下限 · 「至少一次」
-/
def check_150bbff7aa16_25 := floorMet 1
theorem rule_150bbff7aa16_25 (actual : Nat) : check_150bbff7aa16_25 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_150bbff7aa16_25 0, check_150bbff7aa16_25 1, check_150bbff7aa16_25 2) = (false, true, true) := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文
第三十二条　在城市、镇规划区内需要临时用地的，建设单位或者个人应当向自然资源和规划主管部门申请核发临时建设用地规划许可证，申请办理临时用地手续。
临时建设用地规划许可证有效期一般不得超过两年。确需延长的，应当在期限届满三十日前，向自然资源和规划主管部门申请办理临时建设用地规划许可的延期手续，延长期限不得超过一年。
数量上限 · 「不得超过两年」
-/
def check_759c76a728db_32 := ceilingMet 2
theorem rule_759c76a728db_32 (actual : Nat) : check_759c76a728db_32 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_759c76a728db_32 1, check_759c76a728db_32 2, check_759c76a728db_32 3) = (true, true, false) := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文
第三十三条　建设临时建筑物、构筑物或者临时管线工程的，建设单位或者个人应当向自然资源和规划主管部门申请办理临时建设工程规划许可证。
临时建筑物、构筑物批准使用期限一般不得超过两年。确需延长的，应当在期限届满三十日前，向自然资源和规划主管部门申请办理延期手续，延长期限不得超过一年。
临时建设不得擅自改变使用性质。因城市、镇建设需要拆除或者使用期限届满的，建设单位或者个人应当自行拆除，清场退地。
数量上限 · 「不得超过两年」
-/
def check_759c76a728db_33 := ceilingMet 2
theorem rule_759c76a728db_33 (actual : Nat) : check_759c76a728db_33 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_759c76a728db_33 1, check_759c76a728db_33 2, check_759c76a728db_33 3) = (true, true, false) := by decide

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
原文
第五十三条　设计单位未依据经审定的建设工程设计方案向建设单位或者个人提供施工图设计文件的，由自然资源和规划主管部门责令限期改正，处以合同约定的设计费一倍以上二倍以下的罚款。情节严重的，责令停业整顿，提请原发证机关降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_759c76a728db_53 := scaledBand 1 2
theorem rule_759c76a728db_53 (base paid : Nat) :
    check_759c76a728db_53 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_759c76a728db_53 101 100, check_759c76a728db_53 101 101, check_759c76a728db_53 101 202, check_759c76a728db_53 101 203, check_759c76a728db_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《徐州市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a8ab70e7344
原文
第九条　组织实施成片区城市建筑外立面改造的，组织实施单位应当编制改造规划方案。
改造规划方案应当予以公示，公示时间不少于十日，并采取论证会、座谈会或者其他方式征求公众的意见。
改造规划方案应当经市人民政府批准后实施。
数量下限 · 「不少于十日」
-/
def check_c7341430f932_9 := floorMet 10
theorem rule_c7341430f932_9 (actual : Nat) : check_c7341430f932_9 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_c7341430f932_9 9, check_c7341430f932_9 10, check_c7341430f932_9 11) = (false, true, true) := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文
第七条　建设工程项目的绿化用地面积占建设工程项目用地总面积的比例指标，应当符合下列规定：
（一）新建居住区不得低于百分之三十；
（二）新建高等院校、医院、疗（休）养院以及体育场（馆）等不得低于百分之三十五；
（三）旧城改造区前两项相关绿化用地比例指标可以降低五个百分点；
（四）工业、商业、城市道路以及其他建设工程项目绿化用地比例指标按照国家和省有关规定执行。
比例下限 · 「不得低于百分之三十五」
-/
def check_8d4a2f4ec2d1_7 := fractionMin 35 100
theorem rule_8d4a2f4ec2d1_7 (total part : Nat) :
    check_8d4a2f4ec2d1_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_8d4a2f4ec2d1_7 100 34, check_8d4a2f4ec2d1_7 100 35, check_8d4a2f4ec2d1_7 100 36, check_8d4a2f4ec2d1_7 0 0, check_8d4a2f4ec2d1_7 100 101) =
    (false, true, true, false, false) := by decide

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文
第二十八条　敷设各类管线，在设计或者施工时，应当避让现有树木。敷设排水、供水、供气、电缆等管线距树干外缘不得少于一米；敷设供热管线的，不得少于一点五米。
数量下限 · 「不得少于一米」
-/
def check_8d4a2f4ec2d1_28 := floorMet 1
theorem rule_8d4a2f4ec2d1_28 (actual : Nat) : check_8d4a2f4ec2d1_28 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_8d4a2f4ec2d1_28 0, check_8d4a2f4ec2d1_28 1, check_8d4a2f4ec2d1_28 2) = (false, true, true) := by decide

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文
第二十五条　市、县（市）、区教育主管部门和中小学应当采取下列措施，促进学生德智体美劳全面发展：
（一）将社会主义核心价值观教育贯穿教育教学全过程，增强学生的社会责任感、创新精神、实践能力和法治意识；
（二）采取多种方式丰富教学内容，确保达到国家规定的学业质量标准；
（三）按照国家课程规定实施体育教育，开展普及型校园体育项目，保证学生每日在校锻炼时间不少于一小时，每年至少举办一次学生运动会；
（四）按照国家课程规定实施艺术教育，设立艺术特色课程，开展校园艺术活动，每年至少举办一次学生艺术节；
（五）开展考察探究、社会服务、设计制作、职业体验等综合实践活动，劳动教育课时不少于综合实践活动课时的一半；
（六）推进小学、初中和普通高中全学段协同的创新人才培养，促进学生多样化发展；
（七）开设心理健康教育课程，设置心理辅导室，开展学生心理咨询和心理辅导，进行心理健康危机预防、预警和干预。
数量下限 · 「不少于一小时」
-/
def check_66676db82969_25 := floorMet 1
theorem rule_66676db82969_25 (actual : Nat) : check_66676db82969_25 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_66676db82969_25 0, check_66676db82969_25 1, check_66676db82969_25 2) = (false, true, true) := by decide

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
原文
第十三条　变更、终止学前教育机构，依法应当报县（市、区）教育行政部门审核批准的，学前教育机构应当提前六十日提出申请。学前教育机构终止时，应当依法进行财务清算和债务清偿，妥善安置好学龄前儿童。
学前教育机构应当依法办理变更、注销登记。
提前量 · 「提前六十日」
-/
def check_1c57a82d2139_13 := leadDifference 60
theorem rule_1c57a82d2139_13 (actual : Nat) : check_1c57a82d2139_13 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_1c57a82d2139_13 59, check_1c57a82d2139_13 60, check_1c57a82d2139_13 61) = (-1, 0, 1) := by decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文
第三十条　以液氨为介质的冷库及制冷系统的安全设施、条件、工艺和生产，应当符合下列要求：
（一）包装间、分割间、产品整理间等人员较多生产场所的空调系统，不得采用氨直接蒸发制冷系统；
（二）快速冻结装置设置在单独的作业间内，且作业间内作业人员数量不得超过九人；
（三）法律、法规和国家标准、行业标准规定的其他要求。
数量上限 · 「不得超过九人」
-/
def check_5de143724a26_30 := ceilingMet 9
theorem rule_5de143724a26_30 (actual : Nat) : check_5de143724a26_30 actual = true ↔ actual - 9 = 0 :=
  ceiling_excess 9 actual
example : (check_5de143724a26_30 8, check_5de143724a26_30 9, check_5de143724a26_30 10) = (true, true, false) := by decide

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
原文
第三十三条　生产经营单位的工会参与安全生产工作。未建立工会的，应当推举至少一名从业人员作为职工代表，参与安全生产工作。
数量下限 · 「至少一名」
-/
def check_5de143724a26_33 := floorMet 1
theorem rule_5de143724a26_33 (actual : Nat) : check_5de143724a26_33 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_5de143724a26_33 0, check_5de143724a26_33 1, check_5de143724a26_33 2) = (false, true, true) := by decide

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文
第十四条　工会劳动法律监督员向被调查单位和个人调查、取证时，应当遵守以下规定：
（一）参加调查、取证的人员不少于二人，并出示委托调查证明和工会劳动法律监督证；
（二）全面、客观地收集用人单位违反劳动法律、法规有关的材料；
（三）为举报人保密，保守用人单位的商业秘密。
委托调查证明应当写明调查人员、调查事项、调查范围等内容。
数量下限 · 「不少于二人」
-/
def check_48f8df0f15a1_14 := floorMet 2
theorem rule_48f8df0f15a1_14 (actual : Nat) : check_48f8df0f15a1_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_48f8df0f15a1_14 1, check_48f8df0f15a1_14 2, check_48f8df0f15a1_14 3) = (false, true, true) := by decide

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文
第二十条　农贸市场经营管理者应当履行下列职责：
（一）建立健全农贸市场内农副产品质量安全监督管理、公共安全管理、环境卫生管理、经营秩序管理等日常管理制度并组织落实；
（二）核验和复印保存场内经营者的证照等资料，对入场销售自产食用农产品的农民进行登记；
（三）加强对农贸市场内使用的计量器具的管理，并按照国家规定登记造册；在市场明显位置设置合格计量器具，无偿提供消费者复核计量数据；
（四）查验食用农产品产地证明或者购货凭证、合格证明文件，并留存相关证明文件不少于六个月；
（五）对无产地证明或者购货凭证、合格证明文件的食用农产品，应当进行抽样检验或者快速检测，检验或者检测合格后方可入场销售；
（六）经营动物、动物产品的农贸市场应当具备相关动物防疫条件，依法建立并落实清洗消毒和无害化处理制度，遵守区域隔离等相关规定；
（七）设置符合标准的垃圾分类收集容器，督促场内经营者分类投放垃圾，按照要求对垃圾进行分类和处理；
（八）落实市容环卫责任区制度，按照国家以及省城市市容标准、城市环境卫生质量标准履行市容环境卫生职责；
（九）建立健全病媒生物预防控制制度，设置病媒生物预防控制设施，落实专人负责病媒生物预防控制工作，确保农贸市场内病媒生物密度控制在国家规定的范围内；
（十）分类设置经营区域、摊位和店铺，实行分区销售；
（十一）发现农贸市场内的违法行为及时制止并立即报告相关部门或者机构进行查处；
（十二）法律、法规规定的其他职责。
农产品批发市场经营管理者应当印制统一格式的销售凭证，载明食用农产品名称、产地、数量、销售日期以及销售者名称、地址、联系方式等项目。
数量下限 · 「不少于六个月」
-/
def check_43566d1db24d_20 := floorMet 6
theorem rule_43566d1db24d_20 (actual : Nat) : check_43566d1db24d_20 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_43566d1db24d_20 5, check_43566d1db24d_20 6, check_43566d1db24d_20 7) = (false, true, true) := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文
第二十四条　新建、改建、扩建的房屋应当实施白蚁预防处理。建设项目开工前，建设单位应当与白蚁防治单位签订白蚁预防合同。
白蚁防治单位应当建立健全白蚁防治质量保证体系，按照国家和地方有关房屋白蚁防治的施工技术规范和操作程序进行防治。白蚁预防包治期限不得低于十五年，包治期限自工程交付使用之日起计算。
数量下限 · 「不得低于十五年」
-/
def check_63d14417e4a3_24 := floorMet 15
theorem rule_63d14417e4a3_24 (actual : Nat) : check_63d14417e4a3_24 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_63d14417e4a3_24 14, check_63d14417e4a3_24 15, check_63d14417e4a3_24 16) = (false, true, true) := by decide

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文
第三十七条　危险房屋应当按照下列规定治理：
（一）采取适当的安全技术措施尚能短期使用的房屋，可以观察使用，观察使用期限不超过五年，并由专业机构进行全程安全监测，观察使用期满后应当重新鉴定；
（二）采取适当技术措施后，可解除危险的房屋，可以处理使用；
（三）减少使用荷载后能够安全使用的房屋，可以变更使用；
（四）无修缮价值，暂时不便拆除，且不危及相邻建筑和他人安全的房屋，应当立即停止使用；
（五）整幢建筑危险并可能危及公共安全，且已无修缮价值的房屋，应当立即拆除。
可以观察使用或者处理使用的危险房屋需要实施加固处理的，应当委托具有相应资质等级的设计、施工单位实施。
涉及房屋共有部分的维修和治理，可以依法申请使用住宅专项维修资金。
数量上限 · 「不超过五年」
-/
def check_63d14417e4a3_37 := ceilingMet 5
theorem rule_63d14417e4a3_37 (actual : Nat) : check_63d14417e4a3_37 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_63d14417e4a3_37 4, check_63d14417e4a3_37 5, check_63d14417e4a3_37 6) = (true, true, false) := by decide

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
原文
第八条　新建、改建、扩建建设工程中涉及公共排水与污水处理设施的，生态环境部门在生态环境影响评价时应当征求排水行政主管部门的意见。
建设单位向自然资源和规划部门申请规划许可、审核建设工程设计方案时，应当编制排水设计方案，自然资源和规划部门应当征求排水行政主管部门的意见，排水行政主管部门应当就排水设计方案是否符合排水、污水处理、雨污分流规划和相关设计规范提出意见。建设单位应当按照确认的排水设计方案进行建设。
排水设计方案应当包括建设项目的区域排水系统、项目汇水分区、管网布置等内容。
排水行政主管部门应当加强排水设施建设的指导和监督。排水设施隐蔽工程覆土前，建设单位应当组织专项验收，并提前三日通知排水行政主管部门。排水行政主管部门应当派员参加。
提前量 · 「提前三日」
-/
def check_a5a38bfea25f_8 := leadDifference 3
theorem rule_a5a38bfea25f_8 (actual : Nat) : check_a5a38bfea25f_8 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_a5a38bfea25f_8 2, check_a5a38bfea25f_8 3, check_a5a38bfea25f_8 4) = (-1, 0, 1) := by decide

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文
第十六条　个人信息处理活动应当严格遵循合法、正当、必要和诚信原则，不得通过误导、欺诈、胁迫等方式处理个人信息。
处理敏感个人信息应当具有特定目的以及充分必要性，采取严格保护措施并取得个人单独同意；法律、行政法规规定处理敏感个人信息应当取得书面同意的，从其规定。
处理不满十四周岁未成年人个人信息的，应当取得未成年人的父母或者其他监护人同意，并制定专门的个人信息处理规则。
未满周岁 · 「不满十四周岁」
-/
def check_bbd1aecc70a7_16 := younger 14
theorem rule_bbd1aecc70a7_16 (actual : Nat) : check_bbd1aecc70a7_16 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_bbd1aecc70a7_16 13, check_bbd1aecc70a7_16 14, check_bbd1aecc70a7_16 15) = (true, false, false) := by decide

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
原文
第三十条　旅行社应当保存旅游合同、缴费票据等相关资料，保存期不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_fd78f67ece92_30 := floorMet 3
theorem rule_fd78f67ece92_30 (actual : Nat) : check_fd78f67ece92_30 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_fd78f67ece92_30 2, check_fd78f67ece92_30 3, check_fd78f67ece92_30 4) = (false, true, true) := by decide

/- 《徐州市景区土地和建筑物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6668f1564
原文
第十条　未经批准，景区内国有建筑物不得转让或者出租。因完善景区功能确需转让、出租的，由使用单位提出申请，经履行国有资产监督管理的部门或者机构审核，报同级人民政府批准，按照规定的程序公开竞拍。
经批准准予出租的，出租期限不得超过五年。承租人在租赁期内不得改变其规划用途。
数量上限 · 「不得超过五年」
-/
def check_60a15d8de365_10 := ceilingMet 5
theorem rule_60a15d8de365_10 (actual : Nat) : check_60a15d8de365_10 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_60a15d8de365_10 4, check_60a15d8de365_10 5, check_60a15d8de365_10 6) = (true, true, false) := by decide

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文
第九条　监事会集体行使职权，作出的民主理财决定或者意见应当经监事会成员过半数同意。
过半数 · 「过半数」
-/
def check_430f518651dd_9 := moreThanHalf
theorem rule_430f518651dd_9 (total yes : Nat) :
    check_430f518651dd_9 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_430f518651dd_9 6 3, check_430f518651dd_9 6 4, check_430f518651dd_9 5 3, check_430f518651dd_9 5 6, check_430f518651dd_9 0 0) =
    (false, true, true, false, false) := by decide

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文
第二十五条　市、县（市）、区人民政府和相关部门应当将信息无障碍纳入无障碍环境建设规划，采取措施推动政务和公共服务网站的信息无障碍建设，为残疾人获取公共信息提供便利。
公共服务机构应当提供语音、文字提示、盲文、手语等无障碍服务。
电视台应当每周至少一次免费开播手语新闻节目，并加配字幕。
鼓励通信行业运营商为视力、听力、言语残疾人等特定群体信息消费提供适合的产品和优惠服务。鼓励各类服务行业提供手语交流服务。
数量下限 · 「至少一次」
-/
def check_77dfcd2e29d2_25 := floorMet 1
theorem rule_77dfcd2e29d2_25 (actual : Nat) : check_77dfcd2e29d2_25 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_77dfcd2e29d2_25 0, check_77dfcd2e29d2_25 1, check_77dfcd2e29d2_25 2) = (false, true, true) := by decide

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文
第五十三条　违反本条例第四十七条第五项规定，在行洪河道内设置光伏发电设施、风力发电设施、广告牌、固定餐饮船或者储物罐等妨碍行洪安全的设施的，由水行政主管部门责令停止违法行为，排除妨碍或者采取其他补救措施，可以处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_1e49854159e3_53 := ceilingMet 5000000
theorem rule_1e49854159e3_53 (actual : Nat) : check_1e49854159e3_53 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_1e49854159e3_53 4999999, check_1e49854159e3_53 5000000, check_1e49854159e3_53 5000001) = (true, true, false) := by decide

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
原文
第四十一条　修建道路、停电、停水、切断通信线路等可能影响灭火、应急救援的，建设单位应当提前二十四小时告知当地消防救援机构。应急抢修的，抢修单位应当即时告知。
提前量 · 「提前二十四小时」
-/
def check_87418de26d2b_41 := leadDifference 24
theorem rule_87418de26d2b_41 (actual : Nat) : check_87418de26d2b_41 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_87418de26d2b_41 23, check_87418de26d2b_41 24, check_87418de26d2b_41 25) = (-1, 0, 1) := by decide

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文
第三十三条　生活垃圾收集、运输、处理单位在约定服务期内，不得擅自停业、歇业。确需停业、歇业的，应当提前六个月书面向环境卫生主管部门报告。
提前量 · 「提前六个月」
-/
def check_ccf36245318f_33 := leadDifference 6
theorem rule_ccf36245318f_33 (actual : Nat) : check_ccf36245318f_33 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_ccf36245318f_33 5, check_ccf36245318f_33 6, check_ccf36245318f_33 7) = (-1, 0, 1) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第十条　学校、幼儿园、医院、车站、宾馆、商场、体育场馆、展览馆、公园等公共场所使用的电梯，应当配置具有运行参数采集功能和图像采集功能的电梯安全运行监控系统，并保持正常运行。
住宅等其他建筑新配置的电梯，应当配置具有运行参数采集功能和图像采集功能的电梯安全运行监控系统，并保持正常运行。
进行重大维修或者改造的既有电梯，应当配置具有运行参数采集功能的电梯安全运行监控系统，有条件的应当配置具有图像采集功能的电梯安全运行监控系统，并保持正常运行。
监控数据的保存期限不少于三十日。视频图像信息的采集、保管、调取和使用应当依法进行，不得利用视频图像信息非法获取国家秘密、商业秘密或者侵犯公民个人隐私等合法权益。
数量下限 · 「不少于三十日」
-/
def check_5df0436db855_10 := floorMet 30
theorem rule_5df0436db855_10 (actual : Nat) : check_5df0436db855_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5df0436db855_10 29, check_5df0436db855_10 30, check_5df0436db855_10 31) = (false, true, true) := by decide

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文
第二十四条　电梯维护保养单位应当履行下列义务：
（一）制定电梯维护保养方案，建立电梯维护保养档案，档案保存期限不得少于四年；
（二）至少每十五日对电梯进行一次清洁、润滑、调整和检查，相关维保信息经电梯使用单位签字确认后上传至电梯智慧化监管平台；
（三）至少每六个月按照本单位作业指导书对维护保养的电梯进行一次自行检测，并向电梯使用单位出具检测报告；
（四）协助电梯使用单位制定电梯安全运行管理制度和电梯事故应急预案；
（五）在电梯轿厢内或者出入口的显著位置公示本单位名称及应急救援电话、维护保养信息；
（六）设立二十四小时值班电话，接到故障通知后及时予以排除；
（七）除不可抗力外，接到乘客被困故障报告后，三十分钟内赶到现场实施救援；
（八）对电梯维护保养作业人员进行安全教育和技术培训；
（九）发现电梯不符合安全技术规范要求、存在事故隐患的，应当书面告知电梯使用单位暂停使用，同时书面向特种设备安全监督管理部门报告；
（十）法律、法规规定的其他安全管理义务。
数量下限 · 「不得少于四年」
-/
def check_5df0436db855_24 := floorMet 4
theorem rule_5df0436db855_24 (actual : Nat) : check_5df0436db855_24 actual = true ↔ 4 - actual = 0 :=
  floor_gap 4 actual
example : (check_5df0436db855_24 3, check_5df0436db855_24 4, check_5df0436db855_24 5) = (false, true, true) := by decide

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文
第四十三条　县（市）、区人民政府设立的人民调解委员会，专职调解员不少于六人；镇人民政府、街道办事处设立的人民调解委员会，专职调解员不少于二人；村（居）民委员会设立的人民调解委员会，专职调解员不少于一人。
加强公安派出所、司法所、网格化机构、人民法庭等基层单位矛盾纠纷预防化解力量。
鼓励和支持有法律工作经历的人才、社会工作专业人员以及其他专业性人才担任调解员或者调解工作专业顾问。
鼓励和支持人大代表、政协委员、社区工作者、新乡贤、志愿者等参与矛盾纠纷预防化解工作。
数量下限 · 「不少于六人」
-/
def check_a94ebaa7eec6_43 := floorMet 6
theorem rule_a94ebaa7eec6_43 (actual : Nat) : check_a94ebaa7eec6_43 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_a94ebaa7eec6_43 5, check_a94ebaa7eec6_43 6, check_a94ebaa7eec6_43 7) = (false, true, true) := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文
第四十六条　发生轨道交通客流量激增等情况时，轨道交通经营单位应当采取增加运力等措施进行疏导；可能影响运营安全的，可以采取限流、甩站、封站、暂停运营等措施。
轨道交通经营单位采取封站、暂停运营等措施应当及时告知公众，并向市交通运输主管部门报告。
组织运动会、演出等大型活动，需要提前、延迟轨道交通运营或者增加轨道交通运力的，主办单位应当提前十个工作日与轨道交通经营单位协商，并配合轨道交通经营单位做好相关工作。
提前量 · 「提前十个工作日」
-/
def check_9394495c249c_46 := leadDifference 10
theorem rule_9394495c249c_46 (actual : Nat) : check_9394495c249c_46 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_9394495c249c_46 9, check_9394495c249c_46 10, check_9394495c249c_46 11) = (-1, 0, 1) := by decide

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文
第五十一条　违反本条例第三十七条规定，轨道交通经营单位有权予以制止，由市交通运输主管部门责令改正，可以对个人处五千元以下罚款，对单位处三万元以下罚款；造成损失的，依法承担民事责任；违反治安管理规定的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五千元以下罚款」
-/
def check_9394495c249c_51 := ceilingMet 500000
theorem rule_9394495c249c_51 (actual : Nat) : check_9394495c249c_51 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_9394495c249c_51 499999, check_9394495c249c_51 500000, check_9394495c249c_51 500001) = (true, true, false) := by decide

end LocalLaw.Supplement
