import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文
第三十三条　违反本条例第十八条第一款规定假冒专利的，除依法承担民事责任外，由管理专利工作的部门责令改正并予以公告，没收违法所得，可以并处违法所得四倍以下的罚款；没有违法所得的，可以处一万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上二十万元以下的罚款」
-/
def fine_4028abcc61277793016127f123b730ea := inBand 1000000 20000000
theorem rule_4028abcc61277793016127f123b730ea (fen : Nat) :
    fine_4028abcc61277793016127f123b730ea fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 19000000 :=
  offset_iff 1000000 20000000 fen (by decide)
example : (fine_4028abcc61277793016127f123b730ea 999999, fine_4028abcc61277793016127f123b730ea 1000000, fine_4028abcc61277793016127f123b730ea 20000000, fine_4028abcc61277793016127f123b730ea 20000001) =
    (false, true, true, false) := by decide

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文
第十九条　发生伤害事故，学校应当及时组织调查处理，并通知保险公司参与；学校无法调查处理的，报请教育行政部门和其他有关部门组织调查，学校应当提供真实情况和证据。
发生重大或者群体性伤害事故，由学校所在地人民政府组织教育、公安、卫生、安全生产监督等部门进行事故调查处理,并在事故发生之日起三十日内提出事故调查处理意见。
受伤害学生的监护人有权了解伤害事故及相关调查处理情况，学校及有关部门应当如实告知。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127d438cb134e := remaining .day 30
theorem rule_4028abcc61277793016127d438cb134e (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d438cb134e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127d438cb134e .day 29, left_4028abcc61277793016127d438cb134e .day 30, left_4028abcc61277793016127d438cb134e .day 31, left_4028abcc61277793016127d438cb134e .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文
第二十一条　违反本条例第十一条规定，尚不构成犯罪的，按照下列规定处罚；构成犯罪的，依法追究刑事责任：
（一）刻划、涂污、损坏文物尚不严重的，由公安机关或者文物主管部门给予警告，并处二百元罚款；
（二）损坏文物保护设施的，依法赔偿，由文物主管部门处二百元以上二千元以下罚款；
（三）损毁或者擅自移动保护标志和界桩的，依法赔偿，由公安机关或者文物主管部门给予警告，并处二百元罚款；
（四）擅自打井、挖塘、挖渠、采砂、取土、建坟、立碑、深翻土地、平整土丘，种植危害遗址安全的植物的，由文物主管部门责令改正，拒不改正的，处二千元以上五千元以下罚款；
（五）建设污染遗址及其环境的设施，违规倾倒建筑垃圾、排放污染物的，由生态环境、城市管理等部门依法给予处罚。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081818364d9f6018382ff2f364c8d := inBand 200000 500000
theorem rule_ff8081818364d9f6018382ff2f364c8d (fen : Nat) :
    fine_ff8081818364d9f6018382ff2f364c8d fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081818364d9f6018382ff2f364c8d 199999, fine_ff8081818364d9f6018382ff2f364c8d 200000, fine_ff8081818364d9f6018382ff2f364c8d 500000, fine_ff8081818364d9f6018382ff2f364c8d 500001) =
    (false, true, true, false) := by decide

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文
第四十一条　经省人民代表大会常务委员会批准的本市的地方性法规，应在收到批复之日起20日内由市人民代表大会常务委员会发布公告，在《洛阳日报》上公布，并及时在常务委员会公报上刊登。在常务委员会公报上刊登的地方性法规文本为标准文本。
期限余量 · 「20日内」
-/
def left_4028abcc61277793016127d2889411d8 := remaining .day 20
theorem rule_4028abcc61277793016127d2889411d8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d2889411d8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127d2889411d8 .day 19, left_4028abcc61277793016127d2889411d8 .day 20, left_4028abcc61277793016127d2889411d8 .day 21, left_4028abcc61277793016127d2889411d8 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文
第三十九条　违反本条例第二十二条第一款规定，在禁养区内从事规模化畜禽养殖的，由生态环境主管部门责令停止违法行为；拒不停止的，处三万元以上十万元以下罚款，并报市、县、区人民政府责令拆除或者关闭。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a08e3f350c505a := inBand 3000000 10000000
theorem rule_ff8081819ff54a6401a08e3f350c505a (fen : Nat) :
    fine_ff8081819ff54a6401a08e3f350c505a fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e3f350c505a 2999999, fine_ff8081819ff54a6401a08e3f350c505a 3000000, fine_ff8081819ff54a6401a08e3f350c505a 10000000, fine_ff8081819ff54a6401a08e3f350c505a 10000001) =
    (false, true, true, false) := by decide

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文
第二十四条　街道办事处、乡镇人民政府应当自物业管理委员会成立之日起十个工作日内将成员名单在物业管理区域的公示栏或者互联网平台公示。业主对物业管理委员会成员有异议的，由街道办事处、乡镇人民政府协调处理。
期限余量 · 「自物业管理委员会成立之日起十个工作日内」
-/
def left_ff8081818a1cb709018a920048af3392 := remaining .workday 10
theorem rule_ff8081818a1cb709018a920048af3392 (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb709018a920048af3392 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818a1cb709018a920048af3392 .workday 9, left_ff8081818a1cb709018a920048af3392 .workday 10, left_ff8081818a1cb709018a920048af3392 .workday 11, left_ff8081818a1cb709018a920048af3392 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文
第二十七条　违反本条例第十八条第二款规定的，由公园和广场主管部门责令改正；拒不改正的，处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819ff541ea01a08e4106b97328 := inBand 100000 1000000
theorem rule_ff8081819ff541ea01a08e4106b97328 (fen : Nat) :
    fine_ff8081819ff541ea01a08e4106b97328 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08e4106b97328 99999, fine_ff8081819ff541ea01a08e4106b97328 100000, fine_ff8081819ff541ea01a08e4106b97328 1000000, fine_ff8081819ff541ea01a08e4106b97328 1000001) =
    (false, true, true, false) := by decide

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文
第二十一条　违反本条例第九条规定，擅自在关林保护范围内进行建设工程或者爆破、钻探、挖掘等作业的，由市文物主管部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff808181905e6a0c0190715620dc272a := inBand 5000000 50000000
theorem rule_ff808181905e6a0c0190715620dc272a (fen : Nat) :
    fine_ff808181905e6a0c0190715620dc272a fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808181905e6a0c0190715620dc272a 4999999, fine_ff808181905e6a0c0190715620dc272a 5000000, fine_ff808181905e6a0c0190715620dc272a 50000000, fine_ff808181905e6a0c0190715620dc272a 50000001) =
    (false, true, true, false) := by decide

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文
第二十三条　违反本条例规定，有下列行为之一的，由城市管理部门予以处罚：
（一）违反本条例第十六条第一项规定，携犬出户未束犬链牵引的，责令改正；拒不改正的，处五百元以上一千元以下罚款；情节恶劣或者造成严重后果的，没收犬只；
（二）违反本条例第十六条第六、七项规定的，责令改正，处一百元罚款；
（三）违反本条例第十六条第十一项规定的，责令改正，可以处二百元罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff808181842c261c0184ec29e47959ad := inBand 50000 100000
theorem rule_ff808181842c261c0184ec29e47959ad (fen : Nat) :
    fine_ff808181842c261c0184ec29e47959ad fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff808181842c261c0184ec29e47959ad 49999, fine_ff808181842c261c0184ec29e47959ad 50000, fine_ff808181842c261c0184ec29e47959ad 100000, fine_ff808181842c261c0184ec29e47959ad 100001) =
    (false, true, true, false) := by decide

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文
第四十四条　违反本条例第二十六条第三至五项规定的，由自然资源和规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，自然资源和规划主管部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由责任人承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8080817703add2017714f957d019dd := inBand 1000000 5000000
theorem rule_ff8080817703add2017714f957d019dd (fen : Nat) :
    fine_ff8080817703add2017714f957d019dd fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080817703add2017714f957d019dd 999999, fine_ff8080817703add2017714f957d019dd 1000000, fine_ff8080817703add2017714f957d019dd 5000000, fine_ff8080817703add2017714f957d019dd 5000001) =
    (false, true, true, false) := by decide

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文
第二十八条　违反本条例第二十二条第（一）项规定的，由交通行政主管部门责令其停止行驶，接受处理，并处以1000元以上1万元以下罚款；造成公路损坏的，依法予以赔偿。
罚款区间 · 「1000元以上1万元以下罚款」
-/
def fine_4028abcc612777930161283ee98e7e64 := inBand 100000 1000000
theorem rule_4028abcc612777930161283ee98e7e64 (fen : Nat) :
    fine_4028abcc612777930161283ee98e7e64 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc612777930161283ee98e7e64 99999, fine_4028abcc612777930161283ee98e7e64 100000, fine_4028abcc612777930161283ee98e7e64 1000000, fine_4028abcc612777930161283ee98e7e64 1000001) =
    (false, true, true, false) := by decide

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文
第二十三条　违反本条例第十一条第二款规定，损毁古树名木标志、保护牌的，由市、县（市、区）林业、城市绿化行政管理部门责令赔偿损失，并处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_4028abcc61277793016127d69267158a := inBand 10000 50000
theorem rule_4028abcc61277793016127d69267158a (fen : Nat) :
    fine_4028abcc61277793016127d69267158a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_4028abcc61277793016127d69267158a 9999, fine_4028abcc61277793016127d69267158a 10000, fine_4028abcc61277793016127d69267158a 50000, fine_4028abcc61277793016127d69267158a 50001) =
    (false, true, true, false) := by decide

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文
第六十五条　城乡规划主管部门作出责令停止建设的决定后，当事人不停止建设的，城乡规划主管部门应当立即向本级人民政府报告。本级人民政府应当自收到报告之日起三日内书面责成有关部门采取查封施工现场、暂扣施工设备等措施。
城乡规划主管部门作出责令限期拆除、限期改正的决定后，当事人逾期不拆除或者逾期不改正的，市、县人民政府应当在接到报告后六十日内组织有关部门采取强制拆除等措施。
期限余量 · 「自收到报告之日起三日内」
-/
def left_ff8081819ff54ab801a08e4268f3678b := remaining .day 3
theorem rule_ff8081819ff54ab801a08e4268f3678b (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a08e4268f3678b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819ff54ab801a08e4268f3678b .day 2, left_ff8081819ff54ab801a08e4268f3678b .day 3, left_ff8081819ff54ab801a08e4268f3678b .day 4, left_ff8081819ff54ab801a08e4268f3678b .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文
第四十条　公交主管部门应当建立城市公共交通管理的投诉制度，公开投诉电话、通信地址、电子邮箱等，接受社会监督。
公交主管部门应当自受理投诉之日起二十日内调查处理完毕，并将调查、处理结果及时反馈投诉人。
期限余量 · 「自受理投诉之日起二十日内」
-/
def left_4028abcc61277793016127e8b23927f9 := remaining .day 20
theorem rule_4028abcc61277793016127e8b23927f9 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e8b23927f9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc61277793016127e8b23927f9 .day 19, left_4028abcc61277793016127e8b23927f9 .day 20, left_4028abcc61277793016127e8b23927f9 .day 21, left_4028abcc61277793016127e8b23927f9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文
第四十三条　凡不符合城市容貌标准、环境卫生标准的建（构）筑物和其他设施，由市、县、区市容环境卫生行政主管部门会同规划行政主管部门，责令限期改造或拆除；逾期未改造、拆除的，经本级人民政府批准，由市容环境卫生行政主管部门组织强制拆除，拆除费用由被拆单位或者个人承担，可以并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff8081819ff54a6401a08e40b848506d := inBand 500000 1000000
theorem rule_ff8081819ff54a6401a08e40b848506d (fen : Nat) :
    fine_ff8081819ff54a6401a08e40b848506d fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e40b848506d 499999, fine_ff8081819ff54a6401a08e40b848506d 500000, fine_ff8081819ff54a6401a08e40b848506d 1000000, fine_ff8081819ff54a6401a08e40b848506d 1000001) =
    (false, true, true, false) := by decide

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文
第三十二条　违反本条例第二十七条规定，有下列行为之一的，由水行政主管部门按照以下规定处理：
（一）违反第一项规定的，责令停止违法行为，限期拆除违法建筑物、构筑物或者恢复原状，处五万元以上五十万元以下罚款；逾期不拆除或者不恢复原状的，强制拆除或者代为恢复原状，所需费用由违法者承担。
（二）违反第二项规定的，责令停止违法行为，采取补救措施，处一万元以上五万元以下罚款。
（三）违反第三项规定的，责令恢复原状或者赔偿损失，处五千元以上二万元以下罚款。
（四）违反第四项规定的，责令停止违法行为，限期改正；逾期不改正的，处一万元以上五万元以下罚款。
（五）违反第六项规定的，责令停止违法行为，没收违法所得，并处违法所得一至二倍的罚款；情节严重的，处违法所得二至三倍的罚款，并可处没收非法采砂作业设施设备。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081819ff54ab801a08e4001f1675a := inBand 5000000 50000000
theorem rule_ff8081819ff54ab801a08e4001f1675a (fen : Nat) :
    fine_ff8081819ff54ab801a08e4001f1675a fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e4001f1675a 4999999, fine_ff8081819ff54ab801a08e4001f1675a 5000000, fine_ff8081819ff54ab801a08e4001f1675a 50000000, fine_ff8081819ff54ab801a08e4001f1675a 50000001) =
    (false, true, true, false) := by decide

