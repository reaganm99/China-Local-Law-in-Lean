import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《济南市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd7498b7c4d79
原文
第十七条　市人大常委会的决议、决定，应当在常委会会议上由常委会全体组成人员的过半数通过。决议、决定通过后，应当依法向社会公布。
过半数 · 「过半数」
-/
def check_a7862a613140_17 := moreThanHalf
theorem rule_a7862a613140_17 (total yes : Nat) :
    check_a7862a613140_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_a7862a613140_17 6 3, check_a7862a613140_17 6 4, check_a7862a613140_17 5 3, check_a7862a613140_17 5 6, check_a7862a613140_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文
第十条　职工人数在一百人以上的企业应当建立职工代表大会；不足一百人的企业应当建立职工大会。
职工代表大会代表名额按照下列标准确定：
一百人以上不足一千人的企业，职工代表人数按照二十人至五十人确定；一千人以上不足一万人的企业，职工代表人数按照五十人至一百人确定；一万人以上的企业，职工代表人数不少于一百人。
数量下限 · 「不少于一百人」
-/
def check_441b8cf717e2_10 := floorMet 100
theorem rule_441b8cf717e2_10 (actual : Nat) : check_441b8cf717e2_10 actual = true ↔ 100 - actual = 0 :=
  floor_gap 100 actual
example : (check_441b8cf717e2_10 99, check_441b8cf717e2_10 100, check_441b8cf717e2_10 101) = (false, true, true) := by decide

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文
第十三条　职工代表大会每次会议，应当有三分之二以上的职工代表出席方可召开。
会议的议题应当由企业工会在会议召开十五日前以书面形式送达职工代表，并由职工代表向职工征求意见。
比例下限 · 「三分之二以上」
-/
def check_441b8cf717e2_13 := fractionMin 2 3
theorem rule_441b8cf717e2_13 (total part : Nat) :
    check_441b8cf717e2_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_441b8cf717e2_13 3 1, check_441b8cf717e2_13 3 2, check_441b8cf717e2_13 3 3, check_441b8cf717e2_13 0 0, check_441b8cf717e2_13 3 4) =
    (false, true, true, false, false) := by decide

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文
第十五条　职工代表大会选举和通过相关重大事项时，应当获得全体职工代表的过半数通过。
选举或者对重大事项的表决，应当采用无记名投票的方式分项表决，表决的结果应当当场公布。
过半数 · 「过半数」
-/
def check_441b8cf717e2_15 := moreThanHalf
theorem rule_441b8cf717e2_15 (total yes : Nat) :
    check_441b8cf717e2_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_441b8cf717e2_15 6 3, check_441b8cf717e2_15 6 4, check_441b8cf717e2_15 5 3, check_441b8cf717e2_15 5 6, check_441b8cf717e2_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文
第十七条　职工代表大会会议由职工代表选举产生的主席团主持。主席团成员应当在职工代表中选举产生。
主席团成员应当有一线职工、技术人员、管理人员和企业负责人，具体人数企业可以根据具体情况确定。法律、法规另有规定的从其规定。
主席团成员应当按照不少于职工代表人数的百分之十确定，但最少不少于五人，最多不超过三十人。主席团成员人数应当是单数。
数量下限 · 「不少于五人」
-/
def check_441b8cf717e2_17 := floorMet 5
theorem rule_441b8cf717e2_17 (actual : Nat) : check_441b8cf717e2_17 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_441b8cf717e2_17 4, check_441b8cf717e2_17 5, check_441b8cf717e2_17 6) = (false, true, true) := by decide

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文
第二十六条　选举职工代表，应当以班组（科、室）、工段或者分厂（车间）为选举单位，并由选举单位全体职工三分之二以上参加直接选举方为有效，被选举人应当获得所在选举单位全体职工过半数赞成票方可当选。但设立分公司、分厂的企业职工代表大会的职工代表可以由分公司、分厂的职工代表大会间接选举产生。
职工代表的选举，还可以通过竞选的方式进行。竞选方案由企业工会提出，并与企业管理机构协商确定。
过半数 · 「过半数」
-/
def check_441b8cf717e2_26 := moreThanHalf
theorem rule_441b8cf717e2_26 (total yes : Nat) :
    check_441b8cf717e2_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_441b8cf717e2_26 6 3, check_441b8cf717e2_26 6 4, check_441b8cf717e2_26 5 3, check_441b8cf717e2_26 5 6, check_441b8cf717e2_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文
第二十七条　职工代表中一线职工、技术人员的比例应当不少于百分之七十。
女职工代表比例一般不低于本单位女职工占全体职工人数的比例。
比例下限 · 「不少于百分之七十」
-/
def check_441b8cf717e2_27 := fractionMin 70 100
theorem rule_441b8cf717e2_27 (total part : Nat) :
    check_441b8cf717e2_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_441b8cf717e2_27 100 69, check_441b8cf717e2_27 100 70, check_441b8cf717e2_27 100 71, check_441b8cf717e2_27 0 0, check_441b8cf717e2_27 100 101) =
    (false, true, true, false, false) := by decide

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文
第四条　市、区县人民政府应当将残疾人事业经费纳入同级财政预算，建立稳定的经费保障机制。
市级福利彩票公益金中的本级留成公益金，应当安排不低于百分之十五的比例用于残疾人事业；市级体育彩票公益金中的本级留成公益金，应当安排不低于百分之一的比例用于残疾人体育事业。
比例下限 · 「不低于百分之十五」
-/
def check_1f90cda263ef_4 := fractionMin 15 100
theorem rule_1f90cda263ef_4 (total part : Nat) :
    check_1f90cda263ef_4 total part = true ↔ 0 < total ∧ part ≤ total ∧ 15 * total - 100 * part = 0 :=
  fraction_min_gap 15 100 total part
