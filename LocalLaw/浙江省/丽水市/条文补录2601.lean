import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第二十八条（节选）　建设单位违反本规定第九条第二款规定，在电梯土建工程未经现场查验或者查验不合格的情况下安装电梯的，由住房和城乡建设部门责令限期改正；
限期指令核对
-/
def check_3a127ea42977_28 : Rule := ⟨"建设单位违反本规定第九条第二款规定，在电梯土建工程未经现场查验或者查验不合格的情况下安装电梯的", "住房和城乡建设部门", "", .deadline, "改正"⟩
theorem rule_3a127ea42977_28 (e : Evidence) :
    review check_3a127ea42977_28 e = .matched ↔ matched check_3a127ea42977_28 e :=
  matched_iff check_3a127ea42977_28 e
example : tests check_3a127ea42977_28 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第三十五条（节选）　违反本条例第二十一条第一款规定，迁移、拆除革命遗址的，由文化（文物）行政主管部门责令改正；
责令事项核对
-/
def check_73fbb7c1012e_35 : Rule := ⟨"违反本条例第二十一条第一款规定，迁移、拆除革命遗址的", "文化（文物）行政主管部门", "", .unmarked, "改正"⟩
theorem rule_73fbb7c1012e_35 (e : Evidence) :
    review check_73fbb7c1012e_35 e = .matched ↔ matched check_73fbb7c1012e_35 e :=
  matched_iff check_73fbb7c1012e_35 e
example : tests check_73fbb7c1012e_35 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
