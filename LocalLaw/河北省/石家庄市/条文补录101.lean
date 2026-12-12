import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文
第二十三条　供热单位应当履行下列义务：
（一）指导热用户正确使用供热设施；
（二）配备相应的专业维修人员及维修设施、设备，按照供热设施、设备维修管理技术规程和质量标准，定期进行维修、养护，保证供热设施正常运转；
（三）建立住宅户内供热设施巡检制度。每年于采暖期前对住宅热用户户内的供热设施进行检查，指导热用户及时维护维修；
（四）供热单位应当在供热开始五日前启动全系统运行，做好调试、排气、故障排除等工作。对供热设施充水试压，应当公示充水试压时间，并提前五日通知热用户；
（五）日常维修公共供热设施应当避开采暖期，并提前十五日通知相关热用户；
（六）因突发事故不能正常供热的，应当及时组织抢修，并告知受影响区域的热用户和供热事务机构；
（七）法律、法规规定的其他义务。
提前量 · 「提前五日」
-/
def check_9320edbd03ef_23 := leadDifference 5
theorem rule_9320edbd03ef_23 (actual : Nat) : check_9320edbd03ef_23 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_9320edbd03ef_23 4, check_9320edbd03ef_23 5, check_9320edbd03ef_23 6) = (-1, 0, 1) := by decide

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文
第五十八条　违反本条例第四十六条第二款规定擅自移动、覆盖、拆除、损坏供热安全警示标志，或者违反第三十四条、第五十条规定的，由供热主管部门给予警告，责令限期改正；逾期不改正的，对个人可处以一千元以下罚款，对单位可处以一万元以下罚款；造成停热事故的，依法承担赔偿责任。
罚款上限 · 「一千元以下罚款」
-/
def check_9320edbd03ef_58 := ceilingMet 100000
theorem rule_9320edbd03ef_58 (actual : Nat) : check_9320edbd03ef_58 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_9320edbd03ef_58 99999, check_9320edbd03ef_58 100000, check_9320edbd03ef_58 100001) = (true, true, false) := by decide

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文
第二十二条　市、县（市、区）教育主管部门应当会同体育主管部门编制中小学体育健身计划，实施《国家学生体质健康标准》，加强体育传统特色项目学校建设。
中小学应当按照国家规定开设体育课程，组织学生开展广播操、眼保健操等大课间活动和校园足球、乒乓球等课外活动，保证学生每天参加体育活动时间不少于1小时。每学年至少举办一次全校性体育运动会或体育节，鼓励开展校际体育联赛。
鼓励全民健身项目、竞技体育项目、民族传统特色项目进校园，鼓励学校建立校园体育特色兴趣组、俱乐部等。
幼儿园等幼教机构应当开展适合幼儿的体育活动，培养体育爱好、增进身心健康。
学校、幼教机构应当保障特殊青少年、儿童参与和自身相适应的体育活动。
数量下限 · 「不少于1小时」
-/
def check_538ab0144956_22 := floorMet 1
theorem rule_538ab0144956_22 (actual : Nat) : check_538ab0144956_22 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_538ab0144956_22 0, check_538ab0144956_22 1, check_538ab0144956_22 2) = (false, true, true) := by decide

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文
第十九条　再生资源回收企业回收生产性废旧金属时，应当对物品的名称、数量、规格、新旧程度等如实进行登记。出售人为单位的，应当查验出售单位开具的证明，并如实登记出售单位名称、地址和经办人姓名、住址、身份证号码；出售人为个人的，应当如实登记出售人的姓名、住址、身份证号码。登记资料保存期限不得少于两年。
数量下限 · 「不得少于两年」
-/
def check_ec3a1caf3f7f_19 := floorMet 2
theorem rule_ec3a1caf3f7f_19 (actual : Nat) : check_ec3a1caf3f7f_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ec3a1caf3f7f_19 1, check_ec3a1caf3f7f_19 2, check_ec3a1caf3f7f_19 3) = (false, true, true) := by decide

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文
第十六条　出租汽车客运经营企业、个体经营者停歇业的，应提前10日向道路运输管理机构提交申请，经批准后，交回出租汽车营运证件及标志、计价器，再到有关部门办理手续；退出营运的车辆，变更车体颜色。
除诉讼、仲裁、交通事故和不可抗力因素等原因，连续停业超过三个月的，道路运输管理机构应当书面通知办理相关手续；书面通知不到的，应及时在当地媒体予以公告，自公告之日起满30日仍不恢复营运又不办理相关手续的，可以注销其营运证件。
提前量 · 「提前10日」
-/
def check_4f130a964b2d_16 := leadDifference 10
theorem rule_4f130a964b2d_16 (actual : Nat) : check_4f130a964b2d_16 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_4f130a964b2d_16 9, check_4f130a964b2d_16 10, check_4f130a964b2d_16 11) = (-1, 0, 1) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文
第三十六条　法规草案修改稿经各代表团审议后，由人大法制委员会根据审议的意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_9c707c404940_36 := moreThanHalf
theorem rule_9c707c404940_36 (total yes : Nat) :
    check_9c707c404940_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9c707c404940_36 6 3, check_9c707c404940_36 6 4, check_9c707c404940_36 5 3, check_9c707c404940_36 5 6, check_9c707c404940_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文
