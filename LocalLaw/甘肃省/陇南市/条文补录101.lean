import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文
第二十五条　法规草案修改稿经各代表团审议后，由法制委员会统一审议后，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_344d81a25f43_25 := moreThanHalf
theorem rule_344d81a25f43_25 (total yes : Nat) :
    check_344d81a25f43_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_344d81a25f43_25 6 3, check_344d81a25f43_25 6 4, check_344d81a25f43_25 5 3, check_344d81a25f43_25 5 6, check_344d81a25f43_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文
第四十六条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_344d81a25f43_46 := moreThanHalf
theorem rule_344d81a25f43_46 (total yes : Nat) :
    check_344d81a25f43_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_344d81a25f43_46 6 3, check_344d81a25f43_46 6 4, check_344d81a25f43_46 5 3, check_344d81a25f43_46 5 6, check_344d81a25f43_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文
第五十三条　地方性法规解释草案表决稿经常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
常务委员会的地方性法规解释应当报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_344d81a25f43_53 := moreThanHalf
theorem rule_344d81a25f43_53 (total yes : Nat) :
    check_344d81a25f43_53 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_344d81a25f43_53 6 3, check_344d81a25f43_53 6 4, check_344d81a25f43_53 5 3, check_344d81a25f43_53 5 6, check_344d81a25f43_53 0 0) =
    (false, true, true, false, false) := by decide

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文
第三条　本条例所称的留守儿童是指居住生活在农村且父母双方外出务工或者一方外出务工另一方无监护能力，未满十六周岁的未成年人。
未满周岁 · 「未满十六周岁」
-/
def check_6181c52bb955_3 := younger 16
theorem rule_6181c52bb955_3 (actual : Nat) : check_6181c52bb955_3 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_6181c52bb955_3 15, check_6181c52bb955_3 16, check_6181c52bb955_3 17) = (true, false, false) := by decide

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文
第十一条　留守儿童的父母或者其他监护人不得使未满十六周岁的儿童脱离监护单独生活。
市、县（区）、乡（镇）人民政府鼓励外出务工人员携带未成年子女共同生活或者父母一方留家照料。
未满周岁 · 「未满十六周岁」
-/
def check_6181c52bb955_11 := younger 16
theorem rule_6181c52bb955_11 (actual : Nat) : check_6181c52bb955_11 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_6181c52bb955_11 15, check_6181c52bb955_11 16, check_6181c52bb955_11 17) = (true, false, false) := by decide

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文
第二十四条　建设单位出售、出租、附赠停车位应当如实登记。
停车位属于业主共有的，业主要求建设单位承租尚未处置且空置停车位的，建设单位不得以只售不租为由拒绝出租；在满足本住宅小区内业主的购买和承租需要后还有多余停车位的，建设单位可以出租给本住宅小区以外的使用人，但租赁期限不得超过六个月。业主对空闲的停车位可以对外出租并享受相应的收益。
数量上限 · 「不得超过六个月」
-/
def check_0eab1c420efe_24 := ceilingMet 6
theorem rule_0eab1c420efe_24 (actual : Nat) : check_0eab1c420efe_24 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_0eab1c420efe_24 5, check_0eab1c420efe_24 6, check_0eab1c420efe_24 7) = (true, true, false) := by decide

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文
第二十九条　经营性公共停车场不得擅自停止经营。经营者确有特殊原因需要临时停止经营的，应当提前五日内向县（区）住建部门备案。住建部门应当及时向社会公告。
提前量 · 「提前五日」
-/
def check_0eab1c420efe_29 := leadDifference 5
theorem rule_0eab1c420efe_29 (actual : Nat) : check_0eab1c420efe_29 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_0eab1c420efe_29 4, check_0eab1c420efe_29 5, check_0eab1c420efe_29 6) = (-1, 0, 1) := by decide

