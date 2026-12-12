import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文节选
第四条（节选）　科技、发展和改革、财政、人事、工商、质量技术监督等行政管理部门，应当按照各自职责，协同做好专利保护与促进工作。
依明示要求办理
-/
def check_d30c9db2523d_4 : Rule := ⟨"科技、发展和改革、财政、人事、工商、质量技术监督等行政管理部门，", .instruction, "按照各自职责", "协同做好专利保护与促进工作"⟩
theorem rule_d30c9db2523d_4 (e : Evidence) :
    review check_d30c9db2523d_4 e = .missing ↔ gap check_d30c9db2523d_4 e :=
  gap_iff check_d30c9db2523d_4 e
example : tests check_d30c9db2523d_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第十二条（节选）　市、县（市、区）住房和城乡建设主管部门应当按照公开、公平、公正的原则，依法确定住宅专项维修资金专户管理银行，
依明示要求办理
-/
def check_a7b399073dfb_12 : Rule := ⟨"市、县（市、区）住房和城乡建设主管部门", .instruction, "按照公开、公平、公正的原则", "依法确定住宅专项维修资金专户管理银行"⟩
theorem rule_a7b399073dfb_12 (e : Evidence) :
    review check_a7b399073dfb_12 e = .missing ↔ gap check_a7b399073dfb_12 e :=
  gap_iff check_a7b399073dfb_12 e
example : tests check_a7b399073dfb_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第六条（节选）　文化和旅游、财政、教育、商务、市场监督管理、人力资源和社会保障等有关行政主管部门应当按照职责分工，共同做好寿山石雕刻技艺保护工作。
依明示要求办理
-/
def check_23bec4089733_6 : Rule := ⟨"文化和旅游、财政、教育、商务、市场监督管理、人力资源和社会保障等有关行政主管部门", .instruction, "按照职责分工", "共同做好寿山石雕刻技艺保护工作"⟩
theorem rule_23bec4089733_6 (e : Evidence) :
    review check_23bec4089733_6 e = .missing ↔ gap check_23bec4089733_6 e :=
  gap_iff check_23bec4089733_6 e
example : tests check_23bec4089733_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第四条（节选）　卫生、市容、工商管理、土地、文化、宗教、公安、监察等行政部门，应当按照各自职责，协同做好殡葬管理工作。
依明示要求办理
-/
def check_76ae26ece708_4 : Rule := ⟨"卫生、市容、工商管理、土地、文化、宗教、公安、监察等行政部门，", .instruction, "按照各自职责", "协同做好殡葬管理工作"⟩
theorem rule_76ae26ece708_4 (e : Evidence) :
    review check_76ae26ece708_4 e = .missing ↔ gap check_76ae26ece708_4 e :=
  gap_iff check_76ae26ece708_4 e
example : tests check_76ae26ece708_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第十四条（节选）　编制湿地保护规划应当根据湿地分布、保护范围、类型、生态功能和水资源、野生生物资源、土地利用状况等实际，明确湿地保护的目标任务、总体布局、湿地面积总量管控、保护修复重点和保障措施等内容，
根据实际情况办理
-/
def check_39f63e2f1184_14 : Rule := ⟨"编制湿地保护规划", .circumstance, "根据湿地分布、保护范围、类型、生态功能和水资源、野生生物资源、土地利用状况等实际", "明确湿地保护的目标任务、总体布局、湿地面积总量管控、保护修复重点和保障措施等内容"⟩
theorem rule_39f63e2f1184_14 (e : Evidence) :
    review check_39f63e2f1184_14 e = .missing ↔ gap check_39f63e2f1184_14 e :=
  gap_iff check_39f63e2f1184_14 e
example : tests check_39f63e2f1184_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第二十二条（节选）　市总工会、市劳动局、市工商行政管理局等应当按照职责分工，共同保证本规定的实施。
依明示要求办理
-/
def check_5fb2c26f7de6_22 : Rule := ⟨"市总工会、市劳动局、市工商行政管理局等", .instruction, "按照职责分工", "共同保证本规定的实施"⟩
theorem rule_5fb2c26f7de6_22 (e : Evidence) :
    review check_5fb2c26f7de6_22 e = .missing ↔ gap check_5fb2c26f7de6_22 e :=
  gap_iff check_5fb2c26f7de6_22 e
example : tests check_5fb2c26f7de6_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第六条（节选）　文化和旅游、财政、教育、人力资源和社会保障、市场监督管理、商务等有关行政主管部门和国有资产管理部门应当按照职责分工，共同做好脱胎漆器技艺保护工作。
依明示要求办理
-/
def check_2ad1c08051fc_6 : Rule := ⟨"文化和旅游、财政、教育、人力资源和社会保障、市场监督管理、商务等有关行政主管部门和国有资产管理部门", .instruction, "按照职责分工", "共同做好脱胎漆器技艺保护工作"⟩
theorem rule_2ad1c08051fc_6 (e : Evidence) :
    review check_2ad1c08051fc_6 e = .missing ↔ gap check_2ad1c08051fc_6 e :=
  gap_iff check_2ad1c08051fc_6 e
example : tests check_2ad1c08051fc_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第七条（节选）　文化和旅游、财政、教育、商务、人力资源和社会保障等有关行政主管部门应当按照职责分工，共同做好软木画技艺保护工作。
依明示要求办理
-/
def check_458bcebead27_7 : Rule := ⟨"文化和旅游、财政、教育、商务、人力资源和社会保障等有关行政主管部门", .instruction, "按照职责分工", "共同做好软木画技艺保护工作"⟩
theorem rule_458bcebead27_7 (e : Evidence) :
    review check_458bcebead27_7 e = .missing ↔ gap check_458bcebead27_7 e :=
  gap_iff check_458bcebead27_7 e
example : tests check_458bcebead27_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第六条（节选）　文化、财政、教育、旅游、人力资源、市场监督等行政主管部门应当按照职责分工，共同做好闽菜技艺文化保护工作。
依明示要求办理
-/
def check_00618cc66b09_6 : Rule := ⟨"文化、财政、教育、旅游、人力资源、市场监督等行政主管部门", .instruction, "按照职责分工", "共同做好闽菜技艺文化保护工作"⟩
theorem rule_00618cc66b09_6 (e : Evidence) :
    review check_00618cc66b09_6 e = .missing ↔ gap check_00618cc66b09_6 e :=
  gap_iff check_00618cc66b09_6 e
example : tests check_00618cc66b09_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第六条（节选）　市、县(市、区)人民政府应当根据本行政区域的自然条件、土地利用规划和食用农产品的生长特点，建立具有一定规模的无公害、绿色、有机食用农产品生产示范基地，
根据实际情况办理
-/
def check_f6bc89bb9f93_6 : Rule := ⟨"市、县(市、区)人民政府", .circumstance, "根据本行政区域的自然条件、土地利用规划和食用农产品的生长特点", "建立具有一定规模的无公害、绿色、有机食用农产品生产示范基地"⟩
theorem rule_f6bc89bb9f93_6 (e : Evidence) :
    review check_f6bc89bb9f93_6 e = .missing ↔ gap check_f6bc89bb9f93_6 e :=
  gap_iff check_f6bc89bb9f93_6 e
example : tests check_f6bc89bb9f93_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
