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

/- 《益阳市中心城区资江两岸风貌管控若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b4b04974b2c7d
原文
第十二条　本规定自2023年12月1日起施行。
施行日 · 「本规定自2023年12月1日起施行。」
-/
def check_f82e0f3bdfe6_12 := reached 20231201
theorem rule_f82e0f3bdfe6_12 (d : Nat) (h : check_f82e0f3bdfe6_12 d) (later : Nat) (le : d ≤ later) :
    check_f82e0f3bdfe6_12 later := reached_later h le
example : ¬ check_f82e0f3bdfe6_12 20231130 ∧ check_f82e0f3bdfe6_12 20231201 := by
  unfold check_f82e0f3bdfe6_12 reached
  decide

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文
第三十八条　报请批准的地方性法规在省人民代表大会常务委员会批准后三十日内，由市人民代表大会常务委员会发布公告予以公布，并在《益阳日报》上刊登公告和地方性法规全文。公告中应当载明该地方性法规的制定机关、通过和施行日期，并注明批准机关和批准时间。
地方性法规公布后，应当将地方性法规文本以及草案的说明、审议结果报告等在《益阳市人民代表大会常务委员会公报》和益阳人大网上全文刊登。在市人民代表大会常务委员会公报上刊登的地方性法规文本为标准文本。地方性法规被修改的，应当公布新的地方性法规文本。地方性法规被废止的，应当由市人民代表大会常务委员会发布公告予以公布。
地方性法规发布公告予以公布之日起十日内，市人民代表大会常务委员会应当将有关地方性法规标准文本和公告等书面报送省人民代表大会常务委员会。
日数余量 · 「三十日内」
-/
def check_239aa8b2b51d_38 := remaining .day 30
theorem rule_239aa8b2b51d_38 (used : Nat) :
    (∃ r : Int, check_239aa8b2b51d_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_239aa8b2b51d_38 .day 29, check_239aa8b2b51d_38 .day 30, check_239aa8b2b51d_38 .day 31, check_239aa8b2b51d_38 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文
第四十一条　地方性法规解释草案表决稿以市人民代表大会常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。地方性法规解释作出后，应当自公布之日起三十日内报省人民代表大会常务委员会备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_239aa8b2b51d_41 := remaining .day 30
theorem rule_239aa8b2b51d_41 (used : Nat) :
    (∃ r : Int, check_239aa8b2b51d_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_239aa8b2b51d_41 .day 29, check_239aa8b2b51d_41 .day 30, check_239aa8b2b51d_41 .day 31, check_239aa8b2b51d_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文
第五十三条　市人民代表大会常务委员会应当建立健全地方性法规贯彻实施机制，做好地方性法规的宣传、立法后评估、执法检查等工作。
新制定的地方性法规通过后，地方性法规实施机关应当制定地方性法规实施工作方案，保障地方性法规全面、正确、有效实施。
新制定的地方性法规实施满两年的，地方性法规实施机关应当自期满之日起六十日内向市人民代表大会常务委员会报告地方性法规实施情况。
日数余量 · 「自期满之日起六十日内」
-/
def check_239aa8b2b51d_53 := remaining .day 60
theorem rule_239aa8b2b51d_53 (used : Nat) :
    (∃ r : Int, check_239aa8b2b51d_53 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_239aa8b2b51d_53 .day 59, check_239aa8b2b51d_53 .day 60, check_239aa8b2b51d_53 .day 61, check_239aa8b2b51d_53 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文
第十五条　农村村民申请建设住房，有下列情形之一的，不予批准：
（一）不符合村庄规划的；
（二）将住房出卖、出租、出借、赠与他人或者改作经营场所等非生活居住用房的；
（三）因项目建设拆除住房，但已经得到住房安置的；
（四）所申请的宅基地存在权属争议的；
（五）法律、法规规定不予批准的其他情形。
任一情形 · 「农村村民申请建设住房，有下列情形之一的，不予批准：」
-/
def check_22518f8f11f9_15 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_22518f8f11f9_15 (x1 x2 x3 x4 x5 : Bool) :
    check_22518f8f11f9_15 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_22518f8f11f9_15, and_assoc]
example : (check_22518f8f11f9_15 false false false false false, check_22518f8f11f9_15 false false false false true, check_22518f8f11f9_15 true false false false false) =
    (false, true, true) := by decide

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文
第十七条　农村村民申请建设住房应当按下列程序办理审批手续：
（一）建设住房申请人向村民委员会提出申请，经村民委员会出具书面意见后，由村民委员会报送乡镇人民政府审核；
（二）乡镇人民政府应当自收到村民申请建设住房相关材料之日起五个工作日内，组织有关单位和人员进行现场核查。经核查符合批准条件的，由乡镇人民政府依法办理规划许可和用地审批手续；不符合批准条件的，退回申请材料，并书面告知不予批准的理由；
（三）农村村民住房建设涉及占用农用地、林地的，应当按照《中华人民共和国土地管理法》等有关法律法规办理转用审批手续。
工作日数余量 · 「自收到村民申请建设住房相关材料之日起五个工作日内」
-/
def check_22518f8f11f9_17 := remaining .workday 5
theorem rule_22518f8f11f9_17 (used : Nat) :
    (∃ r : Int, check_22518f8f11f9_17 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_22518f8f11f9_17 .workday 4, check_22518f8f11f9_17 .workday 5, check_22518f8f11f9_17 .workday 6, check_22518f8f11f9_17 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文
第十八条　乡镇人民政府应当在建设住房申请人取得建设规划和建设用地审批手续后五个工作日内，组织有关单位和人员到现场定位放线。
工作日数余量 · 「五个工作日内」
-/
def check_22518f8f11f9_18 := remaining .workday 5
theorem rule_22518f8f11f9_18 (used : Nat) :
    (∃ r : Int, check_22518f8f11f9_18 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_22518f8f11f9_18 .workday 4, check_22518f8f11f9_18 .workday 5, check_22518f8f11f9_18 .workday 6, check_22518f8f11f9_18 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文
第三十条　未取得建设规划批准或者未按照批准的建设规划进行建设的，由乡镇人民政府责令停止建设，限期改正。当事人应当自接到停止建设通知书之日起立即停止建设，并在十五日内采取改正措施，消除对规划实施的影响；对逾期不改正或者无法采取改正措施消除影响的，可以责令限期拆除。经责令不自行拆除的，乡镇人民政府可以组织拆除。
日数余量 · 「十五日内」
-/
def check_22518f8f11f9_30 := remaining .day 15
theorem rule_22518f8f11f9_30 (used : Nat) :
    (∃ r : Int, check_22518f8f11f9_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_22518f8f11f9_30 .day 14, check_22518f8f11f9_30 .day 15, check_22518f8f11f9_30 .day 16, check_22518f8f11f9_30 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文
第十七条　禁止在山体保护范围内实施下列行为： 
（一）擅自挖山、采石、采砂、取土、开垦林地； 
（二）非法采伐、移植、毁坏林木，采挖重点保护野生植物，非法狩猎；
（三）擅自在森林防火区内野外用火；
（四）倾倒或者堆放垃圾、工业废渣、砂石等废弃物； 
（五）其他破坏山体生态、景观的行为。
禁止行为 · 「禁止在山体保护范围内实施下列行为：」
-/
def check_0aa0c0866e5c_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_0aa0c0866e5c_17 (x1 x2 x3 x4 x5 : Bool) :
    check_0aa0c0866e5c_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_0aa0c0866e5c_17, and_assoc]
example : (check_0aa0c0866e5c_17 false false false false false, check_0aa0c0866e5c_17 false false false false true, check_0aa0c0866e5c_17 true false false false false) =
    (false, true, true) := by decide

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文
第十八条　禁止在水体保护范围内实施下列行为：
（一）擅自采砂，填埋水体；
（二）倾倒垃圾、工业废渣等废弃物；
（三）排放未经处理或处理未达标的废水和油类、酸液、碱液等有毒有害液体；
（四）投肥、投饵养殖；
（五）随意丢弃动物尸体，排放未经处理的畜禽养殖废弃物；
（六）其他破坏水体生态、景观，影响水质的行为。
禁止行为 · 「禁止在水体保护范围内实施下列行为：」
-/
def check_0aa0c0866e5c_18 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0aa0c0866e5c_18 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0aa0c0866e5c_18 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0aa0c0866e5c_18, and_assoc]
example : (check_0aa0c0866e5c_18 false false false false false false, check_0aa0c0866e5c_18 false false false false false true, check_0aa0c0866e5c_18 true false false false false false) =
    (false, true, true) := by decide

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文
第二十六条　相关单位及其工作人员，违反本条例规定，有下列行为之一的，依法追究主要负责人、直接负责的主管人员和其他直接责任人员的法律责任：
（一）未按规定程序编制和修改市城市规划区山体水体保护规划的；
（二）在山体水体保护范围内擅自批准建设项目的；
（三）其他未依法履行职责，造成受保护山体水体损害的。
任一情形 · 「相关单位及其工作人员，违反本条例规定，有下列行为之一的，依法追究主要负责人、直接负责的主管人员和其他直接责任人员的法律责任：」
-/
def check_0aa0c0866e5c_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_0aa0c0866e5c_26 (x1 x2 x3 : Bool) :
    check_0aa0c0866e5c_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_0aa0c0866e5c_26, and_assoc]
example : (check_0aa0c0866e5c_26 false false false, check_0aa0c0866e5c_26 false false true, check_0aa0c0866e5c_26 true false false) =
    (false, true, true) := by decide

/- 《益阳市家政服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87e2a9957362
原文
第五条　本市对家政服务机构、家政服务人员实行评价制度。
商务主管部门应当对家政服务机构的服务质量和公共信用开展评价认证。家政服务质量和公共信用评价认证的具体办法，由市商务主管部门会同发展和改革、市场监督管理等部门制定。
家政服务机构应当建立家政服务人员服务经历、服务评价等跟踪评价档案。约定的家政服务履行完毕或者终止后，家政服务消费者可以在家政服务管理平台上进行服务质量评价。
家政服务机构违反本条第三款规定，未按照要求建立家政服务人员跟踪评价档案的，由市场监督管理部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_4e949b3e656c_5 := inBand 100000 500000
theorem rule_4e949b3e656c_5 (fen : Nat) :
    check_4e949b3e656c_5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4e949b3e656c_5 99999, check_4e949b3e656c_5 100000, check_4e949b3e656c_5 500000, check_4e949b3e656c_5 500001) =
    (false, true, true, false) := by decide

/- 《益阳市家政服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87e2a9957362
原文
第七条　家政服务机构应当依法核验家政服务人员、家政服务消费者的身份证明，充分了解其健康状况、家政服务需求、家政服务技能等重要信息，并如实告知家政服务相关方。
家政服务机构应当在其经营场所、网站等显著位置，公示相关证照、服务项目、收费标准和投诉监督电话等信息，并按照有关规定及时将家政服务机构、家政服务人员的相关信息真实、准确录入家政服务管理平台。鼓励家政服务机构建立业务管理系统，并与家政服务管理平台对接。
家政服务机构不得有下列行为：
（一）发布虚假广告或者隐瞒真实信息误导家政服务消费者；
（二）利用家政服务之便强行向家政服务消费者推销商品和服务；
（三）扣押、拖欠家政服务人员工资或者违规收取费用，以及其他损害家政服务人员合法权益的行为；
（四）扣押家政服务人员身份证明、技能证明、健康证明等证件材料；
（五）泄露或者向他人非法提供家政服务消费者、家政服务对象、家政服务人员的隐私和个人信息；
（六）指派或者介绍未持有有效身份证明的家政服务人员从事家政服务；
（七）为未持有有效身份证明的家政服务消费者指派或者介绍家政服务人员；
（八）指派或者介绍未按照规定参加体检或者体检不合格的家政服务人员从事家政服务；
（九）违反法律、法规的其他行为。
家政服务机构违反本条第二款规定，未公示服务项目、收费标准、投诉监督电话或者未按照规定将相关信息录入家政服务管理平台的，由市场监督管理部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_4e949b3e656c_7 := inBand 100000 500000
theorem rule_4e949b3e656c_7 (fen : Nat) :
    check_4e949b3e656c_7 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_4e949b3e656c_7 99999, check_4e949b3e656c_7 100000, check_4e949b3e656c_7 500000, check_4e949b3e656c_7 500001) =
    (false, true, true, false) := by decide

