import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文
第四十五条　违反本条例第三十七条第五项规定，损毁或者擅自设置、移动、涂改历史建筑保护标志牌的，由市人民政府确定的部门责令其限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，处以五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_ff8081819b697220019bb125815347ac := inBand 50000 500000
theorem rule_ff8081819b697220019bb125815347ac (fen : Nat) :
    fine_ff8081819b697220019bb125815347ac fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081819b697220019bb125815347ac 49999, fine_ff8081819b697220019bb125815347ac 50000, fine_ff8081819b697220019bb125815347ac 500000, fine_ff8081819b697220019bb125815347ac 500001) =
    (false, true, true, false) := by decide

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文
第十八条　市、县、区人民政府市场监管部门应当推广企业开办登记、变更登记全程电子化，与相关部门协调联动，建立企业信息共享互认体系，推动同步联办企业登记相关业务。
一般经营项目的企业开办，申请人提交材料齐全、符合法定形式的，相关部门应当当场办结；不能当场办结的，应当在一个工作日内办结。
市、县、区人民政府市场监管部门施行企业住所告知承诺制。企业可以在本市自主选择主要办事机构所在地，并依法登记为住所。
期限余量 · 「一个工作日内」
-/
def left_ff8081819f12cdb7019f4455d5d87694 := remaining .workday 1
theorem rule_ff8081819f12cdb7019f4455d5d87694 (used : Nat) :
    (∃ r : Int, left_ff8081819f12cdb7019f4455d5d87694 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff8081819f12cdb7019f4455d5d87694 .workday 0, left_ff8081819f12cdb7019f4455d5d87694 .workday 1, left_ff8081819f12cdb7019f4455d5d87694 .workday 2, left_ff8081819f12cdb7019f4455d5d87694 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文
第三十一条　经营管理者应当自经营性公共停车场投入使用后十五个工作日内持下列材料向公安机关备案：
（一）营业执照、不动产权属证明和经营管理者身份证明；
（二）公共停车场设计方案、符合标准和设计规范的设备清单；
（三）经营、服务、安全管理制度和突发事件应急预案。
备案事项发生变更的，应当自变更之日起十个工作日内予以报备。
本条例施行前已经投入使用的经营性公共停车场，经营管理者应当在本条例施行之日起三十日内向公安机关备案。
期限余量 · 「自变更之日起十个工作日内」
-/
def left_ff808181927f093101930943ce470366 := remaining .workday 10
theorem rule_ff808181927f093101930943ce470366 (used : Nat) :
    (∃ r : Int, left_ff808181927f093101930943ce470366 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181927f093101930943ce470366 .workday 9, left_ff808181927f093101930943ce470366 .workday 10, left_ff808181927f093101930943ce470366 .workday 11, left_ff808181927f093101930943ce470366 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文
第二十八条　城市公共供水单位应当按照政府确定的供水价格收取水费，自建设施供水单位应当按照供水用水合同约定价格收取水费。
用户应当按照政府确定的供水价格或者合同约定的价格和计量数值按时缴纳水费。逾期不缴纳水费，经催告仍不缴纳的，供水单位可以按照合同约定采取相应措施。
用户对城市供水单位的水费缴费通知信息有异议的，可以向城市供水单位提出，城市供水单位应当自收到异议之日起三日内予以答复；用户对答复不满意的，可以向城市供水行政主管部门投诉。
期限余量 · 「自收到异议之日起三日内」
-/
def left_ff8081818f19d612018f62351cc82e2e := remaining .day 3
theorem rule_ff8081818f19d612018f62351cc82e2e (used : Nat) :
    (∃ r : Int, left_ff8081818f19d612018f62351cc82e2e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081818f19d612018f62351cc82e2e .day 2, left_ff8081818f19d612018f62351cc82e2e .day 3, left_ff8081818f19d612018f62351cc82e2e .day 4, left_ff8081818f19d612018f62351cc82e2e .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文
第三十九条　违反第二十一条第一款规定的，责令改正；逾期不改正的，依法强制拆除，并可处一千元以上五千元以下罚款；违反第二款规定的，责令限期拆除，逾期未拆除的，依法强制拆除，并可处五千元以上二万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff541ea01a080880aa91dff := inBand 100000 500000
theorem rule_ff8081819ff541ea01a080880aa91dff (fen : Nat) :
    fine_ff8081819ff541ea01a080880aa91dff fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a080880aa91dff 99999, fine_ff8081819ff541ea01a080880aa91dff 100000, fine_ff8081819ff541ea01a080880aa91dff 500000, fine_ff8081819ff541ea01a080880aa91dff 500001) =
    (false, true, true, false) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文
第四十四条　违反本条例第三十四条第二款规定，砍伐、擅自移植古树名木的，处以每株五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8080816eb1afb8016ec07b9e877f42 := inBand 5000000 50000000
theorem rule_ff8080816eb1afb8016ec07b9e877f42 (fen : Nat) :
    fine_ff8080816eb1afb8016ec07b9e877f42 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec07b9e877f42 4999999, fine_ff8080816eb1afb8016ec07b9e877f42 5000000, fine_ff8080816eb1afb8016ec07b9e877f42 50000000, fine_ff8080816eb1afb8016ec07b9e877f42 50000001) =
    (false, true, true, false) := by decide

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文
第三十八条　违反本条例第二十四条规定，损毁、涂改或者擅自移动城市饮用水水源保护区的地理界标和警示标志的，由生态环境主管部门责令恢复原状或者赔偿损失，并可处二千元以上二万元以下罚款。
盗窃、损毁与城市饮用水水源保护相关设施的，由公安机关依照有关法律、法规的规定予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff54a6401a08086bb637365 := inBand 200000 2000000
theorem rule_ff8081819ff54a6401a08086bb637365 (fen : Nat) :
    fine_ff8081819ff54a6401a08086bb637365 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08086bb637365 199999, fine_ff8081819ff54a6401a08086bb637365 200000, fine_ff8081819ff54a6401a08086bb637365 2000000, fine_ff8081819ff54a6401a08086bb637365 2000001) =
    (false, true, true, false) := by decide

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文
第四十一条　违反本条例第二十七条规定的，由农业农村部门责令改正，处五百元以上五千元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_ff8081819ff54ab801a08086231d110f := inBand 50000 500000
theorem rule_ff8081819ff54ab801a08086231d110f (fen : Nat) :
    fine_ff8081819ff54ab801a08086231d110f fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a08086231d110f 49999, fine_ff8081819ff54ab801a08086231d110f 50000, fine_ff8081819ff54ab801a08086231d110f 500000, fine_ff8081819ff54ab801a08086231d110f 500001) =
    (false, true, true, false) := by decide

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文
第二十九条　违反本条例第十二条第四款规定，刻划、涂污、损毁、擅自移动文物保护标志的，由县（区）公安机关或者文物管理单位责令改正，给予警告，可以并处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_2c90e5bb65c68cfd0167f92d67f76976 := inBand 10000 20000
theorem rule_2c90e5bb65c68cfd0167f92d67f76976 (fen : Nat) :
    fine_2c90e5bb65c68cfd0167f92d67f76976 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0167f92d67f76976 9999, fine_2c90e5bb65c68cfd0167f92d67f76976 10000, fine_2c90e5bb65c68cfd0167f92d67f76976 20000, fine_2c90e5bb65c68cfd0167f92d67f76976 20001) =
    (false, true, true, false) := by decide

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文
第四十二条　违反本条例第二十四条规定，建设单位在施工结束后未及时清理现场、清除施工围堰等设施，未恢复原状的，由市、县（区）水行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819ff541ea01a08087307b1df5 := inBand 1000000 5000000
theorem rule_ff8081819ff541ea01a08087307b1df5 (fen : Nat) :
    fine_ff8081819ff541ea01a08087307b1df5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08087307b1df5 999999, fine_ff8081819ff541ea01a08087307b1df5 1000000, fine_ff8081819ff541ea01a08087307b1df5 5000000, fine_ff8081819ff541ea01a08087307b1df5 5000001) =
    (false, true, true, false) := by decide

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文
第四十八条　违反本条例第二十七条第一款规定，有下列行为的，由尉氏县、祥符区人民政府水行政主管部门责令停止违法行为，按照下列规定予以处罚：
（一）在禁止区域野炊的，处二百元以上一千元以下罚款；在禁止区域露营的，处五十元以上二百元以下罚款；
（二）清洗车辆的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081819ff541ea01a08087a4e71dfe := inBand 20000 100000
theorem rule_ff8081819ff541ea01a08087a4e71dfe (fen : Nat) :
    fine_ff8081819ff541ea01a08087a4e71dfe fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819ff541ea01a08087a4e71dfe 19999, fine_ff8081819ff541ea01a08087a4e71dfe 20000, fine_ff8081819ff541ea01a08087a4e71dfe 100000, fine_ff8081819ff541ea01a08087a4e71dfe 100001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
