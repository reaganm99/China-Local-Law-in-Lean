import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第十一条（节选）　市场开办者应当按照国家和省的有关规定，健全并落实农贸市场生产安全、食品安全、消防安全、环境卫生、突发事件应急处置等管理制度，
依明示要求办理
-/
def check_c6dcdc1f69a7_11 : Rule := ⟨"市场开办者", .instruction, "按照国家和省的有关规定", "健全并落实农贸市场生产安全、食品安全、消防安全、环境卫生、突发事件应急处置等管理制度"⟩
theorem rule_c6dcdc1f69a7_11 (e : Evidence) :
    review check_c6dcdc1f69a7_11 e = .missing ↔ gap check_c6dcdc1f69a7_11 e :=
  gap_iff check_c6dcdc1f69a7_11 e
example : tests check_c6dcdc1f69a7_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第二十六条（节选）　市场监督管理部门应当按照国家和省的有关规定，实施农贸市场、生鲜门店食品销售风险分级管理，
依明示要求办理
-/
def check_c6dcdc1f69a7_26 : Rule := ⟨"市场监督管理部门", .instruction, "按照国家和省的有关规定", "实施农贸市场、生鲜门店食品销售风险分级管理"⟩
theorem rule_c6dcdc1f69a7_26 (e : Evidence) :
    review check_c6dcdc1f69a7_26 e = .missing ↔ gap check_c6dcdc1f69a7_26 e :=
  gap_iff check_c6dcdc1f69a7_26 e
example : tests check_c6dcdc1f69a7_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第十八条（节选）　市、区县人民政府应当根据人口老龄化程度、经济社会发展水平和养老服务需求供给状况，制定发布并动态调整基本养老服务清单，
根据实际情况办理
-/
def check_0f1d40b64078_18 : Rule := ⟨"市、区县人民政府", .circumstance, "根据人口老龄化程度、经济社会发展水平和养老服务需求供给状况", "制定发布并动态调整基本养老服务清单"⟩
theorem rule_0f1d40b64078_18 (e : Evidence) :
    review check_0f1d40b64078_18 e = .missing ↔ gap check_0f1d40b64078_18 e :=
  gap_iff check_0f1d40b64078_18 e
example : tests check_0f1d40b64078_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第五条（节选）　市、区县人民政府公安、民政、自然资源和规划、住房和城乡建设、生态环境、农业农村、交通运输、卫生健康、文化广电旅游、市场监管、综合行政执法、应急管理、财政等有关部门应当按照各自法定职责，共同做好法治乡村建设相关工作。
依明示要求办理
-/
def check_595fdbf562f6_5 : Rule := ⟨"市、区县人民政府公安、民政、自然资源和规划、住房和城乡建设、生态环境、农业农村、交通运输、卫生健康、文化广电旅游、市场监管、综合行政执法、应急管理、财政等有关部门", .instruction, "按照各自法定职责", "共同做好法治乡村建设相关工作"⟩
theorem rule_595fdbf562f6_5 (e : Evidence) :
    review check_595fdbf562f6_5 e = .missing ↔ gap check_595fdbf562f6_5 e :=
  gap_iff check_595fdbf562f6_5 e
example : tests check_595fdbf562f6_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第十四条（节选）　市、区县人民政府应当按照区域生态环境容量、生态环境质量改善和排污总量控制要求，优化调整产业空间布局和供热、交通等基础设施布局，
依明示要求办理
-/
def check_8e345b48dcf6_14 : Rule := ⟨"市、区县人民政府", .instruction, "按照区域生态环境容量、生态环境质量改善和排污总量控制要求", "优化调整产业空间布局和供热、交通等基础设施布局"⟩
theorem rule_8e345b48dcf6_14 (e : Evidence) :
    review check_8e345b48dcf6_14 e = .missing ↔ gap check_8e345b48dcf6_14 e :=
  gap_iff check_8e345b48dcf6_14 e
example : tests check_8e345b48dcf6_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第二十条（节选）　发展和改革、经济和信息化、商务等部门应当按照各自职责，构建废旧物资循环利用体系，
依明示要求办理
-/
def check_8e345b48dcf6_20 : Rule := ⟨"发展和改革、经济和信息化、商务等部门", .instruction, "按照各自职责", "构建废旧物资循环利用体系"⟩
theorem rule_8e345b48dcf6_20 (e : Evidence) :
    review check_8e345b48dcf6_20 e = .missing ↔ gap check_8e345b48dcf6_20 e :=
  gap_iff check_8e345b48dcf6_20 e
