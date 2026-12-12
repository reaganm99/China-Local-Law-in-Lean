import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文
第三十二条　违反本条例第二十五条规定，建设单位未在施工现场公示配建中小学校、幼儿园的产权归属、办学性质、建设规模和标准、计划开工和计划竣工日期以及法律、法规规定的其他信息的，由自然资源和规划主管部门责令限期改正，并处五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_ff808181927f0e7b019676a837052851 := inBand 500000 1000000
theorem rule_ff808181927f0e7b019676a837052851 (fen : Nat) :
    fine_ff808181927f0e7b019676a837052851 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff808181927f0e7b019676a837052851 499999, fine_ff808181927f0e7b019676a837052851 500000, fine_ff808181927f0e7b019676a837052851 1000000, fine_ff808181927f0e7b019676a837052851 1000001) =
    (false, true, true, false) := by decide

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文
第三十九条　本条例施行前已经经营但未按照有关规定办理开办手续的乡村民宿，应当自本条例施行之日起九十日内按照有关规定办理开办手续；逾期未办理的，依照有关法律、法规的规定进行处理。
期限余量 · 「自本条例施行之日起九十日内」
-/
def left_ff8081817b149d62017b2f36df20344f := remaining .day 90
theorem rule_ff8081817b149d62017b2f36df20344f (used : Nat) :
    (∃ r : Int, left_ff8081817b149d62017b2f36df20344f .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (left_ff8081817b149d62017b2f36df20344f .day 89, left_ff8081817b149d62017b2f36df20344f .day 90, left_ff8081817b149d62017b2f36df20344f .day 91, left_ff8081817b149d62017b2f36df20344f .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文
第三十五条　违反本条例第二十六条规定，车辆未经允许进入公园非停车场区域的，由公园管理服务机构（单位）劝其驶离；拒不驶离的，由园林绿化主管部门处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff80808171e9e18101722fe57b4652dd := inBand 5000 20000
theorem rule_ff80808171e9e18101722fe57b4652dd (fen : Nat) :
    fine_ff80808171e9e18101722fe57b4652dd fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80808171e9e18101722fe57b4652dd 4999, fine_ff80808171e9e18101722fe57b4652dd 5000, fine_ff80808171e9e18101722fe57b4652dd 20000, fine_ff80808171e9e18101722fe57b4652dd 20001) =
    (false, true, true, false) := by decide

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文
第三十八条　违反本条例规定，损坏或者擅自迁移、拆除历史建筑的，由综合行政执法部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，综合行政执法部门可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下罚款，对个人并处十万元以上二十万元以下罚款。
罚款区间 · 「二十万元以上五十万元以下罚款」
-/
def fine_ff808181799df4000179b256fbbe23a4 := inBand 20000000 50000000
theorem rule_ff808181799df4000179b256fbbe23a4 (fen : Nat) :
    fine_ff808181799df4000179b256fbbe23a4 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (fine_ff808181799df4000179b256fbbe23a4 19999999, fine_ff808181799df4000179b256fbbe23a4 20000000, fine_ff808181799df4000179b256fbbe23a4 50000000, fine_ff808181799df4000179b256fbbe23a4 50000001) =
    (false, true, true, false) := by decide

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文
第三十一条　违反本办法第十七条第一款规定的，由住房和城乡建设主管部门责令改正，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def fine_ff8080816f21a161016f30774dfc1255 := inBand 1000000 10000000
theorem rule_ff8080816f21a161016f30774dfc1255 (fen : Nat) :
    fine_ff8080816f21a161016f30774dfc1255 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816f21a161016f30774dfc1255 999999, fine_ff8080816f21a161016f30774dfc1255 1000000, fine_ff8080816f21a161016f30774dfc1255 10000000, fine_ff8080816f21a161016f30774dfc1255 10000001) =
    (false, true, true, false) := by decide

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文
第四十五条　单位或者个人违反本条例第三十六条第一项至第四项规定的，由综合行政执法部门责令限期改正，恢复原状；逾期未改正的，处每个停车泊位每日一百元的罚款，直至改正为止。
单位或者个人违反本条例第三十六条第五项、第九项规定的，由综合行政执法部门依照《海南省城乡容貌和环境卫生管理条例》的规定进行处罚。
单位或者个人违反本条例第三十六条第六项至第八项规定的，由综合行政执法部门、公安机关交通管理部门按照职责责令改正；情节严重或者造成危害后果的，处二百元以上二千元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def fine_ff8081817e8f9846017e965f2a304ac3 := inBand 20000 200000
theorem rule_ff8081817e8f9846017e965f2a304ac3 (fen : Nat) :
    fine_ff8081817e8f9846017e965f2a304ac3 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081817e8f9846017e965f2a304ac3 19999, fine_ff8081817e8f9846017e965f2a304ac3 20000, fine_ff8081817e8f9846017e965f2a304ac3 200000, fine_ff8081817e8f9846017e965f2a304ac3 200001) =
    (false, true, true, false) := by decide

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文
第二十七条　违反本条例第十一条第三款规定的，由水务主管部门责令改正，处二百元以上一千元以下罚款；情节严重的，处一千元以上二千元以下罚款。
违反本条例第二十四条第一款第一项至第四项规定的，由有关主管部门责令改正，处五十元以上五百元以下罚款。
前两款违法行为发生在饮用水水源保护区、自然保护区、风景名胜区、公园、湿地、野生动物重要栖息地等区域，法律、法规已有处罚规定的，从其规定。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_ff80818198a7eafa0198cf8f80c55187 := inBand 100000 200000
theorem rule_ff80818198a7eafa0198cf8f80c55187 (fen : Nat) :
    fine_ff80818198a7eafa0198cf8f80c55187 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff80818198a7eafa0198cf8f80c55187 99999, fine_ff80818198a7eafa0198cf8f80c55187 100000, fine_ff80818198a7eafa0198cf8f80c55187 200000, fine_ff80818198a7eafa0198cf8f80c55187 200001) =
    (false, true, true, false) := by decide

