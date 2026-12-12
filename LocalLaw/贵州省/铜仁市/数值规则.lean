import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文
第三十四条　违反本条例第十五条第三款规定的，由文物主管部门责令改正，造成严重后果的，处以5万元以上50万元以下罚款；情节严重的，由原发证机关依法处理。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def fine_ff8081817e9b236f017eeeb230352f4d := inBand 5000000 50000000
theorem rule_ff8081817e9b236f017eeeb230352f4d (fen : Nat) :
    fine_ff8081817e9b236f017eeeb230352f4d fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081817e9b236f017eeeb230352f4d 4999999, fine_ff8081817e9b236f017eeeb230352f4d 5000000, fine_ff8081817e9b236f017eeeb230352f4d 50000000, fine_ff8081817e9b236f017eeeb230352f4d 50000001) =
    (false, true, true, false) := by decide

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文
第二十七条　违反本条例第十四条第二款规定的，由自然资源主管部门责令恢复原状；拒不恢复原状的，赔偿损失，并可处以500元以上5000元以下罚款。
罚款区间 · 「500元以上5000元以下罚款」
-/
def fine_ff80818186266fdc0186301923563392 := inBand 50000 500000
theorem rule_ff80818186266fdc0186301923563392 (fen : Nat) :
    fine_ff80818186266fdc0186301923563392 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (fine_ff80818186266fdc0186301923563392 49999, fine_ff80818186266fdc0186301923563392 50000, fine_ff80818186266fdc0186301923563392 500000, fine_ff80818186266fdc0186301923563392 500001) =
    (false, true, true, false) := by decide

