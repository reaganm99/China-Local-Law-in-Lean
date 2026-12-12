import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文
第十七条　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_ed2baa808c77_17 := moreThanHalf
theorem rule_ed2baa808c77_17 (total yes : Nat) :
    check_ed2baa808c77_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ed2baa808c77_17 6 3, check_ed2baa808c77_17 6 4, check_ed2baa808c77_17 5 3, check_ed2baa808c77_17 5 6, check_ed2baa808c77_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文
第二十七条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_ed2baa808c77_27 := moreThanHalf
theorem rule_ed2baa808c77_27 (total yes : Nat) :
    check_ed2baa808c77_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ed2baa808c77_27 6 3, check_ed2baa808c77_27 6 4, check_ed2baa808c77_27 5 3, check_ed2baa808c77_27 5 6, check_ed2baa808c77_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文
第三十条　地方性法规解释权属于常务委员会。常务委员会的地方性法规解释同地方性法规具有同等效力。
市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会以及县（市、区）人民代表大会常务委员会可以向常务委员会书面提出地方性法规解释的要求。
常务委员会立法工作机构会同有关专门委员会拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程，经常务委员会会议审议，由法制委员会根据审议意见进行修改，提出地方性法规解释草案表决稿，由常务委员会全体组成人员的过半数通过。
常务委员会立法工作机构可以对有关具体问题的地方性法规询问进行研究予以答复，并报常务委员会备案。
过半数 · 「过半数」
-/
def check_ed2baa808c77_30 := moreThanHalf
theorem rule_ed2baa808c77_30 (total yes : Nat) :
    check_ed2baa808c77_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ed2baa808c77_30 6 3, check_ed2baa808c77_30 6 4, check_ed2baa808c77_30 5 3, check_ed2baa808c77_30 5 6, check_ed2baa808c77_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《株洲市公共安全视频图像信息系统管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1
原文
第十二条　公共安全视频图像信息系统所有权人或者管理人，应当规范视频图像信息的收集、存储、使用、传输、查阅、复制等行为，遵守下列规定：
（一）定期进行维护，确保公共安全视频图像信息系统有效运行，因故障中断运行的应当及时修复；
（二）对公共安全视频图像信息系统的管理、监看、操作和维护人员进行岗位技能和保密知识培训，建立并落实保密责任追究制度；
（三）建立并落实值班监看制度，禁止与监看工作无关的人员擅自进入监看场所；
（四）建立并落实视频图像信息查阅留痕制度，鼓励采用电子水印形式全程留痕；
（五）公共安全视频图像信息存储期不得少于三十日，法律、法规另有规定的从其规定；
（六）履行网络和信息安全管理义务，保障公共安全视频图像信息安全；
（七）其他应当遵守的相关规定。
数量下限 · 「不得少于三十日」
-/
def check_47f443314003_12 := floorMet 30
theorem rule_47f443314003_12 (actual : Nat) : check_47f443314003_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_47f443314003_12 29, check_47f443314003_12 30, check_47f443314003_12 31) = (false, true, true) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第十七条　建设工程施工现场管理应当符合下列要求：
（一）实行围挡作业，按照相关规范设置围挡、防护设施和夜间照明装置。围挡的设置应当减少对行人和交通的影响。墙体围挡应当设置不低于百分之三十的公益广告。
（二）出入口采取硬化处理措施，对出入口和出场车辆进行冲洗保洁。
（三）施工现场采取洒水、覆盖、铺装、绿化等降尘措施。
（四）对易产生扬尘的建筑材料采取密闭运输。
（五）工程竣工后，及时清理和平整场地。
（六）施工车辆有序通行、规范停放，不得妨碍场外城市道路其他车辆、行人通行。
比例下限 · 「不低于百分之三十」
-/
def check_28ac0bec9152_17 := fractionMin 30 100
theorem rule_28ac0bec9152_17 (total part : Nat) :
    check_28ac0bec9152_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 30 * total - 100 * part = 0 :=
  fraction_min_gap 30 100 total part
