import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《九江市城区烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7ac538a0906
原文
第十四条　未经许可举办焰火晚会以及其他大型焰火燃放活动的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_2c90e5b9688824190168a7ac538a0906 := inBand 1000000 5000000
theorem rule_2c90e5b9688824190168a7ac538a0906 (fen : Nat) :
    fine_2c90e5b9688824190168a7ac538a0906 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5b9688824190168a7ac538a0906 999999, fine_2c90e5b9688824190168a7ac538a0906 1000000, fine_2c90e5b9688824190168a7ac538a0906 5000000, fine_2c90e5b9688824190168a7ac538a0906 5000001) =
    (false, true, true, false) := by decide

/- 《九江市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae
原文
第十条　犬牌损毁或者遗失的，养犬人应当自损毁或者遗失之日起十日内向原登记机关申请补发。
期限余量 · 「自损毁或者遗失之日起十日内」
-/
def left_ff808181927f09310194a06e1af93bae := remaining .day 10
theorem rule_ff808181927f09310194a06e1af93bae (used : Nat) :
    (∃ r : Int, left_ff808181927f09310194a06e1af93bae .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f09310194a06e1af93bae .day 9, left_ff808181927f09310194a06e1af93bae .day 10, left_ff808181927f09310194a06e1af93bae .day 11, left_ff808181927f09310194a06e1af93bae .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文
第二十八条　违反本条例第十八条第二款规定，施工图设计文件未经审查或者审查不合格，建设单位擅自施工的，由市、县（市、区）人民政府住房和城乡建设主管部门或者其他有关部门责令改正，处二十万元以上五十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff8081818d170a71018d207b1ff12118 := inBand 20000000 50000000
theorem rule_ff8081818d170a71018d207b1ff12118 (fen : Nat) :
    fine_ff8081818d170a71018d207b1ff12118 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff8081818d170a71018d207b1ff12118 19999999, fine_ff8081818d170a71018d207b1ff12118 20000000, fine_ff8081818d170a71018d207b1ff12118 50000000, fine_ff8081818d170a71018d207b1ff12118 50000001) =
    (false, true, true, false) := by decide

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文
第四十九条　违反本条例第二十条规定，对出现破损、陈旧、污秽的广告设施未及时处理的，由城市管理执法部门责令限期改正；逾期未改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_2c90e5ba6200715a0162f573eb313bd5 := inBand 20000 100000
theorem rule_2c90e5ba6200715a0162f573eb313bd5 (fen : Nat) :
    fine_2c90e5ba6200715a0162f573eb313bd5 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_2c90e5ba6200715a0162f573eb313bd5 19999, fine_2c90e5ba6200715a0162f573eb313bd5 20000, fine_2c90e5ba6200715a0162f573eb313bd5 100000, fine_2c90e5ba6200715a0162f573eb313bd5 100001) =
    (false, true, true, false) := by decide

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文
第二十七条　违反本条例第二十二条第三款规定的，由环境保护管理部门责令改正或者责令限制生产、停产整治，并处以十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_2c90e5ba688825240168a79f375608b4 := inBand 10000000 100000000
theorem rule_2c90e5ba688825240168a79f375608b4 (fen : Nat) :
    fine_2c90e5ba688825240168a79f375608b4 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_2c90e5ba688825240168a79f375608b4 9999999, fine_2c90e5ba688825240168a79f375608b4 10000000, fine_2c90e5ba688825240168a79f375608b4 100000000, fine_2c90e5ba688825240168a79f375608b4 100000001) =
    (false, true, true, false) := by decide

/- 《九江市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a19f956844bf
原文
第二十六条　违反本条例第二十二条规定，由城市绿化主管部门责令停止侵害或者限期改正，可以并处十元以上一百元以下的罚款。造成损失的，依法承担赔偿责任。
罚款区间 · 「十元以上一百元以下的罚款」
-/
def fine_ff808181927f09310194a19f956844bf := inBand 1000 10000
theorem rule_ff808181927f09310194a19f956844bf (fen : Nat) :
    fine_ff808181927f09310194a19f956844bf fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 9000 :=
  offset_iff 1000 10000 fen (by decide)
