import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文
第十八条　不动产登记机构应当自受理不动产登记申请之日起三十日内办结不动产登记手续，法律另有规定的除外。
公告时间不计入前款规定时限。
期限余量 · 「自受理不动产登记申请之日起三十日内」
-/
def left_ff8080816eb1afb8016ebaccbfdc6b2c := remaining .day 30
theorem rule_ff8080816eb1afb8016ebaccbfdc6b2c (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebaccbfdc6b2c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ebaccbfdc6b2c .day 29, left_ff8080816eb1afb8016ebaccbfdc6b2c .day 30, left_ff8080816eb1afb8016ebaccbfdc6b2c .day 31, left_ff8080816eb1afb8016ebaccbfdc6b2c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文
第十七条　专业技术人员和管理人员接受继续教育的权利受到侵害时，可以向所在单位的上级主管部门提出申诉；无主管部门的单位可以向所在区、县人事行政部门提出申诉。接受申诉的部门应当在收到申诉书之日起三十日内作出处理决定，并答复本人。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127c7296b0800 := remaining .day 30
theorem rule_4028abcc61277793016127c7296b0800 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c7296b0800 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127c7296b0800 .day 29, left_4028abcc61277793016127c7296b0800 .day 30, left_4028abcc61277793016127c7296b0800 .day 31, left_4028abcc61277793016127c7296b0800 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文
第十八条　违反本条例第五条、第六条第（一）、（二）、（三）、（四）、（五）、（七）项规定的，依照《中华人民共和国产品质量法》予以处罚。对直接负责的主管人员和其他责任人员，可处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebbd219872877 := inBand 500000 3000000
theorem rule_ff8080816eb1afb8016ebbd219872877 (fen : Nat) :
    fine_ff8080816eb1afb8016ebbd219872877 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebbd219872877 499999, fine_ff8080816eb1afb8016ebbd219872877 500000, fine_ff8080816eb1afb8016ebbd219872877 3000000, fine_ff8080816eb1afb8016ebbd219872877 3000001) =
    (false, true, true, false) := by decide

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文
第十五条　对代表在市人民代表大会会议期间提出的建议、批评和意见，应当自大会闭幕之日起七日内交办。
对代表在市人民代表大会闭会期间提出的建议、批评和意见，应当自接收之日起五日内交办。
期限余量 · 「自大会闭幕之日起七日内」
-/
def left_ff808181857bca5e018585d71e6d1acd := remaining .day 7
theorem rule_ff808181857bca5e018585d71e6d1acd (used : Nat) :
    (∃ r : Int, left_ff808181857bca5e018585d71e6d1acd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181857bca5e018585d71e6d1acd .day 6, left_ff808181857bca5e018585d71e6d1acd .day 7, left_ff808181857bca5e018585d71e6d1acd .day 8, left_ff808181857bca5e018585d71e6d1acd .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文
第十六条　代表大会闭会期间提出的代表议案内容属于常务委员会职权范围，代表要求在闭会期间处理的，常务委员会代表工作机构应当自收到代表议案之日起十五日内，在征询有关方面意见的基础上，提出议案处理的具体建议，由主任会议决定是否交由有关专门委员会审议。
代表大会闭会期间提出的代表议案，代表未要求在闭会期间处理的，市人民代表大会下一次会议举行时，常务委员会代表工作机构应当将有关代表议案送交大会秘书处，与会议期间提出的代表议案一并处理。
期限余量 · 「自收到代表议案之日起十五日内」
-/
def left_ff808181857bca5e018585d71e351aca := remaining .day 15
theorem rule_ff808181857bca5e018585d71e351aca (used : Nat) :
    (∃ r : Int, left_ff808181857bca5e018585d71e351aca .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181857bca5e018585d71e351aca .day 14, left_ff808181857bca5e018585d71e351aca .day 15, left_ff808181857bca5e018585d71e351aca .day 16, left_ff808181857bca5e018585d71e351aca .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文
第十条　人民政府、监察委员会、人民法院或者人民检察院应当在人大常委会举行会议的二十日前，由其办事机构将专项工作报告送交有关专门委员会或者人大常委会有关工作机构征求意见。有关专门委员会或者人大常委会有关工作机构应当在收到报告后的五日内提出意见并予以反馈。人民政府、监察委员会、人民法院或者人民检察院对报告进行修改后，在常委会举行会议的十日前送交人大常委会办公厅（室）。
期限余量 · 「五日内」
-/
def left_ff808181989c88400198a7e65095118c := remaining .day 5
theorem rule_ff808181989c88400198a7e65095118c (used : Nat) :
    (∃ r : Int, left_ff808181989c88400198a7e65095118c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff808181989c88400198a7e65095118c .day 4, left_ff808181989c88400198a7e65095118c .day 5, left_ff808181989c88400198a7e65095118c .day 6, left_ff808181989c88400198a7e65095118c .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文
第三十四条　制定机关根据法制工作委员会的书面审查意见修改、废止规范性文件的，应当自规范性文件修改或者废止之日起三十日内向本级人大常委会书面报告有关情况。
制定机关应当将修改后的规范性文件、修改或者废止规范性文件的决定，依照本条例的有关规定，报送本级人大常委会备案。
期限余量 · 「自规范性文件修改或者废止之日起三十日内」
-/
def left_ff80818192289187019275c3a1320958 := remaining .day 30
theorem rule_ff80818192289187019275c3a1320958 (used : Nat) :
    (∃ r : Int, left_ff80818192289187019275c3a1320958 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818192289187019275c3a1320958 .day 29, left_ff80818192289187019275c3a1320958 .day 30, left_ff80818192289187019275c3a1320958 .day 31, left_ff80818192289187019275c3a1320958 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文
第二十七条　企业应当在工资集体协议签订后十日内，将工资集体协议文本和工资集体协商会议记录及相关材料报送劳动行政部门备案。
劳动行政部门对工资集体协议有违反法律法规规定情形的，应当自收到备案材料之日起十五日内向企业提出，要求双方再行协商。
期限余量 · 「自收到备案材料之日起十五日内」
-/
def left_4028abcc61277793016127c415c804fa := remaining .day 15
theorem rule_4028abcc61277793016127c415c804fa (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c415c804fa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127c415c804fa .day 14, left_4028abcc61277793016127c415c804fa .day 15, left_4028abcc61277793016127c415c804fa .day 16, left_4028abcc61277793016127c415c804fa .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文
第三十二条　市住房公积金管理中心应当自受理住房公积金贷款申请之日起五日内作出是否准予贷款的决定，并通知申请人；准予贷款的，由受委托银行办理贷款手续。
住房公积金贷款的风险，由市住房公积金管理中心承担。
期限余量 · 「自受理住房公积金贷款申请之日起五日内」
-/
def left_4028abcc612777930161288d6d4b43d2 := remaining .day 5
theorem rule_4028abcc612777930161288d6d4b43d2 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288d6d4b43d2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_4028abcc612777930161288d6d4b43d2 .day 4, left_4028abcc612777930161288d6d4b43d2 .day 5, left_4028abcc612777930161288d6d4b43d2 .day 6, left_4028abcc612777930161288d6d4b43d2 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文
第四十一条　用热户违反本条例规定，有下列行为之一的，由区供热办公室责令限期改正；逾期不改正的，处五百元以上三千元以下罚款；给其他用热户造成损失的，依法予以赔偿：
（一）拆卸、改装供热设施影响其他用热户正常用热的；
（二）干扰热计量装置正常计量的；
（三）排放和取用供热管道内热水的。
罚款区间 · 「五百元以上三千元以下罚款」
-/
def fine_ff8080816eb1afb8016ec02b8e586f64 := inBand 50000 300000
theorem rule_ff8080816eb1afb8016ec02b8e586f64 (fen : Nat) :
    fine_ff8080816eb1afb8016ec02b8e586f64 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec02b8e586f64 49999, fine_ff8080816eb1afb8016ec02b8e586f64 50000, fine_ff8080816eb1afb8016ec02b8e586f64 300000, fine_ff8080816eb1afb8016ec02b8e586f64 300001) =
    (false, true, true, false) := by decide

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文
第二十八条　用户对用电量、电价和电费，可以向供电企业查询。用户对查询结果有异议的，供电企业应当自受理申请之日起五日内答复。供电企业逾期不答复的，用户可以向电力管理部门投诉。
期限余量 · 「自受理申请之日起五日内」
-/
def left_ff80808175265dd401752a4be9b8036f := remaining .day 5
theorem rule_ff80808175265dd401752a4be9b8036f (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401752a4be9b8036f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff80808175265dd401752a4be9b8036f .day 4, left_ff80808175265dd401752a4be9b8036f .day 5, left_ff80808175265dd401752a4be9b8036f .day 6, left_ff80808175265dd401752a4be9b8036f .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文
第二十三条　公民、法人和其他组织申请获取有条件开放的政务数据，可以通过开放平台向数据提供单位提出申请。
政务数据提供单位应当及时受理数据开放申请，自受理申请之日起两个工作日内，通过开放平台向申请方开放所需数据；不同意开放的，应当说明理由并提供依据。
期限余量 · 「自受理申请之日起两个工作日内」
-/
def left_2c90e5bb65c68cfd0167ee680a6e49d3 := remaining .workday 2
theorem rule_2c90e5bb65c68cfd0167ee680a6e49d3 (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd0167ee680a6e49d3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (left_2c90e5bb65c68cfd0167ee680a6e49d3 .workday 1, left_2c90e5bb65c68cfd0167ee680a6e49d3 .workday 2, left_2c90e5bb65c68cfd0167ee680a6e49d3 .workday 3, left_2c90e5bb65c68cfd0167ee680a6e49d3 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文
第十九条　违反本条例第九条规定的，由公交治安管理部门责令限期改正；逾期不改的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_4028abcc612777930161283ce3737c5a := inBand 50000 200000
theorem rule_4028abcc612777930161283ce3737c5a (fen : Nat) :
    fine_4028abcc612777930161283ce3737c5a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc612777930161283ce3737c5a 49999, fine_4028abcc612777930161283ce3737c5a 50000, fine_4028abcc612777930161283ce3737c5a 200000, fine_4028abcc612777930161283ce3737c5a 200001) =
    (false, true, true, false) := by decide

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文
第三十九条　单位违反本条例规定，有下列行为之一的，由消防救援机构责令改正，处五千元以上五万元以下罚款：
（一）埋压、圈占、遮挡消火栓的；
（二）占用、堵塞、封闭消防车通道，妨碍消防车通行的；
（三）在公路和城乡道路设置限高限宽等设施，未落实保障灾害发生后消防车顺畅通过应急措施的。
个人有前款第一项、第二项行为之一的，由消防救援机构或者乡镇人民政府、街道办事处给予警告或者五百元以下罚款。
有本条第一款规定的行为，经责令改正拒不改正的，依法强制执行，所需费用由违法行为人承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff808181922895160192799bd23478c6 := inBand 500000 5000000
theorem rule_ff808181922895160192799bd23478c6 (fen : Nat) :
    fine_ff808181922895160192799bd23478c6 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff808181922895160192799bd23478c6 499999, fine_ff808181922895160192799bd23478c6 500000, fine_ff808181922895160192799bd23478c6 5000000, fine_ff808181922895160192799bd23478c6 5000001) =
    (false, true, true, false) := by decide

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文
第二十七条　违反本条例规定，未采取必要的安全防护措施施工，造成公共电信基础设施损坏或者通信阻断的，由市电信管理部门责令改正；拒不改正的，处以一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_4028abcc612777930161282f2b2c729c := inBand 1000000 3000000
theorem rule_4028abcc612777930161282f2b2c729c (fen : Nat) :
    fine_4028abcc612777930161282f2b2c729c fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_4028abcc612777930161282f2b2c729c 999999, fine_4028abcc612777930161282f2b2c729c 1000000, fine_4028abcc612777930161282f2b2c729c 3000000, fine_4028abcc612777930161282f2b2c729c 3000001) =
    (false, true, true, false) := by decide

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文
第三十一条　违反本条例第二十六条第一款规定，擅自在公园内举办展览、庙会、演出或者拍摄电影、电视剧的，由城市管理综合行政执法部门责令停止违法行为，限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施的，处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_4028abcc61277793016127c6fd7f07d3 := inBand 500000 3000000
theorem rule_4028abcc61277793016127c6fd7f07d3 (fen : Nat) :
    fine_4028abcc61277793016127c6fd7f07d3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127c6fd7f07d3 499999, fine_4028abcc61277793016127c6fd7f07d3 500000, fine_4028abcc61277793016127c6fd7f07d3 3000000, fine_4028abcc61277793016127c6fd7f07d3 3000001) =
    (false, true, true, false) := by decide

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文
第三十条　建设单位实施涉路施工活动，应当按照国家规定向公路管理部门提出申请。
公路管理部门应当自受理申请之日起十个工作日内作出许可或者不予许可的决定；影响交通安全的，应当征得公安交通管理部门的同意；涉及收费公路的，应当征求收费公路经营企业的意见；不予许可的，公路管理部门应当书面通知申请人并说明理由。
期限余量 · 「自受理申请之日起十个工作日内」
-/
def left_2c90e5b9681cdbbd016835beb3b10891 := remaining .workday 10
theorem rule_2c90e5b9681cdbbd016835beb3b10891 (used : Nat) :
    (∃ r : Int, left_2c90e5b9681cdbbd016835beb3b10891 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_2c90e5b9681cdbbd016835beb3b10891 .workday 9, left_2c90e5b9681cdbbd016835beb3b10891 .workday 10, left_2c90e5b9681cdbbd016835beb3b10891 .workday 11, left_2c90e5b9681cdbbd016835beb3b10891 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文
第二十一条　市公安机关设立犬类留检所。犬类留检所收容的犬，自收容之日起三日内可以被认领、领养；无人认领、领养的，由公安机关处理。收容犬因病死亡，犬尸应当进行无害化处理。
期限余量 · 「自收容之日起三日内」
-/
def left_4028abcc61277793016127d003f30fd1 := remaining .day 3
theorem rule_4028abcc61277793016127d003f30fd1 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d003f30fd1 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016127d003f30fd1 .day 2, left_4028abcc61277793016127d003f30fd1 .day 3, left_4028abcc61277793016127d003f30fd1 .day 4, left_4028abcc61277793016127d003f30fd1 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文
第四十九条　未取得拖拉机、联合收割机操作证件而操作拖拉机、联合收割机的，由区农业机械化主管部门责令改正，处一百元以上五百元以下罚款。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def fine_ff8080816fbc57c1016fcae57063176c := inBand 10000 50000
theorem rule_ff8080816fbc57c1016fcae57063176c (fen : Nat) :
    fine_ff8080816fbc57c1016fcae57063176c fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (fine_ff8080816fbc57c1016fcae57063176c 9999, fine_ff8080816fbc57c1016fcae57063176c 10000, fine_ff8080816fbc57c1016fcae57063176c 50000, fine_ff8080816fbc57c1016fcae57063176c 50001) =
    (false, true, true, false) := by decide

/- 《天津市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a9fe1a2f09
原文
第二十一条　村集体经济组织成员有权对村集体资产经营管理情况通过民主理财监督小组提出查询，村集体经济组织管理机构应当在10日内作出答复。
期限余量 · 「10日内」
-/
def left_ff8080816eea6bee016ef8a9fe1a2f09 := remaining .day 10
theorem rule_ff8080816eea6bee016ef8a9fe1a2f09 (used : Nat) :
    (∃ r : Int, left_ff8080816eea6bee016ef8a9fe1a2f09 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8080816eea6bee016ef8a9fe1a2f09 .day 9, left_ff8080816eea6bee016ef8a9fe1a2f09 .day 10, left_ff8080816eea6bee016ef8a9fe1a2f09 .day 11, left_ff8080816eea6bee016ef8a9fe1a2f09 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文
第二十一条　承担农民教育培训的机构有以下情形之一的，由农业和其他行政主管部门依照各自职权责令限期改正，并视情节可处二万元以上十万元以下罚款；有违法所得的，退还所收费用后没收违法所得；构成犯罪的，依法追究刑事责任：
(一)发布虚假招生简章，骗取钱财的；
(二)非法颁发或者伪造学历证书、结业证书、培训证书、职业资格证书的；
(三)弄虚作假、骗取补助经费的；
(四)未按规定对招收学员开展教育培训活动，产生恶劣社会影响的。
承担农民教育培训的机构有前款情形的，有关行政主管部门可以终止该机构承担农民教育培训的任务。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_4028abcc61277793016127cf2aa20f0d := inBand 2000000 10000000
theorem rule_4028abcc61277793016127cf2aa20f0d (fen : Nat) :
    fine_4028abcc61277793016127cf2aa20f0d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_4028abcc61277793016127cf2aa20f0d 1999999, fine_4028abcc61277793016127cf2aa20f0d 2000000, fine_4028abcc61277793016127cf2aa20f0d 10000000, fine_4028abcc61277793016127cf2aa20f0d 10000001) =
    (false, true, true, false) := by decide

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文
第四十条　违反本条例规定，流动销售农药的，由农药监督管理机构没收其农药，并处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8080816eb1afb8016ebc097369329b := inBand 20000 200000
theorem rule_ff8080816eb1afb8016ebc097369329b (fen : Nat) :
    fine_ff8080816eb1afb8016ebc097369329b fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebc097369329b 19999, fine_ff8080816eb1afb8016ebc097369329b 20000, fine_ff8080816eb1afb8016ebc097369329b 200000, fine_ff8080816eb1afb8016ebc097369329b 200001) =
    (false, true, true, false) := by decide

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文
第二十条　听证机构应当在听证会结束后认真研究听证意见，并在十五个工作日内提出听证报告。
听证报告包括下列内容：
(一)听证会的基本情况；
(二)听证会上提出的主要观点和理由；
(三)需要报告的其他情况。
听证报告作为起草、审议地方性法规草案或者提出修改意见的重要参考，印发常务委员会组成人员和相关部门。
期限余量 · 「十五个工作日内」
-/
def left_4028abcc61277793016128384d1877c6 := remaining .workday 15
theorem rule_4028abcc61277793016128384d1877c6 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128384d1877c6 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_4028abcc61277793016128384d1877c6 .workday 14, left_4028abcc61277793016128384d1877c6 .workday 15, left_4028abcc61277793016128384d1877c6 .workday 16, left_4028abcc61277793016128384d1877c6 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文
第六十八条　不遵守市和区人民政府及其动物防疫主管部门依法作出的有关控制动物疫病规定的，或者藏匿、转移、盗掘已被依法隔离、封存、处理的动物和动物产品的，由动物防疫主管部门责令改正，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081817b149f83017b2a4ecb842580 := inBand 300000 3000000
theorem rule_ff8081817b149f83017b2a4ecb842580 (fen : Nat) :
    fine_ff8081817b149f83017b2a4ecb842580 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081817b149f83017b2a4ecb842580 299999, fine_ff8081817b149f83017b2a4ecb842580 300000, fine_ff8081817b149f83017b2a4ecb842580 3000000, fine_ff8081817b149f83017b2a4ecb842580 3000001) =
    (false, true, true, false) := by decide

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文
第二十条　劳动保障行政部门对违法行为的查处，应当自立案之日起六十日内结案；案情复杂的，可以适当延长，但延长期限不得超过三十日。
期限余量 · 「自立案之日起六十日内」
-/
def left_ff8080816eea6bee016ef8a56b812ef3 := remaining .day 60
theorem rule_ff8080816eea6bee016ef8a56b812ef3 (used : Nat) :
    (∃ r : Int, left_ff8080816eea6bee016ef8a56b812ef3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8080816eea6bee016ef8a56b812ef3 .day 59, left_ff8080816eea6bee016ef8a56b812ef3 .day 60, left_ff8080816eea6bee016ef8a56b812ef3 .day 61, left_ff8080816eea6bee016ef8a56b812ef3 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文
第三十一条　对于公布的选民名单有不同意见的，可以在选民名单公布之日起五日内向选举委员会提出申诉，选举委员会应当在三日内作出处理决定。申诉人对处理决定不服的，可以在选举日的五日以前向选举委员会所在地的区人民法院起诉，人民法院应当在选举日以前作出判决。人民法院的判决为最后决定。
期限余量 · 「三日内」
-/
def left_ff8081819cf9f588019d7647694e4f1d := remaining .day 3
theorem rule_ff8081819cf9f588019d7647694e4f1d (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f588019d7647694e4f1d .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819cf9f588019d7647694e4f1d .day 2, left_ff8081819cf9f588019d7647694e4f1d .day 3, left_ff8081819cf9f588019d7647694e4f1d .day 4, left_ff8081819cf9f588019d7647694e4f1d .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文
第十九条　对医患双方当事人符合受理条件的调解申请，市医疗纠纷人民调解委员会应当自接到调解申请之日起三日内予以受理。医患双方当事人已经向人民法院提起诉讼的，市医疗纠纷人民调解委员会不再受理其调解申请。
期限余量 · 「自接到调解申请之日起三日内」
-/
def left_4028abcc61277793016127c419a604fe := remaining .day 3
theorem rule_4028abcc61277793016127c419a604fe (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c419a604fe .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016127c419a604fe .day 2, left_4028abcc61277793016127c419a604fe .day 3, left_4028abcc61277793016127c419a604fe .day 4, left_4028abcc61277793016127c419a604fe .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文
第四十四条　违反本条例第二十九条规定，擅自迁移、拆除历史风貌建筑的，由房地产行政管理部门责令限期改正、恢复原状，并可处以五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebffaec346638 := inBand 5000000 50000000
theorem rule_ff8080816eb1afb8016ebffaec346638 (fen : Nat) :
    fine_ff8080816eb1afb8016ebffaec346638 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebffaec346638 4999999, fine_ff8080816eb1afb8016ebffaec346638 5000000, fine_ff8080816eb1afb8016ebffaec346638 50000000, fine_ff8080816eb1afb8016ebffaec346638 50000001) =
    (false, true, true, false) := by decide

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文
第三十三条　餐饮服务经营者违反本规定，设置最低消费额的，由市场监督管理部门责令改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081817b149d62017b2a3dc5eb2617 := inBand 100000 500000
theorem rule_ff8081817b149d62017b2a3dc5eb2617 (fen : Nat) :
    fine_ff8081817b149d62017b2a3dc5eb2617 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081817b149d62017b2a3dc5eb2617 99999, fine_ff8081817b149d62017b2a3dc5eb2617 100000, fine_ff8081817b149d62017b2a3dc5eb2617 500000, fine_ff8081817b149d62017b2a3dc5eb2617 500001) =
    (false, true, true, false) := by decide

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文
第四十一条　个人、法人或者非法人组织未经登记，从事本条例第三条规定的司法鉴定业务的，市司法行政部门应当责令其停止司法鉴定活动，没收违法所得，并处违法所得一倍以上三倍以下的罚款，没有违法所得的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5b96c128b4c016d81ea09712f1e := inBand 1000000 3000000
theorem rule_2c90e5b96c128b4c016d81ea09712f1e (fen : Nat) :
    fine_2c90e5b96c128b4c016d81ea09712f1e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016d81ea09712f1e 999999, fine_2c90e5b96c128b4c016d81ea09712f1e 1000000, fine_2c90e5b96c128b4c016d81ea09712f1e 3000000, fine_2c90e5b96c128b4c016d81ea09712f1e 3000001) =
    (false, true, true, false) := by decide

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文
第九条　供水、供电、供气、供热、排水等施工单位，应当按照与房地产开发企业签订的配套工程建设合同组织施工，确保工程质量，按期交付验收。
供水、供电、供气、供热、排水等专业经营服务单位，应当自房地产开发企业提出配套工程竣工验收申请之日起七个工作日内验收完毕；验收合格的，应当在三个工作日内，向房地产开发企业出具配套证明。
期限余量 · 「自房地产开发企业提出配套工程竣工验收申请之日起七个工作日内」
-/
def left_ff8080816eea6bee016ef80c3e4d2dd4 := remaining .workday 7
theorem rule_ff8080816eea6bee016ef80c3e4d2dd4 (used : Nat) :
    (∃ r : Int, left_ff8080816eea6bee016ef80c3e4d2dd4 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_ff8080816eea6bee016ef80c3e4d2dd4 .workday 6, left_ff8080816eea6bee016ef80c3e4d2dd4 .workday 7, left_ff8080816eea6bee016ef80c3e4d2dd4 .workday 8, left_ff8080816eea6bee016ef80c3e4d2dd4 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文
第二十五条　图书、报刊印刷企业接受委托印刷境外的图书、报刊，应当报市出版行政部门审核，经批准后方可印刷。
市出版行政部门应当自受理申请之日起二十日内作出批准或者不予批准的决定，并书面通知申请单位；不批准的，应当说明理由。
印刷的境外图书、报刊必须全部运输出境，不得在境内发行、散发。
期限余量 · 「自受理申请之日起二十日内」
-/
def left_ff8080816eea6bee016efcca493b3b8a := remaining .day 20
theorem rule_ff8080816eea6bee016efcca493b3b8a (used : Nat) :
    (∃ r : Int, left_ff8080816eea6bee016efcca493b3b8a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8080816eea6bee016efcca493b3b8a .day 19, left_ff8080816eea6bee016efcca493b3b8a .day 20, left_ff8080816eea6bee016efcca493b3b8a .day 21, left_ff8080816eea6bee016efcca493b3b8a .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文
第四十条　依法完成征地前期工作后，区人民政府方可申请征收土地，报有批准权的人民政府批准。
征收土地申请经依法批准后，区人民政府应当自收到批准文件之日起十五个工作日内，在拟征收土地所在的乡镇和村、村民小组范围内发布征收土地公告，公布征收范围、征收时间等具体工作安排，对个别未达成征地补偿安置协议的应当作出征地补偿安置决定，并依法组织实施。
期限余量 · 「自收到批准文件之日起十五个工作日内」
-/
def left_ff8081817d7e735a017d8e9144b21d00 := remaining .workday 15
theorem rule_ff8081817d7e735a017d8e9144b21d00 (used : Nat) :
    (∃ r : Int, left_ff8081817d7e735a017d8e9144b21d00 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff8081817d7e735a017d8e9144b21d00 .workday 14, left_ff8081817d7e735a017d8e9144b21d00 .workday 15, left_ff8081817d7e735a017d8e9144b21d00 .workday 16, left_ff8081817d7e735a017d8e9144b21d00 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文
第五十七条　违反本条例规定，向农用地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣等的，由生态环境主管部门责令改正，处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上二百万元以下的罚款，并可以依法将案件移送公安机关，由公安机关依照《中华人民共和国土壤污染防治法》的规定对直接负责的主管人员和其他直接责任人员处以拘留；有违法所得的，没收违法所得。
罚款区间 · 「五十万元以上二百万元以下的罚款」
-/
def fine_ff8080816fbc57c1016fcadc4da116f8 := inBand 50000000 200000000
theorem rule_ff8080816fbc57c1016fcadc4da116f8 (fen : Nat) :
    fine_ff8080816fbc57c1016fcadc4da116f8 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 150000000 :=
  offset_iff 50000000 200000000 fen (by decide)
example : (fine_ff8080816fbc57c1016fcadc4da116f8 49999999, fine_ff8080816fbc57c1016fcadc4da116f8 50000000, fine_ff8080816fbc57c1016fcadc4da116f8 200000000, fine_ff8080816fbc57c1016fcadc4da116f8 200000001) =
    (false, true, true, false) := by decide

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文
第四十七条　违反本条例规定，地下建设项目竣工以及地下建筑物、构筑物或者其他设施报废，建设单位未汇交信息数据、图纸、资料的，由城乡规划主管部门责令限期补报；逾期不补报的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebff09a0a63d6 := inBand 1000000 5000000
theorem rule_ff8080816eb1afb8016ebff09a0a63d6 (fen : Nat) :
    fine_ff8080816eb1afb8016ebff09a0a63d6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebff09a0a63d6 999999, fine_ff8080816eb1afb8016ebff09a0a63d6 1000000, fine_ff8080816eb1afb8016ebff09a0a63d6 5000000, fine_ff8080816eb1afb8016ebff09a0a63d6 5000001) =
    (false, true, true, false) := by decide

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文
第二十六条　地名标志的制作、设置，应当符合相关标准和规范。新命名的地名，应当自批准或者建设项目竣工验收之日起三十日内设置地名标志。
期限余量 · 「自批准或者建设项目竣工验收之日起三十日内」
-/
def left_2c90e5bb681ce128016835a607e108e0 := remaining .day 30
theorem rule_2c90e5bb681ce128016835a607e108e0 (used : Nat) :
    (∃ r : Int, left_2c90e5bb681ce128016835a607e108e0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5bb681ce128016835a607e108e0 .day 29, left_2c90e5bb681ce128016835a607e108e0 .day 30, left_2c90e5bb681ce128016835a607e108e0 .day 31, left_2c90e5bb681ce128016835a607e108e0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文
第三十六条　未经批准或者授权设立地方金融组织或者从事地方金融组织业务活动的，由市地方金融监督管理部门依法予以取缔或者责令停止经营，处五十万元以上一百万元以下的罚款，并没收违法所得。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def fine_2c90e5b96a292396016b7e829db52567 := inBand 50000000 100000000
theorem rule_2c90e5b96a292396016b7e829db52567 (fen : Nat) :
    fine_2c90e5b96a292396016b7e829db52567 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_2c90e5b96a292396016b7e829db52567 49999999, fine_2c90e5b96a292396016b7e829db52567 50000000, fine_2c90e5b96a292396016b7e829db52567 100000000, fine_2c90e5b96a292396016b7e829db52567 100000001) =
    (false, true, true, false) := by decide

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文
第四十七条　以划拨等其他方式取得国有土地使用权的建设项目，建设单位或者个人持批准、核准、备案文件等有关材料，向城乡规划主管部门提出建设用地规划许可申请。城乡规划主管部门应当自接到申请之日起二十个工作日内核发建设用地规划许可证。
期限余量 · 「自接到申请之日起二十个工作日内」
-/
def left_ff8080816eb1afb8016ebac83c216a7f := remaining .workday 20
theorem rule_ff8080816eb1afb8016ebac83c216a7f (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebac83c216a7f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8080816eb1afb8016ebac83c216a7f .workday 19, left_ff8080816eb1afb8016ebac83c216a7f .workday 20, left_ff8080816eb1afb8016ebac83c216a7f .workday 21, left_ff8080816eb1afb8016ebac83c216a7f .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文
第五十四条　建设单位违反本条例，有下列行为之一的，由供水管理部门责令限期改正；逾期不改正的，处以二万元以上十万元以下罚款：
（一）城市供水设施未经验收或者验收不合格投入使用的；
（二）未签订临时用水协议违法用水的；
（三）未按照规定建设二次供水设施的。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081817b149f83017b2a4633a0256a := inBand 2000000 10000000
theorem rule_ff8081817b149f83017b2a4633a0256a (fen : Nat) :
    fine_ff8081817b149f83017b2a4633a0256a fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081817b149f83017b2a4633a0256a 1999999, fine_ff8081817b149f83017b2a4633a0256a 2000000, fine_ff8081817b149f83017b2a4633a0256a 10000000, fine_ff8081817b149f83017b2a4633a0256a 10000001) =
    (false, true, true, false) := by decide

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文
第四十一条　违反本条例第二十八条、第三十条规定的，由城市道路管理部门责令停工、恢复原状，并可处以二千元以上二万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff8080816eea6bee016ef8990c302e9a := inBand 200000 2000000
theorem rule_ff8080816eea6bee016ef8990c302e9a (fen : Nat) :
    fine_ff8080816eea6bee016ef8990c302e9a fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8080816eea6bee016ef8990c302e9a 199999, fine_ff8080816eea6bee016ef8990c302e9a 200000, fine_ff8080816eea6bee016ef8990c302e9a 2000000, fine_ff8080816eea6bee016ef8990c302e9a 2000001) =
    (false, true, true, false) := by decide

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文
第六十四条　违反本条例规定，再生水的水质、水压不符合标准的，由城镇排水主管部门责令改正，可以处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081819fad31e2019fda1a9db5470a := inBand 2000000 10000000
theorem rule_ff8081819fad31e2019fda1a9db5470a (fen : Nat) :
    fine_ff8081819fad31e2019fda1a9db5470a fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819fad31e2019fda1a9db5470a 1999999, fine_ff8081819fad31e2019fda1a9db5470a 2000000, fine_ff8081819fad31e2019fda1a9db5470a 10000000, fine_ff8081819fad31e2019fda1a9db5470a 10000001) =
    (false, true, true, false) := by decide

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文
第十条　用人单位应当依法为其职工申请办理基本医疗保险登记。企业在办理登记注册时，同步办理基本医疗保险登记。其他用人单位应当自成立之日起三十日内申请办理基本医疗保险登记。
参加职工基本医疗保险的灵活就业人员，应当自行申请办理基本医疗保险登记。
城乡居民基本医疗保险实行分类参保登记，具体办法由市医疗保障行政部门会同有关部门制定。
期限余量 · 「自成立之日起三十日内」
-/
def left_ff8080816fbc57c1016fcaeae7b917b8 := remaining .day 30
theorem rule_ff8080816fbc57c1016fcaeae7b917b8 (used : Nat) :
    (∃ r : Int, left_ff8080816fbc57c1016fcaeae7b917b8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816fbc57c1016fcaeae7b917b8 .day 29, left_ff8080816fbc57c1016fcaeae7b917b8 .day 30, left_ff8080816fbc57c1016fcaeae7b917b8 .day 31, left_ff8080816fbc57c1016fcaeae7b917b8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文
第九十二条　对处以按日连续处罚的企业事业单位和其他生产经营者，自决定按日连续处罚之日起七日内，由生态环境主管部门或者作出行政处罚决定的行政主管部门约谈其主要负责人，并向社会公开约谈情况、整改措施及结果。
期限余量 · 「自决定按日连续处罚之日起七日内」
-/
def left_ff80808175265dd401752ad5daa3046b := remaining .day 7
theorem rule_ff80808175265dd401752ad5daa3046b (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401752ad5daa3046b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80808175265dd401752ad5daa3046b .day 6, left_ff80808175265dd401752ad5daa3046b .day 7, left_ff80808175265dd401752ad5daa3046b .day 8, left_ff80808175265dd401752ad5daa3046b .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601948d1f98200706
原文
第十七条　除防洪、航道疏浚、水工设施维护、输水河道工程外，任何单位或者个人不得在大运河物质文化遗产的保护范围内进行破坏大运河遗产本体的工程建设。在大运河天津段世界文化遗产的遗产区和缓冲区、文物保护单位保护范围和建设控制地带内进行建设活动，应当符合国家和本市有关规定，不得危及大运河文化遗产安全，不得污染大运河生态环境，不得破坏大运河历史风貌。
大运河天津段保护范围和建设控制地带内的土地在收储或者出让、划拨前，应当依法开展考古调查、勘探、发掘工作。
在施工过程中发现文物或者疑似文物的，建设单位应当保护现场，并及时报告所在地的区文化和旅游部门。区文化和旅游部门应当在接到报告后二十四小时内赶赴现场，并在七日内提出处理意见，依法及时采取措施进行保护和处理。
期限余量 · 「七日内」
-/
def left_ff808181927f127601948d1f98200706 := remaining .day 7
theorem rule_ff808181927f127601948d1f98200706 (used : Nat) :
    (∃ r : Int, left_ff808181927f127601948d1f98200706 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808181927f127601948d1f98200706 .day 6, left_ff808181927f127601948d1f98200706 .day 7, left_ff808181927f127601948d1f98200706 .day 8, left_ff808181927f127601948d1f98200706 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文
第十五条　用人单位应当及时为失业人员出具终止或者解除劳动关系的证明，告知其按照规定享受失业保险待遇的权利，并自终止或者解除劳动关系之日起十五日内，将失业人员名单告知所在区社会保险经办机构。
期限余量 · 「自终止或者解除劳动关系之日起十五日内」
-/
def left_ff8080816eb1afb8016ebad264c46bd7 := remaining .day 15
theorem rule_ff8080816eb1afb8016ebad264c46bd7 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebad264c46bd7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816eb1afb8016ebad264c46bd7 .day 14, left_ff8080816eb1afb8016ebad264c46bd7 .day 15, left_ff8080816eb1afb8016ebad264c46bd7 .day 16, left_ff8080816eb1afb8016ebad264c46bd7 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文
第四十条　违反本条例规定，幼儿园有下列情形之一的，由教育行政部门责令限期改正；拒不改正的，予以警告，并可处五千元以上二万元以下罚款：
（一）招生时进行考试或者测试的；
（二）将学龄前儿童参加早期教育指导作为入园条件的；
（三）向家长推销或者变相推销玩具教具、教材和教辅材料的。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff808081752b7d4301753099f8ed03b8 := inBand 500000 2000000
theorem rule_ff808081752b7d4301753099f8ed03b8 (fen : Nat) :
    fine_ff808081752b7d4301753099f8ed03b8 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff808081752b7d4301753099f8ed03b8 499999, fine_ff808081752b7d4301753099f8ed03b8 500000, fine_ff808081752b7d4301753099f8ed03b8 2000000, fine_ff808081752b7d4301753099f8ed03b8 2000001) =
    (false, true, true, false) := by decide

/- 《天津市安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe09a6d5fd3
原文
第六条　治安保卫重点单位、新建成片住宅小区和设置技防系统需要与报警中心联网的单位建设技防系统，应当按照国家标准、行业标准或者地方标准组织设计方案可行性论证、设备选型和工程竣工验收。未经验收或者验收不合格的，不得投入使用。
建设单位应当自系统验收合格之日起三十日内，将国家强制性标准要求的技防系统主要设备类型、点位分布等资料向公安机关备案。
期限余量 · 「自系统验收合格之日起三十日内」
-/
def left_ff8080816eb1afb8016ebfe09a6d5fd3 := remaining .day 30
theorem rule_ff8080816eb1afb8016ebfe09a6d5fd3 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebfe09a6d5fd3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ebfe09a6d5fd3 .day 29, left_ff8080816eb1afb8016ebfe09a6d5fd3 .day 30, left_ff8080816eb1afb8016ebfe09a6d5fd3 .day 31, left_ff8080816eb1afb8016ebfe09a6d5fd3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文
第六十八条　生产经营单位违反本条例规定，供应或者使用五十公斤以上的罐装液化石油气的，由燃气管理部门责令限期改正；逾期未改正的，处二千元以上二万元以下的罚款。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff808181923a4d0c019279ba0c5f5017 := inBand 200000 2000000
theorem rule_ff808181923a4d0c019279ba0c5f5017 (fen : Nat) :
    fine_ff808181923a4d0c019279ba0c5f5017 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808181923a4d0c019279ba0c5f5017 199999, fine_ff808181923a4d0c019279ba0c5f5017 200000, fine_ff808181923a4d0c019279ba0c5f5017 2000000, fine_ff808181923a4d0c019279ba0c5f5017 2000001) =
    (false, true, true, false) := by decide

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文
第九条　市宗教团体申请设立宗教院校，应当向市宗教事务部门提出申请。市宗教事务部门应当自收到申请之日起三十日内提出意见，报国家宗教事务部门审批。其他任何组织或者个人不得设立宗教院校。
期限余量 · 「自收到申请之日起三十日内」
-/
def left_ff808081736bb19d0174057aeb164dcf := remaining .day 30
theorem rule_ff808081736bb19d0174057aeb164dcf (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d0174057aeb164dcf .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808081736bb19d0174057aeb164dcf .day 29, left_ff808081736bb19d0174057aeb164dcf .day 30, left_ff808081736bb19d0174057aeb164dcf .day 31, left_ff808081736bb19d0174057aeb164dcf .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文
第三十一条　违反本办法第二十条规定的，其中标无效。监督检查部门可处以一万元以上十万元以下的罚款；情节严重的，处以十万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8080816eea6bee016ef91ed5913717 := inBand 1000000 10000000
theorem rule_ff8080816eea6bee016ef91ed5913717 (fen : Nat) :
    fine_ff8080816eea6bee016ef91ed5913717 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816eea6bee016ef91ed5913717 999999, fine_ff8080816eea6bee016ef91ed5913717 1000000, fine_ff8080816eea6bee016ef91ed5913717 10000000, fine_ff8080816eea6bee016ef91ed5913717 10000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文
第十九条　市人民政府台湾事务主管部门接到台湾同胞投资者的投诉，应当对投诉事项进行调查，组织协调有关部门进行处理，并自接到投诉之日起十五日内将处理情况书面答复投诉人。
市人民政府台湾事务主管部门转交有关行政部门处理的投诉，有关行政部门应当及时办理。
期限余量 · 「自接到投诉之日起十五日内」
-/
def left_ff80818198a7eafa0198a7f1afaf0076 := remaining .day 15
theorem rule_ff80818198a7eafa0198a7f1afaf0076 (used : Nat) :
    (∃ r : Int, left_ff80818198a7eafa0198a7f1afaf0076 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818198a7eafa0198a7f1afaf0076 .day 14, left_ff80818198a7eafa0198a7f1afaf0076 .day 15, left_ff80818198a7eafa0198a7f1afaf0076 .day 16, left_ff80818198a7eafa0198a7f1afaf0076 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
原文
第四十四条　违反本办法规定，企业事业单位有下列行为之一的，由市或者区县人民政府责令限期改正；逾期不改的，强制其履行义务，并可以处二万元以上二十万元以下的罚款：
(一)因管理不善导致战略储备物资丢失、损坏或者不服从战略物资调用的；
(二)未按照转产、扩大生产军品和维修保障任务的要求进行军品科研、生产和维修保障能力储备，或者未按照规定组建专业技术队伍的；
(三)拒绝、拖延执行专业保障任务的；
(四)拒绝或者故意延误军事订货的；
(五)拒绝、拖延民用资源征用或者阻碍对被征用的民用资源进行改造的。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_4028abcc61277793016127d5fe6314ff := inBand 2000000 20000000
theorem rule_4028abcc61277793016127d5fe6314ff (fen : Nat) :
    fine_4028abcc61277793016127d5fe6314ff fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_4028abcc61277793016127d5fe6314ff 1999999, fine_4028abcc61277793016127d5fe6314ff 2000000, fine_4028abcc61277793016127d5fe6314ff 20000000, fine_4028abcc61277793016127d5fe6314ff 20000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文
第三十五条　林木采伐实行分级分类审批制度。对公益林必须加强保护，严格管理，其采伐实行分级审批，具体权限由市林业行政主管部门确定。对人工商品林，由林业行政主管部门依照林木经营者编制的森林经营方案依法审批。
铁路、公路的护路林木和城镇林木的更新采伐，分别由铁路、公路和城市绿化主管部门批准。
一级河道护堤、护岸林木的更新采伐，属于林业行政主管部门审批范围的，市林业行政主管部门可以委托市水行政主管部门审批；属于城市绿化主管部门审批范围的，由城市绿化主管部门审批。
水行政主管部门接受委托进行审批时应遵守法律、法规的规定，符合委托要求，并接受市林业行政主管部门的监督。
铁路、公路、城市绿化主管部门和接受委托的市水行政管理部门依法对林木的更新采伐进行审批后，应当在三十日内向市和所在区、县林业行政主管部门备案。
期限余量 · 「三十日内」
-/
def left_ff8080816eea6bee016ef8b939e82f5c := remaining .day 30
theorem rule_ff8080816eea6bee016ef8b939e82f5c (used : Nat) :
    (∃ r : Int, left_ff8080816eea6bee016ef8b939e82f5c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eea6bee016ef8b939e82f5c .day 29, left_ff8080816eea6bee016ef8b939e82f5c .day 30, left_ff8080816eea6bee016ef8b939e82f5c .day 31, left_ff8080816eea6bee016ef8b939e82f5c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文
第三十条　鉴定委员会应当自接到鉴定申请之日起三十日内作出医学技术鉴定意见，并及时通知当事人。
申请人对区鉴定委员会作出的鉴定有异议的，可以在接到鉴定证明之日起十五日内，向市鉴定委员会申请重新鉴定。市鉴定委员会依前款程序，进行鉴定并出具证明。
期限余量 · 「自接到鉴定申请之日起三十日内」
-/
def left_4028abcc612777930161288d4f1043b4 := remaining .day 30
theorem rule_4028abcc612777930161288d4f1043b4 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161288d4f1043b4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc612777930161288d4f1043b4 .day 29, left_4028abcc612777930161288d4f1043b4 .day 30, left_4028abcc612777930161288d4f1043b4 .day 31, left_4028abcc612777930161288d4f1043b4 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文
第二十五条　在二十五度以下、五度以上的荒坡地开垦种植农作物，未采取水土保持措施的，由水行政主管部门责令限期改正，并处每平方米二元以上十元以下的罚款。
罚款区间 · 「二元以上十元以下的罚款」
-/
def fine_ff8080816eb1afb8016ebf2eaa43417f := inBand 200 1000
theorem rule_ff8080816eb1afb8016ebf2eaa43417f (fen : Nat) :
    fine_ff8080816eb1afb8016ebf2eaa43417f fen = true ↔ 200 ≤ fen ∧ fen - 200 ≤ 800 :=
  offset_iff 200 1000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf2eaa43417f 199, fine_ff8080816eb1afb8016ebf2eaa43417f 200, fine_ff8080816eb1afb8016ebf2eaa43417f 1000, fine_ff8080816eb1afb8016ebf2eaa43417f 1001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文
第三十六条　违反本办法规定，污染物排放量超过控制指标，排水口门管理单位拒不关闭口门的，由生态环境主管部门或者水行政主管部门，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081817b149d62017b2a4a37f5265e := inBand 1000000 10000000
theorem rule_ff8081817b149d62017b2a4a37f5265e (fen : Nat) :
    fine_ff8081817b149d62017b2a4a37f5265e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817b149d62017b2a4a37f5265e 999999, fine_ff8081817b149d62017b2a4a37f5265e 1000000, fine_ff8081817b149d62017b2a4a37f5265e 10000000, fine_ff8081817b149d62017b2a4a37f5265e 10000001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文
第四十七条　种子生产经营者出售种子未出具销售凭证的，由农业、林业主管部门责令改正，拒不改正的可以处五百元以上五千元以下罚款。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def fine_2c90e5ba681ce0d4016835a14e09080a := inBand 50000 500000
theorem rule_2c90e5ba681ce0d4016835a14e09080a (fen : Nat) :
    fine_2c90e5ba681ce0d4016835a14e09080a fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_2c90e5ba681ce0d4016835a14e09080a 49999, fine_2c90e5ba681ce0d4016835a14e09080a 50000, fine_2c90e5ba681ce0d4016835a14e09080a 500000, fine_2c90e5ba681ce0d4016835a14e09080a 500001) =
    (false, true, true, false) := by decide

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文
第十八条　受理复议的人民政府应当在接到《集会游行示威申请复议书》之日起三日内，作出许可或者不许可的决定，并制作《集会游行示威复议决定书》，按照本办法第十一条规定的程序送达集会、游行、示威的负责人，同时将副本抄送原作出不许可决定的主管机关。
期限余量 · 「三日内」
-/
def left_4028abcc61277793016127cc2a9e0c7a := remaining .day 3
theorem rule_4028abcc61277793016127cc2a9e0c7a (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127cc2a9e0c7a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016127cc2a9e0c7a .day 2, left_4028abcc61277793016127cc2a9e0c7a .day 3, left_4028abcc61277793016127cc2a9e0c7a .day 4, left_4028abcc61277793016127cc2a9e0c7a .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文
第二十七条　审计机关移送有关部门处理的事项，有关部门应当自收到审计移送处理书之日起六十日内将处理情况，书面告知审计机关。
期限余量 · 「自收到审计移送处理书之日起六十日内」
-/
def left_4028abcc61277793016127dc2e241af8 := remaining .day 60
theorem rule_4028abcc61277793016127dc2e241af8 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127dc2e241af8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016127dc2e241af8 .day 59, left_4028abcc61277793016127dc2e241af8 .day 60, left_4028abcc61277793016127dc2e241af8 .day 61, left_4028abcc61277793016127dc2e241af8 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文
第二十五条　客运公共交通线路经营者在线路经营权期限内，不得擅自暂停、终止线路运营。
客运公共交通线路经营者要求暂停、终止线路运营的，应当提前九十日向交通运输行政管理部门提出书面申请；交通运输行政管理部门应当自收到申请之日起六十日内作出决定。
期限余量 · 「自收到申请之日起六十日内」
-/
def left_4028abcc61277793016127c4200e0506 := remaining .day 60
theorem rule_4028abcc61277793016127c4200e0506 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c4200e0506 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_4028abcc61277793016127c4200e0506 .day 59, left_4028abcc61277793016127c4200e0506 .day 60, left_4028abcc61277793016127c4200e0506 .day 61, left_4028abcc61277793016127c4200e0506 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文
第三十二条　违反本条例第二十三条第二款规定的，由交通运输管理部门没收违法所得，并处以三千元以上五千元以下罚款；情节严重的，处以五千元以上二万元以下罚款。
罚款区间 · 「三千元以上五千元以下罚款」
-/
def fine_ff8080816eb1afb8016ebc0dae3f3386 := inBand 300000 500000
theorem rule_ff8080816eb1afb8016ebc0dae3f3386 (fen : Nat) :
    fine_ff8080816eb1afb8016ebc0dae3f3386 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebc0dae3f3386 299999, fine_ff8080816eb1afb8016ebc0dae3f3386 300000, fine_ff8080816eb1afb8016ebc0dae3f3386 500000, fine_ff8080816eb1afb8016ebc0dae3f3386 500001) =
    (false, true, true, false) := by decide

/- 《天津市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5cf3514dca
原文
第十九条　人力社保部门应当建立健全就业登记和失业登记制度，完善就业管理和失业管理。公共就业服务机构负责就业登记和失业登记工作，向劳动者免费发放就失业证。
用人单位招用劳动者，应当自录用之日起三十日内到公共就业服务机构为劳动者办理就业登记手续；用人单位与劳动者终止或者解除劳动关系后，应当自终止或者解除之日起十五日内到用人单位所在地的公共就业服务机构办理备案手续。从事个体经营或者灵活就业的劳动者，由本人到街道或者乡镇的公共就业服务机构办理就业登记。
在法定劳动年龄内，有劳动能力和就业要求的失业人员，到公共就业服务机构进行失业登记。
期限余量 · 「自录用之日起三十日内」
-/
def left_ff8080816eb1afb8016ebf5cf3514dca := remaining .day 30
theorem rule_ff8080816eb1afb8016ebf5cf3514dca (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebf5cf3514dca .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ebf5cf3514dca .day 29, left_ff8080816eb1afb8016ebf5cf3514dca .day 30, left_ff8080816eb1afb8016ebf5cf3514dca .day 31, left_ff8080816eb1afb8016ebf5cf3514dca .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文
第十九条　用人单位应当自收到《工会劳动法律监督意见书》之日起十五日内，向发出意见书的工会作出书面答复，说明情况和改正措施。用人单位认为《工会劳动法律监督意见书》不适当的，应当书面说明理由。
期限余量 · 「自收到《工会劳动法律监督意见书》之日起十五日内」
-/
def left_ff80808175265dd401763c62cf1956d9 := remaining .day 15
theorem rule_ff80808175265dd401763c62cf1956d9 (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401763c62cf1956d9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80808175265dd401763c62cf1956d9 .day 14, left_ff80808175265dd401763c62cf1956d9 .day 15, left_ff80808175265dd401763c62cf1956d9 .day 16, left_ff80808175265dd401763c62cf1956d9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文
第二十七条　设置户外广告设施应当符合本市城市管理相关规划、市人民政府有关规定以及相关标准、技术规范，符合节能和环保要求，确保施工安全和设施牢固。未按照国家城市容貌标准和本市城市管理相关规划要求设置户外广告设施的，由城市管理部门责令限期改正；逾期不改正的，处五千元以上五万元以下罚款。
设置大型户外广告设施的，应当向城市管理部门申请办理许可手续，城市管理部门应当按照市人民政府确定的职责分工受理申请，并自申请之日起十五日内作出书面决定。大型户外广告设施发生结构变更、设置单位变更等情形的，应当向原许可部门办理变更手续。未经许可擅自设置或者不按照许可内容设置大型户外广告设施的，由城市管理部门责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可以处一万元以上十万元以下罚款。
期限余量 · 「自申请之日起十五日内」
-/
def left_ff8081819cf9f396019d763f9dab684e := remaining .day 15
theorem rule_ff8081819cf9f396019d763f9dab684e (used : Nat) :
    (∃ r : Int, left_ff8081819cf9f396019d763f9dab684e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081819cf9f396019d763f9dab684e .day 14, left_ff8081819cf9f396019d763f9dab684e .day 15, left_ff8081819cf9f396019d763f9dab684e .day 16, left_ff8081819cf9f396019d763f9dab684e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文
第十八条　建设工程开工前，建设单位应当依法申领施工许可证。对符合法定条件的施工许可申请，建设行政主管部门应当自受理之日起三个工作日内核发施工许可证。
期限余量 · 「自受理之日起三个工作日内」
-/
def left_ff8080816eb1afb8016ec02fdc8770c0 := remaining .workday 3
theorem rule_ff8080816eb1afb8016ec02fdc8770c0 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec02fdc8770c0 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8080816eb1afb8016ec02fdc8770c0 .workday 2, left_ff8080816eb1afb8016ec02fdc8770c0 .workday 3, left_ff8080816eb1afb8016ec02fdc8770c0 .workday 4, left_ff8080816eb1afb8016ec02fdc8770c0 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文
第五十六条　建筑运行能耗高于指标或者定额的居住建筑供热单位和公共建筑的所有权人、使用权人，违反本条例规定，不按照规定进行能源审计的，由建设行政主管部门责令限期改正；逾期不改正的，处以三万元以上十万元以下的罚款。
罚款区间 · 「三万元以上十万元以下的罚款」
-/
def fine_ff8080816eb1afb8016ec0350571720e := inBand 3000000 10000000
theorem rule_ff8080816eb1afb8016ec0350571720e (fen : Nat) :
    fine_ff8080816eb1afb8016ec0350571720e fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec0350571720e 2999999, fine_ff8080816eb1afb8016ec0350571720e 3000000, fine_ff8080816eb1afb8016ec0350571720e 10000000, fine_ff8080816eb1afb8016ec0350571720e 10000001) =
    (false, true, true, false) := by decide

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文
第十条　建设单位在申请领取施工许可证时或者自开工报告批准之日起十五日内，应当将保证施工安全的措施资料向建设行政主管部门备案。
报送备案时，应当提供下列施工安全措施资料：
（一）施工单位的建筑施工企业安全生产许可证；
（二）施工单位的现场施工安全方案；
（三）建设项目施工影响范围内建筑物、构筑物、管线和设施的保护方案；
（四）土方处置方案和危险性较大的分部分项工程清单；
（五）保证施工安全的其他相关资料。
期限余量 · 「自开工报告批准之日起十五日内」
-/
def left_ff8080816eb1afb8016ec0410ed5748e := remaining .day 15
theorem rule_ff8080816eb1afb8016ec0410ed5748e (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec0410ed5748e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8080816eb1afb8016ec0410ed5748e .day 14, left_ff8080816eb1afb8016ec0410ed5748e .day 15, left_ff8080816eb1afb8016ec0410ed5748e .day 16, left_ff8080816eb1afb8016ec0410ed5748e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文
第二十一条　建设单位应当自建设工程竣工验收合格之日起十五日内，持下列文件向建设行政主管部门办理建设工程竣工验收备案：
（一）竣工验收备案表；
（二）竣工验收报告；
（三）法律、行政法规规定应当由规划、环保等部门出具的认可文件或者准许使用文件；
（四）法律规定应当由公安消防部门出具的对大型的人员密集场所和其他特殊建设工程验收合格的证明文件；
（五）施工单位签署的工程质量保修书；
（六）法律、法规和规章规定的其他文件。
住宅工程还应当提交住宅质量保证书和住宅使用说明书。
期限余量 · 「自建设工程竣工验收合格之日起十五日内」
-/
def left_4028abcc61277793016127c94cee0a2b := remaining .day 15
theorem rule_4028abcc61277793016127c94cee0a2b (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c94cee0a2b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127c94cee0a2b .day 14, left_4028abcc61277793016127c94cee0a2b .day 15, left_4028abcc61277793016127c94cee0a2b .day 16, left_4028abcc61277793016127c94cee0a2b .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文
第二十九条　有服兵役义务的公民拒绝、逃避兵役登记的，由区人民政府责令限期改正；逾期不改正的，由区人民政府强制其参加兵役登记，并处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff80818197ef49f70197f1fae9cb07ac := inBand 100000 500000
theorem rule_ff80818197ef49f70197f1fae9cb07ac (fen : Nat) :
    fine_ff80818197ef49f70197f1fae9cb07ac fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff80818197ef49f70197f1fae9cb07ac 99999, fine_ff80818197ef49f70197f1fae9cb07ac 100000, fine_ff80818197ef49f70197f1fae9cb07ac 500000, fine_ff80818197ef49f70197f1fae9cb07ac 500001) =
    (false, true, true, false) := by decide

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文
第十二条　正在依法查处的附有违法建筑的房地产，不得转让。城市管理综合执法部门应当自立案查处之日起三个工作日内，书面告知房地产交易行政主管部门限制该房地产转让。违法情形消除后，城市管理综合执法部门应当在三个工作日内，书面告知房地产交易行政主管部门解除对该房地产的转让限制。
期限余量 · 「自立案查处之日起三个工作日内」
-/
def left_4028abcc6127779301612839758c78ee := remaining .workday 3
theorem rule_4028abcc6127779301612839758c78ee (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612839758c78ee .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_4028abcc6127779301612839758c78ee .workday 2, left_4028abcc6127779301612839758c78ee .workday 3, left_4028abcc6127779301612839758c78ee .workday 4, left_4028abcc6127779301612839758c78ee .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文
第三十一条　违反本条例第八条第二款规定装饰装修房屋的，由房屋安全使用行政主管部门责令停止违法行为，并可处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8080816eea6bee016ef8ff415134c2 := inBand 100000 1000000
theorem rule_ff8080816eea6bee016ef8ff415134c2 (fen : Nat) :
    fine_ff8080816eea6bee016ef8ff415134c2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080816eea6bee016ef8ff415134c2 99999, fine_ff8080816eea6bee016ef8ff415134c2 100000, fine_ff8080816eea6bee016ef8ff415134c2 1000000, fine_ff8080816eea6bee016ef8ff415134c2 1000001) =
    (false, true, true, false) := by decide

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文
第三十九条　招标项目审批部门应当将审批结果自批准之日起三日内抄送项目行政主管部门。
有关行政监督部门在监督过程中发现违反招标投标法律、法规规定的，应当及时通知项目审批或者核准、备案部门，由审批或者核准、备案部门依法暂停项目执行或者暂停资金拨付。
期限余量 · 「自批准之日起三日内」
-/
def left_4028abcc61277793016127cfff600fcd := remaining .day 3
theorem rule_4028abcc61277793016127cfff600fcd (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127cfff600fcd .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_4028abcc61277793016127cfff600fcd .day 2, left_4028abcc61277793016127cfff600fcd .day 3, left_4028abcc61277793016127cfff600fcd .day 4, left_4028abcc61277793016127cfff600fcd .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf10800ef5
原文
第二十四条　违反本条例规定，个人在禁止吸烟场所或者区域吸烟且不听劝阻的，由有关行政管理部门责令改正，并可处五十元以上二百元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_4028abcc61277793016127cf10800ef5 := inBand 5000 20000
theorem rule_4028abcc61277793016127cf10800ef5 (fen : Nat) :
    fine_4028abcc61277793016127cf10800ef5 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc61277793016127cf10800ef5 4999, fine_4028abcc61277793016127cf10800ef5 5000, fine_4028abcc61277793016127cf10800ef5 20000, fine_4028abcc61277793016127cf10800ef5 20001) =
    (false, true, true, false) := by decide

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文
第十七条　教育督导委员会应当根据督导小组的初步督导意见，综合分析被督导单位的申辩意见，于初步督导意见提出之日起六十日内，向被督导单位发出督导意见书。
被督导单位应当根据督导意见书提出的问题、整改要求和期限进行整改，并将整改情况报告教育督导委员会。
教育督导委员会应当对被督导单位的整改情况进行核查。
期限余量 · 「六十日内」
-/
def left_ff8081817d7e729d017d8eacbcbc20c5 := remaining .day 60
theorem rule_ff8081817d7e729d017d8eacbcbc20c5 (used : Nat) :
    (∃ r : Int, left_ff8081817d7e729d017d8eacbcbc20c5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081817d7e729d017d8eacbcbc20c5 .day 59, left_ff8081817d7e729d017d8eacbcbc20c5 .day 60, left_ff8081817d7e729d017d8eacbcbc20c5 .day 61, left_ff8081817d7e729d017d8eacbcbc20c5 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文
第三十六条　违反本条例第二十七条第二款规定，文物的复制品没有明确标识的，由市或者区、县文物行政管理部门责令改正，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127da83d71969 := inBand 1000000 5000000
theorem rule_4028abcc61277793016127da83d71969 (fen : Nat) :
    fine_4028abcc61277793016127da83d71969 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127da83d71969 999999, fine_4028abcc61277793016127da83d71969 1000000, fine_4028abcc61277793016127da83d71969 5000000, fine_4028abcc61277793016127da83d71969 5000001) =
    (false, true, true, false) := by decide

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文
第三十四条　违反本条例规定，为非法设置、使用的无线电台（站）提供场所、设备等便利条件的，由市无线电管理部门责令改正，没收违法所得；拒不改正的，可以处五千元以上三万元以下罚款。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff808181927f12760193d8b729cb56c0 := inBand 500000 3000000
theorem rule_ff808181927f12760193d8b729cb56c0 (fen : Nat) :
    fine_ff808181927f12760193d8b729cb56c0 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff808181927f12760193d8b729cb56c0 499999, fine_ff808181927f12760193d8b729cb56c0 500000, fine_ff808181927f12760193d8b729cb56c0 3000000, fine_ff808181927f12760193d8b729cb56c0 3000001) =
    (false, true, true, false) := by decide

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文
第五十条　违反本条例规定，在禁止使用高排放非道路移动机械区域使用高排放非道路移动机械的，由生态环境主管部门责令停止使用，处五万元以上二十万元以下的罚款。
罚款区间 · 「五万元以上二十万元以下的罚款」
-/
def fine_ff8080816fbc57c101703e2f34c5574d := inBand 5000000 20000000
theorem rule_ff8080816fbc57c101703e2f34c5574d (fen : Nat) :
    fine_ff8080816fbc57c101703e2f34c5574d fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8080816fbc57c101703e2f34c5574d 4999999, fine_ff8080816fbc57c101703e2f34c5574d 5000000, fine_ff8080816fbc57c101703e2f34c5574d 20000000, fine_ff8080816fbc57c101703e2f34c5574d 20000001) =
    (false, true, true, false) := by decide

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文
第四十五条　对选举程序或者选举结果有异议的，应当在选举结果公布后的三十日内向乡、民族乡、镇人民政府或者区民政部门提出书面意见，超过三十日的不再受理。有关机关应当自接到意见之日起三十日内，作出书面处理决定。当事人对处理决定不服的，可以向上一级民政部门提出书面申诉。
期限余量 · 「自接到意见之日起三十日内」
-/
def left_ff8080816eb1afb8016ebab3414c69b6 := remaining .day 30
theorem rule_ff8080816eb1afb8016ebab3414c69b6 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebab3414c69b6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ebab3414c69b6 .day 29, left_ff8080816eb1afb8016ebab3414c69b6 .day 30, left_ff8080816eb1afb8016ebab3414c69b6 .day 31, left_ff8080816eb1afb8016ebab3414c69b6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文
第十七条　市标准化行政主管部门应当自地方标准发布之日起二十日内在其门户网站和标准信息公共服务平台上向社会免费公开地方标准文本。
市有关行政主管部门应当按照职责分工，推动地方标准的实施。地方标准在实施中需要解释的，市标准化行政主管部门应当会同市有关行政主管部门进行解释。
期限余量 · 「自地方标准发布之日起二十日内」
-/
def left_ff808181844230ec01849e38d1302340 := remaining .day 20
theorem rule_ff808181844230ec01849e38d1302340 (used : Nat) :
    (∃ r : Int, left_ff808181844230ec01849e38d1302340 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff808181844230ec01849e38d1302340 .day 19, left_ff808181844230ec01849e38d1302340 .day 20, left_ff808181844230ec01849e38d1302340 .day 21, left_ff808181844230ec01849e38d1302340 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc03683931ac
原文
第二十九条　违反本条例规定，擅自向社会发布农业、林业有害生物预报或者警报的，由植物保护机构责令其停止违法行为，并处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebc03683931ac := inBand 300000 3000000
theorem rule_ff8080816eb1afb8016ebc03683931ac (fen : Nat) :
    fine_ff8080816eb1afb8016ebc03683931ac fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebc03683931ac 299999, fine_ff8080816eb1afb8016ebc03683931ac 300000, fine_ff8080816eb1afb8016ebc03683931ac 3000000, fine_ff8080816eb1afb8016ebc03683931ac 3000001) =
    (false, true, true, false) := by decide

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文
第三十七条　违反本条例规定，经营性公墓的经营者不按规定留取公墓维护管理费用的，由市殡葬事业管理机构责令限期改正，逾期不改正的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebfe877416244 := inBand 2000000 5000000
theorem rule_ff8080816eb1afb8016ebfe877416244 (fen : Nat) :
    fine_ff8080816eb1afb8016ebfe877416244 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebfe877416244 1999999, fine_ff8080816eb1afb8016ebfe877416244 2000000, fine_ff8080816eb1afb8016ebfe877416244 5000000, fine_ff8080816eb1afb8016ebfe877416244 5000001) =
    (false, true, true, false) := by decide

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文
第五十一条　民办学校的招生简章或者招生广告未向审批机关备案的，由审批机关责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc61277793016127dcefbe1bb5 := inBand 1000000 5000000
theorem rule_4028abcc61277793016127dcefbe1bb5 (fen : Nat) :
    fine_4028abcc61277793016127dcefbe1bb5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127dcefbe1bb5 999999, fine_4028abcc61277793016127dcefbe1bb5 1000000, fine_4028abcc61277793016127dcefbe1bb5 5000000, fine_4028abcc61277793016127dcefbe1bb5 5000001) =
    (false, true, true, false) := by decide

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文
第三十八条　违反本条例规定，开展气候资源探测活动未向市气象主管机构备案的，由市气象主管机构责令限期改正；逾期不改正的，给予警告，对单位可以并处一万元以上三万元以下罚款，对个人可以并处三千元以上一万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818190734f1d019111fff831348a := inBand 1000000 3000000
theorem rule_ff80818190734f1d019111fff831348a (fen : Nat) :
    fine_ff80818190734f1d019111fff831348a fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818190734f1d019111fff831348a 999999, fine_ff80818190734f1d019111fff831348a 1000000, fine_ff80818190734f1d019111fff831348a 3000000, fine_ff80818190734f1d019111fff831348a 3000001) =
    (false, true, true, false) := by decide

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文
第十八条　需要使用气象主管机构提供或者经其审查的气象资料的，应当向气象主管机构提出申请，并提供有关书面材料。
有权受理的气象主管机构收到提供气象资料的申请后，应当自收到申请之日起五个工作日内提供。
有权受理的气象主管机构收到审查气象资料的申请后，应当自收到全部资料之日起十个工作日内审查完毕，并向申请人出具书面审查报告。
期限余量 · 「自收到全部资料之日起十个工作日内」
-/
def left_4028abcc61277793016127c4cd7305a3 := remaining .workday 10
theorem rule_4028abcc61277793016127c4cd7305a3 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c4cd7305a3 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_4028abcc61277793016127c4cd7305a3 .workday 9, left_4028abcc61277793016127c4cd7305a3 .workday 10, left_4028abcc61277793016127c4cd7305a3 .workday 11, left_4028abcc61277793016127c4cd7305a3 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文
第三十条　违反本条例规定，有下列行为之一的，由市和区、县气象主管机构责令改正，给予警告，可以处五千元以上五万元以下的罚款；违反治安管理的行为，由公安机关依法给予处罚：
（一）擅自向社会发布灾害性天气警报、气象灾害预警信号的；
（二）广播、电视、报纸、电信等媒体未按照要求播发、刊登灾害性天气警报和气象灾害预警信号的；
（三）传播虚假的或者通过非法渠道获取的灾害性天气信息和气象灾害灾情的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def fine_4028abcc61277793016127d10a7210b4 := inBand 500000 5000000
theorem rule_4028abcc61277793016127d10a7210b4 (fen : Nat) :
    fine_4028abcc61277793016127d10a7210b4 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_4028abcc61277793016127d10a7210b4 499999, fine_4028abcc61277793016127d10a7210b4 500000, fine_4028abcc61277793016127d10a7210b4 5000000, fine_4028abcc61277793016127d10a7210b4 5000001) =
    (false, true, true, false) := by decide

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文
第九十二条　对处以按日连续处罚的企业事业单位和其他生产经营者，自决定按日连续处罚之日起七日内，由生态环境主管部门或者作出行政处罚决定的行政主管部门约谈其主要负责人，并向社会公开约谈情况、整改措施及结果。
期限余量 · 「自决定按日连续处罚之日起七日内」
-/
def left_ff808081752b7d4301753091910c0391 := remaining .day 7
theorem rule_ff808081752b7d4301753091910c0391 (used : Nat) :
    (∃ r : Int, left_ff808081752b7d4301753091910c0391 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff808081752b7d4301753091910c0391 .day 6, left_ff808081752b7d4301753091910c0391 .day 7, left_ff808081752b7d4301753091910c0391 .day 8, left_ff808081752b7d4301753091910c0391 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文
第四十七条　非管理人员操作河道上的涵闸闸门的，水行政主管部门除责令纠正违法行为、赔偿损失、采取补救措施外，可以并处警告、一千元以上一万元以下罚款；应当给予治安管理处罚的，依照治安管理处罚法的规定处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebf27ba30401e := inBand 100000 1000000
theorem rule_ff8080816eb1afb8016ebf27ba30401e (fen : Nat) :
    fine_ff8080816eb1afb8016ebf27ba30401e fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf27ba30401e 99999, fine_ff8080816eb1afb8016ebf27ba30401e 100000, fine_ff8080816eb1afb8016ebf27ba30401e 1000000, fine_ff8080816eb1afb8016ebf27ba30401e 1000001) =
    (false, true, true, false) := by decide

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文
第十三条　出海船舶更新改造、转让、租借、报废、灭失的，船舶所有人应当自更新改造、转让、租借、报废、灭失之日起十五日内，向公安边防部门申请办理出海船舶户口簿变更、注销手续。
期限余量 · 「自更新改造、转让、租借、报废、灭失之日起十五日内」
-/
def left_4028abcc61277793016127c484fd055c := remaining .day 15
theorem rule_4028abcc61277793016127c484fd055c (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127c484fd055c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127c484fd055c .day 14, left_4028abcc61277793016127c484fd055c .day 15, left_4028abcc61277793016127c484fd055c .day 16, left_4028abcc61277793016127c484fd055c .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文
第三十条　法律援助案件办理结束后，法律援助人员应当及时向法律援助机构报告，并自结案之日起三十日内向法律援助机构提交结案归档材料。
法律援助机构应当自收到法律援助人员提交的结案归档材料之日起三十日内进行审查，并依照有关规定及时向法律援助人员支付法律援助补贴。
法律援助补贴的标准，由市司法行政部门会同市财政部门，根据本市经济发展水平和法律援助的服务类型、承办成本、基本劳务费用等确定，并实行动态调整。
期限余量 · 「自收到法律援助人员提交的结案归档材料之日起三十日内」
-/
def left_ff808181923a4d0c01927a6fbd835392 := remaining .day 30
theorem rule_ff808181923a4d0c01927a6fbd835392 (used : Nat) :
    (∃ r : Int, left_ff808181923a4d0c01927a6fbd835392 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181923a4d0c01927a6fbd835392 .day 29, left_ff808181923a4d0c01927a6fbd835392 .day 30, left_ff808181923a4d0c01927a6fbd835392 .day 31, left_ff808181923a4d0c01927a6fbd835392 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文
第十三条　对申请材料齐全、符合法定形式的海域使用申请，海洋行政主管部门应当出具海域使用申请受理书面凭证；对不符合受理条件的，应当自接到申请之日起五日内通知申请人并说明理由。
期限余量 · 「自接到申请之日起五日内」
-/
def left_ff8081819e48b44c019e8798ec6c4bac := remaining .day 5
theorem rule_ff8081819e48b44c019e8798ec6c4bac (used : Nat) :
    (∃ r : Int, left_ff8081819e48b44c019e8798ec6c4bac .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081819e48b44c019e8798ec6c4bac .day 4, left_ff8081819e48b44c019e8798ec6c4bac .day 5, left_ff8081819e48b44c019e8798ec6c4bac .day 6, left_ff8081819e48b44c019e8798ec6c4bac .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文
第五十五条　经营者违反本条例第十六条规定，由市场监督管理部门或者有关行政管理部门责令停止使用合同格式条款；拒不停止使用的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebbcc0bf826c2 := inBand 1000000 5000000
theorem rule_ff8080816eb1afb8016ebbcc0bf826c2 (fen : Nat) :
    fine_ff8080816eb1afb8016ebbcc0bf826c2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebbcc0bf826c2 999999, fine_ff8080816eb1afb8016ebbcc0bf826c2 1000000, fine_ff8080816eb1afb8016ebbcc0bf826c2 5000000, fine_ff8080816eb1afb8016ebbcc0bf826c2 5000001) =
    (false, true, true, false) := by decide

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文
第五十七条　违反本条例规定，未在人员密集场所提示消防安全事项的，由消防救援机构责令限期改正；逾期不改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081817c793497017c7c7d9e8f0369 := inBand 200000 1000000
theorem rule_ff8081817c793497017c7c7d9e8f0369 (fen : Nat) :
    fine_ff8081817c793497017c7c7d9e8f0369 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081817c793497017c7c7d9e8f0369 199999, fine_ff8081817c793497017c7c7d9e8f0369 200000, fine_ff8081817c793497017c7c7d9e8f0369 1000000, fine_ff8081817c793497017c7c7d9e8f0369 1000001) =
    (false, true, true, false) := by decide

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文
第十一条　生产水产苗种的单位和个人，应当向所在区渔业主管部门提出申请，经市渔业主管部门批准并发给水产苗种生产许可证后准予生产。但是，渔业生产者自育、自用水产苗种的除外。
取得水产苗种生产许可证，应当具备以下条件：
（一）苗种生产用水水质符合国家渔业水质标准；
（二）具备相应的生产场所和其他必要设施；
（三）具有相应的专业技术人员；
（四）苗种生产品种符合国家或者本市规定。
市渔业主管部门应当自收到申请之日起二十个工作日内作出许可或者不许可的决定。对不予许可的，应当书面答复并说明理由。
期限余量 · 「自收到申请之日起二十个工作日内」
-/
def left_ff8080816eb1afb8016ebf5556064b45 := remaining .workday 20
theorem rule_ff8080816eb1afb8016ebf5556064b45 (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebf5556064b45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8080816eb1afb8016ebf5556064b45 .workday 19, left_ff8080816eb1afb8016ebf5556064b45 .workday 20, left_ff8080816eb1afb8016ebf5556064b45 .workday 21, left_ff8080816eb1afb8016ebf5556064b45 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文
第四十六条　违反本条例第十四条规定，擅自移动或者破坏重要湿地保护标志的，由区湿地保护管理部门责令限期改正；拒不改正的，处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081818c24e05b018c661ed1ae3880 := inBand 100000 500000
theorem rule_ff8081818c24e05b018c661ed1ae3880 (fen : Nat) :
    fine_ff8081818c24e05b018c661ed1ae3880 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818c24e05b018c661ed1ae3880 99999, fine_ff8081818c24e05b018c661ed1ae3880 100000, fine_ff8081818c24e05b018c661ed1ae3880 500000, fine_ff8081818c24e05b018c661ed1ae3880 500001) =
    (false, true, true, false) := by decide

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文
第十五条　燃气设施建设工程竣工后，建设单位应当依法组织竣工验收，未经验收或者验收不合格的，不得投入使用。建设单位应当自竣工验收合格之日起十五日内，将竣工验收情况报市公用事业管理部门或者区城市管理部门备案。
住房城乡建设部门按照国家和本市有关规定，对燃气设施建设工程的质量和施工安全实施监督管理。
期限余量 · 「自竣工验收合格之日起十五日内」
-/
def left_ff8081817d7e729d017d8e7d2a181ceb := remaining .day 15
theorem rule_ff8081817d7e729d017d8e7d2a181ceb (used : Nat) :
    (∃ r : Int, left_ff8081817d7e729d017d8e7d2a181ceb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817d7e729d017d8e7d2a181ceb .day 14, left_ff8081817d7e729d017d8e7d2a181ceb .day 15, left_ff8081817d7e729d017d8e7d2a181ceb .day 16, left_ff8081817d7e729d017d8e7d2a181ceb .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文
第四十条　违反本条例规定有下列行为之一的,由市或者区爱卫会办公室责令限期改正；逾期不改正的，按照下列规定予以处罚：
（一）违反第十六条第二款规定，未按照要求使用杀灭方法或者使用质量不合格的防治病媒生物药剂、器械的，处以一千元以上五千元以下罚款；
（二）单位违反第十七条第一款规定，未采取有效防治措施或者未消除病媒生物孳生和栖息环境，致使病媒生物密度超标的，处以五千元以上三万元以下罚款，对主要负责人处以二百元以上二千元以下罚款；
（三）单位违反第十八条规定，未设置病媒生物防治设施或者未进行经常性病媒生物杀灭的，处以二千元以上二万元以下罚款，对主要负责人处以二百元以上二千元以下罚款；
（四）违反第二十二条第二款规定，聘用不合格的人员从事病媒生物防治作业的，对聘用单位处以一千元以上一万元以下罚款；
（五）违反第二十四条规定，销售质量不合格的防治病媒生物药剂或者器械的，没收违法物品，对单位处以三千元以上三万元以下罚款，对个人处以五百元以上五千元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebf7c76925275 := inBand 100000 1000000
theorem rule_ff8080816eb1afb8016ebf7c76925275 (fen : Nat) :
    fine_ff8080816eb1afb8016ebf7c76925275 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf7c76925275 99999, fine_ff8080816eb1afb8016ebf7c76925275 100000, fine_ff8080816eb1afb8016ebf7c76925275 1000000, fine_ff8080816eb1afb8016ebf7c76925275 1000001) =
    (false, true, true, false) := by decide

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文
第四十四条　开发建设单位应当自新建物业竣工验收合格之日起六十日内，向前期物业服务企业提供下列资料：
（一）竣工总平面图，单体建筑、结构、设备的竣工图，附属配套设施、地下管网工程竣工图等资料；
（二）物业竣工验收资料；
（三）共用设施设备安装、使用、维护和保养技术资料；
（四）物业质量保证书和使用说明书；
（五）物业管理需要的其他资料。
期限余量 · 「自新建物业竣工验收合格之日起六十日内」
-/
def left_ff8081817d7e735a017d8eb6da6420dc := remaining .day 60
theorem rule_ff8081817d7e735a017d8eb6da6420dc (used : Nat) :
    (∃ r : Int, left_ff8081817d7e735a017d8eb6da6420dc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081817d7e735a017d8eb6da6420dc .day 59, left_ff8081817d7e735a017d8eb6da6420dc .day 60, left_ff8081817d7e735a017d8eb6da6420dc .day 61, left_ff8081817d7e735a017d8eb6da6420dc .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文
第四十三条　检验、检测机构应当自受理检验、检测申请之日起十个工作日内与申请人约定实施检验、检测的日期；自现场检验、检测完成之日起两个工作日内出具检验、检测意见通知书，并在十个工作日内出具检验、检测报告。相关安全技术规范另有规定的，从其规定。
期限余量 · 「自受理检验、检测申请之日起十个工作日内」
-/
def left_2c90e5bb65c68cfd0166a9ef35ed07c9 := remaining .workday 10
theorem rule_2c90e5bb65c68cfd0166a9ef35ed07c9 (used : Nat) :
    (∃ r : Int, left_2c90e5bb65c68cfd0166a9ef35ed07c9 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_2c90e5bb65c68cfd0166a9ef35ed07c9 .workday 9, left_2c90e5bb65c68cfd0166a9ef35ed07c9 .workday 10, left_2c90e5bb65c68cfd0166a9ef35ed07c9 .workday 11, left_2c90e5bb65c68cfd0166a9ef35ed07c9 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文
第三十三条　医疗机构和有关单位不执行凭证用血制度或者在执行时弄虚作假的，由市或者区、县卫生行政部门责令改正；拒不改正的，处以五千元以上三万元以下的罚款，对单位主管领导和直接责任人依法给予行政处分。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def fine_4028abcc61277793016127c730940808 := inBand 500000 3000000
theorem rule_4028abcc61277793016127c730940808 (fen : Nat) :
    fine_4028abcc61277793016127c730940808 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_4028abcc61277793016127c730940808 499999, fine_4028abcc61277793016127c730940808 500000, fine_4028abcc61277793016127c730940808 3000000, fine_4028abcc61277793016127c730940808 3000001) =
    (false, true, true, false) := by decide

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文
第五十三条　企业事业单位和其他生产经营者拆除或者停用污染防治设施，应当提前十日向所在地的区生态环境主管部门报告，说明拆除或者停用理由。对经采取其他措施污染物排放能够达到规定要求的，区生态环境主管部门应当自接到报告之日起十日内予以批复。
污染防治设施因异常情况影响处理效果或者因故障、不可抗力等紧急情况停运的，企业事业单位和其他生产经营者应当停运排放相应污染物的生产设施，采取应急措施，并在十二小时内向生态环境主管部门报告，生态环境主管部门应当立即赴现场核实处理。
期限余量 · 「自接到报告之日起十日内」
-/
def left_2c90e5b96888241901689e3c27340665 := remaining .day 10
theorem rule_2c90e5b96888241901689e3c27340665 (used : Nat) :
    (∃ r : Int, left_2c90e5b96888241901689e3c27340665 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5b96888241901689e3c27340665 .day 9, left_2c90e5b96888241901689e3c27340665 .day 10, left_2c90e5b96888241901689e3c27340665 .day 11, left_2c90e5b96888241901689e3c27340665 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文
第六十一条　违反本条例规定，擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，由城市管理部门责令改正，处十万元以上一百万元以下罚款，没收违法所得。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def fine_ff8081819fad4019019fda22702c5cee := inBand 10000000 100000000
theorem rule_ff8081819fad4019019fda22702c5cee (fen : Nat) :
    fine_ff8081819fad4019019fda22702c5cee fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819fad4019019fda22702c5cee 9999999, fine_ff8081819fad4019019fda22702c5cee 10000000, fine_ff8081819fad4019019fda22702c5cee 100000000, fine_ff8081819fad4019019fda22702c5cee 100000001) =
    (false, true, true, false) := by decide

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文
第三十条　违反本条例第十七条规定，未经电力主管部门批准或者未采取安全措施，在依法划定的电力线路保护区内进行作业的，由电力主管部门责令停止作业、恢复原状；拒不停止作业、恢复原状的，对个人处以五百元以上三千元以下的罚款，对单位处以五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_4028abcc61277793016127c98bdc0a6a := inBand 500000 1000000
theorem rule_4028abcc61277793016127c98bdc0a6a (fen : Nat) :
    fine_4028abcc61277793016127c98bdc0a6a fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_4028abcc61277793016127c98bdc0a6a 499999, fine_4028abcc61277793016127c98bdc0a6a 500000, fine_4028abcc61277793016127c98bdc0a6a 1000000, fine_4028abcc61277793016127c98bdc0a6a 1000001) =
    (false, true, true, false) := by decide

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文
第八条　从事种畜禽生产经营或者生产商品代仔畜、雏禽的单位和个人，应当取得由市畜牧兽医行政主管部门核发的种畜禽生产经营许可证。
申请生产家畜卵子、冷冻精液、胚胎等遗传材料生产经营许可证，应当向市畜牧兽医行政主管部门提出申请。受理申请的畜牧兽医行政主管部门应当自收到申请之日起六十个工作日内依法决定是否发给生产经营许可证。
期限余量 · 「自收到申请之日起六十个工作日内」
-/
def left_ff8080816eb1afb8016ebad6673e6cce := remaining .workday 60
theorem rule_ff8080816eb1afb8016ebad6673e6cce (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ebad6673e6cce .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (left_ff8080816eb1afb8016ebad6673e6cce .workday 59, left_ff8080816eb1afb8016ebad6673e6cce .workday 60, left_ff8080816eb1afb8016ebad6673e6cce .workday 61, left_ff8080816eb1afb8016ebad6673e6cce .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文
第四十九条　侵犯商业秘密的，由市场监督管理部门责令停止违法行为，没收违法所得，处三十万元以上一百万元以下的罚款；情节严重的，处一百万元以上五百万元以下的罚款。法律、行政法规规定由其他部门查处的，依照其规定。
罚款区间 · 「一百万元以上五百万元以下的罚款」
-/
def fine_2c90e5b96c128b4c016d81e6ec662f0b := inBand 100000000 500000000
theorem rule_2c90e5b96c128b4c016d81e6ec662f0b (fen : Nat) :
    fine_2c90e5b96c128b4c016d81e6ec662f0b fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 400000000 :=
  offset_iff 100000000 500000000 fen (by decide)
example : (fine_2c90e5b96c128b4c016d81e6ec662f0b 99999999, fine_2c90e5b96c128b4c016d81e6ec662f0b 100000000, fine_2c90e5b96c128b4c016d81e6ec662f0b 500000000, fine_2c90e5b96c128b4c016d81e6ec662f0b 500000001) =
    (false, true, true, false) := by decide

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文
第三十八条　未经依法批准，进行本条例第二十四条第二款或者第二十五条规定的施工作业的，由发展改革部门责令停止违法行为；情节较重的，处二万元以上五万元以下的罚款；对违法修建的危害管道安全的建筑物、构筑物或者其他设施限期拆除；逾期未拆除的，由发展改革部门组织拆除，所需费用由违法行为人承担。
罚款区间 · 「二万元以上五万元以下的罚款」
-/
def fine_ff8081817c636282017c73c84ba00df5 := inBand 2000000 5000000
theorem rule_ff8081817c636282017c73c84ba00df5 (fen : Nat) :
    fine_ff8081817c636282017c73c84ba00df5 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081817c636282017c73c84ba00df5 1999999, fine_ff8081817c636282017c73c84ba00df5 2000000, fine_ff8081817c636282017c73c84ba00df5 5000000, fine_ff8081817c636282017c73c84ba00df5 5000001) =
    (false, true, true, false) := by decide

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文
第三十条　采矿权人在采矿许可证有效期内停采的，或者有效期届满不延期采矿的，应当自停采或者有效期届满之日起三十日内，向原发证机关提供停采注销勘查报告、闭坑报告和其他相关资料，申请办理采矿许可证注销手续。
期限余量 · 「自停采或者有效期届满之日起三十日内」
-/
def left_ff8080816eb1afb8016ec005a147689b := remaining .day 30
theorem rule_ff8080816eb1afb8016ec005a147689b (used : Nat) :
    (∃ r : Int, left_ff8080816eb1afb8016ec005a147689b .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eb1afb8016ec005a147689b .day 29, left_ff8080816eb1afb8016ec005a147689b .day 30, left_ff8080816eb1afb8016ec005a147689b .day 31, left_ff8080816eb1afb8016ec005a147689b .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文
第七十九条　违反本条例规定，造成海洋生态系统破坏的，由负有生态环境保护监督管理职责的部门、机构责令改正、采取补救措施，处每平方米一千元以上一万元以下罚款；有违法所得的，没收其违法所得。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8081819fad3f6e019fda23b4a7445c := inBand 100000 1000000
theorem rule_ff8081819fad3f6e019fda23b4a7445c (fen : Nat) :
    fine_ff8081819fad3f6e019fda23b4a7445c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819fad3f6e019fda23b4a7445c 99999, fine_ff8081819fad3f6e019fda23b4a7445c 100000, fine_ff8081819fad3f6e019fda23b4a7445c 1000000, fine_ff8081819fad3f6e019fda23b4a7445c 1000001) =
    (false, true, true, false) := by decide

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文
第四十一条　公共信用管理机构收到异议申请后，应当作出异议标注，属于本单位处理范围的，应当自收到异议申请之日起三个工作日内完成处理并将结果告知异议申请人；如需向社会信用信息提供单位核查信息的，应当自收到异议申请之日起十个工作日内完成核查和处理，并将结果告知异议申请人。接到核查通知的单位应当及时处理，并将核实后的信息记录同步至信用信息共享平台。
信用服务机构收到异议申请后，应当作出异议标注，并及时将处理结果和信息来源书面告知异议申请人；作出不予更正决定的，应当说明理由。
异议处理完毕后，应当取消异议标注。异议处理需要检验、检测、检疫、鉴定或者专家评审的，所需时间不计入异议申请办理时间。
期限余量 · 「自收到异议申请之日起三个工作日内」
-/
def left_ff80808175265dd401763c75f84e571f := remaining .workday 3
theorem rule_ff80808175265dd401763c75f84e571f (used : Nat) :
    (∃ r : Int, left_ff80808175265dd401763c75f84e571f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff80808175265dd401763c75f84e571f .workday 2, left_ff80808175265dd401763c75f84e571f .workday 3, left_ff80808175265dd401763c75f84e571f .workday 4, left_ff80808175265dd401763c75f84e571f .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文
第四十二条　违反本条例规定，邮政、快递、物流企业发现邮寄、夹带疑似毒品和非法邮寄运输麻醉药品、精神药品，未及时向公安机关报告的，由公安机关予以警告，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_4028abcc612777930161282da5a270ef := inBand 1000000 5000000
theorem rule_4028abcc612777930161282da5a270ef (fen : Nat) :
    fine_4028abcc612777930161282da5a270ef fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_4028abcc612777930161282da5a270ef 999999, fine_4028abcc612777930161282da5a270ef 1000000, fine_4028abcc612777930161282da5a270ef 5000000, fine_4028abcc612777930161282da5a270ef 5000001) =
    (false, true, true, false) := by decide

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文
第四十三条　违反本条例规定，擅自迁移、拆除、修缮红色资源，或者擅自进行原址重建，造成红色资源破坏的，由有管理职责的部门责令限期改正，造成严重后果的，处五万元以上五十万元以下的罚款。
前款规定的红色资源属于文物、英雄烈士纪念设施、历史文化名城名镇名村、历史风貌建筑的，依照有关法律、法规给予处罚。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081817d7e7116017d8e6aa46c1afc := inBand 5000000 50000000
theorem rule_ff8081817d7e7116017d8e6aa46c1afc (fen : Nat) :
    fine_ff8081817d7e7116017d8e6aa46c1afc fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081817d7e7116017d8e6aa46c1afc 4999999, fine_ff8081817d7e7116017d8e6aa46c1afc 5000000, fine_ff8081817d7e7116017d8e6aa46c1afc 50000000, fine_ff8081817d7e7116017d8e6aa46c1afc 50000001) =
    (false, true, true, false) := by decide

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文
第十五条　本市行政区域内的国家机关、社会团体、企业事业单位、其他组织，在批准成立或者领取营业执照之日起三十日内，到市或者区、县统计行政管理部门办理统计备案手续，报送基本统计单位备案表，并按照规定的统计范围和报表报送渠道建立统计关系，接受统计调查。
已办理统计备案手续的，隶属关系、经营范围和地址等发生变更，应当自变更之日起三十日内，到原备案的统计行政管理部门办理变更或者注销备案手续。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8080816eea6bee016ef8ba819e2f67 := remaining .day 30
theorem rule_ff8080816eea6bee016ef8ba819e2f67 (used : Nat) :
    (∃ r : Int, left_ff8080816eea6bee016ef8ba819e2f67 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080816eea6bee016ef8ba819e2f67 .day 29, left_ff8080816eea6bee016ef8ba819e2f67 .day 30, left_ff8080816eea6bee016ef8ba819e2f67 .day 31, left_ff8080816eea6bee016ef8ba819e2f67 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文
第五十七条　违反本条例第二十五条规定，闲置土地不进行临时绿化的，责令限期改正；逾期不改正的，按照临时绿化面积处以每平方米一百元以上二百元以下的罚款。
罚款区间 · 「一百元以上二百元以下的罚款」
-/
def fine_ff8081819fad31e2019fda1fc1384755 := inBand 10000 20000
theorem rule_ff8081819fad31e2019fda1fc1384755 (fen : Nat) :
    fine_ff8081819fad31e2019fda1fc1384755 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff8081819fad31e2019fda1fc1384755 9999, fine_ff8081819fad31e2019fda1fc1384755 10000, fine_ff8081819fad31e2019fda1fc1384755 20000, fine_ff8081819fad31e2019fda1fc1384755 20001) =
    (false, true, true, false) := by decide

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文
第二十三条　违反本规定，在绿色生态屏障一级管控区内擅自张贴、喷涂广告，或者乱刻乱画的，由市和相关区城市管理部门责令清除，处二千元以下罚款；情节严重的，处二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081819fad4019019fda2051835cd1 := inBand 200000 500000
theorem rule_ff8081819fad4019019fda2051835cd1 (fen : Nat) :
    fine_ff8081819fad4019019fda2051835cd1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081819fad4019019fda2051835cd1 199999, fine_ff8081819fad4019019fda2051835cd1 200000, fine_ff8081819fad4019019fda2051835cd1 500000, fine_ff8081819fad4019019fda2051835cd1 500001) =
    (false, true, true, false) := by decide

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文
第四十一条　违反本条例规定，肥料经营者未建立购销记录的，由土壤肥料管理机构责令限期改正；逾期不改正的，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_4028abcc61277793016127cddae60ddd := inBand 50000 200000
theorem rule_4028abcc61277793016127cddae60ddd (fen : Nat) :
    fine_4028abcc61277793016127cddae60ddd fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_4028abcc61277793016127cddae60ddd 49999, fine_4028abcc61277793016127cddae60ddd 50000, fine_4028abcc61277793016127cddae60ddd 200000, fine_4028abcc61277793016127cddae60ddd 200001) =
    (false, true, true, false) := by decide

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文
第五十五条　未按规定对供水设施维修、保养，或者发现跑、冒、滴、漏未及时抢修的，由节水主管部门责令改正；情节严重的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081817b149d62017b2a435dcf263f := inBand 1000000 10000000
theorem rule_ff8081817b149d62017b2a435dcf263f (fen : Nat) :
    fine_ff8081817b149d62017b2a435dcf263f fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081817b149d62017b2a435dcf263f 999999, fine_ff8081817b149d62017b2a435dcf263f 1000000, fine_ff8081817b149d62017b2a435dcf263f 10000000, fine_ff8081817b149d62017b2a435dcf263f 10000001) =
    (false, true, true, false) := by decide

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文
第六十二条　重点用能单位不按照规定要求开展能源审计、电平衡测试和热效率测试的，由节能行政主管部门责令限期改正；逾期不改正的，处以五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_4028abcc61277793016127da9e0c1981 := inBand 500000 2000000
theorem rule_4028abcc61277793016127da9e0c1981 (fen : Nat) :
    fine_4028abcc61277793016127da9e0c1981 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_4028abcc61277793016127da9e0c1981 499999, fine_4028abcc61277793016127da9e0c1981 500000, fine_4028abcc61277793016127da9e0c1981 2000000, fine_4028abcc61277793016127da9e0c1981 2000001) =
    (false, true, true, false) := by decide

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文
第四十条　违反本条例第二十二条规定的，没收计量器具，并可处以一千元以上一万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebf0ca7953bfe := inBand 100000 1000000
theorem rule_ff8080816eb1afb8016ebf0ca7953bfe (fen : Nat) :
    fine_ff8080816eb1afb8016ebf0ca7953bfe fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebf0ca7953bfe 99999, fine_ff8080816eb1afb8016ebf0ca7953bfe 100000, fine_ff8080816eb1afb8016ebf0ca7953bfe 1000000, fine_ff8080816eb1afb8016ebf0ca7953bfe 1000001) =
    (false, true, true, false) := by decide

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文
第四十二条　违反本条例第十七条规定，作业单位未经轨道交通运营单位同意在安全保护区内作业、未对作业影响区域进行动态监测、拒绝运营单位进入作业现场巡查或者未采取措施消除妨害的，由交通运输管理部门责令限期改正；逾期未改正的，处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def fine_ff808181857bbb760185859a1ad7151d := inBand 5000000 10000000
theorem rule_ff808181857bbb760185859a1ad7151d (fen : Nat) :
    fine_ff808181857bbb760185859a1ad7151d fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff808181857bbb760185859a1ad7151d 4999999, fine_ff808181857bbb760185859a1ad7151d 5000000, fine_ff808181857bbb760185859a1ad7151d 10000000, fine_ff808181857bbb760185859a1ad7151d 10000001) =
    (false, true, true, false) := by decide

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文
第六十二条　在道路上未按照规定高度架设横跨道路设施或者设置物体，其后果已经或者将危害交通安全的，由公安机关交通管理部门责令改正；拒不改正的，由公安机关交通管理部门强制清除，所需费用由行为人承担，并可处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff808081752b7d4301763c7045886257 := inBand 50000 100000
theorem rule_ff808081752b7d4301763c7045886257 (fen : Nat) :
    fine_ff808081752b7d4301763c7045886257 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff808081752b7d4301763c7045886257 49999, fine_ff808081752b7d4301763c7045886257 50000, fine_ff808081752b7d4301763c7045886257 100000, fine_ff808081752b7d4301763c7045886257 100001) =
    (false, true, true, false) := by decide

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文
第五十九条　违反本条例规定，货运源头单位放行超限超载货运车辆的，由交通运输主管部门责令改正，处三千元以上三万元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def fine_ff8081818d6d9371018d72f66b0e0e7d := inBand 300000 3000000
theorem rule_ff8081818d6d9371018d72f66b0e0e7d (fen : Nat) :
    fine_ff8081818d6d9371018d72f66b0e0e7d fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_ff8081818d6d9371018d72f66b0e0e7d 299999, fine_ff8081818d6d9371018d72f66b0e0e7d 300000, fine_ff8081818d6d9371018d72f66b0e0e7d 3000000, fine_ff8081818d6d9371018d72f66b0e0e7d 3000001) =
    (false, true, true, false) := by decide

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文
第三十八条　违反本条例规定，人工繁育国家重点保护野生动物、有重要生态、科学、社会价值的陆生野生动物和市重点保护野生动物，未建立人工繁育档案的，由市或者区野生动物保护主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff808181927f12760193d8cb8bd95753 := inBand 200000 2000000
theorem rule_ff808181927f12760193d8cb8bd95753 (fen : Nat) :
    fine_ff808181927f12760193d8cb8bd95753 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808181927f12760193d8cb8bd95753 199999, fine_ff808181927f12760193d8cb8bd95753 200000, fine_ff808181927f12760193d8cb8bd95753 2000000, fine_ff808181927f12760193d8cb8bd95753 2000001) =
    (false, true, true, false) := by decide

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文
第四十三条　违反本条例规定，在汛期或者其他发生紧急汛情、潮情、旱情时期，利用水工程设施和与防汛抗旱有关的水体从事旅游、航运、体育、餐饮、娱乐等活动，不服从统一管理的，由水行政主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8080816eb1afb8016ebb9cac621c9e := inBand 1000000 5000000
theorem rule_ff8080816eb1afb8016ebb9cac621c9e (fen : Nat) :
    fine_ff8080816eb1afb8016ebb9cac621c9e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8080816eb1afb8016ebb9cac621c9e 999999, fine_ff8080816eb1afb8016ebb9cac621c9e 1000000, fine_ff8080816eb1afb8016ebb9cac621c9e 5000000, fine_ff8080816eb1afb8016ebb9cac621c9e 5000001) =
    (false, true, true, false) := by decide

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文
第十八条　文化主管部门根据公示结果，拟订本级名录，报本级人民政府批准后公布。区文化主管部门应当自公布之日起十日内将本级名录向市文化主管部门备案。
期限余量 · 「自公布之日起十日内」
-/
def left_2c90e5ba65c68cf70167ee796aec4aed := remaining .day 10
theorem rule_2c90e5ba65c68cf70167ee796aec4aed (used : Nat) :
    (∃ r : Int, left_2c90e5ba65c68cf70167ee796aec4aed .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5ba65c68cf70167ee796aec4aed .day 9, left_2c90e5ba65c68cf70167ee796aec4aed .day 10, left_2c90e5ba65c68cf70167ee796aec4aed .day 11, left_2c90e5ba65c68cf70167ee796aec4aed .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市预防和治理校园欺凌若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5d4a40931c6
原文
第三十条　学校应当自启动调查处理程序之日起十日内完成调查，将调查结果书面通知学生监护人（家长）,并向学校的主管部门和教育行政部门备案。
学校应当对有关调查资料予以妥善保存。
期限余量 · 「自启动调查处理程序之日起十日内」
-/
def left_2c90e5ba65c68cf70167c5d4a40931c6 := remaining .day 10
theorem rule_2c90e5ba65c68cf70167c5d4a40931c6 (used : Nat) :
    (∃ r : Int, left_2c90e5ba65c68cf70167c5d4a40931c6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5ba65c68cf70167c5d4a40931c6 .day 9, left_2c90e5ba65c68cf70167c5d4a40931c6 .day 10, left_2c90e5ba65c68cf70167c5d4a40931c6 .day 11, left_2c90e5ba65c68cf70167c5d4a40931c6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文
第三十八条　在本市注册登记的网络食品交易第三方平台提供者及其分支机构、通过自建网站进行交易的食品生产经营者，应当按照国家有关规定向食品安全监督管理部门备案。食品安全监督管理部门应当及时向社会公开相关备案信息。
在本市以外注册登记的网络食品交易第三方平台提供者，应当自在本市提供网络食品交易第三方平台服务之日起三十日内，向食品安全监督管理部门提供其在本市实际从事网络食品交易第三方平台业务的机构名称、地址、负责人、联系方式等相关信息。
期限余量 · 「自在本市提供网络食品交易第三方平台服务之日起三十日内」
-/
def left_ff8081818c24df58018c660e621058d0 := remaining .day 30
theorem rule_ff8081818c24df58018c660e621058d0 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018c660e621058d0 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818c24df58018c660e621058d0 .day 29, left_ff8081818c24df58018c660e621058d0 .day 30, left_ff8081818c24df58018c660e621058d0 .day 31, left_ff8081818c24df58018c660e621058d0 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
