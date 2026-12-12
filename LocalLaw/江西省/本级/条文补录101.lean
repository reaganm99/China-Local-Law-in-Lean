import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文
第十四条　从事中医医疗活动的人员应当依照《中华人民共和国医师法》的规定，通过中医医师资格考试取得中医医师资格，并进行执业注册。
以师承方式学习中医或者经多年实践，医术确有专长的人员，由至少两名中医医师推荐，经省人民政府中医药主管部门组织实践技能和效果考核合格后，即可取得中医医师资格；按照考核内容进行执业注册后，即可在注册的执业范围内，以个人开业的方式或者在医疗机构内从事中医医疗活动。
数量下限 · 「至少两名」
-/
def check_6d8b49744c72_14 := floorMet 2
theorem rule_6d8b49744c72_14 (actual : Nat) : check_6d8b49744c72_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_6d8b49744c72_14 1, check_6d8b49744c72_14 2, check_6d8b49744c72_14 3) = (false, true, true) := by decide

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文
第四十一条　政府采购部门应当在政府采购监督管理部门指定的媒体上及时向社会公开发布采购信息，实现采购预算、采购过程、采购结果全过程信息公开，为中小企业公平参与政府采购提供指导和服务。
向中小企业预留的采购份额应当占本部门年度政府采购项目预算总额的百分之三十以上；其中，预留给小型微型企业的比例不低于百分之六十。中小企业无法提供的商品和服务除外。
比例下限 · 「不低于百分之六十」
-/
def check_b953d58365b5_41 := fractionMin 60 100
theorem rule_b953d58365b5_41 (total part : Nat) :
    check_b953d58365b5_41 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_b953d58365b5_41 100 59, check_b953d58365b5_41 100 60, check_b953d58365b5_41 100 61, check_b953d58365b5_41 0 0, check_b953d58365b5_41 100 101) =
    (false, true, true, false, false) := by decide

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文
第十一条　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。
适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当持医疗机构出具的检查证明，向学校提出申请，学校审查同意后，报当地乡镇人民政府、街道办事处或者县级人民政府教育主管部门批准。延缓入学或者休学的情形消除后，应当按照规定接受并完成义务教育。
年满周岁 · 「年满六周岁」
-/
def check_2df52d3c7884_11 := floorMet 6
theorem rule_2df52d3c7884_11 (actual : Nat) : check_2df52d3c7884_11 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_2df52d3c7884_11 5, check_2df52d3c7884_11 6, check_2df52d3c7884_11 7) = (false, true, true) := by decide

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文
第五条　乡镇人民代表大会会议一般每年举行两次。会议召开的日期由乡镇人民代表大会主席团决定，并予以公布。
遇有特殊情况，乡镇人民代表大会主席团可以决定适当提前或者推迟召开会议，并予以公布。
乡镇人民代表大会主席团认为必要，或者经过五分之一以上代表提议，可以临时召集乡镇人民代表大会会议。
乡镇人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「五分之一以上」
-/
def check_7056a9596333_5 := fractionMin 1 5
theorem rule_7056a9596333_5 (total part : Nat) :
    check_7056a9596333_5 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_7056a9596333_5 5 0, check_7056a9596333_5 5 1, check_7056a9596333_5 5 2, check_7056a9596333_5 0 0, check_7056a9596333_5 5 6) =
    (false, true, true, false, false) := by decide

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文
第十一条　乡镇人民代表大会会议进行选举和通过决议、决定，必须经全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_7056a9596333_11 := moreThanHalf
theorem rule_7056a9596333_11 (total yes : Nat) :
    check_7056a9596333_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7056a9596333_11 6 3, check_7056a9596333_11 6 4, check_7056a9596333_11 5 3, check_7056a9596333_11 5 6, check_7056a9596333_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文
第二十五条　乡镇人民代表大会主席团，在人民代表大会闭会期间，每三个月至少举行一次会议。主席团会议必须有主席团成员的过半数出席方能举行。
乡镇人民代表大会主席团根据工作需要，可以邀请乡镇人民政府和有关单位负责人列席乡镇人民代表大会主席团会议。
过半数 · 「过半数」
-/
def check_7056a9596333_25 := moreThanHalf
theorem rule_7056a9596333_25 (total yes : Nat) :
    check_7056a9596333_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7056a9596333_25 6 3, check_7056a9596333_25 6 4, check_7056a9596333_25 5 3, check_7056a9596333_25 5 6, check_7056a9596333_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862f9312205
原文
第四条　主任会议每月至少举行一次。
主任会议必须有全体组成人员的过半数出席始得举行。
过半数 · 「过半数」
-/
def check_cd2936a0c4cb_4 := moreThanHalf
theorem rule_cd2936a0c4cb_4 (total yes : Nat) :
    check_cd2936a0c4cb_4 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cd2936a0c4cb_4 6 3, check_cd2936a0c4cb_4 6 4, check_cd2936a0c4cb_4 5 3, check_cd2936a0c4cb_4 5 6, check_cd2936a0c4cb_4 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862f9312205
原文
第五条　主任会议讨论决定问题，实行民主集中制。主任会议的决定，必须由全体组成人员的过半数同意。
过半数 · 「过半数」
-/
def check_cd2936a0c4cb_5 := moreThanHalf
theorem rule_cd2936a0c4cb_5 (total yes : Nat) :
    check_cd2936a0c4cb_5 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_cd2936a0c4cb_5 6 3, check_cd2936a0c4cb_5 6 4, check_cd2936a0c4cb_5 5 3, check_cd2936a0c4cb_5 5 6, check_cd2936a0c4cb_5 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文
第二十二条　依法由省人民代表大会常务委员会任免的国家机关工作人员，提请机关应当提交任免议案并附有任免理由、任免呈报表，一般应当于会议召开的十日以前报送省人民代表大会常务委员会；在提请任免时，提请机关的负责人应当到会介绍拟任免人员的情况，听取和回答常务委员会组成人员提出的询问。常务委员会在必要时，可以要求提请机关补充被提请任免人员的有关材料；任命后，省人民代表大会常务委员会对任命的国家机关工作人员依法进行监督。
人事任免采取无记名按表决器或者投票方式表决，也可以采取其他方式表决，以获得常务委员会全体组成人员过半数赞成票通过。
过半数 · 「过半数」
-/
def check_ee171fc82013_22 := moreThanHalf
theorem rule_ee171fc82013_22 (total yes : Nat) :
    check_ee171fc82013_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ee171fc82013_22 6 3, check_ee171fc82013_22 6 4, check_ee171fc82013_22 5 3, check_ee171fc82013_22 5 6, check_ee171fc82013_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文
第三条　常务委员会会议每两个月至少举行一次。
常务委员会会议必须有常务委员会全体组成人员的过半数出席，方可举行。
常务委员会会议由常务委员会主任召集并主持。主任可以委托副主任主持会议。
过半数 · 「过半数」
-/
def check_5b9d75f7c1e4_3 := moreThanHalf
theorem rule_5b9d75f7c1e4_3 (total yes : Nat) :
    check_5b9d75f7c1e4_3 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5b9d75f7c1e4_3 6 3, check_5b9d75f7c1e4_3 6 4, check_5b9d75f7c1e4_3 5 3, check_5b9d75f7c1e4_3 5 6, check_5b9d75f7c1e4_3 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文
第五条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_c00bf9c04d49_5 := fractionMin 2 3
theorem rule_c00bf9c04d49_5 (total part : Nat) :
    check_c00bf9c04d49_5 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_c00bf9c04d49_5 3 1, check_c00bf9c04d49_5 3 2, check_c00bf9c04d49_5 3 3, check_c00bf9c04d49_5 0 0, check_c00bf9c04d49_5 3 4) =
    (false, true, true, false, false) := by decide

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文
第十一条　主席团主持省人民代表大会会议。
主席团作出决定，应当由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_c00bf9c04d49_11 := moreThanHalf
theorem rule_c00bf9c04d49_11 (total yes : Nat) :
    check_c00bf9c04d49_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c00bf9c04d49_11 6 3, check_c00bf9c04d49_11 6 4, check_c00bf9c04d49_11 5 3, check_c00bf9c04d49_11 5 6, check_c00bf9c04d49_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文
第十四条　代表团审议议案和有关报告，由代表团全体会议或者代表小组会议审议。
以代表团名义提出的质询案、罢免案和其他议案以及需要以代表团名义表达的意见，由代表团全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_c00bf9c04d49_14 := moreThanHalf
theorem rule_c00bf9c04d49_14 (total yes : Nat) :
    check_c00bf9c04d49_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c00bf9c04d49_14 6 3, check_c00bf9c04d49_14 6 4, check_c00bf9c04d49_14 5 3, check_c00bf9c04d49_14 5 6, check_c00bf9c04d49_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文
第四十条　省人民代表大会常务委员会主任、秘书长，省长，省高级人民法院院长，省人民检察院检察长的候选人数一般应多一人，进行差额选举；如果提名的候选人只有一人，也可以等额选举。省人民代表大会常务委员会副主任，副省长的候选人数应当比应选人数多一至三人，省人民代表大会常务委员会委员的候选人数应当比应选人数多十分之一至五分之一，由省人民代表大会根据应选人数在选举办法中规定具体差额数，进行差额选举。
如果提名的候选人数符合选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行选举。如果提名的候选人数超过选举办法规定的差额数，由主席团将全部候选人名单提交全体代表酝酿讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，确定正式候选人名单，进行选举。
省人民代表大会换届选举时，提名、酝酿候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_c00bf9c04d49_40 := floorMet 2
theorem rule_c00bf9c04d49_40 (actual : Nat) : check_c00bf9c04d49_40 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c00bf9c04d49_40 1, check_c00bf9c04d49_40 2, check_c00bf9c04d49_40 3) = (false, true, true) := by decide

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文
第四十三条　选举全国人民代表大会代表的候选人的名额，应多于应选代表名额五分之一至二分之一。
如果所提候选人的人数符合前款规定的差额比例，直接进行投票选举。如果所提候选人的人数超过前款规定的最高差额比例时，进行预选，根据预选时得票多少的顺序，按照省人民代表大会选举办法规定的具体差额比例，确定正式代表候选人名单，进行投票选举。
提名、酝酿代表候选人的时间不得少于两天。
数量下限 · 「不得少于两天」
-/
def check_c00bf9c04d49_43 := floorMet 2
theorem rule_c00bf9c04d49_43 (actual : Nat) : check_c00bf9c04d49_43 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c00bf9c04d49_43 1, check_c00bf9c04d49_43 2, check_c00bf9c04d49_43 3) = (false, true, true) := by decide

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文
第六十四条　省人民代表大会会议表决议案，由全体代表的过半数通过。表决结果，由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_c00bf9c04d49_64 := moreThanHalf
theorem rule_c00bf9c04d49_64 (total yes : Nat) :
    check_c00bf9c04d49_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c00bf9c04d49_64 6 3, check_c00bf9c04d49_64 6 4, check_c00bf9c04d49_64 5 3, check_c00bf9c04d49_64 5 6, check_c00bf9c04d49_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文
第十四条　会员大会或者会员代表大会是企业工会的权力机关，每年至少召开一次会议；经企业工会委员会或者三分之一以上的会员提议，可以临时召开会员大会或者会员代表大会。会员在一百人以下的企业工会应当召开会员大会。
会员代表大会的代表由会员民主选举产生，实行常任制，任期与企业本届工会委员会相同，可以连选连任。会员代表的组成应当符合工会基层组织有关规定，企业中、高层管理人员一般不得超过会员代表总数的百分之二十，女职工、青年职工、劳动模范等应当有适当比例。
比例下限 · 「三分之一以上」
-/
def check_12f2dd1ceadb_14 := fractionMin 1 3
theorem rule_12f2dd1ceadb_14 (total part : Nat) :
    check_12f2dd1ceadb_14 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 3 * part = 0 :=
  fraction_min_gap 1 3 total part
example : (check_12f2dd1ceadb_14 3 0, check_12f2dd1ceadb_14 3 1, check_12f2dd1ceadb_14 3 2, check_12f2dd1ceadb_14 0 0, check_12f2dd1ceadb_14 3 4) =
    (false, true, true, false, false) := by decide

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文
第二十二条　企业工会委员会召开会议或者组织职工活动，需要占用生产或者工作时间的，应当事先征得所在企业的同意。
企业工会的非专职委员占用生产或者工作时间参加会议或者从事工会工作的，每月不超过三个工作日，当年内可以累计使用。
数量上限 · 「不超过三个工作日」
-/
def check_12f2dd1ceadb_22 := ceilingMet 3
theorem rule_12f2dd1ceadb_22 (actual : Nat) : check_12f2dd1ceadb_22 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_12f2dd1ceadb_22 2, check_12f2dd1ceadb_22 3, check_12f2dd1ceadb_22 4) = (true, true, false) := by decide

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文
第二十六条　企业工会代表和组织职工依照法律、法规规定，通过职工（代表）大会、平等协商、集体合同、厂务公开、职工董事、职工监事和其他形式，参加本企业民主选举、民主协商、民主决策、民主管理和民主监督，保障职工民主权利的实现。
职工（代表）大会是企业民主管理的基本形式，是职工行使民主管理权利的机构。企业工会应当推动企业依法建立以职工（代表）大会为基本形式的民主管理制度。企业工会委员会是职工（代表）大会的工作机构，负责职工（代表）大会的日常工作。企业工会会员（代表）大会与职工（代表）大会应当分别行使职权，不得相互替代。
设立董事会、监事会的公司制企业的工会，应当督促企业依法建立职工董事、职工监事制度。职工董事、职工监事候选人由企业工会根据自荐、推荐情况，在充分听取职工意见的基础上提名，经职工代表大会全体代表的过半数通过方可当选，并报上一级工会组织备案。企业工会主席、副主席应当分别作为职工董事、职工监事的候选人人选。
企业应当尊重和保障职工依法享有的知情权、参与权、表达权和监督权等民主权利，支持职工参加企业管理活动。
过半数 · 「过半数」
-/
def check_12f2dd1ceadb_26 := moreThanHalf
theorem rule_12f2dd1ceadb_26 (total yes : Nat) :
    check_12f2dd1ceadb_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_12f2dd1ceadb_26 6 3, check_12f2dd1ceadb_26 6 4, check_12f2dd1ceadb_26 5 3, check_12f2dd1ceadb_26 5 6, check_12f2dd1ceadb_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文
第九条　工资集体协商的职工方代表由企业工会推荐，并经职工大会或者职工代表大会讨论通过后产生。企业尚未建立工会的，由上级工会组织企业职工民主推举，并经企业半数以上职工同意后产生。
职工方首席代表由企业工会主席担任。工会主席空缺的，首席代表由企业工会负责人担任。企业尚未建立工会的，首席代表从协商代表中民主推举产生。职工方首席代表因故不能参加协商的，可以书面委托本方其他协商代表代理。
比例下限 · 「半数以上」
-/
def check_835ef11d152a_9 := fractionMin 1 2
theorem rule_835ef11d152a_9 (total part : Nat) :
    check_835ef11d152a_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_835ef11d152a_9 2 0, check_835ef11d152a_9 2 1, check_835ef11d152a_9 2 2, check_835ef11d152a_9 0 0, check_835ef11d152a_9 2 3) =
    (false, true, true, false, false) := by decide

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文
第十六条　行政机关执法人员对企业进行检查时，不得少于两人，并应当当场出具检查通知书和行政执法证件。检查通知书应当包括下列内容：
（一）检查的法律、法规依据；
（二）检查内容；
（三）检查时限；
（四）实施检查的人员及其负责人。
数量下限 · 「不得少于两人」
-/
def check_9c6fca3bdf23_16 := floorMet 2
theorem rule_9c6fca3bdf23_16 (actual : Nat) : check_9c6fca3bdf23_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_9c6fca3bdf23_16 1, check_9c6fca3bdf23_16 2, check_9c6fca3bdf23_16 3) = (false, true, true) := by decide

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文
第十八条　传统村落保护发展规划报送审批前，应当经村（居）民会议或者村民代表会议讨论同意，并通过论证会等方式征求专家意见。所在地县级人民政府应当将有关情况作为报送审批材料。
传统村落保护发展规划报送审批前，所在地县级人民政府应当将保护发展规划草案予以公示，公示时间不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_ec49ceb88006_18 := floorMet 30
theorem rule_ec49ceb88006_18 (actual : Nat) : check_ec49ceb88006_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ec49ceb88006_18 29, check_ec49ceb88006_18 30, check_ec49ceb88006_18 31) = (false, true, true) := by decide

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文
第二十三条　违反本条例第二十一条第一款规定，占用耕地建砖瓦窑生产粘土砖的，由县级以上人民政府自然资源主管部门责令限期改正或者治理，并处以耕地开垦费一倍以上二倍以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例第二十一条第二款规定，新建、扩建粘土砖生产企业的，由新型墙体材料主管部门报请本级人民政府责令其停业或者关闭；对违法占用土地的，由县级以上人民政府自然资源主管部门依法查处；批准新建、扩建粘土砖生产企业的，批准文件无效，所造成的损失由批准机关承担，并对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_5d2f0703a737_23 := scaledBand 1 2
theorem rule_5d2f0703a737_23 (base paid : Nat) :
    check_5d2f0703a737_23 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_5d2f0703a737_23 101 100, check_5d2f0703a737_23 101 101, check_5d2f0703a737_23 101 202, check_5d2f0703a737_23 101 203, check_5d2f0703a737_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文
