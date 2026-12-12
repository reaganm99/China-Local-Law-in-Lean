import Std

/- 《北京市实施《中华人民共和国文物保护法》办法》
国家库镜像公布日 2019-11-27，施行日 2019-11-27
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国文物保护法》办法»

/- 原文 · 第二十八条
第二十八条　有下列行为之一的，由市或者区文物部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款：
（一）违反本办法第十三条第一款规定，擅自变更修缮方案修缮不可移动文物，明显改变文物原状的；
（二）违反本办法第十三条第二款规定，对文物建筑进行装修，不符合文物建筑装修标准，对文物建筑造成破坏的；
（三）违反本办法第十四条第一款规定，安装、使用自动报警、灭火、避雷等设施对文物建筑造成破坏的；
（四）违反本办法第十四条第二款规定，遇有危及文物安全的重大险情，未及时采取措施或者未向文物部门报告的。
-/

/-- 1 号「五万元以上五十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount28 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset28 (fen : Nat) :
    (amount28 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount28, decide_eq_true_eq] <;> omega

example : (amount28 1 4999999, amount28 1 5000000, amount28 1 50000000, amount28 1 50000001) =
    (false, true, true, false) := by decide

/- 原文 · 第二十九条
第二十九条　违反本办法第十六条的规定，举办者擅自举办活动或者更改活动计划，由原批准的文物部门责令改正，没收违法所得，并处十万元以上二十万元以下的罚款。
-/

/-- 1 号「十万元以上二十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount29 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset29 (fen : Nat) :
    (amount29 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) := by
  all_goals simp only [amount29, decide_eq_true_eq] <;> omega

example : (amount29 1 9999999, amount29 1 10000000, amount29 1 20000000, amount29 1 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第十九条
第十九条　在地下文物埋藏区进行建设工程的，建设单位应当在施工前报请市文物部门组织考古调查、勘探。
在旧城区进行建设用地一万平方米以上建设工程的，建设单位应当在施工前报请市文物部门组织在工程范围内有可能埋藏文物的地方进行考古调查、勘探。
市文物部门应当自收到申请之日起五日内组织考古调查、勘探。考古调查、勘探中发现文物的，由市文物部门根据文物保护的要求会同建设单位共同商定保护措施。在发现重要文物的区域，市文物部门可以会同市规划和自然资源部门划定临时禁止建设区。
-/

/-- 1 号「自收到申请之日起五日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft19 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (5 - (elapsed : Int))
  | _, _ => none

theorem notOverdue19 (elapsed : Nat) :
    ((∃ r : Int, daysLeft19 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) := by
  all_goals simp [daysLeft19] <;> omega

example : (daysLeft19 1 false 4, daysLeft19 1 false 5, daysLeft19 1 false 6, daysLeft19 1 true 5) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国文物保护法》办法»