/- 《洛阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e405705675d
原文
第三十三条　下列绿化建设、养护和管理等信息应当自形成或者批准之日起二十日内向社会公开：
（一）经依法批准或者批准修改的城市绿地系统规划；
（二）经依法划定或者调整的城市绿线；
（三）城市绿化行政许可条件、程序以及依法做出的绿化行政许可决定；
（四）城市绿化监督检查的情况以及处理结果；
（五）其他依法应当公开的信息。
期限余量 · 「自形成或者批准之日起二十日内」
-/
def left_ff8081819ff54ab801a08e405705675d := remaining .day 20
theorem rule_ff8081819ff54ab801a08e405705675d (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a08e405705675d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819ff54ab801a08e405705675d .day 19, left_ff8081819ff54ab801a08e405705675d .day 20, left_ff8081819ff54ab801a08e405705675d .day 21, left_ff8081819ff54ab801a08e405705675d .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市城市绿线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01636c26b51d44b0
原文
第七条　市人民政府应当建立城市绿线信息公开制度。
城市绿线划定后，市城乡规划行政主管部门应当在二十个工作日内向社会公布，并定期公布绿线的调整、监督检查等情况，接受公众监督。
期限余量 · 「二十个工作日内」
-/
def left_2c90e5ba6200715a01636c26b51d44b0 := remaining .workday 20
theorem rule_2c90e5ba6200715a01636c26b51d44b0 (used : Nat) :
    (∃ r : Int, left_2c90e5ba6200715a01636c26b51d44b0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_2c90e5ba6200715a01636c26b51d44b0 .workday 19, left_2c90e5ba6200715a01636c26b51d44b0 .workday 20, left_2c90e5ba6200715a01636c26b51d44b0 .workday 21, left_2c90e5ba6200715a01636c26b51d44b0 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文
第三十三条　城市轨道交通经营单位对乘客投诉应当自受理之日起七个工作日内作出答复。投诉人对答复有异议的，可以向市交通运输主管部门投诉。市交通运输主管部门应当自受理乘客投诉之日起十个工作日内将调查情况、处理结果书面告知投诉人。
期限余量 · 「自受理之日起七个工作日内」
-/
def left_ff80808175265dd40175f977072f2359 := remaining .workday 7
theorem rule_ff80808175265dd40175f977072f2359 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd40175f977072f2359 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff80808175265dd40175f977072f2359 .workday 6, left_ff80808175265dd40175f977072f2359 .workday 7, left_ff80808175265dd40175f977072f2359 .workday 8, left_ff80808175265dd40175f977072f2359 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文
第四十三条　违反本条例第十八条规定的，由生态环境主管部门没收燃用高污染燃料的设施、燃煤供热锅炉并组织拆除，处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff8081819ff541ea01a08e3e52ab72e9 := inBand 2000000 20000000
theorem rule_ff8081819ff541ea01a08e3e52ab72e9 (fen : Nat) :
    fine_ff8081819ff541ea01a08e3e52ab72e9 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08e3e52ab72e9 1999999, fine_ff8081819ff541ea01a08e3e52ab72e9 2000000, fine_ff8081819ff541ea01a08e3e52ab72e9 20000000, fine_ff8081819ff541ea01a08e3e52ab72e9 20000001) =
    (false, true, true, false) := by decide

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文
第三十四条　本条例第三十三条规定的罚款，按下列规定执行：
（一）违反本条例第二十二条第（二）、（三）、（四）、（五）、（六）、（七）项规定之一的，处以一百元以上一千元以下罚款；
（二）故意损坏城市道路设施、桥涵设施、排水设施的，处以其价值的五至十倍罚款；
（三）擅自占用道路设施的，可处以每平方米占道收费标准费用百分之二十的罚款，擅自挖掘城市道路设施的，可处以每平方米挖掘修复费用百分之三十的罚款，但最高不超过二万元；
（四）擅自新建、改（扩）建各种管线、杆（塔）线、地面设备、建（构）筑物等设施，以及违反第二十二条第（一）项规定的，处以五千元以上二万元以下罚款；
（五）擅自在城市道路、桥涵上行驶履带车、铁轮车或超限车辆，处以一千元以上一万元以下罚款；
（六）擅自将用户排水管道接入城市排水管网或者加压排水，处以五百元以上二千元以下罚款；
（七）未及时修复缺损的窨井（箱）盖等市政设施的，处以五百元以上一千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc6127779301612851ee9211a7 := inBand 100000 1000000
theorem rule_4028abcc6127779301612851ee9211a7 (fen : Nat) :
    fine_4028abcc6127779301612851ee9211a7 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612851ee9211a7 99999, fine_4028abcc6127779301612851ee9211a7 100000, fine_4028abcc6127779301612851ee9211a7 1000000, fine_4028abcc6127779301612851ee9211a7 1000001) =
    (false, true, true, false) := by decide