example : (check_1f90cda263ef_4 100 14, check_1f90cda263ef_4 100 15, check_1f90cda263ef_4 100 16, check_1f90cda263ef_4 0 0, check_1f90cda263ef_4 100 101) =
    (false, true, true, false, false) := by decide

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文
第十九条　市、区县人民政府和有关部门开发的适合残疾人就业、为残疾人服务的公益性岗位，应当按照不低于百分之十的比例专项用于安排残疾人就业。
比例下限 · 「不低于百分之十」
-/
def check_1f90cda263ef_19 := fractionMin 10 100
theorem rule_1f90cda263ef_19 (total part : Nat) :
    check_1f90cda263ef_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_1f90cda263ef_19 100 9, check_1f90cda263ef_19 100 10, check_1f90cda263ef_19 100 11, check_1f90cda263ef_19 0 0, check_1f90cda263ef_19 100 101) =
    (false, true, true, false, false) := by decide

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文
第十二条　县（市、区）人民政府应当确定农村公路两侧边沟（截水沟、坡脚护坡道）外缘起不少于一米的农村公路用地。
数量下限 · 「不少于一米」
-/
def check_52e8080f99df_12 := floorMet 1
theorem rule_52e8080f99df_12 (actual : Nat) : check_52e8080f99df_12 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_52e8080f99df_12 0, check_52e8080f99df_12 1, check_52e8080f99df_12 2) = (false, true, true) := by decide

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文
第二十九条　违反本条例第二十六条第八项规定，未经批准更新采伐农村公路用地范围内林木的，由县（市、区）农村公路主管部门责令补种，没收违法所得，并处采伐林木价值三倍以上五倍以下罚款。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_52e8080f99df_29 := scaledBand 3 5
theorem rule_52e8080f99df_29 (base paid : Nat) :
    check_52e8080f99df_29 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_52e8080f99df_29 101 302, check_52e8080f99df_29 101 303, check_52e8080f99df_29 101 505, check_52e8080f99df_29 101 506, check_52e8080f99df_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文
第三十条　违反本条例第二十五条、第二十六条第六项规定，在农村公路建筑控制区内修建建筑物和地面构筑物或者擅自埋设管线、电缆等设施的，由县（市、区）农村公路主管部门责令限期拆除，可以处五万元以下罚款。逾期不拆除的，由县（市、区）农村公路主管部门拆除，有关费用由违法行为人承担。
罚款上限 · 「五万元以下罚款」
-/
def check_52e8080f99df_30 := ceilingMet 5000000
theorem rule_52e8080f99df_30 (actual : Nat) : check_52e8080f99df_30 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_52e8080f99df_30 4999999, check_52e8080f99df_30 5000000, check_52e8080f99df_30 5000001) = (true, true, false) := by decide

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文
第三十二条　违反本条例第二十六条第七项规定，在农村公路用地范围内设置公路标志以外其他标志的，由县（市、区）农村公路主管部门责令限期拆除，可以处二万元以下罚款;逾期不拆除的，由县（市、区）农村公路主管部门拆除，有关费用由设置者承担。
罚款上限 · 「二万元以下罚款」
-/
def check_52e8080f99df_32 := ceilingMet 2000000
theorem rule_52e8080f99df_32 (actual : Nat) : check_52e8080f99df_32 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_52e8080f99df_32 1999999, check_52e8080f99df_32 2000000, check_52e8080f99df_32 2000001) = (true, true, false) := by decide

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文
第三十三条　违反本条例第二十六条第一、二、三、四、九项规定，损坏、破坏、污染、非法占用或者非法利用农村公路、公路用地和公路附属设施以及影响公路完好、安全、畅通的，由县（市、区）农村公路主管部门责令停止违法行为，可以处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_52e8080f99df_33 := ceilingMet 500000
theorem rule_52e8080f99df_33 (actual : Nat) : check_52e8080f99df_33 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_52e8080f99df_33 499999, check_52e8080f99df_33 500000, check_52e8080f99df_33 500001) = (true, true, false) := by decide

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文
第十六条　农村成人教育经费主要来源：
（一）从各级财政拨付的教育经费中按不低于百分之二的比例提取的经费；
（二）学校和培训机构自筹的资金；
（三）社会各界的捐赠；
（四）国家和省规定的其他经费。
农村成人教育经费专款专用，不得挪作他用。
比例下限 · 「不低于百分之二」
-/
def check_90ac9de26bfd_16 := fractionMin 2 100
theorem rule_90ac9de26bfd_16 (total part : Nat) :
    check_90ac9de26bfd_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 100 * part = 0 :=
  fraction_min_gap 2 100 total part
example : (check_90ac9de26bfd_16 100 1, check_90ac9de26bfd_16 100 2, check_90ac9de26bfd_16 100 3, check_90ac9de26bfd_16 0 0, check_90ac9de26bfd_16 100 101) =
    (false, true, true, false, false) := by decide

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文
第二十条　经营者决定停业或者迁移服务场所的，应当提前三十日通过电话、短信等方式告知消费者，并在其经营场所、网站、网店首页等的醒目位置公告经营者的有效联系方式等信息。
提前量 · 「提前三十日」
-/
def check_d69e5555fb81_20 := leadDifference 30
theorem rule_d69e5555fb81_20 (actual : Nat) : check_d69e5555fb81_20 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_d69e5555fb81_20 29, check_d69e5555fb81_20 30, check_d69e5555fb81_20 31) = (-1, 0, 1) := by decide

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文
第二十八条　违反本条例第十条第二款第一项至第四项规定，经营者发行或者续办预付卡的，责令限期改正，可以根据情形单处或者并处警告、没收违法所得、处违法所得一倍以上十倍以下罚款，没有违法所得的，处五十万元以下罚款；构成重大经营风险，有可能影响经营者正常提供商品或者服务的，依照《中华人民共和国消费者权益保护法实施条例》予以处罚。
倍数罚款 · 「一倍以上十倍以下罚款」
-/
def check_d69e5555fb81_28 := scaledBand 1 10
theorem rule_d69e5555fb81_28 (base paid : Nat) :
    check_d69e5555fb81_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 9 * base :=
  scaled_offset 1 10 base paid (by decide)