第四十四条　列入常务委员会会议议程的法规案，经常务委员会会议第一次审议后，法制工作机构应当根据常务委员会组成人员和有关专门委员会的审议意见，对法规草案进行修改，并将修改后的法规草案公开向社会征求意见，特殊情况除外。
法规草案向社会公开征求意见的时间一般不少于十个工作日。
人大法制委员会和有关专门委员会应当广泛听取市人大代表、法律专家、社会各界等各方面的意见。听取意见可以采取座谈会、论证会、听证会、实地考察等多种形式。
专业性较强、焦点问题较多的法规案，应当召开论证会，或者委托第三方组织论证。
存在重大意见分歧或者涉及利益关系重大调整的法规案，应当召开听证会，听证情况应当向常务委员会报告。
数量下限 · 「不少于十个工作日」
-/
def check_9c707c404940_44 := floorMet 10
theorem rule_9c707c404940_44 (actual : Nat) : check_9c707c404940_44 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_9c707c404940_44 9, check_9c707c404940_44 10, check_9c707c404940_44 11) = (false, true, true) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文
第五十三条　常务委员会会议对地方性法规进行表决时，由全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，或者交人大法制委员会和有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_9c707c404940_53 := moreThanHalf
theorem rule_9c707c404940_53 (total yes : Nat) :
    check_9c707c404940_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9c707c404940_53 6 3, check_9c707c404940_53 6 4, check_9c707c404940_53 5 3, check_9c707c404940_53 5 6, check_9c707c404940_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文
第六十四条　法规解释草案，由常务委员会法制工作机构会同有关部门拟定，由主任会议决定列入常务委员会会议议程。人大法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿，由常务委员会全体组成人员的过半数通过，并报省人民代表大会常务委员会批准。
过半数 · 「过半数」
-/
def check_9c707c404940_64 := moreThanHalf
theorem rule_9c707c404940_64 (total yes : Nat) :
    check_9c707c404940_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9c707c404940_64 6 3, check_9c707c404940_64 6 4, check_9c707c404940_64 5 3, check_9c707c404940_64 5 6, check_9c707c404940_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第十七条　城乡规划编制草案完成后，组织编制机关应当依法将城乡规划草案予以公示，并采取论证会、听证会或者其他方式征求专家和公众意见。公示期限不少于三十日。