第二十八条　科技成果完成单位将该项职务科技成果转让、许可给他人实施，未规定、也未与科技人员约定奖励和报酬的方式和数额的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之五十的比例，对完成该项科技成果及其转化做出重要贡献的人员给予奖励和报酬。
比例下限 · 「不低于百分之五十」
-/
def check_496b06ea21d0_28 := fractionMin 50 100
theorem rule_496b06ea21d0_28 (total part : Nat) :
    check_496b06ea21d0_28 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_496b06ea21d0_28 100 49, check_496b06ea21d0_28 100 50, check_496b06ea21d0_28 100 51, check_496b06ea21d0_28 0 0, check_496b06ea21d0_28 100 101) =
    (false, true, true, false, false) := by decide

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文
第二十九条　企业、事业单位自行开发或者与其他单位合作开发或者引进技术进行二次开发的科技成果，在实施转化成功投产后，开发单位应当连续五年从实施该科技成果新增留利中，提取不低于百分之十的金额，对完成该项科研成果及其转化做出重要贡献的人员给予奖励。
比例下限 · 「不低于百分之十」
-/
def check_496b06ea21d0_29 := fractionMin 10 100
theorem rule_496b06ea21d0_29 (total part : Nat) :
    check_496b06ea21d0_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_496b06ea21d0_29 100 9, check_496b06ea21d0_29 100 10, check_496b06ea21d0_29 100 11, check_496b06ea21d0_29 0 0, check_496b06ea21d0_29 100 101) =
    (false, true, true, false, false) := by decide

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文
第三条　本省行政区域内的适龄公民，除丧失劳动能力者外，应当参加义务植树。
前款所称适龄公民，是指男性年满十八周岁至六十周岁，女性年满十八周岁至五十五周岁的公民。
年满十一周岁不满十八周岁的未成年人，根据实际情况，应当就近参加力所能及的义务植树劳动。
年满周岁 · 「年满十一周岁」
-/
def check_2928b3afe208_3 := floorMet 11
theorem rule_2928b3afe208_3 (actual : Nat) : check_2928b3afe208_3 actual = true ↔ 11 - actual = 0 :=
  floor_gap 11 actual
example : (check_2928b3afe208_3 10, check_2928b3afe208_3 11, check_2928b3afe208_3 12) = (false, true, true) := by decide

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文
第二十六条　新建村镇、开发区、学校及货物集散地、商业网点、农贸市场等公共场所，与公路建筑控制区边界外缘的距离，国道、省道不少于五十米，县道、乡道不少于二十米，村道不少于十米，并尽可能在公路一侧建设。
数量下限 · 「不少于五十米」
-/
def check_831da815302e_26 := floorMet 50
theorem rule_831da815302e_26 (actual : Nat) : check_831da815302e_26 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_831da815302e_26 49, check_831da815302e_26 50, check_831da815302e_26 51) = (false, true, true) := by decide

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文
第三十七条　公路两侧建筑控制区的范围按照下列规定划定：
（一）国道不少于二十米；
（二）省道不少于十五米；
（三）县道不少于十米；
（四）乡道不少于五米。
数量下限 · 「不少于二十米」
-/
def check_ce5dd1c93fb7_37 := floorMet 20
theorem rule_ce5dd1c93fb7_37 (actual : Nat) : check_ce5dd1c93fb7_37 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_ce5dd1c93fb7_37 19, check_ce5dd1c93fb7_37 20, check_ce5dd1c93fb7_37 21) = (false, true, true) := by decide

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文
第十条　一次性抚恤金按照下列顺序发给烈士遗属、因公牺牲军人遗属、病故军人遗属：
（一）父母（抚养人）、配偶、子女；
（二）没有父母（抚养人）、配偶、子女的，发给未满十八周岁的兄弟姐妹和已满十八周岁但无生活来源且由该军人生前供养的兄弟姐妹。
同一顺序中的遗属领取一次性抚恤金的数额，由遗属协商确定；协商不成的，可以按照同一顺序遗属人数等额分配。
未满周岁 · 「未满十八周岁」
-/
def check_4fc0fa2ae057_10 := younger 18
theorem rule_4fc0fa2ae057_10 (actual : Nat) : check_4fc0fa2ae057_10 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_4fc0fa2ae057_10 17, check_4fc0fa2ae057_10 18, check_4fc0fa2ae057_10 19) = (true, false, false) := by decide

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文
第四十五条　违反本条例第十四条规定，生产、销售利用残次零配件或者报废农业机械的发动机、方向机、变速器、车架等部件拼装的农业机械的，由县级以上人民政府市场监督管理部门按照职责权限责令停止生产、销售，没收违法所得和违法生产、销售的农业机械，并处违法产品货值金额一倍以上三倍以下罚款；情节严重的，吊销营业执照。农业机械维修经营者拼装、改装农业机械整机的，由县级以上地方人民政府农业农村主管部门责令改正，没收违法所得，并处违法经营额一倍以上二倍以下罚款；拒不改正的，处违法经营额二倍以上五倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_da1a1e9ed21e_45 := scaledBand 1 3
theorem rule_da1a1e9ed21e_45 (base paid : Nat) :
    check_da1a1e9ed21e_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_da1a1e9ed21e_45 101 100, check_da1a1e9ed21e_45 101 101, check_da1a1e9ed21e_45 101 303, check_da1a1e9ed21e_45 101 304, check_da1a1e9ed21e_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文
第十四条　农民专业合作社设理事长一名，可以设理事会。理事长为本社的法定代表人。
农民专业合作社可以设执行监事或者监事会。理事长、理事、经理和财务会计人员不得兼任监事。
农民专业合作社成员在三十人以下的，理事会成员一般不少于三人；成员超过三十人不满一百人的，理事会成员一般不少于五人，至少设执行监事一人；成员一百人以上五百人以下的，理事会成员一般不少于七人，监事会成员一般不少于三人；成员超过五百人的，理事会成员一般不少于十一人，监事会成员一般不少于七人。
理事长、理事、执行监事或者监事会成员，由成员大会从本社成员中选举产生，依照《中华人民共和国农民专业合作社法》和本社的管理规定行使职权，对成员大会负责。
数量下限 · 「不少于五人」
-/
def check_b3e0c991adfe_14 := floorMet 5
theorem rule_b3e0c991adfe_14 (actual : Nat) : check_b3e0c991adfe_14 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_b3e0c991adfe_14 4, check_b3e0c991adfe_14 5, check_b3e0c991adfe_14 6) = (false, true, true) := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第三十七条　出版行政部门进行检查或者调查时，执法人员不得少于两人，并应当出示《江西省行政执法证》；执法人员少于两人或者未出示《江西省行政执法证》的，被检查、调查的单位和个人有权拒绝检查、调查。
数量下限 · 「不得少于两人」
-/
def check_246ea1019564_37 := floorMet 2
theorem rule_246ea1019564_37 (actual : Nat) : check_246ea1019564_37 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_246ea1019564_37 1, check_246ea1019564_37 2, check_246ea1019564_37 3) = (false, true, true) := by decide

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文
第三十九条　出版行政部门依法实施查封或者扣押的，应当经该部门负责人批准，向当事人送达查封或者扣押决定书，并附查封或者扣押物品清单。
出版行政部门采取查封或者扣押措施的时限不得超过三十日；情况复杂的，经该部门主要负责人批准，可以延期十五日。
数量上限 · 「不得超过三十日」
-/
def check_246ea1019564_39 := ceilingMet 30
theorem rule_246ea1019564_39 (actual : Nat) : check_246ea1019564_39 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_246ea1019564_39 29, check_246ea1019564_39 30, check_246ea1019564_39 31) = (true, true, false) := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文
第二十七条　动物、动物产品的检疫，实行检疫申报制度。从事畜禽收购贩运的单位和个人受委托代为申报检疫的，应当持有饲养动物的单位和个人的委托书。
动物卫生监督机构接到检疫申报后，及时审核申报材料，符合申报条件的，应当予以受理，并指派官方兽医实施检疫；申报材料不齐全的，应当一次性告知申报人需要补正的内容。拒不补正申报材料或者不符合申报条件的，不予受理并说明理由。
出售或者运输动物、动物产品的，货主应当提前三天向所在地动物卫生监督机构申报检疫；屠宰动物的，应当提前六小时向所在地动物卫生监督机构申报检疫；急宰动物的，可以随时申报。
提前量 · 「提前三天」
-/
def check_e318118f0e45_27 := leadDifference 3
theorem rule_e318118f0e45_27 (actual : Nat) : check_e318118f0e45_27 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_e318118f0e45_27 2, check_e318118f0e45_27 3, check_e318118f0e45_27 4) = (-1, 0, 1) := by decide

/- 《江西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019556dd867c3395
原文
第三十七条　病死动物和病害动物产品收集、无害化处理、资源化利用应当符合国务院农业农村主管部门相关技术规范，采取必要的防疫措施，防止传播动物疫病。
从事动物饲养、屠宰、经营、隔离以及病死动物和病害动物产品收集、无害化处理的单位和个人，应当建立无害化处理台账，依法保存相关资料。台账保存期限不少于二年。
病死动物和病害动物产品无害化处理场所应当安装视频监控设备，对病死动物和病害动物产品进出场、交接、处理和处理产物存放等进行全程监控。监控影像资料保存期限不少于六十天。
数量下限 · 「不少于二年」
-/
def check_e318118f0e45_37 := floorMet 2
theorem rule_e318118f0e45_37 (actual : Nat) : check_e318118f0e45_37 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e318118f0e45_37 1, check_e318118f0e45_37 2, check_e318118f0e45_37 3) = (false, true, true) := by decide

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文
第十六条　对用人单位的下列违法行为，人力资源和社会保障主管部门应当依法进行查处：
（一）不依法建立或者执行单位劳动保障规章制度的；
（二）非法招用未满十六周岁的未成年人的；
（三）向劳动者收取押金、保证金等费用，或者扣押劳动者证件、实物的；
（四）不依法签订劳动合同、集体合同或者违反规定解除劳动合同、集体合同的；
（五）强迫劳动者延长工作时间的；
（六）克扣或者无正当理由拖欠劳动者工资的；
（七）拒不支付或者不按标准支付劳动者延长工作时间的工资报酬和节假日加班工资报酬的；
（八）低于当地最低工资标准支付工资的；
（九）解除劳动合同后，不按劳动保障法律、法规、规章的规定给予劳动者经济补偿的；
（十）违反女职工、未成年工特殊劳动保护规定的；
（十一）违反特殊工种劳动保护规定的；
（十二）使用未取得国家职业资格证书的劳动者从事相应技术工种的；
（十三）不依法参加社会保险或者不履行社会保险缴费义务的；
（十四）违反劳动保障法律、法规、规章的其他行为。
未满周岁 · 「未满十六周岁」
-/
def check_03cd4416a7de_16 := younger 16
theorem rule_03cd4416a7de_16 (actual : Nat) : check_03cd4416a7de_16 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_03cd4416a7de_16 15, check_03cd4416a7de_16 16, check_03cd4416a7de_16 17) = (true, false, false) := by decide

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文
第十八条　除国家统一部署的专项检查，或者举报专查和年度检查外，人力资源和社会保障主管部门对同一用人单位或者职业介绍机构的日常巡视检查每年不得超过一次。
对有关组织、个人检举、控告的违反劳动保障法律、法规、规章的行为，人力资源和社会保障主管部门应当在经初步审查后，依照本条例的规定立案查处。
法律、法规、规章规定实行劳动保障年度检查的，人力资源和社会保障主管部门应当将年检的时间、范围、内容、要求等事先告知被检查单位。
数量上限 · 「不得超过一次」
-/
def check_03cd4416a7de_18 := ceilingMet 1
theorem rule_03cd4416a7de_18 (actual : Nat) : check_03cd4416a7de_18 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_03cd4416a7de_18 0, check_03cd4416a7de_18 1, check_03cd4416a7de_18 2) = (true, true, false) := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文
第二十七条　患者在医疗机构内死亡的，遗体应当在二小时内移送太平间，存放太平间不得超过十四日。医疗机构没有设置太平间的，应当在二小时内将遗体移送殡仪馆。
医疗机构通知殡仪馆接收遗体的，殡仪馆应当及时到医疗机构按照有关规定接收、运送遗体。民政部门应当督促其履行职责，卫生健康主管部门、公安机关应当协助做好现场遗体移送等相关工作。
数量上限 · 「不得超过十四日」
-/
def check_6bc161365c4e_27 := ceilingMet 14
theorem rule_6bc161365c4e_27 (actual : Nat) : check_6bc161365c4e_27 actual = true ↔ actual - 14 = 0 :=
  ceiling_excess 14 actual
example : (check_6bc161365c4e_27 13, check_6bc161365c4e_27 14, check_6bc161365c4e_27 15) = (true, true, false) := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文
第二十九条　遗体应当按照国家和省有关规定处理。涉及医疗纠纷的，遗体在殡仪馆存放时间一般不超过十四日，存放费用由医疗机构与死者近亲属按照责任比例承担。
数量上限 · 「不超过十四日」
-/
def check_6bc161365c4e_29 := ceilingMet 14
theorem rule_6bc161365c4e_29 (actual : Nat) : check_6bc161365c4e_29 actual = true ↔ actual - 14 = 0 :=
  ceiling_excess 14 actual
example : (check_6bc161365c4e_29 13, check_6bc161365c4e_29 14, check_6bc161365c4e_29 15) = (true, true, false) := by decide

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文
第四十四条　医疗损害鉴定和医疗事故技术鉴定实行鉴定人负责制度。鉴定人应当独立进行鉴定，对鉴定意见负责并在鉴定书上签名或者盖章。多人参加的鉴定，对鉴定结论有不同意见的，应当注明。鉴定时间不得超过三十日。
数量上限 · 「不得超过三十日」
-/
def check_6bc161365c4e_44 := ceilingMet 30
theorem rule_6bc161365c4e_44 (actual : Nat) : check_6bc161365c4e_44 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_6bc161365c4e_44 29, check_6bc161365c4e_44 30, check_6bc161365c4e_44 31) = (true, true, false) := by decide

/- 《江西省厂务公开条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa3cb4b3b57
原文
第十条　厂务公开的基本形式是职工（代表）大会。在职工（代表）大会闭会期间，可以通过职工代表团（组）长联席会、厂情发布会、内部信息网络、内部广播电视、报刊、墙报等形式公开。
企业、事业单位和民办非企业单位应当设立固定的厂务公开栏，公布事项的时间不得少于十五日。
数量下限 · 「不得少于十五日」
-/
def check_414b86f3c3b1_10 := floorMet 15
theorem rule_414b86f3c3b1_10 (actual : Nat) : check_414b86f3c3b1_10 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_414b86f3c3b1_10 14, check_414b86f3c3b1_10 15, check_414b86f3c3b1_10 16) = (false, true, true) := by decide

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文
第十二条　代表建议、批评和意见可以由代表一人提出，也可以由代表联名提出或者由代表团提出。联名提出的，应当主要基于代表共同调查研究。领衔代表应当采取适当方式向联名的代表介绍有关情况，使参加联名的代表了解建议、批评和意见的内容。参加联名的代表应当确认建议、批评和意见的内容能够真实表达自己的意愿。代表团提出建议、批评和意见，应当经代表团全体代表的过半数同意通过。
过半数 · 「过半数」
-/
def check_69e05ddb7c53_12 := moreThanHalf
theorem rule_69e05ddb7c53_12 (total yes : Nat) :
    check_69e05ddb7c53_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_69e05ddb7c53_12 6 3, check_69e05ddb7c53_12 6 4, check_69e05ddb7c53_12 5 3, check_69e05ddb7c53_12 5 6, check_69e05ddb7c53_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文
第二十条　电力监督检查人员进行监督检查，不得少于两人，并应当出示行政执法证件。电力监督检查人员有权向供电企业和电力用户了解供电和用电情况，查阅有关资料，并进入现场进行检查，制止和查处窃电行为。被检查的单位或者个人应当接受检查，回答有关询问，协助提取证据等。
数量下限 · 「不得少于两人」
-/
def check_d0bce740ef96_20 := floorMet 2
theorem rule_d0bce740ef96_20 (actual : Nat) : check_d0bce740ef96_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d0bce740ef96_20 1, check_d0bce740ef96_20 2, check_d0bce740ef96_20 3) = (false, true, true) := by decide

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文
第二十五条　对于查证属实的窃电行为，电力主管部门应当责令电力用户停止违法行为、向供电企业补交电费和违约使用电费，并处以补交电费一倍以上五倍以下罚款；电力主管部门和供电企业工作人员利用职务便利窃电的，向供电企业补交电费和违约使用电费，并处以补交电费三倍以上五倍以下罚款。
单位窃电的，除依照前款规定处罚外，还应当对直接负责的主管人员和其他直接责任人员依法给予处分。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_d0bce740ef96_25 := scaledBand 1 5
theorem rule_d0bce740ef96_25 (base paid : Nat) :
    check_d0bce740ef96_25 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_d0bce740ef96_25 101 100, check_d0bce740ef96_25 101 101, check_d0bce740ef96_25 101 505, check_d0bce740ef96_25 101 506, check_d0bce740ef96_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第二十九条　鉴定机构、鉴定人进行鉴定活动应当符合下列要求：
