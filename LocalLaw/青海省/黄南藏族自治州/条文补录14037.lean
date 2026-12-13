import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第二条（节选）　本州行政区域内传统村落保护发展，适用本条例。
地域边界与适用事项比对
-/
def check_7bc50d582a7c_2 : Rule :=
  ⟨.area, "本州行政区域内", "传统村落保护发展"⟩
theorem rule_7bc50d582a7c_2 (e : Evidence) :
    route check_7bc50d582a7c_2 e = .matches ↔ e.sameVersion = true ∧ gate check_7bc50d582a7c_2 e = .yes ∧
      e.matter check_7bc50d582a7c_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_7bc50d582a7c_2 e
example : tests check_7bc50d582a7c_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第二条（节选）　自治州行政区域内平安建设及其相关监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_f6c8d4063a37_2 : Rule :=
  ⟨.area, "自治州行政区域内", "平安建设及其相关监督管理活动"⟩
theorem rule_f6c8d4063a37_2 (e : Evidence) :
    route check_f6c8d4063a37_2 e = .matches ↔ e.sameVersion = true ∧ gate check_f6c8d4063a37_2 e = .yes ∧
      e.matter check_f6c8d4063a37_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_f6c8d4063a37_2 e
example : tests check_f6c8d4063a37_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第二条（节选）　本州行政区域内水资源的开发、利用、节约、保护及其监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_77c69c4c8cf1_2 : Rule :=
  ⟨.area, "本州行政区域内", "水资源的开发、利用、节约、保护及其监督管理"⟩
theorem rule_77c69c4c8cf1_2 (e : Evidence) :
    route check_77c69c4c8cf1_2 e = .matches ↔ e.sameVersion = true ∧ gate check_77c69c4c8cf1_2 e = .yes ∧
      e.matter check_77c69c4c8cf1_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_77c69c4c8cf1_2 e
example : tests check_77c69c4c8cf1_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第二条（节选）　在自治州行政区域内从事草原规划、保护、建设、利用和管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_d4116681597b_2 : Rule :=
  ⟨.area, "在自治州行政区域内", "从事草原规划、保护、建设、利用和管理活动"⟩
theorem rule_d4116681597b_2 (e : Evidence) :
    route check_d4116681597b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_d4116681597b_2 e = .yes ∧
      e.matter check_d4116681597b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_d4116681597b_2 e
example : tests check_d4116681597b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第二条（节选）　自治州行政区域内非物质文化遗产的保护、传承与利用等工作，适用本条例。
地域边界与适用事项比对
-/
def check_dd80a416f643_2 : Rule :=
  ⟨.area, "自治州行政区域内", "非物质文化遗产的保护、传承与利用等工作"⟩
theorem rule_dd80a416f643_2 (e : Evidence) :
    route check_dd80a416f643_2 e = .matches ↔ e.sameVersion = true ∧ gate check_dd80a416f643_2 e = .yes ∧
      e.matter check_dd80a416f643_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_dd80a416f643_2 e
example : tests check_dd80a416f643_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第二条（节选）　自治州行政区域内黄河支流生态环境保护、流域高质量发展、文化保护传承弘扬以及管理和监督活动，适用本条例。
地域边界与适用事项比对
-/
def check_9b4c7cf3796f_2 : Rule :=
  ⟨.area, "自治州行政区域内", "黄河支流生态环境保护、流域高质量发展、文化保护传承弘扬以及管理和监督活动"⟩
theorem rule_9b4c7cf3796f_2 (e : Evidence) :
    route check_9b4c7cf3796f_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9b4c7cf3796f_2 e = .yes ∧
      e.matter check_9b4c7cf3796f_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9b4c7cf3796f_2 e
example : tests check_9b4c7cf3796f_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