组织编制机关应当认真研究吸纳专家和公众的意见，并在报送审批的材料中附具意见采纳情况及理由。
数量下限 · 「不少于三十日」
-/
def check_c9f8eb2faa87_17 := floorMet 30
theorem rule_c9f8eb2faa87_17 (actual : Nat) : check_c9f8eb2faa87_17 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c9f8eb2faa87_17 29, check_c9f8eb2faa87_17 30, check_c9f8eb2faa87_17 31) = (false, true, true) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第三十一条　建设单位和有关部门应自核发选址意见书（函）、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证一年内，自核定规划条件和审定建设工程设计方案二年内办理其他相关建设审批手续。逾期未办理或者未经原审批部门同意延期的，期满后原批准、核定、审定文件失效。
上述文件需要延期的，建设单位和个人应当在有效期届满三十日前向城乡规划主管部门提出申请，经批准可以延期一次，延期不超过一年。
数量上限 · 「不超过一年」
-/
def check_c9f8eb2faa87_31 := ceilingMet 1
theorem rule_c9f8eb2faa87_31 (actual : Nat) : check_c9f8eb2faa87_31 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_c9f8eb2faa87_31 0, check_c9f8eb2faa87_31 1, check_c9f8eb2faa87_31 2) = (true, true, false) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第四十八条　经审定的修建性详细规划、建设工程设计方案总平面图不得随意修改。符合下列情形之一的，方可按规定的程序修改：
（一）因控制性详细规划的修改导致无法按照修建性详细规划、建设工程设计方案建设的；
（二）因文物保护、地质灾害和其他涉及公共利益原因致使无法按照修建性详细规划、建设工程设计方案建设的；
（三）整体建设项目、位于独立地块内的分期建设项目，在尚未实施建设、不违背规划条件、不涉及他人利害关系或利害关系人已经同意的前提下，建设单位申请修改的；
（四）法律、法规规定的其他情形。
修改修建性详细规划和建设工程设计方案总平面图，城乡规划主管部门应将修改原因、修改草案予以公示，并采取听证会、座谈会等形式，听取利害关系人的意见，公示时间不得少于十日。因修改给利害关系人合法权益造成损失的，应依法给予补偿。
数量下限 · 「不得少于十日」
-/
def check_c9f8eb2faa87_48 := floorMet 10
theorem rule_c9f8eb2faa87_48 (actual : Nat) : check_c9f8eb2faa87_48 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_c9f8eb2faa87_48 9, check_c9f8eb2faa87_48 10, check_c9f8eb2faa87_48 11) = (false, true, true) := by decide

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文
第六十一条　未取得建设工程规划许可证进行建设，或违反城乡规划擅自在建筑物楼顶、退层平台、住宅底层院内以及配建的停车场地进行建设的，由城乡规划执法部门责令停止建设，限期拆除、恢复原状。按期拆除的，可以并处违法建设工程造价百分之十以下的罚款；逾期未自行拆除的，应当依法强制拆除、恢复原状，并处违法建设工程造价百分之十的罚款。
未取得建设工程规划许可证，但已取得建设工程设计方案审查文件且建设内容符合审查文件要求的，责令停止建设，限期办理建设工程规划许可证，并处违法建设工程造价百分之五的罚款。
土地使用权人或管理人拒不提供违法建设单位或参与违法建设的，对土地使用权人或管理人一并进行处罚。
对发生在公共用地上无法确定责任人的违法建筑，应当通过在该建设工程显著位置张贴公告并在城乡规划执法部门网站发布公告等形式督促责任人依法接受处理，公告期不得少于二十日。公告期届满，仍无法确定责任人或者责任人拒不接受处理的，依法强制拆除。
数量下限 · 「不得少于二十日」
-/
def check_c9f8eb2faa87_61 := floorMet 20
theorem rule_c9f8eb2faa87_61 (actual : Nat) : check_c9f8eb2faa87_61 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_c9f8eb2faa87_61 19, check_c9f8eb2faa87_61 20, check_c9f8eb2faa87_61 21) = (false, true, true) := by decide

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文
第四十九条　直接从事生活饮用水供水作业的人员，应当经过健康检查，取得健康证明并经过卫生知识培训后方可上岗。健康检查应当每年至少一次。
数量下限 · 「至少一次」
-/
def check_6b8c23510926_49 := floorMet 1
theorem rule_6b8c23510926_49 (actual : Nat) : check_6b8c23510926_49 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_6b8c23510926_49 0, check_6b8c23510926_49 1, check_6b8c23510926_49 2) = (false, true, true) := by decide

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文
第十五条　建设项目的绿地率（绿地面积占用地总面积的比例）应当达到下列标准：
（一）新建居住区不得低于百分之三十五，旧城改造区不得低于百分之三十；其中用于建设集中绿地的面积不得低于居住区用地总面积的百分之十；
（二）新建城市道路红线宽度五十米以上的不得低于百分之三十，红线宽度五十米以下四十米以上的不得低于百分之二十五，红线宽度四十米以下的不得低于百分之二十；新建铁路、高速公路两侧防护绿地宽度按照国家有关规定执行；
（三）新建学校、医院、疗休养院所、公共文化设施等不得低于百分之三十五；其中，传染病医院应当建设宽度不少于五十米的防护绿地；
（四）新建商业中心、交通枢纽、仓储等不得低于百分之二十；
（五）新建公园的绿地面积不得低于陆地面积的百分之六十五；新建广场的绿地面积不得低于总用地面积的百分之六十。
在历史文化街区和优秀历史建筑保护范围内进行建设活动，不得减少原有的绿地面积。
数量下限 · 「不少于五十米」
-/
def check_0e413a032353_15 := floorMet 50
theorem rule_0e413a032353_15 (actual : Nat) : check_0e413a032353_15 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_0e413a032353_15 49, check_0e413a032353_15 50, check_0e413a032353_15 51) = (false, true, true) := by decide

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文
第二十六条　禁止擅自开发利用城市绿地地下空间。确需开发利用城市绿地地下空间的，应当符合下列规定：
（一）地下空间顶层距地面覆土厚度不得低于三米。城市绿地（不含附属绿地）面积三千平方米以下的，不得开发地下空间；面积三千平方米以上的，开发地下空间占地面积不得超过绿地总面积的百分之三十。列入避难场所的城市绿地不得开发地下空间。涉及重大社会公共利益的地下工程项目除外；
（二）公益性市政项目必要的通风设施可以设在城市绿地内，其设计风格应当与城市绿地整体景观相协调；其他项目地上附属设施不得占用城市绿地。
数量下限 · 「不得低于三米」
-/
def check_0e413a032353_26 := floorMet 3
theorem rule_0e413a032353_26 (actual : Nat) : check_0e413a032353_26 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_0e413a032353_26 2, check_0e413a032353_26 3, check_0e413a032353_26 4) = (false, true, true) := by decide

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文
第四十六条　砍伐树木、临时占用绿地的，按以下规定报批：
（一）在市区内砍伐树木的，由区园林部门提出审查意见，经市园林部门审核，报市人民政府批准。临时占用绿地三环内（含三环路）二十平方米以下、其他一百平方米以下的，由区园林部门审核，报区人民政府批准；超出本款规定面积的，由区人民政府报市人民政府批准；
（二）在县（市）内砍伐树木二十株以下、临时占用绿地二百平方米以下的，由所在地县级人民政府批准；超出本款规定数量和面积的，由所在地县级人民政府报市级人民政府批准。
临时占用绿地期限一般不超过一年，因特殊需要超过一年的，应当重新办理审批手续。占用期满后，占用单位应当退还，在规定期限内恢复绿地原貌。逾期未恢复绿地原貌的，视为擅自占用绿地。
数量上限 · 「不超过一年」
-/
def check_0e413a032353_46 := ceilingMet 1
theorem rule_0e413a032353_46 (actual : Nat) : check_0e413a032353_46 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_0e413a032353_46 0, check_0e413a032353_46 1, check_0e413a032353_46 2) = (true, true, false) := by decide

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文
第六十一条　违反本条例规定，不履行养护管理职责的，由所在地人民政府或者上一级人民政府绿化相关主管部门责令限期改正；致使绿化植物死亡的，责令限期补植，可以并处死亡绿化植物价值三倍以上五倍以下的罚款。对直接负责的主管人员和其他直接责任人员，依法给予处分。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_0e413a032353_61 := scaledBand 3 5
theorem rule_0e413a032353_61 (base paid : Nat) :
    check_0e413a032353_61 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_0e413a032353_61 101 302, check_0e413a032353_61 101 303, check_0e413a032353_61 101 505, check_0e413a032353_61 101 506, check_0e413a032353_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文