/- 《洛阳市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0
原文
第四十条　旅游主管部门和有关部门应当建立旅游投诉网络，在主要交通枢纽、旅游景区、旅游饭店、旅游购物场所等公共场所公布旅游投诉途径。
旅游主管部门在接到投诉后，对属于本部门职责范围的，应当及时受理，并自收到投诉之日起五个工作日内答复投诉人；对属于其他部门职责范围的，应当在二个工作日内移交有关部门处理并告知投诉人；有关部门应当在接到投诉后按照相关规定处理后答复投诉人，并将处理结果反馈给旅游主管部门。
期限余量 · 「自收到投诉之日起五个工作日内」
-/
def left_4028abcc612777930161284bcdaa0aa0 := remaining .workday 5
theorem rule_4028abcc612777930161284bcdaa0aa0 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284bcdaa0aa0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc612777930161284bcdaa0aa0 .workday 4, left_4028abcc612777930161284bcdaa0aa0 .workday 5, left_4028abcc612777930161284bcdaa0aa0 .workday 6, left_4028abcc612777930161284bcdaa0aa0 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文
第二十三条　违反本条例第二十条第（一）项规定的，由县（市、区）交通行政主管部门责令停止违法行为，可处以二百元以上五千元以下罚款；造成村级道路及其附属设施损坏的，依法进行赔偿。
违反本条例第二十条第（二）项至第（七）项规定，未造成村级道路及其附属设施损坏的，由村民委员会或乡（镇）人民政府进行劝阻和批评教育，并限期清除；造成村级道路及其附属设施损坏的，由乡（镇）人民政府或农村公路管理机构责令限期恢复原状，逾期没有恢复原状的，按照有关规定进行赔偿。
罚款区间 · 「二百元以上五千元以下罚款」
-/
def fine_4028abcc61277793016127f84bbf38e1 := inBand 20000 500000
theorem rule_4028abcc61277793016127f84bbf38e1 (fen : Nat) :
    fine_4028abcc61277793016127f84bbf38e1 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 480000 :=
  offset_iff 20000 500000 fen (by decide)
