import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文
第十七条　市管理专利工作的部门处理专利侵权纠纷案件时，专利侵权纠纷案件被请求人以专利权无效为由请求中止案件处理的，应当在答辩期内提出书面申请，并自答辩期届满之日起四十五日内提交专利复审委员会受理专利权无效宣告请求的通知书及有关证据副本。被请求人依法提交专利复审委员会受理通知书及有关证据副本的，市管理专利工作的部门应当自其提交之日起十日内作出是否中止处理的决定，并书面通知当事人。
期限余量 · 「自其提交之日起十日内」
-/
def left_4028abcc6127779301612812a1115328 := remaining .day 10
theorem rule_4028abcc6127779301612812a1115328 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612812a1115328 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_4028abcc6127779301612812a1115328 .day 9, left_4028abcc6127779301612812a1115328 .day 10, left_4028abcc6127779301612812a1115328 .day 11, left_4028abcc6127779301612812a1115328 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文
第十八条　发生学生伤害事故的，学校、学生父母或者其他监护人、第三人可以协商处理事故；当事人不愿协商或者协商不成的，可以书面请求教育行政部门进行调解。教育行政部门应当在受理申请之日起六十日内完成调解。
当事人不愿调解或者调解不成的，可以依法向人民法院起诉。
在事故责任认定结论作出前，学校及其相关单位不得以责任尚未确定为由拒绝履行救护义务。
期限余量 · 「六十日内」
-/
def left_4028abcc6127779301612805e14b478f := remaining .day 60
theorem rule_4028abcc6127779301612805e14b478f (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612805e14b478f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc6127779301612805e14b478f .day 59, left_4028abcc6127779301612805e14b478f .day 60, left_4028abcc6127779301612805e14b478f .day 61, left_4028abcc6127779301612805e14b478f .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文
第十三条　 
市人大常委会代表工作机构、市人民政府办公厅应当分别将代表建议、批评和意见的具体承办单位在确定后的十五个工作日内告知代表，并抄送市人大常委会有关工作机构。
期限余量 · 「十五个工作日内」
-/
def left_4028abcc6127779301612807e70949c9 := remaining .workday 15
theorem rule_4028abcc6127779301612807e70949c9 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612807e70949c9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc6127779301612807e70949c9 .workday 14, left_4028abcc6127779301612807e70949c9 .workday 15, left_4028abcc6127779301612807e70949c9 .workday 16, left_4028abcc6127779301612807e70949c9 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文
第四十九条　市人民代表大会及其常务委员会通过的法规，应当自通过之日起十五日内报请福建省人民代表大会常务委员会批准。
期限余量 · 「自通过之日起十五日内」
-/
def left_ff808181927f0e7b019666ba2eb74c11 := remaining .day 15
theorem rule_ff808181927f0e7b019666ba2eb74c11 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b019666ba2eb74c11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181927f0e7b019666ba2eb74c11 .day 14, left_ff808181927f0e7b019666ba2eb74c11 .day 15, left_ff808181927f0e7b019666ba2eb74c11 .day 16, left_ff808181927f0e7b019666ba2eb74c11 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文
第二十四条　 
听证机构应当在听证会结束后五个工作日内，根据听证记录和合议记录形成听证报告。
听证报告应当包括以下内容：
(一)听证会的时间、地点；
(二)听证内容；
(三)主持人以及参加听证会的其他听证人，陈述人；
(四)陈述人提出的主要意见、观点和理由；
(五)听证人分析处理意见。
期限余量 · 「五个工作日内」
-/
def left_4028abcc6127779301612804ceac4671 := remaining .workday 5
theorem rule_4028abcc6127779301612804ceac4671 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612804ceac4671 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_4028abcc6127779301612804ceac4671 .workday 4, left_4028abcc6127779301612804ceac4671 .workday 5, left_4028abcc6127779301612804ceac4671 .workday 6, left_4028abcc6127779301612804ceac4671 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市人民防空警报设施管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286465a72356
原文
第九条　因城市建设确实需要移动、拆除警报设施的，建设单位应当向警报设施所在地的县（市、区）人民防空主管部门提出书面申请。县（市、区）人民防空主管部门应当自收到申请之日起五日内，提出审核意见并报市人民防空主管部门审批；市人民防空主管部门应当自收到审核意见之日起五日内予以书面答复，不予批准的应当书面说明理由。
移动、拆除、重建警报设施费用由建设单位承担。因移动、拆除造成警报设施损坏的，由建设单位赔偿。
期限余量 · 「自收到审核意见之日起五日内」
-/
def left_4028abcc612777930161286465a72356 := remaining .day 5
theorem rule_4028abcc612777930161286465a72356 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286465a72356 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc612777930161286465a72356 .day 4, left_4028abcc612777930161286465a72356 .day 5, left_4028abcc612777930161286465a72356 .day 6, left_4028abcc612777930161286465a72356 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文
第二十九条　住宅专项维修资金划转业主大会管理前，在紧急情况下申请使用住宅专项维修资金的，申请人按照下列程序办理：
（一）组织专业人员和不少于一定比例的业主代表进行现场勘验、核实，编制紧急维修方案；
（二）向县（市、区）住房和城乡建设主管部门申请紧急使用维修资金首付款；
（三）按照紧急维修方案立即组织维修、更新和改造；
（四）工程竣工验收合格后，通知县（市、区）住房和城乡建设主管部门列支住宅专项维修资金余款。
申请时工程已经竣工验收合格的，申请人按照前款第一项的规定办理，向县（市、区）住房和城乡建设主管部门申请一次性列支住宅专项维修资金。
县（市、区）住房和城乡建设主管部门自收到申请之日起五个工作日内完成审核，审核同意的，及时将住宅专项维修资金划转至申请人指定账户。
期限余量 · 「自收到申请之日起五个工作日内」
-/
def left_ff80818198a7ecd40198dfbd87141c7e := remaining .workday 5
theorem rule_ff80818198a7ecd40198dfbd87141c7e (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd40198dfbd87141c7e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff80818198a7ecd40198dfbd87141c7e .workday 4, left_ff80818198a7ecd40198dfbd87141c7e .workday 5, left_ff80818198a7ecd40198dfbd87141c7e .workday 6, left_ff80818198a7ecd40198dfbd87141c7e .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市保障台湾同胞投资权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663
原文
第十八条　 
台湾同胞投资者认为政府有关部门保障其投资权益方面处理不当的，可以向福州市台商投诉协调中心或有关主管部门投诉。投诉机构受理投诉后，应在二十日内将处理结果答复投诉人。如因投诉事项复杂，不能按时处理完毕的受理机构应向投诉人说明情况。
期限余量 · 「二十日内」
-/
def left_4028abcc6127779301612804c3b34663 := remaining .day 20
theorem rule_4028abcc6127779301612804c3b34663 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612804c3b34663 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_4028abcc6127779301612804c3b34663 .day 19, left_4028abcc6127779301612804c3b34663 .day 20, left_4028abcc6127779301612804c3b34663 .day 21, left_4028abcc6127779301612804c3b34663 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文
第六十五条　违反本条例第三十二条第二款规定，规模化养殖场向水体弃置或者排放畜禽养殖废弃物的，由生态环境主管部门责令限期治理，可以处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def fine_ff8081818e750bc6018f0a3a7cf06f6a := inBand 2000000 20000000
theorem rule_ff8081818e750bc6018f0a3a7cf06f6a (fen : Nat) :
    fine_ff8081818e750bc6018f0a3a7cf06f6a fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081818e750bc6018f0a3a7cf06f6a 1999999, fine_ff8081818e750bc6018f0a3a7cf06f6a 2000000, fine_ff8081818e750bc6018f0a3a7cf06f6a 20000000, fine_ff8081818e750bc6018f0a3a7cf06f6a 20000001) =
    (false, true, true, false) := by decide

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文
第十七条　违反本条例规定，在禁止吸烟的区域吸烟的，由相关主管部门责令改正，并处以二十元罚款；情节严重的，处以一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_4028abcc61277793016127feb4123fe5 := inBand 10000 50000
theorem rule_4028abcc61277793016127feb4123fe5 (fen : Nat) :
    fine_4028abcc61277793016127feb4123fe5 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_4028abcc61277793016127feb4123fe5 9999, fine_4028abcc61277793016127feb4123fe5 10000, fine_4028abcc61277793016127feb4123fe5 50000, fine_4028abcc61277793016127feb4123fe5 50001) =
    (false, true, true, false) := by decide

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文
第四十二条　违反本条例第三十二条第二款规定，未按照历史建筑保护图则、修缮技术规范和保护方案实施维护和修缮历史建筑的，由市历史文化名城保护管理机构责令改正，对单位处五万元以上十万元以下的罚款，对个人处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081817e008eb5017e08b606b01c7b := inBand 1000000 5000000
theorem rule_ff8081817e008eb5017e08b606b01c7b (fen : Nat) :
    fine_ff8081817e008eb5017e08b606b01c7b fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817e008eb5017e08b606b01c7b 999999, fine_ff8081817e008eb5017e08b606b01c7b 1000000, fine_ff8081817e008eb5017e08b606b01c7b 5000000, fine_ff8081817e008eb5017e08b606b01c7b 5000001) =
    (false, true, true, false) := by decide

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文
第三十七条　违反本办法第二十九条第二款规定，擅自处理死亡古树名木的，由古树名木主管部门处每株二千元以上一万元以下的罚款，有违法所得的，没收违法所得。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081818c24df58018c67bc129369c9 := inBand 200000 1000000
theorem rule_ff8081818c24df58018c67bc129369c9 (fen : Nat) :
    fine_ff8081818c24df58018c67bc129369c9 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818c24df58018c67bc129369c9 199999, fine_ff8081818c24df58018c67bc129369c9 200000, fine_ff8081818c24df58018c67bc129369c9 1000000, fine_ff8081818c24df58018c67bc129369c9 1000001) =
    (false, true, true, false) := by decide

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文
第三十五条　违反本条例第十九条规定的，由园林绿化主管部门责令限期改正；逾期未改正的，处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff808181a1440cda01a1800519000f95 := inBand 500000 1000000
theorem rule_ff808181a1440cda01a1800519000f95 (fen : Nat) :
    fine_ff808181a1440cda01a1800519000f95 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff808181a1440cda01a1800519000f95 499999, fine_ff808181a1440cda01a1800519000f95 500000, fine_ff808181a1440cda01a1800519000f95 1000000, fine_ff808181a1440cda01a1800519000f95 1000001) =
    (false, true, true, false) := by decide

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文
第二十七条　 
本办法规定的行政处罚，由市温泉主管部门决定。当事人对处罚决定不服的，可以在收到处罚通知之日起十五日内向福州市人民政府申请复议或直接向人民法院起诉。对期满不履行又不起诉的，由市温泉主管部门申请人民法院强制执行。
期限余量 · 「十五日内」
-/
def left_4028abcc61277793016127ecef872ca7 := remaining .day 15
theorem rule_4028abcc61277793016127ecef872ca7 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127ecef872ca7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127ecef872ca7 .day 14, left_4028abcc61277793016127ecef872ca7 .day 15, left_4028abcc61277793016127ecef872ca7 .day 16, left_4028abcc61277793016127ecef872ca7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文
第二十七条　以划拨方式取得国有建设用地使用权的，建设单位在取得选址意见书后，应当持建设项目的批准文件及有关图纸资料等，向项目所在地城乡规划主管部门申请核发建设用地规划许可证。经审查符合条件的，城乡规划主管部门应当自受理申请之日起三十日内核发建设用地规划许可证。
期限余量 · 「自受理申请之日起三十日内」
-/
def left_4028abcc6127779301612802d94b4479 := remaining .day 30
theorem rule_4028abcc6127779301612802d94b4479 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612802d94b4479 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612802d94b4479 .day 29, left_4028abcc6127779301612802d94b4479 .day 30, left_4028abcc6127779301612802d94b4479 .day 31, left_4028abcc6127779301612802d94b4479 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文
第三十九条　用户在被停止供水期间擅开闸门、塞头用水的，由城市供水行政主管部门责令改正，并可处以三千元以上三万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def fine_4028abcc61277793016128004f9b419c := inBand 300000 3000000
theorem rule_4028abcc61277793016128004f9b419c (fen : Nat) :
    fine_4028abcc61277793016128004f9b419c fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_4028abcc61277793016128004f9b419c 299999, fine_4028abcc61277793016128004f9b419c 300000, fine_4028abcc61277793016128004f9b419c 3000000, fine_4028abcc61277793016128004f9b419c 3000001) =
    (false, true, true, false) := by decide

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文
第二十五条　违反本办法第十一条规定，改变城市总体规划确定的公园用地的，应当按法定程序提请追究单位和个人的行政责任，并责令限期改正或者恢复原状，对直接责任人员处以5000元以上10000元以下罚款。
罚款区间 · 「5000元以上10000元以下罚款」
-/
def fine_4028abcc6127779301612864a98b239a := inBand 500000 1000000
theorem rule_4028abcc6127779301612864a98b239a (fen : Nat) :
    fine_4028abcc6127779301612864a98b239a fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_4028abcc6127779301612864a98b239a 499999, fine_4028abcc6127779301612864a98b239a 500000, fine_4028abcc6127779301612864a98b239a 1000000, fine_4028abcc6127779301612864a98b239a 1000001) =
    (false, true, true, false) := by decide

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文
第二十五条　擅自移动、损毁城市内河界桩或者河长公示牌的，由城市管理行政主管部门责令改正，并处二百元以上一千元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff8081819ff541ea01a04782e9b90689 := inBand 20000 100000
theorem rule_ff8081819ff541ea01a04782e9b90689 (fen : Nat) :
    fine_ff8081819ff541ea01a04782e9b90689 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819ff541ea01a04782e9b90689 19999, fine_ff8081819ff541ea01a04782e9b90689 20000, fine_ff8081819ff541ea01a04782e9b90689 100000, fine_ff8081819ff541ea01a04782e9b90689 100001) =
    (false, true, true, false) := by decide

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文
第十三条　直接或间接向城市公共排水设施排放产业污水的企业、事业单位和个体工商户（以下简称排水户），应征得城市排水设施行政主管部门的同意。
城市排水设施行政主管部门应在受理排水户的排水申请之日起15日内，作出同意申请或不予同意的书面答复。
期限余量 · 「15日内」
-/
def left_ff808181a1440cda01a18002f3430f6b := remaining .day 15
theorem rule_ff808181a1440cda01a18002f3430f6b (used : Nat) :
    (∃ r : Int, left_ff808181a1440cda01a18002f3430f6b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181a1440cda01a18002f3430f6b .day 14, left_ff808181a1440cda01a18002f3430f6b .day 15, left_ff808181a1440cda01a18002f3430f6b .day 16, left_ff808181a1440cda01a18002f3430f6b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文
第三十四条　违反本办法第十四条第二款的规定，侵占、毁损或者移动、改变环境空气质量监测站点的，由市生态环境主管部门或其派出机构责令改正，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff808181a144173201a17ffed1be471b := inBand 5000000 20000000
theorem rule_ff808181a144173201a17ffed1be471b (fen : Nat) :
    fine_ff808181a144173201a17ffed1be471b fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff808181a144173201a17ffed1be471b 4999999, fine_ff808181a144173201a17ffed1be471b 5000000, fine_ff808181a144173201a17ffed1be471b 20000000, fine_ff808181a144173201a17ffed1be471b 20000001) =
    (false, true, true, false) := by decide