/- 《铜仁市中心城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d
原文
第十九条　违反本条例规定，燃放烟花爆竹的，由公安机关责令停止燃放，处以200元以上500元以下罚款；违反治安管理规定的,依法给予处罚。
罚款区间 · 「200元以上500元以下罚款」
-/
def fine_ff808081720827070172177d1980069d := inBand 20000 50000
theorem rule_ff808081720827070172177d1980069d (fen : Nat) :
    fine_ff808081720827070172177d1980069d fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff808081720827070172177d1980069d 19999, fine_ff808081720827070172177d1980069d 20000, fine_ff808081720827070172177d1980069d 50000, fine_ff808081720827070172177d1980069d 50001) =
    (false, true, true, false) := by decide

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文
第二十九条　违反本条例第十六条第一款规定的，由县级人民政府住房和城乡建设主管部门责令停止违法行为、恢复原状；造成严重后果的，对单位处以五万元以上十万元以下的罚款，对个人处以二千元以上二万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def fine_ff8081819ff541ea01a060f84f01039c := inBand 200000 2000000
theorem rule_ff8081819ff541ea01a060f84f01039c (fen : Nat) :
    fine_ff8081819ff541ea01a060f84f01039c fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a060f84f01039c 199999, fine_ff8081819ff541ea01a060f84f01039c 200000, fine_ff8081819ff541ea01a060f84f01039c 2000000, fine_ff8081819ff541ea01a060f84f01039c 2000001) =
    (false, true, true, false) := by decide

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
原文
第三十七条　违反本条例第三十三条第一款规定，超过规定的时间装修房屋的，由公安机关说服教育，责令改正；拒不改正的，给予警告，对个人可以处以200元以上1000元以下罚款，对单位可以处以2000元以上2万元以下罚款。
罚款区间 · 「2000元以上2万元以下罚款」
-/
def fine_ff808181915044450191969c7a4d16fe := inBand 200000 2000000
theorem rule_ff808181915044450191969c7a4d16fe (fen : Nat) :
    fine_ff808181915044450191969c7a4d16fe fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808181915044450191969c7a4d16fe 199999, fine_ff808181915044450191969c7a4d16fe 200000, fine_ff808181915044450191969c7a4d16fe 2000000, fine_ff808181915044450191969c7a4d16fe 2000001) =
    (false, true, true, false) := by decide

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
原文
第二十五条　违反本条例第十条第二款规定的，由县级人民政府水行政主管部门责令停止违法行为，恢复原状；情节严重的，处以2000元以上1万元以下罚款。
罚款区间 · 「2000元以上1万元以下罚款」
-/
def fine_ff8081819ff541ea01a060f6f41a0373 := inBand 200000 1000000
theorem rule_ff8081819ff541ea01a060f6f41a0373 (fen : Nat) :
    fine_ff8081819ff541ea01a060f6f41a0373 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819ff541ea01a060f6f41a0373 199999, fine_ff8081819ff541ea01a060f6f41a0373 200000, fine_ff8081819ff541ea01a060f6f41a0373 1000000, fine_ff8081819ff541ea01a060f6f41a0373 1000001) =
    (false, true, true, false) := by decide

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文
第四十一条　违反本条例第十九条第二款规定，擅自改变林地用途的，由县级人民政府林业主管部门责令限期恢复原状，处以非法改变用途林地每平方米10元以上30元以下罚款。
罚款区间 · 「10元以上30元以下罚款」
-/
def fine_2c90e5b965c6ae130167307e44b21635 := inBand 1000 3000
theorem rule_2c90e5b965c6ae130167307e44b21635 (fen : Nat) :
    fine_2c90e5b965c6ae130167307e44b21635 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (fine_2c90e5b965c6ae130167307e44b21635 999, fine_2c90e5b965c6ae130167307e44b21635 1000, fine_2c90e5b965c6ae130167307e44b21635 3000, fine_2c90e5b965c6ae130167307e44b21635 3001) =
    (false, true, true, false) := by decide

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文
第十六条　公安机关交通管理部门应当合理设置电动摩托车备案登记便民服务点，将办理时间、地点以及程序向社会公布，自受理申请之日起3个工作日内完成登记工作，并免费发放通行标识。
电动摩托车通行标识损毁、丢失的，其所有人应当向公安机关交通管理部门申请换领或者补领。
期限余量 · 「自受理申请之日起3个工作日内」
-/
def left_ff8081817c63656c017c739bfb5e0b0c := remaining .workday 3
theorem rule_ff8081817c63656c017c739bfb5e0b0c (used : Nat) :
    (∃ r : Int, left_ff8081817c63656c017c739bfb5e0b0c .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (left_ff8081817c63656c017c739bfb5e0b0c .workday 2, left_ff8081817c63656c017c739bfb5e0b0c .workday 3, left_ff8081817c63656c017c739bfb5e0b0c .workday 4, left_ff8081817c63656c017c739bfb5e0b0c .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文
第二十七条　违反本条例第十八条第二款、第十九条第二项规定的，由县级以上人民政府文化、退役军人事务、规划主管部门按照各自职责责令停止违法行为、限期恢复原状或者采取其他补救措施；造成严重后果的，处以5万元以上50万元以下罚款；情节严重的，由原发证机关依法处理。
罚款区间 · 「5万元以上50万元以下罚款」
-/
def fine_ff8081818c24e05b018cf119c68e7df1 := inBand 5000000 50000000
theorem rule_ff8081818c24e05b018cf119c68e7df1 (fen : Nat) :
    fine_ff8081818c24e05b018cf119c68e7df1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081818c24e05b018cf119c68e7df1 4999999, fine_ff8081818c24e05b018cf119c68e7df1 5000000, fine_ff8081818c24e05b018cf119c68e7df1 50000000, fine_ff8081818c24e05b018cf119c68e7df1 50000001) =
    (false, true, true, false) := by decide

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文
第四十条　违反本条例第十五条规定的，由水行政主管部门责令停止违法行为，限期采取补救措施，处2万元以上10万元以下的罚款。
罚款区间 · 「2万元以上10万元以下的罚款」
-/
def fine_ff8081819ff541ea01a060f668a10361 := inBand 2000000 10000000
theorem rule_ff8081819ff541ea01a060f668a10361 (fen : Nat) :
    fine_ff8081819ff541ea01a060f668a10361 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a060f668a10361 1999999, fine_ff8081819ff541ea01a060f668a10361 2000000, fine_ff8081819ff541ea01a060f668a10361 10000000, fine_ff8081819ff541ea01a060f668a10361 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