（一）遵循与鉴定有关的技术标准、技术规范和技术方法；
（二）对同一鉴定事项，应当指定至少二名具有该鉴定事项执业资格的鉴定人进行鉴定；
（三）需要耗损鉴定材料的，应当征得委托人书面同意；
（四）需要补充有关鉴定材料的，应当向委托人提出；
（五）现场提取鉴定材料或者对无民事行为能力或者限制民事行为能力人、法医精神病、尸体解剖等需要现场鉴定或者身体检查的，应当依照司法鉴定相关程序规范进行；
（六）对鉴定活动过程作出实时记录并签名，存入鉴定档案。
数量下限 · 「至少二名」
-/
def check_f31bf9506cb9_29 := floorMet 2
theorem rule_f31bf9506cb9_29 (actual : Nat) : check_f31bf9506cb9_29 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f31bf9506cb9_29 1, check_f31bf9506cb9_29 2, check_f31bf9506cb9_29 3) = (false, true, true) := by decide

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文
第三十六条　司法鉴定意见书出具后，不得擅自更改。
发现司法鉴定意见书有图像谱图或者表格不清晰、签名盖章或者编号不符合制作要求、文字表达有瑕疵或者错别字的，鉴定机构可以进行补正，但是不得改变鉴定意见的原意。补正应当在原司法鉴定意见书上进行，由至少一名该鉴定事项的鉴定人在补正处签名。必要时，由鉴定机构出具补正书予以说明。
鉴定机构发现所出具的司法鉴定意见存在差错的，应当及时向委托人出具书面说明和相关建议，并由该鉴定事项的鉴定人签名。
数量下限 · 「至少一名」
-/
def check_f31bf9506cb9_36 := floorMet 1
theorem rule_f31bf9506cb9_36 (actual : Nat) : check_f31bf9506cb9_36 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_f31bf9506cb9_36 0, check_f31bf9506cb9_36 1, check_f31bf9506cb9_36 2) = (false, true, true) := by decide

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文
第九条　地方各级人民代表大会的代表名额，按照下列规定确定：
(一)省的代表名额基数为三百五十名，每十五万人可以增加一名代表；
(二)设区的市的代表名额基数为二百四十名，每二万五千人可以增加一名代表；
(三)不设区的市、市辖区、县的代表名额基数为一百四十名，每五千人可以增加一名代表；人口超过一百五十五万的，代表总名额不得超过四百五十名；人口不足五万的，代表总名额可以少于一百四十名；
(四)乡、民族乡、镇的代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的，代表总名额可以少于四十五名。
按照前款规定的地方各级人民代表大会的代表名额基数与按人口数增加的代表数相加，即为地方各级人民代表大会的代表总名额。
聚居的少数民族多或者人口居住分散的县、乡、民族乡，经省人民代表大会常务委员会决定，代表名额可以另加百分之五。
数量上限 · 「不得超过四百五十名」
-/
def check_a29e12877af3_9 := ceilingMet 450
theorem rule_a29e12877af3_9 (actual : Nat) : check_a29e12877af3_9 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_a29e12877af3_9 449, check_a29e12877af3_9 450, check_a29e12877af3_9 451) = (true, true, false) := by decide

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文
第十九条　选民登记按选区进行，经登记确认的选民资格长期有效。每次选举前只对上次选举以后新满十八周岁的选民和被剥夺政治权利期满后恢复政治权利的选民进行登记。对从其他选区迁入的选民列入选民名单；对迁出选区的、死亡的或者依照法律被剥夺政治权利的人，从选民名单上除名。
年满十八周岁的时间，按公历计算，以当地规定的选举月为准。
年满周岁 · 「年满十八周岁」
-/
def check_a29e12877af3_19 := floorMet 18
theorem rule_a29e12877af3_19 (actual : Nat) : check_a29e12877af3_19 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_a29e12877af3_19 17, check_a29e12877af3_19 18, check_a29e12877af3_19 19) = (false, true, true) := by decide

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文
第二十八条　省、设区的市的人民代表大会代表候选人的人数，应当多于应选代表名额的五分之一至二分之一，进行差额选举。
设区的市和县级的人民代表大会在选举上一级人民代表大会的代表时，各政党、各人民团体或者代表十人以上联名提名的代表候选人名单及代表候选人的基本情况，由大会主席团印发代表酝酿、讨论。提名、酝酿代表候选人的时间不得少于两天。
各政党、各人民团体和代表十人以上联名提名的代表候选人人数，符合差额比例时，都应当列入正式代表候选人名单，直接进行投票选举。如果所提代表候选人的人数超过最高差额比例时，应当进行预选，根据预选时得票多少的顺序，按照本级人民代表大会的选举办法确定的具体差额比例，确定正式代表候选人名单，进行投票选举。
数量下限 · 「不得少于两天」
-/
def check_a29e12877af3_28 := floorMet 2
theorem rule_a29e12877af3_28 (actual : Nat) : check_a29e12877af3_28 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a29e12877af3_28 1, check_a29e12877af3_28 2, check_a29e12877af3_28 3) = (false, true, true) := by decide

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文
第三十九条　选民如果在选举期间外出，经选举委员会认可，可以书面委托其他选民在原选区代为投票。每一选民接受的委托不得超过三人，并应当按照委托人的意愿代为投票。
设区的市和县级的人民代表大会选举上一级人民代表大会的代表时，因故没有出席会议的代表，或者在选举投票时缺席的代表，不得委托他人代为投票。
数量上限 · 「不得超过三人」
-/
def check_a29e12877af3_39 := ceilingMet 3
theorem rule_a29e12877af3_39 (actual : Nat) : check_a29e12877af3_39 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_a29e12877af3_39 2, check_a29e12877af3_39 3, check_a29e12877af3_39 4) = (true, true, false) := by decide

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文
第四十三条　在选民直接选举人民代表大会的代表时，选区全体选民的过半数参加投票，选举有效。代表候选人或者选民获得参加选举的选民过半数的选票时，始得当选。
县级以上的地方各级人民代表大会在选举上一级人民代表大会的代表时，代表候选人获得全体代表过半数的选票，始得当选。
获得过半数选票的代表候选人的人数超过应选代表名额时，以得票多的当选。如果遇票数相等不能确定当选人时，应当就票数相等的代表候选人再次投票，以得票多的当选。
获得过半数选票的当选代表的人数少于应选代表的名额时，不足的名额另行选举。另行选举时，根据在第一次投票时得票多少的顺序，按照本实施细则第二十八条、第二十九条规定的差额比例，确定候选人名单。如果只选一人，候选人应为二人。
依照前款规定另行选举县级和乡级的人民代表大会代表时，代表候选人以得票多的当选，但是得票数不得少于选票的三分之一；县级以上的地方各级人民代表大会在另行选举上一级人民代表大会代表时，代表候选人获得全体代表过半数的选票，始得当选。
再次投票或者另行选举均不得超过两次。
数量上限 · 「不得超过两次」
-/
def check_a29e12877af3_43 := ceilingMet 2
theorem rule_a29e12877af3_43 (actual : Nat) : check_a29e12877af3_43 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_a29e12877af3_43 1, check_a29e12877af3_43 2, check_a29e12877af3_43 3) = (true, true, false) := by decide

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文
第二十四条　经营者违反本条例第十五条第一款规定未悬挂证照经营的，或者违反本条例第十六条第二款规定在市场内随意摆摊经营的，由工商行政管理部门责令改正；拒不改正的，处二百元以下罚款。
罚款上限 · 「二百元以下罚款」
-/
def check_7380a93e5b7d_24 := ceilingMet 20000
theorem rule_7380a93e5b7d_24 (actual : Nat) : check_7380a93e5b7d_24 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_7380a93e5b7d_24 19999, check_7380a93e5b7d_24 20000, check_7380a93e5b7d_24 20001) = (true, true, false) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第二十条　城乡规划报送审批前，城乡规划组织编制机关应当依法将其组织编制的城乡规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
组织编制机关应当收集、整理、研究专家和公众意见，并在报送本级人民代表大会常务委员会或者乡、镇人民代表大会审议和县级以上人民政府审批的材料中，附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_e1b3cf9d3cad_20 := floorMet 30
theorem rule_e1b3cf9d3cad_20 (actual : Nat) : check_e1b3cf9d3cad_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e1b3cf9d3cad_20 29, check_e1b3cf9d3cad_20 30, check_e1b3cf9d3cad_20 31) = (false, true, true) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第三十五条　建设单位应当在取得选址意见书后一年内取得建设用地规划许可证；期满需要延续的，应当在期限届满三十日前向城乡规划主管部门提出申请，经批准可以延续一次，期限不得超过一年。在规定的期限内未取得建设用地规划许可证或者未获得延续批准的，选址意见书失效。
数量上限 · 「不得超过一年」
-/
def check_e1b3cf9d3cad_35 := ceilingMet 1
theorem rule_e1b3cf9d3cad_35 (actual : Nat) : check_e1b3cf9d3cad_35 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_e1b3cf9d3cad_35 0, check_e1b3cf9d3cad_35 1, check_e1b3cf9d3cad_35 2) = (true, true, false) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第四十条　建设单位应当在取得建设用地规划许可证后一年内取得国土资源主管部门批准用地文件；期满需要延续的，应当在期限届满三十日前向城市、县人民政府城乡规划主管部门提出申请，经批准可以延续一次，期限不得超过一年。在规定的期限内未取得批准用地文件或者未获得延续批准的，建设用地规划许可证失效。
数量上限 · 「不得超过一年」
-/
def check_e1b3cf9d3cad_40 := ceilingMet 1
theorem rule_e1b3cf9d3cad_40 (actual : Nat) : check_e1b3cf9d3cad_40 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_e1b3cf9d3cad_40 0, check_e1b3cf9d3cad_40 1, check_e1b3cf9d3cad_40 2) = (true, true, false) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第四十七条　需要办理建筑工程施工许可证的，建设单位或者个人应当在取得建设工程规划许可证后一年内取得建筑工程施工许可证；期满需要延续的，应当在期限届满三十日前向城市、县人民政府城乡规划主管部门或者省人民政府确定的镇人民政府提出申请，经批准可以延续一次，期限不得超过一年。在规定的期限内未取得建筑工程施工许可证或者未获得延续批准的，建设工程规划许可证失效。
数量上限 · 「不得超过一年」
-/
def check_e1b3cf9d3cad_47 := ceilingMet 1
theorem rule_e1b3cf9d3cad_47 (actual : Nat) : check_e1b3cf9d3cad_47 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_e1b3cf9d3cad_47 0, check_e1b3cf9d3cad_47 1, check_e1b3cf9d3cad_47 2) = (true, true, false) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第五十二条　建设单位或者个人应当在取得乡村建设规划许可证后一年内取得批准用地文件；期满需要延续的，应当在期限届满三十日前向乡村建设规划许可证核发机关提出申请，经批准可以延续一次，期限不得超过一年。在规定的期限内未取得批准用地文件或者未获得延续批准的，乡村建设规划许可证失效。
数量上限 · 「不得超过一年」
-/
def check_e1b3cf9d3cad_52 := ceilingMet 1
theorem rule_e1b3cf9d3cad_52 (actual : Nat) : check_e1b3cf9d3cad_52 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_e1b3cf9d3cad_52 0, check_e1b3cf9d3cad_52 1, check_e1b3cf9d3cad_52 2) = (true, true, false) := by decide

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文
第六十条　在城市、镇规划区内进行临时建设，不得影响近期建设规划或者控制性详细规划的实施。
城市、镇规划区内的临时建设，应当经城市、县人民政府城乡规划主管部门批准，使用期限不得超过两年；期满需要延续的，应当在期限届满三十日前向城市、县人民政府城乡规划主管部门提出申请，经批准可以延续一次，期限不得超过一年。
临时建设应当在批准使用期限届满前自行拆除；逾期不拆除的，建设工程所在地县级以上人民政府可以责成有关部门强制拆除。
数量上限 · 「不得超过两年」
-/
def check_e1b3cf9d3cad_60 := ceilingMet 2
theorem rule_e1b3cf9d3cad_60 (actual : Nat) : check_e1b3cf9d3cad_60 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_e1b3cf9d3cad_60 1, check_e1b3cf9d3cad_60 2, check_e1b3cf9d3cad_60 3) = (true, true, false) := by decide

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文
第十四条　城市、县人民政府城乡规划行政主管部门和镇人民政府应当及时对规划草案组织专家论证进行初步审查，并将初审后的规划草案公开展示，征询公众意见。
规划草案公开展示的时间不少于三十日。展示的时间、地点及公众提交意见的期限、方式应当在当地主要新闻媒体或者政府网站上公布，同时在规划地块的主要街道或者其他公共场所设置公示栏公示。
数量下限 · 「不少于三十日」
-/
def check_466bca7dd46a_14 := floorMet 30
theorem rule_466bca7dd46a_14 (actual : Nat) : check_466bca7dd46a_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_466bca7dd46a_14 29, check_466bca7dd46a_14 30, check_466bca7dd46a_14 31) = (false, true, true) := by decide

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文
第三十五条　城市更新项目配置国有建设用地涉及缴纳或者补缴土地价款的，应当考虑土地取得成本、公共要素贡献等因素，综合确定土地价款。采取租赁、先租后让方式，土地租金按年支付的，租金应当按照市场租金水平定期评估后调整，评估调整时间间隔不得超过五年。
数量上限 · 「不得超过五年」
-/
def check_17ff11528cde_35 := ceilingMet 5
theorem rule_17ff11528cde_35 (actual : Nat) : check_17ff11528cde_35 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_17ff11528cde_35 4, check_17ff11528cde_35 5, check_17ff11528cde_35 6) = (true, true, false) := by decide

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文
第六十条　排放工业废气或者有毒有害大气污染物的企业事业单位和其他生产经营者应当按照国家有关规定和监测规范开展自行监测。监测信息应当按照规范要求及时上传至省人民政府生态环境主管部门建立的信息平台并向社会公开。监测信息保存的时间不得少于三年。
重点排污单位和使用每小时二十蒸吨以上燃煤锅炉或者大气污染物排放量与其相当的窑炉的单位，应当安装、使用自动监测设备。自动监测设备应当在线联网，纳入生态环境主管部门的统一监控系统，接受社会监督。
按照监测规范要求获取的大气污染物排放有效自动监测数据作为核定污染物排放种类、数量的依据。
数量下限 · 「不得少于三年」
-/
def check_22c0a992b1de_60 := floorMet 3
theorem rule_22c0a992b1de_60 (actual : Nat) : check_22c0a992b1de_60 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_22c0a992b1de_60 2, check_22c0a992b1de_60 3, check_22c0a992b1de_60 4) = (false, true, true) := by decide

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文
第三十九条　负有安全生产监督管理职责的部门在监督检查中，除确需分别进行检查以外的，应当互相配合，实行联合检查。对一般监管对象采取随机抽取检查对象、随机选派检查人员的方式进行检查，对重点监管对象采取全覆盖的方式进行检查，检查情况和处理结果及时向社会公开。
安全生产监督检查人员在进行安全生产检查时不得少于两人，应当出示有效的行政执法证件，按照规定正确佩戴安全防护用品，将检查情况和处理结果记录在案；对涉及被检查单位的技术秘密和业务秘密，应当为其保密。
数量下限 · 「不得少于两人」
-/
def check_3dc590c7f321_39 := floorMet 2
theorem rule_3dc590c7f321_39 (actual : Nat) : check_3dc590c7f321_39 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_3dc590c7f321_39 1, check_3dc590c7f321_39 2, check_3dc590c7f321_39 3) = (false, true, true) := by decide

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文
第四十六条　生产经营单位应当制定并及时修订本单位生产安全事故应急救援预案，每年组织演练不少于一次；对从业人员进行应急救援培训，确保其掌握本岗位自救互救和应急处置所需的知识和技能。
危险物品的生产、经营、储存、运输单位，矿山、金属冶炼、城市轨道交通运营、建筑施工单位，以及宾馆、商场、娱乐场所、旅游景区等人员密集场所经营单位，应当至少每半年组织一次生产安全事故应急救援预案演练，并将演练情况报送所在地县级以上人民政府负有安全生产监督管理职责的部门。
危险物品的生产、经营、储存、运输单位以及矿山、金属冶炼、城市轨道交通运营、建筑施工单位应当建立应急救援组织，配备必要的应急救援器材、设备和物资，进行经常性维护、保养，保证正常运转；生产经营规模较小的，可以不建立应急救援组织，但应当指定兼职的应急救援人员，并可以与邻近的应急救援队伍签订应急救援协议。
数量下限 · 「不少于一次」
-/
def check_3dc590c7f321_46 := floorMet 1
theorem rule_3dc590c7f321_46 (actual : Nat) : check_3dc590c7f321_46 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_3dc590c7f321_46 0, check_3dc590c7f321_46 1, check_3dc590c7f321_46 2) = (false, true, true) := by decide

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文
第三十四条　违反本条例规定，擅自编印宗教内部资料性出版物，或者不在批准范围内交流宗教内部资料性出版物的，由出版行政部门根据情节轻重，给予警告，或者处一千元以下的罚款；以营利为目的的，处三万元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_6d7e5fd787dc_34 := ceilingMet 100000
theorem rule_6d7e5fd787dc_34 (actual : Nat) : check_6d7e5fd787dc_34 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_6d7e5fd787dc_34 99999, check_6d7e5fd787dc_34 100000, check_6d7e5fd787dc_34 100001) = (true, true, false) := by decide

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文
第三十五条　违反本条例规定，擅自举行大型宗教活动的，由宗教事务部门责令停止活动；有违法所得的，没收违法所得，可以并处违法所得一倍以上三倍以下的罚款；登记管理机关还可以责令主办的宗教团体、宗教活动场所撤换直接负责的主管人员。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_6d7e5fd787dc_35 := scaledBand 1 3
theorem rule_6d7e5fd787dc_35 (base paid : Nat) :
    check_6d7e5fd787dc_35 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_6d7e5fd787dc_35 101 100, check_6d7e5fd787dc_35 101 101, check_6d7e5fd787dc_35 101 303, check_6d7e5fd787dc_35 101 304, check_6d7e5fd787dc_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文
