import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文
第十四条　违反本办法，侵占中小学校教学用地的，由市、县（市）土地行政管理部门责令限期退出，并可处每平方米30元以下的罚款。
罚款上限 · 「30元以下的罚款」
-/
def check_22dbd4157278_14 := ceilingMet 3000
theorem rule_22dbd4157278_14 (actual : Nat) : check_22dbd4157278_14 actual = true ↔ actual - 3000 = 0 :=
  ceiling_excess 3000 actual
example : (check_22dbd4157278_14 2999, check_22dbd4157278_14 3000, check_22dbd4157278_14 3001) = (true, true, false) := by decide

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文
第二十条　单位应当按时、足额为职工缴存住房公积金，不得逾期缴存或者少缴。
缴存住房公积金确有困难的单位，经本单位职工代表大会或者工会讨论通过，由市住房公积金管理中心审核，报太原住房公积金管理委员会批准后，可以降低缴存比例或者缓缴。待单位经济效益好转后，再提高缴存比例或者补缴缓缴。
前款所称确有困难的单位，是指具有下列情形之一：
（一）处于停产半停产状态的；
（二）发生严重亏损的；
（三）其他确有困难的情形。
单位降低缴存比例或者缓缴住房公积金的期限不得超过一年。超过一年，需要继续降低比例或者缓缴的，应当重新办理申请手续。
经批准缓缴住房公积金的单位，职工调出、退休、死亡、终止或者解除劳动合同的，单位应当补缴所欠部分。
数量上限 · 「不得超过一年」
-/
def check_9910a0d76cfa_20 := ceilingMet 1
theorem rule_9910a0d76cfa_20 (actual : Nat) : check_9910a0d76cfa_20 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_9910a0d76cfa_20 0, check_9910a0d76cfa_20 1, check_9910a0d76cfa_20 2) = (true, true, false) := by decide

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文
第二十二条　公共体育场地设施应当根据其功能、特点向公众开放，每周累计开放时间不得少于五十六小时；法定节假日和学校寒暑假期间，延长开放时间。公共体育场地设施因维修等原因需要暂时停止开放的，应当提前七日告知公众。
公共体育场地设施向社会开放，不需要增加投入或者提供专门服务的，应当免费；需要增加投入或者提供专门服务的，可以根据运营成本，适当收取费用。收费项目和标准应当依法批准。
数量下限 · 「不得少于五十六小时」
-/
def check_c7284fbcbe79_22 := floorMet 56
theorem rule_c7284fbcbe79_22 (actual : Nat) : check_c7284fbcbe79_22 actual = true ↔ 56 - actual = 0 :=
  floor_gap 56 actual
example : (check_c7284fbcbe79_22 55, check_c7284fbcbe79_22 56, check_c7284fbcbe79_22 57) = (false, true, true) := by decide

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文
第五十六条　违反本条例规定，学校有下列行为之一的，由市、县（市、区）人民政府教育行政部门责令改正；对负有责任的领导人员和直接责任人员依法给予处分：
（一）未按照国家有关规定开齐开足体育课的；
（二）未保障学生在校期间每天参加不少于一小时体育锻炼的；
（三）随意占用、挪用学校体育场地设施的。
数量下限 · 「不少于一小时」
-/
def check_c7284fbcbe79_56 := floorMet 1
theorem rule_c7284fbcbe79_56 (actual : Nat) : check_c7284fbcbe79_56 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_c7284fbcbe79_56 0, check_c7284fbcbe79_56 1, check_c7284fbcbe79_56 2) = (false, true, true) := by decide

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文
第十七条　公共体育设施管理单位不得将设施的主体部分用于非体育活动。但是，因举办公益性活动或者大型文化活动等特殊情况临时出租的除外。临时出租时间一般不得超过10日，租用期满，租用者应当恢复原状，不得影响该设施的功能、用途。
数量上限 · 「不得超过10日」
-/
def check_4d6bf2d4a39f_17 := ceilingMet 10
theorem rule_4d6bf2d4a39f_17 (actual : Nat) : check_4d6bf2d4a39f_17 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_4d6bf2d4a39f_17 9, check_4d6bf2d4a39f_17 10, check_4d6bf2d4a39f_17 11) = (true, true, false) := by decide

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文
第二十四条　公共体育设施的管理单位有下列情形之一的，由体育行政主管部门责令限期改正，没收违法所得，违法所得5000元以上的，并处违法所得2倍以上5倍以下的罚款；没有违法所得或者违法所得5000元以下的，可以处1万元以下的罚款：
（一）开展与公共体育设施功能、用途不相适应的服务活动的；
（二）违反本办法规定出租公共体育设施的。
倍数罚款 · 「2倍以上5倍以下的罚款」
-/
def check_4d6bf2d4a39f_24 := scaledBand 2 5
theorem rule_4d6bf2d4a39f_24 (base paid : Nat) :
    check_4d6bf2d4a39f_24 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_4d6bf2d4a39f_24 101 201, check_4d6bf2d4a39f_24 101 202, check_4d6bf2d4a39f_24 101 505, check_4d6bf2d4a39f_24 101 506, check_4d6bf2d4a39f_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文
第十条　城市各级各类公园应当布局合理，分布均匀，服务半径一般不超过500米。
新建公园应当优先选择历史文化遗址、遗迹及其他具有纪念意义的区域地点。
新建居住区应当根据居住人口规模建设社区公园，并按照居住组团不少于每人0.5平方米、居住小区（含组团）不少于每人1平方米、居住区（含小区与组团）不少于每人1.5平方米的标准进行规划、建设。
旧城改造区建设社区公园面积可酌情降低，但不得低于相应标准的50%。
城市道路和河道两侧，有条件的应当结合周边环境建设公园。
数量上限 · 「不超过500米」
-/
def check_22daefde6d10_10 := ceilingMet 500
theorem rule_22daefde6d10_10 (actual : Nat) : check_22daefde6d10_10 actual = true ↔ actual - 500 = 0 :=
  ceiling_excess 500 actual
