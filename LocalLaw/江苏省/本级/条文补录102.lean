import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文
第五十六条　社会保险经办机构以及医疗机构、药品经营单位、工伤康复机构、工伤伤残辅助器具配置机构等社会保险服务机构及就业服务机构，以欺诈、伪造证明材料或者其他手段骗取社会保险基金支出的，由社会保险行政部门责令退回骗取的社会保险金，处骗取金额二倍以上五倍以下罚款；属于社会保险服务机构的，解除服务协议；直接负责的主管人员和其他直接责任人员有执业资格的，依法吊销其执业资格。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_c4ffbea6240c_56 := scaledBand 2 5
theorem rule_c4ffbea6240c_56 (base paid : Nat) :
    check_c4ffbea6240c_56 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_c4ffbea6240c_56 101 201, check_c4ffbea6240c_56 101 202, check_c4ffbea6240c_56 101 505, check_c4ffbea6240c_56 101 506, check_c4ffbea6240c_56 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文
第五十七条　以欺诈、伪造证明材料或者其他手段骗取社会保险待遇的，由社会保险行政部门责令退回骗取的社会保险金，处骗取金额二倍以上五倍以下罚款；相关违法信息纳入公共信用信息系统。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_c4ffbea6240c_57 := scaledBand 2 5
theorem rule_c4ffbea6240c_57 (base paid : Nat) :
    check_c4ffbea6240c_57 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_c4ffbea6240c_57 101 201, check_c4ffbea6240c_57 101 202, check_c4ffbea6240c_57 101 505, check_c4ffbea6240c_57 101 506, check_c4ffbea6240c_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文
第十五条　任何单位和个人无权减免社会保险费。
缴费单位确因特殊困难暂时无能力缴纳社会保险费的，应当提供资产担保或者其他有效缴费担保，经县级以上税务机关征求同级社会保险行政部门和财政部门意见后予以批准，可以缓缴除基本医疗保险费之外的社会保险费，缓缴期不得超过六个月。缓缴期满后，缴费单位应当足额补缴缓缴的社会保险费及其银行活期存款利息。缓缴期内不加收滞纳金。
数量上限 · 「不得超过六个月」
-/
def check_5503d16dbad6_15 := ceilingMet 6
theorem rule_5503d16dbad6_15 (actual : Nat) : check_5503d16dbad6_15 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_5503d16dbad6_15 5, check_5503d16dbad6_15 6, check_5503d16dbad6_15 7) = (true, true, false) := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文
第十六条　报社、电台、电视台等媒体单位以及从事网络、公共显示屏等信息服务的单位应当根据禁毒工作需要，免费刊登、播放禁毒广告和禁毒节目等，每年开展公益性禁毒宣传不少于三次。
数量下限 · 「不少于三次」
-/
def check_e3534dd3b7ce_16 := floorMet 3
theorem rule_e3534dd3b7ce_16 (actual : Nat) : check_e3534dd3b7ce_16 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_e3534dd3b7ce_16 2, check_e3534dd3b7ce_16 3, check_e3534dd3b7ce_16 4) = (false, true, true) := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文
第二十三条　邮政、物流、快递企业应当建立并执行收寄验视制度，对寄件人交寄的除信件以外的物品，应当当场验视内件，并按照快递服务标准等规定要求寄件人完整准确地填写寄件人和收件人姓名、地址、联系方式以及收寄物品的名称、数量等邮件详情单或者物流、快递运单上的信息。寄件人拒绝验视的，不予收寄。邮政、物流、快递企业应当如实记录或者保存上述信息，信息保存期限不得少于一年。
邮政、物流、快递企业发现非法邮寄、运输、夹带疑似毒品或者易制毒化学品的，应当立即向公安机关或者海关报告，并配合公安机关或者海关进行调查。
数量下限 · 「不得少于一年」
-/
def check_e3534dd3b7ce_23 := floorMet 1
theorem rule_e3534dd3b7ce_23 (actual : Nat) : check_e3534dd3b7ce_23 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_e3534dd3b7ce_23 0, check_e3534dd3b7ce_23 1, check_e3534dd3b7ce_23 2) = (false, true, true) := by decide