example : (check_d69e5555fb81_28 101 100, check_d69e5555fb81_28 101 101, check_d69e5555fb81_28 101 1010, check_d69e5555fb81_28 101 1011, check_d69e5555fb81_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文
第十二条　名泉保护规划编制机关在编制名泉保护规划时，应当广泛征求有关部门、专家和公众的意见，统筹兼顾、科学编制，并在报送审批的材料中附具意见采纳情况及理由。
名泉保护规划在报送审批前，组织编制机关应当向社会公示，时间不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_c423a8a4710f_12 := floorMet 30
theorem rule_c423a8a4710f_12 (actual : Nat) : check_c423a8a4710f_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c423a8a4710f_12 29, check_c423a8a4710f_12 30, check_c423a8a4710f_12 31) = (false, true, true) := by decide

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文
第九条　本市市区内新建居民区的名称使用下列通名的，应当符合下列规定：
（一）小区：居住总户数在三千户以上，并有与其相配套的公共服务设施；
（二）花园：绿地率不低于百分之四十；
（三）园、苑：绿地率不低于百分之三十五；
（四）山庄：依山而建，绿地率不低于百分之四十五；
（五）别墅：建筑物容积率不超过零点五。
本市市区内新建大型建筑物使用大厦作通名的，应当是具有一定体量和高度的单体建筑物。
本市市区内新建居住、商业、办公等用途的建筑群使用城作通名的，以居住为主的，占地面积应当在一百万平方米以上；以科技、工业、商业为主的，占地面积应当在五万平方米以上。
本市市区内新建商业、办公等用途的建筑群使用广场作通名的，占地面积应当在八千平方米以上，相对完整并有二千平方米以上集中公共场地（不包括停车场、消防通道）。
使用前四款规定以外的通名的命名条件，由市人民政府制定并公布。
比例下限 · 「不低于百分之三十五」
-/
def check_d29f06259dff_9 := fractionMin 35 100
theorem rule_d29f06259dff_9 (total part : Nat) :
    check_d29f06259dff_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_d29f06259dff_9 100 34, check_d29f06259dff_9 100 35, check_d29f06259dff_9 100 36, check_d29f06259dff_9 0 0, check_d29f06259dff_9 100 101) =
    (false, true, true, false, false) := by decide

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文
第二十二条　地名有偿冠名使用年限不得少于二十年。
任何单位和个人不得擅自变更和转让有偿冠名的地名。
数量下限 · 「不得少于二十年」
-/
def check_d29f06259dff_22 := floorMet 20
theorem rule_d29f06259dff_22 (actual : Nat) : check_d29f06259dff_22 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_d29f06259dff_22 19, check_d29f06259dff_22 20, check_d29f06259dff_22 21) = (false, true, true) := by decide

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文
第二十六条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_c6e29f0666d5_26 := moreThanHalf
theorem rule_c6e29f0666d5_26 (total yes : Nat) :
    check_c6e29f0666d5_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c6e29f0666d5_26 6 3, check_c6e29f0666d5_26 6 4, check_c6e29f0666d5_26 5 3, check_c6e29f0666d5_26 5 6, check_c6e29f0666d5_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文
第四十二条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，应当将地方性法规草案表决稿印发出席会议的常务委员会组成人员。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将地方性法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_c6e29f0666d5_42 := moreThanHalf
theorem rule_c6e29f0666d5_42 (total yes : Nat) :
    check_c6e29f0666d5_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c6e29f0666d5_42 6 3, check_c6e29f0666d5_42 6 4, check_c6e29f0666d5_42 5 3, check_c6e29f0666d5_42 5 6, check_c6e29f0666d5_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文
第五十四条　地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_c6e29f0666d5_54 := moreThanHalf
theorem rule_c6e29f0666d5_54 (total yes : Nat) :
    check_c6e29f0666d5_54 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c6e29f0666d5_54 6 3, check_c6e29f0666d5_54 6 4, check_c6e29f0666d5_54 5 3, check_c6e29f0666d5_54 5 6, check_c6e29f0666d5_54 0 0) =
    (false, true, true, false, false) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第二十六条　编制城乡规划，应当按照下列方式征求公众意见：
（一）编制城市总体规划，应当采取专家咨询、公众征询等方式；
（二）编制控制性详细规划，应当重点征求片区内群众、单位和社会团体的意见，必要时组织召开座谈会；
（三）编制专项规划，除公众征询、专家论证外，还应当重点听取所涉行业协会和单位的意见，或者邀请行业代表、遴选公众代表参与规划编制。
城乡规划报送审批前，组织编制机关应当依法公告规划草案，公告时间不得少于三十日。
组织编制机关应当充分考虑专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_e171b07aa5df_26 := floorMet 30
theorem rule_e171b07aa5df_26 (actual : Nat) : check_e171b07aa5df_26 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e171b07aa5df_26 29, check_e171b07aa5df_26 30, check_e171b07aa5df_26 31) = (false, true, true) := by decide

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文
第六十二条　取得选址意见书之日起一年内未取得建设用地规划许可证或者未取得有关部门审批、核准文件，且未经批准延期的，选址意见书失效。
取得建设用地规划许可证之日起二年内未取得建设工程规划许可证，且未经批准延期的，建设用地规划许可证失效。
取得建设工程规划许可证或者乡村建设规划许可证之日起二年内未依法进行施工建设，且未经批准延期的，建设工程规划许可证或者乡村建设规划许可证失效。
申请延期应当在期限届满三十日前向原审批机关提出，经批准延期的，其延长期限不得超过一年。
其他规划文书的时效由审批机关在核发该文书时确定。
数量上限 · 「不得超过一年」
-/
def check_e171b07aa5df_62 := ceilingMet 1
theorem rule_e171b07aa5df_62 (actual : Nat) : check_e171b07aa5df_62 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_e171b07aa5df_62 0, check_e171b07aa5df_62 1, check_e171b07aa5df_62 2) = (true, true, false) := by decide

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文
第三十五条　用户应当按时向供水企业支付水费。逾期不支付水费的，应当按照合同约定支付违约金。经催告，用户在合理期限内无正当理由仍不支付水费和违约金的，供水企业经提前四十八小时通知后，可以按照合同约定对其限时供水或者停止供水。
用户支付水费和违约金后，供水企业应当立即恢复供水。
提前量 · 「提前四十八小时」
-/
def check_9af1d8333214_35 := leadDifference 48
theorem rule_9af1d8333214_35 (actual : Nat) : check_9af1d8333214_35 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_9af1d8333214_35 47, check_9af1d8333214_35 48, check_9af1d8333214_35 49) = (-1, 0, 1) := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文
第七条　市和县（市）、长清区人民政府应当把城市公共交通发展资金纳入公共财政预算。城市公共交通建设资金占城市维护建设费、公用事业附加和城市建设配套费资金支出的比例应当不低于百分之五。
比例下限 · 「不低于百分之五」
-/
def check_480ef3e46de0_7 := fractionMin 5 100
theorem rule_480ef3e46de0_7 (total part : Nat) :
    check_480ef3e46de0_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_480ef3e46de0_7 100 4, check_480ef3e46de0_7 100 5, check_480ef3e46de0_7 100 6, check_480ef3e46de0_7 0 0, check_480ef3e46de0_7 100 101) =
    (false, true, true, false, false) := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文