/- 《益阳市家政服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87e2a9957362
原文
第八条　家政服务人员应当诚实守信、勤勉尽责，如实向家政服务机构、家政服务消费者提供本人身份证明、健康状况以及家政服务技能等重要信息，按照家政服务合同的约定提供服务。
家政服务人员不得有下列行为：
（一）谩骂、恐吓、侮辱、诽谤、虐待、殴打家政服务对象；
（二）盗窃、侵占、骗取、擅自处置或者故意损毁家政服务消费者、家政服务对象的财物，索取或者变相索取额外财物；
（三）泄露或者向他人非法提供家政服务消费者、家政服务对象的隐私和个人信息；
（四）隐瞒与其所提供家政服务有重大影响的背景情况和健康状况；
（五）违反法律、法规或者违背公序良俗、职业道德的其他行为。
禁止行为 · 「家政服务人员不得有下列行为：」
-/
def check_4e949b3e656c_8 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4e949b3e656c_8 (x1 x2 x3 x4 x5 : Bool) :
    check_4e949b3e656c_8 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4e949b3e656c_8, and_assoc]
example : (check_4e949b3e656c_8 false false false false false, check_4e949b3e656c_8 false false false false true, check_4e949b3e656c_8 true false false false false) =
    (false, true, true) := by decide

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文
第三十六条　有下列情形之一的，由生态环境主管部门按照下列规定给予处罚：
（一）违反本条例第二十一条第二款、第三款、第二十四条之规定，未落实扬尘污染防治要求的，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治；
（二）违反本条例第二十二条之规定，未落实扬尘污染防治要求的，责令改正，处二千元以上二万元以下罚款；拒不改正的，责令停工整治；
（三）违反本条例第二十三条之规定，未落实扬尘污染防治要求的，责令改正，处二万元以上二十万元以下罚款;拒不改正的，责令停产整治；
（四）违反本条例第二十八条第二款之规定，被列为重点污染源的单位，未按照规定安装扬尘在线监测和视频监控设备或者未与生态环境主管部门联网，并保证监测监控设备正常运行的，责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
任一情形 · 「有下列情形之一的，由生态环境主管部门按照下列规定给予处罚：」
-/
def check_729396205fcc_36 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_729396205fcc_36 (x1 x2 x3 x4 : Bool) :
    check_729396205fcc_36 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_729396205fcc_36, and_assoc]