/- 《江苏省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8
原文
第三十九条　强制隔离戒毒场所应当对解除强制隔离戒毒的人员作出诊断评估，向强制隔离戒毒的决定机关提出社区康复建议。强制隔离戒毒的决定机关可以责令其接受不超过三年的社区康复。
数量上限 · 「不超过三年」
-/
def check_e3534dd3b7ce_39 := ceilingMet 3
theorem rule_e3534dd3b7ce_39 (actual : Nat) : check_e3534dd3b7ce_39 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_e3534dd3b7ce_39 2, check_e3534dd3b7ce_39 3, check_e3534dd3b7ce_39 4) = (true, true, false) := by decide

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文
第二十一条　利用财政性资金设立的科学技术研究开发机构和高等学校，职务科技成果转化获得的收益用于奖励研发团队的比例不低于百分之七十。
科技成果完成单位对完成、转化该项科技成果做出重要贡献人员给予的现金奖励，计入所在单位绩效工资总量，不受核定的绩效工资总量限制，不计入人力资源社会保障、财政部门核定单位绩效工资总量的基数，不计入社会保险缴费基数，并按照规定享受税收优惠政策。
比例下限 · 「不低于百分之七十」
-/
def check_1ee820d50066_21 := fractionMin 70 100
theorem rule_1ee820d50066_21 (total part : Nat) :
    check_1ee820d50066_21 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_1ee820d50066_21 100 69, check_1ee820d50066_21 100 70, check_1ee820d50066_21 100 71, check_1ee820d50066_21 0 0, check_1ee820d50066_21 100 101) =
    (false, true, true, false, false) := by decide

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文
第十一条　宣传部门根据红色资源调查和征集情况，按照红色资源调查认定办法，提出拟列入红色资源名录的建议名单。
对拟列入红色资源名录的建议名单，宣传部门应当组织相关专家评审，听取专家意见，并向社会公示，征求公众意见。公示时间不少于二十日。
宣传部门根据专家意见和公示结果，提出红色资源建议名录，由本级人民政府核定后向社会公布。
数量下限 · 「不少于二十日」
-/
def check_0b778cd6cc46_11 := floorMet 20
theorem rule_0b778cd6cc46_11 (actual : Nat) : check_0b778cd6cc46_11 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_0b778cd6cc46_11 19, check_0b778cd6cc46_11 20, check_0b778cd6cc46_11 21) = (false, true, true) := by decide

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文
第二十八条　老年人免费进入政府举办的公园、公共文化设施；七十周岁以上的老年人免费进入政府举办的旅游景点，免费乘坐城市公共交通工具，不满七十周岁的老年人享受半价优惠。
设区的市、县（市、区）人民政府可以根据本地区经济社会发展水平，扩大老年人享受优待的范围。
外地老年人与当地老年人同等享受本条规定的优待。
设区的市、县（市、区）人民政府应当采取措施，保障老年人享受本条规定的优待。
未满周岁 · 「不满七十周岁」
-/
def check_a0eebf2a4b94_28 := younger 70
theorem rule_a0eebf2a4b94_28 (actual : Nat) : check_a0eebf2a4b94_28 actual = true ↔ 0 < 70 - actual :=
  younger_gap 70 actual
example : (check_a0eebf2a4b94_28 69, check_a0eebf2a4b94_28 70, check_a0eebf2a4b94_28 71) = (true, false, false) := by decide

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文
第十四条　建立教师企业实践制度，依托开展校企合作的企业，建设学校教师学习培训基地。企业应当为参加企业实践的教师提供支持和便利。
专业课教师（含实习指导教师）每五年应当累计不少于六个月到企业或者生产服务一线实践，且每次不少于一个月。
公共基础课教师应当定期到企业进行考察、调研和学习。
数量下限 · 「不少于一个月」
-/
def check_0b90049f13c7_14 := floorMet 1
theorem rule_0b90049f13c7_14 (actual : Nat) : check_0b90049f13c7_14 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_0b90049f13c7_14 0, check_0b90049f13c7_14 1, check_0b90049f13c7_14 2) = (false, true, true) := by decide

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文
第十七条　学校实践性教学课时原则上占总课时一半以上。安排实习学生顶岗实习，时间一般为六个月，且工作时间每日不得超过八小时、每周不得超过四十小时。
企业按照国家和省有关规定向顶岗实习的学生支付报酬。
数量上限 · 「不得超过八小时」
-/
def check_0b90049f13c7_17 := ceilingMet 8
theorem rule_0b90049f13c7_17 (actual : Nat) : check_0b90049f13c7_17 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_0b90049f13c7_17 7, check_0b90049f13c7_17 8, check_0b90049f13c7_17 9) = (true, true, false) := by decide

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文
第二十六条　鼓励企业通过校企合作开展职工在岗教育培训。
企业应当建立并落实职工培训制度，制定人力资源发展规划，并按照规定足额提取职工教育培训经费，其中用于一线职工教育培训和预备员工教育的比例不低于百分之六十。
企业发生的职工教育经费支出不超过工资薪金总额百分之八的部分、因接收学生实习所实际发生的与取得收入有关的合理支出，在计算应纳税所得额时依法予以扣除；超过部分，在以后纳税年度结转扣除。
比例下限 · 「不低于百分之六十」
-/
def check_0b90049f13c7_26 := fractionMin 60 100
theorem rule_0b90049f13c7_26 (total part : Nat) :
    check_0b90049f13c7_26 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_0b90049f13c7_26 100 59, check_0b90049f13c7_26 100 60, check_0b90049f13c7_26 100 61, check_0b90049f13c7_26 0 0, check_0b90049f13c7_26 100 101) =
    (false, true, true, false, false) := by decide

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文
第二十五条　行业协会制定或者修改会费标准，应当召开有三分之二以上会员或者会员代表出席的会员大会或者会员代表大会，采取无记名投票方式进行表决，并经二分之一以上会员或者会员代表表决通过。
比例下限 · 「三分之二以上」
-/
def check_13a0435d95ff_25 := fractionMin 2 3
theorem rule_13a0435d95ff_25 (total part : Nat) :
    check_13a0435d95ff_25 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_13a0435d95ff_25 3 1, check_13a0435d95ff_25 3 2, check_13a0435d95ff_25 3 3, check_13a0435d95ff_25 0 0, check_13a0435d95ff_25 3 4) =
    (false, true, true, false, false) := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第九十二条　行政机关变更行政给付对象和范围、方式和标准、程序和期限或者暂停、废止有关给付事项的，应当提前三十日告知相关当事人。
