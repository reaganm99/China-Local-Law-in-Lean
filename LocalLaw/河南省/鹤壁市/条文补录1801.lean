import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第十三条（节选）　市、县、区人民政府应当按照减量化、无害化、资源化原则，科学推进符合农村特点和村（居）民习惯、简便易行的农村生活垃圾治理模式，
依明示要求办理
-/
def check_7695cffe7983_13 : Rule := ⟨"市、县、区人民政府", .instruction, "按照减量化、无害化、资源化原则", "科学推进符合农村特点和村（居）民习惯、简便易行的农村生活垃圾治理模式"⟩
theorem rule_7695cffe7983_13 (e : Evidence) :
    review check_7695cffe7983_13 e = .missing ↔ gap check_7695cffe7983_13 e :=
  gap_iff check_7695cffe7983_13 e
example : tests check_7695cffe7983_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第二十四条（节选）　市、卫河流域县级人民政府应当按照卫河流域水生态环境保护规划，制定卫河流域农村生活污水治理专项规划。
依明示要求办理
-/
def check_856b8d6d6417_24 : Rule := ⟨"市、卫河流域县级人民政府", .instruction, "按照卫河流域水生态环境保护规划", "制定卫河流域农村生活污水治理专项规划"⟩
theorem rule_856b8d6d6417_24 (e : Evidence) :
    review check_856b8d6d6417_24 e = .missing ↔ gap check_856b8d6d6417_24 e :=
  gap_iff check_856b8d6d6417_24 e
example : tests check_856b8d6d6417_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第八条（节选）　市、县（区）人民政府应当按照分级负责的原则，组织水行政主管部门等编制地下水监测站网建设规划，
依明示要求办理
-/
def check_dbaa281283b3_8 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照分级负责的原则", "组织水行政主管部门等编制地下水监测站网建设规划"⟩
theorem rule_dbaa281283b3_8 (e : Evidence) :
    review check_dbaa281283b3_8 e = .missing ↔ gap check_dbaa281283b3_8 e :=
  gap_iff check_dbaa281283b3_8 e
example : tests check_dbaa281283b3_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第八条（节选）　新建、改建、扩建建设项目应当按照国家有关规定，配套建设城市生活垃圾分类收集设施。
依明示要求办理
-/
def check_2c08dbbbb647_8 : Rule := ⟨"新建、改建、扩建建设项目", .instruction, "按照国家有关规定", "配套建设城市生活垃圾分类收集设施"⟩
theorem rule_2c08dbbbb647_8 (e : Evidence) :
    review check_2c08dbbbb647_8 e = .missing ↔ gap check_2c08dbbbb647_8 e :=
  gap_iff check_2c08dbbbb647_8 e
example : tests check_2c08dbbbb647_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第十条（节选）　编制、修订和实施城乡规划，应当按照有利于大气污染物扩散的基本要求，合理安排城乡建设用地和空间布局，
依明示要求办理
-/
def check_1b642e31db52_10 : Rule := ⟨"编制、修订和实施城乡规划，", .instruction, "按照有利于大气污染物扩散的基本要求", "合理安排城乡建设用地和空间布局"⟩
theorem rule_1b642e31db52_10 (e : Evidence) :
    review check_1b642e31db52_10 e = .missing ↔ gap check_1b642e31db52_10 e :=
  gap_iff check_1b642e31db52_10 e
example : tests check_1b642e31db52_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第七条（节选）　养老服务设施专项规划应当按照就近便利、相对集中、医养康养结合的原则，合理确定居家社区养老服务设施种类、数量、布局以及规模。
依明示要求办理
-/
def check_cf4b205d10d3_7 : Rule := ⟨"养老服务设施专项规划", .instruction, "按照就近便利、相对集中、医养康养结合的原则", "合理确定居家社区养老服务设施种类、数量、布局以及规模"⟩
theorem rule_cf4b205d10d3_7 (e : Evidence) :
    review check_cf4b205d10d3_7 e = .missing ↔ gap check_cf4b205d10d3_7 e :=
  gap_iff check_cf4b205d10d3_7 e
example : tests check_cf4b205d10d3_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第十七条（节选）　市、县（区）人民政府应当按照城乡统筹、合理布局的原则，设立再生资源回收网点和交易市场，
依明示要求办理
-/
def check_815670e9a2aa_17 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照城乡统筹、合理布局的原则", "设立再生资源回收网点和交易市场"⟩
theorem rule_815670e9a2aa_17 (e : Evidence) :
    review check_815670e9a2aa_17 e = .missing ↔ gap check_815670e9a2aa_17 e :=
  gap_iff check_815670e9a2aa_17 e
example : tests check_815670e9a2aa_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第十二条（节选）　市人民政府有关部门、县（区）人民政府应当依据淇河综合规划，依法编制淇河地表水饮用水源地、湿地公园、生态修复、水产种质资源保护、泉域保护、历史文化遗产保护、产业发展等专业规划，
依明示要求办理
-/
def check_b57c8a14ed80_12 : Rule := ⟨"市人民政府有关部门、县（区）人民政府", .instruction, "依据淇河综合规划", "依法编制淇河地表水饮用水源地、湿地公园、生态修复、水产种质资源保护、泉域保护、历史文化遗产保护、产业发展等专业规划"⟩
theorem rule_b57c8a14ed80_12 (e : Evidence) :
    review check_b57c8a14ed80_12 e = .missing ↔ gap check_b57c8a14ed80_12 e :=
  gap_iff check_b57c8a14ed80_12 e
example : tests check_b57c8a14ed80_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
