import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文
第二十四条　教育行政部门与体育、卫生健康等部门应当加强协同，完善政策保障和评估督导，推动文化学习和体育锻炼协调发展，组织开展近视、肥胖、身体姿态异常等青少年不良健康状况的体育干预指导。
学校应当按照国家有关规定安排学生体育课程课时，确保学生在校期间每天至少一小时的体育锻炼时间，并科学组织大课间以及学校课后托管服务等课外时间的体育健身活动，帮助学生掌握两项以上运动技能，引导学生养成终身运动习惯。
鼓励武术、游泳、足球等优势体育项目进校园，开展优势体育项目教学、训练、竞赛活动。鼓励将专业体育训练场所、社会体育俱乐部择优纳入青少年研学实践教育基地。
托育、托幼机构应当配备适宜的室内外活动场地、运动器材等健身设施，组织开展符合婴幼儿、学前儿童特点以及适合其大动作发展和身体锻炼需求的体育健身活动，培养运动兴趣爱好。
数量下限 · 「至少一小时」
-/
def check_3a8e44e9d056_24 := floorMet 1
theorem rule_3a8e44e9d056_24 (actual : Nat) : check_3a8e44e9d056_24 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_3a8e44e9d056_24 0, check_3a8e44e9d056_24 1, check_3a8e44e9d056_24 2) = (false, true, true) := by decide

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文
第三十条　违反本条例第十四条第一款规定，养犬人未对犬只进行狂犬病免疫的，由农业农村部门责令改正，给予警告；拒不改正的，处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_997e8192ec38_30 := ceilingMet 100000
theorem rule_997e8192ec38_30 (actual : Nat) : check_997e8192ec38_30 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_997e8192ec38_30 99999, check_997e8192ec38_30 100000, check_997e8192ec38_30 100001) = (true, true, false) := by decide

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文
第二十二条　法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_e2036c93dbaf_22 := moreThanHalf
theorem rule_e2036c93dbaf_22 (total yes : Nat) :
    check_e2036c93dbaf_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e2036c93dbaf_22 6 3, check_e2036c93dbaf_22 6 4, check_e2036c93dbaf_22 5 3, check_e2036c93dbaf_22 5 6, check_e2036c93dbaf_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文
第三十四条　地方性法规案经常务委员会会议第一次审议后，常务委员会法制工作委员会应当将法规草案及其说明及时发送市人民代表大会代表，各县（市、区）人民代表大会常务委员会，有关机关、组织、基层立法联系点和专家、学者等，并向社会公布，征求意见。
列入常务委员会会议议程的重要的地方性法规案，经常务委员会主任会议决定，可以将法规草案或者草案修改稿在全市范围内公开发行的报刊上公布，征求意见。
向社会征求意见的时间一般不少于二十日。
数量下限 · 「不少于二十日」
-/
def check_e2036c93dbaf_34 := floorMet 20
theorem rule_e2036c93dbaf_34 (actual : Nat) : check_e2036c93dbaf_34 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_e2036c93dbaf_34 19, check_e2036c93dbaf_34 20, check_e2036c93dbaf_34 21) = (false, true, true) := by decide

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文
第三十九条　法规草案或者法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由常务委员会主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，由法制委员会对法规草案修改情况进行说明。
法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不交付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_e2036c93dbaf_39 := moreThanHalf
theorem rule_e2036c93dbaf_39 (total yes : Nat) :
    check_e2036c93dbaf_39 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e2036c93dbaf_39 6 3, check_e2036c93dbaf_39 6 4, check_e2036c93dbaf_39 5 3, check_e2036c93dbaf_39 5 6, check_e2036c93dbaf_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《温州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810919050f2
原文
第五十五条　市人民代表大会常务委员会法制工作委员会研究拟订地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿。
地方性法规解释草案表决稿由常务委员会主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员过半数通过，经省人民代表大会常务委员会批准后，由市人民代表大会常务委员会予以公布。
过半数 · 「过半数」
-/
def check_e2036c93dbaf_55 := moreThanHalf
theorem rule_e2036c93dbaf_55 (total yes : Nat) :
    check_e2036c93dbaf_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e2036c93dbaf_55 6 3, check_e2036c93dbaf_55 6 4, check_e2036c93dbaf_55 5 3, check_e2036c93dbaf_55 5 6, check_e2036c93dbaf_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文
