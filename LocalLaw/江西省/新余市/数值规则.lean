import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文
第三十条　违反本条例第十一条第一项、第十二条第一项、第十三条第一项规定，由环境保护主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经市人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_2c90e5bb688822730168dba2cb470d13 := inBand 10000000 50000000
theorem rule_2c90e5bb688822730168dba2cb470d13 (fen : Nat) :
    fine_2c90e5bb688822730168dba2cb470d13 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_2c90e5bb688822730168dba2cb470d13 9999999, fine_2c90e5bb688822730168dba2cb470d13 10000000, fine_2c90e5bb688822730168dba2cb470d13 50000000, fine_2c90e5bb688822730168dba2cb470d13 50000001) =
    (false, true, true, false) := by decide

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文
第十八条　建设工程开工前，建设单位或者个人应当按照乡村建设规划许可证和用地批准书的要求，进行建设工程放线，并提出验线书面申请。乡（镇）人民政府应当自接到书面申请之日起三个工作日内，到现场进行验线。经验线合格的，出具验线单。
期限余量 · 「自接到书面申请之日起三个工作日内」
-/
def left_ff8081818a1cb709018a2a89cad5414e := remaining .workday 3
theorem rule_ff8081818a1cb709018a2a89cad5414e (used : Nat) :
    (∃ r : Int, left_ff8081818a1cb709018a2a89cad5414e .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081818a1cb709018a2a89cad5414e .workday 2, left_ff8081818a1cb709018a2a89cad5414e .workday 3, left_ff8081818a1cb709018a2a89cad5414e .workday 4, left_ff8081818a1cb709018a2a89cad5414e .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文
第三十四条　违反本条例规定，擅自移动饮用水水源保护区和准保护区的地理界标、警示标志、隔离防护设施或者视频监控设施的，由生态环境主管部门责令限期改正；拒不改正的，处五百元以上二千元以下罚款。
故意损毁地理界标、警示标志、隔离防护设施或者视频监控设施的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808181927f09310192e15ebac0628d := inBand 50000 200000
theorem rule_ff808181927f09310192e15ebac0628d (fen : Nat) :
    fine_ff808181927f09310192e15ebac0628d fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808181927f09310192e15ebac0628d 49999, fine_ff808181927f09310192e15ebac0628d 50000, fine_ff808181927f09310192e15ebac0628d 200000, fine_ff808181927f09310192e15ebac0628d 200001) =
    (false, true, true, false) := by decide

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文
第三十条　违反本条例第二十三条第一款规定，从事病媒生物预防控制服务的专业机构开展病媒生物预防控制，不符合操作规程的，由卫生健康主管部门责令改正，处二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff808181971b89730197c4c78be712c4 := inBand 200000 1000000
theorem rule_ff808181971b89730197c4c78be712c4 (fen : Nat) :
    fine_ff808181971b89730197c4c78be712c4 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff808181971b89730197c4c78be712c4 199999, fine_ff808181971b89730197c4c78be712c4 200000, fine_ff808181971b89730197c4c78be712c4 1000000, fine_ff808181971b89730197c4c78be712c4 1000001) =
    (false, true, true, false) := by decide

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文
第二十三条　违反本条例第十五条规定的，由县级以上人民政府动物卫生监督机构责令进行无害化处理，所需费用由违法行为人承担，可以处一千元以上三千元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_2c90e5ba64fa820601657accd0e90c89 := inBand 100000 300000
theorem rule_2c90e5ba64fa820601657accd0e90c89 (fen : Nat) :
    fine_2c90e5ba64fa820601657accd0e90c89 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_2c90e5ba64fa820601657accd0e90c89 99999, fine_2c90e5ba64fa820601657accd0e90c89 100000, fine_2c90e5ba64fa820601657accd0e90c89 300000, fine_2c90e5ba64fa820601657accd0e90c89 300001) =
    (false, true, true, false) := by decide

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文
第五十九条　本市地方性法规明确要求本市有关国家机关对专门事项作出配套的具体规定的，有关国家机关应当自地方性法规施行之日起一年内作出规定，地方性法规对配套的具体规定制定期限另有规定的，从其规定。规定公布后的三十日内报常务委员会备案。
有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
期限余量 · 「三十日内」
-/
def left_4028abcc61277793016127efe4022fb3 := remaining .day 30
theorem rule_4028abcc61277793016127efe4022fb3 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127efe4022fb3 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc61277793016127efe4022fb3 .day 29, left_4028abcc61277793016127efe4022fb3 .day 30, left_4028abcc61277793016127efe4022fb3 .day 31, left_4028abcc61277793016127efe4022fb3 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江西仰天岗国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7
原文
第十七条　违反本条例第十条第十一项规定的，由水利主管部门责令停止违法行为、限期改正，并处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081817e008eb5017e0900b9d11ed7 := inBand 1000000 5000000
theorem rule_ff8081817e008eb5017e0900b9d11ed7 (fen : Nat) :
    fine_ff8081817e008eb5017e0900b9d11ed7 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081817e008eb5017e0900b9d11ed7 999999, fine_ff8081817e008eb5017e0900b9d11ed7 1000000, fine_ff8081817e008eb5017e0900b9d11ed7 5000000, fine_ff8081817e008eb5017e0900b9d11ed7 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
