import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《凉山彝族自治州禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a
原文
第二十条　自治州内从事汽车租赁行业的单位和个人，应当对运营车辆安装车辆卫星定位系统；应当如实登记承租人的详细信息，信息保存期限不少于二年；发现承租人利用租赁汽车进行涉毒违法犯罪行为的，应当立即向公安机关报告并协助、配合调查取证。
从事二手车交易服务的经营者，应当如实登记买卖双方人员信息，现机动车所有人应当自机动车交付买受人之日起三十日内向登记地车辆管理所申请办理转移登记手续。
期限余量 · 「自机动车交付买受人之日起三十日内」
-/
def left_2c90e5b96a292396016b7d440aa8243a := remaining .day 30
theorem rule_2c90e5b96a292396016b7d440aa8243a (used : Nat) :
    (∃ r : Int, left_2c90e5b96a292396016b7d440aa8243a .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5b96a292396016b7d440aa8243a .day 29, left_2c90e5b96a292396016b7d440aa8243a .day 30, left_2c90e5b96a292396016b7d440aa8243a .day 31, left_2c90e5b96a292396016b7d440aa8243a .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Numeric
