import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第三十条（节选）　县（市、区）人民政府卫生健康主管部门负责监督管理县级医疗集团公益性、医疗质量安全、公共卫生、财务运行等事项，定期对县级医疗集团的医疗卫生服务能力提升、医疗卫生资源下沉、公共卫生任务落实等情况进行绩效考核；
分句明示机构与承办事项
-/
def check_1f56b77b9fd0_30 : Rule :=
  ⟨"县（市、区）人民政府卫生健康主管部门", "负责监督管理县级医疗集团公益性、医疗质量安全、公共卫生、财务运行等事项，定期对县级医疗集团的医疗卫生服务能力提升、医疗卫生资源下沉、公共卫生任务落实等情况进行绩效考核", .responsible⟩
theorem rule_1f56b77b9fd0_30 (e : Evidence) :
    review check_1f56b77b9fd0_30 e = finding check_1f56b77b9fd0_30.role true ↔ e.sameCase = true ∧
    e.identity check_1f56b77b9fd0_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1f56b77b9fd0_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1f56b77b9fd0_30.office check_1f56b77b9fd0_30.remit = .yes :=
  seen_iff check_1f56b77b9fd0_30 e
example : tests check_1f56b77b9fd0_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第六十二条（节选）　居民委员会、村民委员会协助做好安全生产宣传，发现事故隐患或者违法行为，向当地人民政府或者有关部门报告，协助完成信息报送等工作。
分句明示机构与承办事项
-/
def check_d5ea0dcba52e_62 : Rule :=
  ⟨"居民委员会、村民委员会", "协助做好安全生产宣传，发现事故隐患或者违法行为，向当地人民政府或者有关部门报告，协助完成信息报送等工作", .responsible⟩
theorem rule_d5ea0dcba52e_62 (e : Evidence) :
    review check_d5ea0dcba52e_62 e = finding check_d5ea0dcba52e_62.role true ↔ e.sameCase = true ∧
    e.identity check_d5ea0dcba52e_62.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5ea0dcba52e_62.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5ea0dcba52e_62.office check_d5ea0dcba52e_62.remit = .yes :=
  seen_iff check_d5ea0dcba52e_62 e
example : tests check_d5ea0dcba52e_62 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第三条（节选）　村民委员会协助乡（镇）人民政府开展工作。
分句明示机构与承办事项
-/
def check_496b186005d9_3 : Rule :=
  ⟨"村民委员会", "协助乡（镇）人民政府开展工作", .responsible⟩
theorem rule_496b186005d9_3 (e : Evidence) :
    review check_496b186005d9_3 e = finding check_496b186005d9_3.role true ↔ e.sameCase = true ∧
    e.identity check_496b186005d9_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_496b186005d9_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_496b186005d9_3.office check_496b186005d9_3.remit = .yes :=
  seen_iff check_496b186005d9_3 e
example : tests check_496b186005d9_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第十三条（节选）　县级以上人民政府教育、公安、卫生健康、医疗保障等部门按照职责，对应征公民的文化程度、思想政治、健康状况、病史等信息进行初步核查。
分句明示机构与承办事项
-/
def check_a825328a09d5_13 : Rule :=
  ⟨"县级以上人民政府教育、公安、卫生健康、医疗保障等部门", "按照职责，对应征公民的文化程度、思想政治、健康状况、病史等信息进行初步核查", .responsible⟩
theorem rule_a825328a09d5_13 (e : Evidence) :
    review check_a825328a09d5_13 e = finding check_a825328a09d5_13.role true ↔ e.sameCase = true ∧
    e.identity check_a825328a09d5_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a825328a09d5_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a825328a09d5_13.office check_a825328a09d5_13.remit = .yes :=
  seen_iff check_a825328a09d5_13 e
example : tests check_a825328a09d5_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第二十二条（节选）　精神文明建设指导机构会同政府有关部门，制定具体措施，对有良好志愿服务记录的志愿者予以表彰、奖励。
分句明示机构与承办事项
-/
def check_ff656b7e3f30_22 : Rule :=
  ⟨"精神文明建设指导机构", "会同政府有关部门，制定具体措施，对有良好志愿服务记录的志愿者予以表彰、奖励", .responsible⟩
theorem rule_ff656b7e3f30_22 (e : Evidence) :
    review check_ff656b7e3f30_22 e = finding check_ff656b7e3f30_22.role true ↔ e.sameCase = true ∧
    e.identity check_ff656b7e3f30_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff656b7e3f30_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff656b7e3f30_22.office check_ff656b7e3f30_22.remit = .yes :=
  seen_iff check_ff656b7e3f30_22 e
example : tests check_ff656b7e3f30_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第十八条（节选）　建设单位依法对建设工程消防设计、施工质量负首要责任。
分句明示机构与承办事项
-/
def check_926a84e4ae54_18 : Rule :=
  ⟨"建设单位", "依法对建设工程消防设计、施工质量负首要责任", .responsible⟩
theorem rule_926a84e4ae54_18 (e : Evidence) :
    review check_926a84e4ae54_18 e = finding check_926a84e4ae54_18.role true ↔ e.sameCase = true ∧
    e.identity check_926a84e4ae54_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_926a84e4ae54_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_926a84e4ae54_18.office check_926a84e4ae54_18.remit = .yes :=
  seen_iff check_926a84e4ae54_18 e
example : tests check_926a84e4ae54_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第五条（节选）　省国家安全机关负责组织全省安全控制区域划定、调整，指导和监督涉及国家安全事项建设项目的国家安全审查及其监督管理工作。
分句明示机构与承办事项
-/
def check_7d93b769f2d4_5 : Rule :=
  ⟨"省国家安全机关", "负责组织全省安全控制区域划定、调整，指导和监督涉及国家安全事项建设项目的国家安全审查及其监督管理工作", .responsible⟩
theorem rule_7d93b769f2d4_5 (e : Evidence) :
    review check_7d93b769f2d4_5 e = finding check_7d93b769f2d4_5.role true ↔ e.sameCase = true ∧
    e.identity check_7d93b769f2d4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d93b769f2d4_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d93b769f2d4_5.office check_7d93b769f2d4_5.remit = .yes :=
  seen_iff check_7d93b769f2d4_5 e
example : tests check_7d93b769f2d4_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第十二条（节选）　县级以上人民政府水行政主管部门会同有关部门，根据节水规划、用水定额、水量控制指标、经济技术条件和水量分配方案等确定的可供本行政区域使用的水量，制定年度用水计划，对年度用水实行总量控制。
分句明示机构与承办事项
-/
def check_5aade6f0fe33_12 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "会同有关部门，根据节水规划、用水定额、水量控制指标、经济技术条件和水量分配方案等确定的可供本行政区域使用的水量，制定年度用水计划，对年度用水实行总量控制", .responsible⟩
theorem rule_5aade6f0fe33_12 (e : Evidence) :
    review check_5aade6f0fe33_12 e = finding check_5aade6f0fe33_12.role true ↔ e.sameCase = true ∧
    e.identity check_5aade6f0fe33_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5aade6f0fe33_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5aade6f0fe33_12.office check_5aade6f0fe33_12.remit = .yes :=
  seen_iff check_5aade6f0fe33_12 e
example : tests check_5aade6f0fe33_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
