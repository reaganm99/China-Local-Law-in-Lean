import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第三十三条（节选）　集中供热设施维护和管理的责任，按照下列规定划分：（一）热源企业出墙一米以外至建筑区划红线外的供热设施，由供热企业负责；（二）建筑区划红线内的供热设施，保修期内由建设单位负责，保修期外除移交供热企业管理的，由供热设施所有权人负责。
按项核对办理规定
-/
def check_68e3f826fcbd_33 : Rule :=
  ⟨"集中供热设施维护和管理的责任，按照下列规定划分：", .standard, ["热源企业出墙一米以外至建筑区划红线外的供热设施，由供热企业负责", "建筑区划红线内的供热设施，保修期内由建设单位负责，保修期外除移交供热企业管理的，由供热设施所有权人负责"]⟩
theorem rule_68e3f826fcbd_33 (i : Nat) (e : Evidence) :
    review check_68e3f826fcbd_33 i e = positive check_68e3f826fcbd_33.mode ↔
    e.scope check_68e3f826fcbd_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68e3f826fcbd_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_68e3f826fcbd_33 i e
example : tests check_68e3f826fcbd_33 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第十四条（节选）　红色文化遗址实行保护责任人制度，保护责任人按照下列规定确定：（一）国家所有的，其使用人或者管理人为保护责任人；（二）集体所有的，该集体组织为保护责任人；（三）个人所有的，其所有人和使用人为保护责任人；（四）由组织或者个人认养的，认养人为保护责任人；（五）权属不明确的，所在地乡（镇）人民政府、城区社会事务服务中心为保护责任人。
按项核对办理规定
-/
def check_833689853cc3_14 : Rule :=
  ⟨"红色文化遗址实行保护责任人制度，保护责任人按照下列规定确定：", .standard, ["国家所有的，其使用人或者管理人为保护责任人", "集体所有的，该集体组织为保护责任人", "个人所有的，其所有人和使用人为保护责任人", "由组织或者个人认养的，认养人为保护责任人", "权属不明确的，所在地乡（镇）人民政府、城区社会事务服务中心为保护责任人"]⟩
theorem rule_833689853cc3_14 (i : Nat) (e : Evidence) :
    review check_833689853cc3_14 i e = positive check_833689853cc3_14.mode ↔
    e.scope check_833689853cc3_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_833689853cc3_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_833689853cc3_14 i e
example : tests check_833689853cc3_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第十五条（节选）　对已经分类的生活垃圾，按照下列规定进行分类收集、运输：（一）对可回收物实行预约或者定期收集，运输至可回收物分拣中心或者再生资源回收经营者；（二）对厨余垃圾实行每日定时定点收集，运输至处理场所；（三）对有害垃圾实行预约或者定期收集，运输至依法设置的暂存点；（四）对其他垃圾实行每日定时定点收集，运输至转运站或者处理场所。
按项核对办理规定
-/
def check_9dc24a9dc065_15 : Rule :=
  ⟨"对已经分类的生活垃圾，按照下列规定进行分类收集、运输：", .standard, ["对可回收物实行预约或者定期收集，运输至可回收物分拣中心或者再生资源回收经营者", "对厨余垃圾实行每日定时定点收集，运输至处理场所", "对有害垃圾实行预约或者定期收集，运输至依法设置的暂存点", "对其他垃圾实行每日定时定点收集，运输至转运站或者处理场所"]⟩
theorem rule_9dc24a9dc065_15 (i : Nat) (e : Evidence) :
    review check_9dc24a9dc065_15 i e = positive check_9dc24a9dc065_15.mode ↔
    e.scope check_9dc24a9dc065_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9dc24a9dc065_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9dc24a9dc065_15 i e
example : tests check_9dc24a9dc065_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
