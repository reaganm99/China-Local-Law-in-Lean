import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文
第九条　在传统村落名录公布后一年内，乡、镇人民政府组织编制完成本辖区内的传统村落保护发展规划，县所属乡、镇编制的报县人民政府审批，市区所属乡、镇编制的报市人民政府审批。不隶属于乡、镇的传统村落保护发展规划由市、县人民政府规划部门组织编制，报市、县人民政府审批。
传统村落保护发展规划报送审批前，应当经过村民会议或者村民代表会议讨论同意，并依法征求专家和公众的意见。
传统村落保护发展规划报送审批的，市、县人民政府可以交由相关部门或者专门机构审查，相关部门或者专门机构应当自交办之日起九十日内完成审查工作。对符合要求的传统村落保护发展规划，市、县人民政府应当予以批准。
期限余量 · 「自交办之日起九十日内」
-/
def left_ff8081817e9b236f017ed89d353e7b62 := remaining .day 90
theorem rule_ff8081817e9b236f017ed89d353e7b62 (used : Nat) :
    (∃ r : Int, left_ff8081817e9b236f017ed89d353e7b62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081817e9b236f017ed89d353e7b62 .day 89, left_ff8081817e9b236f017ed89d353e7b62 .day 90, left_ff8081817e9b236f017ed89d353e7b62 .day 91, left_ff8081817e9b236f017ed89d353e7b62 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文
第二十四条　违反本条例第二十二条第二款第二项、第三项规定的，由城市管理主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081818ba41cb4018bb1a4b6d94d2c := inBand 5000 20000
theorem rule_ff8081818ba41cb4018bb1a4b6d94d2c (fen : Nat) :
    fine_ff8081818ba41cb4018bb1a4b6d94d2c fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081818ba41cb4018bb1a4b6d94d2c 4999, fine_ff8081818ba41cb4018bb1a4b6d94d2c 5000, fine_ff8081818ba41cb4018bb1a4b6d94d2c 20000, fine_ff8081818ba41cb4018bb1a4b6d94d2c 20001) =
    (false, true, true, false) := by decide

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文
第二十六条　违反本条例第十六条第一项规定，随意倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾、建筑垃圾的，由环境卫生主管部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。
个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾、建筑垃圾的，由环境卫生主管部门责令改正，处一百元以上一千元以下的罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def fine_ff8081819ff541ea01a06f2309e15444 := inBand 10000 100000
theorem rule_ff8081819ff541ea01a06f2309e15444 (fen : Nat) :
    fine_ff8081819ff541ea01a06f2309e15444 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081819ff541ea01a06f2309e15444 9999, fine_ff8081819ff541ea01a06f2309e15444 10000, fine_ff8081819ff541ea01a06f2309e15444 100000, fine_ff8081819ff541ea01a06f2309e15444 100001) =
    (false, true, true, false) := by decide

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文
第四十二条　违反本条例第三十一条规定，有下列行为之一的，由海河水利委员会及其所属管理机构或者县级以上人民政府水行政主管部门责令停止违法行为，限期拆除违法建筑物、构筑物或者恢复原状；逾期不拆除或者不恢复原状的，强制拆除或者代为恢复原状，所需费用由违法者承担，处一万元以上十万元以下罚款：
（一）在河道管理范围内建设妨碍行洪的建筑物、构筑物或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的；
（二）违法利用、占用卫河流域河道水域和岸线的；
（三）建设跨河、穿河、穿堤、临河的工程设施，降低行洪和调蓄能力或者缩小水域面积，未建设等效替代工程或者未采取其他功能补救措施的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a06f1c95945405 := inBand 1000000 10000000
theorem rule_ff8081819ff541ea01a06f1c95945405 (fen : Nat) :
    fine_ff8081819ff541ea01a06f1c95945405 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a06f1c95945405 999999, fine_ff8081819ff541ea01a06f1c95945405 1000000, fine_ff8081819ff541ea01a06f1c95945405 10000000, fine_ff8081819ff541ea01a06f1c95945405 10000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文
