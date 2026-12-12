import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第三十五条（节选）　学校和学生监护人应当相互配合，加强对学生的精神卫生教育，帮助学生克服心理压力和障碍，防止自伤、自残、他伤事故的发生。学校应当按照规定设立心理咨询室或者配备专（兼）职心理咨询辅导员，开展学生精神卫生咨询辅导。
两项义务分句核对
-/
def check_7833e3d77cd0_35 : Rule :=
  ⟨⟨"学校和学生监护人", .must, "相互配合，加强对学生的精神卫生教育，帮助学生克服心理压力和障碍，防止自伤、自残、他伤事故的发生"⟩, ⟨"学校", .must, "按照规定设立心理咨询室或者配备专（兼）职心理咨询辅导员，开展学生精神卫生咨询辅导"⟩⟩
theorem rule_7833e3d77cd0_35 (e : Evidence) :
    review check_7833e3d77cd0_35 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7833e3d77cd0_35.first = .yes ∧ e.happened true check_7833e3d77cd0_35.first = desired .must) ∧
      (e.applies false check_7833e3d77cd0_35.second = .yes ∧ e.happened false check_7833e3d77cd0_35.second = desired .must) :=
  both_iff check_7833e3d77cd0_35 e
example : tests check_7833e3d77cd0_35 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第九条（节选）　企业和企业经营者应当遵守法律、法规，遵守社会公德、商业道德，诚实守信、公平竞争，履行法定义务，承担社会责任，不得损害国家利益、公共利益以及职工和他人的合法权益。
先义务后禁止分句核对
-/
def check_eea03cf3f952_9 : Rule :=
  ⟨⟨"企业和企业经营者", .must, "遵守法律、法规，遵守社会公德、商业道德，诚实守信、公平竞争，履行法定义务，承担社会责任"⟩, ⟨"企业和企业经营者", .mustNot, "损害国家利益、公共利益以及职工和他人的合法权益"⟩⟩
theorem rule_eea03cf3f952_9 (e : Evidence) :
    review check_eea03cf3f952_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_eea03cf3f952_9.first = .yes ∧ e.happened true check_eea03cf3f952_9.first = desired .must) ∧
      (e.applies false check_eea03cf3f952_9.second = .yes ∧ e.happened false check_eea03cf3f952_9.second = desired .mustNot) :=
  both_iff check_eea03cf3f952_9 e
example : tests check_eea03cf3f952_9 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第四十一条（节选）　市、区人民政府有关部门应当与孝感市、随州市人民政府有关部门建立健全府澴河流域保护执法协作机制，统一执法程序、处罚标准和裁量基准，适时开展联合执法。市、区司法机关应当与孝感市、随州市同级司法机关协同建立健全府澴河流域保护司法工作协作机制，共同预防和惩治破坏流域生态环境的违法犯罪活动。
两项义务分句核对
-/
def check_adeab8e113c9_41 : Rule :=
  ⟨⟨"市、区人民政府有关部门", .must, "与孝感市、随州市人民政府有关部门建立健全府澴河流域保护执法协作机制，统一执法程序、处罚标准和裁量基准，适时开展联合执法"⟩, ⟨"市、区司法机关", .must, "与孝感市、随州市同级司法机关协同建立健全府澴河流域保护司法工作协作机制，共同预防和惩治破坏流域生态环境的违法犯罪活动"⟩⟩
theorem rule_adeab8e113c9_41 (e : Evidence) :
    review check_adeab8e113c9_41 e = (.satisfied, .satisfied) ↔
      (e.applies true check_adeab8e113c9_41.first = .yes ∧ e.happened true check_adeab8e113c9_41.first = desired .must) ∧
      (e.applies false check_adeab8e113c9_41.second = .yes ∧ e.happened false check_adeab8e113c9_41.second = desired .must) :=
  both_iff check_adeab8e113c9_41 e
example : tests check_adeab8e113c9_41 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第十条（节选）　父母或者其他监护人应当依法保证受其监护的适龄未成年人按时入学，接受义务教育，不得迫使或者放任义务教育阶段的未成年人失学、辍学。
先义务后禁止分句核对
-/
def check_486b456528a5_10 : Rule :=
  ⟨⟨"父母或者其他监护人", .must, "依法保证受其监护的适龄未成年人按时入学，接受义务教育"⟩, ⟨"父母或者其他监护人", .mustNot, "迫使或者放任义务教育阶段的未成年人失学、辍学"⟩⟩
theorem rule_486b456528a5_10 (e : Evidence) :
    review check_486b456528a5_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_486b456528a5_10.first = .yes ∧ e.happened true check_486b456528a5_10.first = desired .must) ∧
      (e.applies false check_486b456528a5_10.second = .yes ∧ e.happened false check_486b456528a5_10.second = desired .mustNot) :=
  both_iff check_486b456528a5_10 e
example : tests check_486b456528a5_10 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