/- 《三亚市烟花爆竹燃放安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af6317b108ae
原文
第十二条　违反本规定第六条规定，未经许可举办焰火晚会以及其他大型焰火燃放活动的，由公安机关责令停止燃放，对责任单位处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_2c90e5bb65c68cfd0166af6317b108ae := inBand 1000000 5000000
theorem rule_2c90e5bb65c68cfd0166af6317b108ae (fen : Nat) :
    fine_2c90e5bb65c68cfd0166af6317b108ae fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_2c90e5bb65c68cfd0166af6317b108ae 999999, fine_2c90e5bb65c68cfd0166af6317b108ae 1000000, fine_2c90e5bb65c68cfd0166af6317b108ae 5000000, fine_2c90e5bb65c68cfd0166af6317b108ae 5000001) =
    (false, true, true, false) := by decide

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文
第四十条　违反本办法第二十四条第二款规定，二次供水设施的运行、维护和管理单位未按照规定对供水设施进行清洗、消毒，或者未按照规定管理导致二次供水水质不符合国家标准的，由综合行政执法部门责令改正，处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def fine_ff8081818b1e77eb018b239ef64d0e10 := inBand 2000000 20000000
theorem rule_ff8081818b1e77eb018b239ef64d0e10 (fen : Nat) :
    fine_ff8081818b1e77eb018b239ef64d0e10 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081818b1e77eb018b239ef64d0e10 1999999, fine_ff8081818b1e77eb018b239ef64d0e10 2000000, fine_ff8081818b1e77eb018b239ef64d0e10 20000000, fine_ff8081818b1e77eb018b239ef64d0e10 20000001) =
    (false, true, true, false) := by decide

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文
第二十一条　电梯的维护保养应当由电梯制造单位或者依法取得许可的电梯安装、改造、修理单位实施。
电梯维护保养单位应当在本市首次开展业务前，将应急救援基础信息书面告知市场监督管理部门。相关信息发生变更的，应当自变更之日起十日内书面告知市场监督管理部门。
期限余量 · 「自变更之日起十日内」
-/
def left_ff8081818e750883018eeed0c8aa43e2 := remaining .day 10
theorem rule_ff8081818e750883018eeed0c8aa43e2 (used : Nat) :
    (∃ r : Int, left_ff8081818e750883018eeed0c8aa43e2 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081818e750883018eeed0c8aa43e2 .day 9, left_ff8081818e750883018eeed0c8aa43e2 .day 10, left_ff8081818e750883018eeed0c8aa43e2 .day 11, left_ff8081818e750883018eeed0c8aa43e2 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文
第二十二条　违反本规定第十二条规定，噪声超过标准的，由公安机关予以警告；拒不改正的，处200元以上500元以下的罚款。
罚款区间 · 「200元以上500元以下的罚款」
-/
def fine_4028abcc612777930161280c97b34d11 := inBand 20000 50000
theorem rule_4028abcc612777930161280c97b34d11 (fen : Nat) :
    fine_4028abcc612777930161280c97b34d11 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_4028abcc612777930161280c97b34d11 19999, fine_4028abcc612777930161280c97b34d11 20000, fine_4028abcc612777930161280c97b34d11 50000, fine_4028abcc612777930161280c97b34d11 50001) =
    (false, true, true, false) := by decide

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文
第二十九条　违反本规定第十七条，擅自关闭、闲置或者拆除餐厨垃圾处置设施、场所的，由综合行政执法部门责令改正，处以十万元以上一百万元以下的罚款，有违法所得的，没收违法所得。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081818b1e7932018b2373d36f141c := inBand 10000000 100000000
theorem rule_ff8081818b1e7932018b2373d36f141c (fen : Nat) :
    fine_ff8081818b1e7932018b2373d36f141c fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081818b1e7932018b2373d36f141c 9999999, fine_ff8081818b1e7932018b2373d36f141c 10000000, fine_ff8081818b1e7932018b2373d36f141c 100000000, fine_ff8081818b1e7932018b2373d36f141c 100000001) =
    (false, true, true, false) := by decide

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文
第二十二条　违反本办法第十条第一款规定，在禁止区域或者场所新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由综合行政执法、市场监督管理部门按照职责责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8080816f21a161016f31c794e116be := inBand 1000000 10000000
theorem rule_ff8080816f21a161016f31c794e116be (fen : Nat) :
    fine_ff8080816f21a161016f31c794e116be fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8080816f21a161016f31c794e116be 999999, fine_ff8080816f21a161016f31c794e116be 1000000, fine_ff8080816f21a161016f31c794e116be 10000000, fine_ff8080816f21a161016f31c794e116be 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
