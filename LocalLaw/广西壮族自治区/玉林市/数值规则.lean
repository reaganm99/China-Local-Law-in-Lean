import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文
第四十九条　违反本条例第三十一条第二款规定，使用农药不符合国家有关农药安全使用规定的，由县级以上农业主管部门责令停止违法行为，根据所造成的危害后果，给予警告，处三千元以上三万元以下的罚款。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def fine_2c90e5bb6200722a01638abaf1f54c78 := inBand 300000 3000000
theorem rule_2c90e5bb6200722a01638abaf1f54c78 (fen : Nat) :
    fine_2c90e5bb6200722a01638abaf1f54c78 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (fine_2c90e5bb6200722a01638abaf1f54c78 299999, fine_2c90e5bb6200722a01638abaf1f54c78 300000, fine_2c90e5bb6200722a01638abaf1f54c78 3000000, fine_2c90e5bb6200722a01638abaf1f54c78 3000001) =
    (false, true, true, false) := by decide

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文
第十七条　传统村落保护发展规划经批准后，县（市、区）人民政府应当自批准之日起三十日内向社会公布。
期限余量 · 「自批准之日起三十日内」
-/
def left_2c90e5b96a292396016ade979e2c0f3c := remaining .day 30
theorem rule_2c90e5b96a292396016ade979e2c0f3c (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016ade979e2c0f3c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96a292396016ade979e2c0f3c .day 29, left_2c90e5b96a292396016ade979e2c0f3c .day 30, left_2c90e5b96a292396016ade979e2c0f3c .day 31, left_2c90e5b96a292396016ade979e2c0f3c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文
第二十九条　违反本条例第二十三条第二款规定，在划定的重点保护河段、河堤、河滩从事餐饮经营活动的，由市场监督管理主管部门责令停止违法行为，采取补救措施，没收违法所得，并处二千元以上一万元以下罚款。
违反本条例第二十三条第三款规定，向北流河干流、支流、水库倾倒餐厨废弃物、排放污水的，由市生态环境主管部门及其派出机构对单位处五千元以上五万元以下罚款，对个人处二百元以上二千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081818a1cb546018b088a10fc6b3e := inBand 200000 1000000
theorem rule_ff8081818a1cb546018b088a10fc6b3e (fen : Nat) :
    fine_ff8081818a1cb546018b088a10fc6b3e fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081818a1cb546018b088a10fc6b3e 199999, fine_ff8081818a1cb546018b088a10fc6b3e 200000, fine_ff8081818a1cb546018b088a10fc6b3e 1000000, fine_ff8081818a1cb546018b088a10fc6b3e 1000001) =
    (false, true, true, false) := by decide

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文
第四十一条　违反本条例第二十六条第二款规定，畜禽养殖场、养殖小区和养殖专业户未依法对染疫畜禽尸体和病害畜禽养殖废弃物进行深埋、化制、焚烧等无害化处理的，由市、县（市、区）动物卫生监督机构责令无害化处理，所需处理费用由违法行为人承担，可以处一千元以上三千元以下的罚款。
罚款区间 · 「一千元以上三千元以下的罚款」
-/
def fine_ff8080816eb1afb8016eb6e33aeb4d9c := inBand 100000 300000
theorem rule_ff8080816eb1afb8016eb6e33aeb4d9c (fen : Nat) :
    fine_ff8080816eb1afb8016eb6e33aeb4d9c fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8080816eb1afb8016eb6e33aeb4d9c 99999, fine_ff8080816eb1afb8016eb6e33aeb4d9c 100000, fine_ff8080816eb1afb8016eb6e33aeb4d9c 300000, fine_ff8080816eb1afb8016eb6e33aeb4d9c 300001) =
    (false, true, true, false) := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文