/- 《福州市寿山石资源保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
原文
第十六条　 
违反本办法规定，乱挖滥采、采取破坏性方式开采寿山石的，由福州市国土资源行政主管部门，责令停止开采，处以一万元以上三万元以下的罚款，可以吊销采矿许可证。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_4028abcc612777930161285ad4641a33 := inBand 1000000 3000000
theorem rule_4028abcc612777930161285ad4641a33 (fen : Nat) :
    fine_4028abcc612777930161285ad4641a33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161285ad4641a33 999999, fine_4028abcc612777930161285ad4641a33 1000000, fine_4028abcc612777930161285ad4641a33 3000000, fine_4028abcc612777930161285ad4641a33 3000001) =
    (false, true, true, false) := by decide

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文
第三十一条　违反本办法规定，非机动车未在划定的停车点停放的，由有关主管部门处警告或者五元以上五十元以下罚款。
罚款区间 · 「五元以上五十元以下罚款」
-/
def fine_ff808181a1440bbc01a17fffefbb0e24 := inBand 500 5000
theorem rule_ff808181a1440bbc01a17fffefbb0e24 (fen : Nat) :
    fine_ff808181a1440bbc01a17fffefbb0e24 fen = true ↔ 500 ≤ fen ∧ fen - 500 ≤ 4500 :=
  offset_iff 500 5000 fen (by decide)