第二十五条　违反本条例第十二条第二款规定，转供水或者未经批准擅自改变取水用途的，由市、县（区）人民政府水行政主管部门责令改正，并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a06f16a4ad225e := inBand 2000000 10000000
theorem rule_ff8081819ff54a6401a06f16a4ad225e (fen : Nat) :
    fine_ff8081819ff54a6401a06f16a4ad225e fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a06f16a4ad225e 1999999, fine_ff8081819ff54a6401a06f16a4ad225e 2000000, fine_ff8081819ff54a6401a06f16a4ad225e 10000000, fine_ff8081819ff54a6401a06f16a4ad225e 10000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文
第四十九条　经省人民代表大会常务委员会批准的本市的地方性法规，其文本以及草案的说明、审议结果报告等，应当在收到批复之日起二十日内由市人民代表大会常务委员会在地方主要媒体上发布公告，并在常务委员会公报上刊登。在常务委员会公报上刊登的地方性法规文本为标准文本。
市人民代表大会常务委员会公告应当载明该地方性法规的制定机关、通过和施行日期。经过修改的地方性法规，应当依次载明修改机关、修改日期。
期限余量 · 「二十日内」
-/
def left_ff8081819f12c6b4019f444e52bc5aa4 := remaining .day 20
theorem rule_ff8081819f12c6b4019f444e52bc5aa4 (used : Nat) :
    (∃ r : Int, left_ff8081819f12c6b4019f444e52bc5aa4 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (left_ff8081819f12c6b4019f444e52bc5aa4 .day 19, left_ff8081819f12c6b4019f444e52bc5aa4 .day 20, left_ff8081819f12c6b4019f444e52bc5aa4 .day 21, left_ff8081819f12c6b4019f444e52bc5aa4 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文
第四十五条　违反本条例第二十五条第二款规定的，责令停止违法行为，并处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8081819ff541ea01a06f1ef9945413 := inBand 20000 50000
theorem rule_ff8081819ff541ea01a06f1ef9945413 (fen : Nat) :
    fine_ff8081819ff541ea01a06f1ef9945413 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081819ff541ea01a06f1ef9945413 19999, fine_ff8081819ff541ea01a06f1ef9945413 20000, fine_ff8081819ff541ea01a06f1ef9945413 50000, fine_ff8081819ff541ea01a06f1ef9945413 50001) =
    (false, true, true, false) := by decide

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文
第二十一条　违反本条例第十四条规定，产生生活垃圾的单位和个人未在指定的地点分类投放生活垃圾的，由市、县、区环境卫生主管部门责令改正；拒不改正的，对单位处五万元以上五十万元以下罚款，对个人处五十元以上二百元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff8081819ff54ab801a06f20ebd14589 := inBand 5000000 50000000
theorem rule_ff8081819ff54ab801a06f20ebd14589 (fen : Nat) :
    fine_ff8081819ff54ab801a06f20ebd14589 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06f20ebd14589 4999999, fine_ff8081819ff54ab801a06f20ebd14589 5000000, fine_ff8081819ff54ab801a06f20ebd14589 50000000, fine_ff8081819ff54ab801a06f20ebd14589 50000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文
第四十三条　违反本条例第九条第二款规定的，由生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a06c725bc83e02 := inBand 2000000 20000000
theorem rule_ff8081819ff54ab801a06c725bc83e02 (fen : Nat) :
    fine_ff8081819ff54ab801a06c725bc83e02 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a06c725bc83e02 1999999, fine_ff8081819ff54ab801a06c725bc83e02 2000000, fine_ff8081819ff54ab801a06c725bc83e02 20000000, fine_ff8081819ff54ab801a06c725bc83e02 20000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文
第四十七条　违反本条例第十五条规定，公共场所的经营、管理单位不按照要求设置生活垃圾收集器具的，由县级以上人民政府城市管理部门责令改正；拒不改正的，处一千元以上五千元以下的罚款。
罚款区间 · 「一千元以上五千元以下的罚款」
-/
def fine_ff8081819ff54ab801a06f2935c545d6 := inBand 100000 500000
theorem rule_ff8081819ff54ab801a06f2935c545d6 (fen : Nat) :
    fine_ff8081819ff54ab801a06f2935c545d6 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff54ab801a06f2935c545d6 99999, fine_ff8081819ff54ab801a06f2935c545d6 100000, fine_ff8081819ff54ab801a06f2935c545d6 500000, fine_ff8081819ff54ab801a06f2935c545d6 500001) =
    (false, true, true, false) := by decide

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文
第三十七条　违反本条例第九条第四项规定，在禁止吸烟的场所吸烟的，由卫生健康主管部门责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff541ea01a06f273f63546c := inBand 5000 20000
theorem rule_ff8081819ff541ea01a06f273f63546c (fen : Nat) :
    fine_ff8081819ff541ea01a06f273f63546c fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff541ea01a06f273f63546c 4999, fine_ff8081819ff541ea01a06f273f63546c 5000, fine_ff8081819ff541ea01a06f273f63546c 20000, fine_ff8081819ff541ea01a06f273f63546c 20001) =
    (false, true, true, false) := by decide

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文
第三十八条　违反本条例第二十一条第二款规定，砍伐、擅自迁移古树名木的，由绿化主管部门责令停止侵害，可以并处每株五万元以上五十万元以下罚款；造成古树名木损害的，依法承担赔偿责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def fine_ff808081752b7d43017670d4c2b60463 := inBand 5000000 50000000
theorem rule_ff808081752b7d43017670d4c2b60463 (fen : Nat) :
    fine_ff808081752b7d43017670d4c2b60463 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff808081752b7d43017670d4c2b60463 4999999, fine_ff808081752b7d43017670d4c2b60463 5000000, fine_ff808081752b7d43017670d4c2b60463 50000000, fine_ff808081752b7d43017670d4c2b60463 50000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文