example : (check_729396205fcc_36 false false false false, check_729396205fcc_36 false false false true, check_729396205fcc_36 true false false false) =
    (false, true, true) := by decide

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文
第三十八条　有下列情形之一的，由相关主管部门根据职责分工按照下列规定给予处罚：
（一）违反本条例第十二条之规定，未履行扬尘污染防治监理职责的，责令改正，处三千元以上一万元以下罚款；
（二）违反本条例第十四条、第十八条、第十九条、第二十五条第三款之规定，未落实扬尘污染防治要求的，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治；
（三）违反本条例第二十五条第一款之规定，未落实扬尘污染防治要求的，责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶；
（四）违反本条例第二十七条第二款之规定，建设单位未落实裸露地面扬尘污染防治要求的，责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治；
（五）违反本条例第三十条第一款之规定，拒不执行重污染天气应急措施的，处一万元以上十万元以下罚款。
任一情形 · 「有下列情形之一的，由相关主管部门根据职责分工按照下列规定给予处罚：」
-/
def check_729396205fcc_38 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_729396205fcc_38 (x1 x2 x3 x4 x5 : Bool) :
    check_729396205fcc_38 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_729396205fcc_38, and_assoc]
example : (check_729396205fcc_38 false false false false false, check_729396205fcc_38 false false false false true, check_729396205fcc_38 true false false false false) =
    (false, true, true) := by decide

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文
第四十三条　本条例自2020年11月1日起施行。
施行日 · 「本条例自2020年11月1日起施行。」
-/
def check_729396205fcc_43 := reached 20201101
theorem rule_729396205fcc_43 (d : Nat) (h : check_729396205fcc_43 d) (later : Nat) (le : d ≤ later) :
    check_729396205fcc_43 later := reached_later h le