第二十八条　代表在本级人民代表大会闭会期间参加代表活动，代表所在单位必须保证代表活动时间，县级以上代表一般每年不少于十日，乡镇代表一般每年不少于五日。
代表依法执行代表职务，其所在单位应当按照本单位的正常出勤对待，享受所在单位的工资和其他待遇。
无固定工资收入的代表依法执行代表职务，由本级财政按照有关规定给予补贴。
数量下限 · 「不少于十日」
-/
def check_edbfb52739d6_28 := floorMet 10
theorem rule_edbfb52739d6_28 (actual : Nat) : check_edbfb52739d6_28 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_edbfb52739d6_28 9, check_edbfb52739d6_28 10, check_edbfb52739d6_28 11) = (false, true, true) := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文
第十六条　不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地，通过招标、拍卖、公开协商等其他方式承包的，发包方除遵守《土地承包法》第三章的规定外，还应当遵守下列规定：
（一）依照法律、法规的规定拟订并公布承包方案，公布时间不得少于十五日；
（二）将竞标、竞价、协商结果，以及对本集体经济组织外承包方的资信状况和经营能力进行审查的情况予以公示，公示时间不得少于五日。
数量下限 · 「不得少于十五日」
-/
def check_e091b4510f99_16 := floorMet 15
theorem rule_e091b4510f99_16 (actual : Nat) : check_e091b4510f99_16 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_e091b4510f99_16 14, check_e091b4510f99_16 15, check_e091b4510f99_16 16) = (false, true, true) := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文
第二十四条　下列土地应当用于调整承包地或者承包给新增人口：
（一）《土地承包法》实施前集体经济组织预留的机动地；
（二）通过依法开垦和土地开发整理等方式增加的土地；
（三）承包方依法或者自愿交回的土地；
（四）发包方依法收回的土地。
前款所列土地尚未用于调整承包地或者发包给新增人口前，经本村村民会议三分之二以上成员或者三分之二以上村民代表同意，可以由集体经济组织采取招标、拍卖、公开协商等方式发包或者流转，其期限不得超过三年。发包或者流转收益应当用于本集体经济组织的公益事业，其收益及收益使用情况应当向本集体经济组织成员公布。
数量上限 · 「不得超过三年」
-/
def check_e091b4510f99_24 := ceilingMet 3
theorem rule_e091b4510f99_24 (actual : Nat) : check_e091b4510f99_24 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_e091b4510f99_24 2, check_e091b4510f99_24 3, check_e091b4510f99_24 4) = (true, true, false) := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文
第二十五条　征收、征用农村集体所有的土地的，应当依法办理征收、征用手续，并依法对被征地的发包方和承包方予、安置。
县级以上地方人民政府拟申请征收土地的，应当开展拟征收土地现状调查和社会稳定风险评估，并将征收范围、土地现状、征收目的、补偿标准、安置方式和社会保障等在拟征收土地所在的乡（镇）和村、村民小组范围内公告至少三十日，听取被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人的意见。
多数被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定的，县级以上地方人民政府应当组织召开听证会，并根据法律、法规的规定和听证会情况修改方案。
属于承包经营者所有的青苗、附着物以及房屋拆迁的补偿费，应当如数付给承包经营者。土地补偿费、安置补助费的使用和分配由村民会议根据有关规定讨论决定。
征地补偿费用中依法属于被征地承包方的部分，可以根据征地补偿方案，由集体经济组织提供具体名单，经财政部门会同市、县人民政府自然资源主管部门审核后，由市、县人民政府自然资源主管部门直接发放给被征地承包方，也可以由被征地的单位发给被征地承包方。任何单位和个人不得截留、拖欠或者扣缴被征地承包方的征地补偿费。
数量下限 · 「至少三十日」
-/
def check_e091b4510f99_25 := floorMet 30
theorem rule_e091b4510f99_25 (actual : Nat) : check_e091b4510f99_25 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e091b4510f99_25 29, check_e091b4510f99_25 30, check_e091b4510f99_25 31) = (false, true, true) := by decide

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文
第三十四条　土地经营权流转当事人之间应当签订书面合同，承包方将土地交由他人代耕不超过一年的，可以不签订书面合同；涉及多个承包方的，受让方应当分别与每个承包方签订书面合同。流转合同应当送发包方一份。
土地经营权流转的价款，应当由当事人双方协商确定。流转的收益归承包方所有，任何组织和个人不得擅自截留、扣缴。
经承包方书面同意，并向本集体经济组织备案，受让方可以再流转土地经营权。
数量上限 · 「不超过一年」
-/
def check_e091b4510f99_34 := ceilingMet 1
theorem rule_e091b4510f99_34 (actual : Nat) : check_e091b4510f99_34 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_e091b4510f99_34 0, check_e091b4510f99_34 1, check_e091b4510f99_34 2) = (true, true, false) := by decide

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文
第三十六条　建设项目施工和地质勘查需要临时使用国有土地或者农民集体所有的土地的，应当尽量不占或者少占耕地。临时使用耕地、市辖区内土地的，由设区的市人民政府自然资源主管部门批准；临时使用其他土地的，由县（市）人民政府自然资源主管部门批准。土地使用者应当根据土地权属，与有关自然资源主管部门或者农村集体经济组织、村民委员会签订临时使用土地合同，并按照合同约定支付临时使用土地补偿费。
临时用地的使用者应当按照临时使用土地合同约定的用途使用土地，不得修建永久性建（构）筑物。临时用地期限一般不超过两年。因建设周期较长、工程建设难度较大的能源、交通、水利等基础设施建设使用的临时用地，期限不超过四年；法律、行政法规另有规定的除外。
土地使用者应当自临时用地期满之日起一年内完成土地复垦，使其达到可供利用状态，其中占用耕地的应当恢复种植条件。
数量上限 · 「不超过两年」
-/
def check_a99591739121_36 := ceilingMet 2
theorem rule_a99591739121_36 (actual : Nat) : check_a99591739121_36 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_a99591739121_36 1, check_a99591739121_36 2, check_a99591739121_36 3) = (true, true, false) := by decide

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文
第六条　居民会议由十八周岁以上的居民组成。
居民会议可以由全体十八周岁以上的居民或者每户派代表参加，也可以由每个居民小组选举代表二至三人参加。
居民会议必须有全体十八周岁以上的居民，或者户的代表，或者居民小组选举的代表的过半数出席，才能举行。会议的决定，由出席人员的过半数通过。
居民会议每年至少召开一次。有五分之一以上十八周岁以上的居民或者五分之一以上的户或者三分之一以上的居民小组提议，应当召集居民会议。涉及全体居民利益的重要问题，居民委员会必须提请居民会议讨论决定。
比例下限 · 「三分之一以上」
-/
def check_cd1eb8dfc463_6 := fractionMin 1 3
theorem rule_cd1eb8dfc463_6 (total part : Nat) :
    check_cd1eb8dfc463_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 3 * part = 0 :=
  fraction_min_gap 1 3 total part
example : (check_cd1eb8dfc463_6 3 0, check_cd1eb8dfc463_6 3 1, check_cd1eb8dfc463_6 3 2, check_cd1eb8dfc463_6 0 0, check_cd1eb8dfc463_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文
第十一条　居民委员会选举大会由选举领导小组主持，集中进行；居民居住分散的地方也可分片进行。年老、病残行动不便的居民或者外出的居民不能直接参加投票选举的，经选举领导小组确认，可以委托其他选民代为投票，但每一选民接受的委托不得超过三人。
数量上限 · 「不得超过三人」
-/
def check_cd1eb8dfc463_11 := ceilingMet 3
theorem rule_cd1eb8dfc463_11 (actual : Nat) : check_cd1eb8dfc463_11 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_cd1eb8dfc463_11 2, check_cd1eb8dfc463_11 3, check_cd1eb8dfc463_11 4) = (true, true, false) := by decide

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文
第二十七条　基层工会委员会召开会议或者组织职工活动，应当在生产或者工作时间以外进行，需要占用生产或者工作时间的，应当事先征得所在单位的同意。
基层工会的非专职委员占用生产或者工作时间参加会议或者从事工会工作，每月不超过三个工作日，当年内可以累计使用，其工资照发，其他待遇不受影响。
基层工会的劳动法律监督员、劳动保护监督检查员、劳动争议调解员依法行使职权时，不受三个工作日的限制。
数量上限 · 「不超过三个工作日」
-/
def check_3d0fd4af6e80_27 := ceilingMet 3
theorem rule_3d0fd4af6e80_27 (actual : Nat) : check_3d0fd4af6e80_27 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_3d0fd4af6e80_27 2, check_3d0fd4af6e80_27 3, check_3d0fd4af6e80_27 4) = (true, true, false) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第二十一条　招标人应当根据招标项目的特点和需要依法编制招标文件，属于政府投资或者国家融资的项目，招标人还应当执行经批准的初步设计方案和投资总额。招标文件应当包括下列实质性要求和条件：
（一）招标项目的基本情况、资金来源和落实情况及履行项目审批程序情况；
（二）编制投标文件所必需的技术资料和技术规格要求；
（三）对投标人资格的要求；
（四）对相互间存在关联关系的投标人的投标标段调整安排方案；
（五）投标报价要求及其计算方法；
（六）投标担保的方式、金额；
（七）投标文件的编制要求及其送达方式、地点和截止时间；
（八）开标地点及开标和评标的时间安排；
（九）评标标准、原则和方法；
（十）投标有效期；
（十一）中标后招标人提供支付担保、中标人提供履约担保的方式和金额；
（十二）拟签订合同的主要条款；
（十三）其他需要说明的问题。
投标保证金不得超过招标项目估算价的百分之二。投标保证金有效期应当与投标有效期一致。
招标项目需要划分标段、确定工期的，应当合理划分标段、确定工期，并在招标文件中载明。
依照国家和省有关规定对特定招标项目的技术、标准有特殊要求的，应当在招标文件中体现相应的要求。
招标文件的发售期不得少于五日，招标人应当在发售期内将招标文件、招标公告或者投标邀请书文本报送有关行政监督部门。
数量下限 · 「不得少于五日」
-/
def check_db8c38cd5f79_21 := floorMet 5
theorem rule_db8c38cd5f79_21 (actual : Nat) : check_db8c38cd5f79_21 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_db8c38cd5f79_21 4, check_db8c38cd5f79_21 5, check_db8c38cd5f79_21 6) = (false, true, true) := by decide

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文
第六十二条　招标人超过本办法规定的比例收取投标保证金、履约保证金或者不按照规定退还投标保证金及银行同期存款利息的，由有关行政监督部门责令改正，可以处五万元以下的罚款；给他人造成损失的，依法承担赔偿责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_db8c38cd5f79_62 := ceilingMet 5000000
theorem rule_db8c38cd5f79_62 (actual : Nat) : check_db8c38cd5f79_62 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_db8c38cd5f79_62 4999999, check_db8c38cd5f79_62 5000000, check_db8c38cd5f79_62 5000001) = (true, true, false) := by decide

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文
第七条　村民会议由本村十八周岁以上的村民组成。
村民会议每年至少召开一次。村民会议由村民委员会召集。有十分之一以上的村民或者三分之一以上的村民代表提议，应当召集村民会议；村民委员会认为必要，可以召集村民会议。召集村民会议，应当提前十日通知村民，并告知村民会议拟讨论的事项，但临时召集的村民会议不适用此时限规定。
召开村民会议，应当有本村十八周岁以上村民的过半数，或者本村三分之二以上的户的代表参加，村民会议所作决定应当经到会人员的过半数通过。法律、法规对召开村民会议及作出决定另有规定的，依照其规定。
召开村民会议时，根据需要可以邀请驻本村的企业、事业单位和群众组织派代表列席。
提前量 · 「提前十日」
-/
def check_a76189e16ff2_7 := leadDifference 10
theorem rule_a76189e16ff2_7 (actual : Nat) : check_a76189e16ff2_7 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_a76189e16ff2_7 9, check_a76189e16ff2_7 10, check_a76189e16ff2_7 11) = (-1, 0, 1) := by decide

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文
第十二条　村民代表由村民按相邻的五户至十五户推选一人或者由各村民小组推选若干人。人口不足两千人的村，村民代表人数不少于三十人；人口两千至三千人的村，村民代表人数不少于四十人；人口三千人以上的村，村民代表人数不少于五十人。村民代表的具体人数和推选办法由村民会议讨论决定。
村民委员会应当将村民代表名单，向全体村民张榜公布，并报乡、民族乡、镇的人民政府备案。
村民代表的任期与村民委员会成员的任期相同。村民代表可以连选连任。
村民代表应当向其推选户或者村民小组负责，接受村民监督。
数量下限 · 「不少于三十人」
-/
def check_a76189e16ff2_12 := floorMet 30
theorem rule_a76189e16ff2_12 (actual : Nat) : check_a76189e16ff2_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a76189e16ff2_12 29, check_a76189e16ff2_12 30, check_a76189e16ff2_12 31) = (false, true, true) := by decide

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文
第十三条　村民代表会议由村民委员会召集，每季度召开一次。有五分之一以上的村民代表提议，应当召集村民代表会议；村民委员会认为必要，可以召集村民代表会议。
召集村民代表会议，村民委员会应当提前五日通知村民代表会议组成人员，并告知其拟讨论的事项。村民代表应当征求所代表的村民的意见和建议，并在村民代表会议上如实反映。
村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数同意。
提前量 · 「提前五日」
-/
def check_a76189e16ff2_13 := leadDifference 5
theorem rule_a76189e16ff2_13 (actual : Nat) : check_a76189e16ff2_13 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_a76189e16ff2_13 4, check_a76189e16ff2_13 5, check_a76189e16ff2_13 6) = (-1, 0, 1) := by decide

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文
第十五条　村民委员会可以按照村民居住状况、集体土地所有权关系等分设若干村民小组。
召开村民小组会议，应当有本村民小组十八周岁以上的村民三分之二以上，或者本村民小组三分之二以上的户的代表参加，所作决定应当经到会人员的过半数同意。
属于本村民小组集体所有的土地、企业和其他财产的经营管理以及公益事项的办理等，由村民小组会议依照有关法律的规定讨论决定，所作决定及实施情况及时向本村民小组的村民公布。
过半数 · 「过半数」
-/
def check_a76189e16ff2_15 := moreThanHalf
theorem rule_a76189e16ff2_15 (total yes : Nat) :
    check_a76189e16ff2_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a76189e16ff2_15 6 3, check_a76189e16ff2_15 6 4, check_a76189e16ff2_15 5 3, check_a76189e16ff2_15 5 6, check_a76189e16ff2_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文
第十四条　未经依法批准，任何组织或者个人不得迁移气象台站；确因实施城市规划或者国家重点工程建设，需要迁移国家基准气候站、基本气象站的，应当由建设单位或者项目法人报经所在地设区的市气象主管机构签署意见，经省气象主管机构审核后，报国务院气象主管机构批准；需要迁移其他气象台站的，应当由建设单位或者项目法人报经所在地县（市）气象主管机构签署意见，经设区的市气象主管机构审核后，报省气象主管机构批准。迁移、重建气象台站所需费用，由建设单位承担。
前款气象主管机构签署意见、审核的时间，分别不超过七个工作日和十个工作日，省气象主管机构审批的时间，不超过二十个工作日。
迁移的气象台站应当按照国务院气象主管机构的规定进行对比观测后，方可拆除旧址。
数量上限 · 「不超过七个工作日」
-/
def check_f9cd050fb1b9_14 := ceilingMet 7
theorem rule_f9cd050fb1b9_14 (actual : Nat) : check_f9cd050fb1b9_14 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_f9cd050fb1b9_14 6, check_f9cd050fb1b9_14 7, check_f9cd050fb1b9_14 8) = (true, true, false) := by decide

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文
第三十六条　县级以上人民政府水行政主管部门负责对水土保持情况进行监督检查。
水行政监督检查人员依法履行监督检查职责时，不得少于两人，并应当出示执法证件。被检查单位或者个人对水土保持监督检查工作应当予以配合。
数量下限 · 「不得少于两人」
-/
def check_9635c3aa9001_36 := floorMet 2
theorem rule_9635c3aa9001_36 (actual : Nat) : check_9635c3aa9001_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_9635c3aa9001_36 1, check_9635c3aa9001_36 2, check_9635c3aa9001_36 3) = (false, true, true) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文
第二十三条　经营者以预收款方式提供商品或者服务，应当与消费者明确约定商品或者服务的数量和质量、价款或者费用、履行期限和方式、安全注意事项和风险警示、售后服务、联系方式、民事责任等内容。经营者未按照约定提供商品或者服务的，应当按照消费者的要求履行约定或者退回预收款，并应当承担预收款的利息、消费者必须支付的合理费用。
以预收款方式提供商品或者服务的经营者，暂停营业、歇业或者变更经营场所的，应当提前一个月通知已交预付款的消费者。
提前量 · 「提前一个月」
-/
def check_35382b1984c0_23 := leadDifference 1
theorem rule_35382b1984c0_23 (actual : Nat) : check_35382b1984c0_23 actual = 0 ↔ actual = 1 :=
  lead_exact 1 actual
