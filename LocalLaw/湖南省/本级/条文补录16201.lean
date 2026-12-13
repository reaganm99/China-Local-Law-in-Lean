import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第三条（节选）　乡镇人民代表大会审查和批准本级预算、决算、预算调整方案以及本级预算执行情况的报告；
分句明示机构与承办事项
-/
def check_a3165bd450e6_3 : Rule :=
  ⟨"乡镇人民代表大会", "审查和批准本级预算、决算、预算调整方案以及本级预算执行情况的报告", .responsible⟩
theorem rule_a3165bd450e6_3 (e : Evidence) :
    review check_a3165bd450e6_3 e = finding check_a3165bd450e6_3.role true ↔ e.sameCase = true ∧
    e.identity check_a3165bd450e6_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a3165bd450e6_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a3165bd450e6_3.office check_a3165bd450e6_3.remit = .yes :=
  seen_iff check_a3165bd450e6_3 e
example : tests check_a3165bd450e6_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第五条（节选）　县级以上人民政府根据实际需要，设立防汛抗旱、安全生产、公共卫生事件、群体性事件等突发事件专项应急指挥机构，并明确有关负责人任指挥长或者主任，组织、协调、指挥相关类别突发事件应对工作。
分句明示机构与承办事项
-/
def check_29affa43c86a_5 : Rule :=
  ⟨"县级以上人民政府", "根据实际需要，设立防汛抗旱、安全生产、公共卫生事件、群体性事件等突发事件专项应急指挥机构，并明确有关负责人任指挥长或者主任，组织、协调、指挥相关类别突发事件应对工作", .responsible⟩
theorem rule_29affa43c86a_5 (e : Evidence) :
    review check_29affa43c86a_5 e = finding check_29affa43c86a_5.role true ↔ e.sameCase = true ∧
    e.identity check_29affa43c86a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_29affa43c86a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_29affa43c86a_5.office check_29affa43c86a_5.remit = .yes :=
  seen_iff check_29affa43c86a_5 e
example : tests check_29affa43c86a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第十三条（节选）　勘察单位按照法律法规和工程建设强制性标准的规定进行勘察，并对勘察质量负责；
分句明示机构与承办事项
-/
def check_c7d028f60503_13 : Rule :=
  ⟨"勘察单位", "按照法律法规和工程建设强制性标准的规定进行勘察，并对勘察质量负责", .responsible⟩
theorem rule_c7d028f60503_13 (e : Evidence) :
    review check_c7d028f60503_13 e = finding check_c7d028f60503_13.role true ↔ e.sameCase = true ∧
    e.identity check_c7d028f60503_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7d028f60503_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7d028f60503_13.office check_c7d028f60503_13.remit = .yes :=
  seen_iff check_c7d028f60503_13 e
example : tests check_c7d028f60503_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文节选
第三条（节选）　县级以上人民政府森林防火主管部门负责森林防火的监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作。
分句明示机构与承办事项
-/
def check_fed5621a1f4d_3 : Rule :=
  ⟨"县级以上人民政府森林防火主管部门", "负责森林防火的监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作", .responsible⟩
theorem rule_fed5621a1f4d_3 (e : Evidence) :
    review check_fed5621a1f4d_3 e = finding check_fed5621a1f4d_3.role true ↔ e.sameCase = true ∧
    e.identity check_fed5621a1f4d_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fed5621a1f4d_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fed5621a1f4d_3.office check_fed5621a1f4d_3.remit = .yes :=
  seen_iff check_fed5621a1f4d_3 e
example : tests check_fed5621a1f4d_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第四条（节选）　省邮政管理部门负责全省邮政普遍服务和邮政市场的监督管理工作。
分句明示机构与承办事项
-/
def check_02f218506635_4 : Rule :=
  ⟨"省邮政管理部门", "负责全省邮政普遍服务和邮政市场的监督管理工作", .responsible⟩
theorem rule_02f218506635_4 (e : Evidence) :
    review check_02f218506635_4 e = finding check_02f218506635_4.role true ↔ e.sameCase = true ∧
    e.identity check_02f218506635_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_02f218506635_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_02f218506635_4.office check_02f218506635_4.remit = .yes :=
  seen_iff check_02f218506635_4 e
example : tests check_02f218506635_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第十二条（节选）　公安、教育、水行政、工业和信息化、生态环境、林业等部门按照各自职责，依法做好铁路安全管理相关工作，防范和制止危害铁路安全的行为。
分句明示机构与承办事项
-/
def check_ae299a7a036a_12 : Rule :=
  ⟨"公安、教育、水行政、工业和信息化、生态环境、林业等部门", "按照各自职责，依法做好铁路安全管理相关工作，防范和制止危害铁路安全的行为", .responsible⟩
theorem rule_ae299a7a036a_12 (e : Evidence) :
    review check_ae299a7a036a_12 e = finding check_ae299a7a036a_12.role true ↔ e.sameCase = true ∧
    e.identity check_ae299a7a036a_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ae299a7a036a_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ae299a7a036a_12.office check_ae299a7a036a_12.remit = .yes :=
  seen_iff check_ae299a7a036a_12 e
example : tests check_ae299a7a036a_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