第六十条　违反本条例第三十九条规定，宠物在城市道路、其他公共场所排泄粪便的，责令饲养人立即清除；拒不清除的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_4028abcc61277793016127eb52d32aeb := inBand 5000 20000
theorem rule_4028abcc61277793016127eb52d32aeb (fen : Nat) :
    fine_4028abcc61277793016127eb52d32aeb fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_4028abcc61277793016127eb52d32aeb 4999, fine_4028abcc61277793016127eb52d32aeb 5000, fine_4028abcc61277793016127eb52d32aeb 20000, fine_4028abcc61277793016127eb52d32aeb 20001) =
    (false, true, true, false) := by decide

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文
第二十八条　违反本条例第十九条第二项至第六项规定，绿化养护管理责任人未履行养护管理职责，或者养护不当造成绿地严重损害的，由城市绿化行政主管部门责令限期改正；逾期未改正的，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181842c261c01842c9ef44600f6 := inBand 200000 1000000
theorem rule_ff808181842c261c01842c9ef44600f6 (fen : Nat) :
    fine_ff808181842c261c01842c9ef44600f6 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181842c261c01842c9ef44600f6 199999, fine_ff808181842c261c01842c9ef44600f6 200000, fine_ff808181842c261c01842c9ef44600f6 1000000, fine_ff808181842c261c01842c9ef44600f6 1000001) =
    (false, true, true, false) := by decide

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文
第十条　制定和修改村民自治章程、村规民约应当以社会主义核心价值观为引领，鼓励对规范村民行为、维护公共秩序、保障群众权益、调解民间纠纷、保护生态环境、管理村容村貌、维护公共设施、传承优秀传统文化、引导遵守公序良俗、倡导优良家风家教、培养文明礼仪等内容作出规定。
制定或者修改的村民自治章程、村规民约，村民委员会应当在村民会议表决通过后十日内报镇人民政府备案。
村民自治章程、村规民约有与宪法、法律、法规和国家政策相抵触或者有侵犯村民合法权益内容的，镇人民政府应当责令改正。
期限余量 · 「十日内」
-/
def left_ff8081818f19d70e018f5ce10ed44196 := remaining .day 10
theorem rule_ff8081818f19d70e018f5ce10ed44196 (used : Nat) :
    (∃ r : Int, left_ff8081818f19d70e018f5ce10ed44196 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818f19d70e018f5ce10ed44196 .day 9, left_ff8081818f19d70e018f5ce10ed44196 .day 10, left_ff8081818f19d70e018f5ce10ed44196 .day 11, left_ff8081818f19d70e018f5ce10ed44196 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
原文
第十四条　有下列行为之一的，由市、县（市、区）市场监督管理部门处罚：
（一）生产、销售含磷洗涤用品的，责令停止生产、销售，没收其违法生产、销售的产品和违法所得，并处违法生产、销售产品货值金额一倍以上三倍以下的罚款；
（二）工业企业在生产中使用含磷洗涤用品的，责令停止使用，处一万元以上五万元以下的罚款；情节严重的，处五万元以上十万元以下的罚款；
（三）服务业经营者使用含磷洗涤用品开展经营性服务的，责令停止使用，处一千元以上一万元以下的罚款；情节严重的，处一万元以上三万元以下的罚款。
罚款区间 · 「一万元以上三万元以下的罚款」
-/
def fine_ff80808175265dd40175d0b2af157fb8 := inBand 1000000 3000000
theorem rule_ff80808175265dd40175d0b2af157fb8 (fen : Nat) :
    fine_ff80808175265dd40175d0b2af157fb8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80808175265dd40175d0b2af157fb8 999999, fine_ff80808175265dd40175d0b2af157fb8 1000000, fine_ff80808175265dd40175d0b2af157fb8 3000000, fine_ff80808175265dd40175d0b2af157fb8 3000001) =
    (false, true, true, false) := by decide

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文
第二十四条　违反本条例规定露天焚烧秸秆的，由市生态环境主管部门及其派出机构，或者县级以上人民政府确定的监督管理部门责令改正，并可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181862eda2a01863a9007d944d8 := inBand 50000 200000
theorem rule_ff808181862eda2a01863a9007d944d8 (fen : Nat) :
    fine_ff808181862eda2a01863a9007d944d8 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181862eda2a01863a9007d944d8 49999, fine_ff808181862eda2a01863a9007d944d8 50000, fine_ff808181862eda2a01863a9007d944d8 200000, fine_ff808181862eda2a01863a9007d944d8 200001) =
    (false, true, true, false) := by decide

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文
第十四条　绩效管理工作机构、绩效管理考评单位应当建立绩效跟踪反馈机制，将年度绩效目标推进过程中发现的问题反馈绩效责任单位。
绩效责任单位应当在收到整改要求之日起十个工作日内作出情况说明、提出整改措施，并在规定时间内反馈整改结果。
期限余量 · 「十个工作日内」
-/
def left_ff8081818c24e05b018c4852649d68f1 := remaining .workday 10
theorem rule_ff8081818c24e05b018c4852649d68f1 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018c4852649d68f1 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (left_ff8081818c24e05b018c4852649d68f1 .workday 9, left_ff8081818c24e05b018c4852649d68f1 .workday 10, left_ff8081818c24e05b018c4852649d68f1 .workday 11, left_ff8081818c24e05b018c4852649d68f1 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文
第二十六条　违反本条例规定，在苏烟水库饮用水水源保护区内丢弃或者掩埋畜禽尸体以及含病原体的其他废物的，由动物卫生监督机构责令改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff80818179b2b3250179ca3cdc410eb2 := inBand 200000 2000000
theorem rule_ff80818179b2b3250179ca3cdc410eb2 (fen : Nat) :
    fine_ff80818179b2b3250179ca3cdc410eb2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff80818179b2b3250179ca3cdc410eb2 199999, fine_ff80818179b2b3250179ca3cdc410eb2 200000, fine_ff80818179b2b3250179ca3cdc410eb2 2000000, fine_ff80818179b2b3250179ca3cdc410eb2 2000001) =
    (false, true, true, false) := by decide

/- 《玉林市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
原文
第十七条　违反本条例第十三条第二款规定，在禁止燃放烟花爆竹区域内，从事喜庆、殡仪等服务的经营者为服务对象提供燃放烟花爆竹服务，造成违法燃放烟花爆竹事实的，由公安机关对经营者处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8080816f8ed853016f8f556ae60263 := inBand 50000 200000
theorem rule_ff8080816f8ed853016f8f556ae60263 (fen : Nat) :
    fine_ff8080816f8ed853016f8f556ae60263 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8080816f8ed853016f8f556ae60263 49999, fine_ff8080816f8ed853016f8f556ae60263 50000, fine_ff8080816f8ed853016f8f556ae60263 200000, fine_ff8080816f8ed853016f8f556ae60263 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
