import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第二十一条　业主可以按照规定选举产生业主委员会，业主委员会委员候选人应通过社区党组织推荐,业主自荐或者联名推荐产生。
业主委员会是业主大会的执行机构，对全体业主负责，接受业主监督，业主委员会应当自成立之日起七日内召开首次会议，在业主委员会委员中推选产生业主委员会主任和副主任。
业主委员会应当自选举产生之日起三十日内，向镇人民政府、街道办事处备案，备案完成后镇人民政府、街道办事处应当向业主委员会出具备案回执。
任何组织或者个人不得阻挠业主依法召开业主大会会议或者成立业主委员会。
期限余量 · 「自成立之日起七日内」
-/
def left_ff80818181668bed01816bb0b2ea26aa := remaining .day 7
theorem rule_ff80818181668bed01816bb0b2ea26aa (used : Nat) :
    (∃ r : Int, left_ff80818181668bed01816bb0b2ea26aa .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_ff80818181668bed01816bb0b2ea26aa .day 6, left_ff80818181668bed01816bb0b2ea26aa .day 7, left_ff80818181668bed01816bb0b2ea26aa .day 8, left_ff80818181668bed01816bb0b2ea26aa .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第十九条　养犬人及其住所、联系方式等信息发生变化的，养犬人应当自发生变化之日起十日内向区城市管理综合执法部门办理信息变更手续。
期限余量 · 「自发生变化之日起十日内」
-/
def left_ff808181927f0e7b0194009852c503a8 := remaining .day 10
theorem rule_ff808181927f0e7b0194009852c503a8 (used : Nat) :
    (∃ r : Int, left_ff808181927f0e7b0194009852c503a8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808181927f0e7b0194009852c503a8 .day 9, left_ff808181927f0e7b0194009852c503a8 .day 10, left_ff808181927f0e7b0194009852c503a8 .day 11, left_ff808181927f0e7b0194009852c503a8 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文
第二十八条　违反本条例第二十一条第一款第二项规定，排放、倾倒粪便的，由生态环境主管部门会同有关部门责令改正，处500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_ff8081819ff54a6401a0573abf017fb8 := inBand 50000 500000
theorem rule_ff8081819ff54a6401a0573abf017fb8 (fen : Nat) :
    fine_ff8081819ff54a6401a0573abf017fb8 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff8081819ff54a6401a0573abf017fb8 49999, fine_ff8081819ff54a6401a0573abf017fb8 50000, fine_ff8081819ff54a6401a0573abf017fb8 500000, fine_ff8081819ff54a6401a0573abf017fb8 500001) =
    (false, true, true, false) := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文
第四十三条　违反本条例第二十五条规定，未经同意擅自设置大型户外广告、门头牌匾、LED屏、亮化设施的，由城市管理综合执法部门责令改正，可以并处500元以上2000元以下罚款。
罚款区间 · 「500元以上2000元以下罚款」
-/
def fine_ff808181927f12760194009c94800eb5 := inBand 50000 200000
theorem rule_ff808181927f12760194009c94800eb5 (fen : Nat) :
    fine_ff808181927f12760194009c94800eb5 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181927f12760194009c94800eb5 49999, fine_ff808181927f12760194009c94800eb5 50000, fine_ff808181927f12760194009c94800eb5 200000, fine_ff808181927f12760194009c94800eb5 200001) =
    (false, true, true, false) := by decide

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文
第二十九条　违反本条例第十二条第一款规定，土壤和地下水存在污染迹象或者污染物含量呈现上升趋势，土壤污染重点监管单位未采取下列行为之一的，由市人民政府生态环境主管部门责令改正，处2万元以上20万元以下罚款；拒不改正的，责令停产整治。
（一）未采取移除污染源、防止污染扩散等措施；
（二）相关处置情况未及时报市人民政府生态环境主管部门。
罚款区间 · 「2万元以上20万元以下罚款」
-/
def fine_ff8081819ff541ea01a0573b27d14ae2 := inBand 2000000 20000000
theorem rule_ff8081819ff541ea01a0573b27d14ae2 (fen : Nat) :
    fine_ff8081819ff541ea01a0573b27d14ae2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0573b27d14ae2 1999999, fine_ff8081819ff541ea01a0573b27d14ae2 2000000, fine_ff8081819ff541ea01a0573b27d14ae2 20000000, fine_ff8081819ff541ea01a0573b27d14ae2 20000001) =
    (false, true, true, false) := by decide

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文
第三十九条　违反本条例第三十二条、第三十三条规定，矿山企业及其他工矿企业有下列情形之一的，由生态环境主管部门责令改正，处每台非道路移动机械3000元以上5000元以下的罚款。
（一）使用未经信息编码登记非道路移动机械；
（二）未如实登记非道路移动机械信息。
罚款区间 · 「3000元以上5000元以下的罚款」
-/
def fine_ff8081819ff541ea01a0573b84ae4ae7 := inBand 300000 500000
theorem rule_ff8081819ff541ea01a0573b84ae4ae7 (fen : Nat) :
    fine_ff8081819ff541ea01a0573b84ae4ae7 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000 :=
  offset_iff 300000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a0573b84ae4ae7 299999, fine_ff8081819ff541ea01a0573b84ae4ae7 300000, fine_ff8081819ff541ea01a0573b84ae4ae7 500000, fine_ff8081819ff541ea01a0573b84ae4ae7 500001) =
    (false, true, true, false) := by decide

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文
第三十七条　违反本条例第三十一条第三款的规定，非居民用水户拒不缴纳超计划、超定额用水累进加价费用的，由市、区人民政府水行政主管部门责令限期改正；逾期未改正的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff80818187aa33300187c065728c629a := inBand 500000 5000000
theorem rule_ff80818187aa33300187c065728c629a (fen : Nat) :
    fine_ff80818187aa33300187c065728c629a fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80818187aa33300187c065728c629a 499999, fine_ff80818187aa33300187c065728c629a 500000, fine_ff80818187aa33300187c065728c629a 5000000, fine_ff80818187aa33300187c065728c629a 5000001) =
    (false, true, true, false) := by decide

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文
第二十九条　违反本条例规定，在黄河河道管理范围内筑坝拦汊的，由市、区人民政府水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，处1万元以上5万元以下的罚款。
罚款区间 · 「1万元以上5万元以下的罚款」
-/
def fine_ff808181971b83ab0197beda16321e78 := inBand 1000000 5000000
theorem rule_ff808181971b83ab0197beda16321e78 (fen : Nat) :
    fine_ff808181971b83ab0197beda16321e78 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181971b83ab0197beda16321e78 999999, fine_ff808181971b83ab0197beda16321e78 1000000, fine_ff808181971b83ab0197beda16321e78 5000000, fine_ff808181971b83ab0197beda16321e78 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
