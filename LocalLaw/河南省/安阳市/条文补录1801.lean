import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第十七条（节选）　中小学校、幼儿园应当结合本地自然环境和条件，加强校园文化设施建设，
结合特定情况办理
-/
def check_1854fdbb75aa_17 : Rule := ⟨"中小学校、幼儿园", .consider, "结合本地自然环境和条件", "加强校园文化设施建设"⟩
theorem rule_1854fdbb75aa_17 (e : Evidence) :
    review check_1854fdbb75aa_17 e = .missing ↔ gap check_1854fdbb75aa_17 e :=
  gap_iff check_1854fdbb75aa_17 e
example : tests check_1854fdbb75aa_17 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文节选
第十七条（节选）　林州市、龙安区人民政府应当根据南海泉域水资源保护的实际需要，坚持山水林田湖草沙一体化保护和系统治理，
根据实际情况办理
-/
def check_fb2c2dd231f7_17 : Rule := ⟨"林州市、龙安区人民政府", .circumstance, "根据南海泉域水资源保护的实际需要", "坚持山水林田湖草沙一体化保护和系统治理"⟩
theorem rule_fb2c2dd231f7_17 (e : Evidence) :
    review check_fb2c2dd231f7_17 e = .missing ↔ gap check_fb2c2dd231f7_17 e :=
  gap_iff check_fb2c2dd231f7_17 e
example : tests check_fb2c2dd231f7_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第二十条（节选）　县人民政府应当按照卫河水生态环境保护规划，组织制定本行政区域实施方案，
依明示要求办理
-/
def check_47cf90c40795_20 : Rule := ⟨"县人民政府", .instruction, "按照卫河水生态环境保护规划", "组织制定本行政区域实施方案"⟩
theorem rule_47cf90c40795_20 (e : Evidence) :
    review check_47cf90c40795_20 e = .missing ↔ gap check_47cf90c40795_20 e :=
  gap_iff check_47cf90c40795_20 e
example : tests check_47cf90c40795_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第四十三条（节选）　市、县人民政府水行政主管部门和海河水利委员会及其所属管理机构应当根据职责权限，加强对堤防上已修建的涵闸、泵站和穿堤管道、缆线等建筑物及其设施的管理，
依明示要求办理
-/
def check_47cf90c40795_43 : Rule := ⟨"市、县人民政府水行政主管部门和海河水利委员会及其所属管理机构", .instruction, "根据职责权限", "加强对堤防上已修建的涵闸、泵站和穿堤管道、缆线等建筑物及其设施的管理"⟩
theorem rule_47cf90c40795_43 (e : Evidence) :
    review check_47cf90c40795_43 e = .missing ↔ gap check_47cf90c40795_43 e :=
  gap_iff check_47cf90c40795_43 e
example : tests check_47cf90c40795_43 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第十四条（节选）　市、县（市、区）人民政府应当根据省人民政府煤炭消费总量控制规划和削减目标，制定本行政区域煤炭消费总量控制方案并组织实施，
根据实际情况办理
-/
def check_69e1f0ff1adc_14 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据省人民政府煤炭消费总量控制规划和削减目标", "制定本行政区域煤炭消费总量控制方案并组织实施"⟩
theorem rule_69e1f0ff1adc_14 (e : Evidence) :
    review check_69e1f0ff1adc_14 e = .missing ↔ gap check_69e1f0ff1adc_14 e :=
  gap_iff check_69e1f0ff1adc_14 e
example : tests check_69e1f0ff1adc_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第四十条（节选）　排放大气污染物的重点行业应当按照国家和省、市特殊时段大气污染防治工作要求，实行错峰生产，
依明示要求办理
-/
def check_69e1f0ff1adc_40 : Rule := ⟨"排放大气污染物的重点行业", .instruction, "按照国家和省、市特殊时段大气污染防治工作要求", "实行错峰生产"⟩
theorem rule_69e1f0ff1adc_40 (e : Evidence) :
    review check_69e1f0ff1adc_40 e = .missing ↔ gap check_69e1f0ff1adc_40 e :=
  gap_iff check_69e1f0ff1adc_40 e
example : tests check_69e1f0ff1adc_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第四条（节选）　各级人民政府应当根据经济社会发展和消防工作需要，合理规划建设消防站；
根据实际情况办理
-/
def check_ed58b16a7439_4 : Rule := ⟨"各级人民政府", .circumstance, "根据经济社会发展和消防工作需要", "合理规划建设消防站"⟩
theorem rule_ed58b16a7439_4 (e : Evidence) :
    review check_ed58b16a7439_4 e = .missing ↔ gap check_ed58b16a7439_4 e :=
  gap_iff check_ed58b16a7439_4 e
example : tests check_ed58b16a7439_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第十条（节选）　市、县（市、区）人民政府应当按照国家一体化在线政务服务平台建设要求，建设规范化、标准化、集约化在线政务服务平台，
依明示要求办理
-/
def check_d835a1b409e5_10 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照国家一体化在线政务服务平台建设要求", "建设规范化、标准化、集约化在线政务服务平台"⟩
theorem rule_d835a1b409e5_10 (e : Evidence) :
    review check_d835a1b409e5_10 e = .missing ↔ gap check_d835a1b409e5_10 e :=
  gap_iff check_d835a1b409e5_10 e
example : tests check_d835a1b409e5_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第十条（节选）　城市新建区域海绵城市建设应当按照海绵城市建设专项规划和建设要求，进行连片建设和全过程管控。
依明示要求办理
-/
def check_91f45789c93e_10 : Rule := ⟨"城市新建区域海绵城市建设", .instruction, "按照海绵城市建设专项规划和建设要求", "进行连片建设和全过程管控"⟩
theorem rule_91f45789c93e_10 (e : Evidence) :
    review check_91f45789c93e_10 e = .missing ↔ gap check_91f45789c93e_10 e :=
  gap_iff check_91f45789c93e_10 e
example : tests check_91f45789c93e_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