example : (fine_ff808181a1440bbc01a17fffefbb0e24 499, fine_ff808181a1440bbc01a17fffefbb0e24 500, fine_ff808181a1440bbc01a17fffefbb0e24 5000, fine_ff808181a1440bbc01a17fffefbb0e24 5001) =
    (false, true, true, false) := by decide

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文
第十九条　 
违反本规定，损坏、遮盖、涂改设施保护标志的，由广播电视主管部门处以五百元以上三千元以下的罚款；造成损失的，责令赔偿损失。
罚款区间 · 「五百元以上三千元以下的罚款」
-/
def fine_4028abcc612777930161286370282279 := inBand 50000 300000
theorem rule_4028abcc612777930161286370282279 (fen : Nat) :
    fine_4028abcc612777930161286370282279 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_4028abcc612777930161286370282279 49999, fine_4028abcc612777930161286370282279 50000, fine_4028abcc612777930161286370282279 300000, fine_4028abcc612777930161286370282279 300001) =
    (false, true, true, false) := by decide

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文
第六条　从事建筑垃圾运输的企业应当向市市容环境卫生行政主管部门提出申请并提交相应材料。
市市容环境卫生行政主管部门应当自受理申请之日起十个工作日内作出是否核准的决定，向符合条件的申请企业颁发建筑垃圾准运证，按企业运输车辆数量配发运输标识，并将核发建筑垃圾准运证情况向社会公布。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_ff808181a1440bbc01a18000eee00e35 := remaining .workday 10
theorem rule_ff808181a1440bbc01a18000eee00e35 (used : Nat) :
    (∃ r : Int, left_ff808181a1440bbc01a18000eee00e35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff808181a1440bbc01a18000eee00e35 .workday 9, left_ff808181a1440bbc01a18000eee00e35 .workday 10, left_ff808181a1440bbc01a18000eee00e35 .workday 11, left_ff808181a1440bbc01a18000eee00e35 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文
第二十五条　除抢险救灾、应急援助活动外，志愿服务组织举行重大的志愿服务活动，应当提前将志愿服务计划报送精神文明建设指导机构备案，并在活动结束之日起二十个工作日内将志愿服务活动情况报送精神文明建设指导机构。
期限余量 · 「二十个工作日内」
-/
def left_4028abcc612777930161280105d64276 := remaining .workday 20
theorem rule_4028abcc612777930161280105d64276 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161280105d64276 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_4028abcc612777930161280105d64276 .workday 19, left_4028abcc612777930161280105d64276 .workday 20, left_4028abcc612777930161280105d64276 .workday 21, left_4028abcc612777930161280105d64276 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文
第三十三条　招牌广告设置人搬迁、变更、歇业、解散或者被注销的，应当自行为发生之日起十日内自行拆除原设置的招牌广告。
期限余量 · 「自行为发生之日起十日内」
-/
def left_ff80818179faa812017a2df58c6642fe := remaining .day 10
theorem rule_ff80818179faa812017a2df58c6642fe (used : Nat) :
    (∃ r : Int, left_ff80818179faa812017a2df58c6642fe .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818179faa812017a2df58c6642fe .day 9, left_ff80818179faa812017a2df58c6642fe .day 10, left_ff80818179faa812017a2df58c6642fe .day 11, left_ff80818179faa812017a2df58c6642fe .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文
第二十九条　违反本规定第十八条第四项规定，在摩崖石刻保护范围内损毁、移动、破坏摩崖石刻保护设备、设施的，由文物行政主管部门责令改正，恢复原状，并可以处五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def fine_ff808181927f09310193f7e0e83054ab := inBand 5000 10000
theorem rule_ff808181927f09310193f7e0e83054ab (fen : Nat) :
    fine_ff808181927f09310193f7e0e83054ab fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (fine_ff808181927f09310193f7e0e83054ab 4999, fine_ff808181927f09310193f7e0e83054ab 5000, fine_ff808181927f09310193f7e0e83054ab 10000, fine_ff808181927f09310193f7e0e83054ab 10001) =
    (false, true, true, false) := by decide

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文
第四十五条　未规范停放互联网租赁自行车，影响市容市貌的，由市容环境卫生行政主管部门责令改正，拒不改正的，处以十元以上二十元以下罚款。
互联网租赁自行车经营企业投放车辆不科学，未及时整理随意停放车辆的，由市容环境卫生行政主管部门责令改正，拒不改正的，处以五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_ff808081736bb19d017424e1ea337481 := inBand 500000 1000000
theorem rule_ff808081736bb19d017424e1ea337481 (fen : Nat) :
    fine_ff808081736bb19d017424e1ea337481 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff808081736bb19d017424e1ea337481 499999, fine_ff808081736bb19d017424e1ea337481 500000, fine_ff808081736bb19d017424e1ea337481 1000000, fine_ff808081736bb19d017424e1ea337481 1000001) =
    (false, true, true, false) := by decide

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文
第三十二条　违反本条例第二十二条规定，由水行政主管部门责令停止违法行为，限期恢复原状或者采取补救措施，可以处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff808181a1440bbc01a180040d210e69 := inBand 1000000 5000000
theorem rule_ff808181a1440bbc01a180040d210e69 (fen : Nat) :
    fine_ff808181a1440bbc01a180040d210e69 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181a1440bbc01a180040d210e69 999999, fine_ff808181a1440bbc01a180040d210e69 1000000, fine_ff808181a1440bbc01a180040d210e69 5000000, fine_ff808181a1440bbc01a180040d210e69 5000001) =
    (false, true, true, false) := by decide

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文
第十六条　 
开发利用新增土地时，未同时配套建设防洪排涝设施，或防洪排涝设施建设方案未经水行政主管部门审查同意，或不按防洪排涝设施建设方案施工的，责令立即改正，限期采取补救措施，可以处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_4028abcc6127779301612852b7791265 := inBand 1000000 10000000
theorem rule_4028abcc6127779301612852b7791265 (fen : Nat) :
    fine_4028abcc6127779301612852b7791265 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_4028abcc6127779301612852b7791265 999999, fine_4028abcc6127779301612852b7791265 1000000, fine_4028abcc6127779301612852b7791265 10000000, fine_4028abcc6127779301612852b7791265 10000001) =
    (false, true, true, false) := by decide

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文
第二十九条　违反本条例第二十条第三款规定，未采取措施保护现场并立即报告的，由文物行政主管部门责令改正，造成严重后果的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_2c90e5bb64fa831301654605741902ea := inBand 1000000 5000000
theorem rule_2c90e5bb64fa831301654605741902ea (fen : Nat) :
    fine_2c90e5bb64fa831301654605741902ea fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5bb64fa831301654605741902ea 999999, fine_2c90e5bb64fa831301654605741902ea 1000000, fine_2c90e5bb64fa831301654605741902ea 5000000, fine_2c90e5bb64fa831301654605741902ea 5000001) =
    (false, true, true, false) := by decide

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文
第五十条　违反本条例第二十一条第一款规定，设置水下管线未设置明显禁锚标志的，由海事管理机构责令改正，并对建设单位处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff8081819150458d01916f1005c64dfb := inBand 1000000 3000000
theorem rule_ff8081819150458d01916f1005c64dfb (fen : Nat) :
    fine_ff8081819150458d01916f1005c64dfb fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819150458d01916f1005c64dfb 999999, fine_ff8081819150458d01916f1005c64dfb 1000000, fine_ff8081819150458d01916f1005c64dfb 3000000, fine_ff8081819150458d01916f1005c64dfb 3000001) =
    (false, true, true, false) := by decide

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文
第四十九条　违反本条例第二十八条规定，进行电焊、气焊、气割等可能产生火焰、火花和炽热表面的动火施工作业的，由消防救援机构责令改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808181927f09310193f7ef9c8c5601 := inBand 500000 2000000
theorem rule_ff808181927f09310193f7ef9c8c5601 (fen : Nat) :
    fine_ff808181927f09310193f7ef9c8c5601 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808181927f09310193f7ef9c8c5601 499999, fine_ff808181927f09310193f7ef9c8c5601 500000, fine_ff808181927f09310193f7ef9c8c5601 2000000, fine_ff808181927f09310193f7ef9c8c5601 2000001) =
    (false, true, true, false) := by decide

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文
第四十四条　违反本办法第三十五条第六项规定，捡拾、破坏鸟蛋、鸟巢等干扰鸟类繁殖，或者以鸣笛、追赶等方式惊吓野生水禽的，由市、县（市、区）林业主管部门责令停止违法行为，并予以警告；拒不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181a1440bbc01a1800635da0e99 := inBand 200000 1000000
theorem rule_ff808181a1440bbc01a1800635da0e99 (fen : Nat) :
    fine_ff808181a1440bbc01a1800635da0e99 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181a1440bbc01a1800635da0e99 199999, fine_ff808181a1440bbc01a1800635da0e99 200000, fine_ff808181a1440bbc01a1800635da0e99 1000000, fine_ff808181a1440bbc01a1800635da0e99 1000001) =
    (false, true, true, false) := by decide