example : (check_22daefde6d10_10 499, check_22daefde6d10_10 500, check_22daefde6d10_10 501) = (true, true, false) := by decide

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文
第二十五条　规划行政主管部门应当会同园林行政主管部门划定公园周边控制范围，综合公园、专类公园的周边控制范围不得少于100米。
公园周边的建（构）筑物的高度、轮廓、色彩等应当与公园景观相协调。
数量下限 · 「不得少于100米」
-/
def check_22daefde6d10_25 := floorMet 100
theorem rule_22daefde6d10_25 (actual : Nat) : check_22daefde6d10_25 actual = true ↔ 100 - actual = 0 :=
  floor_gap 100 actual
example : (check_22daefde6d10_25 99, check_22daefde6d10_25 100, check_22daefde6d10_25 101) = (false, true, true) := by decide

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文
第六十条　违反本条例规定，养老服务设施的经营管理者擅自改变养老服务设施使用性质的，由民政部门责令改正，退还补贴资金等有关补助费用，处以三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_b05487710c02_60 := ceilingMet 3000000
theorem rule_b05487710c02_60 (actual : Nat) : check_b05487710c02_60 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_b05487710c02_60 2999999, check_b05487710c02_60 3000000, check_b05487710c02_60 3000001) = (true, true, false) := by decide

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文
第六十二条　违反本条例规定，养老机构名称、法定代表人或者主要负责人、服务范围等事项发生变更，未办理变更手续的，由实施许可的民政部门责令限期改正；逾期不改正的，处以三万元以下罚款。
罚款上限 · 「三万元以下罚款」
-/
def check_b05487710c02_62 := ceilingMet 3000000
theorem rule_b05487710c02_62 (actual : Nat) : check_b05487710c02_62 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_b05487710c02_62 2999999, check_b05487710c02_62 3000000, check_b05487710c02_62 3000001) = (true, true, false) := by decide

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文
第十四条　农民专业合作社成员大会是本社的权力机构。成员大会每年召开不少于两次。成员大会出席人数应当达到成员总数的三分之二以上。
农民专业合作社设立理事会、监事会的，应当按照章程规定召开理事会、监事会会议。
数量下限 · 「不少于两次」
-/
def check_e843eefbe43f_14 := floorMet 2
theorem rule_e843eefbe43f_14 (actual : Nat) : check_e843eefbe43f_14 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e843eefbe43f_14 1, check_e843eefbe43f_14 2, check_e843eefbe43f_14 3) = (false, true, true) := by decide

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文
第十七条　农民专业合作社在弥补亏损、提取公积金后的当年盈余，为农民专业合作社的可分配盈余。
农民专业合作社应当将可分配盈余按成员与本社的交易量（额）比例返还给成员，返还比例不得低于百分之六十。
可分配盈余按照前款规定返还后的剩余部分，以成员账户中记载的出资额和公积金份额，以及本社接受政府财政直接补助和他人捐赠形成的财产平均量化到成员的份额，按比例分配给成员。
年度盈余的具体分配办法，按照章程规定或者经成员大会决议确定。
比例下限 · 「不得低于百分之六十」
-/
def check_e843eefbe43f_17 := fractionMin 60 100
theorem rule_e843eefbe43f_17 (total part : Nat) :
    check_e843eefbe43f_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 60 * total - 100 * part = 0 :=
  fraction_min_gap 60 100 total part
