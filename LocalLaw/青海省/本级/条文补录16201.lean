import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第三十五条（节选）　代表资格审查委员会依法对当选代表是否符合宪法、法律、法规规定的代表的基本条件，选举是否符合法律、法规规定的程序，以及是否存在破坏选举和其他当选无效的违法行为进行审查，提出代表当选是否有效的意见，向乡、民族乡、镇人民代表大会主席团报告。
分句明示机构与承办事项
-/
def check_9b97a36c3f65_35 : Rule :=
  ⟨"代表资格审查委员会", "依法对当选代表是否符合宪法、法律、法规规定的代表的基本条件，选举是否符合法律、法规规定的程序，以及是否存在破坏选举和其他当选无效的违法行为进行审查，提出代表当选是否有效的意见，向乡、民族乡、镇人民代表大会主席团报告", .responsible⟩
theorem rule_9b97a36c3f65_35 (e : Evidence) :
    review check_9b97a36c3f65_35 e = finding check_9b97a36c3f65_35.role true ↔ e.sameCase = true ∧
    e.identity check_9b97a36c3f65_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9b97a36c3f65_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9b97a36c3f65_35.office check_9b97a36c3f65_35.remit = .yes :=
  seen_iff check_9b97a36c3f65_35 e
example : tests check_9b97a36c3f65_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第十条（节选）　常务委员会根据本省的具体情况和实际需要，在不同宪法、法律、行政法规相抵触的前提下，制定和颁布地方性法规；
分句明示机构与承办事项
-/
def check_07c7abefa00e_10 : Rule :=
  ⟨"常务委员会", "根据本省的具体情况和实际需要，在不同宪法、法律、行政法规相抵触的前提下，制定和颁布地方性法规", .responsible⟩
theorem rule_07c7abefa00e_10 (e : Evidence) :
    review check_07c7abefa00e_10 e = finding check_07c7abefa00e_10.role true ↔ e.sameCase = true ∧
    e.identity check_07c7abefa00e_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_07c7abefa00e_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_07c7abefa00e_10.office check_07c7abefa00e_10.remit = .yes :=
  seen_iff check_07c7abefa00e_10 e
example : tests check_07c7abefa00e_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第九条（节选）　省人民政府公安机关会同财政、人力资源和社会保障、机构编制等部门，按照总量控制、倾斜基层、动态调整、分类使用的原则，确定辅警用人额度，报省人民政府批准后实施。
分句明示机构与承办事项
-/
def check_8259e09b21f0_9 : Rule :=
  ⟨"省人民政府公安机关", "会同财政、人力资源和社会保障、机构编制等部门，按照总量控制、倾斜基层、动态调整、分类使用的原则，确定辅警用人额度，报省人民政府批准后实施", .responsible⟩
theorem rule_8259e09b21f0_9 (e : Evidence) :
    review check_8259e09b21f0_9 e = finding check_8259e09b21f0_9.role true ↔ e.sameCase = true ∧
    e.identity check_8259e09b21f0_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8259e09b21f0_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8259e09b21f0_9.office check_8259e09b21f0_9.remit = .yes :=
  seen_iff check_8259e09b21f0_9 e
example : tests check_8259e09b21f0_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第十二条（节选）　司法鉴定机构设立分支机构，按照国家有关规定执行。
分句明示机构与承办事项
-/
def check_10e746c3e530_12 : Rule :=
  ⟨"司法鉴定机构", "设立分支机构，按照国家有关规定执行", .responsible⟩
theorem rule_10e746c3e530_12 (e : Evidence) :
    review check_10e746c3e530_12 e = finding check_10e746c3e530_12.role true ↔ e.sameCase = true ∧
    e.identity check_10e746c3e530_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_10e746c3e530_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_10e746c3e530_12.office check_10e746c3e530_12.remit = .yes :=
  seen_iff check_10e746c3e530_12 e
example : tests check_10e746c3e530_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第四十九条（节选）　省人民政府根据本省实际，按照不低于国家标准的原则，确定学生人均公用经费标准，并适时调整；
分句明示机构与承办事项
-/
def check_824ff4829c3a_49 : Rule :=
  ⟨"省人民政府", "根据本省实际，按照不低于国家标准的原则，确定学生人均公用经费标准，并适时调整", .responsible⟩
theorem rule_824ff4829c3a_49 (e : Evidence) :
    review check_824ff4829c3a_49 e = finding check_824ff4829c3a_49.role true ↔ e.sameCase = true ∧
    e.identity check_824ff4829c3a_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_824ff4829c3a_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_824ff4829c3a_49.office check_824ff4829c3a_49.remit = .yes :=
  seen_iff check_824ff4829c3a_49 e
example : tests check_824ff4829c3a_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第五条（节选）　县级以上人民政府农林（畜牧）部门主管本行政区域内的野生动物保护管理工作；
分句明示机构与承办事项
-/
def check_af9bf155eacf_5 : Rule :=
  ⟨"县级以上人民政府农林（畜牧）部门", "主管本行政区域内的野生动物保护管理工作", .responsible⟩
theorem rule_af9bf155eacf_5 (e : Evidence) :
    review check_af9bf155eacf_5 e = finding check_af9bf155eacf_5.role true ↔ e.sameCase = true ∧
    e.identity check_af9bf155eacf_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_af9bf155eacf_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_af9bf155eacf_5.office check_af9bf155eacf_5.remit = .yes :=
  seen_iff check_af9bf155eacf_5 e