example : (fine_4028abcc61277793016127f84bbf38e1 19999, fine_4028abcc61277793016127f84bbf38e1 20000, fine_4028abcc61277793016127f84bbf38e1 500000, fine_4028abcc61277793016127f84bbf38e1 500001) =
    (false, true, true, false) := by decide

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文
第二十六条　违反本条例规定，有下列行为之一的，由水行政主管部门责令停止违法行为，限期改正；逾期不改正的，处二万元以上十万元以下罚款：
（一）水工程管理单位未按照规定泄放生态流量的；
（二）利用地下水源热泵系统取用地下水，取水井与回灌井不在同一含水层位或者取水未全部回灌到同一含水层的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a08e3ec36d5049 := inBand 2000000 10000000
theorem rule_ff8081819ff54a6401a08e3ec36d5049 (fen : Nat) :
    fine_ff8081819ff54a6401a08e3ec36d5049 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e3ec36d5049 1999999, fine_ff8081819ff54a6401a08e3ec36d5049 2000000, fine_ff8081819ff54a6401a08e3ec36d5049 10000000, fine_ff8081819ff54a6401a08e3ec36d5049 10000001) =
    (false, true, true, false) := by decide

/- 《洛阳市汉魏故城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de17031cdc
原文
第十六条　违反本条例，有下列行为之一的，由市文物行政部门或者其委托的汉魏故城保护管理机构责令改正，情节严重的，按下列规定予以处罚：
（一）违反第六条规定，擅自移动、损坏汉魏故城保护标志、界桩等保护设施的，处二百元以下罚款；
（二）违反第十条第一款规定，在汉魏故城保护范围内进行与汉魏故城保护无的工程建设或者爆破、钻探、挖掘等作业，危害遗址安全的，处五万元以上五十万元以下罚款；擅自建设生产、生活设施的，处二千元以上一万元以下罚款；违反第十条第二款规定，在建设控制地带内进行工程建设时，工程设计方案未履行报批手续，对汉魏故城安全和历史风貌造成破坏的，处五万元以上五十万元以下罚款；
（三）违反第十二条第（一）项规定的，处二百元以下罚款；违反第十二条第（二）、（三）、（四）项规定的，处五百元以上二千元以下罚款；违反第十二条第（五）、（六）项规定的，处二千元以上一万元以下罚款；违反第十二条第（七）项规定的，处五千元以上五万元以下罚款。
违反本条例，对遗址及其保护设施造成损坏的，应当赔偿损失；因工程建设施工对汉魏故城安全和历史风貌造成破坏的，责令拆除违法建筑或者构筑物，恢复遗址原状；对相关的责任人给予行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127de17031cdc := inBand 500000 5000000
theorem rule_4028abcc61277793016127de17031cdc (fen : Nat) :
    fine_4028abcc61277793016127de17031cdc fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127de17031cdc 499999, fine_4028abcc61277793016127de17031cdc 500000, fine_4028abcc61277793016127de17031cdc 5000000, fine_4028abcc61277793016127de17031cdc 5000001) =
    (false, true, true, false) := by decide

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文
第三十七条　违反本条例规定，有下列行为之一的，由市园林行政主管部门、水行政主管部门或者相关行政管理部门根据各自职责按照以下规定处理：
（一）违反第十四条规定，施工现场未设置围挡和安全警示标志，未采取安全保障和环境保护措施，破坏公园景观、设施，影响游人游览安全的，责令其改正，可处以五百元以上两千元以下罚款；
（二）违反第二十三条规定，擅自移动、损毁界桩和公告牌的，责令其恢复原状或者赔偿损失，可处以二百元以上一千元以下罚款；
（三）违反第二十六条规定，车辆未经同意进入公园、经同意进入公园的车辆未按规定车速行驶或者未在指定位置停放的，责令其改正；拒不改正的，处以五十元以上二百元以下罚款；
（四）违反第二十七条规定，未按规定经市人民政府或者市园林行政主管部门同意在公园内举办公众活动的，处以二千元以上一万元以下罚款；
（五）违反第二十八条规定，在公园内组织活动，破坏公园设施或者景观的，责令其停止违法行为，限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，处以一千元以上五千元以下罚款；造成损失的，依法予以赔偿；违反安全管理许可等有关规定的，由公安机关按照《大型群众性活动安全管理条例》的有关规定予以处罚；
（六）违反第三十条第二、三项规定的，可处以二百元以上二千元以下罚款；造成树木花草损伤或者各类设施、设备损坏的，应当按照规定赔偿；违反第七项规定的，处以十元以上五十元以下罚款；
（七）违反第三十四条第一、五、六、七项规定的，责令其改正，可处以五十元以上二百元以下罚款；违反第二项规定的，责令停止违法行为，排除妨碍或者采取其他补救措施，可处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff541ea01a08e41608e7331 := inBand 1000000 5000000
theorem rule_ff8081819ff541ea01a08e41608e7331 (fen : Nat) :
    fine_ff8081819ff541ea01a08e41608e7331 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08e41608e7331 999999, fine_ff8081819ff541ea01a08e41608e7331 1000000, fine_ff8081819ff541ea01a08e41608e7331 5000000, fine_ff8081819ff541ea01a08e41608e7331 5000001) =
    (false, true, true, false) := by decide

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文
第四十六条　违反本条例第十五条规定，破坏、毁损公园等绿地内牡丹植株的，由城市管理部门责令改正；拒不改正的，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081818ba41cb4018bb19ec7624c95 := inBand 20000 200000
theorem rule_ff8081818ba41cb4018bb19ec7624c95 (fen : Nat) :
    fine_ff8081818ba41cb4018bb19ec7624c95 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081818ba41cb4018bb19ec7624c95 19999, fine_ff8081818ba41cb4018bb19ec7624c95 20000, fine_ff8081818ba41cb4018bb19ec7624c95 200000, fine_ff8081818ba41cb4018bb19ec7624c95 200001) =
    (false, true, true, false) := by decide

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文
第三十五条　违反本条例第十七条规定，擅自命名、挂牌县级以上湿地自然公园的，由林业主管部门责令改正，并处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819ff54a6401a08e41a79d508f := inBand 500000 2000000
theorem rule_ff8081819ff54a6401a08e41a79d508f (fen : Nat) :
    fine_ff8081819ff54a6401a08e41a79d508f fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e41a79d508f 499999, fine_ff8081819ff54a6401a08e41a79d508f 500000, fine_ff8081819ff54a6401a08e41a79d508f 2000000, fine_ff8081819ff54a6401a08e41a79d508f 2000001) =
    (false, true, true, false) := by decide

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文
第二十七条　燃气用户有权就燃气收费项目、计价方式、消费数据、服务等事项向燃气经营企业申请查询、复制，燃气经营企业应当自收到申请之日起五个工作日内予以办理。
期限余量 · 「自收到申请之日起五个工作日内」
-/
def left_4028abcc61277793016127d6973e158e := remaining .workday 5
theorem rule_4028abcc61277793016127d6973e158e (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d6973e158e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc61277793016127d6973e158e .workday 4, left_4028abcc61277793016127d6973e158e .workday 5, left_4028abcc61277793016127d6973e158e .workday 6, left_4028abcc61277793016127d6973e158e .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文
第八条　社会团体的名称、住所、法定代表人、负责人变更的，应当自业务主管单位审查同意之日起三十日内，向原登记管理机关申请变更登记。社会团体业务主管单位变更的，应当自新业务主管单位审查同意之日起三十日内，向登记管理机关申请变更登记。
社会团体修改章程，应当自业务主管单位审查同意之日起三十日内，报登记管理机关核准。
期限余量 · 「自新业务主管单位审查同意之日起三十日内」
-/
def left_4028abcc6127779301612846bc6805d7 := remaining .day 30
theorem rule_4028abcc6127779301612846bc6805d7 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612846bc6805d7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612846bc6805d7 .day 29, left_4028abcc6127779301612846bc6805d7 .day 30, left_4028abcc6127779301612846bc6805d7 .day 31, left_4028abcc6127779301612846bc6805d7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文
第十三条　计划用水单位确需增加用水计划指标的，应当向节约用水管理机构提出申请。节约用水管理机构应当自接到申请之日起十个工作日内核定下达，逾期视为同意调整用水计划指标。
用水量大的计划用水单位的用水可能超出用水计划指标时，节约用水管理机构应当及时给予提示。
期限余量 · 「自接到申请之日起十个工作日内」
-/
def left_ff8081818f19d70e018f623c4d555b6f := remaining .workday 10
theorem rule_ff8081818f19d70e018f623c4d555b6f (used : Nat) :
    (∃ r : Int, left_ff8081818f19d70e018f623c4d555b6f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818f19d70e018f623c4d555b6f .workday 9, left_ff8081818f19d70e018f623c4d555b6f .workday 10, left_ff8081818f19d70e018f623c4d555b6f .workday 11, left_ff8081818f19d70e018f623c4d555b6f .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文
第二十二条　单位和个人从事机动车或者机动车驾驶证中介代理业务的，应当依法办理相关经营证照。经营者应当自营业执照签发之日起三十日内将经营登记信息报送公安机关交通管理部门备案。
期限余量 · 「自营业执照签发之日起三十日内」
-/
def left_4028abcc61277793016127e45b3d235c := remaining .day 30
theorem rule_4028abcc61277793016127e45b3d235c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127e45b3d235c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127e45b3d235c .day 29, left_4028abcc61277793016127e45b3d235c .day 30, left_4028abcc61277793016127e45b3d235c .day 31, left_4028abcc61277793016127e45b3d235c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文
第二十条　违反本条例，有下列行为之一的，由县级以上文物行政主管部门或者其他相关行政管理部门责令改正，情节严重的，按照下列规定予以处罚：
（一）违反第十三条规定，擅自移动、损坏邙山陵墓群保护标志、界桩等设施的，处二百元以下罚款；
（二）违反第十四条第（一）、（二）项规定的，处二百元以下罚款；违反第十四条第（三）、
（四）项规定的，处五百元以上二千元以下罚款；违反第十四条第（五）、（六）项规定的，处二千元以上一万元以下罚款；违反第十四条第（七）项规定的，处五千元以上五万元以下罚款，并依法收缴非法所得文物；违反第十四条第（八）项规定的，依照有关法律和本条例的规定予以处罚；
（三）违反第十五条规定，在邙山陵墓群保护范围内擅自进行与保护无关的工程建设或者爆破、钻探、挖掘等作业，危害邙山陵墓群安全的，处五万元以上五十万元以下罚款；
（四）违反第十六条规定，在建设控制地带内进行工程建设时，工程设计方案未履行报批手续，对邙山陵墓群本体和历史风貌造成严重破坏的，处五万元以上三十万元以下罚款。
违反本条例，对邙山陵墓群及其保护设施造成损坏的，应当赔偿损失。因工程建设施工对邙山陵墓群本体和历史风貌造成破坏的，责令拆除违法建筑或者构筑物、恢复原状；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127d42e741346 := inBand 200000 1000000
theorem rule_4028abcc61277793016127d42e741346 (fen : Nat) :
    fine_4028abcc61277793016127d42e741346 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127d42e741346 199999, fine_4028abcc61277793016127d42e741346 200000, fine_4028abcc61277793016127d42e741346 1000000, fine_4028abcc61277793016127d42e741346 1000001) =
    (false, true, true, false) := by decide

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文
第二十五条　违反本条例第十二条第二款规定，损毁、涂改或者擅自移动保护区地理界标和警示标志的，由生态环境主管部门责令恢复原状或者赔偿损失，并可处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081819ff54ab801a08e3f837b6754 := inBand 500000 2000000
theorem rule_ff8081819ff54ab801a08e3f837b6754 (fen : Nat) :
    fine_ff8081819ff54ab801a08e3f837b6754 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e3f837b6754 499999, fine_ff8081819ff54ab801a08e3f837b6754 500000, fine_ff8081819ff54ab801a08e3f837b6754 2000000, fine_ff8081819ff54ab801a08e3f837b6754 2000001) =
    (false, true, true, false) := by decide