提前量 · 「提前三十日」
-/
def check_9058c6e11002_92 := leadDifference 30
theorem rule_9058c6e11002_92 (actual : Nat) : check_9058c6e11002_92 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_9058c6e11002_92 29, check_9058c6e11002_92 30, check_9058c6e11002_92 31) = (-1, 0, 1) := by decide

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文
第二十二条　财政部门实施行政检查，检查人员不得少于两人，并应当出示行政执法证件、送达检查通知书；可以根据工作需要，聘请有关专业机构或者专业人员协助检查。检查人员少于两人或者未出示执法证件、未送达检查通知书的，检查对象有权拒绝接受检查。
数量下限 · 「不得少于两人」
-/
def check_4f7a9ca15ba2_22 := floorMet 2
theorem rule_4f7a9ca15ba2_22 (actual : Nat) : check_4f7a9ca15ba2_22 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4f7a9ca15ba2_22 1, check_4f7a9ca15ba2_22 2, check_4f7a9ca15ba2_22 3) = (false, true, true) := by decide

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文
第二十六条　计量行政部门的行政执法人员应当按照法定程序，严肃、公正、文明、廉洁执法；在进行计量监督检查时，应当不少于两人参加，并出示行政执法证件，使用统一的执法文书；对不出示行政执法证件的，被检查者有权拒绝检查。
数量下限 · 「不少于两人」
-/
def check_cd12087beec2_26 := floorMet 2
theorem rule_cd12087beec2_26 (actual : Nat) : check_cd12087beec2_26 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_cd12087beec2_26 1, check_cd12087beec2_26 2, check_cd12087beec2_26 3) = (false, true, true) := by decide

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文
第二十八条　违反本条例第七条、第八条第一款、第九条、第十条、第十二条、第十四条、第十六条规定的，责令限期改正，可以处以一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_cd12087beec2_28 := ceilingMet 100000
theorem rule_cd12087beec2_28 (actual : Nat) : check_cd12087beec2_28 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_cd12087beec2_28 99999, check_cd12087beec2_28 100000, check_cd12087beec2_28 100001) = (true, true, false) := by decide

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文
第二十九条　违反本条例第八条第二款、第三款规定的，没收计量器具、非法检定印证和违法所得，并处以二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_cd12087beec2_29 := ceilingMet 200000
theorem rule_cd12087beec2_29 (actual : Nat) : check_cd12087beec2_29 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_cd12087beec2_29 199999, check_cd12087beec2_29 200000, check_cd12087beec2_29 200001) = (true, true, false) := by decide

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文
第三十一条　违反本条例第十八条规定的，责令限期改正，没收违法所得，并处以违法所得一倍以上五倍以下罚款；没有违法所得或者隐匿违法事实致使违法所得难以计算的，处以一万元以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_cd12087beec2_31 := scaledBand 1 5
theorem rule_cd12087beec2_31 (base paid : Nat) :
    check_cd12087beec2_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_cd12087beec2_31 101 100, check_cd12087beec2_31 101 101, check_cd12087beec2_31 101 505, check_cd12087beec2_31 101 506, check_cd12087beec2_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文