example : (check_e843eefbe43f_17 100 59, check_e843eefbe43f_17 100 60, check_e843eefbe43f_17 100 61, check_e843eefbe43f_17 0 0, check_e843eefbe43f_17 100 101) =
    (false, true, true, false, false) := by decide

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文
第十一条　出售或者运输动物、动物产品的，货主应当提前三天向所在地动物卫生监督机构申报检疫。收购贩运单位或者个人代为申报的，应当出具委托书。
屠宰动物的，应当提前六小时向所在地动物卫生监督机构申报检疫；急宰动物的，可以随时申报。
提前量 · 「提前三天」
-/
def check_6db6170ec30e_11 := leadDifference 3
theorem rule_6db6170ec30e_11 (actual : Nat) : check_6db6170ec30e_11 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_6db6170ec30e_11 2, check_6db6170ec30e_11 3, check_6db6170ec30e_11 4) = (-1, 0, 1) := by decide

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文
第二十四条　官方兽医应当填写屠宰检疫记录，回收进入屠宰加工场所动物所附具的动物检疫合格证明，动物检疫合格证明保存期限不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_6db6170ec30e_24 := floorMet 1
theorem rule_6db6170ec30e_24 (actual : Nat) : check_6db6170ec30e_24 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_6db6170ec30e_24 0, check_6db6170ec30e_24 1, check_6db6170ec30e_24 2) = (false, true, true) := by decide

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文
第三十一条　从事动物运输的单位、个人以及车辆，应当向所在地县（市、区）人民政府农业农村主管部门备案。
从事动物运输的单位、个人应当建立动物运输台账，详细记录检疫证明编号、动物名称、数量、联系人、电话、启运地点、到达地点、行程路线以及运输过程中染疫、病死、死因不明等信息。运输车辆应当配备车辆定位跟踪系统。相关信息记录保存期限不得少于六个月。
货主或者承运人应当按照动物检疫合格证明填写的目的地运输，中途不得转运、销售、更换动物和动物产品。
数量下限 · 「不得少于六个月」
-/
def check_6db6170ec30e_31 := floorMet 6
theorem rule_6db6170ec30e_31 (actual : Nat) : check_6db6170ec30e_31 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_6db6170ec30e_31 5, check_6db6170ec30e_31 6, check_6db6170ec30e_31 7) = (false, true, true) := by decide

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文
第十六条　历史文化名城保护实行保护名录制度。经国务院、省人民政府批准或者确定公布的保护对象，直接列入保护名录。
其他拟由市人民政府确定的保护对象，市住房和城乡建设主管部门应当会同市文物主管部门根据普查情况，提出初步意见，征求有关部门意见、组织专家论证，依据有关认定标准，提出保护名录初选名单并向社会公示。公示时间不得少于三十日，必要时可以举行听证。
公示期结束后，市住房和城乡建设主管部门应当会同市文物主管部门将保护名录初选名单、征求意见情况、专家论证意见和公示结果按照相关程序报市人民政府批准、公布。
任何单位和个人可以向所在地县（市、区）人民政府推荐保护对象。
数量下限 · 「不得少于三十日」
-/
def check_0484d56bea63_16 := floorMet 30
theorem rule_0484d56bea63_16 (actual : Nat) : check_0484d56bea63_16 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0484d56bea63_16 29, check_0484d56bea63_16 30, check_0484d56bea63_16 31) = (false, true, true) := by decide

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文
第二十三条　组织编制机关应当在报送审批前依法将保护规划草案向社会公示，充分征求有关部门、专家和公众意见，公示时间不得少于三十日，必要时可以举行听证。
编制历史文化名镇、名村保护规划和传统村落保护发展规划除符合前款规定外，还应当征求所在地乡（镇）人民政府、街道办事处的意见。编制历史文化名村保护规划和传统村落保护发展规划，还应当征求所在地村（居）民委员会的意见。
历史文化名城、名镇、名村保护规划，传统村落保护发展规划和历史文化街区保护规划依法按照国家和省有关规定审批备案，历史建筑保护规划由市人民政府审批，并按照规定程序备案。
依法批准公布的历史文化名城、名镇、名村保护规划，传统村落保护发展规划和历史文化街区、历史建筑保护规划不得擅自修改，确需修改保护规划的，依法按照国家、省有关规定执行。
数量下限 · 「不得少于三十日」
-/
def check_0484d56bea63_23 := floorMet 30
theorem rule_0484d56bea63_23 (actual : Nat) : check_0484d56bea63_23 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_0484d56bea63_23 29, check_0484d56bea63_23 30, check_0484d56bea63_23 31) = (false, true, true) := by decide

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文
第三十八条　违反本条例规定，假冒他人专利生产新型墙体材料的，除依法承担民事责任外，由专利管理部门责令改正并予公告，没收违法所得，可处违法所得四倍以下的罚款；没有违法所得的，可处二十万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「二十万元以下的罚款」
-/
def check_fa05841297a5_38 := ceilingMet 20000000
theorem rule_fa05841297a5_38 (actual : Nat) : check_fa05841297a5_38 actual = true ↔ actual - 20000000 = 0 :=
  ceiling_excess 20000000 actual
example : (check_fa05841297a5_38 19999999, check_fa05841297a5_38 20000000, check_fa05841297a5_38 20000001) = (true, true, false) := by decide

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文
第二十八条　违反本条例第二十四条第（一）项规定的，由古树名木行政主管部门责令停止违法行为，赔偿损失，并按照下列规定予以处罚：
（一）导致古树名木死亡的，处评估价值五倍以上十倍以下罚款；
（二）擅自移植古树名木的，处评估价值三倍以上五倍以下罚款。
倍数罚款 · 「五倍以上十倍以下罚款」
-/
def check_0b4e1c458090_28 := scaledBand 5 10
theorem rule_0b4e1c458090_28 (base paid : Nat) :
    check_0b4e1c458090_28 base paid = true ↔ 0 < base ∧ 5 * base ≤ paid ∧
      paid - 5 * base ≤ 5 * base :=
  scaled_offset 5 10 base paid (by decide)
example : (check_0b4e1c458090_28 101 504, check_0b4e1c458090_28 101 505, check_0b4e1c458090_28 101 1010, check_0b4e1c458090_28 101 1011, check_0b4e1c458090_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文
第十五条　市城乡建设各专业主管部门形成的城乡建设档案，以及其他单位形成的具有保存价值的城乡建设档案，应当全部向市城乡建设档案管理机构移交。城乡建设档案在本单位保管期限不超过五年。
县（市）城乡建设档案管理机构应当在每年三月三十一日前，向市城乡建设档案管理机构报送上年度城乡建设档案电子文件。
数量上限 · 「不超过五年」
-/
def check_3241ce50f9c9_15 := ceilingMet 5
theorem rule_3241ce50f9c9_15 (actual : Nat) : check_3241ce50f9c9_15 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_3241ce50f9c9_15 4, check_3241ce50f9c9_15 5, check_3241ce50f9c9_15 6) = (true, true, false) := by decide

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文
第二十三条　城市公共供水企业和自建设施对外供水企业，应当保持不间断供水。由于工程施工、设备维修等原因确需暂停供水的，应当经城市供水主管部门批准并提前二十四小时通知用户；因发生灾害或者紧急事故，不能提前通知的，应当在抢修的同时通知用户，并报告城市供水主管部门。
提前量 · 「提前二十四小时」
-/
def check_ab59f7882512_23 := leadDifference 24
theorem rule_ab59f7882512_23 (actual : Nat) : check_ab59f7882512_23 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_ab59f7882512_23 23, check_ab59f7882512_23 24, check_ab59f7882512_23 25) = (-1, 0, 1) := by decide

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文
第四十一条　违反本条例规定，热源单位未按合同约定提供足够的热量造成热用户室温不达标的，由供热行政主管部门责令限期改正，并可处以供热单位应退还热用户热费的一倍以上三倍以下的罚款。给供热单位造成损失的，热源单位应当给予供热单位赔偿，赔偿金额按计费面积和时间等实际损失计算。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_0d7fe684ef23_41 := scaledBand 1 3
theorem rule_0d7fe684ef23_41 (base paid : Nat) :
    check_0d7fe684ef23_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_0d7fe684ef23_41 101 100, check_0d7fe684ef23_41 101 101, check_0d7fe684ef23_41 101 303, check_0d7fe684ef23_41 101 304, check_0d7fe684ef23_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文