example : (check_35382b1984c0_23 0, check_35382b1984c0_23 1, check_35382b1984c0_23 2) = (-1, 0, 1) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文
第三十一条　供水、供电、供气、邮政、通信、有线电视等公用企业经营者，应当保证计量计费准确；计量计费错误的，多收的费用及利息应当及时退还消费者；故意调校计量器具损害消费者利益的，还应当承担惩罚性赔偿责任，惩罚性赔偿金额为多收费用的三倍。非因消费者责任造成水、电、气、话时、流量等计量增加的，不得要求消费者承担由此产生的费用；未提供材料的，不得收取材料费；消费者要求暂停服务的，不得收取暂停手续费。
经营者应当负责对其设备设施进行检查维护。经营者在对设备设施进行维护、检修期间，应当采取措施，保证公用服务的正常进行；确需影响消费者正常使用的，除临时紧急检修外，应当提前七日在新闻媒体公布，并书面通知住宅小区物业管理机构、居（村）民委员会。住宅小区物业管理机构、居（村）民委员会应当在显著位置告知消费者。
提前量 · 「提前七日」
-/
def check_35382b1984c0_31 := leadDifference 7
theorem rule_35382b1984c0_31 (actual : Nat) : check_35382b1984c0_31 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_35382b1984c0_31 6, check_35382b1984c0_31 7, check_35382b1984c0_31 8) = (-1, 0, 1) := by decide

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文
第七十一条　经营者有下列行为之一，除承担相应的民事责任外，其他有关法律、法规对处罚机关和处罚方式有规定的，依照法律、法规的规定执行；法律、法规未作规定的，由市场监督管理部门或者其他有关部门责令改正，情节轻微的，可以根据情节单处或者并处警告、没收违法所得、处以违法所得一倍以上五倍以下罚款；情节较重的，可以根据情节并处警告、没收违法所得，处以违法所得五倍以上十倍以下罚款，没有违法所得的，处以五十万元以下罚款；情节严重的，责令停业整顿、吊销营业执照：
（一）提供的商品或者服务不符合保障人身、财产安全要求的；
（二）在商品中掺杂、掺假，以假充真，以次充好，或者以不合格商品冒充合格商品的；
（三）生产国家明令淘汰的商品或者销售失效、变质、以及明令禁止销售的商品的；
（四）伪造商品的产地，伪造或者冒用他人的厂名、厂址，篡改生产日期，伪造或者冒用认证标志等质量标志的；
（五）销售的商品应当检验、检疫而未检验、检疫或者伪造检验、检疫结论的；
（六）对商品或者服务作虚假或者引人误解的宣传的；
（七）拒绝或者拖延有关行政主管部门责令对缺陷商品或者服务采取停止销售、警示、召回、无害化处理、销毁、停止生产或者服务等措施的；
（八）对消费者提出的修理、重作、更换、退货、补足商品数量、退还货款和服务费用或者赔偿损失的要求，故意拖延或者无理拒绝的；
（九）泄露、出售或者非法向他人提供消费者个人信息的；
（十）法律、法规规定的对损害消费者权益应当予以处罚的其他情形。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_35382b1984c0_71 := scaledBand 1 5
theorem rule_35382b1984c0_71 (base paid : Nat) :
    check_35382b1984c0_71 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_35382b1984c0_71 101 100, check_35382b1984c0_71 101 101, check_35382b1984c0_71 101 505, check_35382b1984c0_71 101 506, check_35382b1984c0_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文
第三十一条　违反本办法第二十一条第一项的规定，采取掺杂、掺假，以次充好等欺诈手段进行煤炭经营的，由市场监督管理部门责令停止销售，没收违法所得，并处违法所得一倍以上五倍以下的罚款；构成犯罪的，由司法机关依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_837e4969f6ce_31 := scaledBand 1 5
theorem rule_837e4969f6ce_31 (base paid : Nat) :
    check_837e4969f6ce_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_837e4969f6ce_31 101 100, check_837e4969f6ce_31 101 101, check_837e4969f6ce_31 101 505, check_837e4969f6ce_31 101 506, check_837e4969f6ce_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第三十五条　车辆、行人应当各行其道。没有划分机动车道、非机动车道和人行道的，机动车在道路中间通行，非机动车靠右侧通行，行人应当靠边通行。从道路右侧边缘线算起，行人通行路面宽度不超过一米，自行车、电动自行车通行路面宽度不超过1.5米，其他非机动车通行路面宽度不超过2.2米。
在同方向划有两条以上机动车道且没有交通信号指示的道路上，低速载货汽车、三轮汽车、拖拉机、轮式专用机械车和摩托车应当在最右侧的机动车道内通行。
正常情况下，高速公路同方向有两条车道的，大型货车应当在右侧车道内行驶。高速公路同方向有三条以上车道的，大型货车应当在最右侧车道内行驶，不得驶入最左侧车道。
数量上限 · 「不超过一米」
-/
def check_618dfc6ecd17_35 := ceilingMet 1
theorem rule_618dfc6ecd17_35 (actual : Nat) : check_618dfc6ecd17_35 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_618dfc6ecd17_35 0, check_618dfc6ecd17_35 1, check_618dfc6ecd17_35 2) = (true, true, false) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第四十一条　公路客运车辆驾驶人二十四小时内累计驾驶时间不得超过八小时，日间连续驾驶不得超过四小时，夜间连续驾驶不得超过两小时，每次停车休息时间不得少于二十分钟。严禁公路客运车辆夜间通行达不到安全通行条件的三级以下山区公路。
数量上限 · 「不得超过八小时」
-/
def check_618dfc6ecd17_41 := ceilingMet 8
theorem rule_618dfc6ecd17_41 (actual : Nat) : check_618dfc6ecd17_41 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_618dfc6ecd17_41 7, check_618dfc6ecd17_41 8, check_618dfc6ecd17_41 9) = (true, true, false) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第四十八条　在道路上进行养护、维修或者其他作业的机动车及作业人员，应当遵守下列规定：
（一）作业时间尽量避开交通流量高峰期。
（二）车辆开启示警灯和危险报警闪光灯。
（三）在车行道停车作业时，划出作业区，设置围挡，在作业区来车方向白天不少于五十米、夜间不少于一百米的地点设置反光的施工标志或者危险警告标志。在高速公路上应当在作业区来车方向不少于五百米的地点设置反光的施工标志或者危险警告标志。
（四）作业人员按照规定穿戴反光服饰，注意避让来往车辆。
遇有交通阻塞或者其他紧急情况，公安机关交通管理部门可以要求暂时停止道路作业、施工，临时恢复交通。
数量下限 · 「不少于五十米」
-/
def check_618dfc6ecd17_48 := floorMet 50
theorem rule_618dfc6ecd17_48 (actual : Nat) : check_618dfc6ecd17_48 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_618dfc6ecd17_48 49, check_618dfc6ecd17_48 50, check_618dfc6ecd17_48 51) = (false, true, true) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第六十五条　因交通事故当事人处于抢救或者昏迷状态等特殊原因，无法收集证据、且无其他证据证明交通事故事实时，经上一级公安机关交通管理部门批准，交通事故认定时限可以中止计算，但中止时间最长不超过六十日。
中止原因消除后，公安机关交通管理部门应当及时作出交通事故认定。中止时限期满后仍然无法查证交通事故事实的，公安机关交通管理部门应当出具交通事故证明，载明交通事故发生的时间、地点、当事人情况及调查得到的事实，分别送达当事人。
数量上限 · 「不超过六十日」
-/
def check_618dfc6ecd17_65 := ceilingMet 60
theorem rule_618dfc6ecd17_65 (actual : Nat) : check_618dfc6ecd17_65 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_618dfc6ecd17_65 59, check_618dfc6ecd17_65 60, check_618dfc6ecd17_65 61) = (true, true, false) := by decide

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文
第六十七条　机动车与非机动车、行人之间发生交通事故造成人身伤亡、财产损失的，由机动车所投保的保险公司在机动车交通事故责任强制保险责任限额范围内予以赔偿；机动车未参加机动车交通事故责任强制保险的，由机动车一方在相当于相应的强制保险责任限额范围内予以赔偿。依法应当赔偿的数额超过机动车交通事故责任强制保险责任限额的部分，由机动车一方承担赔偿责任，但有证据证明非机动车驾驶人、行人有过错的，按照下列规定适当减轻机动车一方的赔偿责任：
（一）非机动车驾驶人、行人一方负次要责任的，机动车一方承担百分之七十至百分之八十的赔偿责任；
（二）非机动车驾驶人、行人一方负同等责任的，机动车一方承担百分之六十的赔偿责任；
（三）非机动车驾驶人、行人一方负主要责任的，机动车一方承担百分之三十至百分之四十的赔偿责任；
（四）非机动车驾驶人、行人一方负全部责任的，在禁止非机动车和行人通行的高速公路、城市快速路上发生交通事故，机动车一方承担不超过百分之五的赔偿责任；在其他道路上发生交通事故，机动车一方承担不超过百分之十的赔偿责任。
交通事故的损失是由非机动车驾驶人、行人故意碰撞机动车造成的，机动车一方不承担赔偿责任。
非机动车驾驶人、行人与处于合法停放状态的机动车发生交通事故，机动车一方无交通事故责任的，不承担赔偿责任。
比例上限 · 「不超过百分之五」
-/
def check_618dfc6ecd17_67 := fractionMax 5 100
theorem rule_618dfc6ecd17_67 (total part : Nat) :
    check_618dfc6ecd17_67 total part = true ↔ 0 < total ∧ part ≤ total ∧ 100 * part - 5 * total = 0 :=
  fraction_max_excess 5 100 total part
example : (check_618dfc6ecd17_67 100 4, check_618dfc6ecd17_67 100 5, check_618dfc6ecd17_67 100 6, check_618dfc6ecd17_67 0 0, check_618dfc6ecd17_67 100 101) =
    (true, true, false, false, false) := by decide

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文
第三十六条　违反本办法规定，非法运输、携带、邮寄、收购、销售、加工重点保护野生动物或者其产品的，没收实物和违法所得，并处以相当于实物价值三倍以上五倍以下罚款；非法运输、携带、邮寄、收购、加工、销售省保护的有益的或者有重要经济、科学研究价值的陆生野生动物或者其产品的，没收实物和违法所得，并处以相当于实物价值一倍以上三倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_ef334dbfde52_36 := scaledBand 3 5
theorem rule_ef334dbfde52_36 (base paid : Nat) :
    check_ef334dbfde52_36 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_ef334dbfde52_36 101 302, check_ef334dbfde52_36 101 303, check_ef334dbfde52_36 101 505, check_ef334dbfde52_36 101 506, check_ef334dbfde52_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文
第十二条　县级以上河长、湖长应当定期组织开展巡河巡湖工作。总河长、总湖长每年带队巡河巡湖不少于一次，省级河长、湖长每年带队巡河巡湖不少于二次，市级河长、湖长每年带队巡河巡湖不少于三次（每半年不少于一次），县级河长、湖长每季度带队巡河巡湖不少于一次。
乡级河长、湖长每月巡河巡湖不少于一次，村级河长、湖长每周巡河巡湖不少于一次。
数量下限 · 「不少于二次」
-/
def check_87b30ca91a15_12 := floorMet 2
theorem rule_87b30ca91a15_12 (actual : Nat) : check_87b30ca91a15_12 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_87b30ca91a15_12 1, check_87b30ca91a15_12 2, check_87b30ca91a15_12 3) = (false, true, true) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第十四条　家畜定点屠宰企业歇业、停业的，应当提前三日向所在地县级人民政府农业农村主管部门书面报告。因客观原因难以提前报告的，不得晚于歇业、停业次日报告。
家畜定点屠宰企业歇业、停业超过六个月的，在复产前应当向设区的市人民政府农业农村主管部门报告。设区的市人民政府农业农村主管部门应当依法开展监督检查，并对不符合规定条件的依法处理。
家畜定点屠宰企业不再从事家畜屠宰活动的，设区的市人民政府应当依法注销家畜定点屠宰证书，收回家畜定点屠宰标志牌，并向社会公布。
提前量 · 「提前三日」
-/
def check_8049c53ef6ec_14 := leadDifference 3
theorem rule_8049c53ef6ec_14 (actual : Nat) : check_8049c53ef6ec_14 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_8049c53ef6ec_14 2, check_8049c53ef6ec_14 3, check_8049c53ef6ec_14 4) = (-1, 0, 1) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第二十条　进入家畜定点屠宰企业的待宰家畜，应当依法经动物卫生监督机构检疫合格，并附有动物检疫证明和标识。
家畜定点屠宰企业应当建立家畜入厂（点）查验登记制度，依法查验动物检疫证明等文件，核实相关信息，如实记录待宰家畜的来源、种类、数量、动物检疫证明号和供货者名称、地址、联系方式等内容，并保存相关凭证；发现伪造、变造动物检疫证明的，应当及时报告所在地县级人民政府农业农村主管部门；发生动物疫情时，还应当查验、记录运输车辆基本情况。相关记录、凭证保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_8049c53ef6ec_20 := floorMet 2
theorem rule_8049c53ef6ec_20 (actual : Nat) : check_8049c53ef6ec_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8049c53ef6ec_20 1, check_8049c53ef6ec_20 2, check_8049c53ef6ec_20 3) = (false, true, true) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第二十四条　检疫、检验不合格的家畜以及家畜产品，按照国家和省有关规定处理，并如实记录处理情况。处理情况记录保存期限不得少于二年，病死家畜和病害家畜产品无害化处理的监控影像资料保存期限不得少于六十天。
对病死家畜和病害家畜产品进行无害化处理的费用和损失，由各级人民政府结合本地实际予以适当补贴。
数量下限 · 「不得少于二年」
-/
def check_8049c53ef6ec_24 := floorMet 2
theorem rule_8049c53ef6ec_24 (actual : Nat) : check_8049c53ef6ec_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8049c53ef6ec_24 1, check_8049c53ef6ec_24 2, check_8049c53ef6ec_24 3) = (false, true, true) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第二十八条　家畜定点屠宰企业接受委托屠宰家畜的，应当与委托人签订委托屠宰协议，明确家畜产品质量安全责任。委托屠宰协议自协议期满后保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_8049c53ef6ec_28 := floorMet 2
theorem rule_8049c53ef6ec_28 (actual : Nat) : check_8049c53ef6ec_28 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8049c53ef6ec_28 1, check_8049c53ef6ec_28 2, check_8049c53ef6ec_28 3) = (false, true, true) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第三十一条　家畜定点屠宰企业应当建立家畜产品召回制度，发现其生产的家畜产品不符合食品安全标准、有证据证明可能危害人体健康、染疫或者疑似染疫的，应当立即停止屠宰，通知销售者或者委托人，召回已经出厂（点）的家畜产品，如实记录通知和召回情况，并报告所在地县级人民政府农业农村主管部门。
家畜定点屠宰企业应当对召回的家畜产品，按照国家有关规定处理，并如实记录处理情况。相关记录保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_8049c53ef6ec_31 := floorMet 2
theorem rule_8049c53ef6ec_31 (actual : Nat) : check_8049c53ef6ec_31 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8049c53ef6ec_31 1, check_8049c53ef6ec_31 2, check_8049c53ef6ec_31 3) = (false, true, true) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第四十三条　违反本条例规定，未经定点从事家畜屠宰活动的，由县级以上人民政府农业农村主管部门责令关闭，没收家畜、家畜产品、屠宰工具和设备以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款。
冒用或者使用伪造的家畜定点屠宰证书或者家畜定点屠宰标志牌的，依照前款规定处罚。
家畜定点屠宰企业出借、转让家畜定点屠宰证书或者家畜定点屠宰标志牌的，由设区的市人民政府吊销家畜定点屠宰证书，收回家畜定点屠宰标志牌；有违法所得的，由县级以上人民政府农业农村主管部门没收违法所得，并处五万元以上十万元以下罚款。
倍数罚款 · 「十倍以上二十倍以下罚款」
-/
def check_8049c53ef6ec_43 := scaledBand 10 20
theorem rule_8049c53ef6ec_43 (base paid : Nat) :
    check_8049c53ef6ec_43 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_8049c53ef6ec_43 101 1009, check_8049c53ef6ec_43 101 1010, check_8049c53ef6ec_43 101 2020, check_8049c53ef6ec_43 101 2021, check_8049c53ef6ec_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第四十七条　违反本条例规定，家畜定点屠宰企业、其他单位和个人对家畜、家畜产品注水或者注入其他物质的，由县级以上人民政府农业农村主管部门没收注水或者注入其他物质的家畜、家畜产品、注水工具和设备以及违法所得；货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款；对家畜定点屠宰企业或者其他单位的直接负责的主管人员和其他直接责任人员处五万元以上十万元以下罚款。注入其他物质的，并可以由公安机关依照《中华人民共和国食品安全法》的有关规定予以处罚。
