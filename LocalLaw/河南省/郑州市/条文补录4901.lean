import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第五条（节选）　学生监护人应当依法履行监护职责，对学生进行正确的教育、引导和管理，预防和制止学生的不良行为，保障其合法权益不受侵害。学生应当接受学校的安全教育和管理，遵守学校的各项管理规定。
两项义务分句核对
-/
def check_5aca8cfa0025_5 : Rule :=
  ⟨⟨"学生监护人", .must, "依法履行监护职责，对学生进行正确的教育、引导和管理，预防和制止学生的不良行为，保障其合法权益不受侵害"⟩, ⟨"学生", .must, "接受学校的安全教育和管理，遵守学校的各项管理规定"⟩⟩
theorem rule_5aca8cfa0025_5 (e : Evidence) :
    review check_5aca8cfa0025_5 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5aca8cfa0025_5.first = .yes ∧ e.happened true check_5aca8cfa0025_5.first = desired .must) ∧
      (e.applies false check_5aca8cfa0025_5.second = .yes ∧ e.happened false check_5aca8cfa0025_5.second = desired .must) :=
  both_iff check_5aca8cfa0025_5 e
example : tests check_5aca8cfa0025_5 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第四十条（节选）　国家机关、企业事业单位、人民团体、社会组织应当对所属工作人员进行文明素养提升教育。精神文明建设工作机构、各有关行政主管部门应当对教育落实情况进行督促指导。
两项义务分句核对
-/
def check_e743afd45c70_40 : Rule :=
  ⟨⟨"国家机关、企业事业单位、人民团体、社会组织", .must, "对所属工作人员进行文明素养提升教育"⟩, ⟨"精神文明建设工作机构、各有关行政主管部门", .must, "对教育落实情况进行督促指导"⟩⟩
theorem rule_e743afd45c70_40 (e : Evidence) :
    review check_e743afd45c70_40 e = (.satisfied, .satisfied) ↔
      (e.applies true check_e743afd45c70_40.first = .yes ∧ e.happened true check_e743afd45c70_40.first = desired .must) ∧
      (e.applies false check_e743afd45c70_40.second = .yes ∧ e.happened false check_e743afd45c70_40.second = desired .must) :=
  both_iff check_e743afd45c70_40 e
example : tests check_e743afd45c70_40 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
