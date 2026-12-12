import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文
第三十六条　停车场经营者违反本条例第二十二条的规定，未对停车场进行备案的，由公安机关责令限期改正；逾期未改正的，处以二千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def fine_ff8081819150415e0191695cebe23a08 := inBand 200000 500000
theorem rule_ff8081819150415e0191695cebe23a08 (fen : Nat) :
    fine_ff8081819150415e0191695cebe23a08 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (fine_ff8081819150415e0191695cebe23a08 199999, fine_ff8081819150415e0191695cebe23a08 200000, fine_ff8081819150415e0191695cebe23a08 500000, fine_ff8081819150415e0191695cebe23a08 500001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
原文
第三十六条　违反本条例规定，随意丢弃农药及其包装物、化肥包装物、农用薄膜等生产废弃物的，由农业农村主管部门依照农药管理和土壤污染防治相关法律法规规定处罚。
违反本条例规定，向污水管网、处理设施倾倒垃圾、渣土、施工泥浆等废弃物的，由城管执法主管部门责令改正，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081819cf9f6cf019d9074a5584b40 := inBand 2000000 10000000
theorem rule_ff8081819cf9f6cf019d9074a5584b40 (fen : Nat) :
    fine_ff8081819cf9f6cf019d9074a5584b40 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819cf9f6cf019d9074a5584b40 1999999, fine_ff8081819cf9f6cf019d9074a5584b40 2000000, fine_ff8081819cf9f6cf019d9074a5584b40 10000000, fine_ff8081819cf9f6cf019d9074a5584b40 10000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文
第十七条　养犬人姓名（单位名称）以及犬只饲养地等信息变更的，应当自变更之日起十日内，持养犬登记证到原发证机关办理变更登记手续。
放弃饲养犬只或者犬只失踪、死亡的，养犬人应当自上述情形发生之日起十日内，持养犬登记证到原发证机关办理注销登记手续。
养犬登记证、犬牌、电子标识损毁或者遗失的，养犬人应当自上述情形发生之日起十日内，到原办理机关申请补发或者重新植入。
期限余量 · 「自变更之日起十日内」
-/
def left_ff8081819150458d019169ad96d13902 := remaining .day 10
theorem rule_ff8081819150458d019169ad96d13902 (used : Nat) :
    (∃ r : Int, left_ff8081819150458d019169ad96d13902 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819150458d019169ad96d13902 .day 9, left_ff8081819150458d019169ad96d13902 .day 10, left_ff8081819150458d019169ad96d13902 .day 11, left_ff8081819150458d019169ad96d13902 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文
第三十二条　违反本条例第二十二条规定，设置店牌店招、户外广告影响山海关古城风貌的，由区城管执法主管部门责令停止违法行为、限期改正；逾期不改正的，处五千元以上一万元以下的罚款；有违法所得的，处违法所得一倍以上三倍以下但最高不超过三万元的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def fine_ff80818182fdda2a01831601f0002b59 := inBand 500000 1000000
theorem rule_ff80818182fdda2a01831601f0002b59 (fen : Nat) :
    fine_ff80818182fdda2a01831601f0002b59 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff80818182fdda2a01831601f0002b59 499999, fine_ff80818182fdda2a01831601f0002b59 500000, fine_ff80818182fdda2a01831601f0002b59 1000000, fine_ff80818182fdda2a01831601f0002b59 1000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文
第四十一条　违反本条例第十六条规定的，由城市管理综合执法部门责令改正；拒不改正的，处一千元以上二千元以下罚款。
罚款区间 · 「一千元以上二千元以下罚款」
-/
def fine_ff8081819150458d019169ad55553900 := inBand 100000 200000
theorem rule_ff8081819150458d019169ad55553900 (fen : Nat) :
    fine_ff8081819150458d019169ad55553900 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000 :=
  offset_iff 100000 200000 fen (by decide)
example : (fine_ff8081819150458d019169ad55553900 99999, fine_ff8081819150458d019169ad55553900 100000, fine_ff8081819150458d019169ad55553900 200000, fine_ff8081819150458d019169ad55553900 200001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
原文
第三十一条　违反本条例规定，从建（构）筑物内向城市公共管理空间抛掷物品的，由城管执法行政主管部门或者市、县（区）人民政府确定的其他行政主管部门责令改正，并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819150458d019169af3ade391d := inBand 5000 20000
theorem rule_ff8081819150458d019169af3ade391d (fen : Nat) :
    fine_ff8081819150458d019169af3ade391d fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819150458d019169af3ade391d 4999, fine_ff8081819150458d019169af3ade391d 5000, fine_ff8081819150458d019169af3ade391d 20000, fine_ff8081819150458d019169af3ade391d 20001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文
第五十六条　违反本条例第二十四条规定，景区向未提供旅游行程单的旅游团队出售团队门票的，由旅游主管部门处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819150415e019169adfeaf4051 := inBand 1000000 5000000
theorem rule_ff8081819150415e019169adfeaf4051 (fen : Nat) :
    fine_ff8081819150415e019169adfeaf4051 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819150415e019169adfeaf4051 999999, fine_ff8081819150415e019169adfeaf4051 1000000, fine_ff8081819150415e019169adfeaf4051 5000000, fine_ff8081819150415e019169adfeaf4051 5000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文
第三十二条　违反本条例第十七条规定，经营管理单位未按规定履行备案手续的，由县、区人民政府海水浴场主管部门责令限期改正；逾期不改正的，处五百元以上一千元以下的罚款。
罚款区间 · 「五百元以上一千元以下的罚款」
-/
def fine_2c90e5b96a292396016bc1335d7b2dd6 := inBand 50000 100000
theorem rule_2c90e5b96a292396016bc1335d7b2dd6 (fen : Nat) :
    fine_2c90e5b96a292396016bc1335d7b2dd6 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_2c90e5b96a292396016bc1335d7b2dd6 49999, fine_2c90e5b96a292396016bc1335d7b2dd6 50000, fine_2c90e5b96a292396016bc1335d7b2dd6 100000, fine_2c90e5b96a292396016bc1335d7b2dd6 100001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文
第三十五条　违反本条例规定，单位室内外卫生达不到标准的，由卫生健康行政主管部门责令限期改正；逾期不改正的，给予警告，并可处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def fine_ff8081819150415e019169911c1f3e09 := inBand 20000 100000
theorem rule_ff8081819150415e019169911c1f3e09 (fen : Nat) :
    fine_ff8081819150415e019169911c1f3e09 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (fine_ff8081819150415e019169911c1f3e09 19999, fine_ff8081819150415e019169911c1f3e09 20000, fine_ff8081819150415e019169911c1f3e09 100000, fine_ff8081819150415e019169911c1f3e09 100001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文
第四十六条　业主委员会与业主大会选聘的物业服务企业订立的书面物业服务合同，应当符合法律法规有关规定，并参照省、市政府主管部门制定的《物业服务合同示范文本》。
物业服务企业应当自物业服务合同签订之日起十五日内，将物业服务合同报县（区）住建主管部门备案。
期限余量 · 「自物业服务合同签订之日起十五日内」
-/
def left_ff80818191504445019169ae8b61372e := remaining .day 15
theorem rule_ff80818191504445019169ae8b61372e (used : Nat) :
    (∃ r : Int, left_ff80818191504445019169ae8b61372e .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_ff80818191504445019169ae8b61372e .day 14, left_ff80818191504445019169ae8b61372e .day 15, left_ff80818191504445019169ae8b61372e .day 16, left_ff80818191504445019169ae8b61372e .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文
第二十四条　依法划定的电力设施保护区公告后，在保护区内自然生长的或者擅自种植的植物，可能危及电力设施安全的，电力企业应当及时通知植物所有权人或者管理人；植物所有权人或者管理人应当在接到通知后十日内予以修剪或者砍伐，逾期未修剪或者未及时处理的，电力企业可以依法予以修剪或者砍伐，并不予补偿。
树木、农作物等植物倾斜、倒伏，或者自然生长的植物导致放电、碰线、电力供应中断、火灾等严重危及电力设施安全的，电力企业可以先行采取修剪、砍伐等应急处理措施，事后应当及时通知植物所有权人或者管理人，并依照规定补办相关手续。
期限余量 · 「十日内」
-/
def left_ff8081819150415e019169ae26dc405a := remaining .day 10
theorem rule_ff8081819150415e019169ae26dc405a (used : Nat) :
    (∃ r : Int, left_ff8081819150415e019169ae26dc405a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff8081819150415e019169ae26dc405a .day 9, left_ff8081819150415e019169ae26dc405a .day 10, left_ff8081819150415e019169ae26dc405a .day 11, left_ff8081819150415e019169ae26dc405a .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
原文
第二十七条　违反本条例第十五条第（一）（二）（三）项规定的，依照《中华人民共和国食品安全法》《中华人民共和国产品质量法》的规定处罚；
违反本条例第十五条第（四）项规定，未按照法律法规规定制定并实施葡萄酒生产控制要求的，由市、县（区）市场监督管理行政主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下罚款；情节严重的，责令停产停业，直至吊销许可证；
违反本条例第十五条第（五）项和第十八条规定，伪造葡萄酒产地、伪造或者冒用他人厂名厂址、伪造或者冒用昌黎葡萄酒国家地理标志专用标志的，由市、县（区）市场监督管理行政主管部门责令改正，没收违法生产、销售的葡萄酒，并处违法生产、销售葡萄酒货值金额等值以下的罚款；有违法所得的，并处没收违法所得；情节严重的，依法吊销营业执照。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff80818189e35e49018a02c8a082439c := inBand 500000 5000000
theorem rule_ff80818189e35e49018a02c8a082439c (fen : Nat) :
    fine_ff80818189e35e49018a02c8a082439c fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80818189e35e49018a02c8a082439c 499999, fine_ff80818189e35e49018a02c8a082439c 500000, fine_ff80818189e35e49018a02c8a082439c 5000000, fine_ff80818189e35e49018a02c8a082439c 5000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文
第二十四条　擅自拓印长城石刻、城砖铭文的，由市、县（区）人民政府文物主管部门责令停止违法行为，没收从事违法活动的工具和制品，并处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff8081819150458d019169911ba236a6 := inBand 100000 300000
theorem rule_ff8081819150458d019169911ba236a6 (fen : Nat) :
    fine_ff8081819150458d019169911ba236a6 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff8081819150458d019169911ba236a6 99999, fine_ff8081819150458d019169911ba236a6 100000, fine_ff8081819150458d019169911ba236a6 300000, fine_ff8081819150458d019169911ba236a6 300001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文
第二十九条　违反本条例规定，收集、运输企业在运输过程中丢弃、遗撒餐厨废弃物的，由市、县级人民政府市容和环境卫生主管部门责令改正，没收违法所得，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081819aedd759019b023cd8711614 := inBand 5000000 50000000
theorem rule_ff8081819aedd759019b023cd8711614 (fen : Nat) :
    fine_ff8081819aedd759019b023cd8711614 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819aedd759019b023cd8711614 4999999, fine_ff8081819aedd759019b023cd8711614 5000000, fine_ff8081819aedd759019b023cd8711614 50000000, fine_ff8081819aedd759019b023cd8711614 50000001) =
    (false, true, true, false) := by decide

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文
第三十二条　违反本条例第二十条规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目；
（三）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff808181927f09310193afcc50ab2a7e := inBand 10000000 50000000
theorem rule_ff808181927f09310193afcc50ab2a7e (fen : Nat) :
    fine_ff808181927f09310193afcc50ab2a7e fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff808181927f09310193afcc50ab2a7e 9999999, fine_ff808181927f09310193afcc50ab2a7e 10000000, fine_ff808181927f09310193afcc50ab2a7e 50000000, fine_ff808181927f09310193afcc50ab2a7e 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
