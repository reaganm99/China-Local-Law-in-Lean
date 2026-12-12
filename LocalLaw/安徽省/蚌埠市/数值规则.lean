import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文
第二十七条　法规经市人民代表大会或者常务委员会通过后，法制工作委员会应当在十五日内按照规定报送省人民代表大会常务委员会批准。
期限余量 · 「十五日内」
-/
def left_4028abcc61277793016127d510d01413 := remaining .day 15
theorem rule_4028abcc61277793016127d510d01413 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127d510d01413 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127d510d01413 .day 14, left_4028abcc61277793016127d510d01413 .day 15, left_4028abcc61277793016127d510d01413 .day 16, left_4028abcc61277793016127d510d01413 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文
第十条　市场监督管理等部门应当落实商事制度改革措施，优化市场主体登记办理流程，提供市场主体登记、公章刻制、涉税业务办理、社保登记、医保登记、银行预约开户、住房公积金缴存登记等一站式集成服务。除涉及前置许可外，对申请材料齐全、符合法定形式的市场主体开办手续，应当在一个工作日内办结。
推进“一照通”改革，将营业执照与相关行政许可、备案合并办理，实行一窗受理、一次审批、一照准营。
期限余量 · 「一个工作日内」
-/
def left_ff8081818c24e05b018c8a2ed4380704 := remaining .workday 1
theorem rule_ff8081818c24e05b018c8a2ed4380704 (used : Nat) :
    (∃ r : Int, left_ff8081818c24e05b018c8a2ed4380704 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (left_ff8081818c24e05b018c8a2ed4380704 .workday 0, left_ff8081818c24e05b018c8a2ed4380704 .workday 1, left_ff8081818c24e05b018c8a2ed4380704 .workday 2, left_ff8081818c24e05b018c8a2ed4380704 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文
第四十九条　违反本条例第二十六条规定，建设单位、物业服务企业不移交物业承接查验资料的，由县级人民政府城市管理部门责令限期改正；逾期仍不移交的，对建设单位、物业服务企业予以通报，处以一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff808181971b86bf01975223de4d316e := inBand 1000000 10000000
theorem rule_ff808181971b86bf01975223de4d316e (fen : Nat) :
    fine_ff808181971b86bf01975223de4d316e fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff808181971b86bf01975223de4d316e 999999, fine_ff808181971b86bf01975223de4d316e 1000000, fine_ff808181971b86bf01975223de4d316e 10000000, fine_ff808181971b86bf01975223de4d316e 10000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文
第二十二条　经营性停车设施的经营者应当遵守下列规定：
（一）依法办理工商登记等手续；
（二）办理工商登记后十五日内，向所在地城市管理行政执法部门备案；
（三）制定并落实经营服务、车辆停放、安全保障、卫生保洁等管理制度和突发事件应急预案；
（四）按照规范设置交通标志、标线，配置监控、照明、消防、排水、通风等设施，并定期维护保养，确保正常使用；
（五）在显著位置明示停车场名称、开放时间、收费单位、收费依据、收费标准、泊位数量以及服务和投诉电话；
（六）按照明示的标准收费，出具合法票据；
（七）确需停止经营的，应当提前五日向社会公告，并自停止经营之日起十五日内向城市管理行政执法部门备案；
（八）法律、法规的其他规定。
期限余量 · 「自停止经营之日起十五日内」
-/
def left_ff8081817e581772017e6ffca5a80b39 := remaining .day 15
theorem rule_ff8081817e581772017e6ffca5a80b39 (used : Nat) :
    (∃ r : Int, left_ff8081817e581772017e6ffca5a80b39 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff8081817e581772017e6ffca5a80b39 .day 14, left_ff8081817e581772017e6ffca5a80b39 .day 15, left_ff8081817e581772017e6ffca5a80b39 .day 16, left_ff8081817e581772017e6ffca5a80b39 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文
第十四条　交易期间，因不可抗力、电子交易系统发生故障影响交易正常进行、交易项目权属存在争议、交易条件发生重大改变的，应当中止交易。中止交易的情形消除后，应当及时恢复交易。
因项目实施主体原因在完成项目登记之日起三十日内未进行交易，经催告七日内无正当理由仍不进行交易的，或者人民法院、仲裁机构、有关行政执法部门确认项目实施主体对交易项目无处理权的，应当终止交易。
期限余量 · 「三十日内」
-/
def left_ff80818185c455590185c792225110e3 := remaining .day 30
theorem rule_ff80818185c455590185c792225110e3 (used : Nat) :
    (∃ r : Int, left_ff80818185c455590185c792225110e3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818185c455590185c792225110e3 .day 29, left_ff80818185c455590185c792225110e3 .day 30, left_ff80818185c455590185c792225110e3 .day 31, left_ff80818185c455590185c792225110e3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文
第十三条　养犬实行登记制度，养犬人应当自取得犬只免疫证之日起十五日内，到公安部门设立的养犬登记服务场所申请养犬登记。
公安部门可以在动物诊疗机构设立养犬登记服务场所，方便养犬人在同一场所办理养犬登记和犬只狂犬病免疫接种。
期限余量 · 「自取得犬只免疫证之日起十五日内」
-/
def left_ff808181844232f701844f8f4dfc3573 := remaining .day 15
theorem rule_ff808181844232f701844f8f4dfc3573 (used : Nat) :
    (∃ r : Int, left_ff808181844232f701844f8f4dfc3573 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff808181844232f701844f8f4dfc3573 .day 14, left_ff808181844232f701844f8f4dfc3573 .day 15, left_ff808181844232f701844f8f4dfc3573 .day 16, left_ff808181844232f701844f8f4dfc3573 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《蚌埠市农药包装废弃物回收处置条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853dc4ae3a44
原文
第二十条　农药经营者和农药包装废弃物村级回收点、集中贮存点违反本条例第十五条规定，未按规定建立农药包装废弃物回收台账的，由农业农村部门责令改正；拒不改正或者情节严重的，可以处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff541ea01a0853dc4ae3a44 := inBand 200000 2000000
theorem rule_ff8081819ff541ea01a0853dc4ae3a44 (fen : Nat) :
    fine_ff8081819ff541ea01a0853dc4ae3a44 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0853dc4ae3a44 199999, fine_ff8081819ff541ea01a0853dc4ae3a44 200000, fine_ff8081819ff541ea01a0853dc4ae3a44 2000000, fine_ff8081819ff541ea01a0853dc4ae3a44 2000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853d88363a3d
原文
第二十三条　违反本条例规定，有下列行为之一，由市、县生态环境部门责令改正，处以罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭：
（一）将医疗废物混入生活垃圾的；
（二）在非贮存地点倾倒、堆放医疗废物的；
（三）在运输过程中沿途丢弃、遗撒医疗废物的；
（四）未按照国家环境保护标准贮存、处置医疗废物的。
有前款第一项、第四项行为之一，处五万元以上二十万元以下罚款；拒不改正的，处二十万元以上一百万元以下罚款。有前款第二项、第三项行为之一，处二十万元以上二百万元以下罚款；对直接负责的主管人员和其他直接责任人员处二万元以上十万元以下罚款；造成严重后果的，处二百万元以上五百万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a0853d88363a3d := inBand 2000000 10000000
theorem rule_ff8081819ff541ea01a0853d88363a3d (fen : Nat) :
    fine_ff8081819ff541ea01a0853d88363a3d fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0853d88363a3d 1999999, fine_ff8081819ff541ea01a0853d88363a3d 2000000, fine_ff8081819ff541ea01a0853d88363a3d 10000000, fine_ff8081819ff541ea01a0853d88363a3d 10000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文
第三十七条　违反第十三条第一款规定，未经批准擅自关闭、闲置或者拆除生活垃圾处置设施、场所的，由城市管理行政执法部门责令改正，没收违法所得，对单位处以十万元以上一百万元以下的罚款。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff808081752b7d4301761ce63b5847f2 := inBand 10000000 100000000
theorem rule_ff808081752b7d4301761ce63b5847f2 (fen : Nat) :
    fine_ff808081752b7d4301761ce63b5847f2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff808081752b7d4301761ce63b5847f2 9999999, fine_ff808081752b7d4301761ce63b5847f2 10000000, fine_ff808081752b7d4301761ce63b5847f2 100000000, fine_ff808081752b7d4301761ce63b5847f2 100000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文
第二十一条　有下列情形之一的，城市管理行政执法部门可以书面请求有关行政管理部门协助：
（一）需要的文书、资料、信息由有关行政管理部门掌握，自行收集难以取得的；
（二）需要出具专业认定意见的；
（三）其他需要协助的情形。
调取文书、资料、信息的，有关行政管理部门应当在三个工作日内提供；情况复杂的，经负责人批准可以延长三个工作日。不能提供协助的，应当书面说明理由。
需要出具专业认定意见的，有关行政管理部门应当在七个工作日内出具明确的书面意见；情况复杂的，经负责人批准可以适当延长并明确答复期限。
期限余量 · 「七个工作日内」
-/
def left_2c90e5ba613c839601614621a1330016 := remaining .workday 7
theorem rule_2c90e5ba613c839601614621a1330016 (used : Nat) :
    (∃ r : Int, left_2c90e5ba613c839601614621a1330016 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .workday 7 used
example : (left_2c90e5ba613c839601614621a1330016 .workday 6, left_2c90e5ba613c839601614621a1330016 .workday 7, left_2c90e5ba613c839601614621a1330016 .workday 8, left_2c90e5ba613c839601614621a1330016 .day 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文
第三十二条　工程竣工后，应当拆除工地围挡等临时设施，清运渣土、剩料，及时清理、平整场地。
违反前款规定的，处五百元以上一千元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff8081819ff54ab801a0853ce9a02d7f := inBand 50000 100000
theorem rule_ff8081819ff54ab801a0853ce9a02d7f (fen : Nat) :
    fine_ff8081819ff54ab801a0853ce9a02d7f fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081819ff54ab801a0853ce9a02d7f 49999, fine_ff8081819ff54ab801a0853ce9a02d7f 50000, fine_ff8081819ff54ab801a0853ce9a02d7f 100000, fine_ff8081819ff54ab801a0853ce9a02d7f 100001) =
    (false, true, true, false) := by decide

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文
第三十五条　有下列行为之一的，由城市管理行政执法部门予以处罚：
（一）违反本条例第十三条规定，建设项目的配套绿化工程竣工后未达到规定的绿地率标准的，责令限期改正，并按照建设工程管理有关法律法规的规定予以处罚；
（二）违反本条例第二十条第三款规定，建设单位、施工单位未经批准或者未按照批准的设计方案和施工图施工的，责令停止施工、限期改正或者采取其他补救措施；
（三）违反本条例第二十一条规定，建设项目的配套绿化工程未与主体工程同时交付使用的，应当责令在此后的第一个绿化季节完成绿化，交付使用；
（四）违反本条例第二十六条、二十七条规定，未经批准擅自占用绿化用地的、经批准临时占用绿化用地但未按期恢复原状的、擅自改变已建成绿地使用性质的，责令限期退还、恢复原状，并处所占绿化用地面积每平方米五百元以上一千元以下的罚款；造成损失的，应当负赔偿责任；
（五）违反本条例第二十八条第一款规定，擅自在城镇道路绿化带开设道路出入口的，责令停止侵害，恢复原状或者采取其他补救措施，并处以每棵树二千元以上一万元以下、每平方米绿地五百元以上一千元以下的罚款；造成其他损失的，应当负赔偿责任；
（六）违反本条例第二十九条规定，擅自移植、砍伐、重修剪树木的，责令停止侵害，补植树木或者采取其他补救措施，并处以每棵树二千元以上一万元以下的罚款。造成其他损失的，应当负赔偿责任；
（七）违反本条例第三十条第一款规定，绿化保护管理单位未按照绿化养护技术规范和标准进行养护的，责令限期改正，逾期不改正的，处以二千元以上一万元以下的罚款；
（八）违反本条例第三十一条规定，损害绿化或者绿化设施的，责令停止侵害、恢复原状，造成损失的，应当负赔偿责任，并处二百元以上一千元以下的罚款。
罚款区间 · 「二百元以上一千元以下的罚款」
-/
def fine_ff8080816eb1afb8016ec0e9df981713 := inBand 20000 100000
theorem rule_ff8080816eb1afb8016ec0e9df981713 (fen : Nat) :
    fine_ff8080816eb1afb8016ec0e9df981713 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8080816eb1afb8016ec0e9df981713 19999, fine_ff8080816eb1afb8016ec0e9df981713 20000, fine_ff8080816eb1afb8016ec0e9df981713 100000, fine_ff8080816eb1afb8016ec0e9df981713 100001) =
    (false, true, true, false) := by decide

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文
第二十五条　违反本条例第十一条第一款规定，施工单位在大遗址保护范围和建设控制地带内进行工程建设发现古城址、古墓葬、古建筑遗址等文物不立即停止施工的，由市或者县人民政府文化和旅游部门责令立即停止施工；拒不停止施工造成文物损毁的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081817a9a35ae017aa29aa1c63012 := inBand 5000000 50000000
theorem rule_ff8081817a9a35ae017aa29aa1c63012 (fen : Nat) :
    fine_ff8081817a9a35ae017aa29aa1c63012 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081817a9a35ae017aa29aa1c63012 4999999, fine_ff8081817a9a35ae017aa29aa1c63012 5000000, fine_ff8081817a9a35ae017aa29aa1c63012 50000000, fine_ff8081817a9a35ae017aa29aa1c63012 50000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203ad7df05e2
原文
第二十九条　违反本条例第十二条第二款规定，居家养老服务机构歧视、恐吓、谩骂、侮辱、殴打、虐待、遗弃老年人的，由市、县（区）人民政府民政部门责令限期改正，给予警告；情节严重的，处五千元以上三万元以下罚款。
居家养老服务机构工作人员违反本条例规定的，依法给予处理。
市、县（区）司法行政部门应当为居家老年人依法维护自身合法权益提供法律支持和帮助。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def fine_ff8081818a1cb546018a203ad7df05e2 := inBand 500000 3000000
theorem rule_ff8081818a1cb546018a203ad7df05e2 (fen : Nat) :
    fine_ff8081818a1cb546018a203ad7df05e2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (fine_ff8081818a1cb546018a203ad7df05e2 499999, fine_ff8081818a1cb546018a203ad7df05e2 500000, fine_ff8081818a1cb546018a203ad7df05e2 3000000, fine_ff8081818a1cb546018a203ad7df05e2 3000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文
第四十二条　违反本条例第二十六条规定，医疗机构拒绝、推诿、拖延接收患者的，由卫生健康主管部门予以警告，并处五千元以上二万元以下罚款；造成严重后果的，处二万元以上五万元以下罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def fine_ff8081819878641401987e4f01a72efe := inBand 2000000 5000000
theorem rule_ff8081819878641401987e4f01a72efe (fen : Nat) :
    fine_ff8081819878641401987e4f01a72efe fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (fine_ff8081819878641401987e4f01a72efe 1999999, fine_ff8081819878641401987e4f01a72efe 2000000, fine_ff8081819878641401987e4f01a72efe 5000000, fine_ff8081819878641401987e4f01a72efe 5000001) =
    (false, true, true, false) := by decide

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文
第八条　市人民政府文化行政主管部门应当建立全市统一、共享的非物质文化遗产代表性项目评审专家库。专家库由历史、文学、艺术、民俗、宗教、医药、技艺等相关领域具有较高学术水平和良好职业道德的专家以及省级以上非物质文化遗产代表性项目的代表性传承人组成。
市、县、区人民政府文化行政主管部门应当从专家库中选择相关人员，组成评审小组和评审委员会，依法对本级非物质文化遗产代表性项目进行评审。
评审应当公开、公平、公正，按下列程序进行：
（一）对拟评审的非物质文化遗产代表性项目，由评审小组按照规定的条件进行初评，经评审小组成员过半数通过后形成初评意见；
（二）评审委员会对初评意见进行审议，经评审委员会成员过半数通过后形成审议意见；
（三）文化行政主管部门根据评审委员会审议意见，将评审通过的非物质文化遗产代表性项目，通过媒体公示征求公众意见，公示时间不少于二十日；
（四）公示期间，公民、法人或者其他组织提出异议的，文化行政主管部门应当进行调查，认为异议成立的，应当组织专家进行复审，并公示复审结果；认为异议不成立的，应当自收到异议之日起二十日内书面告知异议人并说明理由；
（五）文化行政主管部门将公示通过的非物质文化遗产代表性项目，报本级人民政府认定。
期限余量 · 「自收到异议之日起二十日内」
-/
def left_2c90e5ba67fb093a01681bc14eb80258 := remaining .day 20
theorem rule_2c90e5ba67fb093a01681bc14eb80258 (used : Nat) :
    (∃ r : Int, left_2c90e5ba67fb093a01681bc14eb80258 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_2c90e5ba67fb093a01681bc14eb80258 .day 19, left_2c90e5ba67fb093a01681bc14eb80258 .day 20, left_2c90e5ba67fb093a01681bc14eb80258 .day 21, left_2c90e5ba67fb093a01681bc14eb80258 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文
第三十二条　违反本条例第九条第一款、第二款规定的，由风景名胜区管理机构责令停止违法行为、恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款。
批准实施本条例第九条第一款、第二款规定行为的，对直接负责的主管人员和其他直接责任人员依法给予降级或者撤职处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def fine_ff8081819ff541ea01a0853cafb23a2d := inBand 50000000 100000000
theorem rule_ff8081819ff541ea01a0853cafb23a2d (fen : Nat) :
    fine_ff8081819ff541ea01a0853cafb23a2d fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0853cafb23a2d 49999999, fine_ff8081819ff541ea01a0853cafb23a2d 50000000, fine_ff8081819ff541ea01a0853cafb23a2d 100000000, fine_ff8081819ff541ea01a0853cafb23a2d 100000001) =
    (false, true, true, false) := by decide

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文
第十七条　电梯的维护保养应当由电梯制造单位或者依法取得许可的电梯安装、改造、修理单位进行。
电梯维护保养单位应当在本市行政区域内设置固定的办公场所，配备相应数量的持证人员、快速抢修的仪器设备和交通工具，并书面告知所在地市场监督管理部门。
维护保养单位信息变更的，应当自变更之日起三十日内书面告知所在地市场监督管理部门。
期限余量 · 「自变更之日起三十日内」
-/
def left_ff8080817703add201773d8019ea4771 := remaining .day 30
theorem rule_ff8080817703add201773d8019ea4771 (used : Nat) :
    (∃ r : Int, left_ff8080817703add201773d8019ea4771 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8080817703add201773d8019ea4771 .day 29, left_ff8080817703add201773d8019ea4771 .day 30, left_ff8080817703add201773d8019ea4771 .day 31, left_ff8080817703add201773d8019ea4771 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
