import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《信阳市信阳毛尖茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c
原文节选
第十六条（节选）　信阳毛尖防伪溯源专用标识使用人应当按照规定，规范使用信阳毛尖防伪溯源专用标识，
依明示要求办理
-/
def check_c7aa218003b2_16 : Rule := ⟨"信阳毛尖防伪溯源专用标识使用人", .instruction, "按照规定", "规范使用信阳毛尖防伪溯源专用标识"⟩
theorem rule_c7aa218003b2_16 (e : Evidence) :
    review check_c7aa218003b2_16 e = .missing ↔ gap check_c7aa218003b2_16 e :=
  gap_iff check_c7aa218003b2_16 e
example : tests check_c7aa218003b2_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第十条（节选）　市、县自然资源和规划部门应当按照停车场专项规划和年度建设计划，安排停车场建设用地，
依明示要求办理
-/
def check_878f8b2750ab_10 : Rule := ⟨"市、县自然资源和规划部门", .instruction, "按照停车场专项规划和年度建设计划", "安排停车场建设用地"⟩
theorem rule_878f8b2750ab_10 (e : Evidence) :
    review check_878f8b2750ab_10 e = .missing ↔ gap check_878f8b2750ab_10 e :=
  gap_iff check_878f8b2750ab_10 e
example : tests check_878f8b2750ab_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第六条（节选）　市、县（区）人民政府市容环境卫生行政主管部门应当根据市容和环境卫生事业发展需要，组织编制市容和环境卫生事业发展规划。
根据实际情况办理
-/
def check_e96b4b3ef705_6 : Rule := ⟨"市、县（区）人民政府市容环境卫生行政主管部门", .circumstance, "根据市容和环境卫生事业发展需要", "组织编制市容和环境卫生事业发展规划"⟩
theorem rule_e96b4b3ef705_6 (e : Evidence) :
    review check_e96b4b3ef705_6 e = .missing ↔ gap check_e96b4b3ef705_6 e :=
  gap_iff check_e96b4b3ef705_6 e
example : tests check_e96b4b3ef705_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第十条（节选）　市、县、区排水主管部门应当依据本行政区域排水规划，编制排水设施排查与检测方案，
依明示要求办理
-/
def check_667813961dc9_10 : Rule := ⟨"市、县、区排水主管部门", .instruction, "依据本行政区域排水规划", "编制排水设施排查与检测方案"⟩
theorem rule_667813961dc9_10 (e : Evidence) :
    review check_667813961dc9_10 e = .missing ↔ gap check_667813961dc9_10 e :=
  gap_iff check_667813961dc9_10 e
example : tests check_667813961dc9_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第十二条（节选）　新建、改建、扩建的建设项目应当按照海绵城市建设和防洪排涝相关要求，采取雨水滞蓄、利用、渗排、净化一体化等源头减排控流措施，
依明示要求办理
-/
def check_667813961dc9_12 : Rule := ⟨"新建、改建、扩建的建设项目", .instruction, "按照海绵城市建设和防洪排涝相关要求", "采取雨水滞蓄、利用、渗排、净化一体化等源头减排控流措施"⟩
theorem rule_667813961dc9_12 (e : Evidence) :
    review check_667813961dc9_12 e = .missing ↔ gap check_667813961dc9_12 e :=
  gap_iff check_667813961dc9_12 e
example : tests check_667813961dc9_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《信阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f
原文节选
第二十二条（节选）　在暴雨预警信号发布时，排水主管部门和水利部门应当按照应急预案要求，做好河道预排工作，
依明示要求办理
-/
def check_667813961dc9_22 : Rule := ⟨"在暴雨预警信号发布时，排水主管部门和水利部门", .instruction, "按照应急预案要求", "做好河道预排工作"⟩
theorem rule_667813961dc9_22 (e : Evidence) :
    review check_667813961dc9_22 e = .missing ↔ gap check_667813961dc9_22 e :=
  gap_iff check_667813961dc9_22 e
example : tests check_667813961dc9_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《信阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9
原文节选
第十九条（节选）　市城市绿化行政主管部门应当根据本地自然地理气候条件，科学制定、定期公布全市城市绿化适用树种名录，
根据实际情况办理
-/
def check_413eaeab29a8_19 : Rule := ⟨"市城市绿化行政主管部门", .circumstance, "根据本地自然地理气候条件", "科学制定、定期公布全市城市绿化适用树种名录"⟩
theorem rule_413eaeab29a8_19 (e : Evidence) :
    review check_413eaeab29a8_19 e = .missing ↔ gap check_413eaeab29a8_19 e :=
  gap_iff check_413eaeab29a8_19 e
example : tests check_413eaeab29a8_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第十条（节选）　编制、修订和实施国土空间总体规划，应当按照有利于大气污染物扩散的基本要求，合理安排城乡建设用地和空间布局，
依明示要求办理
-/
def check_ea33ca1693db_10 : Rule := ⟨"编制、修订和实施国土空间总体规划，", .instruction, "按照有利于大气污染物扩散的基本要求", "合理安排城乡建设用地和空间布局"⟩
theorem rule_ea33ca1693db_10 (e : Evidence) :
    review check_ea33ca1693db_10 e = .missing ↔ gap check_ea33ca1693db_10 e :=
  gap_iff check_ea33ca1693db_10 e
example : tests check_ea33ca1693db_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《信阳市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9
原文节选
第十六条（节选）　市、县（区）人民政府应当根据红色资源保护利用的需要，设立红色资源保护专项资金。
根据实际情况办理
-/
def check_9d14e8868137_16 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据红色资源保护利用的需要", "设立红色资源保护专项资金"⟩
theorem rule_9d14e8868137_16 (e : Evidence) :
    review check_9d14e8868137_16 e = .missing ↔ gap check_9d14e8868137_16 e :=
  gap_iff check_9d14e8868137_16 e
example : tests check_9d14e8868137_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第十二条（节选）　市、县人民政府应当根据饮用水水源保护的需要，加强汇水区域内水源涵养林和湿地的保护与管理，
根据实际情况办理
-/
def check_d080b10cadfd_12 : Rule := ⟨"市、县人民政府", .circumstance, "根据饮用水水源保护的需要", "加强汇水区域内水源涵养林和湿地的保护与管理"⟩
theorem rule_d080b10cadfd_12 (e : Evidence) :
    review check_d080b10cadfd_12 e = .missing ↔ gap check_d080b10cadfd_12 e :=
  gap_iff check_d080b10cadfd_12 e
example : tests check_d080b10cadfd_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