第三十二条　经营者违反本条例第十九条第一款、第三款规定的，责令限期改正，没收违法所得，可以处以警告或者一千元以下罚款；拒不改正的，处以违法所得一倍以上五倍以下罚款；没有违法所得的，处以一万元以下罚款。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_cd12087beec2_32 := scaledBand 1 5
theorem rule_cd12087beec2_32 (base paid : Nat) :
    check_cd12087beec2_32 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_cd12087beec2_32 101 100, check_cd12087beec2_32 101 101, check_cd12087beec2_32 101 505, check_cd12087beec2_32 101 506, check_cd12087beec2_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文
第三十三条　违反本条例第二十四条规定的，责令限期改正；逾期不改正的，处以一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_cd12087beec2_33 := ceilingMet 1000000
theorem rule_cd12087beec2_33 (actual : Nat) : check_cd12087beec2_33 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_cd12087beec2_33 999999, check_cd12087beec2_33 1000000, check_cd12087beec2_33 1000001) = (true, true, false) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文
第三十一条　机动车驾驶人、乘车人应当按照规定使用安全带。驾驶、乘坐摩托车、电动自行车，驾驶残疾人机动（道路型电动）轮椅车，应当按照规定佩戴安全头盔。使用安全带、佩戴安全头盔，应当符合使用规范。
安排未满四周岁的未成年人乘坐家庭乘用车，应当使用符合国家标准的儿童安全座椅。安排四周岁以上身高不足一百四十厘米的未成年人乘坐家庭乘用车的，鼓励使用符合国家标准的儿童安全座椅等约束系统或者使用增高垫。
未满十二周岁或者身高不足一百四十厘米的未成年人乘车，不得乘坐副驾驶座位。
未满周岁 · 「未满四周岁」
-/
def check_ea992f929534_31 := younger 4
theorem rule_ea992f929534_31 (actual : Nat) : check_ea992f929534_31 actual = true ↔ 0 < 4 - actual :=
  younger_gap 4 actual
example : (check_ea992f929534_31 3, check_ea992f929534_31 4, check_ea992f929534_31 5) = (true, false, false) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文
第三十二条　在道路上驾驶自行车应当年满十二周岁，驾驶电动自行车应当年满十六周岁。
未成年人驾驶自行车、电动自行车，不得搭载人员。成年人驾驶自行车、电动自行车可以搭载一名十六周岁以下的未成年人；搭载六周岁以下的未成年人的，应当使用安全座椅。
驾驶自行车、电动自行车载物的，应当遵守法律、法规的规定。
年满周岁 · 「年满十二周岁」
-/
def check_ea992f929534_32 := floorMet 12
theorem rule_ea992f929534_32 (actual : Nat) : check_ea992f929534_32 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_ea992f929534_32 11, check_ea992f929534_32 12, check_ea992f929534_32 13) = (false, true, true) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文
第三十六条　新建、改建、扩建道路，应当按照有关标准和规定同步配套建设道路交通安全设施。道路交通安全设施未经验收或者验收不合格的，道路不得投入使用。
供电部门因检修、错峰用电、系统升级等原因，确需对交通信号灯和交通监控设施采取停电措施的，应当提前四十八小时书面通知公安机关交通管理部门。
提前量 · 「提前四十八小时」
-/
def check_ea992f929534_36 := leadDifference 48
theorem rule_ea992f929534_36 (actual : Nat) : check_ea992f929534_36 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_ea992f929534_36 47, check_ea992f929534_36 48, check_ea992f929534_36 49) = (-1, 0, 1) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文
第四十五条　在道路上进行施工、绿化、养护、环卫等作业时，应当遵守下列规定：
（一）作业车辆持续开启示警灯和危险报警闪光灯；
（二）在车行道停车作业时，白天在来车方向不少于五十米、夜间不少于一百米的地点设置反光的安全警示标志；
（三）作业人员按照规定穿戴反光服饰，横穿车行道时直行通过，注意避让来往车辆；
（四）除应急、抢修等特殊情形外，作业时间避开交通流量高峰期。
数量下限 · 「不少于五十米」
-/
def check_ea992f929534_45 := floorMet 50
theorem rule_ea992f929534_45 (actual : Nat) : check_ea992f929534_45 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_ea992f929534_45 49, check_ea992f929534_45 50, check_ea992f929534_45 51) = (false, true, true) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文
第五十二条　机动车在狭窄道路上会车时，有条件让行的车辆应当避让没有条件让行的车辆，后进入该路段的车辆应当避让先进入的车辆。
机动车在夜间照明状况良好路段，距同向行驶的前方机动车间距不超过一百米，或者与对向行驶的车辆、行人交汇时，不得使用远光灯。
机动车遇施工、绿化、养护、环卫等车辆和作业人员在道路上进行作业时，应当注意避让。
数量上限 · 「不超过一百米」
-/
def check_ea992f929534_52 := ceilingMet 100
theorem rule_ea992f929534_52 (actual : Nat) : check_ea992f929534_52 actual = true ↔ actual - 100 = 0 :=
  ceiling_excess 100 actual