example : ¬ check_729396205fcc_43 20201031 ∧ check_729396205fcc_43 20201101 := by
  unfold check_729396205fcc_43 reached
  decide

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文
第十一条　禁止下列影响公共秩序的不文明行为：
（一）占用、堵塞、封闭疏散通道、消防通道；
（二）在遇有突发事件时，不配合应急处置措施；
（三）在城市建成区内携带犬只出户不用犬绳牵引和不及时清理犬只粪便；
（四）在共用楼道等共用区域堆放杂物，或者在共用楼道内为电动车充电；
（五）在禁止区域搭设灵棚，进行丧事活动；
（六）从建筑物、构筑物内向外抛掷物品；
（七）在车站、码头及其周围区域强行揽客住宿、乘车；
（八）拨打骚扰电话，发送骚扰信息。
禁止行为 · 「禁止下列影响公共秩序的不文明行为：」
-/
def check_9c19719dea49_11 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_9c19719dea49_11 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_9c19719dea49_11 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_9c19719dea49_11, and_assoc]
example : (check_9c19719dea49_11 false false false false false false false false, check_9c19719dea49_11 false false false false false false false true, check_9c19719dea49_11 true false false false false false false false) =
    (false, true, true) := by decide

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文
第十二条　禁止下列影响交通安全的不文明行为：
（一）驾驶机动车乱停靠、乱插队、乱鸣笛，不规范使用灯光，行经斑马线不礼让行人；
（二）驾驶非机动车不按照交通信号通行，不在非机动车道行驶，或者不靠车行道右侧行驶；
（三）行人闯红灯，乱穿马路，翻越交通护栏或者横穿马路时看手机、嬉戏等影响车辆通行；
（四）在车道内兜售物品，散发小卡片、小广告；
（五）从车辆中向外抛掷物品；
（六）擅自占用城市道路从事经营活动。
禁止行为 · 「禁止下列影响交通安全的不文明行为：」
-/
def check_9c19719dea49_12 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9c19719dea49_12 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9c19719dea49_12 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9c19719dea49_12, and_assoc]
example : (check_9c19719dea49_12 false false false false false false, check_9c19719dea49_12 false false false false false true, check_9c19719dea49_12 true false false false false false) =
    (false, true, true) := by decide

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文
第二十七条　违反本条例第十一条第三项之规定，在城市建成区内携带犬只出户不用犬绳牵引的，由公安机关处以警告；警告后拒不改正的，处二百元以上五百元以下罚款。在城市建成区内携带犬只出户不及时清理犬只粪便的，由城市管理和综合执法主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_9c19719dea49_27 := inBand 20000 50000
theorem rule_9c19719dea49_27 (fen : Nat) :
    check_9c19719dea49_27 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_9c19719dea49_27 19999, check_9c19719dea49_27 20000, check_9c19719dea49_27 50000, check_9c19719dea49_27 50001) =
    (false, true, true, false) := by decide

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文
第二十九条　违反本条例第十一条第六项之规定，从建筑物、构筑物内向外抛掷物品的，由城市管理和综合执法主管部门或者市、县（市、区）人民政府确定的行政执法主管部门处五十元以上二百元以下罚款；情节严重的，处二百元以上一千元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_9c19719dea49_29 := inBand 5000 20000
theorem rule_9c19719dea49_29 (fen : Nat) :
    check_9c19719dea49_29 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_9c19719dea49_29 4999, check_9c19719dea49_29 5000, check_9c19719dea49_29 20000, check_9c19719dea49_29 20001) =
    (false, true, true, false) := by decide

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文
第三十条　违反本条例第十一条第七项之规定，在车站、码头及其周围区域强行揽客住宿、乘车的，由公安、交通运输等相关主管部门根据职责分工责令改正；拒不改正的，处五十元以上二百元以下罚款；情节严重的，处二百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_9c19719dea49_30 := inBand 5000 20000
theorem rule_9c19719dea49_30 (fen : Nat) :
    check_9c19719dea49_30 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_9c19719dea49_30 4999, check_9c19719dea49_30 5000, check_9c19719dea49_30 20000, check_9c19719dea49_30 20001) =
    (false, true, true, false) := by decide

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文
第三十六条　本条例自2021 年 5 月 1 日起施行。
施行日 · 「本条例自2021年5月1日起施行。」
-/
def check_9c19719dea49_36 := reached 20210501
theorem rule_9c19719dea49_36 (d : Nat) (h : check_9c19719dea49_36 d) (later : Nat) (le : d ≤ later) :
    check_9c19719dea49_36 later := reached_later h le
