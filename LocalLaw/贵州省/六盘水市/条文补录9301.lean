import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第十三条（节选）　在景区内从事下列活动，应当依照相关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐等活动；（三）改变水资源、水环境自然状态的活动；（四）其他可能影响生态和景观的活动。
按项核对办理要求
-/
def check_68ce973a0821_13 : Rule :=
  ⟨"在景区内从事下列活动，应当依照相关法律、法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐等活动", "改变水资源、水环境自然状态的活动", "其他可能影响生态和景观的活动"]⟩
theorem rule_68ce973a0821_13 (i : Nat) (e : Evidence) :
    review check_68ce973a0821_13 i e = positive check_68ce973a0821_13.mode ↔
    e.scope check_68ce973a0821_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68ce973a0821_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_68ce973a0821_13 i e
example : tests check_68ce973a0821_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第五条（节选）　市人民代表大会及其常务委员会依据本条例第四条第一款的规定，就下列事项可以制定地方性法规：（一）为执行法律、行政法规和本省地方性法规，需要根据本市实际情况作具体规定的；（二）法律、行政法规规定由地方制定的；（三）除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规，根据需要先行制定的；（四）属于地方性事务需要制定的。
按项核对地方立法事项
-/
def check_d653614b330a_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会依据本条例第四条第一款的规定，就下列事项可以制定地方性法规：", .legislation, ["为执行法律、行政法规和本省地方性法规，需要根据本市实际情况作具体规定的", "法律、行政法规规定由地方制定的", "除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规，根据需要先行制定的", "属于地方性事务需要制定的"]⟩
theorem rule_d653614b330a_5 (i : Nat) (e : Evidence) :
    review check_d653614b330a_5 i e = positive check_d653614b330a_5.mode ↔
    e.scope check_d653614b330a_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d653614b330a_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d653614b330a_5 i e
example : tests check_d653614b330a_5 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第二十六条（节选）　生活垃圾应当按照下列规定分类投放：（一）可回收物，投放至可回收物收集容器、收集点，或者交由再生资源回收站（点）回收；（二）有害垃圾，采取防止破损、渗漏措施后投放至有害垃圾收集容器，或者交由有害垃圾回收站（点）回收；（三）厨余垃圾，滤出水分后投放至厨余垃圾收集容器，或者直接投放到就地处理场所；（四）其他垃圾投放至其他垃圾收集容器。
按项核对办理要求
-/
def check_df16c6745c49_26 : Rule :=
  ⟨"生活垃圾应当按照下列规定分类投放：", .duty, ["可回收物，投放至可回收物收集容器、收集点，或者交由再生资源回收站（点）回收", "有害垃圾，采取防止破损、渗漏措施后投放至有害垃圾收集容器，或者交由有害垃圾回收站（点）回收", "厨余垃圾，滤出水分后投放至厨余垃圾收集容器，或者直接投放到就地处理场所", "其他垃圾投放至其他垃圾收集容器"]⟩
theorem rule_df16c6745c49_26 (i : Nat) (e : Evidence) :
    review check_df16c6745c49_26 i e = positive check_df16c6745c49_26.mode ↔
    e.scope check_df16c6745c49_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_df16c6745c49_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_df16c6745c49_26 i e
example : tests check_df16c6745c49_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第二十条（节选）　海绵城市设施运营维护责任主体按照下列规定确定：（一）政府投资建设的道路、公园绿地、排水等建设项目中的海绵城市设施，由相关行政主管部门作为运营维护责任主体；（二）社会资本投资建设的商业楼宇、住宅小区等建设项目中的海绵城市设施，由所有权人或者管理人作为运营维护责任主体；（三）政府和社会资本合作实施项目中的海绵城市设施，按照合同约定确定运营维护责任主体；（四）海绵城市设施验收合格后未完成移交的，由建设单位作为运营维护责任主体；（五）运营维护责任主体不明确的，按照“谁使用、谁维护”的原则，由县级以上人民政府住房和城乡建设主管部门指定。
按项核对办理规定
-/
def check_e478f5c14a75_20 : Rule :=
  ⟨"海绵城市设施运营维护责任主体按照下列规定确定：", .standard, ["政府投资建设的道路、公园绿地、排水等建设项目中的海绵城市设施，由相关行政主管部门作为运营维护责任主体", "社会资本投资建设的商业楼宇、住宅小区等建设项目中的海绵城市设施，由所有权人或者管理人作为运营维护责任主体", "政府和社会资本合作实施项目中的海绵城市设施，按照合同约定确定运营维护责任主体", "海绵城市设施验收合格后未完成移交的，由建设单位作为运营维护责任主体", "运营维护责任主体不明确的，按照“谁使用、谁维护”的原则，由县级以上人民政府住房和城乡建设主管部门指定"]⟩
theorem rule_e478f5c14a75_20 (i : Nat) (e : Evidence) :
    review check_e478f5c14a75_20 i e = positive check_e478f5c14a75_20.mode ↔
    e.scope check_e478f5c14a75_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e478f5c14a75_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e478f5c14a75_20 i e
example : tests check_e478f5c14a75_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