第四十五条　违反本条例规定，设计、施工、监理单位超越本单位资质等级承揽工程的，由市城市排水主管部门责令停止违法行为，对设计或者监理单位处以合同约定的设计费或者监理酬金1倍以上2倍以下的罚款，对施工单位处以工程合同价款2％以上4％以下的罚款,可以责令停业整顿,降低资质等级;情节严重的,吊销资质证书;有违法所得的,予以没收。
倍数罚款 · 「1倍以上2倍以下的罚款」
-/
def check_67c417e9b154_45 := scaledBand 1 2
theorem rule_67c417e9b154_45 (base paid : Nat) :
    check_67c417e9b154_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_67c417e9b154_45 101 100, check_67c417e9b154_45 101 101, check_67c417e9b154_45 101 202, check_67c417e9b154_45 101 203, check_67c417e9b154_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文
第三十六条　违反本条例规定，未经批准擅自在城市桥梁上架设各类管线、设置广告牌或者其他挂浮物的，由城市桥梁管理机构责令停止施工，限期改正，并可处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_51625aff058f_36 := ceilingMet 2000000
theorem rule_51625aff058f_36 (actual : Nat) : check_51625aff058f_36 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_51625aff058f_36 1999999, check_51625aff058f_36 2000000, check_51625aff058f_36 2000001) = (true, true, false) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文
第十五条　新建、改建、扩建各类城市建设项目的绿化用地标准应当按照下列规定执行：
（一）居住区、学校、医院、休（疗）养院、机关团体、公共文化活动场所、部队等单位绿地不低于其总占地面积的百分之三十五；
（二）城市景观道路绿地面积占道路比率不低于百分之四十；红线宽度大于五十米的道路绿地面积占道路比率不低于百分之三十；红线宽度在四十至五十米的道路绿地面积占道路比率不低于百分之二十五；红线宽度小于四十米的道路绿地面积占道路比率不低于百分之二十；河道两岸绿地宽度单侧不低于十二米；
（三）商业中心、交通枢纽绿地不低于其总占地面积的百分之二十五；
（四）产生有毒有害气体以及污染物的单位绿地不低于其总占地面积的百分之三十，并根据国家标准设立不少于五十米的防护林带；
（五）城市道路林荫路推广率不低于百分之八十五。
城中村、棚户区等涉及旧城区改造的新建工程配套绿地面积，按照前款各项规定的指标可以降低百分之五。
数量下限 · 「不低于十二米」
-/
def check_c2ddfae5d921_15 := floorMet 12
theorem rule_c2ddfae5d921_15 (actual : Nat) : check_c2ddfae5d921_15 actual = true ↔ 12 - actual = 0 :=
  floor_gap 12 actual
example : (check_c2ddfae5d921_15 11, check_c2ddfae5d921_15 12, check_c2ddfae5d921_15 13) = (false, true, true) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文
第二十四条　新建、改建、扩建各种管线应当遵守下列规定：
（一）地下管线外缘与行道树树干外缘的水平距离不小于零点九五米；
（二）架设电杆、设置消防设备等，与树干外缘的水平距离不小于一点五米；
（三）既有树木上方建设架空电力线路的，应当保持安全距离，高压输电线距树木的高度不得少于九米；既有架空电力线路下方进行绿化的，种植自然生长最终高度符合电力设施安全保护距离的植物；
（四）其他新建架空线的高度以及已建成的地上地下设施未达到前项规定的，应当统筹兼顾，按照国土空间规划的要求，制定保护措施。
管线架设先于城市树木种植的，由城市绿化主管部门负责修剪；管线架设晚于城市树木种植的，由管线管理单位负责修剪。
数量下限 · 「不得少于九米」
-/
def check_c2ddfae5d921_24 := floorMet 9
theorem rule_c2ddfae5d921_24 (actual : Nat) : check_c2ddfae5d921_24 actual = true ↔ 9 - actual = 0 :=
  floor_gap 9 actual
