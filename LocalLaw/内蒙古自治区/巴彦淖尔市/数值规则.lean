import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文
第七条　农药经营者向市、旗县区人民政府农牧主管部门申请农药经营许可，主管部门应当自受理申请之日起二十个工作日内做出审批决定。符合条件的，核发农药经营许可证；不符合条件的，书面通知申请人并说明理由。
期限余量 · 「自受理申请之日起二十个工作日内」
-/
def left_ff8081819ff54ab801a0572aa7383bbf := remaining .workday 20
theorem rule_ff8081819ff54ab801a0572aa7383bbf (used : Nat) :
    (∃ r : Int, left_ff8081819ff54ab801a0572aa7383bbf .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (left_ff8081819ff54ab801a0572aa7383bbf .workday 19, left_ff8081819ff54ab801a0572aa7383bbf .workday 20, left_ff8081819ff54ab801a0572aa7383bbf .workday 21, left_ff8081819ff54ab801a0572aa7383bbf .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文
第二十一条　违反本条例第九条第二款规定，未按照规定定期为犬只接种狂犬病疫苗的，由农牧部门责令限期改正，可以处1000元以下罚款；逾期不改正的，没收其犬只，并处1000元以上5000元以下罚款。
罚款区间 · 「1000元以上5000元以下罚款」
-/
def fine_ff808181844230ec018543e56f9034b9 := inBand 100000 500000
theorem rule_ff808181844230ec018543e56f9034b9 (fen : Nat) :
    fine_ff808181844230ec018543e56f9034b9 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff808181844230ec018543e56f9034b9 99999, fine_ff808181844230ec018543e56f9034b9 100000, fine_ff808181844230ec018543e56f9034b9 500000, fine_ff808181844230ec018543e56f9034b9 500001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文
第四十六条　违反本条例第十七条第三项规定，由交通运输主管部门责令改正，处200元以上500元以下罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def fine_ff8081819aedd494019b4958bba012be := inBand 20000 50000
theorem rule_ff8081819aedd494019b4958bba012be (fen : Nat) :
    fine_ff8081819aedd494019b4958bba012be fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081819aedd494019b4958bba012be 19999, fine_ff8081819aedd494019b4958bba012be 20000, fine_ff8081819aedd494019b4958bba012be 50000, fine_ff8081819aedd494019b4958bba012be 50001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文
第四十五条　违反本条例第三十二条规定，建筑工程工地进出口道路没有按照有关规定配备清洗设施、安装监控设备、硬化路面的，责令限期改正；逾期不改正或者拒不改正的，对施工单位处1000元以上3000元以下罚款。
罚款区间 · 「1000元以上3000元以下罚款」
-/
def fine_2c90e5bb688822730168ef4ec02f135a := inBand 100000 300000
theorem rule_2c90e5bb688822730168ef4ec02f135a (fen : Nat) :
    fine_2c90e5bb688822730168ef4ec02f135a fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_2c90e5bb688822730168ef4ec02f135a 99999, fine_2c90e5bb688822730168ef4ec02f135a 100000, fine_2c90e5bb688822730168ef4ec02f135a 300000, fine_2c90e5bb688822730168ef4ec02f135a 300001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文
第二十八条　违反本条例第十三条规定，危害水利工程安全的，由旗县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，处1万元以上5万元以下罚款。
罚款区间 · 「1万元以上5万元以下罚款」
-/
def fine_ff8081818793dad60187c05ff71c1ed9 := inBand 1000000 5000000
theorem rule_ff8081818793dad60187c05ff71c1ed9 (fen : Nat) :
    fine_ff8081818793dad60187c05ff71c1ed9 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081818793dad60187c05ff71c1ed9 999999, fine_ff8081818793dad60187c05ff71c1ed9 1000000, fine_ff8081818793dad60187c05ff71c1ed9 5000000, fine_ff8081818793dad60187c05ff71c1ed9 5000001) =
    (false, true, true, false) := by decide

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文
第三十三条　违反本条例规定，在饮用水水源保护区内的畜禽散养户未采取必要的污染防治措施，或者未妥善处理畜禽养殖废弃物的，由市、旗县区人民政府农业主管部门责令限期改正，拒不改正的，处1000元以上1万元以下的罚款。
罚款区间 · 「1000元以上1万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0572a37893bbc := inBand 100000 1000000
theorem rule_ff8081819ff54ab801a0572a37893bbc (fen : Nat) :
    fine_ff8081819ff54ab801a0572a37893bbc fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0572a37893bbc 99999, fine_ff8081819ff54ab801a0572a37893bbc 100000, fine_ff8081819ff54ab801a0572a37893bbc 1000000, fine_ff8081819ff54ab801a0572a37893bbc 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
