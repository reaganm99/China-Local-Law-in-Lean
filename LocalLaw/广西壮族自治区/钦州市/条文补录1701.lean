import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第五条（节选）　市、县（区）人民政府应当加强对本行政区域内传统村落保护与利用工作的统筹协调，
加强工作
-/
def check_7e4f1afb9755_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域内传统村落保护与利用工作的统筹协调"⟩
theorem rule_7e4f1afb9755_5 (e : Evidence) :
    review check_7e4f1afb9755_5 e = .missing ↔ gap check_7e4f1afb9755_5 e :=
  gap_iff check_7e4f1afb9755_5 e
example : tests check_7e4f1afb9755_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第二十四条（节选）　市、县（区）住房城乡建设部门应当加强对村（居）民住宅设计、建设的指导，
加强工作
-/
def check_7e4f1afb9755_24 : Rule := ⟨"市、县（区）住房城乡建设部门", .strengthen, "对村（居）民住宅设计、建设的指导"⟩
theorem rule_7e4f1afb9755_24 (e : Evidence) :
    review check_7e4f1afb9755_24 e = .missing ↔ gap check_7e4f1afb9755_24 e :=
  gap_iff check_7e4f1afb9755_24 e
example : tests check_7e4f1afb9755_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第九条（节选）　市、区人民政府以及有关部门应当组织开展历史文化街区保护的宣传教育活动，
组织开展活动
-/
def check_c2d1111a3d47_9 : Rule := ⟨"市、区人民政府以及有关部门", .organizeConduct, "历史文化街区保护的宣传教育活动"⟩
theorem rule_c2d1111a3d47_9 (e : Evidence) :
    review check_c2d1111a3d47_9 e = .missing ↔ gap check_c2d1111a3d47_9 e :=
  gap_iff check_c2d1111a3d47_9 e
example : tests check_c2d1111a3d47_9 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第八条（节选）　市、县（区）人民政府应当加强对坭兴陶土资源保护的宣传教育，
加强工作
-/
def check_5dae1cc927b7_8 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对坭兴陶土资源保护的宣传教育"⟩
theorem rule_5dae1cc927b7_8 (e : Evidence) :
    review check_5dae1cc927b7_8 e = .missing ↔ gap check_5dae1cc927b7_8 e :=
  gap_iff check_5dae1cc927b7_8 e
example : tests check_5dae1cc927b7_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第六条（节选）　市、县（区）人民政府应当加强城市市容和环境卫生法律、法规以及相关知识的宣传，
加强工作
-/
def check_b837ab368e97_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "城市市容和环境卫生法律、法规以及相关知识的宣传"⟩
theorem rule_b837ab368e97_6 (e : Evidence) :
    review check_b837ab368e97_6 e = .missing ↔ gap check_b837ab368e97_6 e :=
  gap_iff check_b837ab368e97_6 e
example : tests check_b837ab368e97_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第十二条（节选）　常务委员会法制工作机构应当组织有关的专门委员会、常务委员会有关工作机构、市人民政府有关部门，
组织活动
-/
def check_43791976b6d3_12 : Rule := ⟨"常务委员会法制工作机构", .organize, "有关的专门委员会、常务委员会有关工作机构、市人民政府有关部门"⟩
theorem rule_43791976b6d3_12 (e : Evidence) :
    review check_43791976b6d3_12 e = .missing ↔ gap check_43791976b6d3_12 e :=
  gap_iff check_43791976b6d3_12 e
example : tests check_43791976b6d3_12 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第四条（节选）　市、县（区）人民政府应当加强饮用水水源保护工作的组织领导，
加强工作
-/
def check_6f5d7de4f754_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "饮用水水源保护工作的组织领导"⟩
theorem rule_6f5d7de4f754_4 (e : Evidence) :
    review check_6f5d7de4f754_4 e = .missing ↔ gap check_6f5d7de4f754_4 e :=
  gap_iff check_6f5d7de4f754_4 e
example : tests check_6f5d7de4f754_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第二十七条（节选）　市、县（区）人民政府环境保护、水行政主管部门应当加强饮用水水源的供水调度和水质污染风险防控。
加强工作
-/
def check_6f5d7de4f754_27 : Rule := ⟨"市、县（区）人民政府环境保护、水行政主管部门", .strengthen, "饮用水水源的供水调度和水质污染风险防控"⟩
theorem rule_6f5d7de4f754_27 (e : Evidence) :
    review check_6f5d7de4f754_27 e = .missing ↔ gap check_6f5d7de4f754_27 e :=
  gap_iff check_6f5d7de4f754_27 e
example : tests check_6f5d7de4f754_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