example : (check_c2ddfae5d921_24 8, check_c2ddfae5d921_24 9, check_c2ddfae5d921_24 10) = (false, true, true) := by decide

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文
第三十五条　任何单位和个人不得擅自占用城市绿化用地；占用的城市绿化用地，应当限期归还。
因建设或者其他特殊需要临时占用城市绿化用地的，经城市绿化主管部门同意，并按照有关规定办理临时用地手续。临时占用城市绿化用地不得超过两年。临时占用绿地期满后，占用人应当按照原设计恢复绿地。
临时占用城市绿化用地的，应当补偿；造成损失的，应当承担赔偿责任。
临时占用城市绿化用地的具体办法由市人民政府制定。
数量上限 · 「不得超过两年」
-/
def check_c2ddfae5d921_35 := ceilingMet 2
theorem rule_c2ddfae5d921_35 (actual : Nat) : check_c2ddfae5d921_35 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_c2ddfae5d921_35 1, check_c2ddfae5d921_35 2, check_c2ddfae5d921_35 3) = (true, true, false) := by decide

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文
第二十二条　建设单位取得建设用地规划许可证后应当在十二个月内办结用地手续；因特殊情况确需延期的，应当经规划主管部门批准，延长期限不超过六个月。
数量上限 · 「不超过六个月」
-/
def check_177735afc76c_22 := ceilingMet 6
theorem rule_177735afc76c_22 (actual : Nat) : check_177735afc76c_22 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_177735afc76c_22 5, check_177735afc76c_22 6, check_177735afc76c_22 7) = (true, true, false) := by decide

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文
第三十一条　在城市规划区内进行建设需临时用地的单位，应当向规划主管部门申请办理临时建设用地规划许可证。
临时用地应当按照规划主管部门批准的用途使用，不得改作他用或者转让，不得建造永久性建筑物、构筑物和其他设施。临时用地期限为一年，确需延期的，应当办理延期手续，延期不超过一年。
临时用地使用期间因城市建设需要，由使用者负责拆除一切临时设施。
数量上限 · 「不超过一年」
-/
def check_177735afc76c_31 := ceilingMet 1
theorem rule_177735afc76c_31 (actual : Nat) : check_177735afc76c_31 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_177735afc76c_31 0, check_177735afc76c_31 1, check_177735afc76c_31 2) = (true, true, false) := by decide

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文
第三十九条　严格控制临时建设的审批。确需进行临时建设的，应当向规划主管部门申报领取临时建设工程规划许可证。
临时建设工程按建设工程规划许可证批准程序审批。临时性房屋的层数不得超过一层，高度不得超过四米。临时建设工程使用期限不得超过两年。
临时建设工程使用期间遇城市建设需要或者使用期满后，由建设单位或者个人自行无条件拆除。
临时建设使用性质不得擅自改变，其建筑物、构筑物或者其他设施不得进行出租、转让、交换、买卖、赠与。
数量上限 · 「不得超过四米」
-/
def check_177735afc76c_39 := ceilingMet 4
theorem rule_177735afc76c_39 (actual : Nat) : check_177735afc76c_39 actual = true ↔ actual - 4 = 0 :=
  ceiling_excess 4 actual
example : (check_177735afc76c_39 3, check_177735afc76c_39 4, check_177735afc76c_39 5) = (true, true, false) := by decide

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文
第二十三条　违反本条例第九条规定，盗伐天然林林木的，依法赔偿损失；由林业行政主管部门或者有关部门责令补种盗伐株数十倍的树木，没收盗伐的林木或者变卖所得，并处盗伐林木价值三倍以上十倍以下的罚款。
滥伐天然林林木的，由林业行政主管部门责令补种滥伐株数五倍的树木，并处滥伐林木价值二倍以上五倍以下的罚款。
盗伐、滥伐天然林林木，构成犯罪的，依法追究刑事责任。
倍数罚款 · 「三倍以上十倍以下的罚款」
-/
def check_66330a78c297_23 := scaledBand 3 10
theorem rule_66330a78c297_23 (base paid : Nat) :
    check_66330a78c297_23 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 7 * base :=
  scaled_offset 3 10 base paid (by decide)
example : (check_66330a78c297_23 101 302, check_66330a78c297_23 101 303, check_66330a78c297_23 101 1010, check_66330a78c297_23 101 1011, check_66330a78c297_23 0 0) =
    (false, true, true, false, false) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第十一条　本市客运出租汽车经营权实行以服务质量、安全运营、有期限使用为主要条件的许可制度。
客运出租汽车经营权使用期限不超过八年，经营权使用期限届满由市、县（市）人民政府收回并重新组织许可。
数量上限 · 「不超过八年」
-/
def check_3d90e3285a65_11 := ceilingMet 8
theorem rule_3d90e3285a65_11 (actual : Nat) : check_3d90e3285a65_11 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_3d90e3285a65_11 7, check_3d90e3285a65_11 8, check_3d90e3285a65_11 9) = (true, true, false) := by decide

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文
第十九条　客运出租汽车经营者停业的，应当提前十日报客运出租汽车管理机构批准，并按规定办理相关手续后，方可停业。
提前量 · 「提前十日」
-/
def check_3d90e3285a65_19 := leadDifference 10
theorem rule_3d90e3285a65_19 (actual : Nat) : check_3d90e3285a65_19 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_3d90e3285a65_19 9, check_3d90e3285a65_19 10, check_3d90e3285a65_19 11) = (-1, 0, 1) := by decide

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文
第五十六条　违反本办法规定，不符合城市容貌标准、环境卫生标准的建筑物或者设施，由市容环境卫生主管部门会同城乡规划主管部门，责令有关单位和个人限期改造或者拆除；逾期未改造或者未拆除的，经县级以上人民政府批准，由市容环境卫生主管部门或者城乡规划主管部门组织强制拆除，可并处一万元以下的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_978e1ca95937_56 := ceilingMet 1000000
theorem rule_978e1ca95937_56 (actual : Nat) : check_978e1ca95937_56 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_978e1ca95937_56 999999, check_978e1ca95937_56 1000000, check_978e1ca95937_56 1000001) = (true, true, false) := by decide

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文
第十九条　违反本条例第十条规定，擅自移动或者损毁、拆除晋祠保护标志的，由市文物行政管理部门给予警告，可以并处200元以下的罚款。
罚款上限 · 「200元以下的罚款」
-/
def check_b1be7eda5f05_19 := ceilingMet 20000
theorem rule_b1be7eda5f05_19 (actual : Nat) : check_b1be7eda5f05_19 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_b1be7eda5f05_19 19999, check_b1be7eda5f05_19 20000, check_b1be7eda5f05_19 20001) = (true, true, false) := by decide

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文
第四十四条　残疾人凭残疾人证，享受以下优惠待遇：
（一）安装有线电视，申请地点与户籍所在地一致的，免缴初装费，减免百分之五十的基本收视维护费；
（二）享受低保的残疾人家庭安装燃气管道、开通互联网，申请地点与户籍所在地一致的，减免百分之五十的初装费、安装费；
（三）在各级各类医疗机构就诊免普通挂号费和普通门诊诊疗费，属于经济困难残疾人的，凭低保证明，享受济困门诊、济困病房等优惠；
（四）下肢残疾人代步车免费使用公共停车场、残疾人专用停车泊位；
（五）凭办理的公交助残乘车卡可免费乘坐市内公共交通工具，其随身必备的辅助器具，准予免费携带；
（六）在进入收费的文化、体育和娱乐场所时优先购票；
（七）享受低保的残疾人家庭免交城市垃圾处理费；
（八）享受低保的残疾人家庭取暖费减免不低于百分之三十；
（九）盲人读物普通邮件免费寄送；
（十）其他优惠待遇。
比例下限 · 「不低于百分之三十」
-/
def check_5adcd3d18e69_44 := fractionMin 30 100
theorem rule_5adcd3d18e69_44 (total part : Nat) :
    check_5adcd3d18e69_44 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_5adcd3d18e69_44 100 29, check_5adcd3d18e69_44 100 30, check_5adcd3d18e69_44 100 31, check_5adcd3d18e69_44 0 0, check_5adcd3d18e69_44 100 101) =
    (false, true, true, false, false) := by decide

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文
第八条　在实行火葬的地区内死亡的人员，应当由殡仪馆收运暂放。医院或者亲属一般应当在死者死亡后立即通知殡仪馆拉运尸体。殡仪车应当按通知的时间、地点及时拉运。尸体暂放时间一般不得超过七日。
在公共场所停放尸体或者因停放尸体影响他人正常生活、工作秩序，不听劝阻的，由公安机关按照《中华人民共和国治安管理处罚法》的有关规定作出处罚决定。
数量上限 · 「不得超过七日」
-/
def check_da2ff37411b1_8 := ceilingMet 7
theorem rule_da2ff37411b1_8 (actual : Nat) : check_da2ff37411b1_8 actual = true ↔ actual - 7 = 0 :=
  ceiling_excess 7 actual