第二十四条　因市政工程建设、举办大型公共活动等原因，确需临时变更城市公共交通线路、站点、运营时间的，有关单位应当提前十日告知交通运输主管部门；因突发事件导致城市公共交通线路临时变更的，有关单位应当及时告知交通运输主管部门。交通运输主管部门应当会同公安机关交通管理部门及时变更，并向社会公告。
提前量 · 「提前十日」
-/
def check_480ef3e46de0_24 := leadDifference 10
theorem rule_480ef3e46de0_24 (actual : Nat) : check_480ef3e46de0_24 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_480ef3e46de0_24 9, check_480ef3e46de0_24 10, check_480ef3e46de0_24 11) = (-1, 0, 1) := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文
第三十条　下列人员享受免费乘车待遇：
（一）持本人专用乘车票证年满七十周岁的老年人；
（二）凭残疾人证或者其他有效证件的残疾人；
（三）持《士兵证》的现役义务兵；
（四）身高不超过一点二米的儿童。
年满周岁 · 「年满七十周岁」
-/
def check_480ef3e46de0_30 := floorMet 70
theorem rule_480ef3e46de0_30 (actual : Nat) : check_480ef3e46de0_30 actual = true ↔ 70 - actual = 0 :=
  floor_gap 70 actual
example : (check_480ef3e46de0_30 69, check_480ef3e46de0_30 70, check_480ef3e46de0_30 71) = (false, true, true) := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文
第三十一条　下列人员享受优惠乘车待遇：
（一）持本人专用乘车票证年满六十五周岁、不满七十周岁的老年人；
（二）持本人专用乘车票证的在校中、小学生；
（三）持《军官证》、《士官证》的现役军官、现役士官。
年满周岁 · 「年满六十五周岁」
-/
def check_480ef3e46de0_31 := floorMet 65
theorem rule_480ef3e46de0_31 (actual : Nat) : check_480ef3e46de0_31 actual = true ↔ 65 - actual = 0 :=
  floor_gap 65 actual
example : (check_480ef3e46de0_31 64, check_480ef3e46de0_31 65, check_480ef3e46de0_31 66) = (false, true, true) := by decide

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文
第四十一条　违反本条例规定，擅自迁移、拆除、损坏、侵占城市公共交通设施或者改变其用途的，由交通运输主管部门责令限期改正；造成损失的，依法承担赔偿责任，并处以直接经济损失额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_480ef3e46de0_41 := scaledBand 1 3
theorem rule_480ef3e46de0_41 (base paid : Nat) :
    check_480ef3e46de0_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_480ef3e46de0_41 101 100, check_480ef3e46de0_41 101 101, check_480ef3e46de0_41 101 303, check_480ef3e46de0_41 101 304, check_480ef3e46de0_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文
第三十七条　因挖掘、维护城市道路确需封闭道路中断交通的，除紧急情况外，施工单位应当提前五日向社会公告。
提前量 · 「提前五日」
-/
def check_1d68ba7b3e30_37 := leadDifference 5
theorem rule_1d68ba7b3e30_37 (actual : Nat) : check_1d68ba7b3e30_37 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_1d68ba7b3e30_37 4, check_1d68ba7b3e30_37 5, check_1d68ba7b3e30_37 6) = (-1, 0, 1) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文
第十二条　编制专项规划、设置方案应当采取论证会、座谈会等方式广泛征求专家、公众以及企业、行业协会等方面的意见，并将专项规划、设置方案草案在户外广告和牌匾标识管理信息系统以及市、区县人民政府相关网站上公示，公示时间不得少于三十日。
编制专项规划、设置方案，应当充分考虑社会各方面意见；报送时应当附具意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_3dd15d4afca7_12 := floorMet 30
theorem rule_3dd15d4afca7_12 (actual : Nat) : check_3dd15d4afca7_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3dd15d4afca7_12 29, check_3dd15d4afca7_12 30, check_3dd15d4afca7_12 31) = (false, true, true) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文
第二十二条　申请设置大型户外广告许可前，应当依法取得户外广告位置的使用权。
利用市政公共设施、公共场地、城市公共空间等公共资源设置商业户外广告的，应当通过招标、拍卖等公平竞争方式出让户外广告位置的使用权。使用权的出让活动，由市、县城市管理部门会同相关部门依法组织实施。使用权的出让期限由合同约定，每次最长不得超过五年，期限届满后重新组织出让。具体实施办法由市城市管理部门会同市财政等部门制定，报市人民政府批准后组织实施。
设置公益户外广告的，应当与载体产权人、产权管理单位或者使用单位协议取得户外广告位置的使用权。
数量上限 · 「最长不得超过五年」
-/
def check_3dd15d4afca7_22 := ceilingMet 5
theorem rule_3dd15d4afca7_22 (actual : Nat) : check_3dd15d4afca7_22 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_3dd15d4afca7_22 4, check_3dd15d4afca7_22 5, check_3dd15d4afca7_22 6) = (true, true, false) := by decide

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文
第二十五条　大型户外广告许可期限不得超过五年；临时户外广告许可期限应当在批准的活动期限内，最长不得超过三十日。
数量上限 · 「不得超过五年」
-/
def check_3dd15d4afca7_25 := ceilingMet 5
theorem rule_3dd15d4afca7_25 (actual : Nat) : check_3dd15d4afca7_25 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_3dd15d4afca7_25 4, check_3dd15d4afca7_25 5, check_3dd15d4afca7_25 6) = (true, true, false) := by decide

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文
第十九条　外地人员携带犬只在本市逗留时间超过三个月的，应当按照本规定办理登记手续。
个人接收临时寄养犬只，应当具有完全民事行为能力并在固定居住场所独户居住，且寄养犬只已办理养犬登记。接收临时寄养犬只不得超过一只，寄养时间不得超过三个月。
数量上限 · 「不得超过三个月」
-/
def check_d8558067ceb3_19 := ceilingMet 3
theorem rule_d8558067ceb3_19 (actual : Nat) : check_d8558067ceb3_19 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d8558067ceb3_19 2, check_d8558067ceb3_19 3, check_d8558067ceb3_19 4) = (true, true, false) := by decide

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文
第三十二条　违反本办法规定，有下列行为之一的，由林业主管部门给予处罚:
（一）未经林业主管部门审核同意占用林地，致使森林、林木受到毁坏的，责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，可以并处毁坏林木价值一倍以上五倍以下的罚款；
（二）采伐林木的单位或者个人未按照规定完成更新造林任务的，发放采伐许可证的部门有权不再发给采伐许可证，直到完成更新造林任务为止；情节严重的，可以处以应更新造林实际费用一倍以上三倍以下罚款，对直接责任人员由其所在单位或者上级主管机关给予行政处分。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_600cb1eb0c98_32 := scaledBand 1 5
theorem rule_600cb1eb0c98_32 (base paid : Nat) :
    check_600cb1eb0c98_32 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_600cb1eb0c98_32 101 100, check_600cb1eb0c98_32 101 101, check_600cb1eb0c98_32 101 505, check_600cb1eb0c98_32 101 506, check_600cb1eb0c98_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文