第三十五条　违反本条例规定，有下列行为之一的，由市政工程设施主管部门或者公安机关交通管理部门责令限期改正，可以处二万元以下的罚款；造成损失的，应当依法承担赔偿责任：
（一）擅自占用或者挖掘城市道路的；
（二）紧急抢修埋设在城市道路下的管线，不按照规定补办批准手续的；
（三）未按照批准的位置、面积、期限占用或者挖掘城市道路，或者需要移动位置、扩大面积、延长时间，未提前办理变更审批手续的；
（四）未在城市道路施工现场设置明显标志和安全防围设施的；
（五）占用城市道路期满或者挖掘城市道路后，不及时清理现场的；
（六）在铺装路面、桥梁上拌合砂浆的；
（七）履带车、铁轮车或者超重、超高、超长车辆擅自在城市道路上行驶的。
罚款上限 · 「二万元以下的罚款」
-/
def check_58a254635a00_35 := ceilingMet 2000000
theorem rule_58a254635a00_35 (actual : Nat) : check_58a254635a00_35 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_58a254635a00_35 1999999, check_58a254635a00_35 2000000, check_58a254635a00_35 2000001) = (true, true, false) := by decide

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文
第三十七条　违反本条例规定，有下列行为之一的，由市政工程设施主管部门责令限期改正，可以处二万元以下的罚款；造成损失的，应当依法承担赔偿责任：
（一）擅自在城市道路上建设建筑物、构筑物；
（二）在城市桥梁上增加风雨棚、声屏障、盆栽绿化等设施，未满足桥梁安全技术要求的；
（三）在城市桥梁保护范围内设置充电设施、从事工程施工作业、改变城市桥梁车道划分，未满足桥梁安全技术要求的；
（四）未经审批依附于城市道路建设各种管线、杆线等设施的。
罚款上限 · 「二万元以下的罚款」
-/
def check_58a254635a00_37 := ceilingMet 2000000
theorem rule_58a254635a00_37 (actual : Nat) : check_58a254635a00_37 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_58a254635a00_37 1999999, check_58a254635a00_37 2000000, check_58a254635a00_37 2000001) = (true, true, false) := by decide

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文
第二十五条　污水排入排水管网许可证的有效期为5年。临时污水排入排水管网许可证的有效期一般不超过一年，最长不得超过施工期限。
数量上限 · 「不超过一年」
-/
def check_8af34adee6d2_25 := ceilingMet 1
theorem rule_8af34adee6d2_25 (actual : Nat) : check_8af34adee6d2_25 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_8af34adee6d2_25 0, check_8af34adee6d2_25 1, check_8af34adee6d2_25 2) = (true, true, false) := by decide

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文
第十九条　在国有土地上开展城市更新活动的，已签订搬迁安置协议的物业权利人占比不低于百分之九十时，更新项目实施主体与未签订搬迁安置协议的物业权利人经充分协商仍达不成一致意见的，可以向项目所在地县（市、区）人民政府申请调解，调解不成且项目实施涉及法律、行政法规规定的公共利益，确需征收房屋的，县（市、区）人民政府可以依法启动征收程序。
物业权利人对补偿决定不服的，可以依法申请行政复议或者提起行政诉讼。在法定期限内不申请行政复议或者不提起行政诉讼，在补偿决定规定的期限内又不搬迁的，由作出补偿决定的人民政府依法申请人民法院强制执行。
比例下限 · 「不低于百分之九十」
-/
def check_f15c3b689913_19 := fractionMin 90 100
theorem rule_f15c3b689913_19 (total part : Nat) :
    check_f15c3b689913_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 90 * total - 100 * part = 0 :=
  fraction_min_gap 90 100 total part