example : (check_da2ff37411b1_8 6, check_da2ff37411b1_8 7, check_da2ff37411b1_8 8) = (true, true, false) := by decide

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文
第二十六条　未经批准，擅自兴建殡仪馆、火葬场、殡仪服务站、骨灰堂、经营性公墓、告别厅等殡葬设施或者擅自从事经营性殡仪服务业务的，由民政部门会同住建、国土行政管理部门予以取缔，责令恢复原状，停止违法活动，没收违法所得，并处违法所得1倍以上3倍以下罚款。
公益性公墓、乡（镇）骨灰堂对外经营的，由民政主管部门责令停止经营，没收违法所得。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_da2ff37411b1_26 := scaledBand 1 3
theorem rule_da2ff37411b1_26 (base paid : Nat) :
    check_da2ff37411b1_26 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_da2ff37411b1_26 101 100, check_da2ff37411b1_26 101 101, check_da2ff37411b1_26 101 303, check_da2ff37411b1_26 101 304, check_da2ff37411b1_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文
第十七条　流动人口在本市居住登记半年以上，符合有合法稳定就业、合法稳定住所、连续就读条件之一的，可以申领居住证。
未满16周岁的未成年人和行动不便的老年人、残疾人等，可以由其监护人、近亲属代为申领居住证。监护人、近亲属代为办理的，应当提供委托人、代办人的合法有效身份证件。
未满周岁 · 「未满16周岁」
-/
def check_66864027d765_17 := younger 16
theorem rule_66864027d765_17 (actual : Nat) : check_66864027d765_17 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_66864027d765_17 15, check_66864027d765_17 16, check_66864027d765_17 17) = (true, false, false) := by decide

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文
第三十八条　有下列行为之一的，由公安机关给予警告、责令改正，处二百元以下罚款；有违法所得的，没收违法所得：
（一）使用虚假证明材料骗领居住证；
（二）出租、出借、转让居住证；
（三）非法扣押他人居住证。
罚款上限 · 「二百元以下罚款」
-/
def check_66864027d765_38 := ceilingMet 20000
theorem rule_66864027d765_38 (actual : Nat) : check_66864027d765_38 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_66864027d765_38 19999, check_66864027d765_38 20000, check_66864027d765_38 20001) = (true, true, false) := by decide

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文
第三十条　生活垃圾运输单位应当遵守下列规定：
（一）根据生活垃圾类别、运输量、作业时间等，配备相应的运输设备和作业人员；
（二）按照规定的时间、频次、路线和要求分类运输，不得沿途丢弃、遗撒生活垃圾；
（三）运输车辆具有清晰标志，保持密闭整洁并具有防异味扩散、防遗撒、防渗沥液滴漏等功能；
（四）及时清运中转站的生活垃圾，生活垃圾在中转站存放时间不得超过二十四小时；
（五）及时清理作业过程中产生的废渣、废水，保持转运设施和周边环境整洁；
（六）运输有害垃圾应当遵守国家有关危险废物转移和危险货物运输管理的相关规定；
（七）其他应当遵守的规定。
数量上限 · 「不得超过二十四小时」
-/
def check_785c70d9d9af_30 := ceilingMet 24
theorem rule_785c70d9d9af_30 (actual : Nat) : check_785c70d9d9af_30 actual = true ↔ actual - 24 = 0 :=
  ceiling_excess 24 actual
