import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第五十六条（节选）　任何单位和个人都有权向城乡规划主管部门或者其他有关部门举报或者控告违反城乡规划的行为。
并列主体的权利行使
-/
def check_ec7ce2025d74_56 : Rule :=
  ⟨"任何单位和个人都", [.unit, .individual], .right, "向城乡规划主管部门或者其他有关部门举报或者控告违反城乡规划的行为"⟩
theorem rule_ec7ce2025d74_56 (e : Evidence) :
    assess check_ec7ce2025d74_56 e = judge check_ec7ce2025d74_56.mode .yes ↔ e.applied check_ec7ce2025d74_56.context = .yes ∧
      (∃ c ∈ check_ec7ce2025d74_56.categories, e.identity c = .yes) ∧ e.observed check_ec7ce2025d74_56.action = .yes :=
  observed_iff check_ec7ce2025d74_56 e
example : tests check_ec7ce2025d74_56 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第八条（节选）　单位和个人对违反本条例规定的行为，有权向特种设备安全监督管理部门或者行政监察等有关部门举报。
并列主体的权利行使
-/
def check_0d63188a0bfd_8 : Rule :=
  ⟨"单位和个人对违反本条例规定的行为，", [.unit, .individual], .right, "向特种设备安全监督管理部门或者行政监察等有关部门举报"⟩
theorem rule_0d63188a0bfd_8 (e : Evidence) :
    assess check_0d63188a0bfd_8 e = judge check_0d63188a0bfd_8.mode .yes ↔ e.applied check_0d63188a0bfd_8.context = .yes ∧
      (∃ c ∈ check_0d63188a0bfd_8.categories, e.identity c = .yes) ∧ e.observed check_0d63188a0bfd_8.action = .yes :=
  observed_iff check_0d63188a0bfd_8 e
example : tests check_0d63188a0bfd_8 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第三十三条（节选）　公民、法人或者其他组织对认定事项有异议的，可以在公示期内向认定机关提出异议申请。
并列主体的可选行为
-/
def check_4f2315f8572f_33 : Rule :=
  ⟨"公民、法人或者其他组织对认定事项有异议的，", [.citizen, .legalPerson, .otherOrganization], .option, "在公示期内向认定机关提出异议申请"⟩
theorem rule_4f2315f8572f_33 (e : Evidence) :
    assess check_4f2315f8572f_33 e = judge check_4f2315f8572f_33.mode .yes ↔ e.applied check_4f2315f8572f_33.context = .yes ∧
      (∃ c ∈ check_4f2315f8572f_33.categories, e.identity c = .yes) ∧ e.observed check_4f2315f8572f_33.action = .yes :=
  observed_iff check_4f2315f8572f_33 e
example : tests check_4f2315f8572f_33 =
    [.chosen, .chosen, .chosen, .otherCase, .unknown, .otherCase, .unknown, .notChosen, .unknown] := by rfl

end LocalLaw.Supplement