example : (check_ea992f929534_52 99, check_ea992f929534_52 100, check_ea992f929534_52 101) = (true, true, false) := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文
第六十条　有条件自动驾驶汽车、高度自动驾驶汽车和完全自动驾驶汽车开展道路测试或者上道路行驶时，应当记录和存储汽车发生事故或者故障前至少九十秒的位置、运行状态、驾驶模式、车内外监控视频等行驶数据，并保持数据的连续性和完整性，数据存储期不得少于三十日。发生道路交通事故的，汽车生产企业、自动驾驶系统开发单位、设备提供方等相关主体应当配合公安机关交通管理部门调查处理。
数量下限 · 「不得少于三十日」
-/
def check_ea992f929534_60 := floorMet 30
theorem rule_ea992f929534_60 (actual : Nat) : check_ea992f929534_60 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ea992f929534_60 29, check_ea992f929534_60 30, check_ea992f929534_60 31) = (false, true, true) := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文
第十二条　从事道路运输经营活动应当具备国家规定的条件，依法取得道路运输经营许可证和车辆营运证，按照核定的期限、范围、种类、项目、区域和场所等从事经营活动。许可事项发生变更，或者终止经营的，应当依法办理相关手续；终止经营的，应当提前三十日告知原许可机关。使用总质量四千五百千克及以下普通货运车辆从事普通货运经营的，无需申请取得道路运输经营许可证和车辆营运证。
因自然灾害、事故灾难、公共卫生事件、社会安全事件等原因造成经营困难的，道路运输经营者可以依法自主决定在一定时期内歇业。
客运经营者无正当理由自取得经营许可之日起超过一百八十日未投入运营，或者运营后连续一百八十日以上停止运营的，视为自动终止经营，原许可机关可以依法注销其经营许可；注销经营许可应当于三十日前予以提醒。
提前量 · 「提前三十日」
-/
def check_11c787d5efb1_12 := leadDifference 30
theorem rule_11c787d5efb1_12 (actual : Nat) : check_11c787d5efb1_12 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_11c787d5efb1_12 29, check_11c787d5efb1_12 30, check_11c787d5efb1_12 31) = (-1, 0, 1) := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文
第十八条　在重大活动、法定节假日、春运期间、旅游旺季等特殊时段，客运经营者增加车辆临时从事客运经营的，应当经交通运输主管部门核准。在特殊时段或者发生突发事件，客运经营者不能满足运力需求的，交通运输主管部门可以按照国家有关规定临时调用营运客车和社会非营运客车开行包车或者加班车，临时调用期限不超过三十日。
数量上限 · 「不超过三十日」
-/
def check_11c787d5efb1_18 := ceilingMet 30
theorem rule_11c787d5efb1_18 (actual : Nat) : check_11c787d5efb1_18 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_11c787d5efb1_18 29, check_11c787d5efb1_18 30, check_11c787d5efb1_18 31) = (true, true, false) := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文
第二十七条　公共汽车客运经营者应当按照所在地设区的市、县（市、区）交通运输主管部门确定的线路、站点、班次、时间以及营运服务规范从事营运，不得擅自停止运营。
因工程建设、重大活动等特殊情况，需要临时调整公共汽车客运线路和站点或者暂停运营的，应当向交通运输主管部门报告。交通运输主管部门和公共汽车客运经营者应当提前五日向社会公告，在相关公交站点以及车辆上公布线路和站点调整、暂停运营信息。因突发事件需要临时调整线路和站点或者暂停运营的，应当及时报告并向社会公告。有关部门和单位应当采取措施，保障社会公众出行需求。
提前量 · 「提前五日」
-/
def check_11c787d5efb1_27 := leadDifference 5
theorem rule_11c787d5efb1_27 (actual : Nat) : check_11c787d5efb1_27 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_11c787d5efb1_27 4, check_11c787d5efb1_27 5, check_11c787d5efb1_27 6) = (-1, 0, 1) := by decide

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文
第四十二条　从事客运站经营活动应当具备国家规定的条件，依法取得道路运输经营许可，按照核定的期限、范围、种类和场所等从事经营活动。
客运站许可事项发生变更或者终止经营的，应当依法办理相关手续；终止经营的，应当提前三十日告知原许可机关和进站经营者。原许可机关发现关闭客运站可能对社会公众利益造成重大影响的，应当采取措施对进站经营车辆进行分流，并在终止经营前十五日向社会公告。
提前量 · 「提前三十日」
-/
def check_11c787d5efb1_42 := leadDifference 30
theorem rule_11c787d5efb1_42 (actual : Nat) : check_11c787d5efb1_42 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_11c787d5efb1_42 29, check_11c787d5efb1_42 30, check_11c787d5efb1_42 31) = (-1, 0, 1) := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第三十二条　快递企业设立分支机构或者合并、分立的，应当按照国家有关规定向邮政管理部门备案。
经营快递业务的企业在经营许可期内不得擅自停止提供快递服务。如需临时停止提供快递服务的，应当提前七天向邮政管理部门书面报告，同时在营业场所和新闻媒体上公告，并按照规定及时妥善处理未投递的快件。
提前量 · 「提前七天」
-/
def check_9bfbcb0f3f29_32 := leadDifference 7
theorem rule_9bfbcb0f3f29_32 (actual : Nat) : check_9bfbcb0f3f29_32 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_9bfbcb0f3f29_32 6, check_9bfbcb0f3f29_32 7, check_9bfbcb0f3f29_32 8) = (-1, 0, 1) := by decide

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文
第三十七条　违反本条例第三十条规定，餐饮服务提供者购买、储存、加工、出售禁止食用的国家重点、省重点和三有保护野生动物及其制品制作的食品的，由县级以上地方人民政府野生动物保护主管部门、市场监督管理部门按照职责分工责令停止违法行为，没收违法所得和野生动物及其制品、食品，责令关闭违法经营场所，并处违法所得十五倍以上三十倍以下罚款；购买、储存、加工、出售禁止食用的其他陆生野生动物及其制品制作的食品的，给予批评教育，没收违法所得和野生动物及其制品、食品，情节严重的，并处违法所得一倍以上十倍以下罚款。
倍数罚款 · 「十五倍以上三十倍以下罚款」
-/
def check_cb938474e9d3_37 := scaledBand 15 30
theorem rule_cb938474e9d3_37 (base paid : Nat) :
    check_cb938474e9d3_37 base paid = true ↔ 0 < base ∧ 15 * base ≤ paid ∧
      paid - 15 * base ≤ 15 * base :=
  scaled_offset 15 30 base paid (by decide)