example : tests check_8e345b48dcf6_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第二十六条（节选）　市、区县人民政府应当按照国家和省有关要求，做好辖区内自然资源的统一确权登记工作。
依明示要求办理
-/
def check_8e345b48dcf6_26 : Rule := ⟨"市、区县人民政府", .instruction, "按照国家和省有关要求", "做好辖区内自然资源的统一确权登记工作"⟩
theorem rule_8e345b48dcf6_26 (e : Evidence) :
    review check_8e345b48dcf6_26 e = .missing ↔ gap check_8e345b48dcf6_26 e :=
  gap_iff check_8e345b48dcf6_26 e
example : tests check_8e345b48dcf6_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第四十三条（节选）　住房和城乡建设主管部门应当根据需要，建立分区域亮度管理制度，
根据实际情况办理
-/
def check_8e345b48dcf6_43 : Rule := ⟨"住房和城乡建设主管部门", .circumstance, "根据需要", "建立分区域亮度管理制度"⟩
theorem rule_8e345b48dcf6_43 (e : Evidence) :
    review check_8e345b48dcf6_43 e = .missing ↔ gap check_8e345b48dcf6_43 e :=
  gap_iff check_8e345b48dcf6_43 e
example : tests check_8e345b48dcf6_43 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第五十条（节选）　市、区县人民政府应当按照国家和省有关规定，推行用能权、用水权、排污权、碳排放权等交易制度，
依明示要求办理
-/
def check_8e345b48dcf6_50 : Rule := ⟨"市、区县人民政府", .instruction, "按照国家和省有关规定", "推行用能权、用水权、排污权、碳排放权等交易制度"⟩
theorem rule_8e345b48dcf6_50 (e : Evidence) :
    review check_8e345b48dcf6_50 e = .missing ↔ gap check_8e345b48dcf6_50 e :=
  gap_iff check_8e345b48dcf6_50 e
example : tests check_8e345b48dcf6_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第五条（节选）　科技、公安、财政、人力资源和社会保障、自然资源和规划、住房和城乡建设、水利、商务、文化广电旅游、应急管理、市场监督管理、数据、区域合作、海关、金融、电力等部门和机构应当按照各自职责，做好绿色航运相关工作。
依明示要求办理
-/
def check_52f1fd04151d_5 : Rule := ⟨"科技、公安、财政、人力资源和社会保障、自然资源和规划、住房和城乡建设、水利、商务、文化广电旅游、应急管理、市场监督管理、数据、区域合作、海关、金融、电力等部门和机构", .instruction, "按照各自职责", "做好绿色航运相关工作"⟩
theorem rule_52f1fd04151d_5 (e : Evidence) :
    review check_52f1fd04151d_5 e = .missing ↔ gap check_52f1fd04151d_5 e :=
  gap_iff check_52f1fd04151d_5 e
example : tests check_52f1fd04151d_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第二十四条（节选）　交通运输、生态环境、住房和城乡建设等部门应当按照国家和省有关规定，建立船舶水污染物的接收、转运和处置电子联单管理制度，
依明示要求办理
-/
def check_52f1fd04151d_24 : Rule := ⟨"交通运输、生态环境、住房和城乡建设等部门", .instruction, "按照国家和省有关规定", "建立船舶水污染物的接收、转运和处置电子联单管理制度"⟩
theorem rule_52f1fd04151d_24 (e : Evidence) :
    review check_52f1fd04151d_24 e = .missing ↔ gap check_52f1fd04151d_24 e :=
  gap_iff check_52f1fd04151d_24 e
example : tests check_52f1fd04151d_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第五条（节选）　市、区县人民政府发展和改革、经济和信息化、民政、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、水利、文化广电旅游、卫生健康、综合行政执法等有关主管部门应当按照各自职责，做好美丽乡村建设相关工作。
依明示要求办理
-/
def check_bc287a6484ac_5 : Rule := ⟨"市、区县人民政府发展和改革、经济和信息化、民政、财政、自然资源和规划、生态环境、住房和城乡建设、交通运输、水利、文化广电旅游、卫生健康、综合行政执法等有关主管部门", .instruction, "按照各自职责", "做好美丽乡村建设相关工作"⟩
theorem rule_bc287a6484ac_5 (e : Evidence) :
    review check_bc287a6484ac_5 e = .missing ↔ gap check_bc287a6484ac_5 e :=
  gap_iff check_bc287a6484ac_5 e
example : tests check_bc287a6484ac_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第十七条（节选）　区县人民政府应当按照省的生活垃圾分类处理标准，制定生活垃圾分类处理的具体规范。
依明示要求办理
-/
def check_bc287a6484ac_17 : Rule := ⟨"区县人民政府", .instruction, "按照省的生活垃圾分类处理标准", "制定生活垃圾分类处理的具体规范"⟩
theorem rule_bc287a6484ac_17 (e : Evidence) :
    review check_bc287a6484ac_17 e = .missing ↔ gap check_bc287a6484ac_17 e :=
  gap_iff check_bc287a6484ac_17 e
example : tests check_bc287a6484ac_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