家畜定点屠宰企业对家畜、家畜产品注水或者注入其他物质的，除依照前款规定处罚外，还应当由县级以上人民政府农业农村主管部门责令停业整顿；情节严重的，由设区的市人民政府吊销家畜定点屠宰证书，收回家畜定点屠宰标志牌。
倍数罚款 · 「十倍以上二十倍以下罚款」
-/
def check_8049c53ef6ec_47 := scaledBand 10 20
theorem rule_8049c53ef6ec_47 (base paid : Nat) :
    check_8049c53ef6ec_47 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_8049c53ef6ec_47 101 1009, check_8049c53ef6ec_47 101 1010, check_8049c53ef6ec_47 101 2020, check_8049c53ef6ec_47 101 2021, check_8049c53ef6ec_47 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文
第四十八条　违反本条例规定，家畜定点屠宰企业屠宰注水或者注入其他物质的家畜的，由县级以上人民政府农业农村主管部门责令停业整顿，没收注水或者注入其他物质的家畜、家畜产品和违法所得；货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款，对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下罚款；情节严重的，由设区的市人民政府吊销家畜定点屠宰证书，收回家畜定点屠宰标志牌。
倍数罚款 · 「十倍以上二十倍以下罚款」
-/
def check_8049c53ef6ec_48 := scaledBand 10 20
theorem rule_8049c53ef6ec_48 (base paid : Nat) :
    check_8049c53ef6ec_48 base paid = true ↔ 0 < base ∧ 10 * base ≤ paid ∧
      paid - 10 * base ≤ 10 * base :=
  scaled_offset 10 20 base paid (by decide)
example : (check_8049c53ef6ec_48 101 1009, check_8049c53ef6ec_48 101 1010, check_8049c53ef6ec_48 101 2020, check_8049c53ef6ec_48 101 2021, check_8049c53ef6ec_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文
第六十条　违反本条例规定，培训机构采取虚报培训人数或者培训时间等手段套取政府培训补贴的，由人力资源和社会保障等部门责令退回，并处所套取培训补贴数额五倍以上十倍以下罚款，五年内不得参加享受政府培训补贴的招标。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_57e3d3b5b0ff_60 := scaledBand 5 10
theorem rule_57e3d3b5b0ff_60 (base paid : Nat) :
    check_57e3d3b5b0ff_60 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_57e3d3b5b0ff_60 101 504, check_57e3d3b5b0ff_60 101 505, check_57e3d3b5b0ff_60 101 1010, check_57e3d3b5b0ff_60 101 1011, check_57e3d3b5b0ff_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文
第三十二条　在调处山林权属争议中，伪造、涂改证据或者指使、胁迫、诱骗、贿赂他人作伪证的，由当地县级以上人民政府自然资源主管部门视情节轻重，予以警告或者处以二百元以下罚款；国家工作人员有上述行为之一的，应当依法予以处分；构成犯罪的，依法追究刑事责任。
罚款上限 · 「二百元以下罚款」
-/
def check_a044e6e804ab_32 := ceilingMet 20000
theorem rule_a044e6e804ab_32 (actual : Nat) : check_a044e6e804ab_32 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_a044e6e804ab_32 19999, check_a044e6e804ab_32 20000, check_a044e6e804ab_32 20001) = (true, true, false) := by decide

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文
第二十九条　违反本条例第十一条规定牟取暴利的，责令改正，没收违法所得，可以并处违法所得一倍以上五倍以下罚款；情节严重的，责令停业整顿，或者由工商行政管理机关吊销营业执照。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_c771d5297f5d_29 := scaledBand 1 5
theorem rule_c771d5297f5d_29 (base paid : Nat) :
    check_c771d5297f5d_29 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_c771d5297f5d_29 101 100, check_c771d5297f5d_29 101 101, check_c771d5297f5d_29 101 505, check_c771d5297f5d_29 101 506, check_c771d5297f5d_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文
第三十八条　勘察设计、施工、工程监理单位允许其他单位或者个人以本单位名义承揽工程的，责令改正，没收违法所得，对勘察设计单位和工程监理单位处合同约定的勘察费、设计费和监理酬金的一倍以上二倍以下的罚款，对施工单位处工程合同价款百分之二以上百分之四以下的罚款；可以责令停业整顿，降低资质等级；情节严重的，吊销资质证书。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_8d837087e819_38 := scaledBand 1 2
theorem rule_8d837087e819_38 (base paid : Nat) :
    check_8d837087e819_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_8d837087e819_38 101 100, check_8d837087e819_38 101 101, check_8d837087e819_38 101 202, check_8d837087e819_38 101 203, check_8d837087e819_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文
第四十条　在工程发包与承包中索贿、受贿、行贿，构成犯罪的，依法追究刑事责任；不构成犯罪的，分别处以贿赂财物价值一倍以上三倍以下罚款，没收贿赂的财物，对直接负责的主管人员和其他直接责任人员给予处分。
对在工程承包中行贿的承包单位，除依照前款规定处罚外，可以责令停业整顿，降低资质等级或者吊销资质证书。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_8d837087e819_40 := scaledBand 1 3
theorem rule_8d837087e819_40 (base paid : Nat) :
    check_8d837087e819_40 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_8d837087e819_40 101 100, check_8d837087e819_40 101 101, check_8d837087e819_40 101 303, check_8d837087e819_40 101 304, check_8d837087e819_40 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文
第三十一条　应征公民入伍后至授予军衔前，拒绝服兵役被部队退回的，由县级人民政府处以当地当年义务兵家庭优待金标准一倍以上三倍以下罚款，不得被录取为公务员、参照《中华人民共和国公务员法》管理的工作人员，在两年内不得出国、出境或者升学，并作为严重失信行为纳入个人信用记录。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_b1f4b07838ae_31 := scaledBand 1 3
theorem rule_b1f4b07838ae_31 (base paid : Nat) :
    check_b1f4b07838ae_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_b1f4b07838ae_31 101 100, check_b1f4b07838ae_31 101 101, check_b1f4b07838ae_31 101 303, check_b1f4b07838ae_31 101 304, check_b1f4b07838ae_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文
第十条　为了公共利益的需要，确需征收农民集体所有土地的，设区的市、县（市、区）人民政府应当发布征收土地预公告。
征收土地预公告应当包括征收范围、征收目的、征收用途、开展土地现状调查工作的安排、征收土地工作机构及其联系方式等内容。征收土地预公告应当以在拟征收土地所在的乡（镇）、街道和村、村民小组范围内的公共场所张贴等有利于社会公众知晓的方式发布，并在当地人民政府门户网站公布。预公告时间不少于十个工作日。
自征收土地预公告发布之日起，任何单位和个人不得在拟征收范围内抢栽抢建，包括新建、改建、扩建房屋或者其他建筑物、构筑物，种树、种草或者种植其他作物等；违反规定抢栽抢建的，对抢栽抢建部分不予补偿。
数量下限 · 「不少于十个工作日」
-/
def check_d6a105acbdd2_10 := floorMet 10
theorem rule_d6a105acbdd2_10 (actual : Nat) : check_d6a105acbdd2_10 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_d6a105acbdd2_10 9, check_d6a105acbdd2_10 10, check_d6a105acbdd2_10 11) = (false, true, true) := by decide

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文
第十一条　设区的市、县（市、区）人民政府应当召集拟征收土地所有权人、使用权人，对土地的位置、权属、地类、面积以及农村村民住宅、其他地上附着物和青苗等的权属、种类、数量等情况进行土地现状调查，调查结果由参与各方签字确认，同时对被征地农民基本养老保险等参保情况开展调查。
拟征收土地所有权人、使用权人不能参加土地现状调查的，应当书面委托他人参加。不能参加又不委托他人，或者到场参加调查又不签字确认的，拟征收土地的人民政府应当申请公证机构对调查行为以及调查结果进行证据保全。
土地现状调查确认结果应当在拟征收土地所在的乡（镇）、街道和村、村民小组范围内，以在公共场所张贴等有利于社会公众知晓的方式发布，公示时间不少于五个工作日。土地现状调查确认结果公示应当载明异议反馈渠道，拟征收土地所有权人、使用权人对调查确认结果有异议的，应当在公示期内提出，由参加调查的单位复核。
数量下限 · 「不少于五个工作日」
-/
def check_d6a105acbdd2_11 := floorMet 5
theorem rule_d6a105acbdd2_11 (actual : Nat) : check_d6a105acbdd2_11 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_d6a105acbdd2_11 4, check_d6a105acbdd2_11 5, check_d6a105acbdd2_11 6) = (false, true, true) := by decide

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文
第十三条　设区的市、县（市、区）人民政府应当依据社会稳定风险评估结果，结合土地现状调查情况，组织自然资源、财政、住房和城乡建设、人力资源和社会保障、农业农村、林业、民政等有关部门拟定征地补偿安置方案。征地补偿安置方案应当包括征收范围、土地现状、征收目的、补偿方式和标准、安置对象、安置方式、社会保障等内容。
设区的市、县（市、区）人民政府应当在拟征收土地所在的乡（镇）、街道和村、村民小组范围内，以在公共场所张贴等有利于社会公众知晓的方式公告征地补偿安置方案，并在当地人民政府门户网站公布，听取被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人的意见，公告时间不少于三十日。公告应当载明听证权利、办理补偿登记的方式、地点、期限、单位、联系方式、不办理补偿登记的后果以及异议反馈渠道等内容。
拟征收土地所有权人、使用权人应当在公告规定的办理补偿登记期限内，持不动产权属证明材料办理补偿登记。未在规定期限内办理补偿登记的，相关信息按照土地现状调查公示结果确定。
数量下限 · 「不少于三十日」
-/
def check_d6a105acbdd2_13 := floorMet 30
theorem rule_d6a105acbdd2_13 (actual : Nat) : check_d6a105acbdd2_13 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d6a105acbdd2_13 29, check_d6a105acbdd2_13 30, check_d6a105acbdd2_13 31) = (false, true, true) := by decide

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文
第十三条　在公共场地或者公共设施上设置的户外广告设施，其使用期限不超过五年，期满需延长设置期限的，设置者应当于设置期限届满前三十日内向原审批机关办理延期手续。
数量上限 · 「不超过五年」
-/
def check_c1007b3c4dc5_13 := ceilingMet 5
theorem rule_c1007b3c4dc5_13 (actual : Nat) : check_c1007b3c4dc5_13 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_c1007b3c4dc5_13 4, check_c1007b3c4dc5_13 5, check_c1007b3c4dc5_13 6) = (true, true, false) := by decide

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文
第二十一条　张贴印刷品广告，应当持有关证明文件向张贴地工商行政管理部门申请简易登记，注明有效期，到公共广告张贴栏张贴，张贴期限不得超过十五日。
数量上限 · 「不得超过十五日」
-/
def check_c1007b3c4dc5_21 := ceilingMet 15
theorem rule_c1007b3c4dc5_21 (actual : Nat) : check_c1007b3c4dc5_21 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_c1007b3c4dc5_21 14, check_c1007b3c4dc5_21 15, check_c1007b3c4dc5_21 16) = (true, true, false) := by decide

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文
第二十一条　企业、事业单位自行开发、与其他单位合作开发或者引进技术进行二次开发的科技成果，在实施转化投产成功后，开发单位应当连续五年从实施科技成果新增留利中提取不低于百分之五的金额，用于奖励对完成该项科研成果及其转化工作有重要贡献的人员。
比例下限 · 「不低于百分之五」
-/
def check_36dcc2842532_21 := fractionMin 5 100
theorem rule_36dcc2842532_21 (total part : Nat) :
    check_36dcc2842532_21 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_36dcc2842532_21 100 4, check_36dcc2842532_21 100 5, check_36dcc2842532_21 100 6, check_36dcc2842532_21 0 0, check_36dcc2842532_21 100 101) =
    (false, true, true, false, false) := by decide

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文
第二十五条　发生严重干旱和特大干旱，县级以上人民政府在防汛抗旱指挥机构采取本条例第二十四条规定的措施外，还可以采取下列措施：
（一）压减供水指标；
（二）限制或者暂停高耗水行业用水；
（三）限制或者暂停排放工业污水；
（四）缩小农业供水范围或者减少农业供水量；
（五）限时或者限量供应城镇居民生活用水。
采取前款规定的措施，应当提前三天发布公告，告知相关单位和用水户。
提前量 · 「提前三天」
-/
def check_71cb889bf1d7_25 := leadDifference 3
theorem rule_71cb889bf1d7_25 (actual : Nat) : check_71cb889bf1d7_25 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_71cb889bf1d7_25 2, check_71cb889bf1d7_25 3, check_71cb889bf1d7_25 4) = (-1, 0, 1) := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文
第四十五条　利用公共资源建设的旅游景区景点的门票价格实行政府定价或者政府指导价。实行政府定价或者政府指导价的旅游景区景点拟提高门票价格的，应当依法进行听证，提高门票价格应当提前六个月向社会公布。旅游收费项目应当按规定向社会公示。
将不同景区景点的门票或者同一景区景点内不同游览场所的门票设置联票的，联票价格应当低于各单项门票价格之和。旅游者有权选择购买其中的单项票，旅游景区景点不得向旅游者强行出售联票。
旅游景区景点应当按照有关规定，对现役军人、老年人、残疾人、未成年人、全日制在校学生等特定对象减免门票费，并设立明确的标识。鼓励开展优惠、免票活动。
提前量 · 「提前六个月」
-/
def check_d2e73a7c2a80_45 := leadDifference 6
theorem rule_d2e73a7c2a80_45 (actual : Nat) : check_d2e73a7c2a80_45 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_d2e73a7c2a80_45 5, check_d2e73a7c2a80_45 6, check_d2e73a7c2a80_45 7) = (-1, 0, 1) := by decide

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文
第七十一条　违反本条例第四十五条第二款规定，旅游景区景点向旅游者强行出售联票的，由文化和旅游主管部门责令改正，没收违法所得，并处违法所得一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_d2e73a7c2a80_71 := scaledBand 1 5
theorem rule_d2e73a7c2a80_71 (base paid : Nat) :
    check_d2e73a7c2a80_71 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_d2e73a7c2a80_71 101 100, check_d2e73a7c2a80_71 101 101, check_d2e73a7c2a80_71 101 505, check_d2e73a7c2a80_71 101 506, check_d2e73a7c2a80_71 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文
第十九条　旅游景区应当公布景区主管部门核定的游客最大承载量，发布景区即时游客量。旅游景区达到最大游客承载量百分之八十时，应当发布旅游景区承载量预警信息，及时向当地人民政府报告。旅游者数量可能达到最大承载量时，旅游景区和当地人民政府应当及时采取分散、疏导等措施。
旅游景区在节假日期间或者部分游览区实行分时段预约参观的，应当提前十五日向社会公布。
对于未开放的区域和经营项目，旅游景区应当以明示的方式事先向旅游者作出说明或者警示。
提前量 · 「提前十五日」
-/
def check_eaf6eb99cbef_19 := leadDifference 15
theorem rule_eaf6eb99cbef_19 (actual : Nat) : check_eaf6eb99cbef_19 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_eaf6eb99cbef_19 14, check_eaf6eb99cbef_19 15, check_eaf6eb99cbef_19 16) = (-1, 0, 1) := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文
第二十七条　旅游购物场所应当证照齐全，在醒目位置标明旅游咨询和投诉电话。购物场所应当安装内外全景、购物全过程的视频监控系统，视频监控信息记录保存时间不少于三十日。
旅游购物场所经营者应当向旅游者提供发票等购货凭证。
数量下限 · 「不少于三十日」
-/
def check_eaf6eb99cbef_27 := floorMet 30
theorem rule_eaf6eb99cbef_27 (actual : Nat) : check_eaf6eb99cbef_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_eaf6eb99cbef_27 29, check_eaf6eb99cbef_27 30, check_eaf6eb99cbef_27 31) = (false, true, true) := by decide

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文
第三十一条　提供老年旅游服务的经营者，应当对老年旅游存在的潜在风险、老年旅游者的身体健康要求等做好安全提醒。旅行社组织、接待老年旅游团，应当配备具有紧急物理救护等业务技能、了解一般医疗常识、具有至少三年导游从业经验的领队或者导游，并选择适合老年旅游者身体条件、适宜老年旅游者的旅游景点和游览、娱乐项目，不得安排高风险或者高强度的旅游项目。
数量下限 · 「至少三年」
-/
def check_eaf6eb99cbef_31 := floorMet 3
theorem rule_eaf6eb99cbef_31 (actual : Nat) : check_eaf6eb99cbef_31 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_eaf6eb99cbef_31 2, check_eaf6eb99cbef_31 3, check_eaf6eb99cbef_31 4) = (false, true, true) := by decide

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文
第三十六条　无线电管理机构进行监督检查时，执法人员不得少于两人，并出示执法证件。被检查单位和个人应当予以配合，不得拒绝、妨碍或者阻挠。
数量下限 · 「不得少于两人」
-/
def check_7afb6123e475_36 := floorMet 2
theorem rule_7afb6123e475_36 (actual : Nat) : check_7afb6123e475_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7afb6123e475_36 1, check_7afb6123e475_36 2, check_7afb6123e475_36 3) = (false, true, true) := by decide

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文
第二条　保护未成年人应当坚持最有利于未成年人的原则，依法保障未成年人的生存权、发展权、受保护权、参与权等权利。
未成年人保护工作，应当坚持党委领导、政府主导、部门联动、学校和家庭尽责、社会协同、公众参与、法治保障。
本条例所称未成年人是指未满十八周岁的公民。
未满周岁 · 「未满十八周岁」
-/
def check_83579ad42747_2 := younger 18
theorem rule_83579ad42747_2 (actual : Nat) : check_83579ad42747_2 actual = true ↔ 0 < 18 - actual :=
  younger_gap 18 actual