example : ¬ check_9c19719dea49_36 20210430 ∧ check_9c19719dea49_36 20210501 := by
  unfold check_9c19719dea49_36 reached
  decide

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文
第六条　公安机关交通管理部门和城市管理部门按照职责分工，在不影响行人、车辆通行和其他市政设施正常使用的情况下，可以根据道路通行情况和停车需求，在城市道路范围内组织施划道路临时停车泊位。其他任何单位和个人不得擅自施划、撤除道路临时停车泊位或者在道路临时停车泊位设置地桩、地锁等固定障碍物或者放置锥筒、桌椅等可移动障碍物阻碍机动车停放。
公安机关交通管理部门和城市管理部门在组织施划道路临时停车泊位之前，应当会同自然资源和规划、住房和城乡建设、交通运输等部门编制施划方案；编制施划方案应当向社会公告，并听取周边单位和居民的意见。
公安机关交通管理部门和城市管理部门应当定期组织对道路临时停车泊位进行评估，并根据评估结果进行调整。在新建、改建、扩建的停车设施能够基本满足停车需求的情况下，应当逐步减少或者取消周边道路临时停车泊位。
违反第一款规定，擅自施划、撤除道路临时停车泊位或者在道路临时停车泊位设置地桩、地锁等固定障碍物或者放置锥筒、桌椅等可移动障碍物阻碍机动车停放的，由公安机关交通管理部门和城市管理部门按照职责分工责令限期改正；逾期不改正的，处每车位五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_107252bc72e6_6 := inBand 50000 100000
theorem rule_107252bc72e6_6 (fen : Nat) :
    check_107252bc72e6_6 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_107252bc72e6_6 49999, check_107252bc72e6_6 50000, check_107252bc72e6_6 100000, check_107252bc72e6_6 100001) =
    (false, true, true, false) := by decide

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文
第十一条　经营性停车设施经营者或者管理者应当在停车设施开放二十日前，向城市管理部门备案，并提供营业执照、场地权属证明、泊位数量、设备清单、收费时段和标准以及法律、法规规定的其他资料；使用市政公共资源开办经营性停车设施的，还应当提供市政公共资源有偿使用收入缴费证明。
本条例实施前投入使用的经营性停车设施，经营者或者管理者应当在本条例施行之日起六十日内，参照前款规定进行备案。
备案事项发生变化的，经营者或者管理者应当在发生变化之日起十日内到原备案机关变更备案；终止经营的，应当提前十日告知备案机关，并及时向社会公布。
任何单位和个人不得无证经营停车设施。
日数余量 · 「六十日内」
-/
def check_107252bc72e6_11 := remaining .day 60
theorem rule_107252bc72e6_11 (used : Nat) :
    (∃ r : Int, check_107252bc72e6_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_107252bc72e6_11 .day 59, check_107252bc72e6_11 .day 60, check_107252bc72e6_11 .day 61, check_107252bc72e6_11 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文
第十七条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_107252bc72e6_17 := reached 20250301
theorem rule_107252bc72e6_17 (d : Nat) (h : check_107252bc72e6_17 d) (later : Nat) (le : d ≤ later) :
    check_107252bc72e6_17 later := reached_later h le
example : ¬ check_107252bc72e6_17 20250228 ∧ check_107252bc72e6_17 20250301 := by
  unfold check_107252bc72e6_17 reached
  decide

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文
第二十六条　违反本条例第十六条规定，单位和个人不按照规定投放生活垃圾的，由城市管理和综合执法主管部门或者乡镇人民政府、街道办事处责令改正；拒不改正的，通报批评，对单位并处五万元以上二十万元以下罚款，对个人并处五十元以上二百元以下罚款。
依照前款规定应当受到罚款处罚的个人，自愿参加并完成城市管理和综合执法主管部门或者乡镇人民政府、街道办事处安排的生活垃圾分类社会服务活动的，可以依法从轻、减轻或者不予罚款处罚。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def check_6b431ce82e03_26 := inBand 5000000 20000000
theorem rule_6b431ce82e03_26 (fen : Nat) :
    check_6b431ce82e03_26 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (check_6b431ce82e03_26 4999999, check_6b431ce82e03_26 5000000, check_6b431ce82e03_26 20000000, check_6b431ce82e03_26 20000001) =
    (false, true, true, false) := by decide

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文
第二十七条　违反本条例第十八条第一款第三项规定，分类投放管理责任人未按照相关要求设置生活垃圾分类投放收集点和收集容器的，由城市管理和综合执法主管部门或者乡镇人民政府、街道办事处责令改正；拒不改正的，处二千元以上一万元以下罚款。分类投放管理责任人未保持生活垃圾收集设施、收集容器清洁完好及周边环境整洁的，由城市管理和综合执法主管部门或者乡镇人民政府、街道办事处责令改正；拒不改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_6b431ce82e03_27 := inBand 200000 1000000
theorem rule_6b431ce82e03_27 (fen : Nat) :
    check_6b431ce82e03_27 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_6b431ce82e03_27 199999, check_6b431ce82e03_27 200000, check_6b431ce82e03_27 1000000, check_6b431ce82e03_27 1000001) =
    (false, true, true, false) := by decide

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文
第三十条　本条例自2023年3月1日起施行。
施行日 · 「本条例自2023年3月1日起施行。」
-/
def check_6b431ce82e03_30 := reached 20230301
theorem rule_6b431ce82e03_30 (d : Nat) (h : check_6b431ce82e03_30 d) (later : Nat) (le : d ≤ later) :
    check_6b431ce82e03_30 later := reached_later h le