example : (fine_ff808181927f09310194a19f956844bf 999, fine_ff808181927f09310194a19f956844bf 1000, fine_ff808181927f09310194a19f956844bf 10000, fine_ff808181927f09310194a19f956844bf 10001) =
    (false, true, true, false) := by decide

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文
第十九条　饲养犬只应当依法履行狂犬病等动物疾病强制免疫义务，城市管理区内养犬实行登记挂牌制度。县(市、区)公安机关应当自收到养犬申请之日起五个工作日内作出是否准予登记的决定。
期限余量 · 「自收到养犬申请之日起五个工作日内」
-/
def left_ff808081736bb19d01740b10591b5694 := remaining .workday 5
theorem rule_ff808081736bb19d01740b10591b5694 (used : Nat) :
    (∃ r : Int, left_ff808081736bb19d01740b10591b5694 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808081736bb19d01740b10591b5694 .workday 4, left_ff808081736bb19d01740b10591b5694 .workday 5, left_ff808081736bb19d01740b10591b5694 .workday 6, left_ff808081736bb19d01740b10591b5694 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文
第二十四条　违反本条例第十六条第一款规定，擅自在水利工程管理范围内新建、改建、扩建其他建设项目的，由县级以上人民政府水行政主管部门责令停止违法行为，限期补办有关手续；逾期不补办手续或者建设项目严重影响水利工程安全的，责令限期拆除，处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff80818190734f1d01909b7113bd3db3 := inBand 1000000 5000000
theorem rule_ff80818190734f1d01909b7113bd3db3 (fen : Nat) :
    fine_ff80818190734f1d01909b7113bd3db3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff80818190734f1d01909b7113bd3db3 999999, fine_ff80818190734f1d01909b7113bd3db3 1000000, fine_ff80818190734f1d01909b7113bd3db3 5000000, fine_ff80818190734f1d01909b7113bd3db3 5000001) =
    (false, true, true, false) := by decide

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文
第二十五条　鼓励业主通过市人民政府住房和城乡建设主管部门建立的招标投标平台选聘物业服务人。业主委员会应当与业主大会决定选聘的物业服务人签订物业服务合同，物业服务的具体项目和服务标准，按照合同约定。
选聘物业服务人前，业主委员会制定的选聘方案中应当包括拟选物业服务人的信用状况、专业管理人员的配备、物业服务内容和收费标准、物业服务合同期限和选聘方式等内容。
物业服务人自物业服务合同签订之日起十日内，向物业所在地住房和城乡建设主管部门备案。
期限余量 · 「自物业服务合同签订之日起十日内」
-/
def left_ff8081819ff541ea01a08a903d265f94 := remaining .day 10
theorem rule_ff8081819ff541ea01a08a903d265f94 (used : Nat) :
    (∃ r : Int, left_ff8081819ff541ea01a08a903d265f94 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819ff541ea01a08a903d265f94 .day 9, left_ff8081819ff541ea01a08a903d265f94 .day 10, left_ff8081819ff541ea01a08a903d265f94 .day 11, left_ff8081819ff541ea01a08a903d265f94 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文
第四十三条　市人民代表大会及其常务委员会审议通过的地方性法规，应当由市人民代表大会常务委员会自通过之日起十日内向省人民代表大会常务委员会提出报请批准的报告和地方性法规文本，并附有关说明及参阅资料。
期限余量 · 「自通过之日起十日内」
-/
def left_2c90e5b96214c50101630b90d1bd28cc := remaining .day 10
theorem rule_2c90e5b96214c50101630b90d1bd28cc (used : Nat) :
    (∃ r : Int, left_2c90e5b96214c50101630b90d1bd28cc .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_2c90e5b96214c50101630b90d1bd28cc .day 9, left_2c90e5b96214c50101630b90d1bd28cc .day 10, left_2c90e5b96214c50101630b90d1bd28cc .day 11, left_2c90e5b96214c50101630b90d1bd28cc .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
