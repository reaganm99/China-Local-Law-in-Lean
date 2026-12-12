import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文
第二十五条　经批准用地建房的村民，应当在开工前向乡（镇）人民政府申请划定宅基地用地范围。
乡（镇）人民政府应当自收到建房村民申请之日起五个工作日内，组织县（区）人民政府农业农村、自然资源主管部门现场进行开工查验，实地丈量批放宅基地，确定建房位置。
期限余量 · 「自收到建房村民申请之日起五个工作日内」
-/
def left_ff8081818c24df58018d0acbd72b6904 := remaining .workday 5
theorem rule_ff8081818c24df58018d0acbd72b6904 (used : Nat) :
    (∃ r : Int, left_ff8081818c24df58018d0acbd72b6904 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (left_ff8081818c24df58018d0acbd72b6904 .workday 4, left_ff8081818c24df58018d0acbd72b6904 .workday 5, left_ff8081818c24df58018d0acbd72b6904 .workday 6, left_ff8081818c24df58018d0acbd72b6904 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文
第三十九条　违反本条例第十二条第三款规定，将配建的停车场（库）挪作他用或者已配建停车场（库）达不到改变功能后的配建停车位标准的，由市、县自然资源部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818179faa403017a193913751907 := inBand 1000000 3000000
theorem rule_ff80818179faa403017a193913751907 (fen : Nat) :
    fine_ff80818179faa403017a193913751907 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818179faa403017a193913751907 999999, fine_ff80818179faa403017a193913751907 1000000, fine_ff80818179faa403017a193913751907 3000000, fine_ff80818179faa403017a193913751907 3000001) =
    (false, true, true, false) := by decide

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文
第二十八条　燃气用户有权就燃气收费、服务等事项向燃气经营者进行查询，燃气经营者应当自收到查询申请之日起五个工作日内予以答复。
燃气用户有权就燃气收费、服务等事项向县级以上地方人民政府价格主管部门、市场监督管理部门、住房和城乡建设部门以及其他有关部门进行投诉，有关部门应当自收到投诉之日起十五个工作日内予以处理。
期限余量 · 「自收到投诉之日起十五个工作日内」
-/
def left_ff80818181cdd7a70181d2812cff213f := remaining .workday 15
theorem rule_ff80818181cdd7a70181d2812cff213f (used : Nat) :
    (∃ r : Int, left_ff80818181cdd7a70181d2812cff213f .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (left_ff80818181cdd7a70181d2812cff213f .workday 14, left_ff80818181cdd7a70181d2812cff213f .workday 15, left_ff80818181cdd7a70181d2812cff213f .workday 16, left_ff80818181cdd7a70181d2812cff213f .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文
第二十三条　业主委员会应当自选举产生之日起三十日内，向物业所在地的县（区）住房和城乡建设主管部门备案。
期限余量 · 「自选举产生之日起三十日内」
-/
def left_ff80818181cdceb30181d2886f512148 := remaining .day 30
theorem rule_ff80818181cdceb30181d2886f512148 (used : Nat) :
    (∃ r : Int, left_ff80818181cdceb30181d2886f512148 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818181cdceb30181d2886f512148 .day 29, left_ff80818181cdceb30181d2886f512148 .day 30, left_ff80818181cdceb30181d2886f512148 .day 31, left_ff80818181cdceb30181d2886f512148 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