第二十六条　违反本条例第二十条第一款规定，擅自砍伐树木的，由城市绿化行政主管部门责令改正，可以处树木价值一倍以上五倍以下罚款；造成损失的，依法承担赔偿责任。
树木价值的计算标准，由市城市绿化行政主管部门根据树种、树龄、规格、生长状况、养护管理实际投入等因素制定。
倍数罚款 · 「一倍以上五倍以下罚款」
-/
def check_ef31bf28e3d3_26 := scaledBand 1 5
theorem rule_ef31bf28e3d3_26 (base paid : Nat) :
    check_ef31bf28e3d3_26 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_ef31bf28e3d3_26 101 100, check_ef31bf28e3d3_26 101 101, check_ef31bf28e3d3_26 101 505, check_ef31bf28e3d3_26 101 506, check_ef31bf28e3d3_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《温州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc94143d4966
原文
第二十五条　违反本条例第九条第一款第二项规定，家政服务机构未按照规定将信息录入家政服务管理平台的，由人力资源和社会保障部门责令限期改正；逾期不改正的，处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_a77f55251856_25 := ceilingMet 500000
theorem rule_a77f55251856_25 (actual : Nat) : check_a77f55251856_25 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_a77f55251856_25 499999, check_a77f55251856_25 500000, check_a77f55251856_25 500001) = (true, true, false) := by decide

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文
第四十七条　违反本条例第二十一条第一款规定，从事揽工、派发广告等活动的，责令改正；拒不改正的，处五十元以下罚款。
罚款上限 · 「五十元以下罚款」
-/
def check_82ed56df4de1_47 := ceilingMet 5000
theorem rule_82ed56df4de1_47 (actual : Nat) : check_82ed56df4de1_47 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_82ed56df4de1_47 4999, check_82ed56df4de1_47 5000, check_82ed56df4de1_47 5001) = (true, true, false) := by decide

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文
第二十条　因特殊情况需要临时占用城镇道路的，应当依法取得许可。临时占用城镇道路的期限不得超过九十日，期限届满后仍需临时占用的，应当在有效期届满十日前提出申请，依法办理延续手续。
数量上限 · 「不得超过九十日」
-/
def check_dc034aa30139_20 := ceilingMet 90
theorem rule_dc034aa30139_20 (actual : Nat) : check_dc034aa30139_20 actual = true ↔ actual - 90 = 0 :=
  ceiling_excess 90 actual