/- 《福州市烟花爆竹销售和燃放管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c
原文
第十九条　违反本办法第十条第一款规定，烟花爆竹经营者超过许可证件核定的有效期、品种、规格销售烟花爆竹的，由应急管理部门责令停止非法经营行为，处五万元以上十万元以下罚款，并没收非法经营的烟花爆竹及违法所得。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_2c90e5ba6a291d8f016dfb3c7aec030c := inBand 5000000 10000000
theorem rule_2c90e5ba6a291d8f016dfb3c7aec030c (fen : Nat) :
    fine_2c90e5ba6a291d8f016dfb3c7aec030c fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016dfb3c7aec030c 4999999, fine_2c90e5ba6a291d8f016dfb3c7aec030c 5000000, fine_2c90e5ba6a291d8f016dfb3c7aec030c 10000000, fine_2c90e5ba6a291d8f016dfb3c7aec030c 10000001) =
    (false, true, true, false) := by decide

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文
第十六条　业主委员会应当自选举产生之日起三十日内，将业主大会的成立情况、业主大会议事规则、管理规约及业主委员会委员名单等材料向物业所在地的乡（镇）人民政府或者街道办事处、县（市、区）物业管理主管部门备案。乡（镇）人民政府或者街道办事处应当对依法选举产生的业主委员会出具备案证明。
业主委员会备案的有关内容发生变更的，应当自变更之日起十五日内依照前款规定重新备案。
期限余量 · 「自变更之日起十五日内」
-/
def left_ff808181971b83ab01979fdff379088c := remaining .day 15
theorem rule_ff808181971b83ab01979fdff379088c (used : Nat) :
    (∃ r : Int, left_ff808181971b83ab01979fdff379088c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181971b83ab01979fdff379088c .day 14, left_ff808181971b83ab01979fdff379088c .day 15, left_ff808181971b83ab01979fdff379088c .day 16, left_ff808181971b83ab01979fdff379088c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文
第四十九条　违反本条例规定，未在指定地点分类投放生活垃圾的，由市容环境卫生行政主管部门责令改正，拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff808181a144173201a18001db41474c := inBand 5000000 50000000
theorem rule_ff808181a144173201a18001db41474c (fen : Nat) :
    fine_ff808181a144173201a18001db41474c fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808181a144173201a18001db41474c 4999999, fine_ff808181a144173201a18001db41474c 5000000, fine_ff808181a144173201a18001db41474c 50000000, fine_ff808181a144173201a18001db41474c 50000001) =
    (false, true, true, false) := by decide

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文
第二十五条　 
各级人民政府及其管理部门按照各自职责负责处理私营企业合法权益受侵犯的投诉事宜。受理投诉后，应当在三十日内将处理结果答复投诉人，因投诉事项复杂，不能按时处理完结的，应当向投诉人说明情况。
期限余量 · 「三十日内」
-/
def left_4028abcc6127779301612863fd8b22f6 := remaining .day 30
theorem rule_4028abcc6127779301612863fd8b22f6 (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612863fd8b22f6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612863fd8b22f6 .day 29, left_4028abcc6127779301612863fd8b22f6 .day 30, left_4028abcc6127779301612863fd8b22f6 .day 31, left_4028abcc6127779301612863fd8b22f6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
原文
第十九条　 
违反本条例规定，有下列行为之一的，由卫生行政主管部门责令有关单位、个人限期改正；逾期拒不改正的，对责任单位处以一千元以上五千元以下的罚款，对责任人处以一百元以上五百元以下的罚款；
(一)出现未种、漏种或者迟种卡介苗的，或者未使用统一供应的卡介苗的；
(二)卡介苗接种人员未经培训、考核擅自从事接种工作的；
(三)卫生防疫机构或者医疗保健机构发现卡介苗接种差错事故或者严重异常反应延误报告或者隐瞒不报的；
不报、漏报、迟报肺结核病疫情的，依照有关法律法规的规定处理。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_4028abcc61277793016127f6b0b13718 := inBand 100000 500000
theorem rule_4028abcc61277793016127f6b0b13718 (fen : Nat) :
    fine_4028abcc61277793016127f6b0b13718 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_4028abcc61277793016127f6b0b13718 99999, fine_4028abcc61277793016127f6b0b13718 100000, fine_4028abcc61277793016127f6b0b13718 500000, fine_4028abcc61277793016127f6b0b13718 500001) =
    (false, true, true, false) := by decide

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文
第十六条　 
违反本条例规定，企业事业组织、个体工商户拒报、虚报、瞒报、伪造、篡改和屡次迟报统计资料的，由县级以上人民政府统计机构予以警告，并可以对企业事业组织处以三千元以上五万元以下的罚款，对个体工商户处以三百元以上五千元以下的罚款。
罚款区间 · 「三千元以上五万元以下的罚款」
-/
def fine_4028abcc6127779301612869e93e287e := inBand 300000 5000000
theorem rule_4028abcc6127779301612869e93e287e (fen : Nat) :
    fine_4028abcc6127779301612869e93e287e fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 4700000 :=
  offset_iff 300000 5000000 fen (by decide)