example : ¬ check_6b431ce82e03_30 20230228 ∧ check_6b431ce82e03_30 20230301 := by
  unfold check_6b431ce82e03_30 reached
  decide

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文
第三十四条　违反本条例第十三条规定，畜禽养殖专业户、水产养殖者在禁养区内从事畜禽、水产养殖活动的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处五千元以上五万元以下的罚款，并报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_dde632f7bb66_34 := inBand 500000 5000000
theorem rule_dde632f7bb66_34 (fen : Nat) :
    check_dde632f7bb66_34 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_dde632f7bb66_34 499999, check_dde632f7bb66_34 500000, check_dde632f7bb66_34 5000000, check_dde632f7bb66_34 5000001) =
    (false, true, true, false) := by decide

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文
第三十五条　违反本条例第十四条第一款规定，水产养殖者在水产养殖限养区内投肥投饵从事养殖活动的，由生态环境主管部门责令停止违法行为；拒不停止违法行为的，处三千元以上三万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_dde632f7bb66_35 := inBand 300000 3000000
theorem rule_dde632f7bb66_35 (fen : Nat) :
    check_dde632f7bb66_35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_dde632f7bb66_35 299999, check_dde632f7bb66_35 300000, check_dde632f7bb66_35 3000000, check_dde632f7bb66_35 3000001) =
    (false, true, true, false) := by decide

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文
第三十六条　违反本条例第十五条第二款规定，畜禽养殖专业户未建设相应的污染防治配套设施或者配套设施不合格，也未委托第三方对养殖废弃物进行综合利用和无害化处理，即投入生产、使用，或者未正常运行污染防治配套设施的，由生态环境主管部门责令停止生产或者使用；拒不停止违法行为的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_dde632f7bb66_36 := inBand 500000 5000000
theorem rule_dde632f7bb66_36 (fen : Nat) :
    check_dde632f7bb66_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_dde632f7bb66_36 499999, check_dde632f7bb66_36 500000, check_dde632f7bb66_36 5000000, check_dde632f7bb66_36 5000001) =
    (false, true, true, false) := by decide

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文
第三十七条　违反本条例第十六条规定，水产养殖者在集中连片的池塘养殖区从事水产养殖未建设相应养殖尾水处理设施或者未正常运行养殖尾水处理设施的，由生态环境主管部门责令停止生产或者使用；拒不停止违法行为的，处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_dde632f7bb66_37 := inBand 500000 5000000
theorem rule_dde632f7bb66_37 (fen : Nat) :
    check_dde632f7bb66_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_dde632f7bb66_37 499999, check_dde632f7bb66_37 500000, check_dde632f7bb66_37 5000000, check_dde632f7bb66_37 5000001) =
    (false, true, true, false) := by decide

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文
第四十五条　本条例自2020年7月1日起施行。
施行日 · 「本条例自2020年7月1日起施行。」
-/
def check_dde632f7bb66_45 := reached 20200701
theorem rule_dde632f7bb66_45 (d : Nat) (h : check_dde632f7bb66_45 d) (later : Nat) (le : d ≤ later) :
    check_dde632f7bb66_45 later := reached_later h le
example : ¬ check_dde632f7bb66_45 20200630 ∧ check_dde632f7bb66_45 20200701 := by
  unfold check_dde632f7bb66_45 reached
  decide

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文
第五十一条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_3903067399c5_51 := reached 20220301
theorem rule_3903067399c5_51 (d : Nat) (h : check_3903067399c5_51 d) (later : Nat) (le : d ≤ later) :
    check_3903067399c5_51 later := reached_later h le
example : ¬ check_3903067399c5_51 20220228 ∧ check_3903067399c5_51 20220301 := by
  unfold check_3903067399c5_51 reached
  decide

/- 《益阳市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932864e67b46bc
原文
第十二条　本规定自2025年3月1日起施行。
施行日 · 「本规定自2025年3月1日起施行。」
-/
def check_adc1c9c70277_12 := reached 20250301
theorem rule_adc1c9c70277_12 (d : Nat) (h : check_adc1c9c70277_12 d) (later : Nat) (le : d ≤ later) :
    check_adc1c9c70277_12 later := reached_later h le
example : ¬ check_adc1c9c70277_12 20250228 ∧ check_adc1c9c70277_12 20250301 := by
  unfold check_adc1c9c70277_12 reached
  decide

end LocalLaw.Supplement