example : (check_785c70d9d9af_30 23, check_785c70d9d9af_30 24, check_785c70d9d9af_30 25) = (true, true, false) := by decide

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文
第二十四条　驾驶电动自行车，应当遵守下列规定：
（一）驾驶人应当年满16周岁；
（二）按照规定安装号牌和随车携带行驶证；
（三）遵守交通信号灯、交通标志、交通标线，服从交通警察指挥或者交通协管人员引导；
（四）在路段上横过机动车道，应当下车推行，有人行横道或者行人过街设施的，应当从人行横道或者行人过街设施通过；没有人行横道、没有行人过街设施或者不便使用行人过街设施的，在确认安全后直行通过；
（五）在非机动车道内行驶，没有非机动车道的，靠车行道右侧行驶；
（六）行驶受阻不能正常行驶时，在可以通行和确保安全的情况下，可临时借用相邻的车道行驶，待行车道正常后应当立即返回规定行驶的车道；
（七）成年人驾驶电动自行车可以搭载一名12周岁以下儿童；
（八）法律法规规定的其他情形。
年满周岁 · 「年满16周岁」
-/
def check_034014c7c57e_24 := floorMet 16
theorem rule_034014c7c57e_24 (actual : Nat) : check_034014c7c57e_24 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_034014c7c57e_24 15, check_034014c7c57e_24 16, check_034014c7c57e_24 17) = (false, true, true) := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第十五条　电梯制造单位或者电梯经营单位应当对其制造安装、销售经营的电梯承担保修责任。
电梯的主要部件和安全保护装置质量保证期限自监督检验合格之日起不低于五年。在保修期内提供涉及电梯质量问题的修理服务，不得收取修理或者更换零部件费用，法律、法规另有规定的除外。
电梯存在制造、安装质量问题的，电梯经营单位应当协助电梯使用单位与制造单位协商解决。
数量下限 · 「不低于五年」
-/
def check_efcbc5125ba5_15 := floorMet 5
theorem rule_efcbc5125ba5_15 (actual : Nat) : check_efcbc5125ba5_15 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_efcbc5125ba5_15 4, check_efcbc5125ba5_15 5, check_efcbc5125ba5_15 6) = (false, true, true) := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第二十一条　物业服务人作为住宅电梯使用单位收取的电梯运行服务费，应当依法用于电梯日常运行电费、一般修理、维护保养、检验、检测等。
电梯运行服务费应当单独设账、专款专用。
经业主大会决定，利用电梯投放商业广告的收入，可以优先用于支付电梯运行服务相关费用。
物业服务人应当在物业服务区域显著位置公布电梯运行服务费使用情况，每年至少公示一次，公示期不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_efcbc5125ba5_21 := floorMet 30
theorem rule_efcbc5125ba5_21 (actual : Nat) : check_efcbc5125ba5_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_efcbc5125ba5_21 29, check_efcbc5125ba5_21 30, check_efcbc5125ba5_21 31) = (false, true, true) := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第二十八条　电梯维护保养单位应当对其维护保养的电梯的安全性能负责，并遵守下列规定：
（一）按照电梯安全技术规范、安装使用维护说明书的要求以及合同约定，制定维护保养计划与方案；
（二）按照安全技术规范定期进行清洁、润滑、调整、更换易损件和检查等日常维护保养工作；
（三）进行现场维护保养时，维护保养人员不得少于二人，并落实现场安全保护措施，保证作业安全；
（四）发现电梯需要改造、修理（包括更换零部件）、更新的，应当书面告知电梯使用单位；
（五）设立二十四小时值班电话，确保有效应答并及时处置；
（六）制定应急措施和救援预案，每半年至少对本单位维护保养的不同类别（类型）电梯进行一次应急演练；
（七）对电梯发生故障等情况，及时进行详细记录；
（八）建立电梯维护保养记录，及时归入电梯安全技术档案，并且至少保存四年；
（九）每年度至少进行一次自行检查；
（十）发现事故隐患及时告知电梯使用单位，发现严重事故隐患及时向电梯所在地县（市、区）人民政府市场监督管理部门报告；
（十一）法律、法规以及安全技术规范等其他规定。
数量下限 · 「不得少于二人」
-/
def check_efcbc5125ba5_28 := floorMet 2
theorem rule_efcbc5125ba5_28 (actual : Nat) : check_efcbc5125ba5_28 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_efcbc5125ba5_28 1, check_efcbc5125ba5_28 2, check_efcbc5125ba5_28 3) = (false, true, true) := by decide

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文
第四十二条　电梯维护保养单位接到电梯困人等故障报告或者应急处置服务平台指令后，应当立即指派维护保养人员抵达现场实施救援，并及时向电梯应急处置服务平台报告应急救援情况。除不可抗力外，城市建成区内抵达时间不超过三十分钟，其他区域不超过一小时。救援结束后，应当对电梯进行检修、排除故障。
数量上限 · 「不超过一小时」
-/
def check_efcbc5125ba5_42 := ceilingMet 1
theorem rule_efcbc5125ba5_42 (actual : Nat) : check_efcbc5125ba5_42 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_efcbc5125ba5_42 0, check_efcbc5125ba5_42 1, check_efcbc5125ba5_42 2) = (true, true, false) := by decide

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文
第十八条　本市对科技风险投资机构实行备案管理。
科技风险投资机构向科技行政管理部门备案应当具备下列条件：
（一）已在本市工商行政管理部门办理注册登记；
（二）经营范围符合国家和本条例第十一条规定；
（三）实收资本不低于1000万元人民币，或者首期实收资本不低于500万元人民币且全体投资者承诺在注册后5年内补足不低于1000万元人民币实收资本；
（四）投资者人数符合国家规定；
（五）有不少于3名具备3年以上风险投资或者相关业务经验的高级管理人员承担投资管理责任。
凡按照本条例规定办理完成备案手续的科技风险投资机构，应当接受市科技行政管理部门的监管，投资运作符合有关规定的可享受政策扶持。
对科技风险投资机构备案管理的具体程序、享受的优惠政策及监督管理办法，由市人民政府根据国家和本条例的规定制定。
数量下限 · 「不少于3名」
-/
def check_4bca7d91571b_18 := floorMet 3
theorem rule_4bca7d91571b_18 (actual : Nat) : check_4bca7d91571b_18 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_4bca7d91571b_18 2, check_4bca7d91571b_18 3, check_4bca7d91571b_18 4) = (false, true, true) := by decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文
第三十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ed9f88aacf0d_31 := moreThanHalf
theorem rule_ed9f88aacf0d_31 (total yes : Nat) :
    check_ed9f88aacf0d_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ed9f88aacf0d_31 6 3, check_ed9f88aacf0d_31 6 4, check_ed9f88aacf0d_31 5 3, check_ed9f88aacf0d_31 5 6, check_ed9f88aacf0d_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文