第十七条　水行政主管部门审批水土保持方案报告书（表）实行分级审批制度。需市批准立项的，由市水行政主管部门审批；需县（市、区）批准立项的，由其水行政主管部门审批。
水行政主管部门应当自接到水土保持方案报告书或水土保持方案报告表之日起，分别在三十日、十日内办结审批手续，并将审批结果书面答复项目单位或个人。情况特殊的，审批期限可适当延长，审批水土保持方案报告书的，延长期限不得超过三十日；审批水土保持方案报告表的，延长期限不得超过十日。逾期未审批或者未予答复的，项目单位或个人可视其编报的水土保持方案报告书（表）已被确认。
水行政主管部门对经审查不合格的，应当书面说明不批准的理由，责成项目单位或个人按要求修改原水土保持方案报告书（表），并按本办法规定重新审批。
数量上限 · 「不得超过三十日」
-/
def check_6dd2040e348e_17 := ceilingMet 30
theorem rule_6dd2040e348e_17 (actual : Nat) : check_6dd2040e348e_17 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_6dd2040e348e_17 29, check_6dd2040e348e_17 30, check_6dd2040e348e_17 31) = (true, true, false) := by decide

/- 《济南市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858fc21185a
原文
第二十条　烟草专卖行政执法人员执法检查时不得少于两人，并主动出示省级以上烟草专卖行政主管部门签发的检查证件；未出示的，当事人有权拒绝检查。
数量下限 · 「不得少于两人」
-/
def check_9a2180065b06_20 := floorMet 2
theorem rule_9a2180065b06_20 (actual : Nat) : check_9a2180065b06_20 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_9a2180065b06_20 1, check_9a2180065b06_20 2, check_9a2180065b06_20 3) = (false, true, true) := by decide

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文
第四十四条　违反本条例第二十六条规定的，由城管执法部门或者燃气主管部门责令限期改正；逾期不改正的，由城管执法部门对单位可以处十万元以下罚款；对个人可以处一千元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_828f9557fba9_44 := ceilingMet 10000000
theorem rule_828f9557fba9_44 (actual : Nat) : check_828f9557fba9_44 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_828f9557fba9_44 9999999, check_828f9557fba9_44 10000000, check_828f9557fba9_44 10000001) = (true, true, false) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第九条　业主委员会、物业服务人、建设单位以及街道办事处、镇人民政府和居民委员会，依照本条例的规定负有向业主公开信息义务的，应当以书面形式在物业管理区域主要出入口、公示栏、物业服务用房等显著位置公布，或者按照管理规约、业主大会议事规则约定的其他方式公开信息，公开期限不得少于七日，并同时向市物业管理服务信息系统填报有关信息，但是本条例另有规定的从其规定。
数量下限 · 「不得少于七日」
-/
def check_6a0924ef5b6d_9 := floorMet 7
theorem rule_6a0924ef5b6d_9 (actual : Nat) : check_6a0924ef5b6d_9 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_6a0924ef5b6d_9 6, check_6a0924ef5b6d_9 7, check_6a0924ef5b6d_9 8) = (false, true, true) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第二十二条　业主大会会议分为定期会议和临时会议，由业主委员会负责召集。
业主大会定期会议应当按照业主大会议事规则的约定召开，但每年至少召开一次。经百分之二十以上业主联名提议的，所提事项应当一并列入会议议题。
业主委员会应当于业主大会会议召开十五日前公告全体业主，将会议议题及其具体内容、会议召开的形式、时间、地点、表决方式等向全体业主公示，并提前告知物业所在地的居民委员会。
公示期间，业主认为公示内容有违反法律法规的，应当以书面形式实名向业主委员会提出，对确实存在违法内容的，业主委员会应当立即改正。
业主大会会议不得就已公示议题以外的事项进行表决，表决期限不得超过十五日。
业主大会会议涉及业主共同决定事项的，应当将表决票送达至每一位业主。表决按照本条例第十八条、第十九条、第二十条的规定进行。不参加投票业主的投票权数是否计入已表决的多数票数，由临时管理规约或者管理规约规定。
物业服务人应当对召开会议予以协助，并在物业管理区域内提供相应的人力支持。
数量上限 · 「不得超过十五日」
-/
def check_6a0924ef5b6d_22 := ceilingMet 15
theorem rule_6a0924ef5b6d_22 (actual : Nat) : check_6a0924ef5b6d_22 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_6a0924ef5b6d_22 14, check_6a0924ef5b6d_22 15, check_6a0924ef5b6d_22 16) = (true, true, false) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第二十七条　筹备组应当完成下列筹备工作：
（一）向区县住房和城乡建设主管部门核实物业管理区域范围；
（二）确认业主身份、确定业主在首次业主大会会议上的投票权数；
（三）确定召开首次业主大会会议时间、地点、方式和议题；
（四）拟定管理规约、业主大会议事规则、业主委员会工作规则草案；
（五）提出首届业主委员会成员候选人条件、名单和业主委员会选举办法；
（六）首次业主大会会议的其他准备工作。
业主人数比较多的，筹备组应当以幢（楼）、楼栋单元等一定户数为单位，组织业主推选业主代表（单元长）或者招募志愿者，协助筹备组工作。
筹备组决定本条第一款规定的事项应当经筹备组成员过半数表决同意。
对本条第一款规定的内容应当在首次业主大会会议召开十五日前予以公示。业主对公示内容有异议的，筹备组应当在首次业主大会会议召开之前研究处理并作出答复。
过半数 · 「过半数」
-/
def check_6a0924ef5b6d_27 := moreThanHalf
theorem rule_6a0924ef5b6d_27 (total yes : Nat) :
    check_6a0924ef5b6d_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6a0924ef5b6d_27 6 3, check_6a0924ef5b6d_27 6 4, check_6a0924ef5b6d_27 5 3, check_6a0924ef5b6d_27 5 6, check_6a0924ef5b6d_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第三十二条　业主委员会成员每届任期不超过五年，可以连选连任，具体任期由业主大会确定。