example : (check_dc034aa30139_20 89, check_dc034aa30139_20 90, check_dc034aa30139_20 91) = (true, true, false) := by decide

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文
第三十八条　违反本条例规定的下列行为，由城市管理部门责令限期改正，可以处二万元以下罚款：
（一）违反第十三条第二款规定，未及时移除废弃设施的；
（二）违反第十九条第一款规定，井盖有明显沉陷、突起或者异响的；
（三）违反第十九条第二款规定，未按照预定的方向安装井盖，保持盲道、标线畅通的。
罚款上限 · 「二万元以下罚款」
-/
def check_dc034aa30139_38 := ceilingMet 2000000
theorem rule_dc034aa30139_38 (actual : Nat) : check_dc034aa30139_38 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_dc034aa30139_38 1999999, check_dc034aa30139_38 2000000, check_dc034aa30139_38 2000001) = (true, true, false) := by decide

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文
第四十条　违反本条例第二十六条第一款规定，个人在城镇桥梁安全保护区域范围内堆放、储存列入国家规定目录的危险化学品的，由城市管理部门责令限期改正，可以处五千元以下罚款。法律、法规另有规定的，从其规定。
罚款上限 · 「五千元以下罚款」
-/
def check_dc034aa30139_40 := ceilingMet 500000
theorem rule_dc034aa30139_40 (actual : Nat) : check_dc034aa30139_40 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_dc034aa30139_40 499999, check_dc034aa30139_40 500000, check_dc034aa30139_40 500001) = (true, true, false) := by decide

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文
第四十一条　本条例第二十八条第二项至第四项规定的排水单位和个人，未按照规定配建相应的污水预处理设施或者污水预处理设施不能正常运行的，由城市管理部门责令限期改正；逾期不改正的，处二万元以下罚款。
罚款上限 · 「二万元以下罚款」
-/
def check_dc034aa30139_41 := ceilingMet 2000000
theorem rule_dc034aa30139_41 (actual : Nat) : check_dc034aa30139_41 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_dc034aa30139_41 1999999, check_dc034aa30139_41 2000000, check_dc034aa30139_41 2000001) = (true, true, false) := by decide

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文
第五条　市、县（市）教育主管部门组织编制本行政区域教育设施布局专项规划，经规划一致性审查，报本级人民政府批准后公布实施。
教育设施布局专项规划的相关编制要求由教育主管部门与自然资源和规划主管部门会商确定。
教育设施布局专项规划报送审批前，市、县（市）教育主管部门应当采取论证会、听证会或者其他方式征求相关单位、专家和公众的意见，并依法予以公示。公示期限不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_3a601538e98a_5 := floorMet 30
theorem rule_3a601538e98a_5 (actual : Nat) : check_3a601538e98a_5 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3a601538e98a_5 29, check_3a601538e98a_5 30, check_3a601538e98a_5 31) = (false, true, true) := by decide

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文
第二十七条　鼓励研究开发机构、高等学校通过内设或者与行业协会、民营企业、科技企业孵化机构合作共建等方式，建设技术转移转化机构和专业人员队伍，推动产学研对接，促成科技创新成果以转让、许可或者作价投资等方式，向民营企业转移。
政府设立的研究开发机构、高等学校依法对完成、转化职务科技成果做出重要贡献的人员给予奖励时，按照下列标准执行：
（一）以技术转让或者许可方式转化职务科技成果的，应当从技术转让或者许可所取得的净收入中提取不低于百分之八十的比例；
（二）以职务科技成果作价投资实施转化的，应当从作价投资取得的股份或者出资比例中提取不低于百分之八十的比例；
（三）职务科技成果自行实施或者与他人合作实施的，在实施转化成功投产后五年内，应当每年从实施该项科技成果的营业利润中提取不低于百分之十的比例。
比例下限 · 「不低于百分之十」
-/
def check_d245458ab8c0_27 := fractionMin 10 100
theorem rule_d245458ab8c0_27 (total part : Nat) :
    check_d245458ab8c0_27 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_d245458ab8c0_27 100 9, check_d245458ab8c0_27 100 10, check_d245458ab8c0_27 100 11, check_d245458ab8c0_27 0 0, check_d245458ab8c0_27 100 101) =
    (false, true, true, false, false) := by decide

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文
第四十二条　前期物业服务期间，建设单位、物业服务人、专有部分面积占比百分之二十以上的业主且人数占比百分之二十以上的业主可以提出调整前期物业服务收费标准。
调整前期物业服务收费标准的，应当遵循下列程序并协商变更前期物业服务合同：
（一）委托专业机构对上一年度物业项目经营情况进行审计；
（二）在举行业主表决的三十日前，公示审计报告、拟定的新收费标准和表决方式；
（三）新收费标准应当经专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意；
（四）新收费标准应当公示且公示时间不得少于七日。
对依法实施政府指导价的前期物业服务，收费标准的调整不得违反国家和省、市的规定。市人民政府及其价格主管部门应当根据经济社会发展情况对前期物业服务政府指导价适时组织评估和调整。
数量下限 · 「不得少于七日」
-/
def check_a02c5e47175c_42 := floorMet 7
theorem rule_a02c5e47175c_42 (actual : Nat) : check_a02c5e47175c_42 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_a02c5e47175c_42 6, check_a02c5e47175c_42 7, check_a02c5e47175c_42 8) = (false, true, true) := by decide

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文
第十三条　生态环境服务机构应当规范保存服务过程中产生的下列资料，除国家和省另有规定的外，保存时限不少于五年：
（一）建设项目污染防治设施验收服务记录、录像、照片；
（二）污染防治设施和生态环境监测设施运行日志、维护检修台账和监测数据记录；
（三）污染防治设施设备品牌、参数、运行数据和隐蔽工程封闭前录像、照片；
（四）样品采集、检验分析过程录像；
（五）其他应当保存的资料。
数量下限 · 「不少于五年」
-/
def check_ab14418ded0d_13 := floorMet 5
theorem rule_ab14418ded0d_13 (actual : Nat) : check_ab14418ded0d_13 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_ab14418ded0d_13 4, check_ab14418ded0d_13 5, check_ab14418ded0d_13 6) = (false, true, true) := by decide

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文
第十一条　建设单位应当按照有关安全技术规范和标准采购、配置电梯，并履行下列义务：
（一）电梯井道、底坑、机房、导轨支架预埋等工程专项设计应当符合建筑结构和电梯安装、使用、底坑防漏防潮、机房降温的特殊要求；
（二）电梯选型配置应当与建筑结构、使用需求相适应，满足急救、消防、无障碍通行等要求；
（三）电梯安装前，应当组织设计、施工、监理、电梯安装等单位对电梯井道、底坑、机房、导轨支架预埋等土建结构进行现场查验并签字存档；经查验不符合电梯安装要求的，立即组织整改；未经整改或者整改后仍不符合电梯安装要求的，不得安装电梯；
（四）承担自建筑物竣工验收合格之日起至少两年内的电梯保修责任。
电梯工程专项设计不符合有关强制性规范和标准的，施工图审查机构不得出具施工图设计文件审查合格书。
数量下限 · 「至少两年」
-/
def check_66a98cf0ce13_11 := floorMet 2
theorem rule_66a98cf0ce13_11 (actual : Nat) : check_66a98cf0ce13_11 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_66a98cf0ce13_11 1, check_66a98cf0ce13_11 2, check_66a98cf0ce13_11 3) = (false, true, true) := by decide