第二十八条　违反本条例第十九条第二项规定，在淇河河道内进行网箱养殖、拦网养殖的，由市、县（区）人民政府渔业主管部门责令限期拆除养殖设施，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8081819ff54a6401a06f1a0b212281 := inBand 100000 1000000
theorem rule_ff8081819ff54a6401a06f1a0b212281 (fen : Nat) :
    fine_ff8081819ff54a6401a06f1a0b212281 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff54a6401a06f1a0b212281 99999, fine_ff8081819ff54a6401a06f1a0b212281 100000, fine_ff8081819ff54a6401a06f1a0b212281 1000000, fine_ff8081819ff54a6401a06f1a0b212281 1000001) =
    (false, true, true, false) := by decide

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文
第九条　电动自行车所有权人应当自购买或者以其他方式合法取得之日起三十日内完成注册登记、安装号牌。
本条例施行前购买或者以其他方式合法取得的电动自行车，应当在规定期限内完成注册登记、安装号牌。
期限余量 · 「自行车所有权人应当自购买或者以其他方式合法取得之日起三十日内」
-/
def left_ff8081818364da140183830e3ee9024a := remaining .day 30
theorem rule_ff8081818364da140183830e3ee9024a (used : Nat) :
    (∃ r : Int, left_ff8081818364da140183830e3ee9024a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff8081818364da140183830e3ee9024a .day 29, left_ff8081818364da140183830e3ee9024a .day 30, left_ff8081818364da140183830e3ee9024a .day 31, left_ff8081818364da140183830e3ee9024a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文
第十九条　违反本条例第十二条规定，尚不构成犯罪的，按照下列规定处罚：
（一）擅自移动、拆除保护标志和界桩的，依法赔偿，由公安机关或者文物主管部门给予警告，可以并处二百元罚款；
（二）损坏文物保护设施的，依法赔偿，文物主管部门可以并处二百元以上二千元以下罚款；
（三）打井、采砂,擅自取土以及开挖基坑、基槽、沟渠等，或者种植危害遗址安全的深根系植物的，由文物主管部门责令改正，拒不改正的，处一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_ff808181857bbb760185816823860b19 := inBand 100000 1000000
theorem rule_ff808181857bbb760185816823860b19 (fen : Nat) :
    fine_ff808181857bbb760185816823860b19 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff808181857bbb760185816823860b19 99999, fine_ff808181857bbb760185816823860b19 100000, fine_ff808181857bbb760185816823860b19 1000000, fine_ff808181857bbb760185816823860b19 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