example : (check_f15c3b689913_19 100 89, check_f15c3b689913_19 100 90, check_f15c3b689913_19 100 91, check_f15c3b689913_19 0 0, check_f15c3b689913_19 100 101) =
    (false, true, true, false, false) := by decide

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文
第二十四条　城市管理综合行政执法部门在调查或者进行检查时，执法人员不得少于两人，并应当向当事人或者有关人员出示执法证件。执法过程中，可以采取以下措施：
（一）进入涉嫌违法行为的场所现场检查；
（二）以勘验、拍照、录音、摄像等方式现场取证；
（三）询问当事人、证人等；
（四）查阅、调取、复制与涉嫌违法行为有关的资料；
（五）法律、法规规定的其他措施。
数量下限 · 「不得少于两人」
-/
def check_9a37abb5fb9a_24 := floorMet 2
theorem rule_9a37abb5fb9a_24 (actual : Nat) : check_9a37abb5fb9a_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_9a37abb5fb9a_24 1, check_9a37abb5fb9a_24 2, check_9a37abb5fb9a_24 3) = (false, true, true) := by decide

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文
第四十五条　违反本条例第二十一条规定，擅自移植古树名木的，由正定县人民政府城市管理综合行政执法主管部门责令限期改正；非法购买古树名木的，没收树木或者其变卖所得，可以并处购买价一倍以上三倍以下的罚款；擅自砍伐古树名木或者擅自移植致使古树名木死亡的，处死亡古树名木价值三倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_705e708effef_45 := scaledBand 1 3
theorem rule_705e708effef_45 (base paid : Nat) :
    check_705e708effef_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_705e708effef_45 101 100, check_705e708effef_45 101 101, check_705e708effef_45 101 303, check_705e708effef_45 101 304, check_705e708effef_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文
