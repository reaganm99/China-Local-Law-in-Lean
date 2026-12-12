import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文
第二十三条　违反本条例第八条规定，擅自设置、移动、涂改或者损毁传统村落保护标志牌的，由县（市、区）人民政府住房城乡建设主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff808181971b86bf0197ab5f60c73570 := inBand 1000000 5000000
theorem rule_ff808181971b86bf0197ab5f60c73570 (fen : Nat) :
    fine_ff808181971b86bf0197ab5f60c73570 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff808181971b86bf0197ab5f60c73570 999999, fine_ff808181971b86bf0197ab5f60c73570 1000000, fine_ff808181971b86bf0197ab5f60c73570 5000000, fine_ff808181971b86bf0197ab5f60c73570 5000001) =
    (false, true, true, false) := by decide

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文
第二十一条　业主委员会应当自选举产生之日起三十日内，向物业所在地县级人民政府房地产行政主管部门和街道办事处、乡镇人民政府备案。
街道办事处或者乡镇人民政府对备案材料的真实性、合法性进行核实。符合要求的，应当五日内予以备案，并出具业主大会、业主委员会备案回执和印章刻制证明；不符合要求的，应当告知存在的问题。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_ff808181842c261c01855662370c6b86 := remaining .day 30
theorem rule_ff808181842c261c01855662370c6b86 (used : Nat) :
    (∃ r : Int, left_ff808181842c261c01855662370c6b86 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff808181842c261c01855662370c6b86 .day 29, left_ff808181842c261c01855662370c6b86 .day 30, left_ff808181842c261c01855662370c6b86 .day 31, left_ff808181842c261c01855662370c6b86 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文
第三十七条　违反本条例第十三条第二款、第三款规定，有下列情形之一的，由市场监督管理、农业农村部门责令限期改正；逾期不改正的，可以对个人处二千元以上一万元以下的罚款，对单位处一万元以上五万元以下的罚款：
（一）包装销售英德红茶未在包装显著位置加贴英德红茶防伪溯源专用标识的；
（二）通过互联网等信息网络销售英德红茶未在产品介绍页面显著位置明示英德红茶防伪溯源专用标识的；
（三）英德红茶防伪溯源专用标识使用人转让、赠与、出借或者借用英德红茶防伪溯源专用标识的。
违反本条例第十三条第四款规定，伪造、擅自制造或者销售伪造、擅自制造的英德红茶防伪溯源专用标识，或者为伪造、擅自制造英德红茶防伪溯源专用标识提供帮助的，由农业农村、市场监督管理主管部门责令停止违法行为，没收违法所得和伪造、擅自制造的英德红茶防伪溯源专用标识以及所使用的工具，没有违法所得或者违法所得不足五万元的，可以处二万元以上十万元以下罚款；违法所得五万元以上的，可以处违法所得一倍以上五倍以下罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def fine_ff8081819b697220019bda680f6945ce := inBand 1000000 5000000
theorem rule_ff8081819b697220019bda680f6945ce (fen : Nat) :
    fine_ff8081819b697220019bda680f6945ce fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819b697220019bda680f6945ce 999999, fine_ff8081819b697220019bda680f6945ce 1000000, fine_ff8081819b697220019bda680f6945ce 5000000, fine_ff8081819b697220019bda680f6945ce 5000001) =
    (false, true, true, false) := by decide

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文
第二十二条　违反本条例第八条第一款规定，工程施工单位未在施工现场显著位置公示经备案的建筑垃圾处理方案主要内容的，由县（市、区）人民政府建筑垃圾主管部门责令改正；拒不改正的，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff808181927f1276019444e259f87668 := inBand 200000 2000000
theorem rule_ff808181927f1276019444e259f87668 (fen : Nat) :
    fine_ff808181927f1276019444e259f87668 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808181927f1276019444e259f87668 199999, fine_ff808181927f1276019444e259f87668 200000, fine_ff808181927f1276019444e259f87668 2000000, fine_ff808181927f1276019444e259f87668 2000001) =
    (false, true, true, false) := by decide