example : tests check_af9bf155eacf_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第六条（节选）　野生动物行政主管部门依法对猎捕、运输、经营野生动物及加工其产品的活动进行监督检查。
分句明示机构与承办事项
-/
def check_af9bf155eacf_6 : Rule :=
  ⟨"野生动物行政主管部门", "依法对猎捕、运输、经营野生动物及加工其产品的活动进行监督检查", .responsible⟩
theorem rule_af9bf155eacf_6 (e : Evidence) :
    review check_af9bf155eacf_6 e = finding check_af9bf155eacf_6.role true ↔ e.sameCase = true ∧
    e.identity check_af9bf155eacf_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_af9bf155eacf_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_af9bf155eacf_6.office check_af9bf155eacf_6.remit = .yes :=
  seen_iff check_af9bf155eacf_6 e
example : tests check_af9bf155eacf_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第五条（节选）　县级以上人民政府交通运输主管部门和公安机关按照职责分工，具体负责治理货物运输车辆超限超载工作。
分句明示机构与承办事项
-/
def check_673cae17021f_5 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门和公安机关", "按照职责分工，具体负责治理货物运输车辆超限超载工作", .responsible⟩
theorem rule_673cae17021f_5 (e : Evidence) :
    review check_673cae17021f_5 e = finding check_673cae17021f_5.role true ↔ e.sameCase = true ∧
    e.identity check_673cae17021f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_673cae17021f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_673cae17021f_5.office check_673cae17021f_5.remit = .yes :=
  seen_iff check_673cae17021f_5 e
example : tests check_673cae17021f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第五条（节选）　湟水流域县级以上人民政府生态环境主管部门对本行政区域内湟水流域水污染防治实施统一监督管理，加强对水污染防治工作的指导和服务。
分句明示机构与承办事项
-/
def check_886bc59cec07_5 : Rule :=
  ⟨"湟水流域县级以上人民政府生态环境主管部门", "对本行政区域内湟水流域水污染防治实施统一监督管理，加强对水污染防治工作的指导和服务", .responsible⟩
theorem rule_886bc59cec07_5 (e : Evidence) :
    review check_886bc59cec07_5 e = finding check_886bc59cec07_5.role true ↔ e.sameCase = true ∧
    e.identity check_886bc59cec07_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_886bc59cec07_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_886bc59cec07_5.office check_886bc59cec07_5.remit = .yes :=
  seen_iff check_886bc59cec07_5 e
example : tests check_886bc59cec07_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第四条（节选）　县级以上人民政府生态环境、公安、自然资源、交通运输、卫生健康、市场监管、海关、邮政管理等部门按照职责分工，负责野生动物保护相关工作。
分句明示机构与承办事项
-/
def check_3080f840915f_4 : Rule :=
  ⟨"县级以上人民政府生态环境、公安、自然资源、交通运输、卫生健康、市场监管、海关、邮政管理等部门", "按照职责分工，负责野生动物保护相关工作", .responsible⟩
theorem rule_3080f840915f_4 (e : Evidence) :
    review check_3080f840915f_4 e = finding check_3080f840915f_4.role true ↔ e.sameCase = true ∧
    e.identity check_3080f840915f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3080f840915f_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3080f840915f_4.office check_3080f840915f_4.remit = .yes :=
  seen_iff check_3080f840915f_4 e
example : tests check_3080f840915f_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第四条（节选）　县级以上人民代表大会审查本级总预算草案及总预算执行情况的报告；
分句明示机构与承办事项
-/
def check_0da8de37db15_4 : Rule :=
  ⟨"县级以上人民代表大会", "审查本级总预算草案及总预算执行情况的报告", .responsible⟩
theorem rule_0da8de37db15_4 (e : Evidence) :
    review check_0da8de37db15_4 e = finding check_0da8de37db15_4.role true ↔ e.sameCase = true ∧
    e.identity check_0da8de37db15_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0da8de37db15_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0da8de37db15_4.office check_0da8de37db15_4.remit = .yes :=
  seen_iff check_0da8de37db15_4 e
example : tests check_0da8de37db15_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第五十一条（节选）　县级以上人民代表大会常务委员会对本级人民政府或者被审计部门单位提交的审计查出问题整改情况报告进行满意度测评，测评结果的处理由本级人民代表大会常务委员会决定。
分句明示机构与承办事项
-/
def check_0da8de37db15_51 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "对本级人民政府或者被审计部门单位提交的审计查出问题整改情况报告进行满意度测评，测评结果的处理由本级人民代表大会常务委员会决定", .responsible⟩
theorem rule_0da8de37db15_51 (e : Evidence) :
    review check_0da8de37db15_51 e = finding check_0da8de37db15_51.role true ↔ e.sameCase = true ∧
    e.identity check_0da8de37db15_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0da8de37db15_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0da8de37db15_51.office check_0da8de37db15_51.remit = .yes :=
  seen_iff check_0da8de37db15_51 e
example : tests check_0da8de37db15_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第七条（节选）　县级以上人民代表大会及其常务委员会依法对预算绩效管理情况进行监督；
分句明示机构与承办事项
-/
def check_90d2ae39de53_7 : Rule :=
  ⟨"县级以上人民代表大会及其常务委员会", "依法对预算绩效管理情况进行监督", .responsible⟩
theorem rule_90d2ae39de53_7 (e : Evidence) :
    review check_90d2ae39de53_7 e = finding check_90d2ae39de53_7.role true ↔ e.sameCase = true ∧
    e.identity check_90d2ae39de53_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_90d2ae39de53_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_90d2ae39de53_7.office check_90d2ae39de53_7.remit = .yes :=
  seen_iff check_90d2ae39de53_7 e
example : tests check_90d2ae39de53_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
