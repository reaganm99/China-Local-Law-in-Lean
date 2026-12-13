import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第十九条（节选）　铜仁古城内既有建筑应当按照原有风貌特征进行维护和修缮。
义务限定核对·依据或标准
-/
def check_4e55d11009e5_19 : Rule :=
  ⟨"铜仁古城内既有建筑应当", .basis, "按照原有风貌特征进行维护和修缮"⟩
theorem rule_4e55d11009e5_19 (e : Evidence) :
    (review check_4e55d11009e5_19 e = .matched ↔
      e.scope check_4e55d11009e5_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_4e55d11009e5_19.conduct = .yes ∧ e.qualification check_4e55d11009e5_19.aspect check_4e55d11009e5_19.conduct = .yes) ∧
    (review check_4e55d11009e5_19 e = .wrongQualification ↔
      e.scope check_4e55d11009e5_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_4e55d11009e5_19.conduct = .yes ∧ e.qualification check_4e55d11009e5_19.aspect check_4e55d11009e5_19.conduct = .no) :=
  outcomes check_4e55d11009e5_19 e
example : tests check_4e55d11009e5_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第六条（节选）　公职人员、先进模范、社会公众人物等应当在文明行为促进工作中发挥表率作用。
义务限定核对·时间地点或场合
-/
def check_3a95945bff37_6 : Rule :=
  ⟨"公职人员、先进模范、社会公众人物等应当", .occasion, "在文明行为促进工作中发挥表率作用"⟩
theorem rule_3a95945bff37_6 (e : Evidence) :
    (review check_3a95945bff37_6 e = .matched ↔
      e.scope check_3a95945bff37_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_3a95945bff37_6.conduct = .yes ∧ e.qualification check_3a95945bff37_6.aspect check_3a95945bff37_6.conduct = .yes) ∧
    (review check_3a95945bff37_6 e = .wrongQualification ↔
      e.scope check_3a95945bff37_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_3a95945bff37_6.conduct = .yes ∧ e.qualification check_3a95945bff37_6.aspect check_3a95945bff37_6.conduct = .no) :=
  outcomes check_3a95945bff37_6 e
example : tests check_3a95945bff37_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第十一条（节选）　保护标志内容包括红色遗址遗迹名称及简介、四至界限、认定机关、认定日期、责任人、巡查员等，其式样应当符合有关规定。
义务限定核对·依据或标准
-/
def check_810167d00c5b_11 : Rule :=
  ⟨"保护标志内容包括红色遗址遗迹名称及简介、四至界限、认定机关、认定日期、责任人、巡查员等，其式样应当", .basis, "符合有关规定"⟩
theorem rule_810167d00c5b_11 (e : Evidence) :
    (review check_810167d00c5b_11 e = .matched ↔
      e.scope check_810167d00c5b_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_810167d00c5b_11.conduct = .yes ∧ e.qualification check_810167d00c5b_11.aspect check_810167d00c5b_11.conduct = .yes) ∧
    (review check_810167d00c5b_11 e = .wrongQualification ↔
      e.scope check_810167d00c5b_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_810167d00c5b_11.conduct = .yes ∧ e.qualification check_810167d00c5b_11.aspect check_810167d00c5b_11.conduct = .no) :=
  outcomes check_810167d00c5b_11 e
example : tests check_810167d00c5b_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
