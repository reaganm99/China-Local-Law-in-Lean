import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第十条（节选）　市、县（市）民政部门应当在定期普查的基础上，对行政区划调整、自然变化、城乡建设等原因不能存续的地名，予以销名，并及时向社会公布。
机构身份与应办事项记录
-/
def check_9a81fb0719e0_10 : Rule :=
  ⟨"市、县（市）民政部门", "在定期普查的基础上，对行政区划调整、自然变化、城乡建设等原因不能存续的地名，予以销名，并及时向社会公布", .duty⟩
theorem rule_9a81fb0719e0_10 (e : Evidence) :
    review check_9a81fb0719e0_10 e = finding check_9a81fb0719e0_10.role true ↔ e.sameCase = true ∧
    e.identity check_9a81fb0719e0_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a81fb0719e0_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a81fb0719e0_10.office check_9a81fb0719e0_10.remit = .yes :=
  seen_iff check_9a81fb0719e0_10 e
example : tests check_9a81fb0719e0_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第九条（节选）　市、县（市）、区档案行政管理部门负责监督、指导本行政区域内的档案征集工作，依法查处档案征集工作中的违法行为。
机构身份与职责记录
-/
def check_7edb59493f97_9 : Rule :=
  ⟨"市、县（市）、区档案行政管理部门", "监督、指导本行政区域内的档案征集工作，依法查处档案征集工作中的违法行为", .responsible⟩
theorem rule_7edb59493f97_9 (e : Evidence) :
    review check_7edb59493f97_9 e = finding check_7edb59493f97_9.role true ↔ e.sameCase = true ∧
    e.identity check_7edb59493f97_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7edb59493f97_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7edb59493f97_9.office check_7edb59493f97_9.remit = .yes :=
  seen_iff check_7edb59493f97_9 e
example : tests check_7edb59493f97_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第二十三条（节选）　农村集体经济组织或者村民委员会应当定期或者在永久基本农田内耕地承包经营权变更时，对永久基本农田内耕地地力等级进行评定，并按承包合同规定予以奖惩。
机构身份与应办事项记录
-/
def check_ed6aa9107147_23 : Rule :=
  ⟨"农村集体经济组织或者村民委员会", "定期或者在永久基本农田内耕地承包经营权变更时，对永久基本农田内耕地地力等级进行评定，并按承包合同规定予以奖惩", .duty⟩
theorem rule_ed6aa9107147_23 (e : Evidence) :
    review check_ed6aa9107147_23 e = finding check_ed6aa9107147_23.role true ↔ e.sameCase = true ∧
    e.identity check_ed6aa9107147_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6aa9107147_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6aa9107147_23.office check_ed6aa9107147_23.remit = .yes :=
  seen_iff check_ed6aa9107147_23 e
example : tests check_ed6aa9107147_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第四十一条（节选）　市、县（市）区人民政府统计机构负责对本行政区域内实施统计法律、法规和统计制度情况的监督检查，依法查处本行政区域内的统计违法行为。
机构身份与职责记录
-/
def check_b878de13e74a_41 : Rule :=
  ⟨"市、县（市）区人民政府统计机构", "对本行政区域内实施统计法律、法规和统计制度情况的监督检查，依法查处本行政区域内的统计违法行为", .responsible⟩
theorem rule_b878de13e74a_41 (e : Evidence) :
    review check_b878de13e74a_41 e = finding check_b878de13e74a_41.role true ↔ e.sameCase = true ∧
    e.identity check_b878de13e74a_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b878de13e74a_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b878de13e74a_41.office check_b878de13e74a_41.remit = .yes :=
  seen_iff check_b878de13e74a_41 e
example : tests check_b878de13e74a_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第二十六条（节选）　街道办事处应当建立健全“三长”联动机制，在网格内配备网格长、楼栋长、单元长，推动落实“三长”收集民情信息、宣传政策法规、调解邻里纠纷、开展便民服务、实施有效监督等职责，建立完善定期协商、信息反馈、挂牌公示等制度。
机构身份与应办事项记录
-/
def check_f05c7bb461dc_26 : Rule :=
  ⟨"街道办事处", "建立健全“三长”联动机制，在网格内配备网格长、楼栋长、单元长，推动落实“三长”收集民情信息、宣传政策法规、调解邻里纠纷、开展便民服务、实施有效监督等职责，建立完善定期协商、信息反馈、挂牌公示等制度", .duty⟩
theorem rule_f05c7bb461dc_26 (e : Evidence) :
    review check_f05c7bb461dc_26 e = finding check_f05c7bb461dc_26.role true ↔ e.sameCase = true ∧
    e.identity check_f05c7bb461dc_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f05c7bb461dc_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f05c7bb461dc_26.office check_f05c7bb461dc_26.remit = .yes :=
  seen_iff check_f05c7bb461dc_26 e
example : tests check_f05c7bb461dc_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第二十八条（节选）　市、县（市）区生态环境部门应当会同水行政、农业农村、畜牧、城乡建设等部门及所属的饮用水水源管理机构，建立饮用水水源的巡查制度，发现影响饮用水源安全的行为，及时制止，并依法予以处理，或者转交有关部门处理。
机构身份与应办事项记录
-/
def check_5c11ad1a5271_28 : Rule :=
  ⟨"市、县（市）区生态环境部门", "会同水行政、农业农村、畜牧、城乡建设等部门及所属的饮用水水源管理机构，建立饮用水水源的巡查制度，发现影响饮用水源安全的行为，及时制止，并依法予以处理，或者转交有关部门处理", .duty⟩
theorem rule_5c11ad1a5271_28 (e : Evidence) :
    review check_5c11ad1a5271_28 e = finding check_5c11ad1a5271_28.role true ↔ e.sameCase = true ∧
    e.identity check_5c11ad1a5271_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c11ad1a5271_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c11ad1a5271_28.office check_5c11ad1a5271_28.remit = .yes :=
  seen_iff check_5c11ad1a5271_28 e
example : tests check_5c11ad1a5271_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