数量上限 · 「不超过五年」
-/
def check_6a0924ef5b6d_32 := ceilingMet 5
theorem rule_6a0924ef5b6d_32 (actual : Nat) : check_6a0924ef5b6d_32 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_6a0924ef5b6d_32 4, check_6a0924ef5b6d_32 5, check_6a0924ef5b6d_32 6) = (true, true, false) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第三十四条　业主委员会可以持备案证明和印章刻制证明向公安机关申请刻制业主大会、业主委员会印章和业主委员会财务专用章，并设立银行账户。业主委员会印章和业主委员会财务专用章应当刻制业主委员会的名称、届别和任期终止日期。
业主委员会应当建立印章使用登记制度。业主大会、业主委员会印章由业主委员会保管；需要使用业主大会印章的，附具业主大会决议和参与表决业主的名单信息方为有效；需要使用业主委员会印章的，应当由业主委员会过半数委员签字同意；业主大会议事规则另有规定的从其规定。
业主委员会需要开具发票的，可以向税务部门申请代开发票。
过半数 · 「过半数」
-/
def check_6a0924ef5b6d_34 := moreThanHalf
theorem rule_6a0924ef5b6d_34 (total yes : Nat) :
    check_6a0924ef5b6d_34 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_6a0924ef5b6d_34 6 3, check_6a0924ef5b6d_34 6 4, check_6a0924ef5b6d_34 5 3, check_6a0924ef5b6d_34 5 6, check_6a0924ef5b6d_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第四十三条　临时物业管理委员会由街道办事处、镇人民政府负责组建。临时物业管理委员会成员由居民委员会、建设单位、物业服务人指派的代表以及业主组成，成员人数应当为七人以上的单数，业主人数不得少于总人数的二分之一。建设单位、物业服务人不参加的，不影响临时物业管理委员会的成立。
