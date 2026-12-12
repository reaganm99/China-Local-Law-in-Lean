import Std

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
国家库镜像公布日 2021-05-27，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市户外广告设施、牌匾标识和标语宣传品设置管理条例»

/- 原文 · 第四十九条
第四十九条　违反本条例第十五条、第十六条第一款、第十七条、第十八条第三款、第二十四条、第二十五条规定，违法设置户外广告设施的，按照《北京市市容环境卫生条例》的规定处理。
违反本条例第十八条第二款规定，为违法设置的户外广告设施提供载体的，由街道办事处或者乡镇人民政府责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
违反本条例第三十条、第三十一条、第三十五条第二款规定，违法设置固定式牌匾标识的，按照《北京市市容环境卫生条例》的规定处理。
-/

/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount49 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset49 (fen : Nat) :
    (amount49 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount49, decide_eq_true_eq] <;> omega

example : (amount49 1 999999, amount49 1 1000000, amount49 1 10000000, amount49 1 10000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十条
第五十条　违反本条例第二十三条规定，电子显示装置不符合设置规范或者运行时间要求的，由街道办事处或者乡镇人民政府责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。电子显示装置不符合网络安全管理要求的，由公安机关责令其关闭、限期改正，并依法予以查处。
-/

/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount50 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset50 (fen : Nat) :
    (amount50 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount50, decide_eq_true_eq] <;> omega

example : (amount50 1 99999, amount50 1 100000, amount50 1 1000000, amount50 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十四条
第五十四条　违反本条例第三十六条第一款、第三十七条、第三十八条、第三十九条规定，未经许可设置标语宣传品或者设置标语宣传品不符合相关要求的，由街道办事处或者乡镇人民政府责令立即改正；造成恶劣影响或者拒不改正的，处五百元以上五千元以下罚款。
前款规定的拒不改正，符合代履行情形的，按照《中华人民共和国行政强制法》的规定处理。
-/

/-- 1 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount54 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset54 (fen : Nat) :
    (amount54 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  all_goals simp only [amount54, decide_eq_true_eq] <;> omega

example : (amount54 1 49999, amount54 1 50000, amount54 1 500000, amount54 1 500001) =
    (false, true, true, false) := by decide

/- 原文 · 第五十五条
第五十五条　违反本条例第四十条第一款第（一）项、第（三）项、第（四）项、第（五）项以及第四十一条规定，相关所有人未履行安全管理或者日常维护责任的，由街道办事处或者乡镇人民政府责令其履行相关责任，恢复相关设施正常功能，处一千元以上一万元以下罚款。
违反本条例第四十条第一款第（二）项规定，未定期对大型或者距地十米以上的户外广告设施、固定式牌匾标识进行安全鉴定，由街道办事处或者乡镇人民政府责令限期改正；逾期不改正的，按照违法设置户外广告设施、固定式牌匾标识的行为处理。
-/

/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 99999, amount55 1 100000, amount55 1 1000000, amount55 1 1000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十六条
第三十六条　在公共场所设置标语宣传品，应当经城市管理部门许可。
跨区或者在下列区域设置标语宣传品的，应当向市城市管理部门申请许可：
（一）天安门广场地区；
（二）长安街及其延长线东起国贸桥东端西至新兴桥西端、各环路和高速公路；
（三）城市副中心行政办公区；
（四）市人民政府确定的其他区域。
在其他区域设置标语宣传品的，应当向设置地的区城市管理部门申请许可。
城市管理部门应当自受理申请之日起十五日内作出是否许可的决定。
-/

/-- 1 号「自受理申请之日起十五日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft36 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue36 (elapsed : Nat) :
    ((∃ r : Int, daysLeft36 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft36] <;> omega

example : (daysLeft36 1 false 14, daysLeft36 1 false 15, daysLeft36 1 false 16, daysLeft36 1 true 15) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.«北京市».«本级».«北京市户外广告设施、牌匾标识和标语宣传品设置管理条例»
