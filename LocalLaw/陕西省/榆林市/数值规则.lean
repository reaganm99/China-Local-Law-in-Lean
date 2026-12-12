import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文
第三十三条　施工单位应当向环境卫生主管部门申报建筑垃圾、工程渣土等废弃物处理方案，并按照环境卫生主管部门指定的时间、路线和处理场所自行或者委托环境卫生作业单位清运。违反规定的，责令改正，并处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def fine_ff8081819fad4019019feb0e03131bda := inBand 200000 1000000
theorem rule_ff8081819fad4019019feb0e03131bda (fen : Nat) :
    fine_ff8081819fad4019019feb0e03131bda fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (fine_ff8081819fad4019019feb0e03131bda 199999, fine_ff8081819fad4019019feb0e03131bda 200000, fine_ff8081819fad4019019feb0e03131bda 1000000, fine_ff8081819fad4019019feb0e03131bda 1000001) =
    (false, true, true, false) := by decide

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文
第二十五条　违反本条例第十九条规定，二次供水水质不符合国家生活饮用水卫生标准的，由供水行政主管部门责令改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081818d1708e0018d1b5175f11303 := inBand 500000 2000000
theorem rule_ff8081818d1708e0018d1b5175f11303 (fen : Nat) :
    fine_ff8081818d1708e0018d1b5175f11303 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081818d1708e0018d1b5175f11303 499999, fine_ff8081818d1708e0018d1b5175f11303 500000, fine_ff8081818d1708e0018d1b5175f11303 2000000, fine_ff8081818d1708e0018d1b5175f11303 2000001) =
    (false, true, true, false) := by decide

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文
第三十条　违反本条例第二十条第一款规定，由生态环境等主管部门按照职责责令改正，处二万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081817f420ac8017f7a18601a08a9 := inBand 2000000 10000000
theorem rule_ff8081817f420ac8017f7a18601a08a9 (fen : Nat) :
    fine_ff8081817f420ac8017f7a18601a08a9 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081817f420ac8017f7a18601a08a9 1999999, fine_ff8081817f420ac8017f7a18601a08a9 2000000, fine_ff8081817f420ac8017f7a18601a08a9 10000000, fine_ff8081817f420ac8017f7a18601a08a9 10000001) =
    (false, true, true, false) := by decide

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文
第六十三条　违反本条例规定，未按照规定进行预处理，向污水集中处理设施排放不符合处理工艺要求的工业废水的，由生态环境主管部门责令改正或者责令限制生产、停产整治，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081819fad4019019feb10df111be7 := inBand 10000000 100000000
theorem rule_ff8081819fad4019019feb10df111be7 (fen : Nat) :
    fine_ff8081819fad4019019feb10df111be7 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819fad4019019feb10df111be7 9999999, fine_ff8081819fad4019019feb10df111be7 10000000, fine_ff8081819fad4019019feb10df111be7 100000000, fine_ff8081819fad4019019feb10df111be7 100000001) =
    (false, true, true, false) := by decide

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文
第三十六条　单位违反本条例第三十条规定，有下列第一项、第二项行为之一的，责令改正，处五千元以上五万元以下罚款：
（一）占用、堵塞、封闭疏散通道、安全出口或者有其他妨碍安全疏散行为的；
（二）占用、堵塞、封闭消防车通道，妨碍消防车通行的。
个人有前款行为之一的，处警告或者五百元以下罚款。
有本条第一款行为，经责令改正拒不改正的，强制执行，所需费用由违法行为人承担。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081818a1cb709018a2bcbc97a4e2e := inBand 500000 5000000
theorem rule_ff8081818a1cb709018a2bcbc97a4e2e (fen : Nat) :
    fine_ff8081818a1cb709018a2bcbc97a4e2e fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081818a1cb709018a2bcbc97a4e2e 499999, fine_ff8081818a1cb709018a2bcbc97a4e2e 500000, fine_ff8081818a1cb709018a2bcbc97a4e2e 5000000, fine_ff8081818a1cb709018a2bcbc97a4e2e 5000001) =
    (false, true, true, false) := by decide

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文
第二十六条　违反本办法第十四条第一款规定，未在指定的地点分类投放生活垃圾的，由环境卫生主管部门责令改正；情节严重的，对单位处五万元以上五十万元以下罚款，对个人处二十元以上二百元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def fine_ff8081819aedd759019b214fec60034e := inBand 2000 20000
theorem rule_ff8081819aedd759019b214fec60034e (fen : Nat) :
    fine_ff8081819aedd759019b214fec60034e fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (fine_ff8081819aedd759019b214fec60034e 1999, fine_ff8081819aedd759019b214fec60034e 2000, fine_ff8081819aedd759019b214fec60034e 20000, fine_ff8081819aedd759019b214fec60034e 20001) =
    (false, true, true, false) := by decide

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文
第十六条　计划用水单位调整年计划用水总量的，应当向水行政主管部门提出用水计划调整建议，并提交计划用水总量增减原因的说明和相关证明材料。
水行政主管部门应当自收到计划用水单位的用水计划调整建议之日起十日内核定，并书面通知计划用水单位。
期限余量 · 「自收到计划用水单位的用水计划调整建议之日起十日内」
-/
def left_ff808081736ba7420173c35985072957 := remaining .day 10
theorem rule_ff808081736ba7420173c35985072957 (used : Nat) :
    (∃ r : Int, left_ff808081736ba7420173c35985072957 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (left_ff808081736ba7420173c35985072957 .day 9, left_ff808081736ba7420173c35985072957 .day 10, left_ff808081736ba7420173c35985072957 .day 11, left_ff808081736ba7420173c35985072957 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
