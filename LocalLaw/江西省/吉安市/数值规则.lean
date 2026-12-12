import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文
第三十条　建设单位、物业服务企业应当自签订前期物业服务合同和制定临时管理规约之日起十日内，持下列资料向物业所在地的市、县（市、区）人民政府物业管理主管部门备案：
（一）中标通知书或者物业管理主管部门同意采取协议方式确定物业服务企业的文件；
（二）前期物业服务合同、临时管理规约；
（三）企业营业执照；
（四）法律、法规规定的其他资料。
期限余量 · 「自签订前期物业服务合同和制定临时管理规约之日起十日内」
-/
def left_ff80818190734f1d019102e3cb25792c := remaining .day 10
theorem rule_ff80818190734f1d019102e3cb25792c (used : Nat) :
    (∃ r : Int, left_ff80818190734f1d019102e3cb25792c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff80818190734f1d019102e3cb25792c .day 9, left_ff80818190734f1d019102e3cb25792c .day 10, left_ff80818190734f1d019102e3cb25792c .day 11, left_ff80818190734f1d019102e3cb25792c .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《吉安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd66d2fb62f6
原文
第四十八条　违反本条例第二十六条规定，未按照规划要求建设环境卫生设施的，由市容和环境卫生主管部门责令建设单位限期改正，并处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def fine_ff808081777d0c940177dd66d2fb62f6 := inBand 500000 1000000
theorem rule_ff808081777d0c940177dd66d2fb62f6 (fen : Nat) :
    fine_ff808081777d0c940177dd66d2fb62f6 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (fine_ff808081777d0c940177dd66d2fb62f6 499999, fine_ff808081777d0c940177dd66d2fb62f6 500000, fine_ff808081777d0c940177dd66d2fb62f6 1000000, fine_ff808081777d0c940177dd66d2fb62f6 1000001) =
    (false, true, true, false) := by decide

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文
第二十九条　违反本条例第二十四条规定，尾矿、煤矸石、废石等矿业固体废物贮存设施停止使用后，未按照国家有关环境保护规定进行封场的，由生态环境主管部门责令限期改正，处二十万元以上一百万元以下的罚款。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def fine_ff808181927f12760194a07925f70924 := inBand 20000000 100000000
theorem rule_ff808181927f12760194a07925f70924 (fen : Nat) :
    fine_ff808181927f12760194a07925f70924 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (fine_ff808181927f12760194a07925f70924 19999999, fine_ff808181927f12760194a07925f70924 20000000, fine_ff808181927f12760194a07925f70924 100000000, fine_ff808181927f12760194a07925f70924 100000001) =
    (false, true, true, false) := by decide

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文
第四十条　违反本条例规定，擅自改变、故意损坏水库水功能区和水库水质保护区保护标识的，由水行政主管部门责令停止违法行为、恢复原状，处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff808081777d07c50177dd6190a867fa := inBand 50000 200000
theorem rule_ff808081777d07c50177dd6190a867fa (fen : Nat) :
    fine_ff808081777d07c50177dd6190a867fa fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff808081777d07c50177dd6190a867fa 49999, fine_ff808081777d07c50177dd6190a867fa 50000, fine_ff808081777d07c50177dd6190a867fa 200000, fine_ff808081777d07c50177dd6190a867fa 200001) =
    (false, true, true, false) := by decide

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文
第四十一条　违反本条例第十四条第二款规定，旅游者擅自进入非开放区、封闭轮休区或者临时性关闭的景区的，由安福武功山管委会责令改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081817d4c417e017d4fde57b407bb := inBand 20000 200000
theorem rule_ff8081817d4c417e017d4fde57b407bb (fen : Nat) :
    fine_ff8081817d4c417e017d4fde57b407bb fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081817d4c417e017d4fde57b407bb 19999, fine_ff8081817d4c417e017d4fde57b407bb 20000, fine_ff8081817d4c417e017d4fde57b407bb 200000, fine_ff8081817d4c417e017d4fde57b407bb 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
