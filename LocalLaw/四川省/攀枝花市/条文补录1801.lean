import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第二十四条（节选）　自然保护区管理机构应当根据生态环境承载能力和监测结果、安全管理需要，合理确定进入一般控制区内的访客数量，
根据实际情况办理
-/
def check_b63c04058019_24 : Rule := ⟨"自然保护区管理机构", .circumstance, "根据生态环境承载能力和监测结果、安全管理需要", "合理确定进入一般控制区内的访客数量"⟩
theorem rule_b63c04058019_24 (e : Evidence) :
    review check_b63c04058019_24 e = .missing ↔ gap check_b63c04058019_24 e :=
  gap_iff check_b63c04058019_24 e
example : tests check_b63c04058019_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
原文节选
第二十二条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_9f0735402250_22 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_9f0735402250_22 (e : Evidence) :
    review check_9f0735402250_22 e = .missing ↔ gap check_9f0735402250_22 e :=
  gap_iff check_9f0735402250_22 e
example : tests check_9f0735402250_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第三十三条（节选）　县（区）人民政府应当按照有关规划及标准规范，组织建设与生活垃圾分类管理相适应的转运站、可回收物分拣拆解中心、有害垃圾贮存点等设施，
依明示要求办理
-/
def check_f6dbdcda5567_33 : Rule := ⟨"县（区）人民政府", .instruction, "按照有关规划及标准规范", "组织建设与生活垃圾分类管理相适应的转运站、可回收物分拣拆解中心、有害垃圾贮存点等设施"⟩
theorem rule_f6dbdcda5567_33 (e : Evidence) :
    review check_f6dbdcda5567_33 e = .missing ↔ gap check_f6dbdcda5567_33 e :=
  gap_iff check_f6dbdcda5567_33 e
example : tests check_f6dbdcda5567_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第三十一条（节选）　磷矿开采加工、磷肥和含磷农药制造等企业，应当按照排污许可要求，采取有效措施控制总磷排放浓度和排放总量；
依明示要求办理
-/
def check_bfeb50896226_31 : Rule := ⟨"磷矿开采加工、磷肥和含磷农药制造等企业，", .instruction, "按照排污许可要求", "采取有效措施控制总磷排放浓度和排放总量"⟩
theorem rule_bfeb50896226_31 (e : Evidence) :
    review check_bfeb50896226_31 e = .missing ↔ gap check_bfeb50896226_31 e :=
  gap_iff check_bfeb50896226_31 e
example : tests check_bfeb50896226_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第五十三条（节选）　安宁河流域县级以上地方人民政府文广旅主管部门以及有关部门应当根据本地实际和旅游市场以及旅游者需求，采取政策扶持、宣传推介、协调指导等措施，
根据实际情况办理
-/
def check_bfeb50896226_53 : Rule := ⟨"安宁河流域县级以上地方人民政府文广旅主管部门以及有关部门", .circumstance, "根据本地实际和旅游市场以及旅游者需求", "采取政策扶持、宣传推介、协调指导等措施"⟩
theorem rule_bfeb50896226_53 (e : Evidence) :
    review check_bfeb50896226_53 e = .missing ↔ gap check_bfeb50896226_53 e :=
  gap_iff check_bfeb50896226_53 e
example : tests check_bfeb50896226_53 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