example : (check_83579ad42747_2 17, check_83579ad42747_2 18, check_83579ad42747_2 19) = (true, false, false) := by decide

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文
第十三条　未成年人的父母或者其他监护人应当为未成年人提供安全的家庭生活环境，及时排除引发触电、烧伤、烫伤、中毒、跌落等伤害的安全隐患。
未成年人的父母或者其他监护人应当提高户外安全保护意识，防止未成年人被拐卖或者走失，避免发生溺水、动物伤害等事故。未满十四周岁的未成年人参加游泳以及乘坐游乐设施、客运索道等具有危险性的活动，应当有未成年人的父母或者其他成年人陪同。
未成年人的父母或者其他监护人应当教育未成年人遵守交通法规，增强交通安全意识；为乘坐家庭乘用车的学龄前儿童按照规定配备儿童安全座椅并安排在后排座位就坐；不得让未成年人驾驶机动车或者违反规定在道路上驾驶非机动车。
未满周岁 · 「未满十四周岁」
-/
def check_83579ad42747_13 := younger 14
theorem rule_83579ad42747_13 (actual : Nat) : check_83579ad42747_13 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_83579ad42747_13 13, check_83579ad42747_13 14, check_83579ad42747_13 15) = (true, false, false) := by decide

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文
第十四条　未成年人的父母或者其他监护人不得使未满八周岁或者由于身体、心理原因需要特别照顾的未成年人处于无人看护状态，或者将其交由无民事行为能力、限制民事行为能力、患有严重传染性疾病或者其他不适宜的人员临时照护。
未成年人的父母或者其他监护人不得使未满十六周岁的未成年人脱离监护单独生活。
未满周岁 · 「未满八周岁」
-/
def check_83579ad42747_14 := younger 8
theorem rule_83579ad42747_14 (actual : Nat) : check_83579ad42747_14 actual = true ↔ 0 < 8 - actual :=
  younger_gap 8 actual
example : (check_83579ad42747_14 7, check_83579ad42747_14 8, check_83579ad42747_14 9) = (true, false, false) := by decide

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文
第二十八条　国家机关、居民委员会、村民委员会、密切接触未成年人的单位及其工作人员，在工作中发现下列情形的，应当立即向公安、民政、教育等部门报告：
（一）未成年人的生殖器官、隐私部位遭受或者疑似遭受非正常损伤的；
（二）不满十四周岁的女性未成年人遭受或者疑似遭受性侵害、怀孕、流产的；
（三）十四周岁以上女性未成年人遭受或者疑似遭受性侵害而怀孕、流产的；
（四）未成年人身体存在多处损伤、严重营养不良、意识不清，存在或者疑似存在受到家庭暴力、欺凌、虐待、殴打或者被人麻醉等情形的；
（五）未成年人因自杀、自残、工伤、中毒、被人麻醉、殴打等非正常原因导致伤残、死亡情形的；
（六）未成年人被遗弃或者长期处于无人照料状态的；
（七）发现未成年人来源不明、失踪或者被拐卖、收买的；
（八）发现未成年人与他人以夫妻名义共同生活、生育的；
（九）发现未成年人被组织乞讨的；
（十）其他严重侵害未成年人身心健康的情形或者未成年人正在面临不法侵害危险的。
未满周岁 · 「不满十四周岁」
-/
def check_83579ad42747_28 := younger 14
theorem rule_83579ad42747_28 (actual : Nat) : check_83579ad42747_28 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_83579ad42747_28 13, check_83579ad42747_28 14, check_83579ad42747_28 15) = (true, false, false) := by decide

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文
第三十八条　任何组织或者个人处理不满十四周岁未成年人个人信息的，应当征得未成年人的父母或者其他监护人同意，但法律、行政法规另有规定的除外。
新闻媒体采访报道涉及未成年人事件，应当客观、审慎和适度，不得违法披露未成年人的姓名、住所、学校、照片、图像以及其他可能识别出未成年人身份的资料，不得侵犯未成年人的名誉、隐私和其他合法权益。新闻媒体应当对所获得的未成年人及其家庭等相关信息予以保密。
未满周岁 · 「不满十四周岁」
-/
def check_83579ad42747_38 := younger 14
theorem rule_83579ad42747_38 (actual : Nat) : check_83579ad42747_38 actual = true ↔ 0 < 14 - actual :=
  younger_gap 14 actual
example : (check_83579ad42747_38 13, check_83579ad42747_38 14, check_83579ad42747_38 15) = (true, false, false) := by decide

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文
第四十八条　网络直播服务提供者不得为未满十六周岁的未成年人提供网络直播发布者账号注册服务；为年满十六周岁的未成年人提供网络直播发布者账号注册服务时，应当对其身份信息进行认证，并征得其父母或者其他监护人同意。
禁止违反规定为未成年人提供现金充值、礼物购买、在线支付等网络直播打赏服务。
未满周岁 · 「未满十六周岁」
-/
def check_83579ad42747_48 := younger 16
theorem rule_83579ad42747_48 (actual : Nat) : check_83579ad42747_48 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_83579ad42747_48 15, check_83579ad42747_48 16, check_83579ad42747_48 17) = (true, false, false) := by decide

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文
第六十五条　本省对留守未成年人和困境未成年人实行特别保护。
本条例所称的留守未成年人，包括下列未满十六周岁的人员：
（一）因父母双方外出务工不能随父母共同生活的未成年人；
（二）因父母一方外出务工另一方无监护能力的未成年人；
（三）因其他原因父母在一定期限内不能完全履行监护职责的未成年人。
本条例所称的困境未成年人，包括下列人员：
（一）因家庭贫困导致生活、就医、就学等困难的未成年人；
（二）因自身残疾导致康复、照料、护理和社会融入等困难的未成年人；
（三）因家庭监护缺失或者监护不当遭受虐待、遗弃、意外伤害等导致人身安全受到威胁或者侵害的未成年人；
（四）因其他原因导致基本生存、发展和受保护危机等困难需要救助的未成年人。
未满周岁 · 「未满十六周岁」
-/
def check_83579ad42747_65 := younger 16
theorem rule_83579ad42747_65 (actual : Nat) : check_83579ad42747_65 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_83579ad42747_65 15, check_83579ad42747_65 16, check_83579ad42747_65 17) = (true, false, false) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第四条　村民委员会每届任期五年，届满应当及时举行换届选举。因特殊原因需要提前或者延期选举的，由村民委员会提出申请，经村民会议或者村民代表会议讨论通过后，由乡、民族乡、镇人民政府报县（市、区）人民政府批准。提前或者延期选举的时间一般不超过六个月。
村民委员会成员可以连选连任。
数量上限 · 「不超过六个月」
-/
def check_996a48c15d98_4 := ceilingMet 6
theorem rule_996a48c15d98_4 (actual : Nat) : check_996a48c15d98_4 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_996a48c15d98_4 5, check_996a48c15d98_4 6, check_996a48c15d98_4 7) = (true, true, false) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第十二条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
村民年龄的计算从出生年月起至选举年月止。村民的出生年月以其身份证为准；无身份证的，以户籍登记为准。
年满周岁 · 「年满十八周岁」
-/
def check_996a48c15d98_12 := floorMet 18
theorem rule_996a48c15d98_12 (actual : Nat) : check_996a48c15d98_12 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_996a48c15d98_12 17, check_996a48c15d98_12 18, check_996a48c15d98_12 19) = (false, true, true) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第十七条　村民委员会成员候选人，由村民选举委员会集中召集登记参加选举的村民填写提名票产生。提名候选人应当由登记参加选举的村民过半数参加。
提名村民委员会成员候选人应当按照职务提名，每个登记参加选举的村民提出每项职务的候选人人数不得超过应选人数。
提名村民委员会成员候选人应当有妇女名额；多民族村民居住的村应当有人数较少的民族的成员。
过半数 · 「过半数」
-/
def check_996a48c15d98_17 := moreThanHalf
theorem rule_996a48c15d98_17 (total yes : Nat) :
    check_996a48c15d98_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_996a48c15d98_17 6 3, check_996a48c15d98_17 6 4, check_996a48c15d98_17 5 3, check_996a48c15d98_17 5 6, check_996a48c15d98_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第二十条　投票选举前，村民选举委员会应当做好下列选举准备工作：
（一）核实参加选举的村民；
（二）办理委托投票；
（三）提前三日公布选举投票的具体时间、地点和投票方式、方法；
（四）提出唱票、计票、监票及其他选举工作人员名单；
（五）准备票箱和选票，布置选举大会会场和投票站；
（六）其他选举准备工作。
提前量 · 「提前三日」
-/
def check_996a48c15d98_20 := leadDifference 3
theorem rule_996a48c15d98_20 (actual : Nat) : check_996a48c15d98_20 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_996a48c15d98_20 2, check_996a48c15d98_20 3, check_996a48c15d98_20 4) = (-1, 0, 1) := by decide

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文
第四十一条　村民委员会成员因辞职、罢免、职务终止、死亡等原因出现缺额，且本届村民委员会任期尚有一年以上的，由村民会议或者村民代表会议在三个月内进行补选。村民委员会成员出缺造成村民委员会中没有妇女成员的，应当补选妇女成员。
补选由村民委员会主持。以村民会议进行补选的，候选人的产生及选举程序按照本办法第四章、第五章的有关规定办理；以村民代表会议进行补选的，候选人由村民代表会议组成人员过半数参加提名，提名有效，并按照本办法第十八条第一款规定的差额数将得票多的确定为正式候选人。村民代表会议组成人员的三分之二以上参加投票，选举有效，获得选票数多的候选人当选，但获得的选票数应当超过所投票数的半数。
补选的村民委员会成员的任期至本届村民委员会任期届满时止。
过半数 · 「过半数」
-/
def check_996a48c15d98_41 := moreThanHalf
theorem rule_996a48c15d98_41 (total yes : Nat) :
    check_996a48c15d98_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_996a48c15d98_41 6 3, check_996a48c15d98_41 6 4, check_996a48c15d98_41 5 3, check_996a48c15d98_41 5 6, check_996a48c15d98_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文
第十六条　严格控制在村镇规划区内进行临时建设。确需建设的，必须经乡（镇）人民政府审查同意后，依法办理临时建设用地审批手续。
临时建设的建筑物及其附属设施应当在批准的使用期满前自行拆除，并负责清理场地，恢复原貌。临时使用期限最长不超过两年。
禁止在临时建设用地上建设永久性建筑物、构筑物和其他设施。
数量上限 · 「不超过两年」
-/
def check_c1bc5351dba3_16 := ceilingMet 2
theorem rule_c1bc5351dba3_16 (actual : Nat) : check_c1bc5351dba3_16 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_c1bc5351dba3_16 1, check_c1bc5351dba3_16 2, check_c1bc5351dba3_16 3) = (true, true, false) := by decide

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文
第二十条　不得跨国道、省道规划建设村镇。在公路一侧规划建设村镇、集贸市场的，其建筑物边缘与公路边沟外缘的间距为：国道不少于二十米，省道不少于十五米，县道不少于十米，乡道不少于五米。
历史形成的跨国道、省道的村镇，应当根据具体情况逐步调整改造。
数量下限 · 「不少于二十米」
-/
def check_c1bc5351dba3_20 := floorMet 20
theorem rule_c1bc5351dba3_20 (actual : Nat) : check_c1bc5351dba3_20 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_c1bc5351dba3_20 19, check_c1bc5351dba3_20 20, check_c1bc5351dba3_20 21) = (false, true, true) := by decide

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文
第三十八条　有下列行为之一的，由县级人民政府建设主管部门责令停止设计或者施工，限期改正，并可对设计单位处合同约定的设计费一倍以上二倍以下的罚款；对施工单位处工程合同价款百分之二以上百分之四以下的罚款：
（一）未取得设计资质证书或者未按设计资质证书规定的经营范围承揽设计的；
（二）未取得施工资质证书或者超越规定经营范围承揽施工的；
（三）不按有关技术规定施工或者使用不符合工程质量要求的建筑材料和建筑构件的；
（四）未按设计图纸施工或者擅自修改设计图纸的。
取得设计或者施工资质证书的勘察设计、施工单位，为无证单位提供资质证书，超越规定的经营范围，承担设计、施工任务或者设计、施工的质量不符合要求，情节严重的，由原发证机关吊销设计或者施工的资质证书。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_c1bc5351dba3_38 := scaledBand 1 2
theorem rule_c1bc5351dba3_38 (base paid : Nat) :
    check_c1bc5351dba3_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_c1bc5351dba3_38 101 100, check_c1bc5351dba3_38 101 101, check_c1bc5351dba3_38 101 202, check_c1bc5351dba3_38 101 203, check_c1bc5351dba3_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文
第二十二条　林产品生产企业、林业专业合作经济组织应当建立林产品生产记录，如实记载下列事项：
（一）使用肥料、农药、兽药、饲料和饲料添加剂、保鲜剂、漂白剂、防腐剂等投入品的名称、来源、用量和日期；
（二）植物病虫害、驯养的野生动物疫病的发生和防治情况；
（三）采集、屠宰、销售的日期和地点；
（四）产品检测记录和检测报告。
林产品生产记录保存期不得少于两年。禁止伪造林产品生产记录。
鼓励其他林产品生产者建立林产品生产记录。
数量下限 · 「不得少于两年」
-/
def check_cf7acbb8e847_22 := floorMet 2
theorem rule_cf7acbb8e847_22 (actual : Nat) : check_cf7acbb8e847_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_cf7acbb8e847_22 1, check_cf7acbb8e847_22 2, check_cf7acbb8e847_22 3) = (false, true, true) := by decide

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文
第三十九条　违反本条例第二十一条第三项、第四项规定的，由县级以上人民政府林业主管部门责令改正，货值金额不足五千元的，并处二万元罚款；货值金额五千元以上不足一万元的，并处五万元罚款；货值金额一万元以上的，并处货值金额五倍以上十倍以下罚款。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_cf7acbb8e847_39 := scaledBand 5 10
theorem rule_cf7acbb8e847_39 (base paid : Nat) :
    check_cf7acbb8e847_39 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_cf7acbb8e847_39 101 504, check_cf7acbb8e847_39 101 505, check_cf7acbb8e847_39 101 1010, check_cf7acbb8e847_39 101 1011, check_cf7acbb8e847_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文
第五十条　违反本条例第二十五条第二款规定的，由县级以上人民政府林业主管部门责令停止采种行为，没收所采林木种子，并处所采林木种子货值金额二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_061885a49bbc_50 := scaledBand 2 5
theorem rule_061885a49bbc_50 (base paid : Nat) :
    check_061885a49bbc_50 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_061885a49bbc_50 101 201, check_061885a49bbc_50 101 202, check_061885a49bbc_50 101 505, check_061885a49bbc_50 101 506, check_061885a49bbc_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文
第二十八条　地方标准、团体标准、企业标准的制定主体，应当根据经济社会发展和技术进步的要求组织对标准进行复审，复审周期一般不超过五年。
复审并修订的地方标准应当重新公布；团体标准与企业标准应当按照本条例有关规定重新公开。
数量上限 · 「不超过五年」
-/
def check_21da0d8f9015_28 := ceilingMet 5
theorem rule_21da0d8f9015_28 (actual : Nat) : check_21da0d8f9015_28 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_21da0d8f9015_28 4, check_21da0d8f9015_28 5, check_21da0d8f9015_28 6) = (true, true, false) := by decide

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文
第二十九条　属于国家所有的档案及其复制件以及非国有企业、社会服务机构等单位和个人形成的对国家和社会具有重要保存价值或者应当保密的档案及其复制件，禁止擅自运送、邮寄、携带出境或者通过互联网传输出境。确需出境的，应当提前三十日报省档案主管部门审查批准，海关凭批准文件查验放行；依法由国家档案主管部门批准的，按照国家有关规定办理。
档案或者复制件出境涉及数据出境的，还应当符合国家关于数据出境的规定。
提前量 · 「提前三十日」
-/
def check_df63097d177b_29 := leadDifference 30
theorem rule_df63097d177b_29 (actual : Nat) : check_df63097d177b_29 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_df63097d177b_29 29, check_df63097d177b_29 30, check_df63097d177b_29 31) = (-1, 0, 1) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第三十五条　森林采伐实行限额采伐制度。县级以上人民政府应当根据用材林的消耗量低于生长量的原则，批准森林采伐限额，并严格控制本地区的森林采伐量。
省人民政府应当将国家下达本省的年森林采伐限额，下达到县（市、区）和限额编制单位。
省人民政府林业主管部门应当根据年森林采伐限额制定年度木材生产计划，并下达到县级人民政府林业主管部门，县级人民政府林业主管部门或者其委托的乡镇人民政府应当将木材生产计划分配给林木所有者。木材生产计划的分配应当在所在地进行公示，公示时间不得少于七个工作日。
数量下限 · 「不得少于七个工作日」
-/
def check_793c1186639c_35 := floorMet 7
theorem rule_793c1186639c_35 (actual : Nat) : check_793c1186639c_35 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_793c1186639c_35 6, check_793c1186639c_35 7, check_793c1186639c_35 8) = (false, true, true) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第五十条　集体森林、林木和林地，按照下列规定确定权属：
（一）依法划定的自留山归农户长期无偿使用，山上的林木归其所有，自留山可以依法继承。
（二）依法确定的家庭承包山，承包期限为三十年至七十年，可以依法继承，山上林木归家庭承包户所有。
（三）自留山、依法确定的家庭承包山抛荒三年以上的，由农村集体经济组织实施造林，但不得改变其使用权的归属，所造林木的收益可以由农村集体经济组织与林地权利人协商分成比例；农村集体经济组织的分成比例不低于百分之七十，林木采伐后，林地交还林地权利人经营管理。
（四）由农村集体经济组织统一经营的森林、林木和林地，可以按人口折算人均面积，实行承包经营，也可以折股分配给集体内部成员均等持有；以其他方式承包经营的，应当进行评估，依法转让。折股收益的百分之七十和转让费的百分之七十以上，由农村集体经济组织内部成员平均分配，其他部分用于林业发展和公益事业。本条例实施前，已依法以其他方式承包经营的集体森林、林木和林地，其经营权和林木所有权依当时约定。
确定集体森林、林木和林地权属时，应当经本集体经济组织的村民会议三分之二以上成员或者村民代表会议三分之二以上代表同意，并依法签订承包（流转）合同，依法发放林权证。
比例下限 · 「不低于百分之七十」
-/
def check_793c1186639c_50 := fractionMin 70 100
theorem rule_793c1186639c_50 (total part : Nat) :
    check_793c1186639c_50 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_793c1186639c_50 100 69, check_793c1186639c_50 100 70, check_793c1186639c_50 100 71, check_793c1186639c_50 0 0, check_793c1186639c_50 100 101) =
    (false, true, true, false, false) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第五十五条　违反本条例规定，利用天然阔叶林烧制木炭的，由县级以上人民政府林业主管部门责令改正，没收非法烧制的木炭和违法所得；情节严重的，并处非法烧制的木炭价值一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_793c1186639c_55 := scaledBand 1 3
