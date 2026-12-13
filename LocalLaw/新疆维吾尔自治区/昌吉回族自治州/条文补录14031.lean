import LocalLaw.ScopeBoundaries

/- 核对直接适用分支中明示的地域或机关，以及相应事项。各项均取同一案件与版本。
主体列举的关系、事项中的并列成分、共同条件和其他款项的限制由外部核实。
未命中此句不排除其他适用依据，也不能据此确认法规生效或解决规范冲突。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ScopeBoundaries

/- 《昌吉回族自治州优质农产品生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd
原文节选
第二条（节选）　本条例适用于自治州行政区域内从事优质农产品的生产、监督管理等活动。
地域边界与适用事项比对
-/
def check_bc943311556c_2 : Rule :=
  ⟨.area, "自治州行政区域内", "从事优质农产品的生产、监督管理等活动"⟩
theorem rule_bc943311556c_2 (e : Evidence) :
    route check_bc943311556c_2 e = .matches ↔ e.sameVersion = true ∧ gate check_bc943311556c_2 e = .yes ∧
      e.matter check_bc943311556c_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_bc943311556c_2 e
example : tests check_bc943311556c_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第二条（节选）　自治州行政区域内全域旅游的规划引导、产业扶持、服务保障、市场规范等活动，适用本条例。
地域边界与适用事项比对
-/
def check_a4761baa7bf7_2 : Rule :=
  ⟨.area, "自治州行政区域内", "全域旅游的规划引导、产业扶持、服务保障、市场规范等活动"⟩
theorem rule_a4761baa7bf7_2 (e : Evidence) :
    route check_a4761baa7bf7_2 e = .matches ↔ e.sameVersion = true ∧ gate check_a4761baa7bf7_2 e = .yes ∧
      e.matter check_a4761baa7bf7_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_a4761baa7bf7_2 e
example : tests check_a4761baa7bf7_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第二条（节选）　自治州行政区域内城乡人居环境绿化的规划、建设、保护和监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_858cca8d8c7f_2 : Rule :=
  ⟨.area, "自治州行政区域内", "城乡人居环境绿化的规划、建设、保护和监督管理"⟩
theorem rule_858cca8d8c7f_2 (e : Evidence) :
    route check_858cca8d8c7f_2 e = .matches ↔ e.sameVersion = true ∧ gate check_858cca8d8c7f_2 e = .yes ∧
      e.matter check_858cca8d8c7f_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_858cca8d8c7f_2 e
example : tests check_858cca8d8c7f_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《昌吉回族自治州城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a
原文节选
第二条（节选）　自治州行政区域内城乡容貌和环境卫生治理活动，适用本条例。
地域边界与适用事项比对
-/
def check_9c2b5acbd204_2 : Rule :=
  ⟨.area, "自治州行政区域内", "城乡容貌和环境卫生治理活动"⟩
theorem rule_9c2b5acbd204_2 (e : Evidence) :
    route check_9c2b5acbd204_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9c2b5acbd204_2 e = .yes ∧
      e.matter check_9c2b5acbd204_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9c2b5acbd204_2 e
example : tests check_9c2b5acbd204_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《昌吉回族自治州居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7
原文节选
第二条（节选）　自治州行政区域内的居家养老服务及其监督管理，适用本条例。
地域边界与适用事项比对
-/
def check_9e806c429d3f_2 : Rule :=
  ⟨.area, "自治州行政区域内的", "居家养老服务及其监督管理"⟩
theorem rule_9e806c429d3f_2 (e : Evidence) :
    route check_9e806c429d3f_2 e = .matches ↔ e.sameVersion = true ∧ gate check_9e806c429d3f_2 e = .yes ∧
      e.matter check_9e806c429d3f_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_9e806c429d3f_2 e
example : tests check_9e806c429d3f_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第二条（节选）　本条例适用于自治州行政区域内的居民燃气安全管理及其相关活动。
地域边界与适用事项比对
-/
def check_2604c7f7ecb3_2 : Rule :=
  ⟨.area, "自治州行政区域内的", "居民燃气安全管理及其相关活动"⟩
theorem rule_2604c7f7ecb3_2 (e : Evidence) :
    route check_2604c7f7ecb3_2 e = .matches ↔ e.sameVersion = true ∧ gate check_2604c7f7ecb3_2 e = .yes ∧
      e.matter check_2604c7f7ecb3_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_2604c7f7ecb3_2 e
example : tests check_2604c7f7ecb3_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第二条（节选）　自治州行政区域内的平安建设及监督管理活动，适用本条例。
地域边界与适用事项比对
-/
def check_81200a7c2e1b_2 : Rule :=
  ⟨.area, "自治州行政区域内的", "平安建设及监督管理活动"⟩
theorem rule_81200a7c2e1b_2 (e : Evidence) :
    route check_81200a7c2e1b_2 e = .matches ↔ e.sameVersion = true ∧ gate check_81200a7c2e1b_2 e = .yes ∧
      e.matter check_81200a7c2e1b_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_81200a7c2e1b_2 e
example : tests check_81200a7c2e1b_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《昌吉回族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a
原文节选
第二条（节选）　本条例适用于自治州行政区域内的文明行为促进工作及其相关活动。
地域边界与适用事项比对
-/
def check_99fc2cf806ac_2 : Rule :=
  ⟨.area, "自治州行政区域内的", "文明行为促进工作及其相关活动"⟩
theorem rule_99fc2cf806ac_2 (e : Evidence) :
    route check_99fc2cf806ac_2 e = .matches ↔ e.sameVersion = true ∧ gate check_99fc2cf806ac_2 e = .yes ∧
      e.matter check_99fc2cf806ac_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_99fc2cf806ac_2 e
example : tests check_99fc2cf806ac_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
原文节选
第二条（节选）　自治州行政区域内的煤矿安全智能化建设及相关活动，适用本条例。
地域边界与适用事项比对
-/
def check_72517a167d62_2 : Rule :=
  ⟨.area, "自治州行政区域内的", "煤矿安全智能化建设及相关活动"⟩
theorem rule_72517a167d62_2 (e : Evidence) :
    route check_72517a167d62_2 e = .matches ↔ e.sameVersion = true ∧ gate check_72517a167d62_2 e = .yes ∧
      e.matter check_72517a167d62_2.matter = .yes ∧ e.qualifications = .yes :=
  matches_iff check_72517a167d62_2 e
example : tests check_72517a167d62_2 =
    [.matches, .otherVersion, .boundaryFailed, .matches, .pending, .matches, .otherMatter, .pending, .boundaryFailed, .pending] := by rfl

end LocalLaw.Supplement