临时物业管理委员会主任、副主任由街道办事处、镇人民政府在居民委员会代表、业主代表中选定。
街道办事处、镇人民政府应当在临时物业管理委员会成立前，在物业管理区域内公示临时物业管理委员会成员名单，公示时间不得少于七日；业主有异议的，可以向街道办事处、镇人民政府实名提出。
数量下限 · 「不得少于七日」
-/
def check_6a0924ef5b6d_43 := floorMet 7
theorem rule_6a0924ef5b6d_43 (actual : Nat) : check_6a0924ef5b6d_43 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_6a0924ef5b6d_43 6, check_6a0924ef5b6d_43 7, check_6a0924ef5b6d_43 8) = (false, true, true) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第四十四条　临时物业管理委员会的任期不超过两年。任期内应当每年至少组织召开一次业主大会会议，推动设立业主大会并选举产生业主委员会。期满未推动成立业主大会或者选举产生业主委员会的，由街道办事处、镇人民政府重新组建临时物业管理委员会。
临时物业管理委员会任期内，对于需要业主决定共同事项的，由其组织业主依法表决和实施，需要使用印章的，应当使用所在地居民委员会印章。
业主有权监督临时物业管理委员会的工作。
数量上限 · 「不超过两年」
-/
def check_6a0924ef5b6d_44 := ceilingMet 2
theorem rule_6a0924ef5b6d_44 (actual : Nat) : check_6a0924ef5b6d_44 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_6a0924ef5b6d_44 1, check_6a0924ef5b6d_44 2, check_6a0924ef5b6d_44 3) = (true, true, false) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第七十四条　一个物业管理区域应当开立一个业主公共收入账户，不得以个人名义开立业主公共收入账户。
业主委员会应当将业主公共收入单独列账、独立核算，并按季度将收支明细在物业管理区域的显著位置予以公示。公示时间不得少于一个月。业主委员会委托物业服务人、建设单位代为收取的业主公共收入，应当遵守上述规定。
业主公共收入的管理，应当按照《中华人民共和国会计法》等相关规定执行。
数量下限 · 「不得少于一个月」
-/
def check_6a0924ef5b6d_74 := floorMet 1
theorem rule_6a0924ef5b6d_74 (actual : Nat) : check_6a0924ef5b6d_74 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_6a0924ef5b6d_74 0, check_6a0924ef5b6d_74 1, check_6a0924ef5b6d_74 2) = (false, true, true) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第七十五条　住宅物业管理区域内，规划用于停放汽车的车位（库）应当首先满足业主的需要，建设单位应当出售、出租、附赠给本物业管理区域内的业主。车位（库）数量少于或者等于物业管理区域内房屋套数的，一户业主最多购买、租赁或者附赠一个停车位；车位（库）数量超出物业管理区域内房屋套数的，一户业主可以多购买一个或者附赠一个。满足业主需要后仍有空余的，建设单位可以出租给物业管理区域外的其他人，每次租赁期限不得超过六个月。
建设单位应当在商品房销售时，将规划配建的各类车位（库）的数量、位置、面积在车位（库）平面图中予以明确并在销售场所进行公示，在商品房买卖合同中载明。
建设单位将规划配建的车位出售、出租或者附赠给物业管理区域内业主的，应当在商品房买卖合同中注明或者单独签订合同；不动产登记机构应当依法予以登记。
数量上限 · 「不得超过六个月」
-/
def check_6a0924ef5b6d_75 := ceilingMet 6
theorem rule_6a0924ef5b6d_75 (actual : Nat) : check_6a0924ef5b6d_75 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_6a0924ef5b6d_75 5, check_6a0924ef5b6d_75 6, check_6a0924ef5b6d_75 7) = (true, true, false) := by decide

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文
第八十四条　市住房和城乡建设主管部门应当依据省有关规定建立建设单位信用等级评价体系、物业服务人信用等级评价体系，将下列行为纳入评价范围：
（一）违反本条例第二十五条规定，未履行书面报告义务的；
（二）违反本条例第四十八条、第五十二条规定，未办理前期物业服务备案、物业服务合同备案的，
（三）违反本条例第四十九条规定，未履行物业承接查验义务的；
（四）违反本条例第五十四条、第五十六条规定，未履行相关义务的；
（五）违反本条例第五十八条规定，未建立和保存相关档案和资料的；
（六）违反本条例第五十九条规定，未落实安全管理制度的；
（七）违反本条例第六十条规定，未采取应急措施的；
（八）违反法律法规和本条例规定受到相关行政主管部门处罚的；
（九）法律法规规定的侵害业主合法权益的其他行为。
信用等级评价结果由市住房和城乡建设主管部门每季度通过物业管理服务信息系统、门户网站等方式向社会公布，公布时间不得少于一年，并由区县住房和城乡建设主管部门在相关物业管理区域显著位置向全体业主公告，公告时间不得少于三个月。需要选聘物业服务人的，可以将物业服务人的信用等级评价作为参考。
数量下限 · 「不得少于一年」
-/
def check_6a0924ef5b6d_84 := floorMet 1
theorem rule_6a0924ef5b6d_84 (actual : Nat) : check_6a0924ef5b6d_84 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_6a0924ef5b6d_84 0, check_6a0924ef5b6d_84 1, check_6a0924ef5b6d_84 2) = (false, true, true) := by decide

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文
第三十条　生活垃圾分类收集、运输单位，应当遵守下列规定：
（一）配备符合要求的收集、运输设备和作业人员；
（二）按照作业标准和作业规范，在规定时间内分类收集、运输生活垃圾，不得混合收运；
（三）生活垃圾收集、运输车辆应当密闭、整洁、完好，有明显、统一规范的垃圾分类标识；
（四）按时将生活垃圾运输至规定的转运站或者处置场所。厨余垃圾存放时间不得超过十六小时；
（五）及时清理作业场地，保持生活垃圾收集设施和周边环境干净整洁；
（六）禁止在人行道、绿地、休闲区等公共区域临时性堆放、分拣生活垃圾；
（七）禁止在运输过程中沿途丢弃、遗撒生活垃圾；
（八）建立管理台账，记录生活垃圾来源、种类、数量、去向等，并定期向区县城市管理部门报告；
（九）关于生活垃圾收集、运输的其他规定。
数量上限 · 「不得超过十六小时」
-/
def check_5792722dfe78_30 := ceilingMet 16
theorem rule_5792722dfe78_30 (actual : Nat) : check_5792722dfe78_30 actual = true ↔ actual - 16 = 0 :=
  ceiling_excess 16 actual
example : (check_5792722dfe78_30 15, check_5792722dfe78_30 16, check_5792722dfe78_30 17) = (true, true, false) := by decide

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文
第三十五条　电力供应企业实施中止供电，应当遵守下列规定：
（一）因供电设施计划检修的，应当提前七日通知用户或者进行公告；
（二）因供电设施临时检修的，应当提前二十四小时向社会公告并通知重要用户；
（三）因本条例第三十四条第三、四项情形需要中止供电的，应当提前七日通知用户；
（四）采取防范设备重大损失、人身伤害的措施；
（五）不影响其他用户正常用电；
（六）不影响社会公共利益或者社会公共安全。
对高危行业和连续性生产企业中止供电，应当报请所在地电力行政主管部门批准。
因发电、供电系统发生故障的，应当按照有序用电方案确定的限电序位中止供电或者限电。
提前量 · 「提前二十四小时」
-/
def check_65a54c721f6f_35 := leadDifference 24
theorem rule_65a54c721f6f_35 (actual : Nat) : check_65a54c721f6f_35 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_65a54c721f6f_35 23, check_65a54c721f6f_35 24, check_65a54c721f6f_35 25) = (-1, 0, 1) := by decide

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文
第六十七条　违反本条例第三十一条规定，损毁、改装、擅自移动用电计量装置及相关装置的，由电力行政主管部门责令限期改正并赔偿损失；逾期不改正的，处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_65a54c721f6f_67 := ceilingMet 1000000
theorem rule_65a54c721f6f_67 (actual : Nat) : check_65a54c721f6f_67 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_65a54c721f6f_67 999999, check_65a54c721f6f_67 1000000, check_65a54c721f6f_67 1000001) = (true, true, false) := by decide

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文
第十三条　市和县、区国土资源主管部门颁发的采矿许可证的有效期限,最长不得超过三年。采矿许可证期满需要延长采矿年限的,采矿权人应当在有效期届满三十日前到原发证机关办理延续登记手续。
数量上限 · 「最长不得超过三年」
-/
def check_beff04350110_13 := ceilingMet 3
theorem rule_beff04350110_13 (actual : Nat) : check_beff04350110_13 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_beff04350110_13 2, check_beff04350110_13 3, check_beff04350110_13 4) = (true, true, false) := by decide

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文
第二十二条　违反本规定,有下列行为之一的,由县、区国土资源主管部门视情节轻重给予警告、处以一万元以下罚款、吊销采矿许可证的处罚;情节严重,构成犯罪的,依法追究刑事责任:
（一）破坏或移动矿区界桩或地面标志的;
（二）未经批准擅自停采、闭坑的。
罚款上限 · 「一万元以下罚款」
-/
def check_beff04350110_22 := ceilingMet 1000000
theorem rule_beff04350110_22 (actual : Nat) : check_beff04350110_22 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_beff04350110_22 999999, check_beff04350110_22 1000000, check_beff04350110_22 1000001) = (true, true, false) := by decide

