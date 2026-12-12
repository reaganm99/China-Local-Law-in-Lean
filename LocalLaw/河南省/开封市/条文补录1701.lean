import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第十四条（节选）　公用企业事业单位主管部门应当加强对供水、供电、供气、供热、通信网络等单位的服务质量、效率和收费的监管，
加强工作
-/
def check_d65569935e14_14 : Rule := ⟨"公用企业事业单位主管部门", .strengthen, "对供水、供电、供气、供热、通信网络等单位的服务质量、效率和收费的监管"⟩
theorem rule_d65569935e14_14 (e : Evidence) :
    review check_d65569935e14_14 e = .missing ↔ gap check_d65569935e14_14 e :=
  gap_iff check_d65569935e14_14 e
example : tests check_d65569935e14_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第三十五条（节选）　监察机关应当加强对国家工作人员推动优化营商环境工作的监督，
加强工作
-/
def check_d65569935e14_35 : Rule := ⟨"监察机关", .strengthen, "对国家工作人员推动优化营商环境工作的监督"⟩
theorem rule_d65569935e14_35 (e : Evidence) :
    review check_d65569935e14_35 e = .missing ↔ gap check_d65569935e14_35 e :=
  gap_iff check_d65569935e14_35 e
example : tests check_d65569935e14_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第四条（节选）　市、县、祥符区人民政府应当加强对城市供水工作的领导，
加强工作
-/
def check_d585e90fe0a9_4 : Rule := ⟨"市、县、祥符区人民政府", .strengthen, "对城市供水工作的领导"⟩
theorem rule_d585e90fe0a9_4 (e : Evidence) :
    review check_d585e90fe0a9_4 e = .missing ↔ gap check_d585e90fe0a9_4 e :=
  gap_iff check_d585e90fe0a9_4 e
example : tests check_d585e90fe0a9_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第七条（节选）　市、县（区）人民政府及有关部门应当加强文物保护的宣传教育，
加强工作
-/
def check_fa2ed1f8c149_7 : Rule := ⟨"市、县（区）人民政府及有关部门", .strengthen, "文物保护的宣传教育"⟩
theorem rule_fa2ed1f8c149_7 (e : Evidence) :
    review check_fa2ed1f8c149_7 e = .missing ↔ gap check_fa2ed1f8c149_7 e :=
  gap_iff check_fa2ed1f8c149_7 e
example : tests check_fa2ed1f8c149_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第四条（节选）　市、县（区）人民政府应当加强对河湖保护与管理工作的组织领导，
加强工作
-/
def check_f8defeea56dd_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对河湖保护与管理工作的组织领导"⟩
theorem rule_f8defeea56dd_4 (e : Evidence) :
    review check_f8defeea56dd_4 e = .missing ↔ gap check_f8defeea56dd_4 e :=
  gap_iff check_f8defeea56dd_4 e
example : tests check_f8defeea56dd_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第七条（节选）　市、县（区）人民政府及其有关部门应当组织开展河湖保护宣传教育；
组织开展活动
-/
def check_f8defeea56dd_7 : Rule := ⟨"市、县（区）人民政府及其有关部门", .organizeConduct, "河湖保护宣传教育"⟩
theorem rule_f8defeea56dd_7 (e : Evidence) :
    review check_f8defeea56dd_7 e = .missing ↔ gap check_f8defeea56dd_7 e :=
  gap_iff check_f8defeea56dd_7 e
example : tests check_f8defeea56dd_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第三十一条（节选）　市、尉氏县、祥符区人民政府应当加强贾鲁河流域水土流失防治，
加强工作
-/
def check_f66a9407ccef_31 : Rule := ⟨"市、尉氏县、祥符区人民政府", .strengthen, "贾鲁河流域水土流失防治"⟩
theorem rule_f66a9407ccef_31 (e : Evidence) :
    review check_f66a9407ccef_31 e = .missing ↔ gap check_f66a9407ccef_31 e :=
  gap_iff check_f66a9407ccef_31 e
example : tests check_f66a9407ccef_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第三十七条（节选）　市、尉氏县、祥符区人民政府应当加强对贾鲁河流域新污染物的管控、治理，
加强工作
-/
def check_f66a9407ccef_37 : Rule := ⟨"市、尉氏县、祥符区人民政府", .strengthen, "对贾鲁河流域新污染物的管控、治理"⟩
theorem rule_f66a9407ccef_37 (e : Evidence) :
    review check_f66a9407ccef_37 e = .missing ↔ gap check_f66a9407ccef_37 e :=
  gap_iff check_f66a9407ccef_37 e
example : tests check_f66a9407ccef_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第四十三条（节选）　市、尉氏县、祥符区人民政府及其有关部门应当加强对贾鲁河流域古都文化、大运河文化、治水文化、红色文化等文化遗产的发掘、整理，
加强工作
-/
def check_f66a9407ccef_43 : Rule := ⟨"市、尉氏县、祥符区人民政府及其有关部门", .strengthen, "对贾鲁河流域古都文化、大运河文化、治水文化、红色文化等文化遗产的发掘、整理"⟩
theorem rule_f66a9407ccef_43 (e : Evidence) :
    review check_f66a9407ccef_43 e = .missing ↔ gap check_f66a9407ccef_43 e :=
  gap_iff check_f66a9407ccef_43 e
example : tests check_f66a9407ccef_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第四十四条（节选）　市、尉氏县、祥符区人民政府及其有关部门应当加强贾鲁河流域古桥梁、古码头和古水闸等水文化遗产的挖掘、修缮和保护，
加强工作
-/
def check_f66a9407ccef_44 : Rule := ⟨"市、尉氏县、祥符区人民政府及其有关部门", .strengthen, "贾鲁河流域古桥梁、古码头和古水闸等水文化遗产的挖掘、修缮和保护"⟩
theorem rule_f66a9407ccef_44 (e : Evidence) :
    review check_f66a9407ccef_44 e = .missing ↔ gap check_f66a9407ccef_44 e :=
  gap_iff check_f66a9407ccef_44 e
example : tests check_f66a9407ccef_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