/- 《洛阳市隋唐洛阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
原文
第十九条　违反本条例，有下列行为之一的，由市文物行政部门责令改正，情节严重的，按下列规定予以处罚：
（一）违反第十条规定，擅自移动、损坏隋唐洛阳城遗址保护标志、界桩等保护设施的，处二百元以下罚款；
（二）违反第十一条规定，在隋唐洛阳城遗址保护范围内进行与遗址保护无关的工程建设或者爆破、钻探、挖掘等作业，危害遗址安全的，对隋唐洛阳城遗址本体和历史风貌造成破坏的，处五万元以上五十万元以下罚款；擅自建设生活设施的，处二千元以上一万元以下罚款；
（三）违反第十二条规定的，在建设控制地带内进行工程建设时，工程设计方案未履行报批手续，对隋唐洛阳城遗址本体和历史风貌造成破坏的，处五万元以上五十万元以下罚款；
（四）违反第十三条第（一）、（二）项规定的，处二百元以下罚款；违反第十三条第（三）、
（四）项规定的，处五百元以上二千元以下罚款；违反第十三条第（五）、（六）项规定的，处二千元以上一万元以下罚款；违反第十三条第（七）项规定的，处五千元以上五万元以下罚款。
违反本条例，对遗址及其保护设施造成损坏的，应当赔偿损失。因工程建设施工对隋唐洛阳城遗址本体和历史风貌造成破坏的，责令拆除违法建筑或者构筑物、恢复遗址原状，对相关的责任人给予行政处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127ede5f02dac := inBand 500000 5000000
theorem rule_4028abcc61277793016127ede5f02dac (fen : Nat) :
    fine_4028abcc61277793016127ede5f02dac fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127ede5f02dac 499999, fine_4028abcc61277793016127ede5f02dac 500000, fine_4028abcc61277793016127ede5f02dac 5000000, fine_4028abcc61277793016127ede5f02dac 5000001) =
    (false, true, true, false) := by decide

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文
第十三条　申请举行集会、游行、示威的负责人对主管机关不许可的决定不服的，可以自接到通知之日起三日内，向做出决定的主管机关的同级人民政府申请复议。人民政府应当自接到申请复议书之日起三日内做出书面决定，并通知其负责人和主管机关。
期限余量 · 「自接到申请复议书之日起三日内」
-/
def left_4028abcc612777930161284696e805b5 := remaining .day 3
theorem rule_4028abcc612777930161284696e805b5 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161284696e805b5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc612777930161284696e805b5 .day 2, left_4028abcc612777930161284696e805b5 .day 3, left_4028abcc612777930161284696e805b5 .day 4, left_4028abcc612777930161284696e805b5 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文
第二十二条　违反本条例第十七条规定的，由文化主管部门责令限期改正；逾期未改正的，对单位处以五千元以上一万元以下罚款，对个人处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_4028abcc61277793016127e4e11423e8 := inBand 100000 500000
theorem rule_4028abcc61277793016127e4e11423e8 (fen : Nat) :
    fine_4028abcc61277793016127e4e11423e8 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016127e4e11423e8 99999, fine_4028abcc61277793016127e4e11423e8 100000, fine_4028abcc61277793016127e4e11423e8 500000, fine_4028abcc61277793016127e4e11423e8 500001) =
    (false, true, true, false) := by decide

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文
第二十八条　违反本条例第十三条第二款、第三款规定的，由龙门管委会责令停止违法行为，限期恢复原状或者采取其他补救措施，并处二万元以上十万元以下罚款；逾期未恢复原状或者采取有效措施的，责令停止施工。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016127d68aad1582 := inBand 2000000 10000000
theorem rule_4028abcc61277793016127d68aad1582 (fen : Nat) :
    fine_4028abcc61277793016127d68aad1582 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127d68aad1582 1999999, fine_4028abcc61277793016127d68aad1582 2000000, fine_4028abcc61277793016127d68aad1582 10000000, fine_4028abcc61277793016127d68aad1582 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
