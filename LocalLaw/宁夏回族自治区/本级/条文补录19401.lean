import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第十七条（节选）　本条例所称国土空间总体规划，是指对本行政区域内国土空间保护、开发、利用、修复作出的总体部署和统筹安排，是国土空间详细规划、国土空间相关专项规划编制以及国土空间用途管制的基本依据。
条内完整释义与用语一致性
-/
def check_2621b1950e60_17 : Rule :=
  ⟨"国土空间总体规划", "对本行政区域内国土空间保护、开发、利用、修复作出的总体部署和统筹安排，是国土空间详细规划、国土空间相关专项规划编制以及国土空间用途管制的基本依据"⟩
theorem rule_2621b1950e60_17 (e : Review) :
    assess check_2621b1950e60_17 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2621b1950e60_17.term = .yes ∧
      ((e.description check_2621b1950e60_17.meaning = .yes ∧ e.usage check_2621b1950e60_17.term = .no) ∨
       (e.description check_2621b1950e60_17.meaning = .no ∧ e.usage check_2621b1950e60_17.term = .yes)) :=
  conflict_iff check_2621b1950e60_17 e
example : tests check_2621b1950e60_17 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第二十条（节选）　本条例所称国土空间详细规划，是指对具体地块用途和开发建设强度等作出的实施性安排，是开展国土空间开发保护活动、实施国土空间用途管制、核发城乡建设项目规划许可、进行各项建设等的依据。
条内完整释义与用语一致性
-/
def check_2621b1950e60_20 : Rule :=
  ⟨"国土空间详细规划", "对具体地块用途和开发建设强度等作出的实施性安排，是开展国土空间开发保护活动、实施国土空间用途管制、核发城乡建设项目规划许可、进行各项建设等的依据"⟩
theorem rule_2621b1950e60_20 (e : Review) :
    assess check_2621b1950e60_20 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2621b1950e60_20.term = .yes ∧
      ((e.description check_2621b1950e60_20.meaning = .yes ∧ e.usage check_2621b1950e60_20.term = .no) ∨
       (e.description check_2621b1950e60_20.meaning = .no ∧ e.usage check_2621b1950e60_20.term = .yes)) :=
  conflict_iff check_2621b1950e60_20 e
example : tests check_2621b1950e60_20 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第四十七条（节选）　本条例所称承储主体包括承担储备粮储备任务的企业、事业单位等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1fdda9137c3d_47 : Rule := ⟨"承储主体", "承担储备粮储备任务的企业、事业单位等"⟩
def included_1fdda9137c3d_47 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1fdda9137c3d_47.term = .yes ∧
  r.description check_1fdda9137c3d_47.meaning = .yes
theorem rule_1fdda9137c3d_47 (r : Review) (h : included_1fdda9137c3d_47 r) :
    assess check_1fdda9137c3d_47 r = .conflict ↔ r.usage check_1fdda9137c3d_47.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1fdda9137c3d_47 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1fdda9137c3d_47 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第十一条（节选）　综合督导是指教育督导机构对被督导单位的教育工作进行全面的监督、检查、评估、指导。
条内完整释义与用语一致性
-/
def check_333fa1257d65_11 : Rule :=
  ⟨"综合督导", "教育督导机构对被督导单位的教育工作进行全面的监督、检查、评估、指导"⟩
theorem rule_333fa1257d65_11 (e : Review) :
    assess check_333fa1257d65_11 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_333fa1257d65_11.term = .yes ∧
      ((e.description check_333fa1257d65_11.meaning = .yes ∧ e.usage check_333fa1257d65_11.term = .no) ∨
       (e.description check_333fa1257d65_11.meaning = .no ∧ e.usage check_333fa1257d65_11.term = .yes)) :=
  conflict_iff check_333fa1257d65_11 e
example : tests check_333fa1257d65_11 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第二条（节选）　本条例所称科学技术协会（以下简称科协），包括自治区、市（地区）、县（市、区）科协及企业、事业单位、乡（镇）、街道建立的科协基层组织。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ae48ca3e0447_2 : Rule := ⟨"科学技术协会（以下简称科协）", "自治区、市（地区）、县（市、区）科协及企业、事业单位、乡（镇）、街道建立的科协基层组织"⟩
def included_ae48ca3e0447_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ae48ca3e0447_2.term = .yes ∧
  r.description check_ae48ca3e0447_2.meaning = .yes
theorem rule_ae48ca3e0447_2 (r : Review) (h : included_ae48ca3e0447_2 r) :
    assess check_ae48ca3e0447_2 r = .conflict ↔ r.usage check_ae48ca3e0447_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ae48ca3e0447_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ae48ca3e0447_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