/- 《济南市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285827b9177b
原文
第二十六条　高新技术企业每年用于技术开发的经费应当高于销售收入的百分之三;其他企业不低于百分之一。
企业的技术开发经费按照实际发生额计入成本，并按照有关规定享受税收优惠。
比例下限 · 「不低于百分之一」
-/
def check_a73b39daba73_26 := fractionMin 1 100
theorem rule_a73b39daba73_26 (total part : Nat) :
    check_a73b39daba73_26 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 100 * part = 0 :=
  fraction_min_gap 1 100 total part
example : (check_a73b39daba73_26 100 0, check_a73b39daba73_26 100 1, check_a73b39daba73_26 100 2, check_a73b39daba73_26 0 0, check_a73b39daba73_26 100 101) =
    (false, true, true, false, false) := by decide

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文
第十三条　新建、改建、扩建建设项目的绿地率应当符合下列标准：
（一）教育科研、医疗卫生、行政办公、体育、文化设施项目不低于百分之三十五；
（二）城市居住、道路、工业、商业及其他建设项目按照国家标准执行；
（三）建设项目属于兼容用地性质的，按照所含各类别用地比例的加权平均值确定。
在历史文化街区和优秀历史建筑保护范围内进行建设活动，不得减少原有的绿地面积。
自然资源和规划主管部门应当将绿地率纳入规划条件，作为核发建设工程规划许可证的依据。
比例下限 · 「不低于百分之三十五」
-/
def check_d875caf8823f_13 := fractionMin 35 100
theorem rule_d875caf8823f_13 (total part : Nat) :
    check_d875caf8823f_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_d875caf8823f_13 100 34, check_d875caf8823f_13 100 35, check_d875caf8823f_13 100 36, check_d875caf8823f_13 0 0, check_d875caf8823f_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文
第三十七条　临时占用城市绿地的期限不得超过两年。确需延期的，应当在期满前三十日申请办理延期手续。延期不得超过两次，每次延期不得超过一年。占用期满，建设单位应当恢复原状并退还。
经批准临时占用城市绿地的，绿化补偿按照国家和省有关规定办理。
数量上限 · 「不得超过两年」
-/
def check_d875caf8823f_37 := ceilingMet 2
theorem rule_d875caf8823f_37 (actual : Nat) : check_d875caf8823f_37 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_d875caf8823f_37 1, check_d875caf8823f_37 2, check_d875caf8823f_37 3) = (true, true, false) := by decide

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文
第二十一条　鉴定机构应当根据申请鉴定人数和行业、工种，按照下列规定组成职业（工种）考评组：
（一）考评人员人数不少于五人，并指定其中一人为考评组长。
（二）每次组成考评组时，应轮换部分考评人员，轮换的人数不得少于考评组总人数的三分之一。考评人员在同一鉴定机构内连续从事考评工作，不应超过三次。
（三）申请鉴定人员与考评人员有近亲属及其他利害关系的，考评人员应当回避。
组织、实施培训的单位及其职工，不得参加其所培训学员的鉴定工作。
数量下限 · 「不少于五人」
-/
def check_55e8a2cee520_21 := floorMet 5
theorem rule_55e8a2cee520_21 (actual : Nat) : check_55e8a2cee520_21 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_55e8a2cee520_21 4, check_55e8a2cee520_21 5, check_55e8a2cee520_21 6) = (false, true, true) := by decide

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文
第三十七条　在道路上作业的市政公用、城管、城市园林绿化等单位的车辆及人员，应当遵守下列规定：
（一）每日七时至九时、十七时至十九时交通高峰时段不得作业，但应急、抢修等情形除外；
（二）在车行道作业时，应当开启危险报警闪光灯；停车作业时，白天在来车方向不少于五十米、夜间不少于一百米的地点设置反光的安全警示标志；
（三）作业人员按照规定穿戴反光服饰。
数量下限 · 「不少于五十米」
-/
def check_4e3e1f2a03cc_37 := floorMet 50
theorem rule_4e3e1f2a03cc_37 (actual : Nat) : check_4e3e1f2a03cc_37 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_4e3e1f2a03cc_37 49, check_4e3e1f2a03cc_37 50, check_4e3e1f2a03cc_37 51) = (false, true, true) := by decide

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文
第四十条　乘坐家庭乘用车时，未满十周岁未成年人应当坐后排座椅，未满四周岁儿童应当使用儿童安全座椅。
未满周岁 · 「未满十周岁」
-/
def check_4e3e1f2a03cc_40 := younger 10
theorem rule_4e3e1f2a03cc_40 (actual : Nat) : check_4e3e1f2a03cc_40 actual = true ↔ 0 < 10 - actual :=
  younger_gap 10 actual
example : (check_4e3e1f2a03cc_40 9, check_4e3e1f2a03cc_40 10, check_4e3e1f2a03cc_40 11) = (true, false, false) := by decide

end LocalLaw.Supplement