example : (check_cb938474e9d3_37 101 1514, check_cb938474e9d3_37 101 1515, check_cb938474e9d3_37 101 3030, check_cb938474e9d3_37 101 3031, check_cb938474e9d3_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文
第十一条　从事船舶污染物接收的单位应当建立污染防治管理制度，加强作业人员培训，具备与其运营规模相适应的能力。
从事船舶污染物接收的单位应当为污染物接收船舶安装视频监控系统，对污染物接收、转运实施动态监控。监控视频数据保存期限不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_f7c43b52ef60_11 := floorMet 3
theorem rule_f7c43b52ef60_11 (actual : Nat) : check_f7c43b52ef60_11 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_f7c43b52ef60_11 2, check_f7c43b52ef60_11 3, check_f7c43b52ef60_11 4) = (false, true, true) := by decide

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文
第八条　急救从业人员包括指挥调度人员、急救医师、急救护士、急救辅助人员以及急救中心、急救站（点）的其他工作人员。
执行院前医疗急救任务时，急救人员应当穿着统一的急救服装。每辆救护车应当配备至少一名急救医师、一名急救护士和一至二名急救辅助人员。
卫生健康部门应当对急救人员开展培训和考核，并定期组织演练，提高急救能力和水平。
县级以上地方人民政府应当加强急救从业人员队伍建设，合理配置急救医师、急救护士和其他工作人员，实行同岗同酬；建立急救医师、急救护士转型发展保障和带薪转岗培训制度。人力资源社会保障部门应当会同财政、卫生健康等部门，健全完善急救从业人员薪酬待遇、职称晋升等激励保障机制。
数量下限 · 「至少一名」
-/
def check_5104edbc44a2_8 := floorMet 1
theorem rule_5104edbc44a2_8 (actual : Nat) : check_5104edbc44a2_8 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_5104edbc44a2_8 0, check_5104edbc44a2_8 1, check_5104edbc44a2_8 2) = (false, true, true) := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第十六条　普通程序协商期限为六十日，自接受协商要求的一方答复同意协商之日起计算。经双方协商同意可以适当延长，延长时间不超过三十日。
协商中出现事先未预料的情况，经双方同意可以中止协商。恢复协商的时间、地点、内容由双方协商确定。中止期间不计入协商期限。
数量上限 · 「不超过三十日」
-/
def check_7456336c1af2_16 := ceilingMet 30
theorem rule_7456336c1af2_16 (actual : Nat) : check_7456336c1af2_16 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_7456336c1af2_16 29, check_7456336c1af2_16 30, check_7456336c1af2_16 31) = (true, true, false) := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第二十六条　职工方首席协商代表由工会主要负责人担任，其他协商代表由本单位职工（代表）大会选举产生，也可以由本单位工会组织职工推选并公示后产生。尚未建立工会的，职工方协商代表由地方工会指导职工民主推荐，并向职工公示，经全体职工过半数同意后产生。
一线岗位协商代表人数一般不低于职工方协商代表总数的三分之一。集体协商内容与劳务派遣工等特定群体利益相关的，职工方协商代表中应当有该群体代表。
女职工较多的，职工方协商代表中应当有适当数量的女代表。工会女职工委员会负责人应当是协商代表。
过半数 · 「过半数」
-/
def check_7456336c1af2_26 := moreThanHalf
theorem rule_7456336c1af2_26 (total yes : Nat) :
    check_7456336c1af2_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7456336c1af2_26 6 3, check_7456336c1af2_26 6 4, check_7456336c1af2_26 5 3, check_7456336c1af2_26 5 6, check_7456336c1af2_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文
