import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文
第四十一条　违反本条例第十七条第一款规定的，由县（市、区）民政主管部门按照下列规定予以处罚：
（一）擅自改变居家养老服务设施用途的，责令限期改正；逾期不改正的，处以一万元以上五万元以下罚款；
（二）擅自拆除居家养老服务设施的，责令恢复原状；不恢复原状的，处以十万元以上五十万元以下罚款；情节严重的，处以五十万元以上一百万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817d2837d2017d3704be534406 := inBand 1000000 5000000
theorem rule_ff8081817d2837d2017d3704be534406 (fen : Nat) :
    fine_ff8081817d2837d2017d3704be534406 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817d2837d2017d3704be534406 999999, fine_ff8081817d2837d2017d3704be534406 1000000, fine_ff8081817d2837d2017d3704be534406 5000000, fine_ff8081817d2837d2017d3704be534406 5000001) =
    (false, true, true, false) := by decide

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文
第二十八条　违反本条例第十七条第二款规定的，由"福建土楼"所在地县级以上地方人民政府文物行政主管部门责令限期改正，逾期不改正的，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_4028abcc612777930161280b8c0f4c66 := inBand 200000 2000000
theorem rule_4028abcc612777930161280b8c0f4c66 (fen : Nat) :
    fine_4028abcc612777930161280b8c0f4c66 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_4028abcc612777930161280b8c0f4c66 199999, fine_4028abcc612777930161280b8c0f4c66 200000, fine_4028abcc612777930161280b8c0f4c66 2000000, fine_4028abcc612777930161280b8c0f4c66 2000001) =
    (false, true, true, false) := by decide

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文
第二十八条　管理专利工作的部门自收到专利侵权纠纷处理请求书之日起五个工作日内，对符合条件的，应当作出立案决定；对不符合条件的，不予立案并书面说明理由。案情特别复杂或者有其他特殊情况的，经管理专利工作的部门负责人批准，立案期限可以延长五个工作日。
管理专利工作的部门应当自立案之日起五个工作日内，将请求书及其附件的副本送达被请求人。被请求人应当自收到请求书副本后十五日内提交答辩书及其副本。被请求人在中华人民共和国内没有固定住所的，应当自收到之日起三十日内提交答辩书及其副本。被请求人逾期未提交答辩书的，不影响处理程序的进行。
被请求人提交答辩书的，管理专利工作的部门应当自收到之日起五个工作日内将答辩书副本送达请求人。
期限余量 · 「自收到专利侵权纠纷处理请求书之日起五个工作日内」
-/
def left_ff8081819ff541ea01a04618ccd06ffe := remaining .workday 5
theorem rule_ff8081819ff541ea01a04618ccd06ffe (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a04618ccd06ffe .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081819ff541ea01a04618ccd06ffe .workday 4, left_ff8081819ff541ea01a04618ccd06ffe .workday 5, left_ff8081819ff541ea01a04618ccd06ffe .workday 6, left_ff8081819ff541ea01a04618ccd06ffe .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文
第二十五条　仲裁庭处理人事争议案件，应当自受理仲裁申请之日起六十日内结束。案情复杂需要延期的，经人事争议仲裁委员会批准，可以适当延期，但延长的期限不得超过三十日。
期限余量 · 「自受理仲裁申请之日起六十日内」
-/
def left_2c90e5bb6a291f86016a9fa457730aa4 := remaining .day 60
theorem rule_2c90e5bb6a291f86016a9fa457730aa4 (used : Nat) :
    (∃ r : Int, left_2c90e5bb6a291f86016a9fa457730aa4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_2c90e5bb6a291f86016a9fa457730aa4 .day 59, left_2c90e5bb6a291f86016a9fa457730aa4 .day 60, left_2c90e5bb6a291f86016a9fa457730aa4 .day 61, left_2c90e5bb6a291f86016a9fa457730aa4 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文
第五十条　从业单位违反本条例规定，拒绝、阻碍监督检查或者隐匿、谎报有关情况和资料的，由县级以上地方人民政府交通运输主管部门责令改正；拒不改正的，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80808175265dd401768ec4235410f6 := inBand 2000000 10000000
theorem rule_ff80808175265dd401768ec4235410f6 (fen : Nat) :
    fine_ff80808175265dd401768ec4235410f6 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80808175265dd401768ec4235410f6 1999999, fine_ff80808175265dd401768ec4235410f6 2000000, fine_ff80808175265dd401768ec4235410f6 10000000, fine_ff80808175265dd401768ec4235410f6 10000001) =
    (false, true, true, false) := by decide

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文
第二十九条　经营性人力资源服务机构设立分支机构的，应当自登记办理完毕之日起十五日内，书面报告分支机构住所地县级以上地方人民政府人力资源社会保障行政部门。
期限余量 · 「自登记办理完毕之日起十五日内」
-/
def left_ff808181927f09310193f7c7c3d853bd := remaining .day 15
theorem rule_ff808181927f09310193f7c7c3d853bd (used : Nat) :
    (∃ r : Int, left_ff808181927f09310193f7c7c3d853bd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f09310193f7c7c3d853bd .day 14, left_ff808181927f09310193f7c7c3d853bd .day 15, left_ff808181927f09310193f7c7c3d853bd .day 16, left_ff808181927f09310193f7c7c3d853bd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文
第三十条　禁止下列行为：
（一）将人工影响天气作业设备转让给非人工影响天气作业单位或者个人；
（二）将人工影响天气作业设备用于与人工影响天气无关的活动；
（三）使用年检不合格、超过有效期或者报废的人工影响天气作业设备。
人工影响天气作业单位之间需要转让人工影响天气作业设备的，应当自转让之日起三十日内，向省气象主管机构备案。
期限余量 · 「自转让之日起三十日内」
-/
def left_ff80818198a7eafa0198dfaf4ee1019d := remaining .day 30
theorem rule_ff80818198a7eafa0198dfaf4ee1019d (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198dfaf4ee1019d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818198a7eafa0198dfaf4ee1019d .day 29, left_ff80818198a7eafa0198dfaf4ee1019d .day 30, left_ff80818198a7eafa0198dfaf4ee1019d .day 31, left_ff80818198a7eafa0198dfaf4ee1019d .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文
第十八条　代表建议、批评和意见，在省人民代表大会会议期间收到的，应当自大会闭会之日起二十个工作日内交办；在省人民代表大会闭会期间收到的，应当自收到之日起五个工作日内交办。
期限余量 · 「自大会闭会之日起二十个工作日内」
-/
def left_ff808181927f1276019665a338f06ddb := remaining .workday 20
theorem rule_ff808181927f1276019665a338f06ddb (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019665a338f06ddb .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff808181927f1276019665a338f06ddb .workday 19, left_ff808181927f1276019665a338f06ddb .workday 20, left_ff808181927f1276019665a338f06ddb .workday 21, left_ff808181927f1276019665a338f06ddb .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文
第四十一条　省人民代表大会及其常务委员会通过的地方性法规和批准设区的市的地方性法规，由省人民代表大会常务委员会按照有关规定报全国人民代表大会常务委员会和国务院备案。
省人民政府制定的规章和设区的市的人民政府制定的规章应当在公布后的三十日内报送省人民代表大会常务委员会备案。
期限余量 · 「三十日内」
-/
def left_ff8081818d736e08018d7c893b7a267a := remaining .day 30
theorem rule_ff8081818d736e08018d7c893b7a267a (used : Nat) :
    (∃ r : Int, left_ff8081818d736e08018d7c893b7a267a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818d736e08018d7c893b7a267a .day 29, left_ff8081818d736e08018d7c893b7a267a .day 30, left_ff8081818d736e08018d7c893b7a267a .day 31, left_ff8081818d736e08018d7c893b7a267a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文
第五十二条　常务委员会组成人员在常务委员会会议审议中提出的意见，由有关专门委员会或者常务委员会办事机构、工作机构整理，经主任会议研究形成审议意见后，由常务委员会行文有关机关或者部门办理。
有关机关或者部门应当自收到审议意见之日起九十日内，将研究处理情况书面报告常务委员会，由有关专门委员会或者常务委员会办事机构、工作机构办理。
期限余量 · 「自收到审议意见之日起九十日内」
-/
def left_ff80818188c8adb80188dcfcb1ee56e9 := remaining .day 90
theorem rule_ff80818188c8adb80188dcfcb1ee56e9 (used : Nat) :
    (∃ r : Int, left_ff80818188c8adb80188dcfcb1ee56e9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff80818188c8adb80188dcfcb1ee56e9 .day 89, left_ff80818188c8adb80188dcfcb1ee56e9 .day 90, left_ff80818188c8adb80188dcfcb1ee56e9 .day 91, left_ff80818188c8adb80188dcfcb1ee56e9 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文
第三十八条　违反本条例规定，不修建防空地下室的，由县级以上地方人民政府人民防空主管部门对当事人给予警告，责令限期补建，可以并处三万元以上十万元以下的罚款；确实无法补建的，还应当按照规定补缴防空地下室易地建设费。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_4028abcc6127779301612868f925279e := inBand 3000000 10000000
theorem rule_4028abcc6127779301612868f925279e (fen : Nat) :
    fine_4028abcc6127779301612868f925279e fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612868f925279e 2999999, fine_4028abcc6127779301612868f925279e 3000000, fine_4028abcc6127779301612868f925279e 10000000, fine_4028abcc6127779301612868f925279e 10000001) =
    (false, true, true, false) := by decide

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文
第十一条　政府指导价、政府定价应当按照下列程序制定或调整：
（一）经营者向价格主管部门或其他有关部门提出制定或调整价格的书面申请，并同时提供相应的成本核算和其他必要的资料；
（二）政府部门根据规定的价格管理权限对申请书及相关资料进行调查、审核或上报；
（三）价格主管部门或其他有关部门，应在本部门权限范围内，自收取申请书之日起十五日内批复，并书面送达申请人；
（四）政府指导价、政府定价制定后，由制定价格的部门以书面形式向社会公布。价格主管部门可接受制定价格的其他部门的委托，公布其制定的价格。
期限余量 · 「自收取申请书之日起十五日内」
-/
def left_4028abcc61277793016127fc01233cf5 := remaining .day 15
theorem rule_4028abcc61277793016127fc01233cf5 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fc01233cf5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127fc01233cf5 .day 14, left_4028abcc61277793016127fc01233cf5 .day 15, left_4028abcc61277793016127fc01233cf5 .day 16, left_4028abcc61277793016127fc01233cf5 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文
第二十六条　国家机关和法律、法规授权的具有管理公共事务职能的组织依法认定企业和企业经营管理者失信的，应当告知其认定的性质、理由、依据、移出条件和救济途径；决定对其采取惩戒措施的，还应当告知解除惩戒措施的条件。企业和企业经营管理者提出异议的，国家机关和法律、法规授权的具有管理公共事务职能的组织应当在五个工作日内对异议进行核查并告知核查结果；情况复杂的，经单位负责人批准，可以适当延长处理期限，但处理期限累计不得超过二十日。法律、行政法规对失信认定、惩戒和异议核查程序另有规定的，从其规定。
国家机关和法律、法规授权的具有管理公共事务职能的组织应当按照国家有关规定建立健全信用修复机制，明确信用修复方式和程序。对于完成信用修复的企业和企业经营管理者，应当依法依规及时调整或者解除惩戒措施并更新相关信息。
鼓励已经纠正失信行为、消除不利影响的企业和企业经营管理者，通过作出信用承诺、完成信用整改等方式，修复自身信用。
期限余量 · 「五个工作日内」
-/
def left_ff8081818c24da9e018c67666e7409f3 := remaining .workday 5
theorem rule_ff8081818c24da9e018c67666e7409f3 (used : Nat) :
    (∃ r : Int, left_ff8081818c24da9e018c67666e7409f3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818c24da9e018c67666e7409f3 .workday 4, left_ff8081818c24da9e018c67666e7409f3 .workday 5, left_ff8081818c24da9e018c67666e7409f3 .workday 6, left_ff8081818c24da9e018c67666e7409f3 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文
第二十九条　因履行集体合同发生争议，双方应当协商解决。协商解决不成的，任何一方可以依法向劳动争议仲裁机构申请仲裁；对仲裁裁决不服的，可以自收到仲裁裁决书之日起十五日内向人民法院提起诉讼。
期限余量 · 「自收到仲裁裁决书之日起十五日内」
-/
def left_4028abcc612777930161280625b847d2 := remaining .day 15
theorem rule_4028abcc612777930161280625b847d2 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280625b847d2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc612777930161280625b847d2 .day 14, left_4028abcc612777930161280625b847d2 .day 15, left_4028abcc612777930161280625b847d2 .day 16, left_4028abcc612777930161280625b847d2 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文
第四十一条　违反本条例第十六条第二款规定，擅自设置、移动、涂改或者损毁保护标志的，由所在地县（市、区）人民政府传统风貌建筑主管部门责令限期改正；逾期不改正的，对单位处一千元以上五千元以下的罚款，对个人处五百元以上一千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff80818179faa812017a2dbee0b5405c := inBand 100000 500000
theorem rule_ff80818179faa812017a2dbee0b5405c (fen : Nat) :
    fine_ff80818179faa812017a2dbee0b5405c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818179faa812017a2dbee0b5405c 99999, fine_ff80818179faa812017a2dbee0b5405c 100000, fine_ff80818179faa812017a2dbee0b5405c 500000, fine_ff80818179faa812017a2dbee0b5405c 500001) =
    (false, true, true, false) := by decide

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文
第九条　企业、个体工商户经营高危险性体育项目的，应当向县级以上地方人民政府体育主管部门提出申请，并提交下列材料：
（一）申请书。申请书应当包括申请人的名称、住所，拟经营的高危险性体育项目；
（二）体育设施符合相关强制性国家标准的说明性材料；
（三）体育场所的所有权或者使用权证明；
（四）社会体育指导人员、救助人员的职业资格证明；
（五）安全保障制度和措施；
（六）法律、法规规定的其他材料。
县级以上地方人民政府体育主管部门应当自收到申请之日起二十日内进行实地核查，做出批准或者不予批准的决定。批准的，应当发给许可证；不予批准的，应当书面通知申请人并说明理由。
期限余量 · 「自收到申请之日起二十日内」
-/
def left_ff808081713927d1017187223ff96413 := remaining .day 20
theorem rule_ff808081713927d1017187223ff96413 (used : Nat) :
    (∃ r : Int, left_ff808081713927d1017187223ff96413 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808081713927d1017187223ff96413 .day 19, left_ff808081713927d1017187223ff96413 .day 20, left_ff808081713927d1017187223ff96413 .day 21, left_ff808081713927d1017187223ff96413 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文
第四十二条　经营者违反本条例第二十二条规定的，由监督检查部门责令停止违法行为，处五万元以上五十万元以下罚款。
经营者违反本条例第二十三条规定的，由监督检查部门责令停止违法行为、消除影响，处十万元以上五十万元以下罚款；情节严重的，处五十万元以上三百万元以下罚款。
经营者违反本条例第二十四条规定的，由监督检查部门责令停止违法行为，处十万元以上五十万元以下罚款；情节严重的，处五十万元以上三百万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff808181927f12760192b6dcb09424fe := inBand 5000000 50000000
theorem rule_ff808181927f12760192b6dcb09424fe (fen : Nat) :
    fine_ff808181927f12760192b6dcb09424fe fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808181927f12760192b6dcb09424fe 4999999, fine_ff808181927f12760192b6dcb09424fe 5000000, fine_ff808181927f12760192b6dcb09424fe 50000000, fine_ff808181927f12760192b6dcb09424fe 50000001) =
    (false, true, true, false) := by decide

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文
第二十五条　违反本条例规定，有下列行为之一的，由县级以上地方人民政府散装水泥行政主管部门予以处罚：
（一）未按本条例第十六条规定使用散装水泥的，应当责令建设单位改正，对建设单位按照其低于规定使用散装水泥的数量，每吨处以三十元的罚款，并在当地新闻媒体上予以通报；
（二）未按本条例第十六条第二款、第二十二条规定履行备案手续的，责令限期改正；逾期不改正的，处以一万元以上五万元以下的罚款；
（三）违反本条例第十七条规定，预拌混凝土和预拌砂浆及水泥制品生产企业使用袋装水泥的，责令改正，按每立方米混凝土、砂浆一百元或者每吨袋装水泥三百元处以罚款，并对单位负责人给予警告；
（四）违反本条例第二十条规定，拒不提供生产、销售、采购水泥的票据及相关资料的，责令限期改正，对单位负责人给予警告；逾期不改正的，处以一万元以上三万元以下的罚款；
（五）不符合本条例第二十二条所列情形，在施工现场搅拌混凝土、砂浆的，按现场搅拌的混凝土、砂浆量每立方米处以一百元的罚款，并在当地新闻媒体上予以通报；
（六）违反本条例第二十三条规定的，责令限期改正；逾期不改正的，处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8080816ecb2302016ed909b6545b52 := inBand 1000000 5000000
theorem rule_ff8080816ecb2302016ed909b6545b52 (fen : Nat) :
    fine_ff8080816ecb2302016ed909b6545b52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816ecb2302016ed909b6545b52 999999, fine_ff8080816ecb2302016ed909b6545b52 1000000, fine_ff8080816ecb2302016ed909b6545b52 5000000, fine_ff8080816ecb2302016ed909b6545b52 5000001) =
    (false, true, true, false) := by decide

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文
第三十三条　违反本条例第二十七条第二款规定，使用剧毒、高毒、高残留农药的，由县级地方人民政府农业农村行政管理部门责令改正，农药使用者为茶叶生产企业、茶叶仓储企业、专业化病虫害防治服务组织和从事茶叶生产的农民专业合作经济组织等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一千元以上一万元以下罚款；对使用剧毒、高毒、高残留农药的茶叶产品予以没收；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff80818179faa362017a2dd83d712edc := inBand 100000 1000000
theorem rule_ff80818179faa362017a2dd83d712edc (fen : Nat) :
    fine_ff80818179faa362017a2dd83d712edc fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818179faa362017a2dd83d712edc 99999, fine_ff80818179faa362017a2dd83d712edc 100000, fine_ff80818179faa362017a2dd83d712edc 1000000, fine_ff80818179faa362017a2dd83d712edc 1000001) =
    (false, true, true, false) := by decide

/- 《福建省促进闽台农业合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802852d4420
原文
第三十五条　闽台农业合作企业和台湾同胞个体工商户的合法权益受到侵害时，可以向有关部门反映，或者向台湾同胞投诉协调机构投诉，有关部门和台湾同胞投诉协调机构应当在三十日内给予答复、处理；也可以依法向人民法院提起诉讼。
期限余量 · 「三十日内」
-/
def left_4028abcc6127779301612802852d4420 := remaining .day 30
theorem rule_4028abcc6127779301612802852d4420 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612802852d4420 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612802852d4420 .day 29, left_4028abcc6127779301612802852d4420 .day 30, left_4028abcc6127779301612802852d4420 .day 31, left_4028abcc6127779301612802852d4420 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省保障企业职工民主参与权利规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805207446c9
原文
第八条　工会提出的涉及职工权益的意见和建议，有关单位应当及时研究，采纳的应当落实；不予采纳或者暂时无法采纳的，应当说明理由。工会认为理由不当的，可以要求再研究，有关单位应当在七日内作出说明。
期限余量 · 「七日内」
-/
def left_4028abcc6127779301612805207446c9 := remaining .day 7
theorem rule_4028abcc6127779301612805207446c9 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612805207446c9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc6127779301612805207446c9 .day 6, left_4028abcc6127779301612805207446c9 .day 7, left_4028abcc6127779301612805207446c9 .day 8, left_4028abcc6127779301612805207446c9 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文
第十三条　公路两侧建筑控制区是指公路两侧边沟、高速公路两侧隔离栏外缘以外，国道不少于二十米、省道不少于十五米、县道不少于十米、乡道不少于五米、高速公路不少于三十米、互通立交不少于一百米的区域。
新建、改建的公路两侧建筑控制区自公路规划批准之日起十个工作日内，由规划内的公路沿线县级以上人民政府依照前款规定划定并予公告。
期限余量 · 「自公路规划批准之日起十个工作日内」
-/
def left_4028abcc61277793016127f979e73a34 := remaining .workday 10
theorem rule_4028abcc61277793016127f979e73a34 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f979e73a34 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127f979e73a34 .workday 9, left_4028abcc61277793016127f979e73a34 .workday 10, left_4028abcc61277793016127f979e73a34 .workday 11, left_4028abcc61277793016127f979e73a34 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文
第三十二条　违反本条例第十九条第一款、第二款规定的，由农业机械管理部门收缴并强制报废该农业机械，没收违法所得，并处二百元以上一千元以下罚款。
违反本条例第十九条第三款规定的，由农业机械管理部门收缴并强制报废该农业机械，对驾驶人员给予警告；情节严重的，吊销其驾驶证。
违反本条例第十九条规定的行为，法律、法规已有处罚规定的，从其规定。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff808181927f127601966639b9c174a6 := inBand 20000 100000
theorem rule_ff808181927f127601966639b9c174a6 (fen : Nat) :
    fine_ff808181927f127601966639b9c174a6 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff808181927f127601966639b9c174a6 19999, fine_ff808181927f127601966639b9c174a6 20000, fine_ff808181927f127601966639b9c174a6 100000, fine_ff808181927f127601966639b9c174a6 100001) =
    (false, true, true, false) := by decide

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文
第三十一条　违反本条例第十四条规定，提供不符合标准的污泥和城镇垃圾用作肥料或者土壤改良剂的，由县级以上地方人民政府农业行政主管部门予以警告，责令限期改正，没收违法所得，并可处以二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def fine_ff8081819ff54a6401a046c47c8b2887 := inBand 20000 200000
theorem rule_ff8081819ff54a6401a046c47c8b2887 (fen : Nat) :
    fine_ff8081819ff54a6401a046c47c8b2887 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819ff54a6401a046c47c8b2887 19999, fine_ff8081819ff54a6401a046c47c8b2887 20000, fine_ff8081819ff54a6401a046c47c8b2887 200000, fine_ff8081819ff54a6401a046c47c8b2887 200001) =
    (false, true, true, false) := by decide

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文
第三十八条　农产品生产经营者对依照本条例规定实施的监督抽查检测结果有异议的，可以自收到检验结论之日起五个工作日内，向实施监督抽查的农业农村、海洋与渔业等主管部门或者其上一级主管部门申请复检。
采用国家规定的快速检测方法进行农产品质量安全监督抽查检测时，被抽查人对检测结果有异议的，可以自收到检测结果时起四小时内申请复检。复检不得采用快速检测方法。
申请复检期间，经当地农业农村、海洋与渔业等主管部门负责人批准，对可能灭失的农产品可以先行登记保存。先行登记保存期间，当事人或者有关人员不得销毁或者转移该批次农产品。
期限余量 · 「自收到检验结论之日起五个工作日内」
-/
def left_ff808181927f1276019665b96ed87065 := remaining .workday 5
theorem rule_ff808181927f1276019665b96ed87065 (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019665b96ed87065 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181927f1276019665b96ed87065 .workday 4, left_ff808181927f1276019665b96ed87065 .workday 5, left_ff808181927f1276019665b96ed87065 .workday 6, left_ff808181927f1276019665b96ed87065 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文
第二十条　违反本条例第十一条第四款规定的，由县级以上人民政府责令限期退还，并对有关责任人给予行政处分。
违反本条例第十五条第二款规定的，由县级以上卫生行政部门责令限期改正；逾期不改正的，对单位处以一千元以上二千元以下罚款；对个人处以一百元以上二百元以下罚款。
违反本条例第十六条规定的医疗预防保健机构和中小学，分别由县级以上人民政府卫生行政部门和县级以上人民政府卫生行政部门建议主管的教育行政部门责令限期改正；逾期不改正的，对有关责任人给予行政处分。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_4028abcc61277793016127ff3e3a407b := inBand 100000 200000
theorem rule_4028abcc61277793016127ff3e3a407b (fen : Nat) :
    fine_4028abcc61277793016127ff3e3a407b fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_4028abcc61277793016127ff3e3a407b 99999, fine_4028abcc61277793016127ff3e3a407b 100000, fine_4028abcc61277793016127ff3e3a407b 200000, fine_4028abcc61277793016127ff3e3a407b 200001) =
    (false, true, true, false) := by decide

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文
第三十七条　违反本条例第二十二条第二款第四项规定，种植影响遗存安全的植物的，由所在地县（市、区）人民政府指定的部门责令停止违法行为、限期恢复原状或者采取其他补救措施。
违反本条例第二十二条第二款第五项规定，刻划、涂污或者以其他方式损坏遗存的，由所在地县（市、区）人民政府指定的部门责令限期改正，给予警告；逾期未改正的，处二百元以上五百元以下罚款。
违反本条例第二十二条第二款第六项规定，擅自设置影响遗存风貌整体保护要求的广告、招贴等户外标牌的，由所在地县（市、区）人民政府指定的部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上五千元以下的罚款；造成损失的，依法承担赔偿责任。
违反本条例第二十二条第二款第七项规定，损毁或者擅自设置、移动、遮挡、涂改、拆除遗存保护标志的，由所在地县（市、区）人民政府指定的部门给予警告，可以并处五百元以下罚款。
违反本条例第二十二条第二款其他规定的，由华侨历史文化遗存所在地县（市、区）人民政府公安、城市管理、应急管理、市场监督管理、住房和城乡建设等主管部门按照各自职责依法追究责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819cf9f6cf019db43932325326 := inBand 1000000 5000000
theorem rule_ff8081819cf9f6cf019db43932325326 (fen : Nat) :
    fine_ff8081819cf9f6cf019db43932325326 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819cf9f6cf019db43932325326 999999, fine_ff8081819cf9f6cf019db43932325326 1000000, fine_ff8081819cf9f6cf019db43932325326 5000000, fine_ff8081819cf9f6cf019db43932325326 5000001) =
    (false, true, true, false) := by decide

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文
第二十二条　组织编制机关应当自批准之日起三十日内公布保护规划。
经依法批准的保护规划是保护、管理历史文化名城、街区、名镇、名村和传统村落的依据。任何单位和个人应当服从规划管理。
期限余量 · 「自批准之日起三十日内」
-/
def left_4028abcc6127779301612827ae4d6a72 := remaining .day 30
theorem rule_4028abcc6127779301612827ae4d6a72 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612827ae4d6a72 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612827ae4d6a72 .day 29, left_4028abcc6127779301612827ae4d6a72 .day 30, left_4028abcc6127779301612827ae4d6a72 .day 31, left_4028abcc6127779301612827ae4d6a72 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文
第四十八条　县、乡两级人民代表大会代表的选举结果，由本级选举委员会依法确认是否有效，并在五日内公布当选代表名单。
期限余量 · 「五日内」
-/
def left_ff80808175265dd401768ee4463b1212 := remaining .day 5
theorem rule_ff80808175265dd401768ee4463b1212 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401768ee4463b1212 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80808175265dd401768ee4463b1212 .day 4, left_ff80808175265dd401768ee4463b1212 .day 5, left_ff80808175265dd401768ee4463b1212 .day 6, left_ff80808175265dd401768ee4463b1212 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文
第十八条　任何单位和个人不得从事无合法来源证明进口货物、物品经营行为。
从事进口货物、物品经营活动的单位和个人，应当接受相关部门依法实施的监督检查；对所运输、储存、销售的进口货物、物品，应当提供合法来源证明；无法当场提供的，应当在相关部门检查之日起七个工作日内提供；有正当理由无法按期提供的，经相关部门负责人批准可以延期，但延长期限最长不得超过十五个工作日。
对于从事进口货物、物品经营活动的单位和个人在前款规定的期限届满后仍无法提供合法来源证明，相关部门无法查明属于走私货物、物品的，按照从事无合法来源证明进口货物、物品经营行为查处；发现涉嫌走私违法犯罪的，应当及时移送海关、海警或者公安机关依法处理。
期限余量 · 「七个工作日内」
-/
def left_ff808181971b897301979ca0582a6bdc := remaining .workday 7
theorem rule_ff808181971b897301979ca0582a6bdc (used : Nat) :
    (∃ r : Int, left_ff808181971b897301979ca0582a6bdc .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff808181971b897301979ca0582a6bdc .workday 6, left_ff808181971b897301979ca0582a6bdc .workday 7, left_ff808181971b897301979ca0582a6bdc .workday 8, left_ff808181971b897301979ca0582a6bdc .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文
第三十条　设区的市国家安全机关应当自受理涉及国家安全事项建设项目许可申请之日起七个工作日内作出下列处理决定：
（一）建设项目符合维护国家安全要求的，应当准予许可；
（二）建设项目存在危害国家安全隐患，采取安全防范措施后可以消除风险的，由国家安全机关提出建设项目在设计、施工、使用等方面安全防范的书面要求，申请人将落实安全防范措施方案报国家安全机关审核同意的，应当准予许可；
（三）建设项目存在危害国家安全隐患，且无法通过采取安全防范措施消除风险的，不予许可，并说明理由。
前款规定的期限内不能作出许可决定的，经设区的市国家安全机关负责人批准，可以延长七个工作日，并应当将延长期限的理由告知申请人。
审查过程中，需要进行检测、鉴定、听证和专家评审的时间不计算在前两款规定的期限内，国家安全机关应当将所需时间书面告知申请人。
期限余量 · 「自受理涉及国家安全事项建设项目许可申请之日起七个工作日内」
-/
def left_ff8081819c46fcc5019c547b132a539e := remaining .workday 7
theorem rule_ff8081819c46fcc5019c547b132a539e (used : Nat) :
    (∃ r : Int, left_ff8081819c46fcc5019c547b132a539e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819c46fcc5019c547b132a539e .workday 6, left_ff8081819c46fcc5019c547b132a539e .workday 7, left_ff8081819c46fcc5019c547b132a539e .workday 8, left_ff8081819c46fcc5019c547b132a539e .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省发挥村规民约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a21b1d0e81
原文
第六条　村规民约通过后，村民委员会应当在十日内报乡（镇）人民政府、街道办事处备案。村规民约不符合本规定第四条要求的，由乡（镇）人民政府、街道办事处责令改正；村民委员会应当适时召开村民会议进行讨论修改。
期限余量 · 「十日内」
-/
def left_ff8081818a1cb546018a21a21b1d0e81 := remaining .day 10
theorem rule_ff8081818a1cb546018a21a21b1d0e81 (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018a21a21b1d0e81 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818a1cb546018a21a21b1d0e81 .day 9, left_ff8081818a1cb546018a21a21b1d0e81 .day 10, left_ff8081818a1cb546018a21a21b1d0e81 .day 11, left_ff8081818a1cb546018a21a21b1d0e81 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文
第十六条　台湾船舶、台湾居民违反法律、法规的，依照有关法律、法规处理；法律、法规未作规定的，由省、市（地）、县（市）公安边防部门依照本办法处理：
（一）违反本办法第七条（一）、（二）、（三）、（四）、（七）、（八）项规定的，对船长、直接责任人员予以劝告，责令其改正。拒不改正的，处人民币一千元以上三千元以下罚款；
（二）违反本办法第十一条、第十二条、第十三条、第十五条规定的，处人民币三千元以上五千元以下罚款；
（三）台湾居民雇用船舶偷（私）渡出入境的，涂改、伪造、冒用他人证件出入境或者将证件转让他人使用的，处人民币五千元以上一万元以下罚款；
（四）进入本省沿海的台湾船舶不在停泊点停泊的，处人民币一万元以上三万元以下罚款。
公安边防部门按照本办法作出的处罚，应当填写由省公安厅统一印制的裁决书。
被处罚人对处罚决定不服的，可依法申请复议或向人民法院提起诉讼。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5bb64fa8313016545f89fc202cf := inBand 1000000 3000000
theorem rule_2c90e5bb64fa8313016545f89fc202cf (fen : Nat) :
    fine_2c90e5bb64fa8313016545f89fc202cf fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5bb64fa8313016545f89fc202cf 999999, fine_2c90e5bb64fa8313016545f89fc202cf 1000000, fine_2c90e5bb64fa8313016545f89fc202cf 3000000, fine_2c90e5bb64fa8313016545f89fc202cf 3000001) =
    (false, true, true, false) := by decide

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文
第二十七条　主任会议或者法制委员会经审查认为规范性文件存在本条例第十四条所列情形需要予以纠正的，由人大常委会办公厅（室）向制定机关发出书面审查意见，要求制定机关自行修改或者废止该规范性文件。
制定机关应当自收到书面审查意见之日起六十日内将处理情况向人大常委会办公厅（室）反馈，人大常委会办公厅（室）应当向主任会议或者法制委员会报告。
期限余量 · 「自收到书面审查意见之日起六十日内」
-/
def left_ff808181927f12760192b6f35b6c25bc := remaining .day 60
theorem rule_ff808181927f12760192b6f35b6c25bc (used : Nat) :
    (∃ r : Int, left_ff808181927f12760192b6f35b6c25bc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff808181927f12760192b6f35b6c25bc .day 59, left_ff808181927f12760192b6f35b6c25bc .day 60, left_ff808181927f12760192b6f35b6c25bc .day 61, left_ff808181927f12760192b6f35b6c25bc .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文
第十五条　对需要作出决议、决定的重大事项，人大常委会自收到议案、报告之日起四个月内作出决议、决定；情形复杂的，经人大常委会主任会议决定可以适当延长期限。
对不需要作出决议、决定的重大事项，有关人大专门委员会或者人大常委会工作机构应当在闭会后十日内汇总整理人大常委会会议审议意见，经人大常委会主任会议决定交有关国家机关研究处理。
有关国家机关应当自收到审议意见之日起九十日内，将研究处理情况送交有关人大专门委员会、常委会工作机构征求意见后，向人大常委会提出报告。
期限余量 · 「自收到审议意见之日起九十日内」
-/
def left_2c90e5b96c128b4c016df70e8c2e4e24 := remaining .day 90
theorem rule_2c90e5b96c128b4c016df70e8c2e4e24 (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016df70e8c2e4e24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_2c90e5b96c128b4c016df70e8c2e4e24 .day 89, left_2c90e5b96c128b4c016df70e8c2e4e24 .day 90, left_2c90e5b96c128b4c016df70e8c2e4e24 .day 91, left_2c90e5b96c128b4c016df70e8c2e4e24 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文
第六十四条　违反本条例第二十九条、第三十三条第二款规定，有下列行为之一的，由省、设区的市人民政府生态环境主管部门或其派出机构责令改正，没收违法所得，处五万元以上二十万元以下罚款；拒不改正的，处二十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）产生危险废物的单位未按照要求依托固体废物污染环境防治信息平台制定危险废物管理计划的；
（二）产生危险废物的单位未按照要求依托固体废物污染环境防治信息平台建立危险废物管理台账并如实申报危险废物相关资料的；
（三）产生、运输、收集、利用、处置危险废物的单位未按照规定依托固体废物污染环境防治信息平台运行电子转移联单的。
罚款区间 · 「二十万元以上一百万元以下罚款」
-/
def fine_ff8081819ff54ab801a046bce8916ad1 := inBand 20000000 100000000
theorem rule_ff8081819ff54ab801a046bce8916ad1 (fen : Nat) :
    fine_ff8081819ff54ab801a046bce8916ad1 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (fine_ff8081819ff54ab801a046bce8916ad1 19999999, fine_ff8081819ff54ab801a046bce8916ad1 20000000, fine_ff8081819ff54ab801a046bce8916ad1 100000000, fine_ff8081819ff54ab801a046bce8916ad1 100000001) =
    (false, true, true, false) := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文
第五十一条　企业事业单位阻挠公民履行应召、担负国防勤务义务或者拒绝、拖延执行专业保障任务的，由县级以上地方人民政府责令限期改正；逾期不改的，强制其履行义务，处一万元以上五万元以下的罚款，并对直接负责的主管人员和其他直接责任人员，依法给予处分。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_4028abcc61277793016128113f3351b0 := inBand 1000000 5000000
theorem rule_4028abcc61277793016128113f3351b0 (fen : Nat) :
    fine_4028abcc61277793016128113f3351b0 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016128113f3351b0 999999, fine_4028abcc61277793016128113f3351b0 1000000, fine_4028abcc61277793016128113f3351b0 5000000, fine_4028abcc61277793016128113f3351b0 5000001) =
    (false, true, true, false) := by decide

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文
第二十一条　调解未达成协议的，或者调解书送达前当事人反悔的，人民政府应当在六十日内作出处理决定。
期限余量 · 「六十日内」
-/
def left_4028abcc61277793016127ee507f2e1a := remaining .day 60
theorem rule_4028abcc61277793016127ee507f2e1a (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ee507f2e1a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016127ee507f2e1a .day 59, left_4028abcc61277793016127ee507f2e1a .day 60, left_4028abcc61277793016127ee507f2e1a .day 61, left_4028abcc61277793016127ee507f2e1a .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文
第十条　申请土地登记，应当按本条例规定的期限提交申请书及有关文件。当事人因不可抗力或有其他正当理由不能在规定的期限内申请登记的，在障碍消除后的十日内，顺延登记期限。
登记部门在受理申请人的申请后，应予编号并给回执。
期限余量 · 「十日内」
-/
def left_4028abcc6127779301612801a8f1432d := remaining .day 10
theorem rule_4028abcc6127779301612801a8f1432d (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612801a8f1432d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612801a8f1432d .day 9, left_4028abcc6127779301612801a8f1432d .day 10, left_4028abcc6127779301612801a8f1432d .day 11, left_4028abcc6127779301612801a8f1432d .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文
第二十三条　土地管理部门处理土地违法案件，应当自立案之日起三十日内作出处罚（理）决定。属重大、复杂的案件，经原批准立案的部门主管领导批准，可以适当延长期限。
期限余量 · 「自立案之日起三十日内」
-/
def left_ff8081818e750bc6018f0a267a966edb := remaining .day 30
theorem rule_ff8081818e750bc6018f0a267a966edb (used : Nat) :
    (∃ r : Int, left_ff8081818e750bc6018f0a267a966edb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818e750bc6018f0a267a966edb .day 29, left_ff8081818e750bc6018f0a267a966edb .day 30, left_ff8081818e750bc6018f0a267a966edb .day 31, left_ff8081818e750bc6018f0a267a966edb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文
第二十五条　征地申请获批准的，县级以上地方人民政府应当自收到征地批准文件之日起十五个工作日内在拟征收土地所在的乡（镇）、街道和村、村民小组范围内发布土地征收公告。
土地征收公告应当载明下列事项:
（一）征地批准文件;
（二）拟征收土地的面积、坐落、四至范围;
（三）拟征收土地的用途;
（四）实施征地行为的单位;
（五）实施征地行为的时间；
（六）对征地行为不服的救济方式和申请期限；
（七）其他需要公告的事项。
对个别未达成征地补偿安置协议的，应当由组织土地征收的人民政府作出征地补偿安置决定，并依法组织实施。
期限余量 · 「自收到征地批准文件之日起十五个工作日内」
-/
def left_ff80818182ee3a4d0182f6760a871945 := remaining .workday 15
theorem rule_ff80818182ee3a4d0182f6760a871945 (used : Nat) :
    (∃ r : Int, left_ff80818182ee3a4d0182f6760a871945 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818182ee3a4d0182f6760a871945 .workday 14, left_ff80818182ee3a4d0182f6760a871945 .workday 15, left_ff80818182ee3a4d0182f6760a871945 .workday 16, left_ff80818182ee3a4d0182f6760a871945 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文
第四十七条　违反本条例第四十一条第二款规定，土壤污染重点监管单位未按照要求开展土壤污染隐患排查的，由省、设区的市人民政府生态环境主管部门责令改正，处二万元以上十万元以下的罚款；情节严重的，处十万元以上二十万元以下的罚款；拒不改正的，责令限制生产、停产整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a046bc29707841 := inBand 2000000 10000000
theorem rule_ff8081819ff541ea01a046bc29707841 (fen : Nat) :
    fine_ff8081819ff541ea01a046bc29707841 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a046bc29707841 1999999, fine_ff8081819ff541ea01a046bc29707841 2000000, fine_ff8081819ff541ea01a046bc29707841 10000000, fine_ff8081819ff541ea01a046bc29707841 10000001) =
    (false, true, true, false) := by decide

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文
第三十八条　地方金融组织的重大风险隐患已经消除的，地方金融监管部门应当自验收确认之日起三个工作日内解除本条例第三十七条规定的措施。
期限余量 · 「自验收确认之日起三个工作日内」
-/
def left_ff8081818160c1520181614a137c05ae := remaining .workday 3
theorem rule_ff8081818160c1520181614a137c05ae (used : Nat) :
    (∃ r : Int, left_ff8081818160c1520181614a137c05ae .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818160c1520181614a137c05ae .workday 2, left_ff8081818160c1520181614a137c05ae .workday 3, left_ff8081818160c1520181614a137c05ae .workday 4, left_ff8081818160c1520181614a137c05ae .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文
第六十条　违反本条例规定，擅自在城镇供水管网覆盖的范围内新建、改建、扩建自备水源的，由县级以上地方人民政府水行政主管部门责令停止违法行为,限期采取补救措施，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff80808177e75f880178fd0ec2a14c5d := inBand 2000000 10000000
theorem rule_ff80808177e75f880178fd0ec2a14c5d (fen : Nat) :
    fine_ff80808177e75f880178fd0ec2a14c5d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff80808177e75f880178fd0ec2a14c5d 1999999, fine_ff80808177e75f880178fd0ec2a14c5d 2000000, fine_ff80808177e75f880178fd0ec2a14c5d 10000000, fine_ff80808177e75f880178fd0ec2a14c5d 10000001) =
    (false, true, true, false) := by decide

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文
第六十四条　单位违反本条例第十七条规定，擅自关闭、闲置、拆除生活垃圾集中转运、处置设施、场所的，由设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门责令改正，没收违法所得，处十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081819ff54ab801a046c2a61e6b07 := inBand 10000000 100000000
theorem rule_ff8081819ff54ab801a046c2a61e6b07 (fen : Nat) :
    fine_ff8081819ff54ab801a046c2a61e6b07 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff54ab801a046c2a61e6b07 9999999, fine_ff8081819ff54ab801a046c2a61e6b07 10000000, fine_ff8081819ff54ab801a046c2a61e6b07 100000000, fine_ff8081819ff54ab801a046c2a61e6b07 100000001) =
    (false, true, true, false) := by decide

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文
第十四条　城建监察人员在查清事实后，应当制作调查终结报告。调查终结报告应当包括案件概况、调查经过、处理意见及所依据的城市建设管理法规。
本《条例》第十条规定的，调查终结报告由城建监察大队审批并作出处理决定；本《条例》第十条规定以外的，调查终结报告应当报送同级城建专业行政主管部门，城建专业行政主管部门应当在接到报告之日起三日内作出处理决定。
期限余量 · 「三日内」
-/
def left_4028abcc6127779301612800aaba420c := remaining .day 3
theorem rule_4028abcc6127779301612800aaba420c (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612800aaba420c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc6127779301612800aaba420c .day 2, left_4028abcc6127779301612800aaba420c .day 3, left_4028abcc6127779301612800aaba420c .day 4, left_4028abcc6127779301612800aaba420c .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文
第二十六条　房屋因拆除、灭失或者其他原因终止房屋所有权的，产权人应当自事实发生之日起三十日内，办理注销登记，缴回房屋产权证书。
期限余量 · 「自事实发生之日起三十日内」
-/
def left_4028abcc61277793016127fe11c03f2b := remaining .day 30
theorem rule_4028abcc61277793016127fe11c03f2b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fe11c03f2b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127fe11c03f2b .day 29, left_4028abcc61277793016127fe11c03f2b .day 30, left_4028abcc61277793016127fe11c03f2b .day 31, left_4028abcc61277793016127fe11c03f2b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a3e8536fc
原文
第十九条　企业必须在依法设立之日起一百八十日内向当地受劳动保障行政部门委托的地方税务机关为其职工办理企业职工养老保险登记手续；发生下列情形之一的，从发生之日起三十日内向受劳动保障行政部门委托的地方税务机关办理企业职工基本养老保险关系变更或者终结手续：
（一）发生分立、合并、破产、撤销的；
（二）企业与职工建立或者解除劳动关系的。
期限余量 · 「一百八十日内」
-/
def left_4028abcc612777930161287a3e8536fc := remaining .day 180
theorem rule_4028abcc612777930161287a3e8536fc (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287a3e8536fc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 180 :=
  remaining_iff .day 180 used
example : (left_4028abcc612777930161287a3e8536fc .day 179, left_4028abcc612777930161287a3e8536fc .day 180, left_4028abcc612777930161287a3e8536fc .day 181, left_4028abcc612777930161287a3e8536fc .workday 180) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文
第十二条　省人民政府土地行政主管部门和农业行政主管部门应当自收到资料之日起三十日内，完成基本农田保护区验收、确认。经验收、确认后的县、乡两级基本农田保护区，县级人民政府应当进行公告，设置保护牌和保护界桩。公告应当载明下列内容：
（一）基本农田保护区分布图；
（二）保护区地块名称、编号、四至范围与面积；
（三）保护责任人；
（四）其他应当载明的内容。
期限余量 · 「自收到资料之日起三十日内」
-/
def left_2c90e5ba6a291d8f016a9f7d017f0a7b := remaining .day 30
theorem rule_2c90e5ba6a291d8f016a9f7d017f0a7b (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016a9f7d017f0a7b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5ba6a291d8f016a9f7d017f0a7b .day 29, left_2c90e5ba6a291d8f016a9f7d017f0a7b .day 30, left_2c90e5ba6a291d8f016a9f7d017f0a7b .day 31, left_2c90e5ba6a291d8f016a9f7d017f0a7b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文
第七十六条　违反本条例规定，高排放机动车在限制或者禁止通行时间、区域上行驶的，由设区的市人民政府公安机关交通管理部门责令改正，处警告或者二十元以上一百五十元以下罚款。
罚款区间 · 「二十元以上一百五十元以下罚款」
-/
def fine_ff8081819ff54ab801a046b8d00c6ac6 := inBand 2000 15000
theorem rule_ff8081819ff54ab801a046b8d00c6ac6 (fen : Nat) :
    fine_ff8081819ff54ab801a046b8d00c6ac6 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 13000 :=
  offset_iff 2000 15000 fen (by decide)
example : (fine_ff8081819ff54ab801a046b8d00c6ac6 1999, fine_ff8081819ff54ab801a046b8d00c6ac6 2000, fine_ff8081819ff54ab801a046b8d00c6ac6 15000, fine_ff8081819ff54ab801a046b8d00c6ac6 15001) =
    (false, true, true, false) := by decide

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文
第十五条　单位与职工解除或者终止劳动关系时，应当即时向职工出具解除或者终止劳动关系的证明，书面告知其依法享有失业保险待遇的权利，并将职工的名单、单位缴费手册、解除或者终止劳动关系证明，自解除或者终止劳动关系之日起五日内，送达失业保险经办机构和主管地方税务机关。
期限余量 · 「自解除或者终止劳动关系之日起五日内」
-/
def left_ff8081818160c35a0181615df5880a38 := remaining .day 5
theorem rule_ff8081818160c35a0181615df5880a38 (used : Nat) :
    (∃ r : Int, left_ff8081818160c35a0181615df5880a38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081818160c35a0181615df5880a38 .day 4, left_ff8081818160c35a0181615df5880a38 .day 5, left_ff8081818160c35a0181615df5880a38 .day 6, left_ff8081818160c35a0181615df5880a38 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文
第八条　县级公安机关接到举荐或者申请后，应当会同同级民政等相关部门，并可以邀请社会公众参加确认工作。见义勇为事实清楚、证据充分的，公安机关可以直接予以确认。
确认工作应当自受理举荐或者申请之日起二十个工作日内完成；情况复杂，不能在规定期限内完成的，经县级公安机关负责人批准，可以延长十个工作日。对因抢救需要、情况紧急且事实清楚的，经公安机关负责人批准，可以当场作出确认决定。
确认为见义勇为的，县级公安机关应当发给见义勇为证书，并通知见义勇为人员所在单位或者村(居)民委员会；不予确认为见义勇为的，公安机关应当书面说明理由。
申请人对见义勇为确认结果有异议的，可以申请行政复议或者提起行政诉讼。
期限余量 · 「自受理举荐或者申请之日起二十个工作日内」
-/
def left_4028abcc61277793016127f87152390c := remaining .workday 20
theorem rule_4028abcc61277793016127f87152390c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f87152390c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc61277793016127f87152390c .workday 19, left_4028abcc61277793016127f87152390c .workday 20, left_4028abcc61277793016127f87152390c .workday 21, left_4028abcc61277793016127f87152390c .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文
第五十六条　妇女合法权益受到侵害的，可以向妇女联合会等妇女组织求助。妇女联合会等妇女组织应当维护被侵害妇女的合法权益，有权要求并协助有关部门或者单位查处。有关部门或者单位应当依法查处，并于三十日内予以答复；不予处理或者处理不当的，县级以上地方人民政府负责妇女儿童工作的机构、妇女联合会可以向其提出督促处理意见，必要时可以提请同级人民政府开展督查。受害妇女进行诉讼需要帮助的，妇女联合会应当给予支持和帮助。
县级以上地方人民政府应当开通全国统一的妇女权益保护服务热线；妇女联合会负责妇女权益保护服务热线的具体运行，及时受理、移送有关侵害妇女合法权益的投诉、举报；有关部门或者单位接到投诉、举报后，应当及时予以处置。
期限余量 · 「三十日内」
-/
def left_ff8081818e750883018f08997f453e1b := remaining .day 30
theorem rule_ff8081818e750883018f08997f453e1b (used : Nat) :
    (∃ r : Int, left_ff8081818e750883018f08997f453e1b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818e750883018f08997f453e1b .day 29, left_ff8081818e750883018f08997f453e1b .day 30, left_ff8081818e750883018f08997f453e1b .day 31, left_ff8081818e750883018f08997f453e1b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文
第六十八条　违反本条例第二十七条第二款规定，对建设、勘察、设计、施工、工程监理、质量检测等单位提出不符合建设工程安全生产法律、法规和强制性标准规定的要求，任意压缩合理施工工期、降低工程质量和安全标准的，予以警告，责令限期改正，并处二十万元以上五十万元以下的罚款；造成生产安全事故，构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def fine_ff8081819014ec3f0190258783963d9c := inBand 20000000 50000000
theorem rule_ff8081819014ec3f0190258783963d9c (fen : Nat) :
    fine_ff8081819014ec3f0190258783963d9c fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff8081819014ec3f0190258783963d9c 19999999, fine_ff8081819014ec3f0190258783963d9c 20000000, fine_ff8081819014ec3f0190258783963d9c 50000000, fine_ff8081819014ec3f0190258783963d9c 50000001) =
    (false, true, true, false) := by decide

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文
第五十八条　违反本条例第二十七条、第三十条第三款和第三十八条第一款规定，宗教活动场所有下列情形之一的，由宗教事务部门责令限期改正；逾期未改正的，处一千元以上五千元以下罚款：
（一）冠以教派名称，使用违背独立自主自办原则的名称；
（二）未建立燃香、燃烛以及燃放烟花爆竹等管理制度，在殿堂内设置开放式燃香点；
（三）宗教教职人员兼任主要教职，未按照有关规定备案。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80808175265dd401768eca91611120 := inBand 100000 500000
theorem rule_ff80808175265dd401768eca91611120 (fen : Nat) :
    fine_ff80808175265dd401768eca91611120 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80808175265dd401768eca91611120 99999, fine_ff80808175265dd401768eca91611120 100000, fine_ff80808175265dd401768eca91611120 500000, fine_ff80808175265dd401768eca91611120 500001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文
第二十条　会计人员因依法履行职责受到错误处理的，有权向财政、监察或者其他有关部门投诉。收到投诉的部门有权处理的，应当自受理之日起三十日内提出处理意见，并书面答复投诉人；对不属于本部门职责范围的，应当依法及时移送有权处理的部门处理，并告知投诉人。
期限余量 · 「自受理之日起三十日内」
-/
def left_ff8081819ff54a6401a0460d7c5f1f70 := remaining .day 30
theorem rule_ff8081819ff54a6401a0460d7c5f1f70 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a0460d7c5f1f70 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54a6401a0460d7c5f1f70 .day 29, left_ff8081819ff54a6401a0460d7c5f1f70 .day 30, left_ff8081819ff54a6401a0460d7c5f1f70 .day 31, left_ff8081819ff54a6401a0460d7c5f1f70 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国农村土地承包法》若干问题的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7710537f5
原文
第四条　农村土地发包方应当与家庭承包方签订书面承包合同；未签订的，应当及时补签。对补签承包合同的，县级以上地方人民政府应当自补签承包合同之日起三十日内向承包方颁发相应的权属证书；对本规定实施前已经签订书面承包合同而未取得权属证书的，县级以上地方人民政府应当自本规定实施之日起三十日内向承包方颁发相应的权属证书。
承包合同约定的承包期少于法定期限的，应当延长至法定期限。
期限余量 · 「自本规定实施之日起三十日内」
-/
def left_4028abcc61277793016127f7710537f5 := remaining .day 30
theorem rule_4028abcc61277793016127f7710537f5 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f7710537f5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f7710537f5 .day 29, left_4028abcc61277793016127f7710537f5 .day 30, left_4028abcc61277793016127f7710537f5 .day 31, left_4028abcc61277793016127f7710537f5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文
第五十三条　公路、水上、航空、铁路的货运和邮政、快递等物流营运单位违反本办法第二十九条第一项、第二项规定的，由主管部门责令改正；拒不改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff80818182d99d7d0182eddbfa372c72 := inBand 500000 1000000
theorem rule_ff80818182d99d7d0182eddbfa372c72 (fen : Nat) :
    fine_ff80818182d99d7d0182eddbfa372c72 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff80818182d99d7d0182eddbfa372c72 499999, fine_ff80818182d99d7d0182eddbfa372c72 500000, fine_ff80818182d99d7d0182eddbfa372c72 1000000, fine_ff80818182d99d7d0182eddbfa372c72 1000001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文
第二十七条　台湾同胞投资企业协会可以代表其会员向人民政府及其有关部门或者机构投诉，提出建议、批评和意见。
对台湾同胞投资者、台湾同胞投资企业协会反映的问题，有关部门、机构应当及时处理，并在三十日内予以答复。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127f7d31d3860 := remaining .day 30
theorem rule_4028abcc61277793016127f7d31d3860 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f7d31d3860 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f7d31d3860 .day 29, left_4028abcc61277793016127f7d31d3860 .day 30, left_4028abcc61277793016127f7d31d3860 .day 31, left_4028abcc61277793016127f7d31d3860 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文
第五十七条　人民政府、监察委员会、人民法院或者人民检察院应当自收到审议意见、执法检查报告等之日起九十日内将研究处理情况由其办事机构送交有关专门委员会或者常务委员会有关工作机构征求意见后，向常务委员会提出书面报告。研究处理情况报告发给常务委员会组成人员。
期限余量 · 「自收到审议意见、执法检查报告等之日起九十日内」
-/
def left_ff808181a144173201a17cc0a14c3b39 := remaining .day 90
theorem rule_ff808181a144173201a17cc0a14c3b39 (used : Nat) :
    (∃ r : Int, left_ff808181a144173201a17cc0a14c3b39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff808181a144173201a17cc0a14c3b39 .day 89, left_ff808181a144173201a17cc0a14c3b39 .day 90, left_ff808181a144173201a17cc0a14c3b39 .day 91, left_ff808181a144173201a17cc0a14c3b39 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文
第十九条　违反本办法规定，不按照国家通用语言文字规范和标准使用语言文字的，由相关部门根据各自职责予以批评教育，并按照有关规定予以处理。
广告、招牌用字违反本办法规定的，县级以上工商行政管理部门应当对相关责任人给予警告，责令限期改正；拒不改正的，责令限期拆除，并处一千元以上一万元以下的罚款。
地名标志用字违反本办法规定的，县级以上地方人民政府民政行政管理部门应当对相关责任人给予警告，责令限期改正；拒不改正的，按照有关规定予以处罚。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_4028abcc61277793016127f093133052 := inBand 100000 1000000
theorem rule_4028abcc61277793016127f093133052 (fen : Nat) :
    fine_4028abcc61277793016127f093133052 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127f093133052 99999, fine_4028abcc61277793016127f093133052 100000, fine_4028abcc61277793016127f093133052 1000000, fine_4028abcc61277793016127f093133052 1000001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文
第四十二条　建设单位或者个人在建设项目开工建设前，应当向核发建设工程规划许可证、乡村建设规划许可证的机关申请验线。
发证机关应当自受理申请之日起十日内向建设单位或者个人出具验线意见。经验线合格，建设单位或者个人方可开工建设。
期限余量 · 「自受理申请之日起十日内」
-/
def left_4028abcc61277793016127faddab3bbc := remaining .day 10
theorem rule_4028abcc61277793016127faddab3bbc (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127faddab3bbc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127faddab3bbc .day 9, left_4028abcc61277793016127faddab3bbc .day 10, left_4028abcc61277793016127faddab3bbc .day 11, left_4028abcc61277793016127faddab3bbc .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文
第二十一条　工会主席、副主席任期未满时，不得随意调动其工作。确因工作需要调动的，应当事先征得本级工会委员会和上一级工会同意。上一级工会应当在接到征求意见后十五日内作出书面答复，逾期不答复的，视为同意。
罢免工会主席、副主席应当召开会员（代表）大会讨论，非经会员（代表）大会全体会员（代表）无记名投票过半数通过，不得罢免。
期限余量 · 「十五日内」
-/
def left_ff80818187aa33300187bc6bcbdf54dd := remaining .day 15
theorem rule_ff80818187aa33300187bc6bcbdf54dd (used : Nat) :
    (∃ r : Int, left_ff80818187aa33300187bc6bcbdf54dd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818187aa33300187bc6bcbdf54dd .day 14, left_ff80818187aa33300187bc6bcbdf54dd .day 15, left_ff80818187aa33300187bc6bcbdf54dd .day 16, left_ff80818187aa33300187bc6bcbdf54dd .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文
第二十九条　任何组织或者个人损害归侨、侨眷合法权益的，地方各级人民政府负责侨务工作的机构有权向有关部门提出处理意见，有关部门应当依法处理，并将处理结果自接到处理意见之日起三十日内告知同级人民政府负责侨务工作的机构。
期限余量 · 「自接到处理意见之日起三十日内」
-/
def left_4028abcc612777930161287bbd0e37c2 := remaining .day 30
theorem rule_4028abcc612777930161287bbd0e37c2 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287bbd0e37c2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161287bbd0e37c2 .day 29, left_4028abcc612777930161287bbd0e37c2 .day 30, left_4028abcc612777930161287bbd0e37c2 .day 31, left_4028abcc612777930161287bbd0e37c2 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文
第二十六条　村民对公布的村务内容有疑问的，可以直接向村民委员会询问或者提出意见，也可以通过村务监督委员会要求村民委员会作出解答。村民委员会应当在十五日内作出解答。
期限余量 · 「十五日内」
-/
def left_ff8081819cf9f396019db816a6df6136 := remaining .day 15
theorem rule_ff8081819cf9f396019db816a6df6136 (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f396019db816a6df6136 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819cf9f396019db816a6df6136 .day 14, left_ff8081819cf9f396019db816a6df6136 .day 15, left_ff8081819cf9f396019db816a6df6136 .day 16, left_ff8081819cf9f396019db816a6df6136 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文
第二十三条　违反本办法第二十条规定的，由县级以上人民政府卫生行政部门予以制止，并可根据情节给予警告，或者处以下列罚款：
（一）违反第一款第（一）项规定的，处以五千元以上二万元以下罚款；
（二）违反第一款第（二）、（三）项规定的，处以二千元以上五千元以下罚款；
（三）违反第二款规定的，处以一千元以上五千元以下罚款；
（四）违反第三款规定的，处以五百元以上二千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc61277793016128507e5d103e := inBand 100000 500000
theorem rule_4028abcc61277793016128507e5d103e (fen : Nat) :
    fine_4028abcc61277793016128507e5d103e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016128507e5d103e 99999, fine_4028abcc61277793016128507e5d103e 100000, fine_4028abcc61277793016128507e5d103e 500000, fine_4028abcc61277793016128507e5d103e 500001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文
第五十四条　有关行政管理部门应当自收到消费者的投诉或者消费者权益保护委员会转交的投诉之日起七个工作日内，予以处理并告知消费者或者转交投诉的消费者权益保护委员会，对不符合规定的投诉决定不予受理的，应当告知消费者或者转交投诉的消费者权益保护委员会不予受理的理由和其他解决争议的途径；对消费者权益保护委员会查询的事项，应当在十日内作出答复。
期限余量 · 「自收到消费者的投诉或者消费者权益保护委员会转交的投诉之日起七个工作日内」
-/
def left_ff8081819ff541ea01a04617e8b86fe3 := remaining .workday 7
theorem rule_ff8081819ff541ea01a04617e8b86fe3 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a04617e8b86fe3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8081819ff541ea01a04617e8b86fe3 .workday 6, left_ff8081819ff541ea01a04617e8b86fe3 .workday 7, left_ff8081819ff541ea01a04617e8b86fe3 .workday 8, left_ff8081819ff541ea01a04617e8b86fe3 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文
第十六条　单位和个人从事水产苗种生产的，应当向所在地县级人民政府渔业行政主管部门提出申请。但渔业生产者自育、自用水产苗种的除外。
对符合下列条件的申请，渔业行政主管部门应当自受理之日起十五日内作出批准决定：
（一）符合苗种繁殖培育总体规划要求；
（二）所用的亲体合格，来源符合要求；
（三）有配套的培育苗种设施和检验规范；
（四）有经考核合格的育苗技术人员。
期限余量 · 「自受理之日起十五日内」
-/
def left_ff8080816eea6bee016f0e510abc6610 := remaining .day 15
theorem rule_ff8080816eea6bee016f0e510abc6610 (used : Nat) :
    (∃ r : Int, left_ff8080816eea6bee016f0e510abc6610 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816eea6bee016f0e510abc6610 .day 14, left_ff8080816eea6bee016f0e510abc6610 .day 15, left_ff8080816eea6bee016f0e510abc6610 .day 16, left_ff8080816eea6bee016f0e510abc6610 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文
第七条　矿山建设工程投产之前，建设单位必须进行试运转或试生产，并向管理矿山企业的主管部门和劳动行政主管部门报送下列验收资料，申请验收：
（一）矿山安全卫生设施完成情况；
（二）各生产系统安全保障设施安全可靠性的评价资料；
（三）在试运转期间对有毒有害物质的检测数据。
负责组织验收的主管部门必须在接到企业申请之日起四十五日内组织有关部门前往验收。
期限余量 · 「四十五日内」
-/
def left_4028abcc6127779301612807b3a0498e := remaining .day 45
theorem rule_4028abcc6127779301612807b3a0498e (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612807b3a0498e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 45 :=
  remaining_iff .day 45 used
example : (left_4028abcc6127779301612807b3a0498e .day 44, left_4028abcc6127779301612807b3a0498e .day 45, left_4028abcc6127779301612807b3a0498e .day 46, left_4028abcc6127779301612807b3a0498e .workday 45) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文
第十五条　已登记的非机动车所有权发生转移的，非机动车所有人应当在三十日内办理转移登记，并提交行驶证、当事人身份证明。
非机动车号牌、行驶证丢失、损毁的，非机动车所有人凭身份证明到公安机关交通管理部门补领牌证。
期限余量 · 「三十日内」
-/
def left_4028abcc612777930161287b917d37ab := remaining .day 30
theorem rule_4028abcc612777930161287b917d37ab (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161287b917d37ab .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161287b917d37ab .day 29, left_4028abcc612777930161287b917d37ab .day 30, left_4028abcc612777930161287b917d37ab .day 31, left_4028abcc612777930161287b917d37ab .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文
第三十二条　违反本办法第十三条第二款规定，放生野生动物危害人畜安全的，由县级以上地方人民政府野生动物保护主管部门责令限期捕回，可以并处二千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80818187aa33300187bc7c3b0855c4 := inBand 200000 1000000
theorem rule_ff80818187aa33300187bc7c3b0855c4 (fen : Nat) :
    fine_ff80818187aa33300187bc7c3b0855c4 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80818187aa33300187bc7c3b0855c4 199999, fine_ff80818187aa33300187bc7c3b0855c4 200000, fine_ff80818187aa33300187bc7c3b0855c4 1000000, fine_ff80818187aa33300187bc7c3b0855c4 1000001) =
    (false, true, true, false) := by decide

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文
第十四条　集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到决定通知书之日起三日内，向同级人民政府申请复议。人民政府应当自接到申请复议书之日起三日内作出书面决定，通知负责人和主管机关。
期限余量 · 「自接到决定通知书之日起三日内」
-/
def left_4028abcc61277793016127ef05a52ed8 := remaining .day 3
theorem rule_4028abcc61277793016127ef05a52ed8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ef05a52ed8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016127ef05a52ed8 .day 2, left_4028abcc61277793016127ef05a52ed8 .day 3, left_4028abcc61277793016127ef05a52ed8 .day 4, left_4028abcc61277793016127ef05a52ed8 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文
第三十条　违反本条例第十条规定，由工商、新闻出版等有关部门按照各自的权限，责令改正，没收有关制品，可并处五百元以上五千元以下罚款；对直接责任人员，视其情节轻重给予行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_4028abcc61277793016128052fd346d3 := inBand 50000 500000
theorem rule_4028abcc61277793016128052fd346d3 (fen : Nat) :
    fine_4028abcc61277793016128052fd346d3 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc61277793016128052fd346d3 49999, fine_4028abcc61277793016128052fd346d3 50000, fine_4028abcc61277793016128052fd346d3 500000, fine_4028abcc61277793016128052fd346d3 500001) =
    (false, true, true, false) := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文
第十五条　经登记的选民名单应当在选举日的二十日前公布；采取每户派代表或者居民代表选举方式的，应当同时公布户的代表或者新一届居民代表名单。
对名单有异议的，应当自名单公布之日起五日内向居民选举委员会提出申诉。居民选举委员会应当自收到申诉之日起三日内依法作出调整并公布调整结果；不予调整的，应当向申诉人进行解释；对处理结果仍有异议的，可以向街道指导组申请复核。
期限余量 · 「自名单公布之日起五日内」
-/
def left_ff8081819e48b44c019ed530ca793849 := remaining .day 5
theorem rule_ff8081819e48b44c019ed530ca793849 (used : Nat) :
    (∃ r : Int, left_ff8081819e48b44c019ed530ca793849 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819e48b44c019ed530ca793849 .day 4, left_ff8081819e48b44c019ed530ca793849 .day 5, left_ff8081819e48b44c019ed530ca793849 .day 6, left_ff8081819e48b44c019ed530ca793849 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文
第二十四条　用人单位应当自收到《工会劳动法律监督意见书》之日起十五个工作日内，说明办理情况。用人单位认为工会劳动法律监督意见不适当的，应当书面说明理由。
期限余量 · 「自收到《工会劳动法律监督意见书》之日起十五个工作日内」
-/
def left_4028abcc612777930161282f7ec572f7 := remaining .workday 15
theorem rule_4028abcc612777930161282f7ec572f7 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161282f7ec572f7 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc612777930161282f7ec572f7 .workday 14, left_4028abcc612777930161282f7ec572f7 .workday 15, left_4028abcc612777930161282f7ec572f7 .workday 16, left_4028abcc612777930161282f7ec572f7 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文
第十九条　违反本条例规定，有第八条第（一）项至第（五）项行为之一的，由县级以上地方人民政府广播电视行政管理部门责令停止违法活动，没收从事违法活动的专用工具和设备，对个人处以一千元以上一万元以下罚款，对单位处以二万元以上十万元以下罚款；有第八条第（六）项至第（十二）项行为之一的，依照有关法律法规规定给予处罚；违反治安管理规定的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
有第八条规定行为之一的，广播电视设施管理单位可以要求停止侵害、恢复原状；造成损害的，可以要求依法予以赔偿。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc612777930161280bb19b4c84 := inBand 100000 1000000
theorem rule_4028abcc612777930161280bb19b4c84 (fen : Nat) :
    fine_4028abcc612777930161280bb19b4c84 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc612777930161280bb19b4c84 99999, fine_4028abcc612777930161280bb19b4c84 100000, fine_4028abcc612777930161280bb19b4c84 1000000, fine_4028abcc612777930161280bb19b4c84 1000001) =
    (false, true, true, false) := by decide

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文
第五十二条　违反本条例第二十七条第二款规定的，责令改正，并处以一万元以上二万元以下的罚款。
罚款区间 · 「一万元以上二万元以下的罚款」
-/
def fine_4028abcc61277793016127feb89c3fea := inBand 1000000 2000000
theorem rule_4028abcc61277793016127feb89c3fea (fen : Nat) :
    fine_4028abcc61277793016127feb89c3fea fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 1000000 :=
  offset_iff 1000000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127feb89c3fea 999999, fine_4028abcc61277793016127feb89c3fea 1000000, fine_4028abcc61277793016127feb89c3fea 2000000, fine_4028abcc61277793016127feb89c3fea 2000001) =
    (false, true, true, false) := by decide

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文
第三十二条　适龄公民拒绝、逃避兵役登记和征兵体格检查的，由县（市、区）人民政府责令限期改正；逾期不改正的，由县（市、区）人民政府强制其进行兵役登记和体格检查，并可处以二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_4028abcc612777930161286160db207c := inBand 200000 1000000
theorem rule_4028abcc612777930161286160db207c (fen : Nat) :
    fine_4028abcc612777930161286160db207c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc612777930161286160db207c 199999, fine_4028abcc612777930161286160db207c 200000, fine_4028abcc612777930161286160db207c 1000000, fine_4028abcc612777930161286160db207c 1000001) =
    (false, true, true, false) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文
第四十二条　经鉴定为危险房屋的，乡（镇）人民政府、街道办事处应当自鉴定报告备案之日起三日内，向房屋使用安全责任人发出危险房屋治理通知书，提出处理意见和治理期限。危及公共安全的，应当立即报告县（市、区）人民政府。
期限余量 · 「自鉴定报告备案之日起三日内」
-/
def left_ff808181927f127601966587a3aa6ad4 := remaining .day 3
theorem rule_ff808181927f127601966587a3aa6ad4 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601966587a3aa6ad4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff808181927f127601966587a3aa6ad4 .day 2, left_ff808181927f127601966587a3aa6ad4 .day 3, left_ff808181927f127601966587a3aa6ad4 .day 4, left_ff808181927f127601966587a3aa6ad4 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文
第九条　经营者应当依法律、法规的规定和合同的约定履行合同，不得在合同签订前收取定金，不得在合同外收取费用；经营者获准变更规划设计和建筑设计的，应当在获准变更之日起十日内书面通知消费者，与消费者协商变更或解除合同。
期限余量 · 「十日内」
-/
def left_4028abcc61277793016127eef8352eca := remaining .day 10
theorem rule_4028abcc61277793016127eef8352eca (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127eef8352eca .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127eef8352eca .day 9, left_4028abcc61277793016127eef8352eca .day 10, left_4028abcc61277793016127eef8352eca .day 11, left_4028abcc61277793016127eef8352eca .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文
第五十九条　投诉应当自中标结果公示之日起十日内以书面形式提出。投诉人是法人的，投诉书应当由单位盖章，并经法定代表人或者其授权代表签字；投诉人是其他单位或者个人的，投诉书应当由主要负责人或者投诉人本人签字，并附有效身份证件复印件。
投诉人不得以投诉为名排挤竞争对手，不得进行虚假、恶意投诉，阻碍招标投标活动的正常进行。
期限余量 · 「自中标结果公示之日起十日内」
-/
def left_2c90e5bb6a291f86016a9fa17ab00aa3 := remaining .day 10
theorem rule_2c90e5bb6a291f86016a9fa17ab00aa3 (used : Nat) :
    (∃ r : Int, left_2c90e5bb6a291f86016a9fa17ab00aa3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5bb6a291f86016a9fa17ab00aa3 .day 9, left_2c90e5bb6a291f86016a9fa17ab00aa3 .day 10, left_2c90e5bb6a291f86016a9fa17ab00aa3 .day 11, left_2c90e5bb6a291f86016a9fa17ab00aa3 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文
第八条　地方各级人民政府台湾事务办公室自接到受赠单位申报之日起十五日内，将办理结果通知申报单位。逾期未做出答复的，视为批准。
期限余量 · 「自接到受赠单位申报之日起十五日内」
-/
def left_2c90e5bb6a291f86016a9fc210290b25 := remaining .day 15
theorem rule_2c90e5bb6a291f86016a9fc210290b25 (used : Nat) :
    (∃ r : Int, left_2c90e5bb6a291f86016a9fc210290b25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5bb6a291f86016a9fc210290b25 .day 14, left_2c90e5bb6a291f86016a9fc210290b25 .day 15, left_2c90e5bb6a291f86016a9fc210290b25 .day 16, left_2c90e5bb6a291f86016a9fc210290b25 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文
第二十六条　实施专项督导或者综合督导的基本程序：
（一）向被督导单位提前发出督导书面通知；
（二）被督导单位被要求自评的，应当在规定时间内提交自评报告和相关书面材料；
（三）成立由三名以上督学组成的督导组，对被督导单位的自评报告进行审核，确定督导重点，提前发布公告，按时实施实地督导检查；
（四）督导组综合评议被督导单位的自评报告、实地检查情况和公众的意见，形成初步督导意见，并向被督导单位反馈，被督导单位对初步督导意见有异议的，可以自收到初步督导意见之日起十个工作日内向督导组提交书面申辩意见；
（五）教育督导机构应当根据督导组的初步督导意见，综合分析被督导单位的申辩意见，向被督导单位发出督导意见书。督导意见书应当就督导事项对被督导单位作出客观公正评价，对存在的问题，应当提出限期整改要求和建议；
（六）教育督导机构向本级人民政府提交教育督导报告，并报上级教育督导机构备案。
期限余量 · 「自收到初步督导意见之日起十个工作日内」
-/
def left_4028abcc6127779301612827b3386a77 := remaining .workday 10
theorem rule_4028abcc6127779301612827b3386a77 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612827b3386a77 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc6127779301612827b3386a77 .workday 9, left_4028abcc6127779301612827b3386a77 .workday 10, left_4028abcc6127779301612827b3386a77 .workday 11, left_4028abcc6127779301612827b3386a77 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文
第四十三条　人民法院、人民检察院以及公安机关、工商行政管理部门和海关等执法部门依法没收、扣押、追缴的文物，应当自没收、扣押、追缴之日起五日内移交省人民政府文物行政主管部门指定的国有文物收藏单位暂存。
负责暂存的国有文物收藏单位应当做好暂存文物的保护管理工作，并为相关部门取证提供方便。
案件结案后，人民法院、人民检察院以及公安机关、工商行政管理部门和海关等执法部门应当对暂存文物依法分别处理。
期限余量 · 「自没收、扣押、追缴之日起五日内」
-/
def left_ff808081713927d101718717117e6347 := remaining .day 5
theorem rule_ff808081713927d101718717117e6347 (used : Nat) :
    (∃ r : Int, left_ff808081713927d101718717117e6347 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808081713927d101718717117e6347 .day 4, left_ff808081713927d101718717117e6347 .day 5, left_ff808081713927d101718717117e6347 .day 6, left_ff808081713927d101718717117e6347 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文
第六十三条　违反本条例第四十二条规定，旅游经营者未按照规定制作和保存业务档案，或者未按照规定报送经营和财务等信息统计资料的，由县级以上地方人民政府旅游主管部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_4028abcc6127779301612811443551b5 := inBand 200000 1000000
theorem rule_4028abcc6127779301612811443551b5 (fen : Nat) :
    fine_4028abcc6127779301612811443551b5 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612811443551b5 199999, fine_4028abcc6127779301612811443551b5 200000, fine_4028abcc6127779301612811443551b5 1000000, fine_4028abcc6127779301612811443551b5 1000001) =
    (false, true, true, false) := by decide

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文
第六十九条　电竞酒店经营者违反本条例第三十四条第二款规定，未在显著位置设置未成年人禁入标志的，由文化和旅游部门责令限期改正，给予警告，可以并处一万元以下罚款；接纳未成年人进入禁入区域的，给予警告，没收违法所得，可以并处一万元以上五万元以下罚款；拒不改正或者情节严重的，责令停业整顿，可以并处五万元以上二十万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819aedd63e019b4397e9c0409e := inBand 1000000 5000000
theorem rule_ff8081819aedd63e019b4397e9c0409e (fen : Nat) :
    fine_ff8081819aedd63e019b4397e9c0409e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819aedd63e019b4397e9c0409e 999999, fine_ff8081819aedd63e019b4397e9c0409e 1000000, fine_ff8081819aedd63e019b4397e9c0409e 5000000, fine_ff8081819aedd63e019b4397e9c0409e 5000001) =
    (false, true, true, false) := by decide

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文
第四十一条　机关及其工作人员对效能问责决定不服的，可以自收到效能问责决定之日起三十日内提出书面申诉。对机关作出的效能问责决定不服的，可以向作出效能问责决定的机关的上一级机关或者同级机关效能建设工作机构提出申诉；对机关效能建设工作机构作出的效能问责决定不服的，可以向上一级机关效能建设工作机构提出申诉。申诉期间不停止效能问责的执行。机关及其工作人员不因提出申诉而被加重问责。
受理申诉的机关或者机关效能建设工作机构应当自接到书面申诉之日起三十日内作出申诉处理决定，并及时将申诉处理决定书送达申诉人和作出效能问责决定的机关。
被问责的机关及其工作人员对申诉处理决定不服，又以同一理由继续申诉的，有关机关不予受理。
期限余量 · 「自接到书面申诉之日起三十日内」
-/
def left_ff8081818e750bc6018f09b0ce84692a := remaining .day 30
theorem rule_ff8081818e750bc6018f09b0ce84692a (used : Nat) :
    (∃ r : Int, left_ff8081818e750bc6018f09b0ce84692a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818e750bc6018f09b0ce84692a .day 29, left_ff8081818e750bc6018f09b0ce84692a .day 30, left_ff8081818e750bc6018f09b0ce84692a .day 31, left_ff8081818e750bc6018f09b0ce84692a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文
第十五条　登记参加选举的村民名单应当在选举日的二十日前公布。
对公布的登记参加选举的村民名单有异议的，应当自名单公布之日起的五日内向村民选举委员会申诉。村民选举委员会应当自收到申诉之日起三日内依法作出调整或者解释，并公布调整结果。
期限余量 · 「自收到申诉之日起三日内」
-/
def left_ff8081819db9d932019db9ded7400047 := remaining .day 3
theorem rule_ff8081819db9d932019db9ded7400047 (used : Nat) :
    (∃ r : Int, left_ff8081819db9d932019db9ded7400047 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819db9d932019db9ded7400047 .day 2, left_ff8081819db9d932019db9ded7400047 .day 3, left_ff8081819db9d932019db9ded7400047 .day 4, left_ff8081819db9d932019db9ded7400047 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文
第三十七条　被审计单位对审计结论和意见书有异议的，可以自收到审计结论和意见书之日起六十日内，依法向作出审计结论和意见书的农业农村主管部门的同级人民政府申请复议；也可以依法直接向人民法院提起诉讼。
期限余量 · 「自收到审计结论和意见书之日起六十日内」
-/
def left_ff8081818e750aac018f0a1f369c6645 := remaining .day 60
theorem rule_ff8081818e750aac018f0a1f369c6645 (used : Nat) :
    (∃ r : Int, left_ff8081818e750aac018f0a1f369c6645 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081818e750aac018f0a1f369c6645 .day 59, left_ff8081818e750aac018f0a1f369c6645 .day 60, left_ff8081818e750aac018f0a1f369c6645 .day 61, left_ff8081818e750aac018f0a1f369c6645 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文
第五十二条　违反本条例第四十二条第二款规定，擅自移动、占用、拆除或者损毁林业有害生物防治设施、设备的，由县级以上地方人民政府林业主管部门责令限期改正，恢复原状；逾期不改正的，并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_2c90e5ba65c68cf70167c57250a82fef := inBand 100000 500000
theorem rule_2c90e5ba65c68cf70167c57250a82fef (fen : Nat) :
    fine_2c90e5ba65c68cf70167c57250a82fef fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167c57250a82fef 99999, fine_2c90e5ba65c68cf70167c57250a82fef 100000, fine_2c90e5ba65c68cf70167c57250a82fef 500000, fine_2c90e5ba65c68cf70167c57250a82fef 500001) =
    (false, true, true, false) := by decide

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文
第二十三条　地方各级人民政府应当自受理林木林地权属争议处理申请之日起十日内，将申请书的副本发送给被申请人。被申请人应当自收到申请书副本之日起十五日内，提出书面答复并提交有关材料。
被申请人无正当理由没有在规定时间提出书面答复或者提交有关材料的，不影响争议的处理。
期限余量 · 「自受理林木林地权属争议处理申请之日起十日内」
-/
def left_4028abcc61277793016127f1a2333170 := remaining .day 10
theorem rule_4028abcc61277793016127f1a2333170 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f1a2333170 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127f1a2333170 .day 9, left_4028abcc61277793016127f1a2333170 .day 10, left_4028abcc61277793016127f1a2333170 .day 11, left_4028abcc61277793016127f1a2333170 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文
第三十一条　经审核符合抵押登记条件的，县级以上地方人民政府林业主管部门应当自受理申请之日起七日内办理抵押登记，在《中华人民共和国林权证》上标注，并向抵押权人出具抵押登记证明。
期限余量 · 「自受理申请之日起七日内」
-/
def left_4028abcc61277793016128026bb34407 := remaining .day 7
theorem rule_4028abcc61277793016128026bb34407 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128026bb34407 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016128026bb34407 .day 6, left_4028abcc61277793016128026bb34407 .day 7, left_4028abcc61277793016128026bb34407 .day 8, left_4028abcc61277793016128026bb34407 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文
第十七条　在利用机关、团体、企业事业单位和其他组织保管的档案中，有下列行为之一的，由县级以上地方人民政府档案行政管理机构或者有关主管部门给予警告；情节严重的，对单位处以三千元以上三万元以下，对个人处以三百元以上三千元以下的罚款；造成损失的，责令赔偿损失；构成犯罪的，依法追究刑事责任：
（一）损毁、丢失属于国家所有的档案的；
（二）违反有关规定，擅自提供、抄录、公布、销毁属于国家所有的档案的；
（三）涂改、伪造档案的。
罚款区间 · 「三百元以上三千元以下的罚款」
-/
def fine_4028abcc61277793016127fc623d3d61 := inBand 30000 300000
theorem rule_4028abcc61277793016127fc623d3d61 (fen : Nat) :
    fine_4028abcc61277793016127fc623d3d61 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000 :=
  offset_iff 30000 300000 fen (by decide)
example : (fine_4028abcc61277793016127fc623d3d61 29999, fine_4028abcc61277793016127fc623d3d61 30000, fine_4028abcc61277793016127fc623d3d61 300000, fine_4028abcc61277793016127fc623d3d61 300001) =
    (false, true, true, false) := by decide

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文
第二十五条　 
需要进入保护区从事科研、教学、参观、拍摄、登山等活动的单位和个人，应在进入保护区前，向保护区管理机构或其主管的林业行政主管部门提出申请，保护区管理机构或其主管的林业行政主管部门应当在接到申请之日起十五日内作出批准或不批准的决定；作出不批准决定的，应向申请者说明理由。
申请内容应当包括拟进入保护区的日期、人数、活动项目、区域、期限和组织单位或个人姓名、地址等事项。
保护区接待境外、国外人士，按国家有关规定办理。
期限余量 · 「十五日内」
-/
def left_2c90e5b9692e8253016998f59978689a := remaining .day 15
theorem rule_2c90e5b9692e8253016998f59978689a (used : Nat) :
    (∃ r : Int, left_2c90e5b9692e8253016998f59978689a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5b9692e8253016998f59978689a .day 14, left_2c90e5b9692e8253016998f59978689a .day 15, left_2c90e5b9692e8253016998f59978689a .day 16, left_2c90e5b9692e8253016998f59978689a .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文
第四十三条　违反本条例第十九条第二款规定，携带火源、火种和易燃易爆物品进入常年禁火区域的，由县级以上地方人民政府林业主管部门责令改正；拒不改正的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_4028abcc61277793016127f5532e3580 := inBand 50000 100000
theorem rule_4028abcc61277793016127f5532e3580 (fen : Nat) :
    fine_4028abcc61277793016127f5532e3580 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_4028abcc61277793016127f5532e3580 49999, fine_4028abcc61277793016127f5532e3580 50000, fine_4028abcc61277793016127f5532e3580 100000, fine_4028abcc61277793016127f5532e3580 100001) =
    (false, true, true, false) := by decide

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文
第三十八条　违反本条例第十四条规定的，由武夷山世界遗产管理机构责令改正，并处以五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8080816f21a161016f328955ed1834 := inBand 500000 5000000
theorem rule_ff8080816f21a161016f328955ed1834 (fen : Nat) :
    fine_ff8080816f21a161016f328955ed1834 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8080816f21a161016f328955ed1834 499999, fine_ff8080816f21a161016f328955ed1834 500000, fine_ff8080816f21a161016f328955ed1834 5000000, fine_ff8080816f21a161016f328955ed1834 5000001) =
    (false, true, true, false) := by decide

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文
第五十八条　擅自进入武夷山国家公园核心保护区从事第十九条规定以外的活动的，由国家公园管理机构责令改正，可以处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819014efb40190256e7de652ff := inBand 100000 1000000
theorem rule_ff8081819014efb40190256e7de652ff (fen : Nat) :
    fine_ff8081819014efb40190256e7de652ff fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819014efb40190256e7de652ff 99999, fine_ff8081819014efb40190256e7de652ff 100000, fine_ff8081819014efb40190256e7de652ff 1000000, fine_ff8081819014efb40190256e7de652ff 1000001) =
    (false, true, true, false) := by decide

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文
第三十七条　违反本条例第二十一条规定，有下列行为之一的，由县级以上气象主管机构责令改正，给予警告，可以并处一万元以上三万元以下罚款：
（一）使用不符合国家气象技术标准的气象资料进行气候可行性论证的；
（二）伪造气象资料或者其他原始资料、出具虚假论证报告的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081818793d8520187bc8473c0507d := inBand 1000000 3000000
theorem rule_ff8081818793d8520187bc8473c0507d (fen : Nat) :
    fine_ff8081818793d8520187bc8473c0507d fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081818793d8520187bc8473c0507d 999999, fine_ff8081818793d8520187bc8473c0507d 1000000, fine_ff8081818793d8520187bc8473c0507d 3000000, fine_ff8081818793d8520187bc8473c0507d 3000001) =
    (false, true, true, false) := by decide

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文
第三十三条　违反本条例，有下列行为之一的，由县以上气象主管机构或者其他有关部门给予警告并责令限期改正；逾期不改正的，在当地媒体上予以通报，可以并处六千元以上三万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）应当安装雷电防护装置而未安装的；
（二）易燃易爆等危险环境场所的雷电防护装置未定期进行检测的。
罚款区间 · 「六千元以上三万元以下的罚款」
-/
def fine_ff8081818160c35a01816156de0a08e1 := inBand 600000 3000000
theorem rule_ff8081818160c35a01816156de0a08e1 (fen : Nat) :
    fine_ff8081818160c35a01816156de0a08e1 fen = true ↔ 600000 ≤ fen ∧ fen - 600000 ≤ 2400000 :=
  offset_iff 600000 3000000 fen (by decide)
example : (fine_ff8081818160c35a01816156de0a08e1 599999, fine_ff8081818160c35a01816156de0a08e1 600000, fine_ff8081818160c35a01816156de0a08e1 3000000, fine_ff8081818160c35a01816156de0a08e1 3000001) =
    (false, true, true, false) := by decide

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文
第三十条　违反本条例第二十三条第一款规定，机动车辆在未兼作道路的水利工程堤顶、坝顶上通行的，由水行政主管部门或者其他有关部门责令停止违法行为，处二百元以上一千元以下罚款；造成水利工程损毁的，责令采取补救措施，依法予以赔偿。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081818c24df58018c679531dd68df := inBand 20000 100000
theorem rule_ff8081818c24df58018c679531dd68df (fen : Nat) :
    fine_ff8081818c24df58018c679531dd68df fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081818c24df58018c679531dd68df 19999, fine_ff8081818c24df58018c679531dd68df 20000, fine_ff8081818c24df58018c679531dd68df 100000, fine_ff8081818c24df58018c679531dd68df 100001) =
    (false, true, true, false) := by decide

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文
第四十五条　违反本条例第二十二条规定，生产建设单位未按照批准的水土保持方案，在主体工程初步设计和施工图设计中同时开展水土保持设计的，由县级以上地方人民政府水行政主管部门责令限期改正；逾期未改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_ff8081818160c35a0181616140090a6c := inBand 5000000 20000000
theorem rule_ff8081818160c35a0181616140090a6c (fen : Nat) :
    fine_ff8081818160c35a0181616140090a6c fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081818160c35a0181616140090a6c 4999999, fine_ff8081818160c35a0181616140090a6c 5000000, fine_ff8081818160c35a0181616140090a6c 20000000, fine_ff8081818160c35a0181616140090a6c 20000001) =
    (false, true, true, false) := by decide

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文
第十四条　水行政主管部门查处水事违法案件，应当自立案之日起三十日内作出处理决定。重大、复杂的案件，经上一级水行政主管部门批准，可以延长三十日。省水行政主管部门查处水事违法案件需要延期的，应当经本部门负责人集体讨论决定。
期限余量 · 「自立案之日起三十日内」
-/
def left_4028abcc61277793016128719cf62fae := remaining .day 30
theorem rule_4028abcc61277793016128719cf62fae (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128719cf62fae .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016128719cf62fae .day 29, left_4028abcc61277793016128719cf62fae .day 30, left_4028abcc61277793016128719cf62fae .day 31, left_4028abcc61277793016128719cf62fae .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文
第六十七条　违反本条例第五十二条第二款规定，生产、储存危险化学品的企业事业单位未按照规定建设事故应急池等水污染应急设施的，由省、设区的市人民政府生态环境主管部门或者其派出机构责令限期改正，并处十万元以上五十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def fine_ff8081819ff54a6401a046ba8499283f := inBand 10000000 50000000
theorem rule_ff8081819ff54a6401a046ba8499283f (fen : Nat) :
    fine_ff8081819ff54a6401a046ba8499283f fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff8081819ff54a6401a046ba8499283f 9999999, fine_ff8081819ff54a6401a046ba8499283f 10000000, fine_ff8081819ff54a6401a046ba8499283f 50000000, fine_ff8081819ff54a6401a046ba8499283f 50000001) =
    (false, true, true, false) := by decide

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文
第四十四条　违反本条例第三十四条规定，水工程的管理单位不执行水量调度的，由县级以上地方人民政府水行政主管部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_ff8081819ff54ab801a046c121726aeb := inBand 5000000 20000000
theorem rule_ff8081819ff54ab801a046c121726aeb (fen : Nat) :
    fine_ff8081819ff54ab801a046c121726aeb fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a046c121726aeb 4999999, fine_ff8081819ff54ab801a046c121726aeb 5000000, fine_ff8081819ff54ab801a046c121726aeb 20000000, fine_ff8081819ff54ab801a046c121726aeb 20000001) =
    (false, true, true, false) := by decide

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文
第四十三条　违反本条例第三十六条第一款规定，擅自修建取水、引水、蓄水、排水、阻水、排污、排渣工程以及河道治理工程，擅自设置拦网的，由县级以上地方人民政府水行政主管部门责令停止违法行为，限期改正，并处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a046c1d7086af2 := inBand 5000000 20000000
theorem rule_ff8081819ff54ab801a046c1d7086af2 (fen : Nat) :
    fine_ff8081819ff54ab801a046c1d7086af2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a046c1d7086af2 4999999, fine_ff8081819ff54ab801a046c1d7086af2 5000000, fine_ff8081819ff54ab801a046c1d7086af2 20000000, fine_ff8081819ff54ab801a046c1d7086af2 20000001) =
    (false, true, true, false) := by decide

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文
第三十六条　实行重点监管的货物装载源头单位违反本条例第十五条第二款规定的，由交通运输综合执法机构责令限期改正；逾期未改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081818a1cb3c3018a214e42310d94 := inBand 100000 500000
theorem rule_ff8081818a1cb3c3018a214e42310d94 (fen : Nat) :
    fine_ff8081818a1cb3c3018a214e42310d94 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818a1cb3c3018a214e42310d94 99999, fine_ff8081818a1cb3c3018a214e42310d94 100000, fine_ff8081818a1cb3c3018a214e42310d94 500000, fine_ff8081818a1cb3c3018a214e42310d94 500001) =
    (false, true, true, false) := by decide

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文
第三十一条　涂改、买卖浅海、滩涂水产养殖证的，由县级以上人民政府渔业行政主管部门或者其所属的渔政监督管理机构没收违法所得，并处以五百元以上三千元以下罚款。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_ff8081819ff54ab801a046c62af26b15 := inBand 50000 300000
theorem rule_ff8081819ff54ab801a046c62af26b15 (fen : Nat) :
    fine_ff8081819ff54ab801a046c62af26b15 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff8081819ff54ab801a046c62af26b15 49999, fine_ff8081819ff54ab801a046c62af26b15 50000, fine_ff8081819ff54ab801a046c62af26b15 300000, fine_ff8081819ff54ab801a046c62af26b15 300001) =
    (false, true, true, false) := by decide

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文
第六十四条　违反本条例第四十条规定，编制、印刷、出版、登载、展示的地图和生产、加工制作的附有地图图形的产品，未按照规定标明地图审图号的，由县级以上地方人民政府测绘地理信息主管部门责令改正，没收全部地图或者附有地图图形的产品，处二千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818199e72aa4019a05b8dcaf7263 := inBand 1000000 5000000
theorem rule_ff80818199e72aa4019a05b8dcaf7263 (fen : Nat) :
    fine_ff80818199e72aa4019a05b8dcaf7263 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818199e72aa4019a05b8dcaf7263 999999, fine_ff80818199e72aa4019a05b8dcaf7263 1000000, fine_ff80818199e72aa4019a05b8dcaf7263 5000000, fine_ff80818199e72aa4019a05b8dcaf7263 5000001) =
    (false, true, true, false) := by decide

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文
第十八条　海域使用审批决定应当自受理海域使用申请之日起三十日内作出，但依法需要听证、招标、拍卖、勘测和专家评审的，所需时间不计算在内。
期限余量 · 「自受理海域使用申请之日起三十日内」
-/
def left_ff8081819ff54ab801a046c02f486adb := remaining .day 30
theorem rule_ff8081819ff54ab801a046c02f486adb (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a046c02f486adb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54ab801a046c02f486adb .day 29, left_ff8081819ff54ab801a046c02f486adb .day 30, left_ff8081819ff54ab801a046c02f486adb .day 31, left_ff8081819ff54ab801a046c02f486adb .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文
第三十二条　违反本条例第二十一条第二款规定，在海岸发现非法宣传品并私藏、留用或者擅自处理的，由公安机关处五百元以上二千元以下罚款，对非法宣传品予以收缴。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff80818199e72c4f019a05a1a30e6df4 := inBand 50000 200000
theorem rule_ff80818199e72c4f019a05a1a30e6df4 (fen : Nat) :
    fine_ff80818199e72c4f019a05a1a30e6df4 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff80818199e72c4f019a05a1a30e6df4 49999, fine_ff80818199e72c4f019a05a1a30e6df4 50000, fine_ff80818199e72c4f019a05a1a30e6df4 200000, fine_ff80818199e72c4f019a05a1a30e6df4 200001) =
    (false, true, true, false) := by decide

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文
第十八条　引进海洋动植物物种的，应当依法向省人民政府渔业行政主管部门或者其他有关部门提出申请，并提交海洋生物物种释放安全环境评价报告。省人民政府渔业行政主管部门或者其他有关部门接到申请后，应当组织有关部门和专家进行科学论证，并自接到申请之日起三十日内作出批准或者不批准的决定，书面通知申请人。法律、法规规定需要报上级主管部门或者国务院批准的，从其规定。
有关部门应当对引进的海洋生物物种组织跟踪观察，发现可能对海洋环境造成危害的，应当及时采取措施，避免危害的发生或者减轻、消除危害。
期限余量 · 「自接到申请之日起三十日内」
-/
def left_ff8081819ff54ab801a046bb53d06acd := remaining .day 30
theorem rule_ff8081819ff54ab801a046bb53d06acd (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a046bb53d06acd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081819ff54ab801a046bb53d06acd .day 29, left_ff8081819ff54ab801a046bb53d06acd .day 30, left_ff8081819ff54ab801a046bb53d06acd .day 31, left_ff8081819ff54ab801a046bb53d06acd .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文
第五十七条　消防救援机构、住房和城乡建设主管部门作出责令停产停业、停止施工、停止使用的行政处罚决定，被处罚单位逾期不执行的，由作出决定的部门依法强制执行。
被责令停产停业、停止施工、停止使用的，应当在整改后向作出决定的部门报告，作出决定的部门应当自接到报告之日起三个工作日内进行检查，自检查之日起三个工作日内作出决定，送达当事人。未经检查或者经检查不合格的，不得恢复生产、经营、施工、使用。
期限余量 · 「自接到报告之日起三个工作日内」
-/
def left_ff80818188c8b06b0188dd0b283c4b9b := remaining .workday 3
theorem rule_ff80818188c8b06b0188dd0b283c4b9b (used : Nat) :
    (∃ r : Int, left_ff80818188c8b06b0188dd0b283c4b9b .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80818188c8b06b0188dd0b283c4b9b .workday 2, left_ff80818188c8b06b0188dd0b283c4b9b .workday 3, left_ff80818188c8b06b0188dd0b283c4b9b .workday 4, left_ff80818188c8b06b0188dd0b283c4b9b .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文
第三十九条　违反本条例第十八条第一款规定，人为损坏渔港设施的，应当承担赔偿责任，属于故意损坏的，并处以一千元以上五千元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_4028abcc6127779301612877601d3553 := inBand 100000 500000
theorem rule_4028abcc6127779301612877601d3553 (fen : Nat) :
    fine_4028abcc6127779301612877601d3553 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc6127779301612877601d3553 99999, fine_4028abcc6127779301612877601d3553 100000, fine_4028abcc6127779301612877601d3553 500000, fine_4028abcc6127779301612877601d3553 500001) =
    (false, true, true, false) := by decide

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文
第七条　主要港口总体规划，由港口行政管理部门编制，经港口所在地设区的市人民政府审核同意后送省人民政府交通主管部门。省人民政府交通主管部门会同省人民政府发展改革部门审查并征求有关方面意见后报省人民政府，依法由国务院交通主管部门会同省人民政府批准后公布实施。主要港口以国务院交通主管部门公布的主要港口名录为准。
重要港口总体规划，由港口行政管理部门编制，经港口所在地设区的市人民政府审核同意后送省人民政府交通主管部门。省人民政府交通主管部门会同省人民政府发展改革部门审查并征求有关方面意见后报省人民政府。省人民政府征求国务院交通主管部门意见后批准，并公布实施。重要港口名录由省人民政府征求国务院交通主管部门的意见后确定并公布。
前二款规定以外的港口总体规划，由港口行政管理部门编制，征求省人民政府交通主管部门的意见，经港口所在地设区的市人民政府批准后公布实施，报省人民政府备案。省人民政府交通主管部门认为不符合全省港口布局规划的，应当自收到征求意见的材料之日起三十日内提出修改意见；港口所在地设区的市人民政府对省人民政府交通主管部门修改意见有异议的，报省人民政府决定。
跨设区的市行政区域的港口总体规划在报送审批前，应当分别经港口所在地设区的市人民政府审核同意。
期限余量 · 「自收到征求意见的材料之日起三十日内」
-/
def left_4028abcc6127779301612800d7d84242 := remaining .day 30
theorem rule_4028abcc6127779301612800d7d84242 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612800d7d84242 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612800d7d84242 .day 29, left_4028abcc6127779301612800d7d84242 .day 30, left_4028abcc6127779301612800d7d84242 .day 31, left_4028abcc6127779301612800d7d84242 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文
第三十九条　违反本条例第二十七条第二款规定，未及时清除或者回收捕捞网具的，由县级以上地方人民政府海洋与渔业主管部门责令限期改正；逾期未改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181844232f7018529e99f426c47 := inBand 50000 200000
theorem rule_ff808181844232f7018529e99f426c47 (fen : Nat) :
    fine_ff808181844232f7018529e99f426c47 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181844232f7018529e99f426c47 49999, fine_ff808181844232f7018529e99f426c47 50000, fine_ff808181844232f7018529e99f426c47 200000, fine_ff808181844232f7018529e99f426c47 200001) =
    (false, true, true, false) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文
第三十八条　管道燃气用户改变燃气用途或者安装、改装、拆除燃气设施，向管道燃气经营者提出申请后，管道燃气经营者应当自接到申请之日起五日内及时答复，对符合规范要求的应当及时办理。
期限余量 · 「自接到申请之日起五日内」
-/
def left_ff808181971b897301979c95a1c86bbf := remaining .day 5
theorem rule_ff808181971b897301979c95a1c86bbf (used : Nat) :
    (∃ r : Int, left_ff808181971b897301979c95a1c86bbf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181971b897301979c95a1c86bbf .day 4, left_ff808181971b897301979c95a1c86bbf .day 5, left_ff808181971b897301979c95a1c86bbf .day 6, left_ff808181971b897301979c95a1c86bbf .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文
第三十二条　业主委员会委员资格终止的，业主委员会应当在物业服务区域内醒目位置公告，并可以通过移动通信等电子信息方式告知全体业主；业主委员会不公告的，乡（镇）人民政府或者街道办事处应当督促业主委员会公告。业主委员会委员应当自资格终止或者停止职务之日起五日内将其保管的有关财务账簿凭证、档案等文件资料、印章及其他属于全体业主所有的财物移交给业主委员会。
期限余量 · 「自资格终止或者停止职务之日起五日内」
-/
def left_ff8081818a1cb546018a219067b70d82 := remaining .day 5
theorem rule_ff8081818a1cb546018a219067b70d82 (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018a219067b70d82 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081818a1cb546018a219067b70d82 .day 4, left_ff8081818a1cb546018a219067b70d82 .day 5, left_ff8081818a1cb546018a219067b70d82 .day 6, left_ff8081818a1cb546018a219067b70d82 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文
第四十五条　违反本条例第十八条规定，小型牲畜屠宰点屠宰的牲畜产品超出供应区域销售的，由县级以上地方人民政府相关主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_ff8081819e48b3aa019ed5413415395d := inBand 500000 1000000
theorem rule_ff8081819e48b3aa019ed5413415395d (fen : Nat) :
    fine_ff8081819e48b3aa019ed5413415395d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081819e48b3aa019ed5413415395d 499999, fine_ff8081819e48b3aa019ed5413415395d 500000, fine_ff8081819e48b3aa019ed5413415395d 1000000, fine_ff8081819e48b3aa019ed5413415395d 1000001) =
    (false, true, true, false) := by decide

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文
第四十二条　违反本条例第十九条第二款规定，毁坏或者擅自移动生态公益林界标（牌）的，由县级人民政府林业主管部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff80808177e75f880178fd1d52474cf0 := inBand 500000 2000000
theorem rule_ff80808177e75f880178fd1d52474cf0 (fen : Nat) :
    fine_ff80808177e75f880178fd1d52474cf0 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff80808177e75f880178fd1d52474cf0 499999, fine_ff80808177e75f880178fd1d52474cf0 500000, fine_ff80808177e75f880178fd1d52474cf0 2000000, fine_ff80808177e75f880178fd1d52474cf0 2000001) =
    (false, true, true, false) := by decide

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文
第六十六条　违反本条例规定，企业事业单位和其他生产经营者未定期组织环境应急演练的，由省、设区的市人民政府生态环境主管部门或其派出机构责令限期改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819ff54ab801a046b7e9566ac5 := inBand 1000000 3000000
theorem rule_ff8081819ff54ab801a046b7e9566ac5 (fen : Nat) :
    fine_ff8081819ff54ab801a046b7e9566ac5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54ab801a046b7e9566ac5 999999, fine_ff8081819ff54ab801a046b7e9566ac5 1000000, fine_ff8081819ff54ab801a046b7e9566ac5 3000000, fine_ff8081819ff54ab801a046b7e9566ac5 3000001) =
    (false, true, true, false) := by decide

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文
第三十五条　违反本条例第十九条规定，拒不执行电信设施共建共享规定的，由电信主管部门责令改正，并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_4028abcc6127779301612801315442a3 := inBand 2000000 10000000
theorem rule_4028abcc6127779301612801315442a3 (fen : Nat) :
    fine_4028abcc6127779301612801315442a3 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612801315442a3 1999999, fine_4028abcc6127779301612801315442a3 2000000, fine_4028abcc6127779301612801315442a3 10000000, fine_4028abcc6127779301612801315442a3 10000001) =
    (false, true, true, false) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文
第四十条　用户应当安全用电，按时交纳电费，遵守供用电秩序，提供与用电业务有关的信息。
用户转让供用电合同中约定的权利义务的，应当办理供用电合同变更手续。
被吊销营业执照或者注销登记的用户，应当自被吊销或者注销之日起十日内申请办理电费结算和拆表销户手续。
期限余量 · 「自被吊销或者注销之日起十日内」
-/
def left_4028abcc61277793016127ff877c40c2 := remaining .day 10
theorem rule_4028abcc61277793016127ff877c40c2 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ff877c40c2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc61277793016127ff877c40c2 .day 9, left_4028abcc61277793016127ff877c40c2 .day 10, left_4028abcc61277793016127ff877c40c2 .day 11, left_4028abcc61277793016127ff877c40c2 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文
第二十六条　电梯需要停止使用时，电梯使用管理单位应当设置警示标志并采取有效措施防止电梯启用。
电梯拟停用时间超过一年的，电梯使用管理单位应当自停用之日起三十日内告知负责使用登记的特种设备安全监督管理部门。重新启用前，电梯使用管理单位应当通知电梯维护保养单位进行全面检查和维护保养，并书面通知负责使用登记的特种设备安全监督管理部门；启用时已超过定期检验有效期的，还应当按照定期检验的有关要求进行检验。
期限余量 · 「自停用之日起三十日内」
-/
def left_2c90e5ba6a291d8f016c73c9654b3bf0 := remaining .day 30
theorem rule_2c90e5ba6a291d8f016c73c9654b3bf0 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016c73c9654b3bf0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5ba6a291d8f016c73c9654b3bf0 .day 29, left_2c90e5ba6a291d8f016c73c9654b3bf0 .day 30, left_2c90e5ba6a291d8f016c73c9654b3bf0 .day 31, left_2c90e5ba6a291d8f016c73c9654b3bf0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文
第五十一条　专业市场举办者违反本条例第三十二条第一款规定的，由市场监督管理（知识产权）部门责令改正，予以警告；拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818198a7ecd40198df5425e21adf := inBand 1000000 3000000
theorem rule_ff80818198a7ecd40198df5425e21adf (fen : Nat) :
    fine_ff80818198a7ecd40198df5425e21adf fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818198a7ecd40198df5425e21adf 999999, fine_ff80818198a7ecd40198df5425e21adf 1000000, fine_ff80818198a7ecd40198df5425e21adf 3000000, fine_ff80818198a7ecd40198df5425e21adf 3000001) =
    (false, true, true, false) := by decide

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文
第二十条　地质矿产主管部门对符合本条例第十九条规定的申请人申请取得采矿权的，应自受理之日起十日内作出批准或不予批准的决定，并书面通知申请人。
申请人自收到地质矿产主管部门决定批准通知书之日起三十日内，到地质矿产主管部门办理手续，领取采矿许可证。
期限余量 · 「自受理之日起十日内」
-/
def left_ff8081819ff54a6401a0460e1fb01f7b := remaining .day 10
theorem rule_ff8081819ff54a6401a0460e1fb01f7b (used : Nat) :
    (∃ r : Int, left_ff8081819ff54a6401a0460e1fb01f7b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff54a6401a0460e1fb01f7b .day 9, left_ff8081819ff54a6401a0460e1fb01f7b .day 10, left_ff8081819ff54a6401a0460e1fb01f7b .day 11, left_ff8081819ff54a6401a0460e1fb01f7b .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文
第四十三条　影响信用主体信用状况的具有法律效力的文书被依法撤销、变更或者确认无效的，原公共信用信息提供单位应当在五个工作日内告知公共信用信息工作机构，公共信用信息工作机构应当在两个工作日内更新该信用信息。
期限余量 · 「两个工作日内」
-/
def left_ff8081819ff54ab801a04272295553e9 := remaining .workday 2
theorem rule_ff8081819ff54ab801a04272295553e9 (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a04272295553e9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_ff8081819ff54ab801a04272295553e9 .workday 1, left_ff8081819ff54ab801a04272295553e9 .workday 2, left_ff8081819ff54ab801a04272295553e9 .workday 3, left_ff8081819ff54ab801a04272295553e9 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文
第三十四条　公安机关对查获的吸毒成瘾人员，除适用强制隔离戒毒外的，应当责令其接受社区戒毒。
社区戒毒人员应当自收到责令社区戒毒决定书之日起十五日内到社区戒毒执行地乡(镇)人民政府、城市街道办事处报到，无正当理由逾期不报到的，视为拒绝接受社区戒毒。
期限余量 · 「自收到责令社区戒毒决定书之日起十五日内」
-/
def left_4028abcc61277793016127f386743382 := remaining .day 15
theorem rule_4028abcc61277793016127f386743382 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f386743382 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127f386743382 .day 14, left_4028abcc61277793016127f386743382 .day 15, left_4028abcc61277793016127f386743382 .day 16, left_4028abcc61277793016127f386743382 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文
第四十八条　违反本条例第二十六条规定，受委托代销种子未提供委托合同复印件的，由县级以上地方人民政府农业农村、林业主管部门责令限期改正，并处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff80808175265dd401768ebdf05a1094 := inBand 200000 1000000
theorem rule_ff80808175265dd401768ebdf05a1094 (fen : Nat) :
    fine_ff80808175265dd401768ebdf05a1094 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff80808175265dd401768ebdf05a1094 199999, fine_ff80808175265dd401768ebdf05a1094 200000, fine_ff80808175265dd401768ebdf05a1094 1000000, fine_ff80808175265dd401768ebdf05a1094 1000001) =
    (false, true, true, false) := by decide

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文
第三十一条　县级以上地方人民政府应当鼓励和支持粮食仓储、加工、物流产业园和批发市场等粮食流通基础设施建设，引导社会力量投资建设粮食流通基础设施。
任何单位和个人不得侵占、损毁、擅自拆除或者迁移政府投资建设的粮食流通基础设施，不得擅自改变其用途。因重大项目建设或者涉及粮食流通格局优化调整，确需拆除、迁移或者改变其用途的，应当征得相关粮油仓储单位同意，并事先经设施所在地人民政府粮食和储备主管部门逐级报告至省人民政府粮食和储备主管部门。
粮油仓储单位应当自拆除、迁移或者改变用途行为发生之日起三十个工作日内向所在地人民政府粮食和储备主管部门备案。
被拆除、迁移的政府投资建设的粮食流通基础设施，由所在地人民政府粮食和储备主管部门按照功能不降、先建后拆的原则统筹协调重建，确保辖区内粮食流通基础设施总量、布局及结构满足粮食安全需要。
期限余量 · 「自拆除、迁移或者改变用途行为发生之日起三十个工作日内」
-/
def left_ff808181927f09310192b3a5f9c30ebb := remaining .workday 30
theorem rule_ff808181927f09310192b3a5f9c30ebb (used : Nat) :
    (∃ r : Int, left_ff808181927f09310192b3a5f9c30ebb .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (left_ff808181927f09310192b3a5f9c30ebb .workday 29, left_ff808181927f09310192b3a5f9c30ebb .workday 30, left_ff808181927f09310192b3a5f9c30ebb .workday 31, left_ff808181927f09310192b3a5f9c30ebb .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文
第十九条　捐赠人有权查询、复制其捐赠财产管理使用的有关资料，接受捐赠的红十字会应当自收到捐赠人要求之日起十个工作日内如实提供。
接受捐赠的红十字会违反募捐方案、捐赠人意愿或者捐赠协议约定的用途，滥用捐赠财产的，捐赠人有权要求其改正；拒不改正的，捐赠人可以向同级人民政府民政部门投诉、举报或者向人民法院提起诉讼。
期限余量 · 「自收到捐赠人要求之日起十个工作日内」
-/
def left_ff808081736bb19d017443d41e0804b8 := remaining .workday 10
theorem rule_ff808081736bb19d017443d41e0804b8 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d017443d41e0804b8 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808081736bb19d017443d41e0804b8 .workday 9, left_ff808081736bb19d017443d41e0804b8 .workday 10, left_ff808081736bb19d017443d41e0804b8 .workday 11, left_ff808081736bb19d017443d41e0804b8 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文
第十一条　红色文化遗存管理部门等有关单位调查后拟申请认定为红色文化遗存的，县级人民政府应当在红色文化遗存所在地进行公示，公示期不得少于二十日。
公示期间，单位和个人有异议的，红色文化遗存管理部门等有关单位应当组织专家对异议情况进行核查，认为异议不成立的，自收到异议之日起二十日内以书面形式告知异议人，并说明理由；认为异议成立的，不予申请。
公示期满，县级人民政府应当按照本条例第十条规定向相应的红色文化遗存管理部门申请认定。
期限余量 · 「自收到异议之日起二十日内」
-/
def left_ff808181844232f7018529f0d12d6c6c := remaining .day 20
theorem rule_ff808181844232f7018529f0d12d6c6c (used : Nat) :
    (∃ r : Int, left_ff808181844232f7018529f0d12d6c6c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181844232f7018529f0d12d6c6c .day 19, left_ff808181844232f7018529f0d12d6c6c .day 20, left_ff808181844232f7018529f0d12d6c6c .day 21, left_ff808181844232f7018529f0d12d6c6c .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文
第二十六条　县级以上地方人民政府统计机构应当加强统计执法监督检查工作，健全统计弄虚作假举报制度，配备专职统计执法人员，依法查处统计违法行为。
实名举报并留下联系方式的，县级以上地方人民政府统计机构应当在案件调查结束后十五日内予以答复。
期限余量 · 「十五日内」
-/
def left_ff8081818a1cb546018a2158b4230ab1 := remaining .day 15
theorem rule_ff8081818a1cb546018a2158b4230ab1 (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb546018a2158b4230ab1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081818a1cb546018a2158b4230ab1 .day 14, left_ff8081818a1cb546018a2158b4230ab1 .day 15, left_ff8081818a1cb546018a2158b4230ab1 .day 16, left_ff8081818a1cb546018a2158b4230ab1 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文
第四十二条　监理单位违反本条例第十五条规定，未对施工单位是否按照施工图设计文件和绿色建筑等级要求进行施工实施监理的，由县级以上地方人民政府住房和城乡建设主管部门责令限期改正；逾期不改正的，处十万元以上三十万元以下罚款。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def fine_ff8081817b5e8b6b017b61206b1801f0 := inBand 10000000 30000000
theorem rule_ff8081817b5e8b6b017b61206b1801f0 (fen : Nat) :
    fine_ff8081817b5e8b6b017b61206b1801f0 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (fine_ff8081817b5e8b6b017b61206b1801f0 9999999, fine_ff8081817b5e8b6b017b61206b1801f0 10000000, fine_ff8081817b5e8b6b017b61206b1801f0 30000000, fine_ff8081817b5e8b6b017b61206b1801f0 30000001) =
    (false, true, true, false) := by decide

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文
第二十二条　对通航水域内在建和已建的工程建设项目，修建单位应当及时清除对航道通航条件有影响的临时设施或者残留物，并将清除后的相关资料向航道主管部门报备。
航道主管部门应当自收到报备相关资料之日起十五日内，对临时设施或者残留物清除情况进行核实。
期限余量 · 「自收到报备相关资料之日起十五日内」
-/
def left_4028abcc61277793016127fd82033e83 := remaining .day 15
theorem rule_4028abcc61277793016127fd82033e83 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fd82033e83 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127fd82033e83 .day 14, left_4028abcc61277793016127fd82033e83 .day 15, left_4028abcc61277793016127fd82033e83 .day 16, left_4028abcc61277793016127fd82033e83 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文
第四十六条　重点用能单位违反本条例第三十一条、第三十二条第一款第（一）项规定，不按规定编制节能规划、节能计划，开展能源审计的，由县级以上地方人民政府节能主管部门责令限期改正；逾期不改的，处一万元以上五万元以下的罚款。
重点用能单位违反第三十二条第一款第（二）项规定，不按规定开展能源计量数据在线采集、实时监测的，由县级以上地方人民政府质量技术监督主管部门责令限期改正；逾期不改的，处一万元以下罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebf633aae4ea1 := inBand 1000000 5000000
theorem rule_ff8080816eb1afb8016ebf633aae4ea1 (fen : Nat) :
    fine_ff8080816eb1afb8016ebf633aae4ea1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf633aae4ea1 999999, fine_ff8080816eb1afb8016ebf633aae4ea1 1000000, fine_ff8080816eb1afb8016ebf633aae4ea1 5000000, fine_ff8080816eb1afb8016ebf633aae4ea1 5000001) =
    (false, true, true, false) := by decide

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文
第三十一条　行政执法机关应当在法律、法规、规章规定的期限内作出行政执法决定。
法律、法规、规章未明确规定期限的，行政执法机关应当自程序启动之日起三十日内作出行政执法决定；重大、复杂的案件，经本机关主要负责人批准，可以延长三十日，并告知当事人。特别重大、复杂的案件，经延长期限后仍不能作出行政执法决定，确需继续延长期限的，应当报本级人民政府批准，并将延长事由告知当事人。
期限余量 · 「自程序启动之日起三十日内」
-/
def left_2c90e5b96c128b4c016c73cd96ca07b9 := remaining .day 30
theorem rule_2c90e5b96c128b4c016c73cd96ca07b9 (used : Nat) :
    (∃ r : Int, left_2c90e5b96c128b4c016c73cd96ca07b9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96c128b4c016c73cd96ca07b9 .day 29, left_2c90e5b96c128b4c016c73cd96ca07b9 .day 30, left_2c90e5b96c128b4c016c73cd96ca07b9 .day 31, left_2c90e5b96c128b4c016c73cd96ca07b9 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文
第十二条　接受移送机关在案件送达之日起十五日内对案件材料进行审查，并作出是否接受移送的决定。决定不予接受移送的，应书面通知移送机关并说明理由，连同案件材料一并退回移送机关。
期限余量 · 「十五日内」
-/
def left_2c90e5bb6a291f86016a9f94aeab0a97 := remaining .day 15
theorem rule_2c90e5bb6a291f86016a9f94aeab0a97 (used : Nat) :
    (∃ r : Int, left_2c90e5bb6a291f86016a9f94aeab0a97 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_2c90e5bb6a291f86016a9f94aeab0a97 .day 14, left_2c90e5bb6a291f86016a9f94aeab0a97 .day 15, left_2c90e5bb6a291f86016a9f94aeab0a97 .day 16, left_2c90e5bb6a291f86016a9f94aeab0a97 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文
第二十五条　财政部门应当在监督检查结束后，将监督检查报告送被监督检查单位征求意见。被监督检查单位应当自收到报告之日起七日内将书面意见送交财政部门。
期限余量 · 「自收到报告之日起七日内」
-/
def left_4028abcc61277793016127e13e492026 := remaining .day 7
theorem rule_4028abcc61277793016127e13e492026 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e13e492026 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016127e13e492026 .day 6, left_4028abcc61277793016127e13e492026 .day 7, left_4028abcc61277793016127e13e492026 .day 8, left_4028abcc61277793016127e13e492026 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文
第二十九条　建设工程设计、施工单位承揽违法建筑的项目设计或者施工的，由违法建设处置部门没收违法所得，并处二万元以上六万元以下罚款。
罚款区间 · 「二万元以上六万元以下罚款」
-/
def fine_4028abcc612777930161281dec785f38 := inBand 2000000 6000000
theorem rule_4028abcc612777930161281dec785f38 (fen : Nat) :
    fine_4028abcc612777930161281dec785f38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 4000000 :=
  offset_iff 2000000 6000000 fen (by decide)
example : (fine_4028abcc612777930161281dec785f38 1999999, fine_4028abcc612777930161281dec785f38 2000000, fine_4028abcc612777930161281dec785f38 6000000, fine_4028abcc612777930161281dec785f38 6000001) =
    (false, true, true, false) := by decide

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文
第三十五条　从事道路旅客运输站（场）经营业务的，应当依法取得经营许可。从事道路货物运输站（场）经营、机动车维修经营、机动车驾驶员培训、汽车租赁经营业务的，应当依法进行备案。
从事货物运输代理、货物运输配载、货物仓储理货等业务的，应当自取得工商营业执照之日起二十日内向所在地县级道路运输管理机构备案。
期限余量 · 「自取得工商营业执照之日起二十日内」
-/
def left_ff808181927f1276019666479cfe74e9 := remaining .day 20
theorem rule_ff808181927f1276019666479cfe74e9 (used : Nat) :
    (∃ r : Int, left_ff808181927f1276019666479cfe74e9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181927f1276019666479cfe74e9 .day 19, left_ff808181927f1276019666479cfe74e9 .day 20, left_ff808181927f1276019666479cfe74e9 .day 21, left_ff808181927f1276019666479cfe74e9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文
第三十二条　违反本条例第二十五条规定，省红十字会工作人员未按申请人的排序确定移植器官接受人的，由省红十字会对部门负责人和直接责任人员依法给予行政处分，并由省卫生行政部门对直接责任人员处以一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_4028abcc6127779301612877643a3558 := inBand 1000000 3000000
theorem rule_4028abcc6127779301612877643a3558 (fen : Nat) :
    fine_4028abcc6127779301612877643a3558 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc6127779301612877643a3558 999999, fine_4028abcc6127779301612877643a3558 1000000, fine_4028abcc6127779301612877643a3558 3000000, fine_4028abcc6127779301612877643a3558 3000001) =
    (false, true, true, false) := by decide

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文
第十五条　有下列行为之一的，由县级以上人民政府渔业行政主管部门或者其所属的渔政监督管理机构责令改正，补办手续，处以三千元以上三万元以下罚款：
（一）无收购、运输许可证收购、运输鳗鲡、鳖的苗种或者亲体的；
（二）超出收购、运输许可证核定的数量收购、运输鳗鲡、鳖的苗种或者亲体的；
（三）未经批准从事经营性培育苗种活动的。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_4028abcc6127779301612871977f2fa9 := inBand 300000 3000000
theorem rule_4028abcc6127779301612871977f2fa9 (fen : Nat) :
    fine_4028abcc6127779301612871977f2fa9 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_4028abcc6127779301612871977f2fa9 299999, fine_4028abcc6127779301612871977f2fa9 300000, fine_4028abcc6127779301612871977f2fa9 3000000, fine_4028abcc6127779301612871977f2fa9 3000001) =
    (false, true, true, false) := by decide

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文
第十五条　违反本规定第九条第二款规定，进入重点增殖保护区采捕海蚌的，由长乐市人民政府海洋与渔业行政主管部门责令停止采捕，没收采捕的海蚌和违法所得，并处以三万元以上五万元以下的罚款；情节严重的，没收采捕工具、吊销采捕许可证，并处以五万元以上十万元以下的罚款；情节特别严重的，可以没收采捕船只；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三万元以上五万元以下的罚款」
-/
def fine_4028abcc6127779301612811fd6f5284 := inBand 3000000 5000000
theorem rule_4028abcc6127779301612811fd6f5284 (fen : Nat) :
    fine_4028abcc6127779301612811fd6f5284 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612811fd6f5284 2999999, fine_4028abcc6127779301612811fd6f5284 3000000, fine_4028abcc6127779301612811fd6f5284 5000000, fine_4028abcc6127779301612811fd6f5284 5000001) =
    (false, true, true, false) := by decide

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文
第五十七条　违反本条例第三十二条第二款、第三款规定的，由县级以上地方人民政府交通运输主管部门或者海事管理机构责令改正，没收违法所得，并处十万元以上二十万元以下罚款；拒不改正的，责令停产停业整顿。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def fine_ff8081819150444501916a66e8e439bc := inBand 10000000 20000000
theorem rule_ff8081819150444501916a66e8e439bc (fen : Nat) :
    fine_ff8081819150444501916a66e8e439bc fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (fine_ff8081819150444501916a66e8e439bc 9999999, fine_ff8081819150444501916a66e8e439bc 10000000, fine_ff8081819150444501916a66e8e439bc 20000000, fine_ff8081819150444501916a66e8e439bc 20000001) =
    (false, true, true, false) := by decide

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文
第四十三条　违反本条例第二十二条规定的，由县级以上地方人民政府水行政主管部门责令停止违法行为、恢复原状或者采取其他补救措施，没收违法所得，并可处五千元以上五万元以下的罚款。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_ff8080816f135f46016f1bedf4690cd9 := inBand 500000 5000000
theorem rule_ff8080816f135f46016f1bedf4690cd9 (fen : Nat) :
    fine_ff8080816f135f46016f1bedf4690cd9 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8080816f135f46016f1bedf4690cd9 499999, fine_ff8080816f135f46016f1bedf4690cd9 500000, fine_ff8080816f135f46016f1bedf4690cd9 5000000, fine_ff8080816f135f46016f1bedf4690cd9 5000001) =
    (false, true, true, false) := by decide

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文
第十五条　县级以上地方人民政府文化主管部门应当将经评审委员会审议通过，拟列入本级代表性项目名录的项目向社会公示并征求公众意见。公示时间不得少于二十日。
公示期间，公民、法人和其他组织有异议的，可以向文化主管部门书面提出。文化主管部门应当组织未参与评审的专家对异议情况进行核查，认为异议不成立的，自收到异议之日起二十日内以书面形式告知异议人，并说明理由；认为异议成立的，应当按照规定的程序，重新组织专家进行评审。
期限余量 · 「自收到异议之日起二十日内」
-/
def left_2c90e5ba6a291d8f016a43174cee011b := remaining .day 20
theorem rule_2c90e5ba6a291d8f016a43174cee011b (used : Nat) :
    (∃ r : Int, left_2c90e5ba6a291d8f016a43174cee011b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5ba6a291d8f016a43174cee011b .day 19, left_2c90e5ba6a291d8f016a43174cee011b .day 20, left_2c90e5ba6a291d8f016a43174cee011b .day 21, left_2c90e5ba6a291d8f016a43174cee011b .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文
第三十八条　各级决算经批准后，本级人民政府财政部门应当在二十日内向本级各部门批复决算。同时将批复的部门决算抄送县级以上人大财经委、常委会有关工作机构。
县级以上地方人民政府应当将下一级人民政府报送备案的决算汇总后，报本级人大常委会备案。
期限余量 · 「二十日内」
-/
def left_ff8081818b2884d0018b42299b045e97 := remaining .day 20
theorem rule_ff8081818b2884d0018b42299b045e97 (used : Nat) :
    (∃ r : Int, left_ff8081818b2884d0018b42299b045e97 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081818b2884d0018b42299b045e97 .day 19, left_ff8081818b2884d0018b42299b045e97 .day 20, left_ff8081818b2884d0018b42299b045e97 .day 21, left_ff8081818b2884d0018b42299b045e97 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文
第二十五条　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
市场主体违反本条例第十二条第二款规定，未在显著位置设置不向未成年人提供文身服务标志的，由市场监督管理部门责令改正，给予警告，可以并处三千元以上五千元以下罚款；拒不改正的，责令停业整顿，可以并处五千元以上一万元以下罚款。
医疗卫生机构（含医疗美容机构）违反本条例第十二条第二款规定，未在显著位置设置不向未成年人提供文身服务标志的，由卫生健康部门按照第二款规定予以处罚。
商务、民政部门对相关主体违反本条例第十二条第二款规定，未在显著位置设置不向未成年人提供文身服务标志的，依照国家有关规定予以处置。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def fine_ff8081819ff54ab801a0427f6044548f := inBand 300000 500000
theorem rule_ff8081819ff54ab801a0427f6044548f (fen : Nat) :
    fine_ff8081819ff54ab801a0427f6044548f fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a0427f6044548f 299999, fine_ff8081819ff54ab801a0427f6044548f 300000, fine_ff8081819ff54ab801a0427f6044548f 500000, fine_ff8081819ff54ab801a0427f6044548f 500001) =
    (false, true, true, false) := by decide

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文
第五十一条　违反本条例规定，在风景名胜区内进行商品房开发的，由风景名胜区管理机构责令停止违法行为、恢复原状或者限期拆除，并处五十万元以上一百万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def fine_4028abcc6127779301612800531641a1 := inBand 50000000 100000000
theorem rule_4028abcc6127779301612800531641a1 (fen : Nat) :
    fine_4028abcc6127779301612800531641a1 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_4028abcc6127779301612800531641a1 49999999, fine_4028abcc6127779301612800531641a1 50000000, fine_4028abcc6127779301612800531641a1 100000000, fine_4028abcc6127779301612800531641a1 100000001) =
    (false, true, true, false) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第一百零二条　餐具、饮具集中消毒服务单位违反本条例第三十一条规定的，由卫生行政部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff80818179faa403017a2dd315de2e90 := inBand 500000 5000000
theorem rule_ff80818179faa403017a2dd315de2e90 (fen : Nat) :
    fine_ff80818179faa403017a2dd315de2e90 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80818179faa403017a2dd315de2e90 499999, fine_ff80818179faa403017a2dd315de2e90 500000, fine_ff80818179faa403017a2dd315de2e90 5000000, fine_ff80818179faa403017a2dd315de2e90 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