第四十九条　法规草案修改稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_ed9f88aacf0d_49 := moreThanHalf
theorem rule_ed9f88aacf0d_49 (total yes : Nat) :
    check_ed9f88aacf0d_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ed9f88aacf0d_49 6 3, check_ed9f88aacf0d_49 6 4, check_ed9f88aacf0d_49 5 3, check_ed9f88aacf0d_49 5 6, check_ed9f88aacf0d_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文
第五十条　常务委员会会议一次审议即交付表决的法规案，在全体会议上听取提案人的说明，经分组会议审议后，由法制委员会根据常务委员会组成人员审议意见进行审议、修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_ed9f88aacf0d_50 := moreThanHalf
theorem rule_ed9f88aacf0d_50 (total yes : Nat) :
    check_ed9f88aacf0d_50 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ed9f88aacf0d_50 6 3, check_ed9f88aacf0d_50 6 4, check_ed9f88aacf0d_50 5 3, check_ed9f88aacf0d_50 5 6, check_ed9f88aacf0d_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文
第五十五条　法规解释草案经常务委员会会议审议后，法制委员会根据常务委员会组成人员的审议意见提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_ed9f88aacf0d_55 := moreThanHalf
theorem rule_ed9f88aacf0d_55 (total yes : Nat) :
    check_ed9f88aacf0d_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ed9f88aacf0d_55 6 3, check_ed9f88aacf0d_55 6 4, check_ed9f88aacf0d_55 5 3, check_ed9f88aacf0d_55 5 6, check_ed9f88aacf0d_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文
第十八条　县（市、区）人民政府、开发区管理委员会、市政府有关部门应当按照标准复审周期适时提出复审意见。
标准复审周期一般不超过五年。
数量上限 · 「不超过五年」
-/
def check_85861e3d6f3a_18 := ceilingMet 5
theorem rule_85861e3d6f3a_18 (actual : Nat) : check_85861e3d6f3a_18 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_85861e3d6f3a_18 4, check_85861e3d6f3a_18 5, check_85861e3d6f3a_18 6) = (true, true, false) := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文
第十四条　申请残疾人机动轮椅车注册登记应当符合下列条件：
（一）年满十六周岁，且具有本市常住户籍或者取得本市居住证；
（二）下肢残障且上肢功能正常，并持有《中华人民共和国残疾人证》；
（三）无妨碍安全驾驶的其他疾病或者身体缺陷；
（四）残疾人机动轮椅车符合国家技术标准；
（五）法律法规规定的其他条件。
注册登记的车辆转让、灭失或者报废的，公安机关交通管理部门应当注销登记。牌证无法收回的，应当公告作废。
年满周岁 · 「年满十六周岁」
-/
def check_58a46af76686_14 := floorMet 16
theorem rule_58a46af76686_14 (actual : Nat) : check_58a46af76686_14 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_58a46af76686_14 15, check_58a46af76686_14 16, check_58a46af76686_14 17) = (false, true, true) := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文
第四十二条　道路停车泊位停放机动车，不得超过限时停车标志、标线标明的时间。在没有限时停车标志、标线的道路停车泊位上，机动车持续停放时间不得超过十日。
违反前款规定的，公安机关交通管理部门应当对机动车停放情况拍照取证、粘贴车位使用时限提示，并以电话、短信等形式通知机动车所有人在二十四小时内将机动车驶离。经通知逾期不驶离，或者机动车所有人未按规定提供联系方式信息导致无法通知的，可以将超出停放时间的机动车拖移至指定的地点，并告知当事人停放地点。
数量上限 · 「不得超过十日」
-/
def check_58a46af76686_42 := ceilingMet 10
theorem rule_58a46af76686_42 (actual : Nat) : check_58a46af76686_42 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_58a46af76686_42 9, check_58a46af76686_42 10, check_58a46af76686_42 11) = (true, true, false) := by decide

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文
第六十四条　机关、企业、事业单位、社会组织应当加强对所属车辆和驾驶人的交通安全管理，并履行下列义务：
1.  组织制定本单位的交通安全制度，落实交通安全责任制目标，开展职工交通安全宣传教育活动；
2.  定期进行车辆安全检查，及时排除车辆故障，保障车辆安全性能，制止不符合运行安全技术条件的车辆上道路行驶；
3.  建立对所属车辆驾驶人的交通安全教育学习制度，督促车辆驾驶人遵守道路交通安全法律法规以及相关规定;专业运输单位和机动车较多的非专业运输单位，每月应当对所属驾驶人开展不少于一次的交通安全教育；
4.  专业运输单位和车辆较多的非专业运输单位应当配备交通安全专职人员，并加强车辆营运安全管理和营运场所秩序管理；
（五）道路交通运输单位发现驾驶人有吸食、注射毒品或者长期服用国家管制的精神药品或者麻醉药品成瘾尚未戒除的，不得安排其从事机动车驾驶，并向公安机关报告；
（六）法律法规规定的其他交通安全管理义务。
数量下限 · 「不少于一次」
-/
def check_58a46af76686_64 := floorMet 1
theorem rule_58a46af76686_64 (actual : Nat) : check_58a46af76686_64 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_58a46af76686_64 0, check_58a46af76686_64 1, check_58a46af76686_64 2) = (false, true, true) := by decide

end LocalLaw.Supplement
