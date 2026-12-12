import Std

/- 《北京市宗教事务条例》
国家库镜像公布日 2020-07-30，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市宗教事务条例»

/- 原文 · 第四十六条
第四十六条　违反本条例第二十六条、第三十三条规定，有下列情形之一的，由宗教事务部门予以警告，责令改正或者停止活动，可以并处二千元以上一万元以下罚款；有违法所得、非法财物的，予以没收；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
（一）在寺观教堂外修建大型露天宗教造像以外的其他露天宗教造像的；
（二）在宗教活动场所以外的公共场所设置宗教设施的；
（三）在宗教活动场所、宗教院校、指定的临时活动地点以外的公共场所、办公场所、生产经营场所传教的。
违反本条例第二十六条规定，在寺观教堂外修建大型露天宗教造像的，按照《宗教事务条例》的规定处理。
-/

/-- 1 号「二千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 199999, amount46 1 200000, amount46 1 1000000, amount46 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第四十七条
第四十七条　违反本条例第三十四条第二款规定，以举办夏（冬）令营、研学旅行等方式传教或者开展宗教方面的教育培训活动的，由宗教事务部门会同有关部门责令停止活动，可以并处五万元以上二十万元以下罚款；有违法所得、非法财物的，予以没收；构成犯罪的，依法追究刑事责任。
-/

/-- 1 号「五万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 4999999, amount47 1 5000000, amount47 1 20000000, amount47 1 20000001) =
    (false, true, true, false) := by decide

/- 原文 · 第十一条
第十一条　宗教团体的成立、变更、注销，由申请人向市或者区宗教事务部门提出申请。市或者区宗教事务部门应当自受理申请之日起二十日内提出审查意见。市或者区宗教事务部门审查同意的，申请人应当依照国家社会团体登记管理的有关规定，到同级民政部门办理登记。
未经宗教事务部门审查同意，并在民政部门登记，不得以宗教团体的名义开展活动。
-/

/-- 1 号「自受理申请之日起二十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft11 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (20 - (elapsed : Int))
  | _, _ => none

theorem notOverdue11 (elapsed : Nat) :
    ((∃ r : Int, daysLeft11 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 20) := by
  all_goals simp [daysLeft11] <;> omega

example : (daysLeft11 1 false 19, daysLeft11 1 false 20, daysLeft11 1 false 21, daysLeft11 1 true 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第十五条
第十五条　宗教院校由全国性宗教团体或者市宗教团体设立，其他任何组织或者个人不得在本市设立宗教院校。
市宗教团体拟设立宗教院校，应当向市宗教事务部门提出申请。市宗教事务部门应当自收到申请之日起三十日内提出意见，报国务院宗教事务部门审批。
宗教院校变更校址、校名、隶属关系、培养目标、学制、办学规模等以及合并、分设和终止，应当按照前款规定的程序办理相关手续。
-/

/-- 1 号「自收到申请之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft15 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue15 (elapsed : Nat) :
    ((∃ r : Int, daysLeft15 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft15] <;> omega

example : (daysLeft15 1 false 29, daysLeft15 1 false 30, daysLeft15 1 false 31, daysLeft15 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 原文 · 第二十九条
第二十九条　在本市举行跨省、自治区、直辖市超过宗教活动场所容纳规模的大型宗教活动，或者在宗教活动场所外举行大型宗教活动，主办活动的宗教团体、寺观教堂应当在拟举行日的三十日前，报举办地的区宗教事务部门批准。区宗教事务部门应当自受理之日起十五日内，在征求区公安机关意见后，作出批准或者不予批准的决定；作出批准决定的，向市宗教事务部门备案。
-/

/-- 1 号「自受理之日起十五日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft29 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue29 (elapsed : Nat) :
    ((∃ r : Int, daysLeft29 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft29] <;> omega

example : (daysLeft29 1 false 14, daysLeft29 1 false 15, daysLeft29 1 false 16, daysLeft29 1 true 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市宗教事务条例»