theorem rule_793c1186639c_55 (base paid : Nat) :
    check_793c1186639c_55 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_793c1186639c_55 101 100, check_793c1186639c_55 101 101, check_793c1186639c_55 101 303, check_793c1186639c_55 101 304, check_793c1186639c_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第五十六条　违反本条例规定进行毁林开垦、采石、采砂、取土、种果，或者封育期间在封育区域内砍柴、采挖药材、挖取树蔸，以及有其他毁林或者不利于森林植被恢复的行为，致使森林、林木受到毁坏的，应当依法赔偿损失；县级以上人民政府林业主管部门应当责令其停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以处毁坏林木价值一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_793c1186639c_56 := scaledBand 1 5
theorem rule_793c1186639c_56 (base paid : Nat) :
    check_793c1186639c_56 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_793c1186639c_56 101 100, check_793c1186639c_56 101 101, check_793c1186639c_56 101 505, check_793c1186639c_56 101 506, check_793c1186639c_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第五十七条　违反本条例规定，未经批准取得木材经营许可证，在林区擅自经营木材的，由县级以上人民政府林业主管部门没收非法经营的木材和违法所得，并处违法所得一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_793c1186639c_57 := scaledBand 1 2
theorem rule_793c1186639c_57 (base paid : Nat) :
    check_793c1186639c_57 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_793c1186639c_57 101 100, check_793c1186639c_57 101 101, check_793c1186639c_57 101 202, check_793c1186639c_57 101 203, check_793c1186639c_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第五十八条　违反本条例规定，非法收购、销售、加工无林木采伐许可证或者无其他合法来源证明的木材的，由县级以上人民政府林业主管部门没收非法收购、销售、加工的木材或者违法所得，并处没收木材价值一倍以上三倍以下的罚款；情节严重的，可以吊销其经营许可证。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_793c1186639c_58 := scaledBand 1 3
theorem rule_793c1186639c_58 (base paid : Nat) :
    check_793c1186639c_58 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_793c1186639c_58 101 100, check_793c1186639c_58 101 101, check_793c1186639c_58 101 303, check_793c1186639c_58 101 304, check_793c1186639c_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文
第六十一条　违反本条例规定，以伪装、藏匿等方式逃避检查或者拒不接受检查强行运输木材的，由县级以上人民政府林业主管部门没收运费，并对承运人处运费一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_793c1186639c_61 := scaledBand 1 3
theorem rule_793c1186639c_61 (base paid : Nat) :
    check_793c1186639c_61 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_793c1186639c_61 101 100, check_793c1186639c_61 101 101, check_793c1186639c_61 101 303, check_793c1186639c_61 101 304, check_793c1186639c_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文
第二十九条　转让期限届满时，森林资源郁闭成林的，其郁闭度不得低于0.6；未郁闭成林的新造林地，其造林合格率和成活率不得低于百分之八十五。
比例下限 · 「不得低于百分之八十五」
-/
def check_9b197cccc512_29 := fractionMin 85 100
theorem rule_9b197cccc512_29 (total part : Nat) :
    check_9b197cccc512_29 total part = true ↔ 0 < total ∧ part ≤ total ∧ 85 * total - 100 * part = 0 :=
  fraction_min_gap 85 100 total part
example : (check_9b197cccc512_29 100 84, check_9b197cccc512_29 100 85, check_9b197cccc512_29 100 86, check_9b197cccc512_29 0 0, check_9b197cccc512_29 100 101) =
    (false, true, true, false, false) := by decide

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文
第三十九条　在林区依托森林资源从事旅游活动的景区景点经营单位，应当采取森林防火措施，落实森林防火责任，每年将不低于百分之三的门票收入用于本单位经营区域的森林防火。
比例下限 · 「不低于百分之三」
-/
def check_06fceebdb4c2_39 := fractionMin 3 100
theorem rule_06fceebdb4c2_39 (total part : Nat) :
    check_06fceebdb4c2_39 total part = true ↔ 0 < total ∧ part ≤ total ∧ 3 * total - 100 * part = 0 :=
  fraction_min_gap 3 100 total part
example : (check_06fceebdb4c2_39 100 2, check_06fceebdb4c2_39 100 3, check_06fceebdb4c2_39 100 4, check_06fceebdb4c2_39 0 0, check_06fceebdb4c2_39 100 101) =
    (false, true, true, false, false) := by decide

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文
第二十八条　未取得许可证从事水产种苗生产的，责令停止生产，没收其违法所得，并处违法所得一倍以上五倍以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_e4d6dc9cb056_28 := scaledBand 1 5
theorem rule_e4d6dc9cb056_28 (base paid : Nat) :
    check_e4d6dc9cb056_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_e4d6dc9cb056_28 101 100, check_e4d6dc9cb056_28 101 101, check_e4d6dc9cb056_28 101 505, check_e4d6dc9cb056_28 101 506, check_e4d6dc9cb056_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文
第三十一条　违反本条例第二十一条第一款规定的，责令其停止经营、生产，没收其违法所得，并处违法所得一倍以上五倍以下罚款；给使用者造成损失的，当事人应当承担赔偿责任。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_e4d6dc9cb056_31 := scaledBand 1 5
theorem rule_e4d6dc9cb056_31 (base paid : Nat) :
    check_e4d6dc9cb056_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_e4d6dc9cb056_31 101 100, check_e4d6dc9cb056_31 101 101, check_e4d6dc9cb056_31 101 505, check_e4d6dc9cb056_31 101 506, check_e4d6dc9cb056_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文
第二十三条　国有水利工程及其配套设施，由县级以上人民政府水行政主管部门依照下列规定标准，报请县级以上人民政府划定管理范围和保护范围：
（一）保护农田五万亩以上的圩堤，其管理范围为迎水面堤脚外三十米至五十米（水平距离，下同），背水面距堤脚外（其中险段为压浸台脚外）不少于三十米；在堤内外的管理范围边缘各延伸八十米至二百米为保护范围。
（二）水库库区设计洪水位以下（包括库内岛屿），大坝两端周边和下游坝脚外，大型水库不少于一百米，中型水库不少于五十米（非主要副坝可适当减少），水电站大坝两端、下游坝脚外，厂房周边不少于五十米，溢洪道、泄水闸两侧各十米至二十米为管理范围；管理范围边缘外延一百米至五百米为保护范围。
（三）大型水闸上下游河道各二百米至五百米、左右边墩翼墙外五十米至二百米，中型水闸上下游河道各一百米至二百五十米、左右边墩翼墙外二十五米至一百米，大型泵房及进出水池口外五十米，中型泵房及进出水池口外三十米至五十米为上述工程的管理范围。以上工程根据实际需要划定保护范围。
（四）五万亩以上灌区的干支渠的设计开挖边线或者堤脚外设计边坡一米至五米（边山渠道开挖线外五米至十米），渠道配套的建筑物边线外五米至十米为管理范围。渠道根据实际需要划定保护范围。
（五）其他圩堤、小型水库、涵闸、泵站、五万亩以下灌区渠道工程等，可参照本款第一项至第四项规定的标准划定管理范围和保护范围。
集体经济组织、个人和其他组织投资兴建的水利工程管理范围和保护范围，由水利工程经营管理者依照前款规定报请县级人民政府划定。
城市规划区内的水利工程管理范围和保护范围，由水行政主管部门会同住房和城乡建设、自然资源、林业等部门提出划定方案，报请本级人民政府划定。
数量下限 · 「不少于三十米」
-/
def check_1719c6a94816_23 := floorMet 30
theorem rule_1719c6a94816_23 (actual : Nat) : check_1719c6a94816_23 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1719c6a94816_23 29, check_1719c6a94816_23 30, check_1719c6a94816_23 31) = (false, true, true) := by decide

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文
第五十九条　违反本条例规定，船员在船上临水作业时未规范穿着救生衣的，责令改正，可以处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_44737141bb83_59 := ceilingMet 50000
theorem rule_44737141bb83_59 (actual : Nat) : check_44737141bb83_59 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_44737141bb83_59 49999, check_44737141bb83_59 50000, check_44737141bb83_59 50001) = (true, true, false) := by decide

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文
第八条　排污单位可以自行或者委托运行维护机构对自动监测设备进行运行维护。运行维护应当遵守以下规定：
（一）自动监测设备的使用、运行、维护符合有关监测规范；
（二）在国务院和省人民政府生态环境主管部门的自动监控平台实时记录运行维护台账，原始监测记录的保存期限不得少于五年；
（三）自动监测设备发生故障不能正常使用的，排污单位应当及时向生态环境主管部门报告并检修，故障期间应当按照规定和监测规范采用人工替代监测方法报送数据。设备五日内无法修复的，应当按照规定使用备用设备。自动监测设备确需拆除、停运、更换、移动、改变的，应当事先报设区的市人民政府生态环境主管部门同意。
排污单位可以自行或者委托生态环境监测机构开展人工替代监测、校验、比对试验等监测活动。自行开展监测的，应当符合监测规范要求；受委托的生态环境监测机构应当具有相应检验检测机构资质，使用检定合格的计量器具开展生态环境监测活动，并出具真实、准确的监测报告。
数量下限 · 「不得少于五年」
-/
def check_323badb83ed1_8 := floorMet 5
theorem rule_323badb83ed1_8 (actual : Nat) : check_323badb83ed1_8 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_323badb83ed1_8 4, check_323badb83ed1_8 5, check_323badb83ed1_8 6) = (false, true, true) := by decide

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文
第二十五条　国有河道工程及设施，由河道主管机关依照下列标准报请县级以上人民政府划定管理范围和保护范围：
（一）赣东大堤、抚西大堤、富大有堤、九江长江大堤（九江市区至瑞昌市码头镇）其管理范围为迎水面和背水面堤脚外不少于五十米（水平距离，下同）；保护耕地五万亩以上的其他重点堤防，其管理范围为迎水面和背水面堤脚外不少于三十米；其他堤防的管理范围，迎水面和背水面堤脚外不少于二十米。其中险段自压浸台脚起算。
（二）水闸、泵站工程的管理范围和保护范围按照《江西省水利工程条例》的有关规定，结合工程实际划定。
（三）其他河道工程及设施的管理范围和保护范围参照堤防、水闸、泵站工程标准划定。
前款第一项三类堤防的管理范围边缘分别外延二百米、一百五十米、一百米，为保护范围。
划定河道工程及设施的管理范围，应当依照土地管理的法律、法规办理有关手续。
数量下限 · 「不少于五十米」
-/
def check_228549236539_25 := floorMet 50
theorem rule_228549236539_25 (actual : Nat) : check_228549236539_25 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_228549236539_25 49, check_228549236539_25 50, check_228549236539_25 51) = (false, true, true) := by decide

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文
第四十二条　违反本条例规定，从事采砂、运砂船舶建造的单位未按照国家船舶强制性标准进行生产的，由县级以上人民政府船舶工业主管部门责令停止生产；并由标准化主管部门没收船舶，监督销毁或者作必要技术处理，处以该船舶价值金额百分之二十以上百分之五十以下的罚款，对有关责任者处以五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_7414f8ad09ff_42 := ceilingMet 500000
theorem rule_7414f8ad09ff_42 (actual : Nat) : check_7414f8ad09ff_42 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_7414f8ad09ff_42 499999, check_7414f8ad09ff_42 500000, check_7414f8ad09ff_42 500001) = (true, true, false) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第四十九条　已交付业主的房屋，物业服务费用由业主承担。未交付业主的房屋，物业服务费用由建设单位承担。
建设单位限定购房人办理交付手续的时间不得少于两个月。
数量下限 · 「不得少于两个月」
-/
def check_6f620ce6e5e2_49 := floorMet 2
theorem rule_6f620ce6e5e2_49 (actual : Nat) : check_6f620ce6e5e2_49 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_6f620ce6e5e2_49 1, check_6f620ce6e5e2_49 2, check_6f620ce6e5e2_49 3) = (false, true, true) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第五十二条　物业服务合同期限届满的九十日前，业主委员会应当组织召开业主大会对续聘或者另聘物业服务企业作出决定。业主大会决定续聘且物业服务企业接受的，业主委员会与物业服务企业应当在物业服务合同届满前重新签订物业服务合同。
物业服务企业在物业服务合同期限届满后不再为该物业管理区域提供物业服务的，应当提前九十日书面告知业主或者业主委员会，但是合同对通知期限另有约定的除外。物业服务合同终止前，物业服务企业不得擅自停止服务。
物业服务合同期限届满后，业主大会没有作出续聘或者另聘物业服务企业决定，物业服务企业按照原合同继续提供服务的，原合同权利义务延续。在合同权利义务延续期间，任何一方提出终止合同的，应当提前六十日书面告知对方。
提前量 · 「提前九十日」
-/
def check_6f620ce6e5e2_52 := leadDifference 90
theorem rule_6f620ce6e5e2_52 (actual : Nat) : check_6f620ce6e5e2_52 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_6f620ce6e5e2_52 89, check_6f620ce6e5e2_52 90, check_6f620ce6e5e2_52 91) = (-1, 0, 1) := by decide

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文
第六十条　物业管理区域内规划用于停放机动车辆的车位、车库，应当首先满足本物业管理区域业主的需要。
规划用于停放机动车辆的车位、车库的归属，由当事人通过出售、附赠或者出租等方式约定。
建设单位依法取得车位、车库权属登记后方能出售、出租车位、车库。建设单位应当在出售车位、车库一个月前，以书面形式告知本区域全体业主，并在物业管理区域的显著位置公示拟出售车位、车库的产权证明文件和出售价格。
出租规划用于停放机动车辆的车位、车库的，应当首先出租给本物业管理区域业主、物业使用人。在满足本物业管理区域业主、物业使用人的需要后，出租给其他人的，其租赁合同期限不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_6f620ce6e5e2_60 := ceilingMet 6
theorem rule_6f620ce6e5e2_60 (actual : Nat) : check_6f620ce6e5e2_60 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_6f620ce6e5e2_60 5, check_6f620ce6e5e2_60 6, check_6f620ce6e5e2_60 7) = (true, true, false) := by decide

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文
第三十五条　电梯维护保养单位应当按照维护保养合同以及法律、法规、国家安全技术规范的规定对电梯进行维护保养，确保维护保养质量，并履行下列安全管理义务：
（一）在业务所在地有固定的经营场所，配备相应作业人员、仪器设备。
（二）实施维护保养时，现场作业人员不得少于二人，并做好自身安全防护。
（三）在维护保养期间采取围蔽、警示等安全防护措施，防止意外发生。
（四）在维护保养过程中，发现事故隐患及时告知电梯使用管理人；发现严重事故隐患或者发现使用未经定期检验、检验不合格的电梯，及时向负责电梯使用登记的县级以上人民政府特种设备安全监督管理部门报告。
（五）在电梯显著位置载明近期电梯维护保养记录；建立维护保养档案，真实记录维护保养情况，档案保存期不少于四年。
（六）公布应急救援电话，实行二十四小时值班制度。接到电梯困人故障报告后，维修人员应当在三十分钟之内抵达并实施现场救援；接到其他故障报告，应当及时予以排除。
（七）每年至少组织一次对本单位电梯作业人员的安全教育和技能培训，安全教育和技能培训记录保存不少于二年。
（八）不得故意设置电梯故障或者技术障碍，影响电梯的安全、正常使用。
依照法律、法规、国家安全技术规范的规定，实行电梯定期检验制度。
数量下限 · 「不得少于二人」
-/
def check_b111b306bc3f_35 := floorMet 2
theorem rule_b111b306bc3f_35 (actual : Nat) : check_b111b306bc3f_35 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_b111b306bc3f_35 1, check_b111b306bc3f_35 2, check_b111b306bc3f_35 3) = (false, true, true) := by decide

end LocalLaw.Supplement