/- 《陇南市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698
原文
第三十条　公安交通管理部门应当对道路临时停车泊位进行定期评估；道路临时停车泊位严重不足的，可以依法增设道路临时停车泊位；对相应区域的停车位已经满足需求的，应当及时减少或者撤除道路临时停车泊位；道路临时停车泊位撤除的，应当保障交通畅通，完善相应的交通设施。
公安交通管理部门应当对道路临时停车泊位的增减变化情况提前十日向社会公告。
提前量 · 「提前十日」
-/
def check_0eab1c420efe_30 := leadDifference 10
theorem rule_0eab1c420efe_30 (actual : Nat) : check_0eab1c420efe_30 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_0eab1c420efe_30 9, check_0eab1c420efe_30 10, check_0eab1c420efe_30 11) = (-1, 0, 1) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第十八条　物业管理委员会由业主、村（居）民委员会代表等七人以上单数组成，其中业主人数不得少于总人数的二分之一。
乡（镇）人民政府、街道办事处应当在物业管理委员会成立前，在物业服务区域内显著位置公示物业管理委员会拟任成员基本情况，公示期不得少于七日。公示期间，业主有权提出异议，乡（镇）人民政府、街道办事处应当对异议内容进行核实并作出相应处理。
物业管理委员会成立后，应当在物业服务区域内显著位置公示成员名单以及分工。
数量下限 · 「不得少于七日」
-/
def check_7c74d41aef51_18 := floorMet 7
theorem rule_7c74d41aef51_18 (actual : Nat) : check_7c74d41aef51_18 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_7c74d41aef51_18 6, check_7c74d41aef51_18 7, check_7c74d41aef51_18 8) = (false, true, true) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第十九条　物业管理委员会组织业主依法共同决定物业服务事项，推动符合条件的物业服务区域成立业主大会，选举产生业主委员会。
物业管理委员会履行职责应当接受乡（镇）人民政府、街道办事处的指导和监督，并保障业主的知情权和监督权。
物业管理委员会的任期一般不超过三年。期满仍未推动成立业主大会、选举产生业主委员会的，由乡（镇）人民政府、街道办事处重新组建物业管理委员会。
物业管理委员会自业主委员会选举产生之日起停止履行职责，三日内向业主委员会移交相关资料和财物，移交后自动解散。
数量上限 · 「不超过三年」
-/
def check_7c74d41aef51_19 := ceilingMet 3
theorem rule_7c74d41aef51_19 (actual : Nat) : check_7c74d41aef51_19 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_7c74d41aef51_19 2, check_7c74d41aef51_19 3, check_7c74d41aef51_19 4) = (true, true, false) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第二十七条　物业服务人应当向业主大会、业主委员会报告下列信息，在物业服务区域显著位置公示：
（一）物业服务人的营业执照、投诉电话及物业服务人和项目负责人的信用信息；
（二）物业服务内容和质量要求，收费依据、项目、标准和方式，合同履行情况；
（三）电梯、消防等具有专业技术要求的设施设备的维修保养单位名称、联系方式、维修保养记录以及安全运行状况；
（四）二次供水加压调节水箱清洗记录及水箱水质检测报告；
（五）业主共有部分的经营与收益情况和建筑物及其附属设施的维修资金使用情况；
（六）物业服务用房基础信息、使用用途、变更等情况；
（七）实施酬金制收费的，公布物业服务资金收支情况；
（八）法律、法规规定和物业服务合同约定其他应当公示的信息。
前款第一项至第四项的事项应当持续公开；其他事项，应当每半年至少公布一次，公示期不少于三十日。
业主对公示内容提出异议的，物业服务人应当及时答复。
数量下限 · 「不少于三十日」
-/
def check_7c74d41aef51_27 := floorMet 30
theorem rule_7c74d41aef51_27 (actual : Nat) : check_7c74d41aef51_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_7c74d41aef51_27 29, check_7c74d41aef51_27 30, check_7c74d41aef51_27 31) = (false, true, true) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第三十四条　物业服务区域内突发失管、服务断档等应急状态时，乡（镇）人民政府、街道办事处应当确定应急物业服务人，保障供电、供水、垃圾清运、电梯运行等应急物业服务。
乡（镇）人民政府、街道办事处应当将应急服务期间的服务事项、服务标准、期限、收费标准等内容在物业服务区域内显著位置公示。应急物业服务期限不得超过一百八十日，费用由全体业主承担。
应急物业服务期间，乡（镇）人民政府、街道办事处应当组织业主选聘新物业服务人，协调新选聘的物业服务人和应急物业服务人做好交接。
数量上限 · 「不得超过一百八十日」
-/
def check_7c74d41aef51_34 := ceilingMet 180
theorem rule_7c74d41aef51_34 (actual : Nat) : check_7c74d41aef51_34 actual = true ↔ actual - 180 = 0 :=
  ceiling_excess 180 actual
example : (check_7c74d41aef51_34 179, check_7c74d41aef51_34 180, check_7c74d41aef51_34 181) = (true, true, false) := by decide

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文
第四十四条　建设单位在依法取得房屋预售许可后，应当将车位产权归属、配建数量、位置、租售方式、租售价格、停放服务收费标准在房屋销售现场公布并告知买受人。
建筑区划内，规划用于停放汽车的车位、车库的归属，由当事人通过出售、附赠或者出租等方式约定。占用业主共有的道路或者其他场地用于停放汽车的车位，属于业主共有。
建筑区划内，规划用于停放汽车的车位、车库应当首先满足业主的需要。
建设单位配套建设的拟出售的车位数量等于或者低于物业服务区域内的房屋套数时，原则上每户业主只能购买一个车位。车位数量超过本建筑区域内房屋套数的，在保证本建筑区域内业主可购买或者租用一个车位的前提下，可以将剩余车位出售给需要购买两个或者两个以上车位的业主。
建设单位应当公开未出售或者未附赠的车位，业主要求承租的，建设单位不得拒绝。车位有空余的，经公示后，可以临时出租给业主以外的单位或者个人，每次租赁期限不得超过六个月。
建设单位不得擅自改变地下停车场（库）用途。
车位使用人应当按照规划用途使用车位，遵守物业服务区域内车辆行驶、停放的管理规约和相关制度，不得占用消防通道、疏散通道、公共绿地等共有部分停放车辆，不得占用他人已购买车位，不得妨碍其他车辆和行人的正常通行。物业服务人应当建立健全车辆管理制度，规范停车和车辆出入服务管理，对违规行为及时劝阻、制止，保持停车区域整洁、畅通，设施设备的安全运行，并在显著位置公示停车位数量、已售（租）数量、空余数量、收费标准等信息，配合有关部门处理停车位使用中的违法违规行为。
数量上限 · 「不得超过六个月」
-/
def check_7c74d41aef51_44 := ceilingMet 6
theorem rule_7c74d41aef51_44 (actual : Nat) : check_7c74d41aef51_44 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_7c74d41aef51_44 5, check_7c74d41aef51_44 6, check_7c74d41aef51_44 7) = (true, true, false) := by decide

end LocalLaw.Supplement