/- 《清远市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222
原文
第三十五条　临时从事小商品经营和食品摊贩的，应当在各级人民政府划定的位置和规定的时段内摆摊经营，并保持场地整洁，不得遗留垃圾、杂物。
违反规定的，责令改正；拒不改正的，可以处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_2c90e5bb6a291f86016be020481b3222 := inBand 5000 20000
theorem rule_2c90e5bb6a291f86016be020481b3222 (fen : Nat) :
    fine_2c90e5bb6a291f86016be020481b3222 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5bb6a291f86016be020481b3222 4999, fine_2c90e5bb6a291f86016be020481b3222 5000, fine_2c90e5bb6a291f86016be020481b3222 20000, fine_2c90e5bb6a291f86016be020481b3222 20001) =
    (false, true, true, false) := by decide

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文
第三十一条　违反本条例第二十四条第一款规定，从事生活垃圾经营性处理企业擅自停止处理经营活动的，由城市生活垃圾管理主管部门责令限期改正，并处五万元以上十万元以下的罚款;造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081817a333243017a36c64b6703de := inBand 5000000 10000000
theorem rule_ff8081817a333243017a36c64b6703de (fen : Nat) :
    fine_ff8081817a333243017a36c64b6703de fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081817a333243017a36c64b6703de 4999999, fine_ff8081817a333243017a36c64b6703de 5000000, fine_ff8081817a333243017a36c64b6703de 10000000, fine_ff8081817a333243017a36c64b6703de 10000001) =
    (false, true, true, false) := by decide

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文
第三十四条　违反本条例第九条第十项规定的，由公安机关交通管理部门处警告或者处二十元以上五十元以下罚款；电动自行车驾驶人拒绝接受罚款处罚的，可以扣留其电动自行车。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def fine_ff80808175265dd40175f4153a451afa := inBand 2000 5000
theorem rule_ff80808175265dd40175f4153a451afa (fen : Nat) :
    fine_ff80808175265dd40175f4153a451afa fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (fine_ff80808175265dd40175f4153a451afa 1999, fine_ff80808175265dd40175f4153a451afa 2000, fine_ff80808175265dd40175f4153a451afa 5000, fine_ff80808175265dd40175f4153a451afa 5001) =
    (false, true, true, false) := by decide

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文
第十一条　经批准的村庄规划，乡镇人民政府应当自批准之日起五个工作日内公布。
村庄规划应当在村庄公共场所公布，免费供农村村民查阅咨询。
期限余量 · 「自批准之日起五个工作日内」
-/
def left_ff808081736ba74201740af5a89a5331 := remaining .workday 5
theorem rule_ff808081736ba74201740af5a89a5331 (used : Nat) :
    (∃ r : Int, left_ff808081736ba74201740af5a89a5331 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff808081736ba74201740af5a89a5331 .workday 4, left_ff808081736ba74201740af5a89a5331 .workday 5, left_ff808081736ba74201740af5a89a5331 .workday 6, left_ff808081736ba74201740af5a89a5331 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文
第三十五条　违反本条例第二十一条第六项规定堆积垃圾和其他废弃物的，由市容环境卫生主管部门责令改正，并可以对单位处五千元以上一万元以下罚款，对个人处五百元以上一千元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_2c90e5bb6a291f86016be01b560d3210 := inBand 500000 1000000
theorem rule_2c90e5bb6a291f86016be01b560d3210 (fen : Nat) :
    fine_2c90e5bb6a291f86016be01b560d3210 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_2c90e5bb6a291f86016be01b560d3210 499999, fine_2c90e5bb6a291f86016be01b560d3210 500000, fine_2c90e5bb6a291f86016be01b560d3210 1000000, fine_2c90e5bb6a291f86016be01b560d3210 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
