import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文
第三十条　违反本条例规定，有下列行为之一的，由管委会予以处罚：\
（一）违反第十九条第一款规定，未经管委会审核，擅自进行工程建设的，责令停止建设、限期拆除、恢复原状，对个人处二万元以上五万元以下的罚款，对单位处二十万元以上五十万元以下的罚款；\
（二）违反第二十四条第一款、第二款规定，破坏风景区游览秩序和安全制度，或者擅自进入未开发区域进行游览活动，擅自进行探险、攀岩等影响景区资源安全和人身安全的活动，由管委会责令改正；拒不改正的，可处以警告或者一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_ff8080816eb1afb8016ec0117d746a74 := inBand 100000 300000
theorem rule_ff8080816eb1afb8016ec0117d746a74 (fen : Nat) :
    fine_ff8080816eb1afb8016ec0117d746a74 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec0117d746a74 99999, fine_ff8080816eb1afb8016ec0117d746a74 100000, fine_ff8080816eb1afb8016ec0117d746a74 300000, fine_ff8080816eb1afb8016ec0117d746a74 300001) =
    (false, true, true, false) := by decide

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文
第二十七条　管理专利工作的部门应当自收到专利侵权纠纷处理请求书之日起五个工作日内作出是否立案的决定,并书面通知请求人。决定立案的，应当自立案之日起五个工作日内将请求书副本送达被请求人。被请求人应当自收到请求书副本之日起十五日内提交答辩书和相关证据。
被请求人未提交答辩书和相关证据的，不影响管理专利工作的部门对专利侵权纠纷的处理。
期限余量 · 「自收到专利侵权纠纷处理请求书之日起五个工作日内」
-/
def left_4028abcc61277793016127de6ba41d31 := remaining .workday 5
theorem rule_4028abcc61277793016127de6ba41d31 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127de6ba41d31 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127de6ba41d31 .workday 4, left_4028abcc61277793016127de6ba41d31 .workday 5, left_4028abcc61277793016127de6ba41d31 .workday 6, left_4028abcc61277793016127de6ba41d31 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文
第二十六条　经营性人力资源服务机构从事职业中介活动的，应当依法向登记注册地的设区的市或者县（市、区）人民政府人力资源社会保障行政部门申请行政许可，取得人力资源服务许可证。
设区的市或者县（市、区）人民政府人力资源社会保障行政部门应当自收到经营性人力资源服务机构从事职业中介活动的申请之日起十个工作日内依法作出行政许可决定。
期限余量 · 「自收到经营性人力资源服务机构从事职业中介活动的申请之日起十个工作日内」
-/
def left_ff8081817e5817ac017e6ff705157c09 := remaining .workday 10
theorem rule_ff8081817e5817ac017e6ff705157c09 (used : Nat) :
    (∃ r : Int, left_ff8081817e5817ac017e6ff705157c09 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817e5817ac017e6ff705157c09 .workday 9, left_ff8081817e5817ac017e6ff705157c09 .workday 10, left_ff8081817e5817ac017e6ff705157c09 .workday 11, left_ff8081817e5817ac017e6ff705157c09 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文
第七十五条　设区的市的人民代表大会常务委员会制定、调整立法规划、立法计划，应当在通过前报省人民代表大会常务委员会征求意见。省人民代表大会常务委员会法制工作委员会和有关工作委员会应当进行研究，对立法规划、立法计划项目是否符合立法权限等提出意见。
设区的市的人民代表大会常务委员会立法规划应当在每届第一年度以书面形式报省人民代表大会常务委员会，年度立法计划一般应当在每年一月底前以书面形式报省人民代表大会常务委员会，专项立法计划应当在通过之日起十日内以书面形式报省人民代表大会常务委员会。
期限余量 · 「十日内」
-/
def left_ff8081819150458d0191b188bf29607e := remaining .day 10
theorem rule_ff8081819150458d0191b188bf29607e (used : Nat) :
    (∃ r : Int, left_ff8081819150458d0191b188bf29607e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819150458d0191b188bf29607e .day 9, left_ff8081819150458d0191b188bf29607e .day 10, left_ff8081819150458d0191b188bf29607e .day 11, left_ff8081819150458d0191b188bf29607e .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文
第十七条　省人大常委会任命的"一府两院"工作人员受到党纪政纪处分或者行政处罚的，有关机关应当于处分或者处罚决定生效后十日内，将处理决定抄送任免工作机构。"一府两院"工作人员应受降级、撤职等处分的，有关机关应当及时提请省人大常委会免职或者撤职。
期限余量 · 「十日内」
-/
def left_4028abcc61277793016127dce9ff1bb0 := remaining .day 10
theorem rule_4028abcc61277793016127dce9ff1bb0 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127dce9ff1bb0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127dce9ff1bb0 .day 9, left_4028abcc61277793016127dce9ff1bb0 .day 10, left_4028abcc61277793016127dce9ff1bb0 .day 11, left_4028abcc61277793016127dce9ff1bb0 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文
第十九条　常委会组成人员对专项工作报告的审议意见，由有关工作机构在常委会会议结束后十日内，进行整理归纳，经主任会议讨论通过，以审议意见书的形式交由"一府两院"研究处理。
审议意见书应当全面反映常委会组成人员的审议意见和建议，内容主要包括对专项工作报告的总体评价、存在的主要问题、改进工作的建议和办理期限等。
对专项工作报告进行满意度测评的，测评结果应当载入审议意见书。
期限余量 · 「十日内」
-/
def left_4028abcc61277793016127df26841dfe := remaining .day 10
theorem rule_4028abcc61277793016127df26841dfe (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127df26841dfe .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127df26841dfe .day 9, left_4028abcc61277793016127df26841dfe .day 10, left_4028abcc61277793016127df26841dfe .day 11, left_4028abcc61277793016127df26841dfe .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文
第四十九条　省人民代表大会会议举行的一个月前，省人民政府有关主管部门应当就本省的上一年度国民经济和社会发展计划执行情况的主要内容与本年度国民经济和社会发展计划草案的初步方案，上一年度预算执行情况的主要内容与本年度预算草案的初步方案，向省人民代表大会财政经济委员会和有关专门委员会汇报，由财政经济委员会进行初步审查。财政经济委员会进行初步审查时，应当邀请代表参加。
财政经济委员会应当在十五日内提出初审意见，交省人民政府有关部门研究处理。有关部门应当在十日内将采纳初审意见的情况向财政经济委员会通报。
期限余量 · 「十五日内」
-/
def left_ff8081819c46fdc3019c4a2bb8cb0959 := remaining .day 15
theorem rule_ff8081819c46fdc3019c4a2bb8cb0959 (used : Nat) :
    (∃ r : Int, left_ff8081819c46fdc3019c4a2bb8cb0959 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819c46fdc3019c4a2bb8cb0959 .day 14, left_ff8081819c46fdc3019c4a2bb8cb0959 .day 15, left_ff8081819c46fdc3019c4a2bb8cb0959 .day 16, left_ff8081819c46fdc3019c4a2bb8cb0959 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文
第二十九条　人民调解委员会调解民间纠纷，一般自受理之日起30日内调解结束。
期限余量 · 「自受理之日起30日内」
-/
def left_4028abcc61277793016127c51b6a05ee := remaining .day 30
theorem rule_4028abcc61277793016127c51b6a05ee (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c51b6a05ee .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127c51b6a05ee .day 29, left_4028abcc61277793016127c51b6a05ee .day 30, left_4028abcc61277793016127c51b6a05ee .day 31, left_4028abcc61277793016127c51b6a05ee .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文
第四十一条　经营者违反本条例第九条规定，有低于成本的价格倾销行为的，由县级以上人民政府价格主管部门责令改正，没收违法所得，并处违法所得五倍以下的罚款；没有违法所得的，处十万元以上一百万元以下的罚款；情节严重的，责令停业整顿，或者由市场监督管理部门吊销营业执照。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff808181927f127601941afdb9f67646 := inBand 10000000 100000000
theorem rule_ff808181927f127601941afdb9f67646 (fen : Nat) :
    fine_ff808181927f127601941afdb9f67646 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff808181927f127601941afdb9f67646 9999999, fine_ff808181927f127601941afdb9f67646 10000000, fine_ff808181927f127601941afdb9f67646 100000000, fine_ff808181927f127601941afdb9f67646 100000001) =
    (false, true, true, false) := by decide

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文
第四十一条　违反本条例第二十四条规定，拒绝提供监督检查所必需的账簿、单据、凭证、电子数据、文件及其他资料或者提供虚假资料的，由县级以上人民政府市场监督管理部门责令改正，予以警告；逾期不改正的，可以处以二万元以上十万元以下的罚款，对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff80818187c29b140187efef432c0670 := inBand 2000000 10000000
theorem rule_ff80818187c29b140187efef432c0670 (fen : Nat) :
    fine_ff80818187c29b140187efef432c0670 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80818187c29b140187efef432c0670 1999999, fine_ff80818187c29b140187efef432c0670 2000000, fine_ff80818187c29b140187efef432c0670 10000000, fine_ff80818187c29b140187efef432c0670 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文
第十七条　侵害企业和企业经营管理者合法权益的行为不属于行政复议或者行政诉讼范围的，企业和企业经营管理者可以自行或者委托有关社会组织向有关行政主管部门举报、投诉。有关行政主管部门应当为举报、投诉者保密，并在60日内依法处理，书面答复举报、投诉者；有关行政主管部门不得拒绝受理举报、投诉，认为不属于本部门职责的，应当在接到举报、投诉之日起5日内移送其他相关部门。
前款规定的期限，法律、法规有规定的，从其规定。
期限余量 · 「5日内」
-/
def left_4028abcc61277793016127cd58140d75 := remaining .day 5
theorem rule_4028abcc61277793016127cd58140d75 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127cd58140d75 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc61277793016127cd58140d75 .day 4, left_4028abcc61277793016127cd58140d75 .day 5, left_4028abcc61277793016127cd58140d75 .day 6, left_4028abcc61277793016127cd58140d75 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文
第二十二条　职工代表大会选举及表决通过重要事项，应当采用无记名投票的方式分项表决。选举及表决事项经全体职工代表过半数通过方为有效。
职工代表大会通过的选举结果应当当场公布。
职工代表大会通过的决议、重要事项等应当形成书面材料，并在七个工作日内公布。
期限余量 · 「七个工作日内」
-/
def left_4028abcc61277793016127df31ed1e0b := remaining .workday 7
theorem rule_4028abcc61277793016127df31ed1e0b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127df31ed1e0b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_4028abcc61277793016127df31ed1e0b .workday 6, left_4028abcc61277793016127df31ed1e0b .workday 7, left_4028abcc61277793016127df31ed1e0b .workday 8, left_4028abcc61277793016127df31ed1e0b .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文
第二十三条　举报、投诉者对举报、投诉事项的处理决定不服的，可以自接到书面答复之日起10日内向上一级行政主管部门申请复查。复查机关应当自接到复查申请之日起15日内作出复查决定。
上级行政主管部门发现下级行政主管部门对举报、投诉事项的处理确有错误的，可以直接处理或者责令下级行政主管部门重新处理。
期限余量 · 「自接到书面答复之日起10日内」
-/
def left_4028abcc6127779301612841222200a8 := remaining .day 10
theorem rule_4028abcc6127779301612841222200a8 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612841222200a8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612841222200a8 .day 9, left_4028abcc6127779301612841222200a8 .day 10, left_4028abcc6127779301612841222200a8 .day 11, left_4028abcc6127779301612841222200a8 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文
第十六条　县级以上人民政府和有关部门应当优化企业开办综合服务流程，提供企业登记、公章刻制、涉税业务办理、社保登记、银行预约开户、住房公积金缴存登记等一站式集成服务。除依法需要实质审查、前置许可或者涉及金融许可外，企业开办应当在一个工作日内办结。
县级以上人民政府和有关部门应当根据国家和省有关规定，对所有涉企经营许可事项实行分类分级管理，建立清单管理制度。除法律、行政法规另有规定外，涉企经营许可事项不得作为企业登记的前置条件。
按照国家规定推进市场主体住所与经营场所分离登记改革，市场主体可以登记一个或者多个经营场所；对市场主体在住所以外开展经营活动、属于同一县级登记机关管辖的，免于设立分支机构，可以直接申请增加经营场所登记。
县级以上人民政府有关部门应当依法及时办理企业变更登记申请，不得对企业变更住所地等设置障碍。除法律、法规、规章另有规定外，企业迁移后其持有的有效许可证件不再重复办理，原许可证件到期后，可以在当前所在地相关机关办理延续或者换证手续。
期限余量 · 「一个工作日内」
-/
def left_ff808181927f127601941afee0d77653 := remaining .workday 1
theorem rule_ff808181927f127601941afee0d77653 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601941afee0d77653 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff808181927f127601941afee0d77653 .workday 0, left_ff808181927f127601941afee0d77653 .workday 1, left_ff808181927f127601941afee0d77653 .workday 2, left_ff808181927f127601941afee0d77653 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文
第四十一条　违反本条例第二十六条第一项、第二项规定，有下列情形之一的，由县级以上人民政府住房城乡建设主管部门或者县级以上人民政府确定的其他部门责令停止违法行为，限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处十万元以上五十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任：
（一）开山、采石、开矿等破坏传统格局和传统风貌的；
（二）破坏、擅自占用村庄规划、传统村落保护规划确定保留的园林绿地、河湖水系等自然景观环境要素的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181927f0e7b01966169c98d1985 := inBand 1000000 5000000
theorem rule_ff808181927f0e7b01966169c98d1985 (fen : Nat) :
    fine_ff808181927f0e7b01966169c98d1985 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f0e7b01966169c98d1985 999999, fine_ff808181927f0e7b01966169c98d1985 1000000, fine_ff808181927f0e7b01966169c98d1985 5000000, fine_ff808181927f0e7b01966169c98d1985 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文
第五十八条　企业、高等院校、科研机构和其他社会组织、个人，依照国家和省规定享受战略性新兴产业资金补助、税收减免、项目审批、人才待遇等方面优惠政策，有关人民政府或者部门拒绝执行或者拖延执行的，当事人有权向上级人民政府或者有关部门投诉。
收到投诉的人民政府或者有关部门应当自收到投诉之日起二十日内处理，并书面答复投诉人。
期限余量 · 「自收到投诉之日起二十日内」
-/
def left_4028abcc612777930161282b4dab6e48 := remaining .day 20
theorem rule_4028abcc612777930161282b4dab6e48 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282b4dab6e48 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161282b4dab6e48 .day 19, left_4028abcc612777930161282b4dab6e48 .day 20, left_4028abcc612777930161282b4dab6e48 .day 21, left_4028abcc612777930161282b4dab6e48 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文
第三十条　县级以上人民政府台湾事务办事机构或者其他有关部门接到台湾同胞、台湾同胞投资企业的投诉后，除法律、行政法规另有规定外，应当在六十日内将处理情况回复投诉人。
对应当由政府其他有关部门处理的投诉事项，县级以上人民政府台湾事务办事机构应当在十五日内转交其他有关部门处理。其他有关部门应当按照前款规定的时限处理投诉，并在回复投诉人的同时，将处理情况书面通报同级人民政府台湾事务办事机构。
期限余量 · 「六十日内」
-/
def left_2c90e5ba6200715a0163aebf45fd6690 := remaining .day 60
theorem rule_2c90e5ba6200715a0163aebf45fd6690 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6200715a0163aebf45fd6690 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_2c90e5ba6200715a0163aebf45fd6690 .day 59, left_2c90e5ba6200715a0163aebf45fd6690 .day 60, left_2c90e5ba6200715a0163aebf45fd6690 .day 61, left_2c90e5ba6200715a0163aebf45fd6690 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文
第六十一条　违反本条例第五十五条第二款规定，非法获取、披露、出售或者以其他非法方式向他人提供所获取信息的，由公安机关责令停止违法行为，没收违法所得；对单位处十万元以上五十万元以下的罚款，对个人处一万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc61277793016127cf473f0f2b := inBand 1000000 5000000
theorem rule_4028abcc61277793016127cf473f0f2b (fen : Nat) :
    fine_4028abcc61277793016127cf473f0f2b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127cf473f0f2b 999999, fine_4028abcc61277793016127cf473f0f2b 1000000, fine_4028abcc61277793016127cf473f0f2b 5000000, fine_4028abcc61277793016127cf473f0f2b 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文
第二十二条　公证机构经审查，认为申请提供的证明材料真实、合法、充分，申请公证的事项真实、合法的，应当自受理公证申请之日起十五个工作日内出具公证书。但是，因不可抗力、补充证明材料或者需要核实有关情况的，所需时间不计算在期限内，并及时告知当事人。
期限余量 · 「自受理公证申请之日起十五个工作日内」
-/
def left_2c90e5b964fa7f8c0165121c2f380032 := remaining .workday 15
theorem rule_2c90e5b964fa7f8c0165121c2f380032 (used : Nat) :
    (∃ r : Int, left_2c90e5b964fa7f8c0165121c2f380032 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_2c90e5b964fa7f8c0165121c2f380032 .workday 14, left_2c90e5b964fa7f8c0165121c2f380032 .workday 15, left_2c90e5b964fa7f8c0165121c2f380032 .workday 16, left_2c90e5b964fa7f8c0165121c2f380032 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文
第十六条　在公路用地范围内设置非公路标志的，应当向县级以上人民政府交通运输主管部门申请，并提供申请书、设计图纸和施工方案。申请书的内容包括设置理由，标志的颜色、外廓尺寸和结构，设置地点，设置时间以及保持期限。
县级以上人民政府交通运输主管部门应当自收到申请之日起二十日内作出许可决定。在城市规划区公路用地范围内批准设置非公路标志的，县级以上人民政府交通运输主管部门应当征求城市管理主管部门的意见。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_2c90e5bb64fa831301651226c0260037 := remaining .day 20
theorem rule_2c90e5bb64fa831301651226c0260037 (used : Nat) :
    (∃ r : Int, left_2c90e5bb64fa831301651226c0260037 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5bb64fa831301651226c0260037 .day 19, left_2c90e5bb64fa831301651226c0260037 .day 20, left_2c90e5bb64fa831301651226c0260037 .day 21, left_2c90e5bb64fa831301651226c0260037 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文
第二十六条　违反本规定第八条规定，律师拒绝履行法律援助义务的，由设区的市人民政府司法行政部门给予警告，可以处二千元以上五千元以下的罚款；情节严重的，给予停止执业一个月以上三个月以下的处罚。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def fine_4028abcc612777930161284d99cf0c53 := inBand 200000 500000
theorem rule_4028abcc612777930161284d99cf0c53 (fen : Nat) :
    fine_4028abcc612777930161284d99cf0c53 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_4028abcc612777930161284d99cf0c53 199999, fine_4028abcc612777930161284d99cf0c53 200000, fine_4028abcc612777930161284d99cf0c53 500000, fine_4028abcc612777930161284d99cf0c53 500001) =
    (false, true, true, false) := by decide

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文
第六十五条　违反本条例规定，未按照要求配套建设养老服务设施，或者未经法定程序擅自改变养老服务设施建设用地用途的，由县级以上人民政府自然资源部门依法查处。
违反本条例规定，未经法定程序擅自改变养老服务设施使用性质的，由县级以上人民政府民政部门责令限期改正，给予警告；有违法所得的，没收违法所得；情节严重的，处以五千元以上三万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff808181842c261c01843da824212ea5 := inBand 500000 3000000
theorem rule_ff808181842c261c01843da824212ea5 (fen : Nat) :
    fine_ff808181842c261c01843da824212ea5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181842c261c01843da824212ea5 499999, fine_ff808181842c261c01843da824212ea5 500000, fine_ff808181842c261c01843da824212ea5 3000000, fine_ff808181842c261c01843da824212ea5 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文
第二十九条　单位和个人购置拖拉机、联合收割机，应当向住所地的县（市、区）农机监理机构申请登记。除国家规定的工本费外，登记不得收取其他费用。
农机监理机构应当自受理申请之日起五个工作日内完成登记审查工作，发放登记证书、号牌和行驶证。对申请材料不全或者其他不符合登记条件的，应当一次告知申请人需要补正的内容。
期限余量 · 「自受理申请之日起五个工作日内」
-/
def left_4028abcc6127779301612841b7790137 := remaining .workday 5
theorem rule_4028abcc6127779301612841b7790137 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612841b7790137 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc6127779301612841b7790137 .workday 4, left_4028abcc6127779301612841b7790137 .workday 5, left_4028abcc6127779301612841b7790137 .workday 6, left_4028abcc6127779301612841b7790137 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文
第三十七条　有下列行为之一的，由县级以上人民政府农业行政主管部门按照下列规定进行处罚：
（一）违反本条例第十三条规定，向农业生产者提供国家明令禁止生产或者撤销登记农药的，没收违法所得，并处违法所得一倍以上五倍以下罚款。不按照国家有关农药安全使用的规定使用农药的，责令改正；造成危害后果的，给予警告，可以并处三万元以下的罚款；
（二）违反本条例第十四条规定，不及时清除、回收难降解残膜的，责令限期清除；逾期不清除，由县级以上人民政府农业行政主管部门组织清除，所需费用由使用者承担；
（三）违反本条例第二十二条规定，向农业生产者提供不符合国家有关标准的肥料或者城市垃圾、污泥的，给予警告，或者处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8080816ecb2302016ececb3b0308ca := inBand 200000 1000000
theorem rule_ff8080816ecb2302016ececb3b0308ca (fen : Nat) :
    fine_ff8080816ecb2302016ececb3b0308ca fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8080816ecb2302016ececb3b0308ca 199999, fine_ff8080816ecb2302016ececb3b0308ca 200000, fine_ff8080816ecb2302016ececb3b0308ca 1000000, fine_ff8080816ecb2302016ececb3b0308ca 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文
第三十九条　违反本条例第十条第二款规定，擅自移动、损毁特定农产品禁止生产区标示牌的，由县级以上人民政府农业农村主管部门责令限期改正；逾期不改正的，处以二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff80808175265dd40176075111622e2c := inBand 20000 100000
theorem rule_ff80808175265dd40176075111622e2c (fen : Nat) :
    fine_ff80808175265dd40176075111622e2c fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff80808175265dd40176075111622e2c 19999, fine_ff80808175265dd40176075111622e2c 20000, fine_ff80808175265dd40176075111622e2c 100000, fine_ff80808175265dd40176075111622e2c 100001) =
    (false, true, true, false) := by decide

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文
第四十二条　违反本条例规定的行为，涉及村道的，由县级农村公路管理机构按照下列规定给予处罚：
（一）违反本条例第三十三条规定，擅自占用、挖掘村道的，责令改正，可以处二百元以上五千元以下的罚款，情节严重的，可以处五千元以上三万元以下的罚款；损坏或者擅自移动、涂改村道附属设施的，责令停止违法行为，可以处二百元以下的罚款；
（二）违反本条例第三十四条第一款规定，未经许可进行相关涉路施工活动的，责令停止违法行为，可以处五千元以上一万元以下的罚款；
（三）违反本条例第三十五条第二款规定，在村道两侧建筑控制区内新建、改建、扩建建筑物和地面构筑物的，责令限期拆除，可以处五千元以上二万元以下的罚款；
（四）违反本条例第三十六条第一款规定，超限车辆在村道上行驶的，责令停止违法行为，可以处二百元以上五千元以下的罚款，情节严重的，可以处五千元以上三万元以下的罚款；
（五）违反本条例第三十七条第一款规定，铁轮车、履带车以及其他可能损害村道路面的机具在村道上行驶的，责令停止违法行为，可以处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8080816ecb2302016ecec82c190887 := inBand 100000 500000
theorem rule_ff8080816ecb2302016ecec82c190887 (fen : Nat) :
    fine_ff8080816ecb2302016ecec82c190887 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8080816ecb2302016ecec82c190887 99999, fine_ff8080816ecb2302016ecec82c190887 100000, fine_ff8080816ecb2302016ecec82c190887 500000, fine_ff8080816ecb2302016ecec82c190887 500001) =
    (false, true, true, false) := by decide

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文
第三十一条　违反本条例第二十八条规定，承担农村能源利用工程设计、施工的单位，未经农村能源专业技术审核的，由农村能源主管部门责令限期改正，逾期不改的，处以500元以上2000元以下的罚款；未领取资质证书擅自施工的，由建设行政主管部门依法处罚。
农村能源利用工程未达到设计、施工标准或者质量要求的，承担设计、施工的单位应当采取补救措施，给用户造成损失的，应予以赔偿。
罚款区间 · 「500元以上2000元以下的罚款」
-/
def fine_4028abcc6127779301612846541d0574 := inBand 50000 200000
theorem rule_4028abcc6127779301612846541d0574 (fen : Nat) :
    fine_4028abcc6127779301612846541d0574 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc6127779301612846541d0574 49999, fine_4028abcc6127779301612846541d0574 50000, fine_4028abcc6127779301612846541d0574 200000, fine_4028abcc6127779301612846541d0574 200001) =
    (false, true, true, false) := by decide

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文
第二十五条　违反本条例第二十三条第二项规定，发现文物后藏匿不报或者拒不上交的，由含山县人民政府文物行政部门会同公安机关追缴文物；情节严重的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127cf3e7c0f22 := inBand 500000 5000000
theorem rule_4028abcc61277793016127cf3e7c0f22 (fen : Nat) :
    fine_4028abcc61277793016127cf3e7c0f22 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127cf3e7c0f22 499999, fine_4028abcc61277793016127cf3e7c0f22 500000, fine_4028abcc61277793016127cf3e7c0f22 5000000, fine_4028abcc61277793016127cf3e7c0f22 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文
第十三条　承办单位对不属于本单位职责范围的建议、批评和意见，从收到之日起七个工作日内，应当向交办机关说明情况，经同意后退回，不得延误和自行转办。
期限余量 · 「七个工作日内」
-/
def left_ff8080816eb1afb8016ec0b26a0b0a6c := remaining .workday 7
theorem rule_ff8080816eb1afb8016ec0b26a0b0a6c (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec0b26a0b0a6c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8080816eb1afb8016ec0b26a0b0a6c .workday 6, left_ff8080816eb1afb8016ec0b26a0b0a6c .workday 7, left_ff8080816eb1afb8016ec0b26a0b0a6c .workday 8, left_ff8080816eb1afb8016ec0b26a0b0a6c .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文
第二十七条　劳动人事争议案件应当自仲裁委员会受理仲裁申请之日起四十五日内结束。案情复杂需要延期的，延长期限依法不得超过十五日。
期限余量 · 「自仲裁委员会受理仲裁申请之日起四十五日内」
-/
def left_ff8081819dba0be4019dd80dda2d51c5 := remaining .day 45
theorem rule_ff8081819dba0be4019dd80dda2d51c5 (used : Nat) :
    (∃ r : Int, left_ff8081819dba0be4019dd80dda2d51c5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (left_ff8081819dba0be4019dd80dda2d51c5 .day 44, left_ff8081819dba0be4019dd80dda2d51c5 .day 45, left_ff8081819dba0be4019dd80dda2d51c5 .day 46, left_ff8081819dba0be4019dd80dda2d51c5 .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文
第四十一条　工程项目的劳动安全卫生设施未经审查、验收，或者经审查、验收不合格而擅自施工、投产的，劳动行政部门应当责令其限期改正；逾期不改的，处以3000元以上10000元以下的罚款，可提请县级以上人民政府决定停产整顿，并追究有关领导和责任人的责任。
罚款区间 · 「3000元以上10000元以下的罚款」
-/
def fine_4028abcc612777930161283d6d9c7ce9 := inBand 300000 1000000
theorem rule_4028abcc612777930161283d6d9c7ce9 (fen : Nat) :
    fine_4028abcc612777930161283d6d9c7ce9 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (fine_4028abcc612777930161283d6d9c7ce9 299999, fine_4028abcc612777930161283d6d9c7ce9 300000, fine_4028abcc612777930161283d6d9c7ce9 1000000, fine_4028abcc612777930161283d6d9c7ce9 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文
第二十条　挪用、侵占或者贪污捐赠款物，未构成犯罪的，由县级以上人民政府有关部门责令退还所用、所得款物，并处以五千元以上二万元以下罚款；对直接负责的主管人员和其他直接责任人员依法处理。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808181927f0e7b0194d9fcae3a7330 := inBand 500000 2000000
theorem rule_ff808181927f0e7b0194d9fcae3a7330 (fen : Nat) :
    fine_ff808181927f0e7b0194d9fcae3a7330 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181927f0e7b0194d9fcae3a7330 499999, fine_ff808181927f0e7b0194d9fcae3a7330 500000, fine_ff808181927f0e7b0194d9fcae3a7330 2000000, fine_ff808181927f0e7b0194d9fcae3a7330 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文
第三十四条　经营者违反本条例第十五条规定进行有奖销售的，由监督检查部门责令停止违法行为，并可根据情节处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_4028abcc6127779301612844764903e0 := inBand 1000000 10000000
theorem rule_4028abcc6127779301612844764903e0 (fen : Nat) :
    fine_4028abcc6127779301612844764903e0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612844764903e0 999999, fine_4028abcc6127779301612844764903e0 1000000, fine_4028abcc6127779301612844764903e0 10000000, fine_4028abcc6127779301612844764903e0 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文
第二十六条　违反本条例第二十四条第一款规定，设计单位对建筑工程设计使用实心粘土砖，或者对城市规划区内建筑工程设计使用空心粘土砖的，由县级以上人民政府城市管理部门或者墙体材料主管部门责令改正，处十万元以上三十万元以下的罚款。
违反本条例第二十四条第二款规定，施工单位未按照施工图设计文件要求使用墙体材料的，按照国务院《建设工程质量管理条例》等有关法律法规规定处罚。
违反本条例第二十四条第三款规定，建设单位要求设计单位设计、施工单位使用实心粘土砖或者空心粘土砖的，由县级以上人民政府城市管理部门或者墙体材料主管部门责令改正，处二十万元以上五十万元以下的罚款。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def fine_ff80808171e9e18101724fe51386674f := inBand 20000000 50000000
theorem rule_ff80808171e9e18101724fe51386674f (fen : Nat) :
    fine_ff80808171e9e18101724fe51386674f fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff80808171e9e18101724fe51386674f 19999999, fine_ff80808171e9e18101724fe51386674f 20000000, fine_ff80808171e9e18101724fe51386674f 50000000, fine_ff80808171e9e18101724fe51386674f 50000001) =
    (false, true, true, false) := by decide

/- 《安徽省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c91f0b09f8
原文
第三十条　违反本条例第二十三条第二款规定，擅自处理未经林业、城市绿化行政主管部门确认死亡的古树名木的，由县级以上人民政府林业、城市绿化行政主管部门没收违法所得，每株处以2000元以上1万元以下的罚款。
罚款区间 · 「2000元以上1万元以下的罚款」
-/
def fine_4028abcc61277793016127c91f0b09f8 := inBand 200000 1000000
theorem rule_4028abcc61277793016127c91f0b09f8 (fen : Nat) :
    fine_4028abcc61277793016127c91f0b09f8 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127c91f0b09f8 199999, fine_4028abcc61277793016127c91f0b09f8 200000, fine_4028abcc61277793016127c91f0b09f8 1000000, fine_4028abcc61277793016127c91f0b09f8 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文
第十三条　《司法鉴定许可证》自发证之日起五年内有效；有效期届满需要延续的，应当在届满三十日前向省人民政府司法行政部门申请。省人民政府司法行政部门应当自收到申请之日起二十日内办结，并书面通知申请人。
《司法鉴定许可证》不得涂改、出借、出租、转让。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_4028abcc61277793016128221ae363fa := remaining .day 20
theorem rule_4028abcc61277793016128221ae363fa (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128221ae363fa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016128221ae363fa .day 19, left_4028abcc61277793016128221ae363fa .day 20, left_4028abcc61277793016128221ae363fa .day 21, left_4028abcc61277793016128221ae363fa .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文
第十六条　常务委员会可以举行分组会议、联组会议或者全体会议对监督议题进行审议。
常务委员会组成人员提出的审议意见，由有关专门委员会或者常务委员会工作机构归纳整理。
归纳整理后的审议意见，经主任会议讨论通过后七个工作日内，连同有关执法检查报告等材料，由常务委员会办事机构交由有关国家机关研究处理。必要时，可以召开审议意见交办会。
常务委员会组成人员在审议监督议题时，对有关国家机关工作人员履职情况提出的意见，由常务委员会办事机构抄送有关部门。
期限余量 · 「七个工作日内」
-/
def left_ff80818199e72d6e0199f0cc232d24ea := remaining .workday 7
theorem rule_ff80818199e72d6e0199f0cc232d24ea (used : Nat) :
    (∃ r : Int, left_ff80818199e72d6e0199f0cc232d24ea .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80818199e72d6e0199f0cc232d24ea .workday 6, left_ff80818199e72d6e0199f0cc232d24ea .workday 7, left_ff80818199e72d6e0199f0cc232d24ea .workday 8, left_ff80818199e72d6e0199f0cc232d24ea .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文
第三十五条　制定机关根据备案审查工作机构的审查意见修改、废止规范性文件的，应当自修改或者废止之日起三十日内向备案审查工作机构书面反馈有关情况，并按照本条例有关规定报送备案。
期限余量 · 「自修改或者废止之日起三十日内」
-/
def left_ff808181927f0e7b01941af7c8a264df := remaining .day 30
theorem rule_ff808181927f0e7b01941af7c8a264df (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b01941af7c8a264df .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181927f0e7b01941af7c8a264df .day 29, left_ff808181927f0e7b01941af7c8a264df .day 30, left_ff808181927f0e7b01941af7c8a264df .day 31, left_ff808181927f0e7b01941af7c8a264df .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文
第二十七条　选举委员会应当在选举日的二十日以前，在选区或者选民小组公布选民名单、选举日期和地点。实行凭选民证参加投票选举的，应当发给选民证。
对公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉。选举委员会应在三日内作出处理决定。申诉人如果对处理决定不服，可以在选举日的五日以前向人民法院起诉，人民法院应在选举日前作出判决。人民法院的判决为最后决定。
期限余量 · 「三日内」
-/
def left_ff8081817a9a35ae017aa28875192f28 := remaining .day 3
theorem rule_ff8081817a9a35ae017aa28875192f28 (used : Nat) :
    (∃ r : Int, left_ff8081817a9a35ae017aa28875192f28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081817a9a35ae017aa28875192f28 .day 2, left_ff8081817a9a35ae017aa28875192f28 .day 3, left_ff8081817a9a35ae017aa28875192f28 .day 4, left_ff8081817a9a35ae017aa28875192f28 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文
第三十三条　受理机关接到处理申请后，应在十五日内决定是否受理。决定受理的，应当在决定受理之日起十日内将申请书副本发送对方当事人。对方当事人应在接到申请书副本之日起三十日内提交答辩文书和有关证据；逾期不提交答辩文书的，不影响作出处理决定。受理机关决定不受理的，应当在决定后十日内书面通知申请人，并说明理由。
对决定不受理的土地权属争议，上级受理机关对当事人的再次申请进行审查后，符合受理条件的，可指定受理或直接受理。
处理申请受理后，受理机关应当确定承办人员。与争议有利害关系的人员不得作为承办人。
同权属争议有利害关系的其他公民、法人或组织，经处理机关批准，可作为第三人参加。
期限余量 · 「三十日内」
-/
def left_ff8081817a388fca017a503a19dd12e0 := remaining .day 30
theorem rule_ff8081817a388fca017a503a19dd12e0 (used : Nat) :
    (∃ r : Int, left_ff8081817a388fca017a503a19dd12e0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081817a388fca017a503a19dd12e0 .day 29, left_ff8081817a388fca017a503a19dd12e0 .day 30, left_ff8081817a388fca017a503a19dd12e0 .day 31, left_ff8081817a388fca017a503a19dd12e0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文
第十五条　符合下列条件的土地违法行为，县级以上人民政府自然资源主管部门应当在十个工作日内予以立案：
（一）有明确的行为人；
（二）有违反土地管理法律、法规的事实；
（三）依照土地管理法律、法规应当追究行政法律责任；
（四）属于本级本部门管辖；
（五）在追诉时效内。
违法行为轻微并及时纠正，没有造成危害后果的，可以不予立案。
期限余量 · 「十个工作日内」
-/
def left_ff8081818c24da9e018c8a13ca7f66bc := remaining .workday 10
theorem rule_ff8081818c24da9e018c8a13ca7f66bc (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018c8a13ca7f66bc .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818c24da9e018c8a13ca7f66bc .workday 9, left_ff8081818c24da9e018c8a13ca7f66bc .workday 10, left_ff8081818c24da9e018c8a13ca7f66bc .workday 11, left_ff8081818c24da9e018c8a13ca7f66bc .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文
第五十二条　违反本条例第十条规定，未经批准从事地方金融组织的业务活动的，由地方金融监督管理部门责令停止经营，没收违法所得，并处五十万元以上一百万元以下的罚款。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def fine_ff80818182fddda501831bdf905a6d1b := inBand 50000000 100000000
theorem rule_ff80818182fddda501831bdf905a6d1b (fen : Nat) :
    fine_ff80818182fddda501831bdf905a6d1b fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_ff80818182fddda501831bdf905a6d1b 49999999, fine_ff80818182fddda501831bdf905a6d1b 50000000, fine_ff80818182fddda501831bdf905a6d1b 100000000, fine_ff80818182fddda501831bdf905a6d1b 100000001) =
    (false, true, true, false) := by decide

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文
第三十八条　建设工程竣工后，建设单位应当持建设工程规划许可证、建设工程竣工核实技术报告，向县级以上人民政府城乡规划主管部门申请对建设工程是否符合规划条件和规划许可要求进行核实。
县级以上人民政府城乡规划主管部门应当自收到申请之日起三十日内予以核实；经核实不符合规划条件和规划许可要求的，书面告知申请人，并说明理由。未经核实或者经核实不符合规划条件和规划许可要求的，建设单位不得组织竣工验收。
建设单位应当在建设工程竣工验收后六个月内向城乡规划主管部门报送有关竣工验收资料。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_4028abcc61277793016127c9b6980a91 := remaining .day 30
theorem rule_4028abcc61277793016127c9b6980a91 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c9b6980a91 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127c9b6980a91 .day 29, left_4028abcc61277793016127c9b6980a91 .day 30, left_4028abcc61277793016127c9b6980a91 .day 31, left_4028abcc61277793016127c9b6980a91 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文
第三十七条　道路运输管理机构应当建立城市公共汽车客运运营服务投诉举报制度，公布投诉举报电话、通讯地址和电子邮件信箱。
乘客对城市公共汽车客运经营企业、驾驶员和乘务员违反本条例规定的行为，有权向道路运输管理机构投诉。道路运输管理机构应当自接到投诉之日起十日内进行调查处理，并将调查处理情况答复投诉人。
期限余量 · 「自接到投诉之日起十日内」
-/
def left_4028abcc61277793016127dc46081b14 := remaining .day 10
theorem rule_4028abcc61277793016127dc46081b14 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127dc46081b14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127dc46081b14 .day 9, left_4028abcc61277793016127dc46081b14 .day 10, left_4028abcc61277793016127dc46081b14 .day 11, left_4028abcc61277793016127dc46081b14 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文
第十三条　居民选举委员会应当在选举日的二十日前张榜公布登记参加选举的居民名单。采取每户派代表或者居民代表选举方式的，应当同时张榜公布户的代表或者新一届居民代表名单。
对登记参加选举的居民名单、户的代表或者新一届居民代表名单有异议的，应当自名单公布之日起五日内向居民选举委员会提出申诉，居民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
鼓励居民选举委员会运用信息化等手段为选民登记提供服务。
期限余量 · 「自名单公布之日起五日内」
-/
def left_ff8081819ff54a6401a06b3eafcf1006 := remaining .day 5
theorem rule_ff8081819ff54a6401a06b3eafcf1006 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a06b3eafcf1006 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819ff54a6401a06b3eafcf1006 .day 4, left_ff8081819ff54a6401a06b3eafcf1006 .day 5, left_ff8081819ff54a6401a06b3eafcf1006 .day 6, left_ff8081819ff54a6401a06b3eafcf1006 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文
第四十条　城市人民政府市容环境卫生行政主管部门办理本条例规定的批准、同意事项，应当公开程序，并自接到申请之日起5个工作日内作出决定；不予批准、同意的，应当书面答复申请人。
依照本条例规定，应当经城市人民政府市容环境卫生行政主管部门先予批准、同意的事项而未经批准、同意的，城市人民政府其他有关部门不得办理批准手续。
期限余量 · 「自接到申请之日起5个工作日内」
-/
def left_ff8081817a388fca017a50308b5d1269 := remaining .workday 5
theorem rule_ff8081817a388fca017a50308b5d1269 (used : Nat) :
    (∃ r : Int, left_ff8081817a388fca017a50308b5d1269 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081817a388fca017a50308b5d1269 .workday 4, left_ff8081817a388fca017a50308b5d1269 .workday 5, left_ff8081817a388fca017a50308b5d1269 .workday 6, left_ff8081817a388fca017a50308b5d1269 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceb8109e0743
原文
第十七条　建设监察主管部门查处案件时，应当自立案之日起六十日内作出决定；对重大、复杂的违法行为难以在限期内作出决定的，经本机关负责人批准可以延期，延长期不得超过六十日。
期限余量 · 「自立案之日起六十日内」
-/
def left_ff8080816ecb2302016eceb8109e0743 := remaining .day 60
theorem rule_ff8080816ecb2302016eceb8109e0743 (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016eceb8109e0743 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8080816ecb2302016eceb8109e0743 .day 59, left_ff8080816ecb2302016eceb8109e0743 .day 60, left_ff8080816ecb2302016eceb8109e0743 .day 61, left_ff8080816ecb2302016eceb8109e0743 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文
第二十四条　抵押登记部门应当对申请人的申请进行复核。凡权属清楚、证明材料合法、齐全的，应当自受理登记之日起15日内作出准予登记的书面答复。
期限余量 · 「自受理登记之日起15日内」
-/
def left_4028abcc61277793016127d132d510d9 := remaining .day 15
theorem rule_4028abcc61277793016127d132d510d9 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d132d510d9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127d132d510d9 .day 14, left_4028abcc61277793016127d132d510d9 .day 15, left_4028abcc61277793016127d132d510d9 .day 16, left_4028abcc61277793016127d132d510d9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文
第五十四条　违反本条例第四十五条第二款第一项至三项规定的，由县级以上人民政府城镇供水行政主管部门责令改正，可以处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_4028abcc61277793016127cbe37b0c2e := inBand 500000 2000000
theorem rule_4028abcc61277793016127cbe37b0c2e (fen : Nat) :
    fine_4028abcc61277793016127cbe37b0c2e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127cbe37b0c2e 499999, fine_4028abcc61277793016127cbe37b0c2e 500000, fine_4028abcc61277793016127cbe37b0c2e 2000000, fine_4028abcc61277793016127cbe37b0c2e 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文
第十三条　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，并自竣工验收合格之日起十五日内，将竣工验收情况, 按照规定报燃气管理部门备案。
燃气设施建设工程竣工验收后，建设单位应当按照国家有关档案管理的规定，收集、整理燃气设施建设工程的文件资料，建立燃气设施建设工程档案，在三个月内向所在地城建档案管理机构报送一套符合规定的建设工程档案。
燃气设施建设工程验收合格的，方可交付使用。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_2c90e5b96a292396016a66aad02d0612 := remaining .day 15
theorem rule_2c90e5b96a292396016a66aad02d0612 (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016a66aad02d0612 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5b96a292396016a66aad02d0612 .day 14, left_2c90e5b96a292396016a66aad02d0612 .day 15, left_2c90e5b96a292396016a66aad02d0612 .day 16, left_2c90e5b96a292396016a66aad02d0612 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文
第五十八条　生产经营单位违反本条例第二十八条第一款、第二款规定，有下列行为之一的，由县级以上人民政府应急管理部门或者其他负有安全生产监督管理职责的部门责令限期改正，处一万元以上三万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一万元以下的罚款：
（一）未对本单位作业的有限空间进行辨识，确定有限空间的数量、位置以及危险有害因素等基本情况，或者未建立有限空间管理台账的；
（二）未经检测或者检测不合格，进入有限空间作业的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff808181907350630190818aa4d01d3a := inBand 1000000 3000000
theorem rule_ff808181907350630190818aa4d01d3a (fen : Nat) :
    fine_ff808181907350630190818aa4d01d3a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181907350630190818aa4d01d3a 999999, fine_ff808181907350630190818aa4d01d3a 1000000, fine_ff808181907350630190818aa4d01d3a 3000000, fine_ff808181907350630190818aa4d01d3a 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文
第十九条　在宗教活动场所内改建、新建建筑物，应当经所在地县级以上宗教事务主管部门批准后，依法办理规划、建设等手续。
拟改建、新建的建筑物不影响宗教活动场所现有布局和功能的，由县级宗教事务主管部门自受理之日起二十日内，作出批准或者不予批准的决定。
拟改建、新建的建筑物改变宗教活动场所现有布局和功能的，由县级宗教事务主管部门提出意见，属于寺观教堂的，经设区的市宗教事务主管部门审核，报省宗教事务主管部门，省宗教事务主管部门应当自收到材料之日起二十日内，作出批准或者不予批准的决定；属于其他固定宗教活动处所的，报设区的市宗教事务主管部门，设区的市宗教事务主管部门应当自收到材料之日起二十日内，作出批准或者不予批准的决定。
期限余量 · 「自受理之日起二十日内」
-/
def left_ff8080816fbc57c1016fcadc4bd616f5 := remaining .day 20
theorem rule_ff8080816fbc57c1016fcadc4bd616f5 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1016fcadc4bd616f5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816fbc57c1016fcadc4bd616f5 .day 19, left_ff8080816fbc57c1016fcadc4bd616f5 .day 20, left_ff8080816fbc57c1016fcadc4bd616f5 .day 21, left_ff8080816fbc57c1016fcadc4bd616f5 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文
第十五条　出版单位应当自出版物发行之日起六十日内，向省图书馆交存正式出版物。
鼓励公民、法人和其他组织向公共图书馆捐赠有价值的正式出版物或者编印的内部资料。接受捐赠的公共图书馆应当出具捐赠凭证。
期限余量 · 「自出版物发行之日起六十日内」
-/
def left_ff8081818073c85f0180742c5c0f0bfa := remaining .day 60
theorem rule_ff8081818073c85f0180742c5c0f0bfa (used : Nat) :
    (∃ r : Int, left_ff8081818073c85f0180742c5c0f0bfa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818073c85f0180742c5c0f0bfa .day 59, left_ff8081818073c85f0180742c5c0f0bfa .day 60, left_ff8081818073c85f0180742c5c0f0bfa .day 61, left_ff8081818073c85f0180742c5c0f0bfa .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文
第四十五条　 
 农村土地承包仲裁机构应当自收到仲裁申请书之日起五日内进行审查，对符合受理条件的，作出予以受理的决定，并书面通知当事人；对不符合条件的，应当作出不予受理的决定，书面通知申请人，并说明理由。
期限余量 · 「自收到仲裁申请书之日起五日内」
-/
def left_4028abcc61277793016127c42895050e := remaining .day 5
theorem rule_4028abcc61277793016127c42895050e (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c42895050e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc61277793016127c42895050e .day 4, left_4028abcc61277793016127c42895050e .day 5, left_4028abcc61277793016127c42895050e .day 6, left_4028abcc61277793016127c42895050e .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文
第十四条　国土空间规划批准后，组织编制机关应当自收到批准文件之日起三十日内向省人民政府自然资源主管部门汇交标准数字化成果，纳入国土空间规划基础信息平台，形成全省国土空间规划一张图。
期限余量 · 「自收到批准文件之日起三十日内」
-/
def left_ff808181813cac0801814c1b815a512c := remaining .day 30
theorem rule_ff808181813cac0801814c1b815a512c (used : Nat) :
    (∃ r : Int, left_ff808181813cac0801814c1b815a512c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181813cac0801814c1b815a512c .day 29, left_ff808181813cac0801814c1b815a512c .day 30, left_ff808181813cac0801814c1b815a512c .day 31, left_ff808181813cac0801814c1b815a512c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文
第五十八条　违反本办法第三十一条规定，职业中介机构以暴力、欺诈、胁迫等方式从事职业中介活动，未构成犯罪的，由人力资源和社会保障行政部门责令改正，并可处以2000元以上1万元以下的罚款；有违法所得的，没收违法所得，并处以1万元以上3万元以下罚款；情节严重的，吊销职业介绍许可证。
罚款区间 · 「1万元以上3万元以下罚款」
-/
def fine_4028abcc61277793016127caf9c00b59 := inBand 1000000 3000000
theorem rule_4028abcc61277793016127caf9c00b59 (fen : Nat) :
    fine_4028abcc61277793016127caf9c00b59 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127caf9c00b59 999999, fine_4028abcc61277793016127caf9c00b59 1000000, fine_4028abcc61277793016127caf9c00b59 3000000, fine_4028abcc61277793016127caf9c00b59 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文
第十九条　工会应当代表职工与企业、实行企业化管理的事业单位建立平等协商制度，就劳动报酬、工作时间、休息休假、保险福利、劳动安全卫生以及职业培训等事项进行平等协商，双方在协商一致的基础上，达成集体合同草案。
工会可以代表职工与企业、实行企业化管理的事业单位就工资分配制度、工资分配形式、工资收入水平等事项进行集体协商，在协商一致的基础上，达成工资协议草案。
集体合同草案、工资协议草案应当提交职工代表大会或者职工大会审议通过，报当地劳动保障行政部门审查，并报地方总工会。劳动部门自收到集体合同文本之日起十五日内未提出异议的，集体合同即行生效。
区域性、行业性工会可以组织职工、代表职工与相应的企业组织或者企业就前款事项签订区域性或行业性的集体合同。
期限余量 · 「自收到集体合同文本之日起十五日内」
-/
def left_4028abcc612777930161283d41657cbb := remaining .day 15
theorem rule_4028abcc612777930161283d41657cbb (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283d41657cbb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161283d41657cbb .day 14, left_4028abcc612777930161283d41657cbb .day 15, left_4028abcc612777930161283d41657cbb .day 16, left_4028abcc612777930161283d41657cbb .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文
第二十七条　归侨、侨眷因私事申请出境，出入境管理机构应简化手续，提供方便，在受理后五日内办结。
归侨、侨眷因境外近亲属病危、死亡或者限期处理境外财产等特殊情况急需出境并符合出境条件的，出入境管理机构应在受理后一日内办结有关出境手续。
期限余量 · 「一日内」
-/
def left_ff808181927f0e7b0194d9fd0de1733c := remaining .day 1
theorem rule_ff808181927f0e7b0194d9fd0de1733c (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0194d9fd0de1733c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .day 1 used
example : (left_ff808181927f0e7b0194d9fd0de1733c .day 0, left_ff808181927f0e7b0194d9fd0de1733c .day 1, left_ff808181927f0e7b0194d9fd0de1733c .day 2, left_ff808181927f0e7b0194d9fd0de1733c .workday 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文
第六条　慈善组织应当依法设立，根据法律、法规以及章程的规定开展慈善活动。
设立慈善组织，应当依法向县级以上人民政府民政部门申请登记，民政部门应当自受理申请之日起三十日内作出决定。符合法定条件的，准予登记并向社会公告；不符合法定条件的，不予登记并书面说明理由。
期限余量 · 「自受理申请之日起三十日内」
-/
def left_2c90e5b967fb05d301681bab75060289 := remaining .day 30
theorem rule_2c90e5b967fb05d301681bab75060289 (used : Nat) :
    (∃ r : Int, left_2c90e5b967fb05d301681bab75060289 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b967fb05d301681bab75060289 .day 29, left_2c90e5b967fb05d301681bab75060289 .day 30, left_2c90e5b967fb05d301681bab75060289 .day 31, left_2c90e5b967fb05d301681bab75060289 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文
第三十一条　投标人或者其他利害关系人认为招标投标活动不符合《中华人民共和国招标投标法》和本办法有关规定，有权向有关行政主管部门投诉。有关行政主管部门应当自接到投诉之日起10日内调查处理，并将处理结果书面答复投诉人。
期限余量 · 「自接到投诉之日起10日内」
-/
def left_4028abcc61277793016127c4d0f205a7 := remaining .day 10
theorem rule_4028abcc61277793016127c4d0f205a7 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c4d0f205a7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127c4d0f205a7 .day 9, left_4028abcc61277793016127c4d0f205a7 .day 10, left_4028abcc61277793016127c4d0f205a7 .day 11, left_4028abcc61277793016127c4d0f205a7 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文
第十九条　在可能存在地下文物的区域，县级以上人民政府进行土地出让或者划拨前，应当由省人民政府文物行政部门组织从事考古发掘的单位进行考古调查、勘探。
进行大型基本建设工程，或者在文物保护单位的保护范围、建设控制地带内进行建设工程，未依照前款规定进行考古调查、勘探的，建设单位应当事先报请省人民政府文物行政部门组织从事考古发掘的单位在工程范围内有可能埋藏文物的地方进行考古调查、勘探。
省人民政府文物行政部门应当自接到考古调查、勘探申请之日起七日内，组织考古调查、勘探。
考古调查、勘探结束后，省人民政府文物行政部门应当在五日内将调查、勘探结果及处理意见告知建设单位。需要考古发掘的，由省人民政府文物行政部门按照国家规定组织发掘。
期限余量 · 「自接到考古调查、勘探申请之日起七日内」
-/
def left_ff8081819e48b44c019ecf5788bc0fa7 := remaining .day 7
theorem rule_ff8081819e48b44c019ecf5788bc0fa7 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b44c019ecf5788bc0fa7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff8081819e48b44c019ecf5788bc0fa7 .day 6, left_ff8081819e48b44c019ecf5788bc0fa7 .day 7, left_ff8081819e48b44c019ecf5788bc0fa7 .day 8, left_ff8081819e48b44c019ecf5788bc0fa7 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文
第十四条　地方标准应当自发布之日起六十日内，由省人民政府标准化主管部门统一报国务院标准化主管部门备案。
期限余量 · 「自发布之日起六十日内」
-/
def left_ff808181927f127601941aef65507604 := remaining .day 60
theorem rule_ff808181927f127601941aef65507604 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601941aef65507604 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808181927f127601941aef65507604 .day 59, left_ff808181927f127601941aef65507604 .day 60, left_ff808181927f127601941aef65507604 .day 61, left_ff808181927f127601941aef65507604 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文
第十五条　对采伐林木的申请，负责核发林木采伐许可证的部门应当自收到申请之日起十日内作出决定，并告知申请人。
对采伐商品林的申请，负责核发林木采伐许可证的部门应当在年森林采伐限额和年度木材生产计划内核发林木采伐许可证。
期限余量 · 「自收到申请之日起十日内」
-/
def left_ff808181927f12760194d9fc20126210 := remaining .day 10
theorem rule_ff808181927f12760194d9fc20126210 (used : Nat) :
    (∃ r : Int, left_ff808181927f12760194d9fc20126210 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f12760194d9fc20126210 .day 9, left_ff808181927f12760194d9fc20126210 .day 10, left_ff808181927f12760194d9fc20126210 .day 11, left_ff808181927f12760194d9fc20126210 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文
第十九条　当事人对婚前医学检查、遗传病诊断、产前诊断的结果有异议的，可以在接到结果之日起十五日内向所在地县级或者设区的市级母婴保健医学技术鉴定委员会书面申请技术鉴定。母婴保健医学技术鉴定委员会应当自接到鉴定申请之日起三十日内作出医学技术鉴定结论，并及时通知当事人。
期限余量 · 「自接到鉴定申请之日起三十日内」
-/
def left_ff80818188d322d50188dcebfb4a326b := remaining .day 30
theorem rule_ff80818188d322d50188dcebfb4a326b (used : Nat) :
    (∃ r : Int, left_ff80818188d322d50188dcebfb4a326b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818188d322d50188dcebfb4a326b .day 29, left_ff80818188d322d50188dcebfb4a326b .day 30, left_ff80818188d322d50188dcebfb4a326b .day 31, left_ff80818188d322d50188dcebfb4a326b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文
第四十七条　违反本办法第二十六条规定的，由县级以上人民政府水行政主管部门责令改正，或者采取其他补救措施；处一万元以上五万元以下的罚款；有违法所得的，没收违法所得。
违反本办法第二十六条规定，在长江流域未依法取得许可从事采砂活动，或者在禁止采砂区和禁止采砂期从事采砂活动的，按照《中华人民共和国长江保护法》的有关规定予以处罚。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081818073c95d018074535ec60c76 := inBand 1000000 5000000
theorem rule_ff8081818073c95d018074535ec60c76 (fen : Nat) :
    fine_ff8081818073c95d018074535ec60c76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818073c95d018074535ec60c76 999999, fine_ff8081818073c95d018074535ec60c76 1000000, fine_ff8081818073c95d018074535ec60c76 5000000, fine_ff8081818073c95d018074535ec60c76 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文
第十八条　在江河、湖泊等天然水域从事捕捞业的单位和个人，应当向捕捞作业地县级以上地方人民政府渔业行政主管部门申请领取捕捞许可证。渔业行政主管部门应当自收到申请材料之日起20日内审核决定，对符合法律规定条件的，应当依法发放捕捞许可证。
渔业行政主管部门批准发放的捕捞许可证，应当与上级人民政府渔业行政主管部门下达的捕捞限额指标相适应。
期限余量 · 「自收到申请材料之日起20日内」
-/
def left_ff8081818073c85f0180744e1e8d0d4c := remaining .day 20
theorem rule_ff8081818073c85f0180744e1e8d0d4c (used : Nat) :
    (∃ r : Int, left_ff8081818073c85f0180744e1e8d0d4c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818073c85f0180744e1e8d0d4c .day 19, left_ff8081818073c85f0180744e1e8d0d4c .day 20, left_ff8081818073c85f0180744e1e8d0d4c .day 21, left_ff8081818073c85f0180744e1e8d0d4c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文
第二十九条　违反本办法第九条第二款规定，损毁、涂改、擅自移动湿地保护标志的，由县级以上人民政府林业主管部门责令限期改正；逾期不改正的，处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff808181927f093101932d5116e51238 := inBand 50000 200000
theorem rule_ff808181927f093101932d5116e51238 (fen : Nat) :
    fine_ff808181927f093101932d5116e51238 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181927f093101932d5116e51238 49999, fine_ff808181927f093101932d5116e51238 50000, fine_ff808181927f093101932d5116e51238 200000, fine_ff808181927f093101932d5116e51238 200001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文
第二十四条　审批部门应当自收到建设项目环境影响报告书之日起六十日内，或者收到建设项目环境影响报告表之日起三十日内，作出审批决定并书面通知建设单位。依法需要进行听证、专家评审、技术评估的，所需时间不计算在审批期限内。
专家评审、技术评估期限不得超过三十日，包含建设项目环境影响报告书（表）修改时间。听证期限按照《中华人民共和国行政许可法》规定执行。
审批部门应当按照优化营商环境工作要求，优化审批流程、缩减审批时限，推行告知承诺制，加强环评服务调度和技术咨询服务，精减证明材料，推进环评信息共享。能够通过信息共享取得的证明材料，不得再要求申请人提供。
期限余量 · 「自收到建设项目环境影响报告书之日起六十日内」
-/
def left_ff8081819150415e0191b17bd22f1a1b := remaining .day 60
theorem rule_ff8081819150415e0191b17bd22f1a1b (used : Nat) :
    (∃ r : Int, left_ff8081819150415e0191b17bd22f1a1b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081819150415e0191b17bd22f1a1b .day 59, left_ff8081819150415e0191b17bd22f1a1b .day 60, left_ff8081819150415e0191b17bd22f1a1b .day 61, left_ff8081819150415e0191b17bd22f1a1b .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文
第四十四条　供电企业应当建立完善电力服务平台，向社会公布服务和投诉电话，为用户提供二十四小时用电业务咨询、故障报修、投诉受理等服务。
供电企业应当自接到投诉之日起七个工作日内提出处理意见，并答复用户。
期限余量 · 「自接到投诉之日起七个工作日内」
-/
def left_ff80818185c455590185c77fff0b0f0f := remaining .workday 7
theorem rule_ff80818185c455590185c77fff0b0f0f (used : Nat) :
    (∃ r : Int, left_ff80818185c455590185c77fff0b0f0f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80818185c455590185c77fff0b0f0f .workday 6, left_ff80818185c455590185c77fff0b0f0f .workday 7, left_ff80818185c455590185c77fff0b0f0f .workday 8, left_ff80818185c455590185c77fff0b0f0f .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文
第四十四条　矿山事故处理工作应在90日内结案，特殊情况下经市以上劳动行政主管部门同意后，可适当延长结案时间，但最迟不得超过180日。矿山事故处理结案后，应公开宣布处理结果。
期限余量 · 「90日内」
-/
def left_4028abcc612777930161283d156c7c8d := remaining .day 90
theorem rule_4028abcc612777930161283d156c7c8d (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283d156c7c8d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_4028abcc612777930161283d156c7c8d .day 89, left_4028abcc612777930161283d156c7c8d .day 90, left_4028abcc612777930161283d156c7c8d .day 91, left_4028abcc612777930161283d156c7c8d .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文
第二十一条　县级以上人民政府统计机构根据统计基本单位名录库有关资料，对按照相关统计制度符合纳入统计调查条件但尚未建立统计调查关系的统计调查对象发出统计告知书，告知统计制度主要指标涵义、应当提供的统计资料要求等。
统计调查对象应当在收到统计告知书之日起三十日内向所在辖区的统计机构提供统计资料。
期限余量 · 「三十日内」
-/
def left_ff8081819c230fa1019c4531b0884e37 := remaining .day 30
theorem rule_ff8081819c230fa1019c4531b0884e37 (used : Nat) :
    (∃ r : Int, left_ff8081819c230fa1019c4531b0884e37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819c230fa1019c4531b0884e37 .day 29, left_ff8081819c230fa1019c4531b0884e37 .day 30, left_ff8081819c230fa1019c4531b0884e37 .day 31, left_ff8081819c230fa1019c4531b0884e37 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文
第六十八条　养老机构违反本办法第三十八条规定的，由县级以上人民政府民政部门责令改正，给予警告；情节严重的，处以五千元以上三万元以下的罚款。
养老机构工作人员违反本办法规定的，依法给予处理。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_ff808181907351a50190818f829b218e := inBand 500000 3000000
theorem rule_ff808181907351a50190818f829b218e (fen : Nat) :
    fine_ff808181907351a50190818f829b218e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181907351a50190818f829b218e 499999, fine_ff808181907351a50190818f829b218e 500000, fine_ff808181907351a50190818f829b218e 3000000, fine_ff808181907351a50190818f829b218e 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文
第三十条　违反本办法第十三条的规定，通航建筑物运行单位有下列行为之一的，由县级以上人民政府交通运输主管部门责令改正；拒不改正的，处一万元以上三万元以下的罚款：
（一）未按照规定编制通航建筑物运行方案的；
（二）未履行通航建筑物管理区域内的安全运行管理、通航秩序维护、助（导）航设施设置维护和清障清淤责任，造成通航建筑物停止运行或者不能正常运行的。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff808181927f127601966164ff1a43a2 := inBand 1000000 3000000
theorem rule_ff808181927f127601966164ff1a43a2 (fen : Nat) :
    fine_ff808181927f127601966164ff1a43a2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808181927f127601966164ff1a43a2 999999, fine_ff808181927f127601966164ff1a43a2 1000000, fine_ff808181927f127601966164ff1a43a2 3000000, fine_ff808181927f127601966164ff1a43a2 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文
第七十三条　强迫机动车驾驶人违反道路交通安全法律、法规和机动车安全驾驶要求驾驶机动车，造成交通事故，尚不构成犯罪的，处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_4028abcc612777930161283dd2367d4d := inBand 100000 200000
theorem rule_4028abcc612777930161283dd2367d4d (fen : Nat) :
    fine_4028abcc612777930161283dd2367d4d fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_4028abcc612777930161283dd2367d4d 99999, fine_4028abcc612777930161283dd2367d4d 100000, fine_4028abcc612777930161283dd2367d4d 200000, fine_4028abcc612777930161283dd2367d4d 200001) =
    (false, true, true, false) := by decide

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文
第三十七条　违反本办法第十九条、第二十条第一款、第三款、第二十一条、第二十二条第一款规定，有下列猎捕省重点保护和有重要生态、科学、社会价值的陆生野生动物行为之一的，由县级以上人民政府野生动物保护主管部门或者有关保护区域管理机构按照职责分工没收猎获物、猎捕工具和违法所得，吊销狩猎证，并处猎获物价值一倍以上五倍以下的罚款；没有猎获物的，并处二千元以上一万元以下的罚款：
（一）在相关自然保护区域、禁猎（渔）区、禁猎（渔）期非法猎捕的；
（二）未取得狩猎证猎捕的；
（三）未按狩猎证规定猎捕的；
（四）使用禁用的工具、方法猎捕的。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff80808175265dd401754a21f1e11a3a := inBand 200000 1000000
theorem rule_ff80808175265dd401754a21f1e11a3a (fen : Nat) :
    fine_ff80808175265dd401754a21f1e11a3a fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80808175265dd401754a21f1e11a3a 199999, fine_ff80808175265dd401754a21f1e11a3a 200000, fine_ff80808175265dd401754a21f1e11a3a 1000000, fine_ff80808175265dd401754a21f1e11a3a 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文
第四十条　   审计机关依法作出的审计决定，自送达之日起生效。
被审计单位或者协助执行审计决定的有关部门应当自审计决定生效之日起三十日内，将审计决定的执行情况书面报告审计机关。
期限余量 · 「自审计决定生效之日起三十日内」
-/
def left_ff8080816eb1afb8016ec06c29307c2e := remaining .day 30
theorem rule_ff8080816eb1afb8016ec06c29307c2e (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec06c29307c2e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ec06c29307c2e .day 29, left_ff8080816eb1afb8016ec06c29307c2e .day 30, left_ff8080816eb1afb8016ec06c29307c2e .day 31, left_ff8080816eb1afb8016ec06c29307c2e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文
第二十二条　职工和用人单位不愿协商解决或者协商不成的，工会应当根据工会劳动法律监督委员会的调查情况和处理建议作出处理意见。作出处理意见前，工会可以征求职工代表、用人单位、企业代表组织、政府有关部门和特邀监督员的意见。
基层工会对存在违反劳动法律法规行为的用人单位，应当发出《工会劳动法律监督意见书》。用人单位应当自收到《工会劳动法律监督意见书》之日起十五个工作日内作出处理并将处理情况书面告知基层工会。
用人单位逾期不告知处理情况或者无正当理由拒不改正的，县级以上地方总工会可以根据同级工会劳动法律监督委员会或者基层工会提请，向同级人民政府人力资源社会保障等有关部门发出《工会劳动法律监督建议书》。
期限余量 · 「自收到《工会劳动法律监督意见书》之日起十五个工作日内」
-/
def left_ff8080816fbc57c1016fcadeb6a31728 := remaining .workday 15
theorem rule_ff8080816fbc57c1016fcadeb6a31728 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1016fcadeb6a31728 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8080816fbc57c1016fcadeb6a31728 .workday 14, left_ff8080816fbc57c1016fcadeb6a31728 .workday 15, left_ff8080816fbc57c1016fcadeb6a31728 .workday 16, left_ff8080816fbc57c1016fcadeb6a31728 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文
第四十三条　违反本条例第二十条规定，建设单位未向所在地城建档案管理机构移交符合规定的市政设施建设工程档案的，责令改正，处二万元以上十万元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081818b6b8423018b846aca9451ce := inBand 2000000 10000000
theorem rule_ff8081818b6b8423018b846aca9451ce (fen : Nat) :
    fine_ff8081818b6b8423018b846aca9451ce fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081818b6b8423018b846aca9451ce 1999999, fine_ff8081818b6b8423018b846aca9451ce 2000000, fine_ff8081818b6b8423018b846aca9451ce 10000000, fine_ff8081818b6b8423018b846aca9451ce 10000001) =
    (false, true, true, false) := by decide

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文
第四十二条　违反本条例第三十条规定，擅自开办广播电视视频点播业务的，由县级以上人民政府广播电视行政部门予以取缔，可以并处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8080816eb1afb8016ec0d6d67a1345 := inBand 1000000 3000000
theorem rule_ff8080816eb1afb8016ec0d6d67a1345 (fen : Nat) :
    fine_ff8080816eb1afb8016ec0d6d67a1345 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec0d6d67a1345 999999, fine_ff8080816eb1afb8016ec0d6d67a1345 1000000, fine_ff8080816eb1afb8016ec0d6d67a1345 3000000, fine_ff8080816eb1afb8016ec0d6d67a1345 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文
第四十九条　违反本条例第三十五条规定，未移交工程竣工图纸资料的，由有关部门责令改正，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808176f4df3701773c6faf555caf := inBand 1000000 5000000
theorem rule_ff80808176f4df3701773c6faf555caf (fen : Nat) :
    fine_ff80808176f4df3701773c6faf555caf fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808176f4df3701773c6faf555caf 999999, fine_ff80808176f4df3701773c6faf555caf 1000000, fine_ff80808176f4df3701773c6faf555caf 5000000, fine_ff80808176f4df3701773c6faf555caf 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文
第三十条　使用国有资金的建设工程的建设、设计单位违反本条例第十四条第一款规定，擅自扩大建设规模、增加建设内容、提高建设标准的，由原审批部门责令改正，对设计单位处以十万元以上二十万元以下的罚款；对建设单位直接负责的主管人员和其他直接责任人员，依法给予处分。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def fine_ff8081818073c85f01807463fc7b10bf := inBand 10000000 20000000
theorem rule_ff8081818073c85f01807463fc7b10bf (fen : Nat) :
    fine_ff8081818073c85f01807463fc7b10bf fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_ff8081818073c85f01807463fc7b10bf 9999999, fine_ff8081818073c85f01807463fc7b10bf 10000000, fine_ff8081818073c85f01807463fc7b10bf 20000000, fine_ff8081818073c85f01807463fc7b10bf 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f4b75861ca0
原文
第三十七条　有服兵役义务的公民，拒绝、逃避兵役登记的，由县级人民政府责令限期改正；逾期不改正的，由县级人民政府强制其参加兵役登记，并处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081818d170bdb018d1f4b75861ca0 := inBand 200000 1000000
theorem rule_ff8081818d170bdb018d1f4b75861ca0 (fen : Nat) :
    fine_ff8081818d170bdb018d1f4b75861ca0 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818d170bdb018d1f4b75861ca0 199999, fine_ff8081818d170bdb018d1f4b75861ca0 200000, fine_ff8081818d170bdb018d1f4b75861ca0 1000000, fine_ff8081818d170bdb018d1f4b75861ca0 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文
第十条　成立技术中介机构，应到当地工商行政管理部门注册、登记，领取营业执照，并在领取营业执照之日起三十日内报所在地人民政府科学技术行政主管部门备案。
期限余量 · 「三十日内」
-/
def left_4028abcc612777930161283b301d7a9e := remaining .day 30
theorem rule_4028abcc612777930161283b301d7a9e (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161283b301d7a9e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161283b301d7a9e .day 29, left_4028abcc612777930161283b301d7a9e .day 30, left_4028abcc612777930161283b301d7a9e .day 31, left_4028abcc612777930161283b301d7a9e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文
第三十二条　违反本条例第二十三条规定，水工程的经营者不服从县级以上人民政府水行政主管部门用水调度的，由县级以上人民政府水行政主管部门责令改正，给予警告；拒不改正的，强制执行，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081818073c95d01807457514a0cc7 := inBand 1000000 5000000
theorem rule_ff8081818073c95d01807457514a0cc7 (fen : Nat) :
    fine_ff8081818073c95d01807457514a0cc7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818073c95d01807457514a0cc7 999999, fine_ff8081818073c95d01807457514a0cc7 1000000, fine_ff8081818073c95d01807457514a0cc7 5000000, fine_ff8081818073c95d01807457514a0cc7 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807428dbf70a75
原文
第二十一条　专项督导或者综合督导结束，教育督导机构应当在六十日内向本级人民政府提交督导报告，并报上一级教育督导机构备案。教育督导机构提交督导报告前，可以采取适当方式征求被督导单位的意见。
经常性督导结束，督学应当向教育督导机构报告；发现违法违规办学行为或者危及师生生命安全等隐患，应当及时督促学校和有关部门处理。
期限余量 · 「六十日内」
-/
def left_ff8081818073c95d01807428dbf70a75 := remaining .day 60
theorem rule_ff8081818073c95d01807428dbf70a75 (used : Nat) :
    (∃ r : Int, left_ff8081818073c95d01807428dbf70a75 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818073c95d01807428dbf70a75 .day 59, left_ff8081818073c95d01807428dbf70a75 .day 60, left_ff8081818073c95d01807428dbf70a75 .day 61, left_ff8081818073c95d01807428dbf70a75 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文
第十一条　设立经营性互联网文化单位，应当向省人民政府文化行政部门提出申请。省人民政府文化行政部门应当自受理申请之日起20日内依法审查并作出是否准予许可的决定。
期限余量 · 「自受理申请之日起20日内」
-/
def left_4028abcc61277793016128472fa00645 := remaining .day 20
theorem rule_4028abcc61277793016128472fa00645 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128472fa00645 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016128472fa00645 .day 19, left_4028abcc61277793016128472fa00645 .day 20, left_4028abcc61277793016128472fa00645 .day 21, left_4028abcc61277793016128472fa00645 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文
第六十六条　旅游经营者违反本条例第四十八条第一款、第三款规定，未在其网站主页的显著位置加贴或者标明相关信息的，由履行工商行政管理职责的部门责令改正；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_4028abcc6127779301612891d3924876 := inBand 200000 1000000
theorem rule_4028abcc6127779301612891d3924876 (fen : Nat) :
    fine_4028abcc6127779301612891d3924876 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612891d3924876 199999, fine_4028abcc6127779301612891d3924876 200000, fine_4028abcc6127779301612891d3924876 1000000, fine_4028abcc6127779301612891d3924876 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文
第二十八条　销售依照《中华人民共和国无线电管理条例》规定应当取得型号核准的无线电发射设备，应当向无线电管理机构办理销售备案，接受无线电管理机构的监督检查，并自开始销售之日起十个工作日内向其注册地的无线电管理机构办理销售备案手续。
不得销售未依照《中华人民共和国无线电管理条例》规定标注型号核准代码的无线电发射设备。
期限余量 · 「自开始销售之日起十个工作日内」
-/
def left_ff8081817b5e8676017b60e6324300c1 := remaining .workday 10
theorem rule_ff8081817b5e8676017b60e6324300c1 (used : Nat) :
    (∃ r : Int, left_ff8081817b5e8676017b60e6324300c1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081817b5e8676017b60e6324300c1 .workday 9, left_ff8081817b5e8676017b60e6324300c1 .workday 10, left_ff8081817b5e8676017b60e6324300c1 .workday 11, left_ff8081817b5e8676017b60e6324300c1 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文
第十三条　村民选举委员会应当在选举日的二十日前张榜公布登记参加选举的村民名单。
对登记参加选举的村民名单有异议的，应当自名单公布之日起五日内向村民选举委员会申诉，村民选举委员会应当自收到申诉之日起三日内作出处理决定，并公布处理结果。
鼓励村民选举委员会运用信息化等手段为选民登记提供服务。
期限余量 · 「自名单公布之日起五日内」
-/
def left_ff8081819ff541ea01a06b394db24272 := remaining .day 5
theorem rule_ff8081819ff541ea01a06b394db24272 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a06b394db24272 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819ff541ea01a06b394db24272 .day 4, left_ff8081819ff541ea01a06b394db24272 .day 5, left_ff8081819ff541ea01a06b394db24272 .day 6, left_ff8081819ff541ea01a06b394db24272 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文
第二十二条　林检机构自受理之日起二十日内实施检疫。经检疫未发现林业检疫性有害生物的，发放《植物检疫证书》；发现有林业检疫性有害生物、但能彻底除害处理的，托运人应当按照林检机构的要求，在指定地点作除害处理，经检疫合格后发给《植物检疫证书》；无法除害处理的，应当停止调运。
已办理《产地检疫合格证》的，在有效期内可以凭证换取《植物检疫证书》。
期限余量 · 「自受理之日起二十日内」
-/
def left_4028abcc6127779301612827a2ed6a64 := remaining .day 20
theorem rule_4028abcc6127779301612827a2ed6a64 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612827a2ed6a64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc6127779301612827a2ed6a64 .day 19, left_4028abcc6127779301612827a2ed6a64 .day 20, left_4028abcc6127779301612827a2ed6a64 .day 21, left_4028abcc6127779301612827a2ed6a64 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文
第三十四条　林权争议处理机构应当自受理之日起七个工作日内将申请书副本送达被申请人。被申请人自收到申请书副本之日起二十日内，提交书面答复和必要材料。
与林权争议有利害关系的第三人，可以申请参加林权争议处理。林权争议处理机构发现有利害关系的第三人，应当通知其参加林权争议处理。
期限余量 · 「自受理之日起七个工作日内」
-/
def left_ff8081817a389105017a5034137d131c := remaining .workday 7
theorem rule_ff8081817a389105017a5034137d131c (used : Nat) :
    (∃ r : Int, left_ff8081817a389105017a5034137d131c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081817a389105017a5034137d131c .workday 6, left_ff8081817a389105017a5034137d131c .workday 7, left_ff8081817a389105017a5034137d131c .workday 8, left_ff8081817a389105017a5034137d131c .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文
第十三条　申请设立省级森林公园，申请人应当向省人民政府林业行政主管部门提交申请、可行性研究报告等相关材料，省人民政府林业行政主管部门批准后报省人民政府和国务院林业行政主管部门备案。
省级森林公园的批准机关应当在自接到申请材料之日起20日内，作出许可或者不予许可的决定。
期限余量 · 「自接到申请材料之日起20日内」
-/
def left_4028abcc612777930161284500890466 := remaining .day 20
theorem rule_4028abcc612777930161284500890466 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284500890466 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc612777930161284500890466 .day 19, left_4028abcc612777930161284500890466 .day 20, left_4028abcc612777930161284500890466 .day 21, left_4028abcc612777930161284500890466 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文
第三十二条　违反本条例第三十条第二款规定，项目建设单位应当进行气候可行性论证而未进行论证的，由县级以上气象主管机构责令改正；拒不改正的，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff8080816ecb2302016ecece4bba0930 := inBand 3000000 5000000
theorem rule_ff8080816ecb2302016ecece4bba0930 (fen : Nat) :
    fine_ff8080816ecb2302016ecece4bba0930 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff8080816ecb2302016ecece4bba0930 2999999, fine_ff8080816ecb2302016ecece4bba0930 3000000, fine_ff8080816ecb2302016ecece4bba0930 5000000, fine_ff8080816ecb2302016ecece4bba0930 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文
第三十二条　违反本条例第十九条第一款规定，侵占、损毁或者擅自移动气象灾害监测、预警设施的，由气象主管机构按照权限责令停止违法行为，限期恢复原状或者采取其他补救措施；情节严重的，可以并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8080816ecb2302016eced22df4098e := inBand 1000000 5000000
theorem rule_ff8080816ecb2302016eced22df4098e (fen : Nat) :
    fine_ff8080816ecb2302016eced22df4098e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816ecb2302016eced22df4098e 999999, fine_ff8080816ecb2302016eced22df4098e 1000000, fine_ff8080816ecb2302016eced22df4098e 5000000, fine_ff8080816ecb2302016eced22df4098e 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文
第四十四条　渡口经营人违反本条例第二十二条第二款规定的，由海事管理机构责令改正，处五百元以上三千元以下罚款；拒不改正的，责令停航。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_4028abcc61277793016127ca10aa0aca := inBand 50000 300000
theorem rule_4028abcc61277793016127ca10aa0aca (fen : Nat) :
    fine_4028abcc61277793016127ca10aa0aca fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_4028abcc61277793016127ca10aa0aca 49999, fine_4028abcc61277793016127ca10aa0aca 50000, fine_4028abcc61277793016127ca10aa0aca 300000, fine_4028abcc61277793016127ca10aa0aca 300001) =
    (false, true, true, false) := by decide

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文
第二十二条　水行政主管部门或者省水行政主管部门设置的水工程管理单位自受理建设方案申请之日起六十日内，应当作出同意或者不同意建设的书面决定。需经国务院水行政主管部门或者流域管理机构审批的依其规定。
期限余量 · 「自受理建设方案申请之日起六十日内」
-/
def left_ff8081818073c95d0180745981410ce2 := remaining .day 60
theorem rule_ff8081818073c95d0180745981410ce2 (used : Nat) :
    (∃ r : Int, left_ff8081818073c95d0180745981410ce2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818073c95d0180745981410ce2 .day 59, left_ff8081818073c95d0180745981410ce2 .day 60, left_ff8081818073c95d0180745981410ce2 .day 61, left_ff8081818073c95d0180745981410ce2 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文
第三十七条　 
违反本条例第二十二条规定，拒不汇交水文监测资料的，由省水文机构责令停止违法行为，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8080816eb1afb8016ec0552e2a788b := inBand 1000000 5000000
theorem rule_ff8080816eb1afb8016ec0552e2a788b (fen : Nat) :
    fine_ff8080816eb1afb8016ec0552e2a788b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec0552e2a788b 999999, fine_ff8080816eb1afb8016ec0552e2a788b 1000000, fine_ff8080816eb1afb8016ec0552e2a788b 5000000, fine_ff8080816eb1afb8016ec0552e2a788b 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文
第二十六条　从事船舶代理、水路旅客运输代理、水路货物运输代理业务，应当自工商行政管理部门准予设立登记之日起十五个工作日内，向所在地设区的市水路运输管理机构办理备案手续，并提交备案申请表、企业法人营业执照复印件、法定代表人身份证明等材料。
期限余量 · 「自工商行政管理部门准予设立登记之日起十五个工作日内」
-/
def left_4028abcc612777930161282e9f267205 := remaining .workday 15
theorem rule_4028abcc612777930161282e9f267205 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282e9f267205 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc612777930161282e9f267205 .workday 14, left_4028abcc612777930161282e9f267205 .workday 15, left_4028abcc612777930161282e9f267205 .workday 16, left_4028abcc612777930161282e9f267205 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文
第二十六条　货运源头单位违反本条例第八条第一、二项规定的，由道路运输管理机构责令改正，处一万元以上三万元以下的罚款；因货运站装载造成货运车辆超限、超载，情节严重的，由许可机关并处吊销其道路运输经营许可证。
货运源头单位违反本条例第七条第五项、第八条第三项、第四项规定，未签发装载证明，或者提供虚假装载证明，或者为未提供从业资格证的人员驾驶的货运车辆装载货物的，由道路运输管理机构责令改正，按照每辆次处一千元的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_4028abcc61277793016127dc39391b05 := inBand 1000000 3000000
theorem rule_4028abcc61277793016127dc39391b05 (fen : Nat) :
    fine_4028abcc61277793016127dc39391b05 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127dc39391b05 999999, fine_4028abcc61277793016127dc39391b05 1000000, fine_4028abcc61277793016127dc39391b05 3000000, fine_4028abcc61277793016127dc39391b05 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文
第二十五条　法律援助机构应当自作出给予法律援助决定之日起三日内依法指派或者安排法律服务机构和法律援助人员承办法律援助案件。
法律援助机构收到人民法院、人民检察院、公安机关要求指派法律援助律师的通知后，应当在三日内指派律师承办法律援助案件，并通知人民法院、人民检察院、公安机关。
期限余量 · 「自作出给予法律援助决定之日起三日内」
-/
def left_ff808181927f127601966160b0f942fa := remaining .day 3
theorem rule_ff808181927f127601966160b0f942fa (used : Nat) :
    (∃ r : Int, left_ff808181927f127601966160b0f942fa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181927f127601966160b0f942fa .day 2, left_ff808181927f127601966160b0f942fa .day 3, left_ff808181927f127601966160b0f942fa .day 4, left_ff808181927f127601966160b0f942fa .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文
第二十三条　省人民政府自然资源主管部门应当自收到测绘成果副本或者目录之日起十日内，将其移交给测绘成果保管单位。
省人民政府自然资源主管部门应当定期编制测绘地理信息成果目录，并向社会公布。
期限余量 · 「自然资源主管部门应当自收到测绘成果副本或者目录之日起十日内」
-/
def left_ff8081818f19d612018f51ee27de705e := remaining .day 10
theorem rule_ff8081818f19d612018f51ee27de705e (used : Nat) :
    (∃ r : Int, left_ff8081818f19d612018f51ee27de705e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818f19d612018f51ee27de705e .day 9, left_ff8081818f19d612018f51ee27de705e .day 10, left_ff8081818f19d612018f51ee27de705e .day 11, left_ff8081818f19d612018f51ee27de705e .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文
第二十六条　经营者通过网络、电视、电话、邮购等方式销售商品的，应当保证商品的质量、性能、规格等与广告内容相符，并按照承诺的时限提供商品。经营者未对提供商品时限作出承诺的，应当自消费者确认购买之日起三日内交寄商品，经营者与消费者对交寄时间另有约定的除外。
上门推销商品或者服务的，应当预约并征得消费者同意。
期限余量 · 「自消费者确认购买之日起三日内」
-/
def left_4028abcc6127779301612834a96f74b3 := remaining .day 3
theorem rule_4028abcc6127779301612834a96f74b3 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612834a96f74b3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612834a96f74b3 .day 2, left_4028abcc6127779301612834a96f74b3 .day 3, left_4028abcc6127779301612834a96f74b3 .day 4, left_4028abcc6127779301612834a96f74b3 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文
第二十二条　依法确定的消防安全重点单位除履行本条例第二十一条规定的职责外，还应当履行下列消防安全职责：
（一）确定消防安全管理人，组织实施本单位的消防安全管理工作；
（二）建立消防档案，确定消防安全重点部位，设置防火标志，实行严格管理；
（三）实行每日防火巡查，并建立巡查记录；
（四）对员工进行消防安全培训，管理本单位的专职消防队、志愿消防队；
（五）自行或者委托符合国家规定条件的消防技术服务机构定期开展消防安全评估，并自评估完成之日起五个工作日内将评估报告报所在地消防救援机构备案；
（六）积极应用消防远程监控、电气火灾监测、物联网技术等消防安全防范措施。
消防安全重点单位由县级以上人民政府消防救援机构确定，由应急管理部门报本级人民政府备案并向社会公布。
期限余量 · 「自评估完成之日起五个工作日内」
-/
def left_ff80818182fddabe01831becf3f46010 := remaining .workday 5
theorem rule_ff80818182fddabe01831becf3f46010 (used : Nat) :
    (∃ r : Int, left_ff80818182fddabe01831becf3f46010 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818182fddabe01831becf3f46010 .workday 4, left_ff80818182fddabe01831becf3f46010 .workday 5, left_ff80818182fddabe01831becf3f46010 .workday 6, left_ff80818182fddabe01831becf3f46010 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文
第三十八条　违反本条例规定，以拖延、围堵、滞留执法人员等方式拒绝、阻挠生态环境行政主管部门或者其他行使监督管理权的部门的监督检查，或者在接受监督检查时弄虚作假的，由县级以上人民政府生态环境行政主管部门或者其他行使监督管理权的部门责令改正，处以五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_2c90e5ba65c68cf70167ddbf68c33e78 := inBand 5000000 20000000
theorem rule_2c90e5ba65c68cf70167ddbf68c33e78 (fen : Nat) :
    fine_2c90e5ba65c68cf70167ddbf68c33e78 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167ddbf68c33e78 4999999, fine_2c90e5ba65c68cf70167ddbf68c33e78 5000000, fine_2c90e5ba65c68cf70167ddbf68c33e78 20000000, fine_2c90e5ba65c68cf70167ddbf68c33e78 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文
第四十五条　违反本条例第十二条第一款规定，擅自移动、破坏湖泊保护标志的，由县级以上人民政府水行政主管部门或者有关部门责令停止违法行为，限期恢复；情节严重的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081818073c77c018074626aaa0fe9 := inBand 200000 1000000
theorem rule_ff8081818073c77c018074626aaa0fe9 (fen : Nat) :
    fine_ff8081818073c77c018074626aaa0fe9 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818073c77c018074626aaa0fe9 199999, fine_ff8081818073c77c018074626aaa0fe9 200000, fine_ff8081818073c77c018074626aaa0fe9 1000000, fine_ff8081818073c77c018074626aaa0fe9 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文
第四十五条　违反本条例第三十一条第一款规定，易孳生病媒生物场所未按规定配备防治病媒生物设施的，由县级以上政府卫生健康部门或者有关部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8080817703add201773d6de72d46f3 := inBand 100000 1000000
theorem rule_ff8080817703add201773d6de72d46f3 (fen : Nat) :
    fine_ff8080817703add201773d6de72d46f3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080817703add201773d6de72d46f3 99999, fine_ff8080817703add201773d6de72d46f3 100000, fine_ff8080817703add201773d6de72d46f3 1000000, fine_ff8080817703add201773d6de72d46f3 1000001) =
    (false, true, true, false) := by decide

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文
第七十七条　县级人民政府住房城乡建设、城市管理、发展改革、公安、应急管理、消防救援、市场监管、生态环境、卫生健康等部门，应当加强物业管理区域内公共秩序、治安、消防、物业服务收费、环境卫生、房屋使用、小区绿化等方面的监督管理，建立违法行为投诉登记制度，并在物业管理区域内显著位置和智慧物业管理公共服务平台公布联系方式，依法处理物业管理区域内的违法行为；有关部门应当自收到投诉之日起十五日内进行调查、处理，并将调查或者处理结果答复投诉人。
期限余量 · 「自收到投诉之日起十五日内」
-/
def left_ff8081819b697220019b8be286b00da5 := remaining .day 15
theorem rule_ff8081819b697220019b8be286b00da5 (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019b8be286b00da5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819b697220019b8be286b00da5 .day 14, left_ff8081819b697220019b8be286b00da5 .day 15, left_ff8081819b697220019b8be286b00da5 .day 16, left_ff8081819b697220019b8be286b00da5 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b60efb74000c3
原文
第二十九条　特种行业经营者违反本条例，有下列情形之一的，由公安机关责令改正；情节严重的，处两百元以上五百元以下罚款；构成犯罪的，依法追究刑事责任。
（一）旅馆业经营者对零时以后滞留旅客房间的访客，未按规定登记身份信息的；
（二）公章刻制业经营者委托其他单位和个人刻制公章，或者自行留样、仿制公章的；
（三）开锁业经营者违反本条例第十九条规定的。
罚款区间 · 「两百元以上五百元以下罚款」
-/
def fine_ff8081817b5e8945017b60efb74000c3 := inBand 20000 50000
theorem rule_ff8081817b5e8945017b60efb74000c3 (fen : Nat) :
    fine_ff8081817b5e8945017b60efb74000c3 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081817b5e8945017b60efb74000c3 19999, fine_ff8081817b5e8945017b60efb74000c3 20000, fine_ff8081817b5e8945017b60efb74000c3 50000, fine_ff8081817b5e8945017b60efb74000c3 50001) =
    (false, true, true, false) := by decide

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文
第五十五条　违反本条例第四十八条第一款第一项规定，未经处理直接排放、倾倒废弃油脂和含油废物的，由城市管理部门责令改正；拒不改正的，可以处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181927f093101941afe47786812 := inBand 1000000 5000000
theorem rule_ff808181927f093101941afe47786812 (fen : Nat) :
    fine_ff808181927f093101941afe47786812 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181927f093101941afe47786812 999999, fine_ff808181927f093101941afe47786812 1000000, fine_ff808181927f093101941afe47786812 5000000, fine_ff808181927f093101941afe47786812 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文
第四十四条　违反本条例第二十三条第二项、第五项规定，未按照规定设置生活垃圾分类收集容器，或者未将分类投放的生活垃圾交由符合规定条件的生活垃圾分类收集、运输单位收集、运输的，由县级以上人民政府生活垃圾分类监督管理部门责令限期改正；逾期不改正的，处两千元以上五千元以下罚款。
罚款区间 · 「两千元以上五千元以下罚款」
-/
def fine_ff8081817dc2b0a3017dc60ac8b306b3 := inBand 200000 500000
theorem rule_ff8081817dc2b0a3017dc60ac8b306b3 (fen : Nat) :
    fine_ff8081817dc2b0a3017dc60ac8b306b3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081817dc2b0a3017dc60ac8b306b3 199999, fine_ff8081817dc2b0a3017dc60ac8b306b3 200000, fine_ff8081817dc2b0a3017dc60ac8b306b3 500000, fine_ff8081817dc2b0a3017dc60ac8b306b3 500001) =
    (false, true, true, false) := by decide

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文
第二十八条　供电企业可以依法对窃电用户中断供电。中断供电应当符合下列条件：
（一）事先通知；
（二）不影响社会公共利益，不危害社会公共安全；
（三）不影响其他用户正常用电。
窃电用户接到中断供电通知后，应当在通知限定时间内采取相应措施，防止发生重大损失和人身伤害。
窃电用户对供电企业中断供电有异议的，可以向所在地市、县（区）人民政府电力行政主管部门投诉。电力行政主管部门应当依法受理，并在3日内作出是否恢复供电的决定。
期限余量 · 「3日内」
-/
def left_4028abcc61277793016127d9e8e418d1 := remaining .day 3
theorem rule_4028abcc61277793016127d9e8e418d1 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d9e8e418d1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016127d9e8e418d1 .day 2, left_4028abcc61277793016127d9e8e418d1 .day 3, left_4028abcc61277793016127d9e8e418d1 .day 4, left_4028abcc61277793016127d9e8e418d1 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文
第十六条　电动自行车所有人姓名或者所属单位名称、联系方式、电动机等登记内容发生变更的，应当向公安机关交通管理部门申请变更登记。
已登记的电动自行车所有权发生转移的，受让人应当自车辆交付之日起三十日内向公安机关交通管理部门申请办理转移登记并提交原所有人和现所有人的身份证明。
已登记的电动自行车遗失、灭失或者不再使用的，所有人应当向公安机关交通管理部门申请办理注销登记。
电动自行车号牌损坏、遗失的，所有人应当向公安机关交通管理部门申请补办。
期限余量 · 「自车辆交付之日起三十日内」
-/
def left_ff80818185c453880185c7849bd606b7 := remaining .day 30
theorem rule_ff80818185c453880185c7849bd606b7 (used : Nat) :
    (∃ r : Int, left_ff80818185c453880185c7849bd606b7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818185c453880185c7849bd606b7 .day 29, left_ff80818185c453880185c7849bd606b7 .day 30, left_ff80818185c453880185c7849bd606b7 .day 31, left_ff80818185c453880185c7849bd606b7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文
第三十四条　 
 使用有毒有害物质屠宰、加工畜产品，或者经营该类畜产品的，由农业农村主管部门或者市场监督管理部门根据职责分工，没收该类畜产品和加工工具，并处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def fine_ff808081752b7d4301760759728f3655 := inBand 50000 100000
theorem rule_ff808081752b7d4301760759728f3655 (fen : Nat) :
    fine_ff808081752b7d4301760759728f3655 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff808081752b7d4301760759728f3655 49999, fine_ff808081752b7d4301760759728f3655 50000, fine_ff808081752b7d4301760759728f3655 100000, fine_ff808081752b7d4301760759728f3655 100001) =
    (false, true, true, false) := by decide

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文
第三十九条　采矿权人在采矿许可证有效期内或者效期届满，停办、关闭矿山的，应当自决定停办或者关闭矿山之日起30日内，按闭坑要求的规定向原发证机关申请办理采矿许可证注销登记手续。
期限余量 · 「自决定停办或者关闭矿山之日起30日内」
-/
def left_4028abcc6127779301612841bba4013c := remaining .day 30
theorem rule_4028abcc6127779301612841bba4013c (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612841bba4013c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612841bba4013c .day 29, left_4028abcc6127779301612841bba4013c .day 30, left_4028abcc6127779301612841bba4013c .day 31, left_4028abcc6127779301612841bba4013c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文
第二十九条　违反本条例第二十条第一款规定，在历史遗留的废弃矿区生态保护修复过程中，以生态保护修复名义，擅自开采矿产资源的，由县级以上人民政府自然资源主管部门责令停止违法行为，没收直接用于违法开采的工具、设备以及违法采出的矿产品，并处违法采出的矿产品市场价值三倍以上五倍以下罚款；没有采出矿产品或者违法采出的矿产品市场价值不足十万元的，并处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff8081819e48b493019ecf4a49295e9d := inBand 10000000 50000000
theorem rule_ff8081819e48b493019ecf4a49295e9d (fen : Nat) :
    fine_ff8081819e48b493019ecf4a49295e9d fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081819e48b493019ecf4a49295e9d 9999999, fine_ff8081819e48b493019ecf4a49295e9d 10000000, fine_ff8081819e48b493019ecf4a49295e9d 50000000, fine_ff8081819e48b493019ecf4a49295e9d 50000001) =
    (false, true, true, false) := by decide

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文
第三十七条　对查获的吸毒成瘾人员，由设区的市或者县级人民政府公安机关责令其接受社区戒毒。社区戒毒应当在社区戒毒人员户籍地执行；社区戒毒人员不在户籍地居住的，可以在现居住地执行。
社区戒毒人员应当自收到责令社区戒毒决定书之日起十五日内到社区戒毒执行地的乡镇人民政府或者街道办事处报到。
期限余量 · 「自收到责令社区戒毒决定书之日起十五日内」
-/
def left_4028abcc6127779301612892405448df := remaining .day 15
theorem rule_4028abcc6127779301612892405448df (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612892405448df .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc6127779301612892405448df .day 14, left_4028abcc6127779301612892405448df .day 15, left_4028abcc6127779301612892405448df .day 16, left_4028abcc6127779301612892405448df .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文
第五十二条　违反本条例第十八条第二款规定，擅自改建、扩建、迁移、拆除的旧址、遗址、纪念设施或者场所，或者擅自新建的纪念设施或者场所，属于文物、历史建筑、烈士纪念设施的，依照相关法律、法规处理；属于其他红色资源的，由有关部门责令限期改正，造成严重后果的，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff8081817dc2ae9c017dc60e3c270720 := inBand 5000000 20000000
theorem rule_ff8081817dc2ae9c017dc60e3c270720 (fen : Nat) :
    fine_ff8081817dc2ae9c017dc60e3c270720 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081817dc2ae9c017dc60e3c270720 4999999, fine_ff8081817dc2ae9c017dc60e3c270720 5000000, fine_ff8081817dc2ae9c017dc60e3c270720 20000000, fine_ff8081817dc2ae9c017dc60e3c270720 20000001) =
    (false, true, true, false) := by decide

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文
第三十七条　违反本条例第十二条规定，设计单位未按照绿色建筑标准等级要求进行工程方案设计和施工图设计的，或者施工图设计文件未包含绿色建筑设计专篇内容的，由县级以上人民政府城市管理部门责令限期改正，处十万元以上三十万元以下的罚款。
罚款区间 · 「十万元以上三十万元以下的罚款」
-/
def fine_ff8081817d2765fe017d27d8e0250358 := inBand 10000000 30000000
theorem rule_ff8081817d2765fe017d27d8e0250358 (fen : Nat) :
    fine_ff8081817d2765fe017d27d8e0250358 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff8081817d2765fe017d27d8e0250358 9999999, fine_ff8081817d2765fe017d27d8e0250358 10000000, fine_ff8081817d2765fe017d27d8e0250358 30000000, fine_ff8081817d2765fe017d27d8e0250358 30000001) =
    (false, true, true, false) := by decide

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文
第二十四条　违反本条例第八条第四项规定，自建房屋安全责任人不配合自建房屋安全隐患排查、应急处置等管理工作的，由县级以上人民政府住房城乡建设主管部门或者其他负有监督管理职责的部门责令改正；拒不改正的，处一万元以上二万元以下的罚款。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def fine_ff808181844230ec01856099b6b07071 := inBand 1000000 2000000
theorem rule_ff808181844230ec01856099b6b07071 (fen : Nat) :
    fine_ff808181844230ec01856099b6b07071 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_ff808181844230ec01856099b6b07071 999999, fine_ff808181844230ec01856099b6b07071 1000000, fine_ff808181844230ec01856099b6b07071 2000000, fine_ff808181844230ec01856099b6b07071 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文
第三十五条　违反本条例第二十六条、第二十七条规定，有下列行为之一的自然人、法人和非法人组织，由自然保护区管理机构责令改正，并可以根据不同情节处以一千元以上五千元以下的罚款：
（一）破坏或者擅自移动自然保护区界标的；
（二）在自然保护区内不服从自然保护区管理机构管理的。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081818f19d612018f51e50dca7018 := inBand 100000 500000
theorem rule_ff8081818f19d612018f51e50dca7018 (fen : Nat) :
    fine_ff8081818f19d612018f51e50dca7018 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818f19d612018f51e50dca7018 99999, fine_ff8081818f19d612018f51e50dca7018 100000, fine_ff8081818f19d612018f51e50dca7018 500000, fine_ff8081818f19d612018f51e50dca7018 500001) =
    (false, true, true, false) := by decide

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文
第十九条　建设单位因施工需要直接取用地表水或者地下水的，应当向有取水许可权的水行政主管部门申请临时取水。
县级以上人民政府水行政主管部门应当自接到临时取水申请之日起三个工作日内，作出批准或者不予批准的决定。经批准的临时取水单位应当装表计量，并缴纳水资源费。
期限余量 · 「自接到临时取水申请之日起三个工作日内」
-/
def left_ff8081818073c95d0180746099a80f3e := remaining .workday 3
theorem rule_ff8081818073c95d0180746099a80f3e (used : Nat) :
    (∃ r : Int, left_ff8081818073c95d0180746099a80f3e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818073c95d0180746099a80f3e .workday 2, left_ff8081818073c95d0180746099a80f3e .workday 3, left_ff8081818073c95d0180746099a80f3e .workday 4, left_ff8081818073c95d0180746099a80f3e .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文
第五十一条　重点用能单位违反本条例第三十五条规定，不按照要求建设能耗在线监测系统或者开展能耗在线监测的，由县级以上人民政府节能主管部门责令限期改正；逾期不改正或者没有达到整改要求的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff808081736bb19d01744c32d8c408ba := inBand 1000000 3000000
theorem rule_ff808081736bb19d01744c32d8c408ba (fen : Nat) :
    fine_ff808081736bb19d01744c32d8c408ba fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff808081736bb19d01744c32d8c408ba 999999, fine_ff808081736bb19d01744c32d8c408ba 1000000, fine_ff808081736bb19d01744c32d8c408ba 3000000, fine_ff808081736bb19d01744c32d8c408ba 3000001) =
    (false, true, true, false) := by decide

/- 《安徽省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd5e981c26
原文
第三十六条　在有钉螺地带兴建大型建设项目未经环境卫生调查即进行施工，或者在施工过程中拒绝按血防专业机构依法提出的意见采取防止钉螺扩散和灭杀钉螺措施的，由县级以上人民政府卫生行政部门责令限期改正，可以处2000元以上20000元以下罚款。
县级人民政府卫生行政部门可以作出处10000元以下罚款的决定；决定处10000元以上罚款的，须报上一级人民政府卫生行政部门批准。
罚款区间 · 「2000元以上20000元以下罚款」
-/
def fine_4028abcc61277793016127dd5e981c26 := inBand 200000 2000000
theorem rule_4028abcc61277793016127dd5e981c26 (fen : Nat) :
    fine_4028abcc61277793016127dd5e981c26 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127dd5e981c26 199999, fine_4028abcc61277793016127dd5e981c26 200000, fine_4028abcc61277793016127dd5e981c26 2000000, fine_4028abcc61277793016127dd5e981c26 2000001) =
    (false, true, true, false) := by decide

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文
第十六条　行政执法部门和被授权组织的具体行政行为有下列情形之一的，经本级人民政府授权，县级以上人民政府法制工作机构应当发出《行政执法督查书》，责成依法处理：
（一）违法要求公民、法人和其他组织履行义务；
（二）未依法履行保护公民、法人和其他组织的人身权、财产权、受教育权等法定职责；
（三）超越或者滥用法定职权、违反法定程序；
（四）具体行政行为明显不适当；
（五）违反法律、法规、规章规定作出的其他具体行政行为。
行政执法部门和被授权组织应当自收到《行政执法督查书》之日起15日内，将处理结果书面报告政府法制工作机构。
行政执法部门和被授权组织对《行政执法督查书》有异议的，可以在前款规定的时间内向政府法制工作机构提出书面意见，要求重新调查处理。
期限余量 · 「自收到《行政执法督查书》之日起15日内」
-/
def left_ff8081818d170a71018d1f51a9621991 := remaining .day 15
theorem rule_ff8081818d170a71018d1f51a9621991 (used : Nat) :
    (∃ r : Int, left_ff8081818d170a71018d1f51a9621991 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818d170a71018d1f51a9621991 .day 14, left_ff8081818d170a71018d1f51a9621991 .day 15, left_ff8081818d170a71018d1f51a9621991 .day 16, left_ff8081818d170a71018d1f51a9621991 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文
第十六条　县（市、区）平安建设工作机构对未确认为见义勇为的，应当自作出不确认决定之日起十日内以书面形式告知申报人、举荐人，并说明理由。
期限余量 · 「自作出不确认决定之日起十日内」
-/
def left_ff8081817d2768fd017d27e99c330386 := remaining .day 10
theorem rule_ff8081817d2768fd017d27e99c330386 (used : Nat) :
    (∃ r : Int, left_ff8081817d2768fd017d27e99c330386 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081817d2768fd017d27e99c330386 .day 9, left_ff8081817d2768fd017d27e99c330386 .day 10, left_ff8081817d2768fd017d27e99c330386 .day 11, left_ff8081817d2768fd017d27e99c330386 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文
第十五条　计量检定机构应当自接到受检计量器具之日起十五日内完成检定工作，确需延长的，由计量检定机构与送检单位协商确定。
经检定合格的计量器具，计量检定机构应发给检定证书、检定合格证或者加盖检定合格印；经检定不合格的计量器具，计量检定机构应当发给检定结果通知书或者注销原检定合格印、证。
期限余量 · 「自接到受检计量器具之日起十五日内」
-/
def left_ff8080816eb1afb8016ec06260477a74 := remaining .day 15
theorem rule_ff8080816eb1afb8016ec06260477a74 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec06260477a74 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816eb1afb8016ec06260477a74 .day 14, left_ff8080816eb1afb8016ec06260477a74 .day 15, left_ff8080816eb1afb8016ec06260477a74 .day 16, left_ff8080816eb1afb8016ec06260477a74 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文
第二十三条　财政部门作出的处理决定或者检查意见，监督对象应当执行，并于送达之日起三十日内将执行情况书面报告财政部门。
监督对象不服财政部门处理决定的，可以依法申请行政复议或者提起行政诉讼。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127e5be6124d5 := remaining .day 30
theorem rule_4028abcc61277793016127e5be6124d5 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e5be6124d5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e5be6124d5 .day 29, left_4028abcc61277793016127e5be6124d5 .day 30, left_4028abcc61277793016127e5be6124d5 .day 31, left_4028abcc61277793016127e5be6124d5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文
第二十三条　申请出租汽车经营资格证、车辆营运证和驾驶员客运资格证的，应当向所在地市、县人民政府交通运输主管部门提出申请，并提交符合本条例规定条件的有关材料。
交通运输主管部门应当自受理申请之日起二十日内审查完毕，作出许可或者不予许可的决定。不予许可的，应当书面通知申请人并说明理由。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8081819b697220019ba05a3de14a07 := remaining .day 20
theorem rule_ff8081819b697220019ba05a3de14a07 (used : Nat) :
    (∃ r : Int, left_ff8081819b697220019ba05a3de14a07 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819b697220019ba05a3de14a07 .day 19, left_ff8081819b697220019ba05a3de14a07 .day 20, left_ff8081819b697220019ba05a3de14a07 .day 21, left_ff8081819b697220019ba05a3de14a07 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文
第十八条　对具备国家规定通邮条件的用户，邮政企业应当自用户办理邮件投递登记手续之日起五个工作日内安排投递。对不具备通邮条件的，将邮件投递至与用户商定的邮件代收点。用户变更名称、邮件投递地址的，应当及时通知邮政企业。
期限余量 · 「自用户办理邮件投递登记手续之日起五个工作日内」
-/
def left_ff8080816ecb2302016ecef5cf160d66 := remaining .workday 5
theorem rule_ff8080816ecb2302016ecef5cf160d66 (used : Nat) :
    (∃ r : Int, left_ff8080816ecb2302016ecef5cf160d66 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8080816ecb2302016ecef5cf160d66 .workday 4, left_ff8080816ecb2302016ecef5cf160d66 .workday 5, left_ff8080816ecb2302016ecef5cf160d66 .workday 6, left_ff8080816ecb2302016ecef5cf160d66 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文
第五十五条　违反本条例第四十二条第一款规定，使用无线电台（站）以及其他仪器、装置干扰铁路运营指挥调度无线电频率正常使用的，由无线电管理部门责令改正；拒不改正的，没收产生有害干扰的设备，并处以二十万元以上五十万元以下罚款，吊销无线电台执照。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff80818182fddabe01831be4c1525fca := inBand 20000000 50000000
theorem rule_ff80818182fddabe01831be4c1525fca (fen : Nat) :
    fine_ff80818182fddabe01831be4c1525fca fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff80818182fddabe01831be4c1525fca 19999999, fine_ff80818182fddabe01831be4c1525fca 20000000, fine_ff80818182fddabe01831be4c1525fca 50000000, fine_ff80818182fddabe01831be4c1525fca 50000001) =
    (false, true, true, false) := by decide

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文
第五十五条　违反本条例第三十三条第三款规定，船舶将产生的洗涤水及残渣排放入水的，由海事管理机构责令改正，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081818a1cb3c3018a200e3c6c05a2 := inBand 1000000 5000000
theorem rule_ff8081818a1cb3c3018a200e3c6c05a2 (fen : Nat) :
    fine_ff8081818a1cb3c3018a200e3c6c05a2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818a1cb3c3018a200e3c6c05a2 999999, fine_ff8081818a1cb3c3018a200e3c6c05a2 1000000, fine_ff8081818a1cb3c3018a200e3c6c05a2 5000000, fine_ff8081818a1cb3c3018a200e3c6c05a2 5000001) =
    (false, true, true, false) := by decide

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文
第十五条　重大建设工程和可能发生严重次生灾害的建设工程，建设单位应当在项目可行性研究或者项目申请报告阶段委托具有相应资质的地震安全性评价单位开展地震安全性评价工作，并接受所在地县级以上人民政府地震工作主管部门的监督管理。
地震安全性评价单位应当将其承担的地震安全性评价项目报项目所在地县级以上人民政府地震工作主管部门备案。
其他建设工程，建设单位应当在项目可行性研究或者项目申请报告阶段向工程所在地的县级以上人民政府地震工作主管部门申请核定建设工程的抗震设防要求，地震工作主管部门应当自收到申请之日起三个工作日内，依据地震动参数区划图或者地震小区划图予以核定。
期限余量 · 「自收到申请之日起三个工作日内」
-/
def left_4028abcc6127779301612839d2d17941 := remaining .workday 3
theorem rule_4028abcc6127779301612839d2d17941 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612839d2d17941 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc6127779301612839d2d17941 .workday 2, left_4028abcc6127779301612839d2d17941 .workday 3, left_4028abcc6127779301612839d2d17941 .workday 4, left_4028abcc6127779301612839d2d17941 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文
第二十九条　用人单位应当自集体合同生效之日起十日内以书面形式向劳动者公布集体合同文本。
期限余量 · 「自集体合同生效之日起十日内」
-/
def left_4028abcc61277793016127c4e48a05b8 := remaining .day 10
theorem rule_4028abcc61277793016127c4e48a05b8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c4e48a05b8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127c4e48a05b8 .day 9, left_4028abcc61277793016127c4e48a05b8 .day 10, left_4028abcc61277793016127c4e48a05b8 .day 11, left_4028abcc61277793016127c4e48a05b8 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文
第十条　项目核准机关应当自收到核准申请之日起二十日内进行审查，作出核准或者不予核准的决定。核准决定应当向社会公布；作出不予核准决定的，应当书面说明理由。
项目核准机关核准非煤矿山项目应当采取公示、座谈、听证等方式，征求项目所在地公众代表、利害关系人的意见。征求意见所需时间不计算在前款规定期限内。
期限余量 · 「自收到核准申请之日起二十日内」
-/
def left_4028abcc61277793016127c5ce3c069c := remaining .day 20
theorem rule_4028abcc61277793016127c5ce3c069c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c5ce3c069c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127c5ce3c069c .day 19, left_4028abcc61277793016127c5ce3c069c .day 20, left_4028abcc61277793016127c5ce3c069c .day 21, left_4028abcc61277793016127c5ce3c069c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文
第十二条　县级以上人民政府文化主管部门应当将经专家评审委员会评审通过、拟列入本级代表性项目名录的项目予以公示。公示时间不得少于二十日。
公示期间，公民、法人或者其他组织可以提出异议。有关人民政府文化主管部门经过调查，认为异议成立的，应当组织专家进行复审；认为异议不成立的，应当自收到异议之日起二十日内书面告知异议人并说明理由。
县级以上人民政府文化主管部门根据专家评审委员会的审议意见和公示情况，拟定本级代表性项目名录，报本级人民政府批准、公布。代表性项目名录公布后，报上一级人民政府文化主管部门备案。
期限余量 · 「自收到异议之日起二十日内」
-/
def left_4028abcc61277793016127d8ba2617a5 := remaining .day 20
theorem rule_4028abcc61277793016127d8ba2617a5 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d8ba2617a5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127d8ba2617a5 .day 19, left_4028abcc61277793016127d8ba2617a5 .day 20, left_4028abcc61277793016127d8ba2617a5 .day 21, left_4028abcc61277793016127d8ba2617a5 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文
第三十二条　执收单位应当依法使用非税收入票据，建立健全非税收入票据领用、保管、缴销、审核等制度，保证票据安全。
非税收入票据发生灭失的，使用单位应当及时查明原因，以书面形式报告原核发票据的财政部门，并自发现之日起三日内登报或者通过政府指定网站公开声明作废。
期限余量 · 「自发现之日起三日内」
-/
def left_4028abcc6127779301612822176f63f6 := remaining .day 3
theorem rule_4028abcc6127779301612822176f63f6 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612822176f63f6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612822176f63f6 .day 2, left_4028abcc6127779301612822176f63f6 .day 3, left_4028abcc6127779301612822176f63f6 .day 4, left_4028abcc6127779301612822176f63f6 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文
第四十三条　决算经审查和批准后，各级财政部门应当自批准之日起二十日内向本级各部门批复决算，并将批复部门决算的文件抄送本级人民代表大会财政经济委员会或者预算委员会，以及常务委员会预算工作机构。
期限余量 · 「自批准之日起二十日内」
-/
def left_4028abcc61277793016128373ae676bc := remaining .day 20
theorem rule_4028abcc61277793016128373ae676bc (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128373ae676bc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016128373ae676bc .day 19, left_4028abcc61277793016128373ae676bc .day 20, left_4028abcc61277793016128373ae676bc .day 21, left_4028abcc61277793016128373ae676bc .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文
第七十条　县级以上人民政府食品安全监督管理、卫生行政、农业行政等部门应当依法确定公开食品安全政府信息具体内容，通过政府公报、政府网站、新闻发布会以及报刊、广播、电视等途径公开。
属于政府主动公开范围的信息，应当自该信息形成或者变更之日起二十个工作日内予以公开。法律、法规另有规定的，从其规定。
期限余量 · 「自该信息形成或者变更之日起二十个工作日内」
-/
def left_ff8080817208270701724fe9651426bb := remaining .workday 20
theorem rule_ff8080817208270701724fe9651426bb (used : Nat) :
    (∃ r : Int, left_ff8080817208270701724fe9651426bb .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8080817208270701724fe9651426bb .workday 19, left_ff8080817208270701724fe9651426bb .workday 20, left_ff8080817208270701724fe9651426bb .workday 21, left_ff8080817208270701724fe9651426bb .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文
第三十六条　违反本条例第十一条第三款规定，损毁或者擅自移动饮用水水源保护区地理界标、警示标志和隔离防护设施的，由县级以上人民政府确定的有关部门责令停止违法行为，限期恢复原状；情节严重的，处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_4028abcc61277793016127cb4f050ba3 := inBand 200000 1000000
theorem rule_4028abcc61277793016127cb4f050ba3 (fen : Nat) :
    fine_4028abcc61277793016127cb4f050ba3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127cb4f050ba3 199999, fine_4028abcc61277793016127cb4f050ba3 200000, fine_4028abcc61277793016127cb4f050ba3 1000000, fine_4028abcc61277793016127cb4f050ba3 1000001) =
    (false, true, true, false) := by decide

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文
第五十七条　违反本条例第二十七条第一款规定，未依法取得排污许可证排放水污染物的，由生态环境主管部门责令改正或者责令限制生产、停产整治，并处以十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8080816fbc57c1016fcad96f3616cb := inBand 10000000 100000000
theorem rule_ff8080816fbc57c1016fcad96f3616cb (fen : Nat) :
    fine_ff8080816fbc57c1016fcad96f3616cb fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8080816fbc57c1016fcad96f3616cb 9999999, fine_ff8080816fbc57c1016fcad96f3616cb 10000000, fine_ff8080816fbc57c1016fcad96f3616cb 100000000, fine_ff8080816fbc57c1016fcad96f3616cb 100000001) =
    (false, true, true, false) := by decide

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文
第三十条　违反本条例第二十一条第一款规定，经营单位和个人未按规定的地点经营的，由管委会责令改正；拒不改正的，处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8080816eb1afb8016ec01b99f76c5f := inBand 10000 50000
theorem rule_ff8080816eb1afb8016ec01b99f76c5f (fen : Nat) :
    fine_ff8080816eb1afb8016ec01b99f76c5f fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec01b99f76c5f 9999, fine_ff8080816eb1afb8016ec01b99f76c5f 10000, fine_ff8080816eb1afb8016ec01b99f76c5f 50000, fine_ff8080816eb1afb8016ec01b99f76c5f 50001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