example : (check_28ac0bec9152_17 100 29, check_28ac0bec9152_17 100 30, check_28ac0bec9152_17 100 31, check_28ac0bec9152_17 0 0, check_28ac0bec9152_17 100 101) =
    (false, true, true, false, false) := by decide

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文
第七十三条　违反第三十九条规定，饲养犬只等动物影响市容环境卫生的，由城市管理部门责令改正；拒不改正的，处二百元以下的罚款。
罚款上限 · 「二百元以下的罚款」
-/
def check_28ac0bec9152_73 := ceilingMet 20000
theorem rule_28ac0bec9152_73 (actual : Nat) : check_28ac0bec9152_73 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_28ac0bec9152_73 19999, check_28ac0bec9152_73 20000, check_28ac0bec9152_73 20001) = (true, true, false) := by decide

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文
第十四条　实行排污许可管理的畜禽养殖场、养殖小区和养殖户，应当按照国家有关规定和监测规范，对所排放的污水自行监测，建立管理台账，并保存原始监测记录和管理台账。原始监测记录和管理台账保存期限不得少于五年。重点排污单位还应当安装畜禽养殖污水排放自动监测设备，与生态环境主管部门的监控设备联网，并保证监测设备正常运行。
重点排污单位应当如实向社会公开其主要污染物的名称、排放方式、排放浓度和总量、超标排放情况，以及污染防治设施的建设和运行情况，接受社会监督。
数量下限 · 「不得少于五年」
-/
def check_824367abfa9d_14 := floorMet 5
theorem rule_824367abfa9d_14 (actual : Nat) : check_824367abfa9d_14 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_824367abfa9d_14 4, check_824367abfa9d_14 5, check_824367abfa9d_14 6) = (false, true, true) := by decide

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文
第二十五条　违反本条例规定，畜禽养殖户未建设污染防治配套设施，也未委托第三方对畜禽养殖废弃物代为综合利用和无害化处理即投入生产、使用，或者建设的污染防治配套设施未正常运行的，由生态环境主管部门责令停止生产或者使用，限期改正；逾期不改正的，处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_824367abfa9d_25 := ceilingMet 2000000
theorem rule_824367abfa9d_25 (actual : Nat) : check_824367abfa9d_25 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_824367abfa9d_25 1999999, check_824367abfa9d_25 2000000, check_824367abfa9d_25 2000001) = (true, true, false) := by decide

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文
第二十六条　违反本条例规定，畜禽养殖户有下列行为之一的，由生态环境主管部门责令停止违法行为，限期改正；逾期不改正的，处三万元以下的罚款：
（一）未经无害化处理直接向环境排放畜禽养殖废弃物；
（二）排放畜禽养殖废弃物不符合畜禽养殖业污染物排放标准；
（三）将畜禽养殖废弃物用作肥料，超出土地消纳能力，造成环境污染；
（四）未采取有效措施，导致畜禽养殖废弃物渗出、泄漏。
法律、行政法规、本省的地方性法规对前款行为另有规定的，从其规定。
罚款上限 · 「三万元以下的罚款」
-/
def check_824367abfa9d_26 := ceilingMet 3000000
theorem rule_824367abfa9d_26 (actual : Nat) : check_824367abfa9d_26 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_824367abfa9d_26 2999999, check_824367abfa9d_26 3000000, check_824367abfa9d_26 3000001) = (true, true, false) := by decide

/- 《株洲市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d
原文
第九条　市、县（市、区）人民政府应当会同萍乡市同级人民政府建立联合河长制，每年对萍水河—渌水流域开展联合巡河不少于两次，会商解决巡河中发现的问题。
数量下限 · 「不少于两次」
-/
def check_2f6d0f1aee5e_9 := floorMet 2
theorem rule_2f6d0f1aee5e_9 (actual : Nat) : check_2f6d0f1aee5e_9 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_2f6d0f1aee5e_9 1, check_2f6d0f1aee5e_9 2, check_2f6d0f1aee5e_9 3) = (false, true, true) := by decide

/- 《株洲市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d
原文
第十五条　市人民代表大会常务委员会会同萍乡市人民代表大会常务委员会对萍水河—渌水流域保护相关法律法规实施情况，每年协同开展监督不少于一次。
市、县（市、区）人民政府应当每年向本级人民代表大会常务委员会报告萍水河—渌水流域协同保护工作。
数量下限 · 「不少于一次」
-/
def check_2f6d0f1aee5e_15 := floorMet 1
theorem rule_2f6d0f1aee5e_15 (actual : Nat) : check_2f6d0f1aee5e_15 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_2f6d0f1aee5e_15 0, check_2f6d0f1aee5e_15 1, check_2f6d0f1aee5e_15 2) = (false, true, true) := by decide

end LocalLaw.Supplement
