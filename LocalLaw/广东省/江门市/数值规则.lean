import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《江门市侨乡广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb
原文
第七条　本市建立侨乡广府菜特色菜品名录制度，将本地特色菜肴、汤品、点心、小吃等纳入名录管理，并推荐纳入省级粤菜特色菜品名录管理。
市和县（市、区）人民政府商务主管部门应当组织开展侨乡广府菜特色菜品评选工作，可以吸收相关领域的专家参与，或者委托第三方机构组织开展。在评选过程中，拟定的特色菜品名录应当征求有关单位和利害关系人的意见，组织专家论证，并向社会公示不少于三十日。公示期满无异议或者异议不成立的，在公示期满之日起十日内向社会公布评选结果。县（市、区）人民政府商务主管部门应当将评选结果报市人民政府商务主管部门备案。
列入侨乡广府菜特色菜品名录的项目，商务主管部门应当推动建立电子档案，以文字、图片、音像、视频或者其组合方式记录其原材料、辅助配料、品相以及制作技艺等内容。
期限余量 · 「十日内」
-/
def left_ff80818187c296200187f9005ab601eb := remaining .day 10
theorem rule_ff80818187c296200187f9005ab601eb (used : Nat) :
    (∃ r : Int, left_ff80818187c296200187f9005ab601eb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818187c296200187f9005ab601eb .day 9, left_ff80818187c296200187f9005ab601eb .day 10, left_ff80818187c296200187f9005ab601eb .day 11, left_ff80818187c296200187f9005ab601eb .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市出租屋治安和消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5
原文
第十三条　出租人应当自租赁关系设立、变更或者终止之日起三个工作日内报送出租屋治安信息；通过房地产经纪机构出租房屋的，由房地产经纪机构报送；通过电子商务平台或者委托代理人出租房屋的，可以在委托合同中约定由电子商务平台或者委托代理人报送出租屋治安信息。出租人也可以委托承租人报送出租屋治安信息。
出租屋治安信息包括：
（一）出租人、承租人以及其他实际居住人的姓名、身份证件的种类和号码、联系方式；
（二）租期或者实际入住、离开时间；
（三）出租屋地址。
承租人、实际居住人或者租赁终止时间发生变更的，应当自变更之日起三个工作日内更新报送。
出租人、承租人为单位的，还应当提供单位名称、统一社会信用代码、联系人以及联系方式。
以小时、日为租期出租房屋的，应当即时报送出租屋治安信息。
期限余量 · 「自变更之日起三个工作日内」
-/
def left_ff8081819dba131e019dd2e29d0e15c5 := remaining .workday 3
theorem rule_ff8081819dba131e019dd2e29d0e15c5 (used : Nat) :
    (∃ r : Int, left_ff8081819dba131e019dd2e29d0e15c5 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081819dba131e019dd2e29d0e15c5 .workday 2, left_ff8081819dba131e019dd2e29d0e15c5 .workday 3, left_ff8081819dba131e019dd2e29d0e15c5 .workday 4, left_ff8081819dba131e019dd2e29d0e15c5 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文
第四十条　违反本条例第八条第四款规定，擅自设置、移动、涂改或者损毁历史文化街区和历史建筑保护标志的，由城市管理综合执法主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff80808175265dd40176218a33e844c7 := inBand 1000000 5000000
theorem rule_ff80808175265dd40176218a33e844c7 (fen : Nat) :
    fine_ff80808175265dd40176218a33e844c7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80808175265dd40176218a33e844c7 999999, fine_ff80808175265dd40176218a33e844c7 1000000, fine_ff80808175265dd40176218a33e844c7 5000000, fine_ff80808175265dd40176218a33e844c7 5000001) =
    (false, true, true, false) := by decide

/- 《江门市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358
原文
第二十八条　任何单位和个人不得从事下列行为：
（一）擅自在城市建筑物、设施上张挂、张贴宣传品等；
（二）在建筑物、构筑物、城市道路、树木以及其他户外设施或者公共场所涂写、刻画；
（三）往他人交通工具上投放印刷品。
单位和个人因重大庆典、节日或者其他特殊情况确需张挂、张贴横幅、标语等宣传品的，应当经属地县级市容和环境卫生行政主管部门或者其他有关部门批准，到期后及时清理。
单位和个人擅自张挂、张贴宣传品或者涂写、刻画，逾期不接受处理的，市容和环境卫生行政主管部门可以书面提请通讯企业对其中的通讯号码进行处理。有关通讯企业应当自接到书面提请之日起五日内予以处理。
期限余量 · 「自接到书面提请之日起五日内」
-/
def left_ff8081818ba420dc018bb704c1290358 := remaining .day 5
theorem rule_ff8081818ba420dc018bb704c1290358 (used : Nat) :
    (∃ r : Int, left_ff8081818ba420dc018bb704c1290358 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081818ba420dc018bb704c1290358 .day 4, left_ff8081818ba420dc018bb704c1290358 .day 5, left_ff8081818ba420dc018bb704c1290358 .day 6, left_ff8081818ba420dc018bb704c1290358 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文
第二十九条　违反本条例第二十条第一款规定，建筑外立面责任人不履行维护义务的，责令限期改正，逾期不改正的，处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff80818191d6169401921c76acbb34dd := inBand 50000 500000
theorem rule_ff80818191d6169401921c76acbb34dd (fen : Nat) :
    fine_ff80818191d6169401921c76acbb34dd fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff80818191d6169401921c76acbb34dd 49999, fine_ff80818191d6169401921c76acbb34dd 50000, fine_ff80818191d6169401921c76acbb34dd 500000, fine_ff80818191d6169401921c76acbb34dd 500001) =
    (false, true, true, false) := by decide

/- 《江门市居家社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a
原文
第四十一条　违反本条例第十八条第四款规定，养老服务组织及其工作人员有歧视、侮辱、虐待老年人或者实施其他侵犯老年人合法权益行为的，由民政部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款；情节严重的，处五万元以上十万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818198a7eafa019908385010263a := inBand 1000000 3000000
theorem rule_ff80818198a7eafa019908385010263a (fen : Nat) :
    fine_ff80818198a7eafa019908385010263a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818198a7eafa019908385010263a 999999, fine_ff80818198a7eafa019908385010263a 1000000, fine_ff80818198a7eafa019908385010263a 3000000, fine_ff80818198a7eafa019908385010263a 3000001) =
    (false, true, true, false) := by decide

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文
第二十五条　因举办文化、旅游、体育、展览或者重大节日庆典等活动需设置临时性户外广告设施的，举办人应当在活动举办七日前向县级城市管理主管部门提出申请。县级城市管理主管部门应当自收到临时性户外广告设施设置申请之日起三个工作日内办理并答复申请人。
期限余量 · 「自收到临时性户外广告设施设置申请之日起三个工作日内」
-/
def left_2c90e5b965c6ae130166f218214a1308 := remaining .workday 3
theorem rule_2c90e5b965c6ae130166f218214a1308 (used : Nat) :
    (∃ r : Int, left_2c90e5b965c6ae130166f218214a1308 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_2c90e5b965c6ae130166f218214a1308 .workday 2, left_2c90e5b965c6ae130166f218214a1308 .workday 3, left_2c90e5b965c6ae130166f218214a1308 .workday 4, left_2c90e5b965c6ae130166f218214a1308 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江门市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5
原文
第三十三条　违反本条例第十一条第一款规定，施工单位未建立扬尘污染防治工作台账的，由县级以上人民政府住房城乡建设等主管部门按照职责责令改正，处五千元以上二万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_ff8081817e8f9846017e949358472bb5 := inBand 500000 2000000
theorem rule_ff8081817e8f9846017e949358472bb5 (fen : Nat) :
    fine_ff8081817e8f9846017e949358472bb5 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081817e8f9846017e949358472bb5 499999, fine_ff8081817e8f9846017e949358472bb5 500000, fine_ff8081817e8f9846017e949358472bb5 2000000, fine_ff8081817e8f9846017e949358472bb5 2000001) =
    (false, true, true, false) := by decide

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文
第五十一条　违反本条例第十四条第六项规定，在禁止吸烟场所吸烟的，由卫生健康主管部门责令改正，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819c46fdc3019c4fcfb4353ae7 := inBand 5000 20000
theorem rule_ff8081819c46fdc3019c4fcfb4353ae7 (fen : Nat) :
    fine_ff8081819c46fdc3019c4fcfb4353ae7 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819c46fdc3019c4fcfb4353ae7 4999, fine_ff8081819c46fdc3019c4fcfb4353ae7 5000, fine_ff8081819c46fdc3019c4fcfb4353ae7 20000, fine_ff8081819c46fdc3019c4fcfb4353ae7 20001) =
    (false, true, true, false) := by decide

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文
第三十三条　违反本条例第十条第三款规定，侵占和破坏新会柑天然种质资源的，由农业农村或者林业主管部门责令停止违法行为，没收种质资源和违法所得，并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808081713927d10171c4dd99a81d8e := inBand 1000000 5000000
theorem rule_ff808081713927d10171c4dd99a81d8e (fen : Nat) :
    fine_ff808081713927d10171c4dd99a81d8e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808081713927d10171c4dd99a81d8e 999999, fine_ff808081713927d10171c4dd99a81d8e 1000000, fine_ff808081713927d10171c4dd99a81d8e 5000000, fine_ff808081713927d10171c4dd99a81d8e 5000001) =
    (false, true, true, false) := by decide

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文
第四十一条　违反本条例规定，未经采取应急处置措施的人民政府批准进入临时划定的气象灾害危险区，或者拒不配合转移、疏散的，由采取应急处置措施的人民政府有关部门责令改正；造成严重后果的，对单位处五千元以上二万元以下罚款，对个人处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181a1cf04ce01a210776fbb089c := inBand 200000 1000000
theorem rule_ff808181a1cf04ce01a210776fbb089c (fen : Nat) :
    fine_ff808181a1cf04ce01a210776fbb089c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181a1cf04ce01a210776fbb089c 199999, fine_ff808181a1cf04ce01a210776fbb089c 200000, fine_ff808181a1cf04ce01a210776fbb089c 1000000, fine_ff808181a1cf04ce01a210776fbb089c 1000001) =
    (false, true, true, false) := by decide

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文
第三十条　违反本条例第十五条规定，在已核定公布为文物保护单位的海丝史迹缓冲区或者建设控制地带内修建建筑物或者构筑物，其工程设计方案未依法报请批准，对海丝史迹的历史风貌造成破坏的，处五万元以上五十万元以下的罚款；情节严重的，依法由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_2c90e5ba692e7f8201695b88d67d393b := inBand 5000000 50000000
theorem rule_2c90e5ba692e7f8201695b88d67d393b (fen : Nat) :
    fine_2c90e5ba692e7f8201695b88d67d393b fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_2c90e5ba692e7f8201695b88d67d393b 4999999, fine_2c90e5ba692e7f8201695b88d67d393b 5000000, fine_2c90e5ba692e7f8201695b88d67d393b 50000000, fine_2c90e5ba692e7f8201695b88d67d393b 50000001) =
    (false, true, true, false) := by decide