第三十三条　对未成年社区矫正对象，社区矫正机构应当根据其年龄、心理特点、身心发育需要、成长经历、犯罪原因和家庭监护教育条件等情况，采取有针对性的矫正措施。对未成年人的矫正教育与成年对象分开进行。
年满十六周岁的社区矫正对象有就业意愿的，社区矫正机构可以协调有关部门和单位为其提供职业技能培训，给予就业指导和帮助。
年满周岁 · 「年满十六周岁」
-/
def check_e484e80ff537_33 := floorMet 16
theorem rule_e484e80ff537_33 (actual : Nat) : check_e484e80ff537_33 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_e484e80ff537_33 15, check_e484e80ff537_33 16, check_e484e80ff537_33 17) = (false, true, true) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第十九条　食用农产品批发市场开办者应当向入场销售者提供统一格式的销售凭证或者指导入场销售者自行印制销售凭证。销售凭证应当载明批发市场名称，食用农产品名称、产地、数量、销售日期以及入场销售者名称、摊位、联系方式等信息。
食用农产品批发市场入场销售者应当在销售凭证上如实记录相关信息，并随货出具给购货方；销售凭证保存期限不得少于六个月。
数量下限 · 「不得少于六个月」
-/
def check_62d68ff1a1b0_19 := floorMet 6
theorem rule_62d68ff1a1b0_19 (actual : Nat) : check_62d68ff1a1b0_19 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_62d68ff1a1b0_19 5, check_62d68ff1a1b0_19 6, check_62d68ff1a1b0_19 7) = (false, true, true) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第三十条　食品生产经营者使用食品添加剂，应当遵守下列规定：
（一）按照食品安全标准使用食品添加剂；
（二）专柜或者专区存放，专人管理，并显著标示；
（三）如实记录使用食品添加剂的名称、生产企业、生产日期、使用量、使用日期等信息，记录保存期限不得少于产品保质期满后六个月，没有明确保质期的，保存期限不得少于二年；
（四）根据食品添加剂的性质、用途和产品配方要求以及产品生产工艺，合理科学进行配制，防止产生不当的物理化学变化或者有毒有害物质。
餐饮服务提供者不得采购、贮存、使用亚硝酸钠、亚硝酸钾等亚硝酸盐。
数量下限 · 「不得少于二年」
-/
def check_62d68ff1a1b0_30 := floorMet 2
theorem rule_62d68ff1a1b0_30 (actual : Nat) : check_62d68ff1a1b0_30 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_62d68ff1a1b0_30 1, check_62d68ff1a1b0_30 2, check_62d68ff1a1b0_30 3) = (false, true, true) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第三十六条　食品生产经营者采购直接接触食品的食品相关产品，应当查验供货者的许可证和产品合格证明等材料，并保存进货凭证，凭证保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
食品生产经营者使用食品相关产品，应当遵守食品相关产品标识的注意事项或者警示信息等要求。
数量下限 · 「不得少于二年」
-/
def check_62d68ff1a1b0_36 := floorMet 2
theorem rule_62d68ff1a1b0_36 (actual : Nat) : check_62d68ff1a1b0_36 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_62d68ff1a1b0_36 1, check_62d68ff1a1b0_36 2, check_62d68ff1a1b0_36 3) = (false, true, true) := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第四十五条　入网食品生产经营者应当建立销售记录，并保存相关凭证，记录和凭证保存期限不得少于产品保质期满后六个月；没有明确保质期的，不得少于二年。
入网销售食用农产品的，应当在网络食品交易第三方平台、自建网站的经营活动主页面显著位置，公示食用农产品的名称、产地、生产者或者销售者名称等内容。销售食用农产品的记录和凭证保存期限不得少于六个月。
数量下限 · 「不得少于二年」
-/
def check_62d68ff1a1b0_45 := floorMet 2
theorem rule_62d68ff1a1b0_45 (actual : Nat) : check_62d68ff1a1b0_45 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_62d68ff1a1b0_45 1, check_62d68ff1a1b0_45 2, check_62d68ff1a1b0_45 3) = (false, true, true) := by decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文
第十六条　食品小作坊应当建立进货查验制度，采购食品原料、食品添加剂、食品相关产品时，应当查验供货者的许可证和同批次产品合格证明文件。对无法提供合格证明文件的食品原料，应当索要有关购销凭证或者记录其来源。不得采购或者使用不符合食品安全标准的原料、食品添加剂和食品相关产品。
食品小作坊应当保存相关凭证或者记录，保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_2a254412145f_16 := floorMet 2
theorem rule_2a254412145f_16 (actual : Nat) : check_2a254412145f_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_2a254412145f_16 1, check_2a254412145f_16 2, check_2a254412145f_16 3) = (false, true, true) := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文
第五十四条　违反本条例第十二条第二款规定，擅自增设、关停互通出入口、服务区，或者变更收费站、服务区名称的，由省交通运输部门责令停止违法行为，可以处以二万元以下罚款。
违反本条例第十三条第二款、第四十七条第一款规定，未按照规定报送路况数据、路网信息或者未按照要求发布路网信息的，由省高速公路管理机构责令改正，并给予警告。
罚款上限 · 「二万元以下罚款」
-/
def check_c88e4faede7c_54 := ceilingMet 2000000
theorem rule_c88e4faede7c_54 (actual : Nat) : check_c88e4faede7c_54 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_c88e4faede7c_54 1999999, check_c88e4faede7c_54 2000000, check_c88e4faede7c_54 2000001) = (true, true, false) := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文
第五十七条　违反本条例第二十条第三款规定，建筑物、构筑物的垂直投影在高速公路建筑控制区范围内的，由省高速公路管理机构责令限期拆除，并可以处以五万元以下罚款；逾期不拆除的，由省高速公路管理机构拆除，有关费用由设置者承担。
罚款上限 · 「五万元以下罚款」
-/
def check_c88e4faede7c_57 := ceilingMet 5000000
theorem rule_c88e4faede7c_57 (actual : Nat) : check_c88e4faede7c_57 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_c88e4faede7c_57 4999999, check_c88e4faede7c_57 5000000, check_c88e4faede7c_57 5000001) = (true, true, false) := by decide

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文
第五十八条　违反本条例第二十二条规定，在高速公路收费站区、互通区和服务区以外的高速公路、公路用地、建筑控制区范围内，或者未经许可在高速公路收费站区、互通区和服务区设置广告设施的，由省高速公路管理机构责令限期拆除，并可以处以五万元以下罚款；逾期不拆除的，由省高速公路管理机构拆除，有关费用由设置者承担。
罚款上限 · 「五万元以下罚款」
-/
def check_c88e4faede7c_58 := ceilingMet 5000000
theorem rule_c88e4faede7c_58 (actual : Nat) : check_c88e4faede7c_58 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_c88e4faede7c_58 4999999, check_c88e4faede7c_58 5000000, check_c88e4faede7c_58 5000001) = (true, true, false) := by decide

/- 《苏南国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294
原文
第二十七条　鼓励和支持政府采购人向科技型中小微企业采购产品和服务。
向中小微企业预留的采购份额应当占本部门年度政府采购项目预算总额的百分之三十以上；其中，预留给小型微型企业的比例不低于百分之六十。中小微企业无法提供的商品和服务除外。
比例下限 · 「不低于百分之六十」
-/
def check_b469cd6bb122_27 := fractionMin 60 100
theorem rule_b469cd6bb122_27 (total part : Nat) :
    check_b469cd6bb122_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_b469cd6bb122_27 100 59, check_b469cd6bb122_27 100 60, check_b469cd6bb122_27 100 61, check_b469cd6bb122_27 0 0, check_b469cd6bb122_27 100 101) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