第四十七条　违反本条例第三十条第三款和第三十三条规定，未经批准放飞孔明灯、热气球、使用无人机及其他飞行物的，公安机关责令其停止违法行为，处警告或者二百元以下的罚款；情节严重的，处五百元以下的罚款；违反《中华人民共和国治安管理处罚法》的，依法进行处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五百元以下的罚款」
-/
def check_705e708effef_47 := ceilingMet 50000
theorem rule_705e708effef_47 (actual : Nat) : check_705e708effef_47 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_705e708effef_47 49999, check_705e708effef_47 50000, check_705e708effef_47 50001) = (true, true, false) := by decide

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文
第二十九条　违反第二十条第一款规定的，由民政部门会同有关行政管理部门予以取缔，责令恢复原状，没收违法所得，可以并处违所得1倍以上3倍以下的罚款。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_dca72305f2b7_29 := scaledBand 1 3
theorem rule_dca72305f2b7_29 (base paid : Nat) :
    check_dca72305f2b7_29 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_dca72305f2b7_29 101 100, check_dca72305f2b7_29 101 101, check_dca72305f2b7_29 101 303, check_dca72305f2b7_29 101 304, check_dca72305f2b7_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文
第三十一条　违反第二十四条规定的，由民政部门会同工商管理部门予以没收，可以并处制造、销售金额1倍以上3倍以下的罚款。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_dca72305f2b7_31 := scaledBand 1 3
theorem rule_dca72305f2b7_31 (base paid : Nat) :
    check_dca72305f2b7_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_dca72305f2b7_31 101 100, check_dca72305f2b7_31 101 101, check_dca72305f2b7_31 101 303, check_dca72305f2b7_31 101 304, check_dca72305f2b7_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文
第四十八条　违反本条例第三十二条第二款规定，未经许可从事河道采砂活动的，由市、县级人民政府水行政主管部门责令停止违法行为，限期采取修复补救措施，没收违法所得，并处以违法开采砂石价值二倍以上四倍以下的罚款；构成犯罪的，依法追究刑事责任。未按照许可规定从事河道采砂活动的，由市、县级人民政府水行政主管部门责令停止违法行为，限期采取修复补救措施，没收违法所得，并处违法开采砂石价值一倍以上三倍以下的罚款；逾期不采取修复补救措施的，由许可机关吊销河道采砂许可证。
倍数罚款 · 「二倍以上四倍以下的罚款」
-/
def check_9f9076951686_48 := scaledBand 2 4
theorem rule_9f9076951686_48 (base paid : Nat) :
    check_9f9076951686_48 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 2 * base :=
  scaled_offset 2 4 base paid (by decide)
example : (check_9f9076951686_48 101 201, check_9f9076951686_48 101 202, check_9f9076951686_48 101 404, check_9f9076951686_48 101 405, check_9f9076951686_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文
第十七条　畜禽定点屠宰厂（点）应当完善企业内部管理，建立质量安全信息化追溯系统和制度，如实记录上传其屠宰的畜禽来源、产品流向、肉品品质检验和无害化处理等内容，记录保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_05399d7e0318_17 := floorMet 2
theorem rule_05399d7e0318_17 (actual : Nat) : check_05399d7e0318_17 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_05399d7e0318_17 1, check_05399d7e0318_17 2, check_05399d7e0318_17 3) = (false, true, true) := by decide

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文
第五十三条　违反本条例第三十条规定，有下列行为之一，由市轨道交通管理机构责令限期改正、消除影响；逾期不改正的，可以对个人处五千元以下的罚款，对单位处三万元以下的罚款；造成损失的，依法承担赔偿责任；情节严重构成犯罪的，依法追究刑事责任：
（一）高架线路桥下的空间使用可能危害运营安全的；
（二）地面、高架线路沿线建筑物、构筑物或者植物妨碍行车瞭望、侵入限界的。
罚款上限 · 「五千元以下的罚款」
-/
def check_a4c2352d23d0_53 := ceilingMet 500000
theorem rule_a4c2352d23d0_53 (actual : Nat) : check_a4c2352d23d0_53 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_a4c2352d23d0_53 499999, check_a4c2352d23d0_53 500000, check_a4c2352d23d0_53 500001) = (true, true, false) := by decide

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文
第五十六条　违反本条例第四十二条规定，实施危害或者可能危害轨道交通运营安全行为的，轨道交通经营单位有权予以制止，并由市轨道交通管理机构责令改正；拒不改正的，可以对个人处五千元以下的罚款，对单位处三万元以下的罚款；违反治安管理规定的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五千元以下的罚款」
-/
def check_a4c2352d23d0_56 := ceilingMet 500000
theorem rule_a4c2352d23d0_56 (actual : Nat) : check_a4c2352d23d0_56 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_a4c2352d23d0_56 499999, check_a4c2352d23d0_56 500000, check_a4c2352d23d0_56 500001) = (true, true, false) := by decide

end LocalLaw.Supplement
