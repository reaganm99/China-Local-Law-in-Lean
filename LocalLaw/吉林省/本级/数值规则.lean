import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文
第二十条　违反本条例规定，对在保护区内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动的单位和个人，除可以依照有关法律、行政法规规定给予处罚的以外，由保护区管理局没收其违法所得、责令停止违法行为，限期恢复原状或者采取其他补救措施；对保护区造成破坏的，可处三百元以上一万元以下罚款。
罚款区间 · 「三百元以上一万元以下罚款」
-/
def fine_2c90e5ba681ce0d4016850625e340c86 := inBand 30000 1000000
theorem rule_2c90e5ba681ce0d4016850625e340c86 (fen : Nat) :
    fine_2c90e5ba681ce0d4016850625e340c86 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 970000 :=
  offset_iff 30000 1000000 fen (by decide)
example : (fine_2c90e5ba681ce0d4016850625e340c86 29999, fine_2c90e5ba681ce0d4016850625e340c86 30000, fine_2c90e5ba681ce0d4016850625e340c86 1000000, fine_2c90e5ba681ce0d4016850625e340c86 1000001) =
    (false, true, true, false) := by decide

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文
第二十一条　违反本条例规定，有下列情形之一的，由保护局给予行政处罚，构成犯罪的，由司法机关依法追究刑事责任：
（一）违反本条例第十五条第一项规定，猎捕国家重点保护野生动物的，没收猎物、猎具和违法所得，并处猎获物价值二倍以上十倍以下罚款；没有猎获物的，并处一万元以上五万元以下罚款。猎捕非国家重点保护野生动物的，没收猎物、猎具和违法所得，并处猎获物价值一倍以上五倍以下罚款；没有猎获物的，并处二千元以上一万元以下罚款。
（二）违反本条例第十五条第二项规定，非法开垦、开矿、采石、挖沙的，依据有关法律、行政法规处罚。
（三）违反本条例第十五条第三项规定,非法取土、采挖泥炭的，责令停止违法行为，限期恢复原状或者采取其他补救措施，并处以取土每立方米七十元至二百元的罚款、采挖泥炭每立方米五百元至一千元的罚款；并可以查封或者扣押取土、采挖泥炭设备，有非法所得的,同时没收其非法所得。
（四）违反本条例第十五条第四项规定，非法放牧、烧荒的，处以二百元以上二千元以下罚款；对砍伐林木、采药、采挖植物的，没收树木、植物和非法所得，并处以实物价值三倍以上五倍以下罚款。
（五）违反本条例第十五条第五项规定，私建、滥建建筑物或者构筑物的，责令限期拆除，恢复原状，并按照破坏面积处以每平方米一百元的罚款。
（六）违反本条例第十五条第六项规定，破坏界线标志和各种设施的，责令其赔偿损失，视其情节，处以一百元以上五千元以下罚款。
（七）违反本条例规定，在保护区进行狩猎、捕捞、毒害、伤害野生动物、捡拾和收售鸟卵、破坏动物巢穴等活动的单位和个人，除可以依照有关法律、行政法规规定给予处罚的以外，由县级以上人民政府有关林业和草原主管部门或者保护局没收违法所得，责令停止违法行为，限期恢复原状或者采取其他补救措施；对保护区造成破坏的，可以处三百元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_2c90e5bb681ce12801685012e3ba0cba := inBand 1000000 5000000
theorem rule_2c90e5bb681ce12801685012e3ba0cba (fen : Nat) :
    fine_2c90e5bb681ce12801685012e3ba0cba fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5bb681ce12801685012e3ba0cba 999999, fine_2c90e5bb681ce12801685012e3ba0cba 1000000, fine_2c90e5bb681ce12801685012e3ba0cba 5000000, fine_2c90e5bb681ce12801685012e3ba0cba 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a64f6370