example : (fine_4028abcc6127779301612869e93e287e 299999, fine_4028abcc6127779301612869e93e287e 300000, fine_4028abcc6127779301612869e93e287e 5000000, fine_4028abcc6127779301612869e93e287e 5000001) =
    (false, true, true, false) := by decide

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文
第十六条　 
因国家建设及乡(镇)、村集体建设确需征用、占用控制征用区蔬菜基地的，应在规划选址定点前，报经市蔬菜行政主管部门同意后，按有关规定程序办理用地审批手续。
市蔬菜行政主管部门应在收到申请征用、占用蔬菜基地的全部文件资料之日起30日内，作出同意与否的决定。
期限余量 · 「30日内」
-/
def left_4028abcc612777930161286093da1fb4 := remaining .day 30
theorem rule_4028abcc612777930161286093da1fb4 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161286093da1fb4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161286093da1fb4 .day 29, left_4028abcc612777930161286093da1fb4 .day 30, left_4028abcc612777930161286093da1fb4 .day 31, left_4028abcc612777930161286093da1fb4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文
第五十条　违反本条例规定，轨道交通建设、运营单位有下列行为之一的，由市城乡建设、交通运输等主管部门责令限期改正，并处以五万元以上十万元以下罚款；逾期未改正，严重损害公众利益的，由市交通运输主管部门依法收回经营权：
（一）违反第二十五条规定，安排未经考核合格的驾驶、调度等岗位工作人员上岗的；
（二）违反第三十四条第一款、第二款规定，未履行建设、运营安全职责的；
（三）违反第三十八条第一款规定，未定期对轨道交通进行安全性检查和评价，或者存在安全隐患未及时消除的；
（四）违反第四十四条规定，未采取措施疏导乘客，并适时发布预警的；
（五）违反第四十五条规定，处置安全事故不当，损害公共利益的。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016127f4b9a834d9 := inBand 5000000 10000000
theorem rule_4028abcc61277793016127f4b9a834d9 (fen : Nat) :
    fine_4028abcc61277793016127f4b9a834d9 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127f4b9a834d9 4999999, fine_4028abcc61277793016127f4b9a834d9 5000000, fine_4028abcc61277793016127f4b9a834d9 10000000, fine_4028abcc61277793016127f4b9a834d9 10000001) =
    (false, true, true, false) := by decide

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文
第二十六条　 
违反本条例第二十一条第一款规定的，由爱国卫生主管部门责令限期改正，逾期不改正的，处以三千元以上五千元以下的罚款。
违反本条例第二十一条第二款、第二十二条第三款规定的，由爱国卫生主管部门责令限期改正，逾期不改正的，处以一千元以上三千元以下的罚款。
违反本条例第二十二条第二款规定的，由爱国卫生主管部门责令限期改正，没收违法所得，并处以违法所得三倍以上五倍以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_4028abcc61277793016127f9b7d03a77 := inBand 100000 300000
theorem rule_4028abcc61277793016127f9b7d03a77 (fen : Nat) :
    fine_4028abcc61277793016127f9b7d03a77 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_4028abcc61277793016127f9b7d03a77 99999, fine_4028abcc61277793016127f9b7d03a77 100000, fine_4028abcc61277793016127f9b7d03a77 300000, fine_4028abcc61277793016127f9b7d03a77 300001) =
    (false, true, true, false) := by decide

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文
第二十三条　违反本规定第十条规定，冒用代表性传承人、保护单位的名义开展非物质文化遗产传承、传播活动的，由文化主管部门责令限期改正；逾期不改正的，对单位处一万元以上三万元以下罚款，对个人处三千元以上一万元以下罚款；情节严重的，对单位处三万元以上五万元以下罚款，对个人处一万元以上三万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def fine_ff80808175265dd401768eea5dcc1223 := inBand 3000000 5000000
theorem rule_ff80808175265dd401768eea5dcc1223 (fen : Nat) :
    fine_ff80808175265dd401768eea5dcc1223 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (fine_ff80808175265dd401768eea5dcc1223 2999999, fine_ff80808175265dd401768eea5dcc1223 3000000, fine_ff80808175265dd401768eea5dcc1223 5000000, fine_ff80808175265dd401768eea5dcc1223 5000001) =
    (false, true, true, false) := by decide

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文
第十三条　 
电力行政管理部门对窃电案件应当自立案之日起三十日内按下列规定作出处理：
(一)对不能认定窃电行为的，予以撤销；
(二)对事实清楚，证据确凿的，作出行政处罚决定；
(三)构成犯罪的，依法移送公安机关处理。
期限余量 · 「自立案之日起三十日内」
-/
def left_4028abcc61277793016127f9c1853a83 := remaining .day 30
theorem rule_4028abcc61277793016127f9c1853a83 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127f9c1853a83 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127f9c1853a83 .day 29, left_4028abcc61277793016127f9c1853a83 .day 30, left_4028abcc61277793016127f9c1853a83 .day 31, left_4028abcc61277793016127f9c1853a83 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文
第三十三条　 
违反本条例第二十八条规定的，由风景名胜区管理机构或者有关部门责令其停止违法行为，并处以五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def fine_4028abcc61277793016127fe71f13f9a := inBand 50000 500000
theorem rule_4028abcc61277793016127fe71f13f9a (fen : Nat) :
    fine_4028abcc61277793016127fe71f13f9a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_4028abcc61277793016127fe71f13f9a 49999, fine_4028abcc61277793016127fe71f13f9a 50000, fine_4028abcc61277793016127fe71f13f9a 500000, fine_4028abcc61277793016127fe71f13f9a 500001) =
    (false, true, true, false) := by decide

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文
第二十三条　 
违反本办法第九条第二款、第十条第二款规定的，由农业、渔业行政主管部门处以一千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc612777930161286085741fa2 := inBand 100000 1000000
theorem rule_4028abcc612777930161286085741fa2 (fen : Nat) :
    fine_4028abcc612777930161286085741fa2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc612777930161286085741fa2 99999, fine_4028abcc612777930161286085741fa2 100000, fine_4028abcc612777930161286085741fa2 1000000, fine_4028abcc612777930161286085741fa2 1000001) =
    (false, true, true, false) := by decide

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文
第二十三条　违反本条例第六条规定，由国土资源行政主管部门责令停止违法行为，没收违法所得，并处以一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_4028abcc61277793016127ed8d152d48 := inBand 100000 300000
theorem rule_4028abcc61277793016127ed8d152d48 (fen : Nat) :
    fine_4028abcc61277793016127ed8d152d48 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_4028abcc61277793016127ed8d152d48 99999, fine_4028abcc61277793016127ed8d152d48 100000, fine_4028abcc61277793016127ed8d152d48 300000, fine_4028abcc61277793016127ed8d152d48 300001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