/- 《温州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fc4d721e5a28
原文
第十四条　电梯使用管理单位应当履行下列电梯安全管理义务：
（一）在电梯投入使用前或者投入使用后三十日内向特种设备安全监督管理部门办理使用登记；电梯使用管理单位变更的，自变更之日起三十日内办理变更登记；
（二）配备电梯安全管理人员，负责电梯的日常使用管理工作；每个小区、厂区分别配备至少一名安全管理人员；每名安全管理人员负责管理的电梯数量不超过三十部；
（三）依法聘请维护保养单位，对电梯的日常维护保养由安全管理人员进行现场监督、签字确认；电梯维护保养单位变更的，应当自变更之日起三十日内办理变更登记并重新申领电梯使用标志；
（四）开展电梯运行日常巡查，及时劝阻、制止非正常使用电梯行为，采取有效的安全防护措施或者安排人员进行现场管理；
（五）制定电梯事故应急预案，组织应急救援演练，确保电梯应急救援通道畅通；
（六）在电梯出入口等显著位置，张贴电梯使用标志、安全警示标志、应急救援电话，公布最近一次电梯维护保养信息、检验信息；保障电梯用于安全宣传教育活动的空间资源；
（七）配备、管理和维护具有运行参数采集和网络远程传输功能的智能化监测装置；确保电梯智能化监测装置和紧急报警装置能够正常使用；
（八）按照一梯一档的要求建立电梯隐蔽工程资料、电梯安装改造修理资料、电梯日常管理台账等电梯安全技术档案；使用管理单位变更时，应当完整移交电梯安全技术档案；
（九）电梯发生故障时或者发现事故隐患的，应当立即停止使用并通知电梯维护保养单位，在电梯出入口设置显著的停用标志和采取必要的安全防护措施，并及时报告特种设备安全监督管理部门；
（十）重大节假日或者重大活动期间，应当安排人员加强对公众聚集场所使用电梯的安全管理；
(十一)法律、行政法规、省的地方性法规、规章以及安全技术规范规定的其他义务。
数量下限 · 「至少一名」
-/
def check_66a98cf0ce13_14 := floorMet 1
theorem rule_66a98cf0ce13_14 (actual : Nat) : check_66a98cf0ce13_14 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_66a98cf0ce13_14 0, check_66a98cf0ce13_14 1, check_66a98cf0ce13_14 2) = (false, true, true) := by decide

end LocalLaw.Supplement