/- 《江门市谭江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3
原文
第三十三条　违反本条例第十七条第三款规定，在潭江干流、主要支流两岸一公里及水库第一重山范围内采用炼山或者全垦方式更新造林的，由县级以上人民政府林业主管部门责令其停止违法行为，对个人处一千元以上五千元以下罚款，对单位处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_2c90e5ba6a291d8f016bdbf1172e30e3 := inBand 1000000 5000000
theorem rule_2c90e5ba6a291d8f016bdbf1172e30e3 (fen : Nat) :
    fine_2c90e5ba6a291d8f016bdbf1172e30e3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016bdbf1172e30e3 999999, fine_2c90e5ba6a291d8f016bdbf1172e30e3 1000000, fine_2c90e5ba6a291d8f016bdbf1172e30e3 5000000, fine_2c90e5ba6a291d8f016bdbf1172e30e3 5000001) =
    (false, true, true, false) := by decide

/- 《江门市门楼号牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80
原文
第九条　公安机关收到申请后，材料齐全，符合法定形式的，应当在受理申请之日起十五个工作日内向申请人出具《门楼号确认书》。
公安机关应当自作出《门楼号确认书》之日起五个工作日内将门楼号确认情况书面告知民政、自然资源、住房城乡建设等有关部门以及建筑物所在地镇人民政府、街道办事处。
期限余量 · 「自作出《门楼号确认书》之日起五个工作日内」
-/
def left_ff808181844232f7018533bb9feb7c80 := remaining .workday 5
theorem rule_ff808181844232f7018533bb9feb7c80 (used : Nat) :
    (∃ r : Int, left_ff808181844232f7018533bb9feb7c80 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808181844232f7018533bb9feb7c80 .workday 4, left_ff808181844232f7018533bb9feb7c80 .workday 5, left_ff808181844232f7018533bb9feb7c80 .workday 6, left_ff808181844232f7018533bb9feb7c80 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
