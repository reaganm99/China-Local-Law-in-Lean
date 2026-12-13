import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第十九条（节选）　司法行政部门负责指导人民调解工作，
分工和事项分别核对
-/
def check_e8c1c5396bf2_19 : Rule :=
  ⟨"司法行政部门", "", .responsible, none, "指导人民调解工作"⟩
theorem rule_e8c1c5396bf2_19 (e : Evidence) :
    review check_e8c1c5396bf2_19 e = .matched ↔ confirmed check_e8c1c5396bf2_19 e :=
  matched_iff check_e8c1c5396bf2_19 e
example : tests check_e8c1c5396bf2_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第十六条（节选）　住房和城乡建设部门负责对学校工程建设过程实施监督管理，
分工和事项分别核对
-/
def check_e731cc5329d4_16 : Rule :=
  ⟨"住房和城乡建设部门", "", .responsible, none, "对学校工程建设过程实施监督管理"⟩
theorem rule_e731cc5329d4_16 (e : Evidence) :
    review check_e731cc5329d4_16 e = .matched ↔ confirmed check_e731cc5329d4_16 e :=
  matched_iff check_e731cc5329d4_16 e
example : tests check_e731cc5329d4_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第二十六条（节选）　征集地的县级以上人民政府征兵办公室统一组织征兵体格检查，
分工和事项分别核对
-/
def check_e6db9c955604_26 : Rule :=
  ⟨"征集地的县级以上人民政府征兵办公室", "统一", .organize, none, "征兵体格检查"⟩
theorem rule_e6db9c955604_26 (e : Evidence) :
    review check_e6db9c955604_26 e = .matched ↔ confirmed check_e6db9c955604_26 e :=
  matched_iff check_e6db9c955604_26 e
example : tests check_e6db9c955604_26 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第四条（节选）　县级以上精神文明建设委员会的办事机构具体负责本行政区域内文明行为促进工作的规划指导、任务协调和督导检查。
分工和明示地域核对
-/
def check_011995cd4a72_4 : Rule :=
  ⟨"县级以上精神文明建设委员会的办事机构", "具体", .responsible, (some "本行政区域内"), "文明行为促进工作的规划指导、任务协调和督导检查"⟩
theorem rule_011995cd4a72_4 (e : Evidence) :
    review check_011995cd4a72_4 e = .matched ↔ confirmed check_011995cd4a72_4 e :=
  matched_iff check_011995cd4a72_4 e
example : tests check_011995cd4a72_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第五条（节选）　各级人民政府组织村民委员会选举所需经费，
分工和事项分别核对
-/
def check_861609c9625e_5 : Rule :=
  ⟨"各级人民政府", "", .organize, none, "村民委员会选举所需经费"⟩
theorem rule_861609c9625e_5 (e : Evidence) :
    review check_861609c9625e_5 e = .matched ↔ confirmed check_861609c9625e_5 e :=
  matched_iff check_861609c9625e_5 e
example : tests check_861609c9625e_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
