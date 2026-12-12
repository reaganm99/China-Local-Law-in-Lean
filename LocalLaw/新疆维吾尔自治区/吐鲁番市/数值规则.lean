import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《吐鲁番市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062
原文
第二十九条　违反本条例规定，在公共设施上乱张贴、乱涂写、乱刻画、乱悬挂物件的，由区（县）人民政府城市管理行政执法部门责令改正，可以并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081817e00906b017e009d41420062 := inBand 5000 20000
theorem rule_ff8081817e00906b017e009d41420062 (fen : Nat) :
    fine_ff8081817e00906b017e009d41420062 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081817e00906b017e009d41420062 4999, fine_ff8081817e00906b017e009d41420062 5000, fine_ff8081817e00906b017e009d41420062 20000, fine_ff8081817e00906b017e009d41420062 20001) =
    (false, true, true, false) := by decide

/- 《吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8e1df196031
原文
第九条　违反本规定第八条第二款规定的，由消防救援机构责令改正，处警告或者五百元以下罚款；拒不改正的，对经营性单位和个人处二千元以上一万元以下罚款，对非经营性单位和个人处五百元以上一千元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def fine_ff8081819a7c996b019ab8e1df196031 := inBand 200000 1000000
theorem rule_ff8081819a7c996b019ab8e1df196031 (fen : Nat) :
    fine_ff8081819a7c996b019ab8e1df196031 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819a7c996b019ab8e1df196031 199999, fine_ff8081819a7c996b019ab8e1df196031 200000, fine_ff8081819a7c996b019ab8e1df196031 1000000, fine_ff8081819a7c996b019ab8e1df196031 1000001) =
    (false, true, true, false) := by decide

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文
第三十六条　违反本条例规定，在露天或者垃圾收集容器内焚烧垃圾的，由城市管理部门处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff808081713927d10171b59069f7152d := inBand 5000 20000
theorem rule_ff808081713927d10171b59069f7152d (fen : Nat) :
    fine_ff808081713927d10171b59069f7152d fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff808081713927d10171b59069f7152d 4999, fine_ff808081713927d10171b59069f7152d 5000, fine_ff808081713927d10171b59069f7152d 20000, fine_ff808081713927d10171b59069f7152d 20001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