原文
第三十一条　县级以上人民政府专利行政主管部门发现或者受理举报、投诉发现涉嫌假冒专利行为的，应当自发现之日起五个工作日内或者受理举报、投诉之日起十个工作日内立案，并指定两名或者两名以上执法人员进行调查。
期限余量 · 「自发现之日起五个工作日内」
-/
def left_4028abcc6127779301612821a64f6370 := remaining .workday 5
theorem rule_4028abcc6127779301612821a64f6370 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612821a64f6370 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc6127779301612821a64f6370 .workday 4, left_4028abcc6127779301612821a64f6370 .workday 5, left_4028abcc6127779301612821a64f6370 .workday 6, left_4028abcc6127779301612821a64f6370 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文
第十四条　乡镇人民政府和街道办事处应当严格执行行政执法公示制度，依法将行政执法信息主动向社会公示；严格落实告知制度，保障群众知情权、参与权、监督权、陈述权、申辩权、听证权、申请回避权、获得救济权等合法权益。
具有一定社会影响的行政处罚决定信息应当在决定作出之日起七个工作日内依法公开。
期限余量 · 「七个工作日内」
-/
def left_ff8081819e48b44c019e81feafe11a0a := remaining .workday 7
theorem rule_ff8081819e48b44c019e81feafe11a0a (used : Nat) :
    (∃ r : Int, left_ff8081819e48b44c019e81feafe11a0a .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819e48b44c019e81feafe11a0a .workday 6, left_ff8081819e48b44c019e81feafe11a0a .workday 7, left_ff8081819e48b44c019e81feafe11a0a .workday 8, left_ff8081819e48b44c019e81feafe11a0a .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文
第二十五条　经营性人力资源服务机构开展人力资源供求信息收集发布、就业和创业指导、人力资源管理咨询、人力资源测评、人力资源培训，承接人力资源服务外包等人力资源服务业务的，应当自开展业务之日起十五日内向注册地人力资源社会保障部门备案。
期限余量 · 「自开展业务之日起十五日内」
-/
def left_ff808181927f0e7b0192ade5628c623a := remaining .day 15
theorem rule_ff808181927f0e7b0192ade5628c623a (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0192ade5628c623a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b0192ade5628c623a .day 14, left_ff808181927f0e7b0192ade5628c623a .day 15, left_ff808181927f0e7b0192ade5628c623a .day 16, left_ff808181927f0e7b0192ade5628c623a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文
第五十四条　违反本条例第三十一条规定，销售的人参及其产品标注理化指标、卫生指标等产品质量特性状况，没有或者伪造人参检验检测机构出具的检验检测证明的，由县级以上人民政府市场监督管理部门责令改正；拒不改正的，处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_ff8081819b697249019b6e0378b01fe5 := inBand 100000 200000
theorem rule_ff8081819b697249019b6e0378b01fe5 (fen : Nat) :
    fine_ff8081819b697249019b6e0378b01fe5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff8081819b697249019b6e0378b01fe5 99999, fine_ff8081819b697249019b6e0378b01fe5 100000, fine_ff8081819b697249019b6e0378b01fe5 200000, fine_ff8081819b697249019b6e0378b01fe5 200001) =
    (false, true, true, false) := by decide

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文
第十七条　省人大常委会应当在自治条例、单行条例公布后的三十日内报全国人大常委会和国务院备案。
期限余量 · 「三十日内」
-/
def left_ff808181971b897301975dd01e807091 := remaining .day 30
theorem rule_ff808181971b897301975dd01e807091 (used : Nat) :
    (∃ r : Int, left_ff808181971b897301975dd01e807091 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181971b897301975dd01e807091 .day 29, left_ff808181971b897301975dd01e807091 .day 30, left_ff808181971b897301975dd01e807091 .day 31, left_ff808181971b897301975dd01e807091 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文
第三十条　企业应当自工资集体合同正式文本签字之日起十日内，将工资集体合同正式文本及相关材料报送同级人力资源和社会保障行政部门审查。人力资源和社会保障行政部门应对报送的工资集体合同进行登记。
期限余量 · 「自工资集体合同正式文本签字之日起十日内」
-/
def left_2c90e5b9617a3e490161c148ac9e0569 := remaining .day 10
theorem rule_2c90e5b9617a3e490161c148ac9e0569 (used : Nat) :
    (∃ r : Int, left_2c90e5b9617a3e490161c148ac9e0569 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5b9617a3e490161c148ac9e0569 .day 9, left_2c90e5b9617a3e490161c148ac9e0569 .day 10, left_2c90e5b9617a3e490161c148ac9e0569 .day 11, left_2c90e5b9617a3e490161c148ac9e0569 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文
第四十七条　县级以上人民政府及其有关部门应当将制定涉及经营主体的规划、产业、融资、奖励、补贴、创业、创新、人才、市场等政策，自发布之日起三日内在政务服务平台公开，建立政策辅导机制，通过宣传、解读、精准推送和接受咨询等多种形式，提高经营主体对政策的知晓度。
县级以上人民政府及其有关部门应当建立完善优惠政策免于申报的工作机制，通过信息共享、大数据分析等方式，对符合条件的经营主体实行优惠政策免予申报、直接享受；确需经营主体提出申请的，应当简化申报手续，推行全程网上办理，实现一次申报、快速兑现。
县级以上人民政府应当建立健全优惠政策跟踪落实制度，定期梳理和研究市场主体诉求，采取组织协调、催办督办、情况反馈等措施推进政策落实，保障优惠政策“刚性兑现”。
期限余量 · 「自发布之日起三日内」
-/
def left_ff8081819b697249019b6e09d7952097 := remaining .day 3
theorem rule_ff8081819b697249019b6e09d7952097 (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b6e09d7952097 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819b697249019b6e09d7952097 .day 2, left_ff8081819b697249019b6e09d7952097 .day 3, left_ff8081819b697249019b6e09d7952097 .day 4, left_ff8081819b697249019b6e09d7952097 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文
第五十条　中小企业对侵害其合法权益的行为有权拒绝、向有关国家机关举报、控告。
县级以上人民政府中小企业促进工作综合管理部门应当建立企业联系沟通机制，听取中小企业、行业协会、商会对相关管理工作的意见和建议，并及时向相关部门反馈，督促改进。
各级人民政府有关部门和有关行业协会、商会应当公布联系方式，依法受理中小企业的投诉、举报，并在收到投诉、举报之日起二十个工作日内予以调查处理，并进行书面答复。
期限余量 · 「二十个工作日内」
-/
def left_4028abcc612777930161282968796c3f := remaining .workday 20
theorem rule_4028abcc612777930161282968796c3f (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282968796c3f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc612777930161282968796c3f .workday 19, left_4028abcc612777930161282968796c3f .workday 20, left_4028abcc612777930161282968796c3f .workday 21, left_4028abcc612777930161282968796c3f .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文
第五条　市（州）以上人民政府科技行政部门自收到申请材料之日起，应当在十五个工作日内办理完结。对于符合条件的，予以确认；对于不符合条件的，不予确认，并将办理结果和理由书面通知申请企业。
期限余量 · 「十五个工作日内」
-/
def left_4028abcc61277793016127f2ed4632d2 := remaining .workday 15
theorem rule_4028abcc61277793016127f2ed4632d2 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f2ed4632d2 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016127f2ed4632d2 .workday 14, left_4028abcc61277793016127f2ed4632d2 .workday 15, left_4028abcc61277793016127f2ed4632d2 .workday 16, left_4028abcc61277793016127f2ed4632d2 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文
第五十四条　以唆使窃取、利诱胁迫等手段侵占他人的科技成果，侵犯他人合法权益的，可以处二万元以上十万元以下罚款，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80818187c29b5001881f2e2a6f5df9 := inBand 2000000 10000000
theorem rule_ff80818187c29b5001881f2e2a6f5df9 (fen : Nat) :
    fine_ff80818187c29b5001881f2e2a6f5df9 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80818187c29b5001881f2e2a6f5df9 1999999, fine_ff80818187c29b5001881f2e2a6f5df9 2000000, fine_ff80818187c29b5001881f2e2a6f5df9 10000000, fine_ff80818187c29b5001881f2e2a6f5df9 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabb81cf40f2
原文
第十三条　保健用品批准证书的批准事项需要变更的，批准证书持有人应当提出变更申请。省人民政府卫生主管部门应当自收到申请之日起二十日内作出决定。变更批准文件的有效期与原批准证书相同。
经省人民政府卫生主管部门同意增加保健功能项目的，还应当对样品进行检验。检验所需时间不计算在审查期限之内。保健用品的原料配方、生产工艺、使用方法以及其他可能影响产品安全或者保健功能的内容不得变更。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff80818198a7eafa0198eabb81cf40f2 := remaining .day 20
theorem rule_ff80818198a7eafa0198eabb81cf40f2 (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198eabb81cf40f2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff80818198a7eafa0198eabb81cf40f2 .day 19, left_ff80818198a7eafa0198eabb81cf40f2 .day 20, left_ff80818198a7eafa0198eabb81cf40f2 .day 21, left_ff80818198a7eafa0198eabb81cf40f2 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文
第二十五条　全民健身设施管理单位应当自全民健身设施工程竣工验收合格之日起三十日内，将该设施的名称、地址、服务项目等内容报当地县级以上人民政府体育主管部门备案。
已建成全民健身设施的管理单位应当自本条例施行之日起三十日内办理备案手续。
期限余量 · 「自全民健身设施工程竣工验收合格之日起三十日内」
-/
def left_2c90e5ba681ce0d40168500d3a7a0bf6 := remaining .day 30
theorem rule_2c90e5ba681ce0d40168500d3a7a0bf6 (used : Nat) :
    (∃ r : Int, left_2c90e5ba681ce0d40168500d3a7a0bf6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5ba681ce0d40168500d3a7a0bf6 .day 29, left_2c90e5ba681ce0d40168500d3a7a0bf6 .day 30, left_2c90e5ba681ce0d40168500d3a7a0bf6 .day 31, left_2c90e5ba681ce0d40168500d3a7a0bf6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文
第三十一条　公证机构经审查，认为申请提供的证明材料真实、合法、充分，申请公证的事项真实、合法的，应当自受理之日起十五个工作日内出具公证书。但是，因不可抗力、补充证明材料或者需要核实有关情况的，所需时间不计算在时限之内，公证机构应当告知当事人。
期限余量 · 「自受理之日起十五个工作日内」
-/
def left_2c90e5b9617a3e490161c14d116d0584 := remaining .workday 15
theorem rule_2c90e5b9617a3e490161c14d116d0584 (used : Nat) :
    (∃ r : Int, left_2c90e5b9617a3e490161c14d116d0584 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_2c90e5b9617a3e490161c14d116d0584 .workday 14, left_2c90e5b9617a3e490161c14d116d0584 .workday 15, left_2c90e5b9617a3e490161c14d116d0584 .workday 16, left_2c90e5b9617a3e490161c14d116d0584 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文
第六十四条　违反本条例第二十八条规定，公路养护作业单位未按照国家规定的技术规范和操作规程进行公路养护作业的，由交通运输主管部门责令改正，处以一万元以上五万元以下罚款；拒不改正的，吊销其资质证书。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818186024e9601860fe00eb742e9 := inBand 1000000 5000000
theorem rule_ff80818186024e9601860fe00eb742e9 (fen : Nat) :
    fine_ff80818186024e9601860fe00eb742e9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818186024e9601860fe00eb742e9 999999, fine_ff80818186024e9601860fe00eb742e9 1000000, fine_ff80818186024e9601860fe00eb742e9 5000000, fine_ff80818186024e9601860fe00eb742e9 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文
第三十九条　施工单位应当自施工起重机械和整体提升脚手架、模板等自升式架设设施验收合格之日起30日内，向特种设备监督管理部门登记，登记标志应当置于或者附着于该设备的显著位置。
期限余量 · 「自施工起重机械和整体提升脚手架、模板等自升式架设设施验收合格之日起30日内」
-/
def left_ff80818185e7f9390186018f7abe3eaa := remaining .day 30
theorem rule_ff80818185e7f9390186018f7abe3eaa (used : Nat) :
    (∃ r : Int, left_ff80818185e7f9390186018f7abe3eaa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818185e7f9390186018f7abe3eaa .day 29, left_ff80818185e7f9390186018f7abe3eaa .day 30, left_ff80818185e7f9390186018f7abe3eaa .day 31, left_ff80818185e7f9390186018f7abe3eaa .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文
第二十二条　有下列行为之一的，由县级人民政府责令限期改正；逾期不改的，由县级人民政府强制其履行兵役义务，并处以500元以上1000元以下罚款：
（一）拒绝、逃避兵役登记和体格检查的；
（二）预备役人员拒绝、逃避参加军事训练和执行军事勤务的。
罚款区间 · 「500元以上1000元以下罚款」
-/
def fine_4028abcc61277793016127e8905427d1 := inBand 50000 100000
theorem rule_4028abcc61277793016127e8905427d1 (fen : Nat) :
    fine_4028abcc61277793016127e8905427d1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_4028abcc61277793016127e8905427d1 49999, fine_4028abcc61277793016127e8905427d1 50000, fine_4028abcc61277793016127e8905427d1 100000, fine_4028abcc61277793016127e8905427d1 100001) =
    (false, true, true, false) := by decide

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文
第二十九条　拖拉机、联合收割机实行登记制度。拖拉机、联合收割机应当取得县级农业机械行政主管部门颁发的牌证后，方可使用。
购置拖拉机、联合收割机的，应当自购置之日起三十日内，到所有人住所地的农业机械安全监理机构办理登记手续，申请领取登记证书、号牌、行驶证。
农业机械安全监理机构应当定期向公安机关交通管理部门提供拖拉机登记、安全技术检验以及拖拉机驾驶证发放的资料、数据。
期限余量 · 「自购置之日起三十日内」
-/
def left_ff8081817ac3a228017ac6b02d040d91 := remaining .day 30
theorem rule_ff8081817ac3a228017ac6b02d040d91 (used : Nat) :
    (∃ r : Int, left_ff8081817ac3a228017ac6b02d040d91 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817ac3a228017ac6b02d040d91 .day 29, left_ff8081817ac3a228017ac6b02d040d91 .day 30, left_ff8081817ac3a228017ac6b02d040d91 .day 31, left_ff8081817ac3a228017ac6b02d040d91 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文
第六十五条　违反本条例第三十八条规定，未按照规定建立、保存种子生产经营档案的，由县级以上人民政府农业农村主管部门责令改正，并处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819cf9f6cf019d899476df1048 := inBand 200000 2000000
theorem rule_ff8081819cf9f6cf019d899476df1048 (fen : Nat) :
    fine_ff8081819cf9f6cf019d899476df1048 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819cf9f6cf019d899476df1048 199999, fine_ff8081819cf9f6cf019d899476df1048 200000, fine_ff8081819cf9f6cf019d899476df1048 2000000, fine_ff8081819cf9f6cf019d899476df1048 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文
第三十八条　供水单位违反本条例第二十二条、第二十六条有关规定，有下列行为之一的，由县级人民政府水行政主管部门责令限期改正；逾期未改正的，可以处五千元以上三万元以下罚款：
（一）未经通知擅自停业、歇业和改变工程用途的；
（二）供水设施发生故障未及时组织抢修的；
（三）发生水质污染和重大突发供水事件未及时上报的；
（四）使用不符合标准的水处理设施设备、输配水管材、饮用水处理材料和化学药剂等。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8081818b287dfc018b5f22cfa20a90 := inBand 500000 3000000
theorem rule_ff8081818b287dfc018b5f22cfa20a90 (fen : Nat) :
    fine_ff8081818b287dfc018b5f22cfa20a90 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081818b287dfc018b5f22cfa20a90 499999, fine_ff8081818b287dfc018b5f22cfa20a90 500000, fine_ff8081818b287dfc018b5f22cfa20a90 3000000, fine_ff8081818b287dfc018b5f22cfa20a90 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文
第十四条　农村公路建设项目正式投入使用前,建设单位应当按照有关法律、法规和国家有关规定及时组织验收。自验收合格之日起十五日内，建设单位应当将验收报告报负责项目监管的交通运输主管部门备案。
其中县道、大桥、特大桥、隧道工程，向设区的市级人民政府交通运输主管部门备案；其他农村公路建设项目向县级人民政府交通运输主管部门备案。
期限余量 · 「自验收合格之日起十五日内」
-/
def left_ff80818185e7f7ab0186019114101b31 := remaining .day 15
theorem rule_ff80818185e7f7ab0186019114101b31 (used : Nat) :
    (∃ r : Int, left_ff80818185e7f7ab0186019114101b31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818185e7f7ab0186019114101b31 .day 14, left_ff80818185e7f7ab0186019114101b31 .day 15, left_ff80818185e7f7ab0186019114101b31 .day 16, left_ff80818185e7f7ab0186019114101b31 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文
第三十七条　当事人对仲裁裁决不服的，可以自收到裁决书之日起30日内向人民法院提起诉讼，逾期不诉讼的，裁决书即发生法律效力。
期限余量 · 「自收到裁决书之日起30日内」
-/
def left_4028abcc61277793016127ea4c0029c5 := remaining .day 30
theorem rule_4028abcc61277793016127ea4c0029c5 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ea4c0029c5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127ea4c0029c5 .day 29, left_4028abcc61277793016127ea4c0029c5 .day 30, left_4028abcc61277793016127ea4c0029c5 .day 31, left_4028abcc61277793016127ea4c0029c5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文
第三十八条　有下列行为之一的，农村审计机构应当责令其限期改正，对直接负责的主管人员和其他直接责任人员，可以处两千元以上两万元以下罚款：
（一）未依法设置或者私设会计账簿的；
（二）未按照规定填制、取得原始凭证或者填制、取得的原始凭证不符合规定的；
（三）以未经审核的会计凭证为依据登记会计账簿或者登记会计账簿不符合规定的；
（四）随意变更会计处理方法的；
（五）未按照规定保管会计资料，致使会计资料损毁、灭失的；
（六）各种收入、会计凭证未及时入账的；
（七）伪造、变造会计凭证、账簿，使用虚假会计凭证入账，编制虚假财务会计报告的。
故意隐匿、销毁会计凭证、会计账簿、财务会计报告，情节严重的，依法追究刑事责任。
罚款区间 · 「两千元以上两万元以下罚款」
-/
def fine_ff8080816f21a161016f319e1dd215aa := inBand 200000 2000000
theorem rule_ff8080816f21a161016f319e1dd215aa (fen : Nat) :
    fine_ff8080816f21a161016f319e1dd215aa fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8080816f21a161016f319e1dd215aa 199999, fine_ff8080816f21a161016f319e1dd215aa 200000, fine_ff8080816f21a161016f319e1dd215aa 2000000, fine_ff8080816f21a161016f319e1dd215aa 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文
第十三条　扶贫开发对象由农户自愿申请，经村民会议或者村民代表会议评议，村民委员会审查，乡（镇）人民政府审核并在扶贫开发对象所在村公示，由县级人民政府审定。审定结果由县级人民政府在扶贫开发对象所在村公告，报省人民政府农村扶贫开发行政主管部门备案。公示、公告时间不得少于十五个工作日。
对扶贫开发对象识别确定有异议的，可以在公示、公告期内向县级人民政府提出复核申请。县级人民政府应当进行调查核实，并在十个工作日内予以答复。
期限余量 · 「十个工作日内」
-/
def left_4028abcc61277793016127e2ffe121ff := remaining .workday 10
theorem rule_4028abcc61277793016127e2ffe121ff (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e2ffe121ff .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127e2ffe121ff .workday 9, left_4028abcc61277793016127e2ffe121ff .workday 10, left_4028abcc61277793016127e2ffe121ff .workday 11, left_4028abcc61277793016127e2ffe121ff .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文
第二十九条　当事人一方要求变更或者解除承包合同应当以书面形式及时通知对方，对方应当在接到通知之日起二十日内予以书面答复，无正当理由逾期不答复的，视为默认。当事人另有约定的除外。
期限余量 · 「二十日内」
-/
def left_4028abcc61277793016127e2e96e21e4 := remaining .day 20
theorem rule_4028abcc61277793016127e2e96e21e4 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e2e96e21e4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127e2e96e21e4 .day 19, left_4028abcc61277793016127e2e96e21e4 .day 20, left_4028abcc61277793016127e2e96e21e4 .day 21, left_4028abcc61277793016127e2e96e21e4 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文
第十二条　市场监督管理部门应当自农民专业合作社设立、变更或者注销登记之日起20日内，将有关登记信息通过国家企业信用信息公示系统向社会公示。
期限余量 · 「自农民专业合作社设立、变更或者注销登记之日起20日内」
-/
def left_ff8081819b697249019b6de416dc1d3b := remaining .day 20
theorem rule_ff8081819b697249019b6de416dc1d3b (used : Nat) :
    (∃ r : Int, left_ff8081819b697249019b6de416dc1d3b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819b697249019b6de416dc1d3b .day 19, left_ff8081819b697249019b6de416dc1d3b .day 20, left_ff8081819b697249019b6de416dc1d3b .day 21, left_ff8081819b697249019b6de416dc1d3b .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文
第二十一条　劳动保障主管部门对违反劳动保障法律、法规或者规章的行为的调查，应当自立案之日起六十个工作日内完成；情况复杂确实需要延长期限的，经劳动保障主管部门负责人批准，可以延长三十个工作日。
期限余量 · 「自立案之日起六十个工作日内」
-/
def left_ff808181927f0e7b01941f61ffdc6fde := remaining .workday 60
theorem rule_ff808181927f0e7b01941f61ffdc6fde (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01941f61ffdc6fde .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (left_ff808181927f0e7b01941f61ffdc6fde .workday 59, left_ff808181927f0e7b01941f61ffdc6fde .workday 60, left_ff808181927f0e7b01941f61ffdc6fde .workday 61, left_ff808181927f0e7b01941f61ffdc6fde .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文
第三十六条　用人单位应当自集体合同生效之日起十日内，以书面形式向全体职工公布。
期限余量 · 「自集体合同生效之日起十日内」
-/
def left_ff808181927f0e7b01941f6140e26fce := remaining .day 10
theorem rule_ff808181927f0e7b01941f6140e26fce (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01941f6140e26fce .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f0e7b01941f6140e26fce .day 9, left_ff808181927f0e7b01941f6140e26fce .day 10, left_ff808181927f0e7b01941f6140e26fce .day 11, left_ff808181927f0e7b01941f6140e26fce .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文
第四十四条　违反本条例第二十条规定，将省外不可再生利用的危险废物转入本省行政区域内焚烧、填埋处置的，或者将省外危险废物转移至本省行政区域内贮存的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得；情节严重的，报经省人民政府批准，可以责令停业或者关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081817dc68bb1017dc71cb38b018f := inBand 10000000 100000000
theorem rule_ff8081817dc68bb1017dc71cb38b018f (fen : Nat) :
    fine_ff8081817dc68bb1017dc71cb38b018f fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081817dc68bb1017dc71cb38b018f 9999999, fine_ff8081817dc68bb1017dc71cb38b018f 10000000, fine_ff8081817dc68bb1017dc71cb38b018f 100000000, fine_ff8081817dc68bb1017dc71cb38b018f 100000001) =
    (false, true, true, false) := by decide

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文
第二十二条　历史文化名城、名镇、名村保护规划由省人民政府审批。
历史文化街区、历史地段保护规划由市（州）人民政府审批。
保护规划应当自批准之日起三十日内由组织编制机关公布，并报送省人民政府住房城乡建设主管部门和文物主管部门备案。
期限余量 · 「自批准之日起三十日内」
-/
def left_ff8081819ff54a6401a0137129f7156e := remaining .day 30
theorem rule_ff8081819ff54a6401a0137129f7156e (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a0137129f7156e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54a6401a0137129f7156e .day 29, left_ff8081819ff54a6401a0137129f7156e .day 30, left_ff8081819ff54a6401a0137129f7156e .day 31, left_ff8081819ff54a6401a0137129f7156e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文
第二十条　家庭暴力情节较轻，依法不给予治安管理处罚的，公安机关对加害人给予批评教育或者出具告诫书。具有下列情形之一的，公安机关应当自接到报案之日起三日内或者当场出具告诫书：
（一）受害人要求出具告诫书的；
（二）对未成年人、老年人、残疾人、重病患者以及孕期、哺乳期、中止妊娠六个月内的妇女实施家庭暴力的；
（三）有证据证明六个月内实施过家庭暴力的；
公安机关应当保存告诫书以及相关档案信息并依法向有关部门提供。
期限余量 · 「自接到报案之日起三日内」
-/
def left_ff808081736ba742017452590e600d71 := remaining .day 3
theorem rule_ff808081736ba742017452590e600d71 (used : Nat) :
    (∃ r : Int, left_ff808081736ba742017452590e600d71 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808081736ba742017452590e600d71 .day 2, left_ff808081736ba742017452590e600d71 .day 3, left_ff808081736ba742017452590e600d71 .day 4, left_ff808081736ba742017452590e600d71 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省反窃电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d32f9a1265
原文
第十七条　违反本条例规定，教唆、指使、协助、胁迫他人窃电或者向他人传授窃电方法的，由电力行政管理部门责令其停止违法行为，并处以二千元以上五千元以下罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_4028abcc61277793016127d32f9a1265 := inBand 200000 500000
theorem rule_4028abcc61277793016127d32f9a1265 (fen : Nat) :
    fine_4028abcc61277793016127d32f9a1265 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_4028abcc61277793016127d32f9a1265 199999, fine_4028abcc61277793016127d32f9a1265 200000, fine_4028abcc61277793016127d32f9a1265 500000, fine_4028abcc61277793016127d32f9a1265 500001) =
    (false, true, true, false) := by decide

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文
第四十五条　违反本条例第三十五条规定的，由县级以上人民政府古树名木主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施，没收违法所得；拒不停止违法行为、逾期不恢复原状、不采取其他补救措施或者造成严重后果的，依照下列规定处以罚款：
（一）涉及实行一级保护的古树和名木的，处以每株二十万元以上五十万元以下的罚款；
（二）涉及实行二级保护的古树的，处以每株十万元以上二十万元以下的罚款；
（三）涉及实行三级保护的古树的，处以每株五万元以上十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def fine_ff80818198a7eafa0198eab1f4c04078 := inBand 20000000 50000000
theorem rule_ff80818198a7eafa0198eab1f4c04078 (fen : Nat) :
    fine_ff80818198a7eafa0198eab1f4c04078 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff80818198a7eafa0198eab1f4c04078 19999999, fine_ff80818198a7eafa0198eab1f4c04078 20000000, fine_ff80818198a7eafa0198eab1f4c04078 50000000, fine_ff80818198a7eafa0198eab1f4c04078 50000001) =
    (false, true, true, false) := by decide

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文
第二十六条　对备案登记的规范性文件，备案审查工作机构应当进行主动审查，并自备案登记之日起五个工作日内，按照职责分工，分送相关专工委开展同步审查。
开展依申请审查、移送审查、专项审查、联合审查，备案审查工作机构可以将规范性文件分送相关专工委审查。
期限余量 · 「自备案登记之日起五个工作日内」
-/
def left_ff808181907351a50190c8859c534c34 := remaining .workday 5
theorem rule_ff808181907351a50190c8859c534c34 (used : Nat) :
    (∃ r : Int, left_ff808181907351a50190c8859c534c34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181907351a50190c8859c534c34 .workday 4, left_ff808181907351a50190c8859c534c34 .workday 5, left_ff808181907351a50190c8859c534c34 .workday 6, left_ff808181907351a50190c8859c534c34 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文
第二十六条　土地行政主管部门查处土地案件，应当自立案之日起60日内，作出处罚、处理决定，并制作法律文书。属重大、复杂的案件，需要延长期限的，须经部门主管领导批准，但延长期限不得超过30日。
期限余量 · 「自立案之日起60日内」
-/
def left_4028abcc612777930161284b74610a48 := remaining .day 60
theorem rule_4028abcc612777930161284b74610a48 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284b74610a48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc612777930161284b74610a48 .day 59, left_4028abcc612777930161284b74610a48 .day 60, left_4028abcc612777930161284b74610a48 .day 61, left_4028abcc612777930161284b74610a48 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文
第十三条　国土空间规划经依法批准后，组织编制机关应当自收到批准文件之日起三十日内，向省人民政府自然资源主管部门汇交标准数字化成果，纳入国土空间基础信息平台。
期限余量 · 「自收到批准文件之日起三十日内」
-/
def left_ff80818185e7f7ab018600a3d75e0db5 := remaining .day 30
theorem rule_ff80818185e7f7ab018600a3d75e0db5 (used : Nat) :
    (∃ r : Int, left_ff80818185e7f7ab018600a3d75e0db5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818185e7f7ab018600a3d75e0db5 .day 29, left_ff80818185e7f7ab018600a3d75e0db5 .day 30, left_ff80818185e7f7ab018600a3d75e0db5 .day 31, left_ff80818185e7f7ab018600a3d75e0db5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文
第八十二条　地方性法规应当在公布后的三十日内依照下列规定报有关机关备案：
（一）省人民代表大会及其常务委员会制定的地方性法规，报全国人民代表大会常务委员会和国务院备案；
（二）设区的市、自治州人民代表大会及其常务委员会制定的地方性法规，由省人民代表大会常务委员会报全国人民代表大会常务委员会和国务院备案。
期限余量 · 「三十日内」
-/
def left_ff808181927f0e7b019665b991013e9f := remaining .day 30
theorem rule_ff808181927f0e7b019665b991013e9f (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019665b991013e9f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b019665b991013e9f .day 29, left_ff808181927f0e7b019665b991013e9f .day 30, left_ff808181927f0e7b019665b991013e9f .day 31, left_ff808181927f0e7b019665b991013e9f .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文
第四十三条　违反本条例第二十条规定，地方金融组织未按照规定报送相关材料的，责令限期改正，处一万元以上五万元以下罚款；逾期不改正的，责令停业整顿。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817dc68a44017dc7229cb7023c := inBand 1000000 5000000
theorem rule_ff8081817dc68a44017dc7229cb7023c (fen : Nat) :
    fine_ff8081817dc68a44017dc7229cb7023c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817dc68a44017dc7229cb7023c 999999, fine_ff8081817dc68a44017dc7229cb7023c 1000000, fine_ff8081817dc68a44017dc7229cb7023c 5000000, fine_ff8081817dc68a44017dc7229cb7023c 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文
第三十七条　违反本条例第二十条规定，不具备运营条件运营的地方铁路企业，由地方铁路管理机构责令停止运营、限期整改，并处以五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_4028abcc6127779301612848210e0733 := inBand 5000000 10000000
theorem rule_4028abcc6127779301612848210e0733 (fen : Nat) :
    fine_4028abcc6127779301612848210e0733 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612848210e0733 4999999, fine_4028abcc6127779301612848210e0733 5000000, fine_4028abcc6127779301612848210e0733 10000000, fine_4028abcc6127779301612848210e0733 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文
第四十七条　违反本条例第四十三条规定，侵占、损毁防治地质灾害警示标志、监测设施或者地质灾害治理工程设施的，由县级以上地方人民政府国土资源部门责令停止违法行为，限期恢复原状或者采取补救措施，并可处以1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_4028abcc612777930161285188621143 := inBand 1000000 5000000
theorem rule_4028abcc612777930161285188621143 (fen : Nat) :
    fine_4028abcc612777930161285188621143 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161285188621143 999999, fine_4028abcc612777930161285188621143 1000000, fine_4028abcc612777930161285188621143 5000000, fine_4028abcc612777930161285188621143 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文
第七十四条　城乡规划主管部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，建设工程所在地县级以上人民政府可以责成有关部门采取查封施工现场、强制拆除等措施。
对没有单位或者个人主张权属的建设工程，城乡规划主管部门应当查封现场，并公告处理决定。自公告之日起六十日内仍没有单位或者个人主张其权属的，可以采取强制拆除等措施。
期限余量 · 「自公告之日起六十日内」
-/
def left_4028abcc61277793016127d441431356 := remaining .day 60
theorem rule_4028abcc61277793016127d441431356 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d441431356 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016127d441431356 .day 59, left_4028abcc61277793016127d441431356 .day 60, left_4028abcc61277793016127d441431356 .day 61, left_4028abcc61277793016127d441431356 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文
第三十二条　热经营企业违反本条例第十三条第一款规定，未取得《经营许可证》擅自经营供热的，由县级以上人民政府城市供热主管部门责令停止经营，并处以五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081817dc68bb1017dc725930b01fc := inBand 5000000 10000000
theorem rule_ff8081817dc68bb1017dc725930b01fc (fen : Nat) :
    fine_ff8081817dc68bb1017dc725930b01fc fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081817dc68bb1017dc725930b01fc 4999999, fine_ff8081817dc68bb1017dc725930b01fc 5000000, fine_ff8081817dc68bb1017dc725930b01fc 10000000, fine_ff8081817dc68bb1017dc725930b01fc 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文
第六十八条　出租汽车异地运营、异地返程时滞留待租的，由城市交通运输主管部门对驾驶员处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff808181927f127601941f606ac60317 := inBand 200000 500000
theorem rule_ff808181927f127601941f606ac60317 (fen : Nat) :
    fine_ff808181927f127601941f606ac60317 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff808181927f127601941f606ac60317 199999, fine_ff808181927f127601941f606ac60317 200000, fine_ff808181927f127601941f606ac60317 500000, fine_ff808181927f127601941f606ac60317 500001) =
    (false, true, true, false) := by decide

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文
第七十四条　违反本条例第五十条第一款规定，将建筑垃圾交给未经核准的单位运输的，由城市市容和环境卫生主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081819b697220019b6de480e01bf5 := inBand 500000 1000000
theorem rule_ff8081819b697220019b6de480e01bf5 (fen : Nat) :
    fine_ff8081819b697220019b6de480e01bf5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081819b697220019b6de480e01bf5 499999, fine_ff8081819b697220019b6de480e01bf5 500000, fine_ff8081819b697220019b6de480e01bf5 1000000, fine_ff8081819b697220019b6de480e01bf5 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文
第十二条　房产行政主管部门应当自受理转移变更登记申请之日起30日内，对申请文件进行审核，对符合规定的，准予登记，并换发新的房屋权属证书。
期限余量 · 「自受理转移变更登记申请之日起30日内」
-/
def left_4028abcc6127779301612851cdab1187 := remaining .day 30
theorem rule_4028abcc6127779301612851cdab1187 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612851cdab1187 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612851cdab1187 .day 29, left_4028abcc6127779301612851cdab1187 .day 30, left_4028abcc6127779301612851cdab1187 .day 31, left_4028abcc6127779301612851cdab1187 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文
第四十六条　移动、占用、损毁、涂改城镇饮用水水源保护区防护网、界桩、界碑和警示标志的，由城镇饮用水水源管理机构责令限期恢复原状；逾期不恢复的，处以一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff808181a1440bbc01a15d7badfb719b := inBand 100000 500000
theorem rule_ff808181a1440bbc01a15d7badfb719b (fen : Nat) :
    fine_ff808181a1440bbc01a15d7badfb719b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181a1440bbc01a15d7badfb719b 99999, fine_ff808181a1440bbc01a15d7badfb719b 100000, fine_ff808181a1440bbc01a15d7badfb719b 500000, fine_ff808181a1440bbc01a15d7badfb719b 500001) =
    (false, true, true, false) := by decide

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文
第五十四条　违反本条例第二十四条规定，露天焚烧秸秆和落叶等物质的，由县级以上人民政府确定的监督管理部门责令改正，并可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081818364d9f601841754c1f72cb7 := inBand 50000 200000
theorem rule_ff8081818364d9f601841754c1f72cb7 (fen : Nat) :
    fine_ff8081818364d9f601841754c1f72cb7 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081818364d9f601841754c1f72cb7 49999, fine_ff8081818364d9f601841754c1f72cb7 50000, fine_ff8081818364d9f601841754c1f72cb7 200000, fine_ff8081818364d9f601841754c1f72cb7 200001) =
    (false, true, true, false) := by decide

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文
第三十三条　学前教育机构终止学前教育的，应当妥善安置儿童，依法进行财务清算，并提前六十日向原审批机关提出注销办学许可的申请。
原审批机关应当自申请期限届满之日起二十日内完成注销办学许可的申请，并将有关事项向社会公布。
期限余量 · 「自申请期限届满之日起二十日内」
-/
def left_4028abcc61277793016127f27d903254 := remaining .day 20
theorem rule_4028abcc61277793016127f27d903254 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f27d903254 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127f27d903254 .day 19, left_4028abcc61277793016127f27d903254 .day 20, left_4028abcc61277793016127f27d903254 .day 21, left_4028abcc61277793016127f27d903254 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文
第四十一条　违反本条例第三十一条规定，未经批准擅自举办非常规性宗教活动的，由宗教事务部门责令停止活动，可以对举办者处一万元以上十万元以下罚款；有违法所得、非法财物的，没收违法所得和非法财物。其中，非常规性宗教活动是宗教团体、宗教院校、宗教活动场所擅自举办的，登记管理机关还可以责令该宗教团体、宗教院校、宗教活动场所撤换直接负责的主管人员。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8080817703add2017738cd39d242fb := inBand 1000000 10000000
theorem rule_ff8080817703add2017738cd39d242fb (fen : Nat) :
    fine_ff8080817703add2017738cd39d242fb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080817703add2017738cd39d242fb 999999, fine_ff8080817703add2017738cd39d242fb 1000000, fine_ff8080817703add2017738cd39d242fb 10000000, fine_ff8080817703add2017738cd39d242fb 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文
第三十三条　对当事人的违法行为处以较大数额罚款的，当事人有权在人民防空主管部门告知后三日内要求听证。当事人要求听证的，人民防空主管部门依法组织听证。
期限余量 · 「三日内」
-/
def left_2c90e5ba681ce0d40168500401150bc1 := remaining .day 3
theorem rule_2c90e5ba681ce0d40168500401150bc1 (used : Nat) :
    (∃ r : Int, left_2c90e5ba681ce0d40168500401150bc1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_2c90e5ba681ce0d40168500401150bc1 .day 2, left_2c90e5ba681ce0d40168500401150bc1 .day 3, left_2c90e5ba681ce0d40168500401150bc1 .day 4, left_2c90e5ba681ce0d40168500401150bc1 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文
第十九条　代表建议、批评和意见由本级人民代表大会或其常务委员会代表联络机构或者乡、镇人民代表大会主席团，交有关机关、组织研究处理并负责答复。
承办代表建议、批评和意见的有关机关、组织，应当有领导人员负责，并指定机构或者人员负责研究办理代表提出的建议、批评和意见。有关机关、组织负责人要将办理情况自交办之日起三个月内书面答复代表。书面答复应当由负责承办单位的主要负责人签署。答复时应当附答复函及反馈意见。答复函及反馈意见抄报同级人民代表大会或其常务委员会代表联络机构或者乡、镇人民代表大会主席、副主席。对综合性强、涉及面广、处理难度大或者问题反映比较集中的重点建议、批评和意见，承办单位主要负责人应当亲自负责研究办理，并自交办之日起至迟六个月内书面答复代表。
有关机关、组织在办理、落实代表建议、批评和意见过程中，应当与代表沟通，充分听取代表的意见。代表对答复不满意的，有关机关、组织应当认真听取代表的意见，改进办理工作，再作研究办理，并在一个月内负责再作答复。
代表应当接受有关机关、组织负责人对建议办理情况的答复，认真填写答复函及反馈意见，并在二十个工作日内向承办单位和本级人民代表大会或其常务委员会代表联络机构或者乡、镇人民代表大会主席、副主席反馈。
期限余量 · 「二十个工作日内」
-/
def left_4028abcc61277793016127f271883245 := remaining .workday 20
theorem rule_4028abcc61277793016127f271883245 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f271883245 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc61277793016127f271883245 .workday 19, left_4028abcc61277793016127f271883245 .workday 20, left_4028abcc61277793016127f271883245 .workday 21, left_4028abcc61277793016127f271883245 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文
第四十三条　下列规范性文件，应当自公布之日起三十日内，报送备案：
（一）省人民政府制定的规章，报送省人民代表大会常务委员会备案；
（二）较大的市的人民政府制定的规章，报送本级人民代表大会常务委员会，同时报送省人民代表大会常务委员会备案；
（三）县级以上人民政府发布的具有普遍约束力的决定、命令，报送本级人民代表大会常务委员会备案；
（四）本省各级人民代表大会及其常务委员会发布的具有普遍约束力的决定、决议，报送上一级人民代表大会常务委员会备案。
期限余量 · 「自公布之日起三十日内」
-/
def left_4028abcc61277793016127d33ebd1274 := remaining .day 30
theorem rule_4028abcc61277793016127d33ebd1274 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d33ebd1274 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d33ebd1274 .day 29, left_4028abcc61277793016127d33ebd1274 .day 30, left_4028abcc61277793016127d33ebd1274 .day 31, left_4028abcc61277793016127d33ebd1274 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文
第十二条　工会主席、副主席任期未满时，不得随意调动其工作。确因工作需要调动的，应当事先书面征求本级工会委员会和上一级工会的同意，本级工会委员会和上一级工会应当在三十日内作出书面答复。
期限余量 · 「三十日内」
-/
def left_ff8081819ff54a6401a01377d55b15b2 := remaining .day 30
theorem rule_ff8081819ff54a6401a01377d55b15b2 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a01377d55b15b2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54a6401a01377d55b15b2 .day 29, left_ff8081819ff54a6401a01377d55b15b2 .day 30, left_ff8081819ff54a6401a01377d55b15b2 .day 31, left_ff8081819ff54a6401a01377d55b15b2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文
第十七条　村民委员会或者五分之一以上的村民联名或者三分之一以上的村民代表联名，可以提出修改村民自治章程、村规民约的建议。村民委员会应当自建议提出之日起十五日内召开村民会议对提出的建议进行讨论，并作出决定。
期限余量 · 「自建议提出之日起十五日内」
-/
def left_ff8080817703add20177394a59d143b7 := remaining .day 15
theorem rule_ff8080817703add20177394a59d143b7 (used : Nat) :
    (∃ r : Int, left_ff8080817703add20177394a59d143b7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080817703add20177394a59d143b7 .day 14, left_ff8080817703add20177394a59d143b7 .day 15, left_ff8080817703add20177394a59d143b7 .day 16, left_ff8080817703add20177394a59d143b7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2ef56099
原文
第八条　省、辖有自治县的市国家机关的决议、决定、命令和指示，应当适合民族自治地方的实际情况，有利于民族自治地方经济和社会发展。如有不适合民族自治地方实际情况的，民族自治地方的自治机关可以报经该上级国家机关批准，变通执行或者停止执行；该上级国家机关应当在收到报告之日起六十日内给予答复。
期限余量 · 「六十日内」
-/
def left_4028abcc612777930161281f2ef56099 := remaining .day 60
theorem rule_4028abcc612777930161281f2ef56099 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281f2ef56099 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc612777930161281f2ef56099 .day 59, left_4028abcc612777930161281f2ef56099 .day 60, left_4028abcc612777930161281f2ef56099 .day 61, left_4028abcc612777930161281f2ef56099 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文
第三十七条　伪造、涂改、冒用取水申请批准文件、取水许可证的，责令改正，没收违法所得和非法财物，并处以20000元以上50000元以下罚款；情节严重的，处以50000元以上100000元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「20000元以上50000元以下罚款」
-/
def fine_2c90e5ba6a291d8f016c69c10fed381f := inBand 2000000 5000000
theorem rule_2c90e5ba6a291d8f016c69c10fed381f (fen : Nat) :
    fine_2c90e5ba6a291d8f016c69c10fed381f fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016c69c10fed381f 1999999, fine_2c90e5ba6a291d8f016c69c10fed381f 2000000, fine_2c90e5ba6a291d8f016c69c10fed381f 5000000, fine_2c90e5ba6a291d8f016c69c10fed381f 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文
第四十七条　已经投入生产的矿山企业，劳动安全设施和劳动卫生条件不符合国家和省规定的，由劳动行政部门会同管理矿山企业的主管部门责令限期改正；逾期仍不改正的，由劳动行政部门处以二千元以上五万元以下罚款；情节严重的，报请县级以上人民政府决定，由有关部门吊销其采矿许可证和营业执照。
罚款区间 · 「二千元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127e23c4c212c := inBand 200000 5000000
theorem rule_4028abcc61277793016127e23c4c212c (fen : Nat) :
    fine_4028abcc61277793016127e23c4c212c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 4800000 :=
  offset_iff 200000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127e23c4c212c 199999, fine_4028abcc61277793016127e23c4c212c 200000, fine_4028abcc61277793016127e23c4c212c 5000000, fine_4028abcc61277793016127e23c4c212c 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284817ce0729
原文
第四十一条　占用道路从事非交通活动，须经道路主管部门许可；影响道路交通安全的，还应当经公安机关交通管理部门许可。道路主管部门和公安机关交通管理部门在审批时，应当充分考虑公众出行需求，尽量减少对交通活动的影响，并自受理申请之日起7日内予以办理。
期限余量 · 「自受理申请之日起7日内」
-/
def left_4028abcc612777930161284817ce0729 := remaining .day 7
theorem rule_4028abcc612777930161284817ce0729 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284817ce0729 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161284817ce0729 .day 6, left_4028abcc612777930161284817ce0729 .day 7, left_4028abcc612777930161284817ce0729 .day 8, left_4028abcc612777930161284817ce0729 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省就业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c13deb920534
原文
第五十五条　违反本条例第三十三条规定，未经许可和登记，擅自从事职业中介活动的，由县级以上人力资源和社会保障行政部门、商务行政部门或者工商管理部门予以关闭；有违法所得的，没收违法所得，并处以1万元以上3万元以下罚款；情节严重的，处以3万元以上5万元以下的罚款；给劳动者造成损失的，依法承担赔偿责任。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_2c90e5b9617a3e490161c13deb920534 := inBand 1000000 3000000
theorem rule_2c90e5b9617a3e490161c13deb920534 (fen : Nat) :
    fine_2c90e5b9617a3e490161c13deb920534 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5b9617a3e490161c13deb920534 999999, fine_2c90e5b9617a3e490161c13deb920534 1000000, fine_2c90e5b9617a3e490161c13deb920534 3000000, fine_2c90e5b9617a3e490161c13deb920534 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文
第二十二条　违反本条例第十四条第一款和第十六条第一项规定的，由县级以上人民政府广播电视行政管理部门责令改正，对个人处一千元以上一万元以下的罚款，对单位处二万元以上十万元以下的罚款；对其直接负责的主管人员及其他直接责任人员依法给予处分；违反治安管理规定的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff808081736bb19d0174526a0485103e := inBand 100000 1000000
theorem rule_ff808081736bb19d0174526a0485103e (fen : Nat) :
    fine_ff808081736bb19d0174526a0485103e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808081736bb19d0174526a0485103e 99999, fine_ff808081736bb19d0174526a0485103e 100000, fine_ff808081736bb19d0174526a0485103e 1000000, fine_ff808081736bb19d0174526a0485103e 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文
第三十三条　建设单位应当在收到竣工报告后，依法组织勘察、设计、施工、监理等有关单位进行竣工验收。工程经验收合格后方可交付使用。
自竣工验收合格之日起十五日内，建设单位应当向工程所在地的县级以上人民政府住房和城乡建设主管部门备案。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff80818199e72c4f019a009aea2a4d7d := remaining .day 15
theorem rule_ff80818199e72c4f019a009aea2a4d7d (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a009aea2a4d7d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818199e72c4f019a009aea2a4d7d .day 14, left_ff80818199e72c4f019a009aea2a4d7d .day 15, left_ff80818199e72c4f019a009aea2a4d7d .day 16, left_ff80818199e72c4f019a009aea2a4d7d .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文
第四十七条　建设单位违反本条例规定，有下列行为之一的，由县级以上人民政府住房和城乡建设主管部门予以处罚：
（一）将勘察设计业务发包给不具备相应资质等级单位的，责令改正，处五十万元以上一百万元以下罚款；
（二）施工图未经审查或者审查不合格，擅自施工的，责令改正，处二十万元以上五十万元以下罚款；
（三）修改经审查合格的施工图中涉及公共利益、公众安全和工程建设强制性标准的内容后，未送原审查机构重新审查，擅自施工的，责令改正，处二十万元以上五十万元以下罚款；
（四）未经超限高层建筑工程抗震设防审批进行施工的，责令停止施工，限期改正，处二十万元以上一百万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上一百万元以下罚款」
-/
def fine_ff8081818c24df58018c8a4f6d7c56d9 := inBand 20000000 100000000
theorem rule_ff8081818c24df58018c8a4f6d7c56d9 (fen : Nat) :
    fine_ff8081818c24df58018c8a4f6d7c56d9 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (fine_ff8081818c24df58018c8a4f6d7c56d9 19999999, fine_ff8081818c24df58018c8a4f6d7c56d9 20000000, fine_ff8081818c24df58018c8a4f6d7c56d9 100000000, fine_ff8081818c24df58018c8a4f6d7c56d9 100000001) =
    (false, true, true, false) := by decide

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文
第三十条　当事人对卫生行政部门做出的处罚决定不服的，自收到处罚通知书之日起十五日内，可向上一级卫生行政部门申请复议，对复议决定仍然不服的，可自收到复议决定通知书之日起十五日内向人民法院提起诉讼，逾期不申请复议或不提起诉讼，又不履行处罚决定的，做出处罚决定的卫生行政部门可申请人民法院强制执行。
期限余量 · 「自收到处罚通知书之日起十五日内」
-/
def left_4028abcc612777930161283fd8de7f56 := remaining .day 15
theorem rule_4028abcc612777930161283fd8de7f56 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283fd8de7f56 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161283fd8de7f56 .day 14, left_4028abcc612777930161283fd8de7f56 .day 15, left_4028abcc612777930161283fd8de7f56 .day 16, left_4028abcc612777930161283fd8de7f56 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文
第三十一条　慈善信托终止的，自终止事由发生之日起十五日内，受托人应当将终止事由、日期、剩余信托财产处分方案和有关情况报告备案的民政部门。
慈善信托终止的，受托人应当在三十日内作出处理慈善信托事务的清算报告，向备案的民政部门报告后，由受托人予以公告。慈善信托设置信托监察人的，清算报告应当事先经监察人认可。
慈善信托终止，没有信托财产权利归属人或者信托财产权利归属人是不特定的社会公众，经备案的民政部门批准，受托人应当依法将信托财产用于与原慈善目的相近似的目的，或者将信托财产转移给具有近似目的的其他慈善信托或者慈善组织。
期限余量 · 「自终止事由发生之日起十五日内」
-/
def left_ff8081819150458d019174183dae617c := remaining .day 15
theorem rule_ff8081819150458d019174183dae617c (used : Nat) :
    (∃ r : Int, left_ff8081819150458d019174183dae617c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819150458d019174183dae617c .day 14, left_ff8081819150458d019174183dae617c .day 15, left_ff8081819150458d019174183dae617c .day 16, left_ff8081819150458d019174183dae617c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文
第二十条　技术合同登记机构应当优化办事流程，采取线上线下相结合的办事模式，对当事人所提交的合同文本和有关材料进行审查和认定。其主要事项是：
(一)是否属于技术合同；
(二)分类登记；
(三)核定技术性收入。
技术合同登记机构应当自受理认定登记申请之日起十日内作出是否予以认定登记的决定。对符合认定登记条件的技术合同予以认定登记并出具认定登记证明；对不符合认定登记条件的不予认定登记并说明理由。
期限余量 · 「自受理认定登记申请之日起十日内」
-/
def left_2c90e5ba65c68cf70166bec2895a09be := remaining .day 10
theorem rule_2c90e5ba65c68cf70166bec2895a09be (used : Nat) :
    (∃ r : Int, left_2c90e5ba65c68cf70166bec2895a09be .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5ba65c68cf70166bec2895a09be .day 9, left_2c90e5ba65c68cf70166bec2895a09be .day 10, left_2c90e5ba65c68cf70166bec2895a09be .day 11, left_2c90e5ba65c68cf70166bec2895a09be .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f63dd936ff4
原文
第三十六条　违反本条例第三十四条规定的，由当地民族事务主管部门会同工商等有关部门，收回清真标识，并处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181927f0e7b01941f63dd936ff4 := inBand 50000 200000
theorem rule_ff808181927f0e7b01941f63dd936ff4 (fen : Nat) :
    fine_ff808181927f0e7b01941f63dd936ff4 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181927f0e7b01941f63dd936ff4 49999, fine_ff808181927f0e7b01941f63dd936ff4 50000, fine_ff808181927f0e7b01941f63dd936ff4 200000, fine_ff808181927f0e7b01941f63dd936ff4 200001) =
    (false, true, true, false) := by decide

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文
第二十九条　设立文物商店，申请人应当依法向所在地工商行政管理部门进行注册后，向省人民政府文物行政部门提出设立申请。
省人民政府文物行政部门自收到申请之日起二十日内做出批准或不批准的决定，并书面通知申请人。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff808181927f0e7b01941f6293556fe6 := remaining .day 20
theorem rule_ff808181927f0e7b01941f6293556fe6 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01941f6293556fe6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f0e7b01941f6293556fe6 .day 19, left_ff808181927f0e7b01941f6293556fe6 .day 20, left_ff808181927f0e7b01941f6293556fe6 .day 21, left_ff808181927f0e7b01941f6293556fe6 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文
第五十九条　旅行社应当自取得边境业务许可之日起三个工作日内，增存足额旅游服务质量保证金；申请银行担保的，应当在一个月内完成手续。
期限余量 · 「自取得边境业务许可之日起三个工作日内」
-/
def left_ff808181927f093101941f6336b27495 := remaining .workday 3
theorem rule_ff808181927f093101941f6336b27495 (used : Nat) :
    (∃ r : Int, left_ff808181927f093101941f6336b27495 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff808181927f093101941f6336b27495 .workday 2, left_ff808181927f093101941f6336b27495 .workday 3, left_ff808181927f093101941f6336b27495 .workday 4, left_ff808181927f093101941f6336b27495 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文
第四十三条　违反本条例规定，擅自变更无线电台执照中载明的台址、工作频率、发射功率、有效期、使用要求等事项的，由无线电管理机构责令改正，没收违法所得，可以并处三万元以下的罚款；造成严重后果的，吊销无线电台执照，并处三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_ff808181927f0e7b01941f5f25176fcc := inBand 3000000 10000000
theorem rule_ff808181927f0e7b01941f5f25176fcc (fen : Nat) :
    fine_ff808181927f0e7b01941f5f25176fcc fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff808181927f0e7b01941f5f25176fcc 2999999, fine_ff808181927f0e7b01941f5f25176fcc 3000000, fine_ff808181927f0e7b01941f5f25176fcc 10000000, fine_ff808181927f0e7b01941f5f25176fcc 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文
第七十七条　违反本条例第三十一条第二款规定的，藏匿、转移、盗掘已被依法隔离、封存、处理的动物和动物产品的单位和个人，由县级以上人民政府畜牧兽医主管部门处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081818c24e05b018c8a5745a90b35 := inBand 300000 3000000
theorem rule_ff8081818c24e05b018c8a5745a90b35 (fen : Nat) :
    fine_ff8081818c24e05b018c8a5745a90b35 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081818c24e05b018c8a5745a90b35 299999, fine_ff8081818c24e05b018c8a5745a90b35 300000, fine_ff8081818c24e05b018c8a5745a90b35 3000000, fine_ff8081818c24e05b018c8a5745a90b35 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文
第三十五条　违反本条例第十六条规定，高排放机动车驾驶人在禁止或者限制行驶的区域、时段行驶的，由公安机关交通管理部门按照违反禁令标志依法予以处罚。
在禁止使用高排放非道路移动机械的区域使用高排放非道路移动机械的，由生态环境主管部门责令改正，处二千元以上五千元以下罚款，其中未经信息编码登记的，处五千元罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081818364d90301841886bc7c3bfa := inBand 200000 500000
theorem rule_ff8081818364d90301841886bc7c3bfa (fen : Nat) :
    fine_ff8081818364d90301841886bc7c3bfa fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081818364d90301841886bc7c3bfa 199999, fine_ff8081818364d90301841886bc7c3bfa 200000, fine_ff8081818364d90301841886bc7c3bfa 500000, fine_ff8081818364d90301841886bc7c3bfa 500001) =
    (false, true, true, false) := by decide

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文
第四十一条　村民委员会逾期未组织对罢免要求或者罢免建议投票表决的，乡、民族乡、镇的人民政府应当自逾期之日起三十日内督促村民委员会召集登记参加选举的村民投票表决。
期限余量 · 「自逾期之日起三十日内」
-/
def left_ff80808176f4df37017738d85273591c := remaining .day 30
theorem rule_ff80808176f4df37017738d85273591c (used : Nat) :
    (∃ r : Int, left_ff80808176f4df37017738d85273591c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80808176f4df37017738d85273591c .day 29, left_ff80808176f4df37017738d85273591c .day 30, left_ff80808176f4df37017738d85273591c .day 31, left_ff80808176f4df37017738d85273591c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285660bc15b6
原文
第四十八条　当事人对行政处罚决定不服的，可以在接到处罚决定通知之日起十五日内，向作出处罚决定机关的上一级机关申请复议；对复议决定不服的，可以自接到复议决定之日起十五日内，向人民法院提起诉讼。当事人也可以自接到处罚决定通知之日起十五日内，直接向人民法院提起诉讼，当事人逾期不申请复议，也不向人民法院提起诉讼，又不履行处罚决定的，作出处罚决定的机关可以申请人民法院强制执行。
期限余量 · 「自接到处罚决定通知之日起十五日内」
-/
def left_4028abcc612777930161285660bc15b6 := remaining .day 15
theorem rule_4028abcc612777930161285660bc15b6 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285660bc15b6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161285660bc15b6 .day 14, left_4028abcc612777930161285660bc15b6 .day 15, left_4028abcc612777930161285660bc15b6 .day 16, left_4028abcc612777930161285660bc15b6 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文
第五十八条　违反本条例第三十二条第二款规定，松花江流域企业事业单位和其他生产经营者不按照规定制定水污染事故的突发环境事件应急预案，或者水污染事故发生后，未及时启动突发环境事件应急预案，采取有关应急措施的，由县级以上人民政府生态环境主管部门责令改正；情节严重的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80818198a7ecd40199033b33a63fd7 := inBand 2000000 10000000
theorem rule_ff80818198a7ecd40199033b33a63fd7 (fen : Nat) :
    fine_ff80818198a7ecd40199033b33a63fd7 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80818198a7ecd40199033b33a63fd7 1999999, fine_ff80818198a7ecd40199033b33a63fd7 2000000, fine_ff80818198a7ecd40199033b33a63fd7 10000000, fine_ff80818198a7ecd40199033b33a63fd7 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文
第五十三条　违反本条例第十六条第三款规定，擅自向社会发布林业有害生物预警预报或者灾情信息的，由县级以上人民政府林业主管部门给予警告；情节严重的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081817dc68a44017dc7207e8b0217 := inBand 500000 5000000
theorem rule_ff8081817dc68a44017dc7207e8b0217 (fen : Nat) :
    fine_ff8081817dc68a44017dc7207e8b0217 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081817dc68a44017dc7207e8b0217 499999, fine_ff8081817dc68a44017dc7207e8b0217 500000, fine_ff8081817dc68a44017dc7207e8b0217 5000000, fine_ff8081817dc68a44017dc7207e8b0217 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文
第十二条　林地所有权或者使用权发生争议的，由当事人依法协商解决。协商不成的，应当按照以下规定处理：
非国有重点林区的国有林地之间、国有林地与集体林地之间的权属争议，由所在市（州）、县（市、区）人民政府处理。跨辖区的，报省人民政府处理。
集体林地之间的权属争议，由所在地乡（镇）人民政府调解处理。跨辖区的，由其共同的上一级人民政府处理。
涉及国有重点林区的林地权属争议，按照国家有关规定处理。
当事人对人民政府处理决定不服的，可以在接到通知之日起六十日内，向上级人民政府申请行政复议；对行政复议决定不服的，可以依法向人民法院提起行政诉讼。
林地权属争议解决之前，任何单位和个人不得在有权属争议的林地上从事生产经营活动。
期限余量 · 「六十日内」
-/
def left_2c90e5ba6a291d8f016c69dcf4ab38b8 := remaining .day 60
theorem rule_2c90e5ba6a291d8f016c69dcf4ab38b8 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016c69dcf4ab38b8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_2c90e5ba6a291d8f016c69dcf4ab38b8 .day 59, left_2c90e5ba6a291d8f016c69dcf4ab38b8 .day 60, left_2c90e5ba6a291d8f016c69dcf4ab38b8 .day 61, left_2c90e5ba6a291d8f016c69dcf4ab38b8 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文
第二十七条　林木种子生产经营许可证有效期限为五年。有效期届满需要延续的，生产经营者应当在有效期届满三十日前向原核发许可证机关提出延续的书面申请，原核发许可证机关应当按照《中华人民共和国种子法》《林木种子生产经营许可证管理办法》的规定办理。
林木种子生产经营许可证载明事项发生变更的，应当自变更之日起三十日内，向原核发许可证机关申请变更登记。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8081819b697220019b6de626061c03 := remaining .day 30
theorem rule_ff8081819b697220019b6de626061c03 (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019b6de626061c03 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819b697220019b6de626061c03 .day 29, left_ff8081819b697220019b6de626061c03 .day 30, left_ff8081819b697220019b6de626061c03 .day 31, left_ff8081819b697220019b6de626061c03 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文
第二十一条　省、市（州）人民政府标准化主管部门应当向社会公开地方标准文本。
市（州）人民政府标准化主管部门制定的地方标准，应当自标准发布之日起三十日内报省人民政府标准化主管部门。
期限余量 · 「自标准发布之日起三十日内」
-/
def left_ff80818187c2962001881f344c0c3fd5 := remaining .day 30
theorem rule_ff80818187c2962001881f344c0c3fd5 (used : Nat) :
    (∃ r : Int, left_ff80818187c2962001881f344c0c3fd5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818187c2962001881f344c0c3fd5 .day 29, left_ff80818187c2962001881f344c0c3fd5 .day 30, left_ff80818187c2962001881f344c0c3fd5 .day 31, left_ff80818187c2962001881f344c0c3fd5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文
第十一条　林木、林地所有权和使用权发生争议时，由县（市）以上人民政府处理。其中，个人与个人、个人与单位之间发生的争议，由当地县级或乡人民政府处理。
当事人对人民政府的处理决定不服的，可在接到通知之日起三十日内，向人民法院起诉。在林木、林地权属争议解决以前，任何一方不得砍伐有争议的林木。
期限余量 · 「三十日内」
-/
def left_2c90e5b96c128b4c016c69eb85c20453 := remaining .day 30
theorem rule_2c90e5b96c128b4c016c69eb85c20453 (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016c69eb85c20453 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96c128b4c016c69eb85c20453 .day 29, left_2c90e5b96c128b4c016c69eb85c20453 .day 30, left_2c90e5b96c128b4c016c69eb85c20453 .day 31, left_2c90e5b96c128b4c016c69eb85c20453 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文
第五十一条　违反本条例规定，森林、林木、林地的经营管理单位或者个人未履行森林防火责任的，由县级以上人民政府林业主管部门责令改正，对个人处五百元以上五千元以下罚款，对单位处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_2c90e5bb617a3f0f0161c10ceeb9049f := inBand 1000000 5000000
theorem rule_2c90e5bb617a3f0f0161c10ceeb9049f (fen : Nat) :
    fine_2c90e5bb617a3f0f0161c10ceeb9049f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5bb617a3f0f0161c10ceeb9049f 999999, fine_2c90e5bb617a3f0f0161c10ceeb9049f 1000000, fine_2c90e5bb617a3f0f0161c10ceeb9049f 5000000, fine_2c90e5bb617a3f0f0161c10ceeb9049f 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文
第三十七条　违反本条例发展新型墙体材料相关规定，有下列情形之一的，由县级以上人民政府住房和城乡建设主管部门按照以下规定处罚：
（一）建设单位在禁止使用粘土砖区域内实施建设项目中授意设计单位、施工单位设计使用粘土砖，或者擅自修改设计文件使用粘土砖的，责令改正，处二十万元以上五十万元以下罚款；
（二）设计单位在禁止使用粘土砖的建设项目中设计使用粘土砖的，责令改正，处十万元以上二十万元以下罚款；情节严重的，处二十万元以上三十万元以下罚款，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任；
（三）施工图设计文件审查机构审查通过违反规定采用粘土砖的施工图设计文件的，责令改正，处三万元罚款，并记入信用档案；情节严重的，省人民政府住房和城乡建设主管部门不再将其列入审查机构名录；
（四）施工单位在禁止使用粘土砖区域内使用粘土砖进行施工的，责令改正，处十万元以上二十万元以下罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书；造成损失的，依法承担赔偿责任；
（五）工程监理单位未按照国家和省禁止使用粘土砖规定进行监理的，责令改正，处五十万元以上一百万元以下罚款，由颁发资质证书的部门降低资质等级或者吊销资质证书；有违法所得的，予以没收；造成损失的，承担连带赔偿责任。
罚款区间 · 「二十万元以上三十万元以下罚款」
-/
def fine_ff8081818c24da9e018c8a52442c6d52 := inBand 20000000 30000000
theorem rule_ff8081818c24da9e018c8a52442c6d52 (fen : Nat) :
    fine_ff8081818c24da9e018c8a52442c6d52 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 10000000 :=
  offset_iff 20000000 30000000 fen (by decide)
example : (fine_ff8081818c24da9e018c8a52442c6d52 19999999, fine_ff8081818c24da9e018c8a52442c6d52 20000000, fine_ff8081818c24da9e018c8a52442c6d52 30000000, fine_ff8081818c24da9e018c8a52442c6d52 30000001) =
    (false, true, true, false) := by decide

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文
第三十四条　机场管理机构、航空运输企业以及其他驻机场单位，应当建立服务投诉受理制度，规范投诉受理程序，公布投诉受理单位和投诉方式。
对于旅客和货主的投诉，受理单位应当立即处理。不能立即处理的，受理单位应当自受理之日起十个工作日内，作出书面答复。
期限余量 · 「自受理之日起十个工作日内」
-/
def left_4028abcc61277793016127f284da325d := remaining .workday 10
theorem rule_4028abcc61277793016127f284da325d (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f284da325d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127f284da325d .workday 9, left_4028abcc61277793016127f284da325d .workday 10, left_4028abcc61277793016127f284da325d .workday 11, left_4028abcc61277793016127f284da325d .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文
第二十四条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构责令改正，给予警告，可以并处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任：
（一）传播公众气象预报、气象灾害预警信息时擅自更改内容和结论的；
（二）接到气象灾害预警信息后，未按照要求传播的；
（三）传播虚假公众气象预报的；
（四）传播虚假的或者通过非法渠道获取的气象灾害预警信息的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081818e750aac018ef3ef81812745 := inBand 1000000 5000000
theorem rule_ff8081818e750aac018ef3ef81812745 (fen : Nat) :
    fine_ff8081818e750aac018ef3ef81812745 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818e750aac018ef3ef81812745 999999, fine_ff8081818e750aac018ef3ef81812745 1000000, fine_ff8081818e750aac018ef3ef81812745 5000000, fine_ff8081818e750aac018ef3ef81812745 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文
第三十三条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构责令改正，可以并处一千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任：
（一）侵占气象探测场地、气象无线电专用频道和信道以及擅自移动气象探测仪器、设施、标志的；
（二）在气象探测环境保护范围内，进行对气象探测有危害的工程建设或者其他活动的；
（三）擅自向社会公开发布气象预报和灾害性天气警报的；
（四）传播虚假气象信息或者在传播时对气象主管机构所属气象台站提供的气象信息随意取舍、更改的；
（五）不使用气象主管机构所属气象台站直接提供的适时气象信息，向社会传播气象预报、灾害性天气警报的；
（六）进行工程设计和大气环境影响评价时，未按照规定使用气象参数和气象资料的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181927f12760192ade05f9e0708 := inBand 1000000 5000000
theorem rule_ff808181927f12760192ade05f9e0708 (fen : Nat) :
    fine_ff808181927f12760192ade05f9e0708 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f12760192ade05f9e0708 999999, fine_ff808181927f12760192ade05f9e0708 1000000, fine_ff808181927f12760192ade05f9e0708 5000000, fine_ff808181927f12760192ade05f9e0708 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文
第五十一条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构责令改正，给予警告，可以处一万元以上三万元以下罚款；给他人造成损失的，依法承担赔偿责任：
（一）应当安装雷电防护装置而拒不安装的；
（二）使用不符合国家标准的雷电防护装置或者产品的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808181927f1276019665c0d9467107 := inBand 1000000 3000000
theorem rule_ff808181927f1276019665c0d9467107 (fen : Nat) :
    fine_ff808181927f1276019665c0d9467107 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f1276019665c0d9467107 999999, fine_ff808181927f1276019665c0d9467107 1000000, fine_ff808181927f1276019665c0d9467107 3000000, fine_ff808181927f1276019665c0d9467107 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文
第二十一条　在大气本底站、国家基准气候站、国家基本气象站、国家一般气象站、高空气象观测站、天气雷达站、气象卫星地面站气象探测环境保护范围内新建、扩建、改建建设工程，应当取得新建、扩建、改建建设工程避免危害气象探测环境行政许可，避免危害气象探测环境。
新建、扩建、改建建设工程避免危害气象探测环境行政许可的申请由设区的市气象主管机构或者省直管县（市）气象主管机构受理。受理机构应当自受理之日起二十个工作日内将全部申请材料和初审意见报省气象主管机构审批。
省气象主管机构应当在收到全部申请材料和初审意见之日起二十个工作日内完成审批。
省气象主管机构、设区的市气象主管机构或者省直管县（市）气象主管机构在审批过程中需要进行技术审查（含现场踏勘）的，所需时间不计入审批时间内，技术审查（含现场踏勘）时间一般不超过一个月。
在单独设立的气象探测设施的探测环境保护范围内新建、扩建、改建建设工程的，建设单位应当事先报告当地气象主管机构，并按照要求采取必要的工程、技术措施，避免危害气象探测环境。
期限余量 · 「自受理之日起二十个工作日内」
-/
def left_4028abcc6127779301612892bef4495c := remaining .workday 20
theorem rule_4028abcc6127779301612892bef4495c (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612892bef4495c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc6127779301612892bef4495c .workday 19, left_4028abcc6127779301612892bef4495c .workday 20, left_4028abcc6127779301612892bef4495c .workday 21, left_4028abcc6127779301612892bef4495c .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文
第五十七条　违反本条例规定，在林区采伐林木不依法采取防止水土流失措施的，由县级以上人民政府林业主管部门、水行政主管部门责令限期改正，采取补救措施；造成水土流失的，由水行政主管部门按照造成水土流失的面积处每平方米二元以上十元以下的罚款。
罚款区间 · 「二元以上十元以下的罚款」
-/
def fine_4028abcc612777930161283fdd377f5b := inBand 200 1000
theorem rule_4028abcc612777930161283fdd377f5b (fen : Nat) :
    fine_4028abcc612777930161283fdd377f5b fen = true ↔ 200 ≤ fen ∧ fen - 200 ≤ 800 :=
  offset_iff 200 1000 fen (by decide)
example : (fine_4028abcc612777930161283fdd377f5b 199, fine_4028abcc612777930161283fdd377f5b 200, fine_4028abcc612777930161283fdd377f5b 1000, fine_4028abcc612777930161283fdd377f5b 1001) =
    (false, true, true, false) := by decide

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文
第四十一条　违反本条例第三十四条、第三十五条关于船舶禁运、渡运规定的，由县级以上人民政府交通运输主管部门责令立即改正，并处五十元以上三百元以下的罚款。
罚款区间 · 「五十元以上三百元以下的罚款」
-/
def fine_ff80818185e7f93901860191a5683f06 := inBand 5000 30000
theorem rule_ff80818185e7f93901860191a5683f06 (fen : Nat) :
    fine_ff80818185e7f93901860191a5683f06 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000 :=
  offset_iff 5000 30000 fen (by decide)
example : (fine_ff80818185e7f93901860191a5683f06 4999, fine_ff80818185e7f93901860191a5683f06 5000, fine_ff80818185e7f93901860191a5683f06 30000, fine_ff80818185e7f93901860191a5683f06 30001) =
    (false, true, true, false) := by decide

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文
第五十七条　违反本条例第四十二条规定，买卖、伪造、涂改、出借、出租或者以其他方式非法转让河道采砂许可证的，由县级以上人民政府水行政主管部门没收非法所得，吊销河道采砂许可证，并处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_ff8081817ac3a6dc017ac6a163930a5b := inBand 5000000 20000000
theorem rule_ff8081817ac3a6dc017ac6a163930a5b (fen : Nat) :
    fine_ff8081817ac3a6dc017ac6a163930a5b fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081817ac3a6dc017ac6a163930a5b 4999999, fine_ff8081817ac3a6dc017ac6a163930a5b 5000000, fine_ff8081817ac3a6dc017ac6a163930a5b 20000000, fine_ff8081817ac3a6dc017ac6a163930a5b 20000001) =
    (false, true, true, false) := by decide

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文
第四十条　法律援助人员应当自法律援助事项办理结束之日起三十日内，向法律援助机构提交有关立卷材料。
法律援助机构收到立卷材料后应当及时审查。符合条件的，应当立卷归档，并按照规定支付办案补贴。
期限余量 · 「自法律援助事项办理结束之日起三十日内」
-/
def left_ff8080816fbc57c1017084f4c56b0c3d := remaining .day 30
theorem rule_ff8080816fbc57c1017084f4c56b0c3d (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1017084f4c56b0c3d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816fbc57c1017084f4c56b0c3d .day 29, left_ff8080816fbc57c1017084f4c56b0c3d .day 30, left_ff8080816fbc57c1017084f4c56b0c3d .day 31, left_ff8080816fbc57c1017084f4c56b0c3d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文
第四十八条　违反本条例第三十九条规定，测绘地理信息项目应当实行监理制度而未实行的，由县级以上人民政府测绘地理信息主管部门责令限期改正；逾期未改正的，责令测绘单位停止施测，并处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_2c90e5ba65c68cf70166c3b474dd0b74 := inBand 3000000 5000000
theorem rule_2c90e5ba65c68cf70166c3b474dd0b74 (fen : Nat) :
    fine_2c90e5ba65c68cf70166c3b474dd0b74 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70166c3b474dd0b74 2999999, fine_2c90e5ba65c68cf70166c3b474dd0b74 3000000, fine_2c90e5ba65c68cf70166c3b474dd0b74 5000000, fine_2c90e5ba65c68cf70166c3b474dd0b74 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文
第三十五条　从事修理服务的经营者，应当明示商品的维修项目、价格和收费明细，按照约定期限修复商品并保证质量。未约定期限的，自商品交付之日起三十日内修复。超过约定或者规定期限未修复的，应当按照消费者要求退回费用或者继续修理；给消费者造成损失的，应当依法承担赔偿责任。
期限余量 · 「自商品交付之日起三十日内」
-/
def left_ff8080816fbc57c1017084f06ec50c05 := remaining .day 30
theorem rule_ff8080816fbc57c1017084f06ec50c05 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1017084f06ec50c05 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816fbc57c1017084f06ec50c05 .day 29, left_ff8080816fbc57c1017084f06ec50c05 .day 30, left_ff8080816fbc57c1017084f06ec50c05 .day 31, left_ff8080816fbc57c1017084f06ec50c05 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文
第二十二条　公安机关消防机构对需要进行消防设计和竣工验收备案抽查的建设工程，应当按照省公安机关消防机构统一确定的预设程序和抽查比例，通过消防信息网络系统随机确定抽查对象。
对被抽查的建设工程，公安机关消防机构应当自收到备案材料之日起三十个工作日内完成检查并公布结果。
期限余量 · 「自收到备案材料之日起三十个工作日内」
-/
def left_ff80818198a7eafa0198eabe1ed2412c := remaining .workday 30
theorem rule_ff80818198a7eafa0198eabe1ed2412c (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198eabe1ed2412c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff80818198a7eafa0198eabe1ed2412c .workday 29, left_ff80818198a7eafa0198eabe1ed2412c .workday 30, left_ff80818198a7eafa0198eabe1ed2412c .workday 31, left_ff80818198a7eafa0198eabe1ed2412c .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288de91e4446
原文
第十条　县级以上人民政府民族事务管理部门应当在接到申请材料之日起十个工作日内，对符合条件的，发放清真标识；对不符合条件的，不予发放，并书面说明理由。
期限余量 · 「十个工作日内」
-/
def left_4028abcc612777930161288de91e4446 := remaining .workday 10
theorem rule_4028abcc612777930161288de91e4446 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288de91e4446 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc612777930161288de91e4446 .workday 9, left_4028abcc612777930161288de91e4446 .workday 10, left_4028abcc612777930161288de91e4446 .workday 11, left_4028abcc612777930161288de91e4446 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省渔业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d2fd4e3852
原文
第十八条　申领捕捞许可证必须具备下列条件：
（一）有渔业船舶检验证书；
（二）有渔业船舶登记证书；
（三）符合国务院渔业行政部门规定的其他条件。
县级以上人民政府渔业行政主管部门自受理申请之日起二十日内对申请人提交材料进行审查后，核发捕捞许可证；不予核发捕捞许可证的，应当书面告知申请人。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_2c90e5ba6a291d8f016c69d2fd4e3852 := remaining .day 20
theorem rule_2c90e5ba6a291d8f016c69d2fd4e3852 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016c69d2fd4e3852 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5ba6a291d8f016c69d2fd4e3852 .day 19, left_2c90e5ba6a291d8f016c69d2fd4e3852 .day 20, left_2c90e5ba6a291d8f016c69d2fd4e3852 .day 21, left_2c90e5ba6a291d8f016c69d2fd4e3852 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文
第三十四条　违反本条例规定，建设项目擅自占用省级重要湿地的，由县级以上林业草原等有关主管部门按照职责分工责令停止违法行为，限期拆除在非法占用的湿地上新建的建筑物、构筑物和其他设施，修复湿地或者采取其他补救措施，按照违法占用湿地的面积，处每平方米五百元以上五千元以下罚款；违法行为人不停止建设或者逾期不拆除的，由作出行政处罚决定的部门依法申请人民法院强制执行。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081819ff54ab801a0136bf4e47fb3 := inBand 50000 500000
theorem rule_ff8081819ff54ab801a0136bf4e47fb3 (fen : Nat) :
    fine_ff8081819ff54ab801a0136bf4e47fb3 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a0136bf4e47fb3 49999, fine_ff8081819ff54ab801a0136bf4e47fb3 50000, fine_ff8081819ff54ab801a0136bf4e47fb3 500000, fine_ff8081819ff54ab801a0136bf4e47fb3 500001) =
    (false, true, true, false) := by decide

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文
第三十三条　违反本条例规定，有下列行为之一的，由县级以上人民政府燃气管理部门责令限期改正，没收违法所得，并处二千元以上五千元以下的罚款：
（一）非燃气经营企业销售充有液化石油气钢瓶的；
（二）销售专门加热液化石油气钢瓶装置的；
（三）损坏公用燃气设施的；
（四）转供燃气的。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def fine_2c90e5bb681ce1280168505e01830cf0 := inBand 200000 500000
theorem rule_2c90e5bb681ce1280168505e01830cf0 (fen : Nat) :
    fine_2c90e5bb681ce1280168505e01830cf0 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_2c90e5bb681ce1280168505e01830cf0 199999, fine_2c90e5bb681ce1280168505e01830cf0 200000, fine_2c90e5bb681ce1280168505e01830cf0 500000, fine_2c90e5bb681ce1280168505e01830cf0 500001) =
    (false, true, true, false) := by decide

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文
第三十九条　业主大会、业主委员会依法作出的决定，对本物业管理区域内的全体业主具有约束力。物业使用人应当依法遵守业主大会、业主委员会的决定。
业主大会决定应当自作出之日起七日内，由业主委员会以书面形式在物业管理区域内显著位置公告，并报送物业所在地的街道办事处、乡镇人民政府备案。
业主大会会议由业主委员会作书面记录并存档。
期限余量 · 「自作出之日起七日内」
-/
def left_ff808181971b86bf01975ddce6786d0c := remaining .day 7
theorem rule_ff808181971b86bf01975ddce6786d0c (used : Nat) :
    (∃ r : Int, left_ff808181971b86bf01975ddce6786d0c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181971b86bf01975ddce6786d0c .day 6, left_ff808181971b86bf01975ddce6786d0c .day 7, left_ff808181971b86bf01975ddce6786d0c .day 8, left_ff808181971b86bf01975ddce6786d0c .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文
第七十八条　违反本条例第四十一条规定，重点排污单位未依法公开或者不如实公开环境信息的，由生态环境主管部门责令公开，处一万元以上三万元以下的罚款，并予以公告。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff80808176f4df37017738ca97bf58d3 := inBand 1000000 3000000
theorem rule_ff80808176f4df37017738ca97bf58d3 (fen : Nat) :
    fine_ff80808176f4df37017738ca97bf58d3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80808176f4df37017738ca97bf58d3 999999, fine_ff80808176f4df37017738ca97bf58d3 1000000, fine_ff80808176f4df37017738ca97bf58d3 3000000, fine_ff80808176f4df37017738ca97bf58d3 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文
第三十九条　违反本条例规定，有下列行为之一的，由县级以上卫生监督机构责令限期改正，可以处一千元以上五千元以下罚款:
（一）集中式供水单位、二次供水单位未建立饮用水卫生管理制度的；
（二）集中式供水单位、二次供水单位安排未取得健康合格证的人员直接从事供、管水工作的；
（三）饮用水被污染，有关单位或者责任人未按照规定向有关部门报告污染情况的；
（四）饮用水被污染，出现介水传染病或者化学中毒病例，医疗单位未及时向当地县级以上人民政府卫生计生主管部门报告的；
（五）集中式供水单位、二次供水单位未按照规定报送检测报告的；
（六）涉水产品生产企业未按照规定检验产品的；
（七）管道直饮水、现场制售饮用水不符合国家卫生标准和卫生规范的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc61277793016127e305292204 := inBand 100000 500000
theorem rule_4028abcc61277793016127e305292204 (fen : Nat) :
    fine_4028abcc61277793016127e305292204 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016127e305292204 99999, fine_4028abcc61277793016127e305292204 100000, fine_4028abcc61277793016127e305292204 500000, fine_4028abcc61277793016127e305292204 500001) =
    (false, true, true, false) := by decide

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文
第三十七条　因不可抗力或者生产、交通等事故，造成树木倾斜、倒伏危及电力线路安全，采取其他措施不足以消除安全隐患的，电力企业、其他电力设施所有人或者管理人可以在保存危及电力线路安全的照片、视频等资料后，先行修剪、砍伐树木。在安全隐患消除后，电力企业、其他电力设施所有人或者管理人应当将处置情况告知树木所有权人，出示保存资料，并给予合理补偿。
先行采取砍伐措施的，自紧急情况结束之日起三十日内，电力企业、其他电力设施所有人或者管理人应当将砍伐树木的情况报告当地林业和草原或者城市绿化部门，并按照规定补办相关手续。
涉及古树名木、国家重点保护野生植物的，按照有关法律法规规定执行。
期限余量 · 「自紧急情况结束之日起三十日内」
-/
def left_ff80818199e72c4f019a009f5ae94dd5 := remaining .day 30
theorem rule_ff80818199e72c4f019a009f5ae94dd5 (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a009f5ae94dd5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818199e72c4f019a009f5ae94dd5 .day 29, left_ff80818199e72c4f019a009f5ae94dd5 .day 30, left_ff80818199e72c4f019a009f5ae94dd5 .day 31, left_ff80818199e72c4f019a009f5ae94dd5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文
第十六条　畜禽屠宰厂歇业、停业预计超过三十日的，应当自歇业、停业之日起十日内向县级人民政府畜禽屠宰主管部门报告。
畜禽屠宰厂歇业、停业超过六个月的，在复产前应当向原批准的人民政府的畜禽屠宰主管部门报告并接受其监督检查，不符合规定条件的，不得复产。
期限余量 · 「自歇业、停业之日起十日内」
-/
def left_ff80818199e72c4f019a007f00c14a3c := remaining .day 10
theorem rule_ff80818199e72c4f019a007f00c14a3c (used : Nat) :
    (∃ r : Int, left_ff80818199e72c4f019a007f00c14a3c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818199e72c4f019a007f00c14a3c .day 9, left_ff80818199e72c4f019a007f00c14a3c .day 10, left_ff80818199e72c4f019a007f00c14a3c .day 11, left_ff80818199e72c4f019a007f00c14a3c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文
第十二条　评审机构或评审专家应当自收到矿产资源储量评审申请之日起60日内完成评审工作，并向申请人签发评审意见书。
由评审机构评审的，评审意见书须盖有评审机构的印章，并附有参加评审的每位专家的意见和签名。
期限余量 · 「自收到矿产资源储量评审申请之日起60日内」
-/
def left_4028abcc612777930161284e3a970cec := remaining .day 60
theorem rule_4028abcc612777930161284e3a970cec (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284e3a970cec .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc612777930161284e3a970cec .day 59, left_4028abcc612777930161284e3a970cec .day 60, left_4028abcc612777930161284e3a970cec .day 61, left_4028abcc612777930161284e3a970cec .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文
第十四条　勘查登记管理机关自受理探矿权申请之日起40日内，按照申请在失的原则作出准予登记或者不予登记的决定，并书面通知探矿权申请人。准于登记的，探矿权申请人应当自收到通知之日起30日内，到勘查登记管理机关办理登记手续。
期限余量 · 「自受理探矿权申请之日起40日内」
-/
def left_4028abcc6127779301612851d284118c := remaining .day 40
theorem rule_4028abcc6127779301612851d284118c (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612851d284118c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 40 :=
  remaining_iff .day 40 used
example : (left_4028abcc6127779301612851d284118c .day 39, left_4028abcc6127779301612851d284118c .day 40, left_4028abcc6127779301612851d284118c .day 41, left_4028abcc6127779301612851d284118c .workday 40) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文
第三十九条　违反本条例第十七条第二款规定，汽车租赁企业发现承租人涉嫌利用租赁车辆进行毒品违法犯罪活动，未按照规定报告的，由公安机关给予警告，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081818364d9030184175f05e136f1 := inBand 500000 1000000
theorem rule_ff8081818364d9030184175f05e136f1 (fen : Nat) :
    fine_ff8081818364d9030184175f05e136f1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081818364d9030184175f05e136f1 499999, fine_ff8081818364d9030184175f05e136f1 500000, fine_ff8081818364d9030184175f05e136f1 1000000, fine_ff8081818364d9030184175f05e136f1 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文
第四十五条　违反本条例第八条规定，粮食收购企业未按规定备案或者提供虚假备案信息的，由县级以上人民政府粮食和储备主管部门责令限期改正，给予警告；拒不改正的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081819150415e0191741e5ff6769f := inBand 2000000 5000000
theorem rule_ff8081819150415e0191741e5ff6769f (fen : Nat) :
    fine_ff8081819150415e0191741e5ff6769f fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081819150415e0191741e5ff6769f 1999999, fine_ff8081819150415e0191741e5ff6769f 2000000, fine_ff8081819150415e0191741e5ff6769f 5000000, fine_ff8081819150415e0191741e5ff6769f 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文
第十四条　除涉及国家秘密的以外，地方统计调查项目及其统计调查制度，应当自批准之日起十日内向社会公布。 经国家统计局批准的，由省人民政府统计机构公布；经县级以上人民政府统计机构批准的，由批准机关公布。
地方统计调查项目及其统计调查制度未经批准或者虽经批准但是未依法公布的，不得组织实施。
期限余量 · 「自批准之日起十日内」
-/
def left_2c90e5ba65c68cf70166beb46d9d09a0 := remaining .day 10
theorem rule_2c90e5ba65c68cf70166beb46d9d09a0 (used : Nat) :
    (∃ r : Int, left_2c90e5ba65c68cf70166beb46d9d09a0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5ba65c68cf70166beb46d9d09a0 .day 9, left_2c90e5ba65c68cf70166beb46d9d09a0 .day 10, left_2c90e5ba65c68cf70166beb46d9d09a0 .day 11, left_2c90e5ba65c68cf70166beb46d9d09a0 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文
第五十二条　违反本条例第十九条规定，监理单位未按照绿色建筑专项监理实施细则和绿色建筑标准要求实施监理的，由县级以上人民政府住房和城乡建设主管部门责令限期改正；逾期未改正的，处十万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def fine_ff80818190734f1d0190c8a614260f39 := inBand 10000000 30000000
theorem rule_ff80818190734f1d0190c8a614260f39 (fen : Nat) :
    fine_ff80818190734f1d0190c8a614260f39 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff80818190734f1d0190c8a614260f39 9999999, fine_ff80818190734f1d0190c8a614260f39 10000000, fine_ff80818190734f1d0190c8a614260f39 30000000, fine_ff80818190734f1d0190c8a614260f39 30000001) =
    (false, true, true, false) := by decide

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文
第十二条　执法机关对扣押的财物应当实行收、管分开制度。
执法机关对扣押的款项应当自扣押之日起二日内存入同级财政部门在银行设立的专用账户，不得账外存放或者挪作他用。
执法机关对扣押的物品应当如实登记，严格出入库手续。
期限余量 · 「自扣押之日起二日内」
-/
def left_4028abcc61277793016127e2ed6e21e8 := remaining .day 2
theorem rule_4028abcc61277793016127e2ed6e21e8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e2ed6e21e8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .day 2 used
example : (left_4028abcc61277793016127e2ed6e21e8 .day 1, left_4028abcc61277793016127e2ed6e21e8 .day 2, left_4028abcc61277793016127e2ed6e21e8 .day 3, left_4028abcc61277793016127e2ed6e21e8 .workday 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e69d4b38ed
原文
第三十七条　违反本条例第十六条第一款规定，占用或者损毁农田基础设施的，由县级以上农业农村主管部门和有关行政主管部门责令停止违法行为，恢复原状，并处以五百元以上一千元以下罚款。法律法规另有规定的，依照相关规定执行。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_2c90e5ba6a291d8f016c69e69d4b38ed := inBand 50000 100000
theorem rule_2c90e5ba6a291d8f016c69e69d4b38ed (fen : Nat) :
    fine_2c90e5ba6a291d8f016c69e69d4b38ed fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016c69e69d4b38ed 49999, fine_2c90e5ba6a291d8f016c69e69d4b38ed 50000, fine_2c90e5ba6a291d8f016c69e69d4b38ed 100000, fine_2c90e5ba6a291d8f016c69e69d4b38ed 100001) =
    (false, true, true, false) := by decide

/- 《吉林省肉牛种业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975ddc64ae02b1
原文
第二十三条　违反本条例规定，以其他品种冒充所经营品种或者以不符合种用标准肉牛冒充种牛，进行销售的，由县级以上人民政府畜牧兽医主管部门和市场监督管理部门按照职责分工责令停止销售，没收违法销售的种牛和违法所得；违法所得在五万元以上的，并处违法所得一倍以上五倍以下罚款；没有违法所得或者违法所得不足五万元的，并处五千元以上五万元以下罚款；情节严重的，并处吊销种畜禽生产经营许可证或者营业执照。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181971b83ab01975ddc64ae02b1 := inBand 500000 5000000
theorem rule_ff808181971b83ab01975ddc64ae02b1 (fen : Nat) :
    fine_ff808181971b83ab01975ddc64ae02b1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181971b83ab01975ddc64ae02b1 499999, fine_ff808181971b83ab01975ddc64ae02b1 500000, fine_ff808181971b83ab01975ddc64ae02b1 5000000, fine_ff808181971b83ab01975ddc64ae02b1 5000001) =
    (false, true, true, false) := by decide

/- 《吉林省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c60c5ee990344
原文
第四十九条　公共场所的经营者违反本条例第二十四条规定，不配合有关部门落实防治艾滋病行为干预措施的，由县级以上人民政府卫生主管部门责令限期改正，视情节可处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_2c90e5b96c128b4c016c60c5ee990344 := inBand 50000 500000
theorem rule_2c90e5b96c128b4c016c60c5ee990344 (fen : Nat) :
    fine_2c90e5b96c128b4c016c60c5ee990344 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_2c90e5b96c128b4c016c60c5ee990344 49999, fine_2c90e5b96c128b4c016c60c5ee990344 50000, fine_2c90e5b96c128b4c016c60c5ee990344 500000, fine_2c90e5b96c128b4c016c60c5ee990344 500001) =
    (false, true, true, false) := by decide

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文
第五十六条　违反本条例第二十三条第二款规定，擅自停止使用节水设施的，责令限期改正，并处一万元以上二万元以下罚款。
罚款区间 · 「一万元以上二万元以下罚款」
-/
def fine_ff80808177e757ac017815fe8b66316b := inBand 1000000 2000000
theorem rule_ff80808177e757ac017815fe8b66316b (fen : Nat) :
    fine_ff80808177e757ac017815fe8b66316b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff80808177e757ac017815fe8b66316b 999999, fine_ff80808177e757ac017815fe8b66316b 1000000, fine_ff80808177e757ac017815fe8b66316b 2000000, fine_ff80808177e757ac017815fe8b66316b 2000001) =
    (false, true, true, false) := by decide

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文
第五十四条　违反本条例第四十六条规定，重点用能单位无正当理由，拒不落实整改要求或者整改没有达到要求的，由发展改革部门对重点用能单位处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def fine_4028abcc6127779301612887af183f06 := inBand 10000000 30000000
theorem rule_4028abcc6127779301612887af183f06 (fen : Nat) :
    fine_4028abcc6127779301612887af183f06 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_4028abcc6127779301612887af183f06 9999999, fine_4028abcc6127779301612887af183f06 10000000, fine_4028abcc6127779301612887af183f06 30000000, fine_4028abcc6127779301612887af183f06 30000001) =
    (false, true, true, false) := by decide

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文
第四十七条　违反本条例第十九条规定，草原使用权人或者承包经营权人超过县级人民政府草原主管部门核定的载畜量比例放牧的，由县级以上人民政府草原主管部门责令其停止超载放牧，处以每个超载羊单位十元以上五十元以下罚款。
罚款区间 · 「十元以上五十元以下罚款」
-/
def fine_ff8081818b287dfc018b5f2a84d70b06 := inBand 1000 5000
theorem rule_ff8081818b287dfc018b5f2a84d70b06 (fen : Nat) :
    fine_ff8081818b287dfc018b5f2a84d70b06 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 4000 :=
  offset_iff 1000 5000 fen (by decide)
example : (fine_ff8081818b287dfc018b5f2a84d70b06 999, fine_ff8081818b287dfc018b5f2a84d70b06 1000, fine_ff8081818b287dfc018b5f2a84d70b06 5000, fine_ff8081818b287dfc018b5f2a84d70b06 5001) =
    (false, true, true, false) := by decide

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文
第四十八条　违反本条例第十五条规定，药品上市许可持有人、药品生产企业、药品批发企业向个人和无药品生产许可证、药品经营许可证、医疗机构执业许可证从事生产、经营的单位提供药品的，给予警告，责令改正，并处一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff808181927f0e7b0192ade3635b6225 := inBand 1000000 3000000
theorem rule_ff808181927f0e7b0192ade3635b6225 (fen : Nat) :
    fine_ff808181927f0e7b0192ade3635b6225 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f0e7b0192ade3635b6225 999999, fine_ff808181927f0e7b0192ade3635b6225 1000000, fine_ff808181927f0e7b0192ade3635b6225 3000000, fine_ff808181927f0e7b0192ade3635b6225 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文
第二十一条　上级行政机关责令行政复议机关受理行政复议申请的，应当制发《责令受理通知书》，并将有关情况告知申请人。
行政复议机关应当自接到《责令受理通知书》之日起五个工作日内受理行政复议申请。
期限余量 · 「自接到《责令受理通知书》之日起五个工作日内」
-/
def left_4028abcc612777930161283f5d147ed8 := remaining .workday 5
theorem rule_4028abcc612777930161283f5d147ed8 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283f5d147ed8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161283f5d147ed8 .workday 4, left_4028abcc612777930161283f5d147ed8 .workday 5, left_4028abcc612777930161283f5d147ed8 .workday 6, left_4028abcc612777930161283f5d147ed8 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文
第二十九条　行政执法监督机关对行政执法部门作出处理的，应当制发《行政执法监督意见书》。《行政执法监督意见书》的格式由省人民政府司法行政部门统一规定。
行政执法部门应当自收到《行政执法监督意见书》之日起三十个工作日内予以整改，并向行政执法监督机关报送整改情况的书面报告。
期限余量 · 「自收到《行政执法监督意见书》之日起三十个工作日内」
-/
def left_ff80808175265dd40176892232b60968 := remaining .workday 30
theorem rule_ff80808175265dd40176892232b60968 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40176892232b60968 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff80808175265dd40176892232b60968 .workday 29, left_ff80808175265dd40176892232b60968 .workday 30, left_ff80808175265dd40176892232b60968 .workday 31, left_ff80808175265dd40176892232b60968 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文
第八条　见义勇为行为发生后，有关单位或者个人应当及时向行为发生地县级公安机关书面申请确认见义勇为行为，申请确认的有效期限为一年，特殊情况不超过二年。
县级公安机关应当及时调查取证，并在接到申请确认的书面材料三十个工作日内组织有关部门评定，予以确认，并将确认结果书面通知申请人。申请人在接到书面确认结果之日起十日内，对确认结果有异议的可以向上一级公安机关申请再次确认。上一级公安机关应当在收到再次确认申请书之日起三十个工作日内将再次确认结果书面通知申请人。再次确认为终结确认。
期限余量 · 「十日内」
-/
def left_4028abcc61277793016127f0f02130b5 := remaining .day 10
theorem rule_4028abcc61277793016127f0f02130b5 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f0f02130b5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127f0f02130b5 .day 9, left_4028abcc61277793016127f0f02130b5 .day 10, left_4028abcc61277793016127f0f02130b5 .day 11, left_4028abcc61277793016127f0f02130b5 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文
第十五条　财政部门、有关部门实施财会监督，可以依法采取下列措施：
（一）调取、查阅、复制与监督事项有关的预算编制、执行、调整和决算资料，会计凭证和账簿、财务会计报告、审计报告、鉴证报告、账户信息、电子信息管理系统数据、会议纪要和问题说明，以及其他有关资料；
（二）核实与监督事项有关的现金、有价证券、实物等资产，核查与监督事项有关的生产经营、业务活动和会计核算等情况；
（三）向监督对象询问与监督事项有关的情况，制作询问笔录；
（四）经部门负责人批准，向与监督对象有经济业务往来的单位、个人查询与监督事项有关的情况，向金融机构查询监督对象的银行账户开立和存款流水等情况；
（五）在证据可能灭失、毁损或者以后难以取得的情况下，经部门负责人批准，先行登记保存，并应当在七日内及时作出处理决定；
（六）法律法规规定的其他措施。
期限余量 · 「七日内」
-/
def left_ff808181a1440bbc01a175a85bbf4ead := remaining .day 7
theorem rule_ff808181a1440bbc01a175a85bbf4ead (used : Nat) :
    (∃ r : Int, left_ff808181a1440bbc01a175a85bbf4ead .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181a1440bbc01a175a85bbf4ead .day 6, left_ff808181a1440bbc01a175a85bbf4ead .day 7, left_ff808181a1440bbc01a175a85bbf4ead .day 8, left_ff808181a1440bbc01a175a85bbf4ead .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文
第二十二条　有下列行为之一的，责令其停止使用计量器具或者限期改正，可并处二百元以上一千元以下罚款：
（一）经营者未配备和使用与其经营项目相适应的计量器具的；
（二）集贸市场主办者未设置符合规定标准、供消费者复测商品量的计量器具的；
（三）使用超过检定周期的计量器具的。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff80818185e7f9390186019210313f13 := inBand 20000 100000
theorem rule_ff80818185e7f9390186019210313f13 (fen : Nat) :
    fine_ff80818185e7f9390186019210313f13 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80818185e7f9390186019210313f13 19999, fine_ff80818185e7f9390186019210313f13 20000, fine_ff80818185e7f9390186019210313f13 100000, fine_ff80818185e7f9390186019210313f13 100001) =
    (false, true, true, false) := by decide

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文
第三十八条　违反本条例规定，不按照国家规定处理或者贮存不得向环境排放的放射性废液的，由县级以上人民政府环境保护行政主管部门责令停止违法行为，限期改正，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016127ed1d222cdb := inBand 1000000 10000000
theorem rule_4028abcc61277793016127ed1d222cdb (fen : Nat) :
    fine_4028abcc61277793016127ed1d222cdb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127ed1d222cdb 999999, fine_4028abcc61277793016127ed1d222cdb 1000000, fine_4028abcc61277793016127ed1d222cdb 10000000, fine_4028abcc61277793016127ed1d222cdb 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文
第二十八条　违反本条例第十二条第四款、第十五条、第二十三条、第二十四条、第二十六条第二款规定，有下列行为之一的，给予警告、责令改正，并处五百元以上二千元以下罚款；情节严重的，处二千元以上五千元以下罚款：
（一）擅自越过边境拦阻设施的；
（二）擅自在边境前沿地带进行测绘、勘探、电影电视拍摄和水利交通工程建设、水文监测等活动的；
（三）未经批准，擅自在国境桥梁、拦江大坝上游览和其水域上下游各一百米范围内进行捕鱼、游泳、滑冰等活动的；
（四）未经批准，擅自在界江及岸边从事砍伐树木、挖取沙石、修建堤坝、开渠引水、疏浚航道等工程作业的；
（五）变卖、藏匿、使役、宰杀或者以其他非法方式处置越界进入我国境内牲畜家禽的；
（六）从事其他危害边境秩序及安全的活动的。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081819b697249019b6dfb7fde1ef8 := inBand 200000 500000
theorem rule_ff8081819b697249019b6dfb7fde1ef8 (fen : Nat) :
    fine_ff8081819b697249019b6dfb7fde1ef8 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081819b697249019b6dfb7fde1ef8 199999, fine_ff8081819b697249019b6dfb7fde1ef8 200000, fine_ff8081819b697249019b6dfb7fde1ef8 500000, fine_ff8081819b697249019b6dfb7fde1ef8 500001) =
    (false, true, true, false) := by decide

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文
第八十四条　违反本条例第四十条第一款规定，重点排污单位不公开或者不如实公开信息的，由县级以上人民政府生态环境主管部门责令公开，处一万元以上三万元以下罚款，并予以公告。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8080816f21a161016f3b4697326c8a := inBand 1000000 3000000
theorem rule_ff8080816f21a161016f3b4697326c8a (fen : Nat) :
    fine_ff8080816f21a161016f3b4697326c8a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816f21a161016f3b4697326c8a 999999, fine_ff8080816f21a161016f3b4697326c8a 1000000, fine_ff8080816f21a161016f3b4697326c8a 3000000, fine_ff8080816f21a161016f3b4697326c8a 3000001) =
    (false, true, true, false) := by decide

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文
第三十九条　违反本条例第十四条第一款、第二款规定，不执行有关通信设施共建共享规定的，由省通信主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff8081818a1cb546018a2be114a53dd6 := inBand 5000000 10000000
theorem rule_ff8081818a1cb546018a2be114a53dd6 (fen : Nat) :
    fine_ff8081818a1cb546018a2be114a53dd6 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081818a1cb546018a2be114a53dd6 4999999, fine_ff8081818a1cb546018a2be114a53dd6 5000000, fine_ff8081818a1cb546018a2be114a53dd6 10000000, fine_ff8081818a1cb546018a2be114a53dd6 10000001) =
    (false, true, true, false) := by decide

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文
第五十一条　违反本条例，道路运输经营者不按规定维护和检测运输车辆的，由交通运输主管部门责令限期改正，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819b697220019b6de33b3e1bd1 := inBand 100000 500000
theorem rule_ff8081819b697220019b6de33b3e1bd1 (fen : Nat) :
    fine_ff8081819b697220019b6de33b3e1bd1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819b697220019b6de33b3e1bd1 99999, fine_ff8081819b697220019b6de33b3e1bd1 100000, fine_ff8081819b697220019b6de33b3e1bd1 500000, fine_ff8081819b697220019b6de33b3e1bd1 500001) =
    (false, true, true, false) := by decide

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文
第五十二条　邮政企业、快递企业应当向社会公布监督电话，接受用户监督。
用户对服务质量存在异议的，可以向邮政企业、快递企业投诉。邮政企业、快递企业应当自接到投诉之日起七日内予以处理并告知用户。
用户投诉后七日内未得到答复，或者对处理结果不满意的，可以向邮政管理部门申诉。邮政管理部门应当自接到用户申诉之日起三十日内作出答复。
期限余量 · 「自接到投诉之日起七日内」
-/
def left_ff808181927f127601941087763f5635 := remaining .day 7
theorem rule_ff808181927f127601941087763f5635 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601941087763f5635 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181927f127601941087763f5635 .day 6, left_ff808181927f127601941087763f5635 .day 7, left_ff808181927f127601941087763f5635 .day 8, left_ff808181927f127601941087763f5635 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文
第五十一条　铁路运输企业应当公开涉及铁路安全相关工程建设业务的办理渠道、流程和期限。
本条例规定应当征得铁路运输企业同意方能从事的活动，铁路运输企业应当自收到申请之日起十个工作日内书面答复；依法需要安全评估或者专家论证的，安全评估或者专家论证的时间不计算在铁路运输企业的答复时限内，铁路运输企业应当书面告知评估论证所需时间。
期限余量 · 「自收到申请之日起十个工作日内」
-/
def left_ff8081817ac3a228017ac6a7bf830d3d := remaining .workday 10
theorem rule_ff8081817ac3a228017ac6a7bf830d3d (used : Nat) :
    (∃ r : Int, left_ff8081817ac3a228017ac6a7bf830d3d .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817ac3a228017ac6a7bf830d3d .workday 9, left_ff8081817ac3a228017ac6a7bf830d3d .workday 10, left_ff8081817ac3a228017ac6a7bf830d3d .workday 11, left_ff8081817ac3a228017ac6a7bf830d3d .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文
第五十六条　违反本条例规定，未依法进行地震安全性评价，或者未按照地震安全性评价报告所确定的抗震设防要求进行抗震设防的，由县级以上地震工作主管部门责令限期改正；逾期不改正的，处三万元以上三十万元以下的罚款。
罚款区间 · 「三万元以上三十万元以下的罚款」
-/
def fine_ff8081817dc68c03017dd593934813ab := inBand 3000000 30000000
theorem rule_ff8081817dc68c03017dd593934813ab (fen : Nat) :
    fine_ff8081817dc68c03017dd593934813ab fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000 :=
  offset_iff 3000000 30000000 fen (by decide)
example : (fine_ff8081817dc68c03017dd593934813ab 2999999, fine_ff8081817dc68c03017dd593934813ab 3000000, fine_ff8081817dc68c03017dd593934813ab 30000000, fine_ff8081817dc68c03017dd593934813ab 30000001) =
    (false, true, true, false) := by decide

/- 《吉林省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a20791f51e6
原文
第二十七条　违反本条例第十六条第一项规定，未建立陆生野生动物人工繁育档案和统计制度的，由县级以上陆生野生动物保护主管部门责令限期改正；逾期不改正的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081818c24df58018c8a20791f51e6 := inBand 200000 500000
theorem rule_ff8081818c24df58018c8a20791f51e6 (fen : Nat) :
    fine_ff8081818c24df58018c8a20791f51e6 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081818c24df58018c8a20791f51e6 199999, fine_ff8081818c24df58018c8a20791f51e6 200000, fine_ff8081818c24df58018c8a20791f51e6 500000, fine_ff8081818c24df58018c8a20791f51e6 500001) =
    (false, true, true, false) := by decide

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文
第十八条　经各级人民代表大会批准的预算，自批准之日起三十日内报上一级人民代表大会常务委员会备案。
县级以上人民代表大会及其常务委员会和乡（镇）人民代表大会作出的有关预算的决议，自公布之日起三十日内报上一级人民代表大会常务委员会备案。
县级以上人民政府作出的关于预算的决定、命令以及调整财政体制等重大政策措施，自公布之日起三十日内报本级人民代表大会常务委员会备案。
期限余量 · 「自批准之日起三十日内」
-/
def left_2c90e5b9617a3e4901618841d70101c5 := remaining .day 30
theorem rule_2c90e5b9617a3e4901618841d70101c5 (used : Nat) :
    (∃ r : Int, left_2c90e5b9617a3e4901618841d70101c5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b9617a3e4901618841d70101c5 .day 29, left_2c90e5b9617a3e4901618841d70101c5 .day 30, left_2c90e5b9617a3e4901618841d70101c5 .day 31, left_2c90e5b9617a3e4901618841d70101c5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285683c715da
原文
第二十条　审判机关、检察机关、监察机关、审计机关在行使法定职权时，对制度不健全、管理不规范，存在职务犯罪隐患的单位和重大工程或者项目的主管部门，应当及时提出司法建议、检察建议、监察建议、审计建议，并向被建议单位和部门的主管机关通报。
有关单位和部门在收到司法建议、检察建议、监察建议、审计建议后，应当及时研究改进措施，并在三十日内书面向提出建议机关反馈落实情况。
期限余量 · 「三十日内」
-/
def left_4028abcc612777930161285683c715da := remaining .day 30
theorem rule_4028abcc612777930161285683c715da (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161285683c715da .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161285683c715da .day 29, left_4028abcc612777930161285683c715da .day 30, left_4028abcc612777930161285683c715da .day 31, left_4028abcc612777930161285683c715da .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文
第二十七条　县级人民政府市场监督管理部门受理食品小作坊、小餐饮店、小食杂店登记申请后，应当对申请人提交的申请材料进行审核，需要对申请材料的实质内容进行核实的，应当在五个工作日内组织现场核查。符合条件的，应当自受理之日起十个工作日内发放登记证，并向社会公布；不符合条件的，不予登记，并向申请人书面告知不予登记的理由。
期限余量 · 「自受理之日起十个工作日内」
-/
def left_ff8081817e5817ac017e753a1bce2354 := remaining .workday 10
theorem rule_ff8081817e5817ac017e753a1bce2354 (used : Nat) :
    (∃ r : Int, left_ff8081817e5817ac017e753a1bce2354 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817e5817ac017e753a1bce2354 .workday 9, left_ff8081817e5817ac017e753a1bce2354 .workday 10, left_ff8081817e5817ac017e753a1bce2354 .workday 11, left_ff8081817e5817ac017e753a1bce2354 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文
第十三条　鉴定矿泉水，应当由省人民政府地质矿产行政主管部门自受理之日起30日内组织专家鉴定委员会鉴定，并由专家鉴定委员会出具鉴定意见。
专家鉴定委员会由地质矿产、水利、卫生计生、质量技术监督、环境保护等方面的专家组成。
期限余量 · 「自受理之日起30日内」
-/
def left_4028abcc612777930161284029227fa8 := remaining .day 30
theorem rule_4028abcc612777930161284029227fa8 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284029227fa8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161284029227fa8 .day 29, left_4028abcc612777930161284029227fa8 .day 30, left_4028abcc612777930161284029227fa8 .day 31, left_4028abcc612777930161284029227fa8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文
第三十七条　违反本条例第十七条规定的，由集安市人民政府文物行政主管部门责令改正或者限期恢复原状，并处五十元以上二百元以下罚款；造成损失的，应当依法予以赔偿。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_4028abcc61277793016127d3757312a7 := inBand 5000 20000
theorem rule_4028abcc61277793016127d3757312a7 (fen : Nat) :
    fine_4028abcc61277793016127d3757312a7 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc61277793016127d3757312a7 4999, fine_4028abcc61277793016127d3757312a7 5000, fine_4028abcc61277793016127d3757312a7 20000, fine_4028abcc61277793016127d3757312a7 20001) =
    (false, true, true, false) := by decide

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文
第四十四条　违反本条例第三十条第一款规定，高速公路不能正常通行时，未及时采取有效措施的，由省人民政府交通运输主管部门责令改正，并可以处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff80818185e7f9390186018e2ea93e8f := inBand 200000 1000000
theorem rule_ff80818185e7f9390186018e2ea93e8f (fen : Nat) :
    fine_ff80818185e7f9390186018e2ea93e8f fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80818185e7f9390186018e2ea93e8f 199999, fine_ff80818185e7f9390186018e2ea93e8f 200000, fine_ff80818185e7f9390186018e2ea93e8f 1000000, fine_ff80818185e7f9390186018e2ea93e8f 1000001) =
    (false, true, true, false) := by decide

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文
第六十条　违反本条例第三十四条第五款规定，使用不符合标准的灌溉用水，由县级以上人民政府确定的监督管理部门给予警告，责令改正；造成严重后果的，对土地经营者处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff808181a1440cda01a15d7e2994743d := inBand 1000000 3000000
theorem rule_ff808181a1440cda01a15d7e2994743d (fen : Nat) :
    fine_ff808181a1440cda01a15d7e2994743d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181a1440cda01a15d7e2994743d 999999, fine_ff808181a1440cda01a15d7e2994743d 1000000, fine_ff808181a1440cda01a15d7e2994743d 3000000, fine_ff808181a1440cda01a15d7e2994743d 3000001) =
    (false, true, true, false) := by decide

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文
第四十二条　违反本条例第十六条、第十七条有关规定，未经批准进入保护区的，由保护区管理机构责令其改正，并可以根据不同情节处以二百元以上五千元以下的罚款。
罚款区间 · 「二百元以上五千元以下的罚款」
-/
def fine_ff8080816f21a161016f3b4b2a3a6d0a := inBand 20000 500000
theorem rule_ff8080816f21a161016f3b4b2a3a6d0a (fen : Nat) :
    fine_ff8080816f21a161016f3b4b2a3a6d0a fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 480000 :=
  offset_iff 20000 500000 fen (by decide)
example : (fine_ff8080816f21a161016f3b4b2a3a6d0a 19999, fine_ff8080816f21a161016f3b4b2a3a6d0a 20000, fine_ff8080816f21a161016f3b4b2a3a6d0a 500000, fine_ff8080816f21a161016f3b4b2a3a6d0a 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
