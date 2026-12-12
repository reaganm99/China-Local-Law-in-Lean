import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第四条（节选）　发展改革、生态环境、住房城乡建设、自然资源、卫生健康、财政、农牧、工业和信息化等相关部门，应当按照职责分工，配合做好地下水保护的有关工作。
依明示要求办理
-/
def check_219fd1f3191a_4 : Rule := ⟨"发展改革、生态环境、住房城乡建设、自然资源、卫生健康、财政、农牧、工业和信息化等相关部门，", .instruction, "按照职责分工", "配合做好地下水保护的有关工作"⟩
theorem rule_219fd1f3191a_4 (e : Evidence) :
    review check_219fd1f3191a_4 e = .missing ↔ gap check_219fd1f3191a_4 e :=
  gap_iff check_219fd1f3191a_4 e
example : tests check_219fd1f3191a_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第七条（节选）　市、区人民政府有关部门应当按照职责分工建立地下水动态监测制度，开展水位、水量、水质、水温等动态监测，
依明示要求办理
-/
def check_219fd1f3191a_7 : Rule := ⟨"市、区人民政府有关部门", .instruction, "按照职责分工建立地下水动态监测制度", "开展水位、水量、水质、水温等动态监测"⟩
theorem rule_219fd1f3191a_7 (e : Evidence) :
    review check_219fd1f3191a_7 e = .missing ↔ gap check_219fd1f3191a_7 e :=
  gap_iff check_219fd1f3191a_7 e
example : tests check_219fd1f3191a_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第六条（节选）　公安、交通运输、自然资源、水务、生态环境、市场监督管理等相关行政管理部门，应当按照各自职责，配合做好城市综合管理相关工作。
依明示要求办理
-/
def check_86381279d0c8_6 : Rule := ⟨"公安、交通运输、自然资源、水务、生态环境、市场监督管理等相关行政管理部门，", .instruction, "按照各自职责", "配合做好城市综合管理相关工作"⟩
theorem rule_86381279d0c8_6 (e : Evidence) :
    review check_86381279d0c8_6 e = .missing ↔ gap check_86381279d0c8_6 e :=
  gap_iff check_86381279d0c8_6 e
example : tests check_86381279d0c8_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第十五条（节选）　市、区人民政府城市综合管理相关部门应当依据城市空间规划，组织编制公共基础设施、公共交通、市政工程管线、城市公共空间环境设施、绿地系统、排水防涝、商业网点等专项规划。
依明示要求办理
-/
def check_86381279d0c8_15 : Rule := ⟨"市、区人民政府城市综合管理相关部门", .instruction, "依据城市空间规划", "组织编制公共基础设施、公共交通、市政工程管线、城市公共空间环境设施、绿地系统、排水防涝、商业网点等专项规划"⟩
theorem rule_86381279d0c8_15 (e : Evidence) :
    review check_86381279d0c8_15 e = .missing ↔ gap check_86381279d0c8_15 e :=
  gap_iff check_86381279d0c8_15 e
example : tests check_86381279d0c8_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第八条（节选）　市、区人民政府及其有关部门应当按照国土空间规划，严格执行相关行业企业布局选址要求，
依明示要求办理
-/
def check_f521d3dd0251_8 : Rule := ⟨"市、区人民政府及其有关部门", .instruction, "按照国土空间规划", "严格执行相关行业企业布局选址要求"⟩
theorem rule_f521d3dd0251_8 (e : Evidence) :
    review check_f521d3dd0251_8 e = .missing ↔ gap check_f521d3dd0251_8 e :=
  gap_iff check_f521d3dd0251_8 e
example : tests check_f521d3dd0251_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第十三条（节选）　建设项目应当按照海勃湾生态涵养区规划和集中式饮用水水源保护区内项目建设的相关要求，严格履行相关的审批手续。
依明示要求办理
-/
def check_c28a15f0abe8_13 : Rule := ⟨"建设项目", .instruction, "按照海勃湾生态涵养区规划和集中式饮用水水源保护区内项目建设的相关要求", "严格履行相关的审批手续"⟩
theorem rule_c28a15f0abe8_13 (e : Evidence) :
    review check_c28a15f0abe8_13 e = .missing ↔ gap check_c28a15f0abe8_13 e :=
  gap_iff check_c28a15f0abe8_13 e
example : tests check_c28a15f0abe8_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第十三条（节选）　市、区人民政府应当根据本行政区域水资源自然禀赋和经济社会发展需要，调整优化产业结构、产业布局和产业规模，
根据实际情况办理
-/
def check_8e3948ef8961_13 : Rule := ⟨"市、区人民政府", .circumstance, "根据本行政区域水资源自然禀赋和经济社会发展需要", "调整优化产业结构、产业布局和产业规模"⟩
theorem rule_8e3948ef8961_13 (e : Evidence) :
    review check_8e3948ef8961_13 e = .missing ↔ gap check_8e3948ef8961_13 e :=
  gap_iff check_8e3948ef8961_13 e
example : tests check_8e3948ef8961_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
