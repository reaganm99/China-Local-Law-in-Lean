import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第三十八条（节选）　村容村貌治理应当从实际出发，符合乡村国土空间规划和有关技术标准，保护利用乡土文化，保持乡土风情，保护文物古迹、历史建筑、古树名木，体现地域特色。
主语或事项与履行记录
-/
def check_6b618fdf92f3_38 : Rule :=
  ⟨"村容村貌治理", .subject, "应当从实际出发，符合乡村国土空间规划和有关技术标准，保护利用乡土文化，保持乡土风情，保护文物古迹、历史建筑、古树名木，体现地域特色"⟩
theorem rule_6b618fdf92f3_38 (e : Evidence) :
    review check_6b618fdf92f3_38 e = .supports ↔ e.scope check_6b618fdf92f3_38.lead = .yes ∧
      e.subject check_6b618fdf92f3_38.lead = .yes ∧ frameMatches check_6b618fdf92f3_38 e = .yes ∧ e.excepted = .no ∧
      found check_6b618fdf92f3_38 e true = true ∧ found check_6b618fdf92f3_38 e false = false :=
  support_iff check_6b618fdf92f3_38 e
example : tests check_6b618fdf92f3_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第十九条（节选）　在建设控制地带内进行工程建设，应当确保建设的规模、体量、风格、色调与历史文化遗址的历史风貌相协调。
主语或事项与履行记录
-/
def check_c2bddb678f07_19 : Rule :=
  ⟨"在建设控制地带内进行工程建设，", .subject, "应当确保建设的规模、体量、风格、色调与历史文化遗址的历史风貌相协调"⟩
theorem rule_c2bddb678f07_19 (e : Evidence) :
    review check_c2bddb678f07_19 e = .supports ↔ e.scope check_c2bddb678f07_19.lead = .yes ∧
      e.subject check_c2bddb678f07_19.lead = .yes ∧ frameMatches check_c2bddb678f07_19 e = .yes ∧ e.excepted = .no ∧
      found check_c2bddb678f07_19 e true = true ∧ found check_c2bddb678f07_19 e false = false :=
  support_iff check_c2bddb678f07_19 e
example : tests check_c2bddb678f07_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第三条（节选）　水污染防治应当坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，优先保护饮用水水源，严格控制工业污染、城镇生活污染，防治农业面源污染，加强入河排污口设置和管理，积极推进生态治理工程建设，预防、控制和减少水环境污染和生态破坏。
主语或事项与履行记录
-/
def check_958467b713fd_3 : Rule :=
  ⟨"水污染防治", .subject, "应当坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，优先保护饮用水水源，严格控制工业污染、城镇生活污染，防治农业面源污染，加强入河排污口设置和管理，积极推进生态治理工程建设，预防、控制和减少水环境污染和生态破坏"⟩
theorem rule_958467b713fd_3 (e : Evidence) :
    review check_958467b713fd_3 e = .supports ↔ e.scope check_958467b713fd_3.lead = .yes ∧
      e.subject check_958467b713fd_3.lead = .yes ∧ frameMatches check_958467b713fd_3 e = .yes ∧ e.excepted = .no ∧
      found check_958467b713fd_3 e true = true ∧ found check_958467b713fd_3 e false = false :=
  support_iff check_958467b713fd_3 e
set_option maxRecDepth 4096 in
example : tests check_958467b713fd_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第十一条（节选）　市、县（市、区）人民政府发展和改革主管部门审批政府投资的城市建设项目，应当在建设工程立项、可行性研究等环节，将海绵城市设施建设的必要性及目标、海绵城市建设有关措施及投资估算作为重点审查内容。
主语或事项与履行记录
-/
def check_660871b695af_11 : Rule :=
  ⟨"市、县（市、区）人民政府发展和改革主管部门审批政府投资的城市建设项目，", .subject, "应当在建设工程立项、可行性研究等环节，将海绵城市设施建设的必要性及目标、海绵城市建设有关措施及投资估算作为重点审查内容"⟩
theorem rule_660871b695af_11 (e : Evidence) :
    review check_660871b695af_11 e = .supports ↔ e.scope check_660871b695af_11.lead = .yes ∧
      e.subject check_660871b695af_11.lead = .yes ∧ frameMatches check_660871b695af_11 e = .yes ∧ e.excepted = .no ∧
      found check_660871b695af_11 e true = true ∧ found check_660871b695af_11 e false = false :=
  support_iff check_660871b695af_11 e
example : tests check_660871b695af_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第十二条（节选）　市、县（市、区）人民政府自然资源和规划主管部门应当依据详细规划将海绵城市建设主要指标纳入规划条件。
主语或事项与履行记录
-/
def check_660871b695af_12 : Rule :=
  ⟨"市、县（市、区）人民政府自然资源和规划主管部门", .subject, "应当依据详细规划将海绵城市建设主要指标纳入规划条件"⟩
theorem rule_660871b695af_12 (e : Evidence) :
    review check_660871b695af_12 e = .supports ↔ e.scope check_660871b695af_12.lead = .yes ∧
      e.subject check_660871b695af_12.lead = .yes ∧ frameMatches check_660871b695af_12 e = .yes ∧ e.excepted = .no ∧
      found check_660871b695af_12 e true = true ∧ found check_660871b695af_12 e false = false :=
  support_iff check_660871b695af_12 e
example : tests check_660871b695af_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第十三条（节选）　市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处应当坚持以社会主义核心价值观为引领，传承中华优秀传统文化，弘扬革命文化和社会主义先进文化，开展新时代文明实践活动，推进社区文化建设。
主语或事项与履行记录
-/
def check_e431ec3760cc_13 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处", .subject, "应当坚持以社会主义核心价值观为引领，传承中华优秀传统文化，弘扬革命文化和社会主义先进文化，开展新时代文明实践活动，推进社区文化建设"⟩
theorem rule_e431ec3760cc_13 (e : Evidence) :
    review check_e431ec3760cc_13 e = .supports ↔ e.scope check_e431ec3760cc_13.lead = .yes ∧
      e.subject check_e431ec3760cc_13.lead = .yes ∧ frameMatches check_e431ec3760cc_13 e = .yes ∧ e.excepted = .no ∧
      found check_e431ec3760cc_13 e true = true ∧ found check_e431ec3760cc_13 e false = false :=
  support_iff check_e431ec3760cc_13 e
example : tests check_e431ec3760cc_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
