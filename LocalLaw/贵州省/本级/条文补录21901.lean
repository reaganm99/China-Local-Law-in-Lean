import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第四十条（节选）　财政资金设立的研究开发机构、高等院校转化、转移职务科技成果所得收入，在扣除对完成、转化职务科技成果做出重要贡献人员的奖励和报酬后，主要用于：（一）开展科学技术研发与成果转化等相关工作；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cbe903034ad2_40 : Rule :=
  ⟨"财政资金设立的研究开发机构、高等院校转化、转移职务科技成果所得收入，在扣除对完成、转化职务科技成果做出重要贡献人员的奖励和报酬后，主要用于", .includeItem, ["开展科学技术研发与成果转化等相关工作"]⟩
theorem rule_cbe903034ad2_40 (e : Evidence) :
    review check_cbe903034ad2_40 1 e = positive check_cbe903034ad2_40.mode ↔
    e.scope check_cbe903034ad2_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cbe903034ad2_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cbe903034ad2_40 1 e
set_option maxRecDepth 4096 in
example : tests check_cbe903034ad2_40 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cbe903034ad2_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第五十八条（节选）　财政专项扶贫资金主要用于：（一）产业扶贫、资产收益扶贫和扶贫产业政策性保险补助；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fbfe4831ebdb_58 : Rule :=
  ⟨"财政专项扶贫资金主要用于", .includeItem, ["产业扶贫、资产收益扶贫和扶贫产业政策性保险补助"]⟩
theorem rule_fbfe4831ebdb_58 (e : Evidence) :
    review check_fbfe4831ebdb_58 1 e = positive check_fbfe4831ebdb_58.mode ↔
    e.scope check_fbfe4831ebdb_58.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fbfe4831ebdb_58 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fbfe4831ebdb_58 1 e
set_option maxRecDepth 4096 in
example : tests check_fbfe4831ebdb_58 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fbfe4831ebdb_58 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第六条（节选）　设立民办学校应当经有关行政机关审批：（一）普通高等学校、非学历高等教育学校、高等教育自学考试助学机构、中等职业学校、普通高级中学、非学科类培训机构等按照国家规定的权限和程序审批；
原列首项的适用要件与按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eaf112ff735c_6 : Rule :=
  ⟨"设立民办学校应当经有关行政机关审批", .duty, ["普通高等学校、非学历高等教育学校、高等教育自学考试助学机构、中等职业学校、普通高级中学、非学科类培训机构等按照国家规定的权限和程序审批"]⟩
theorem rule_eaf112ff735c_6 (e : Evidence) :
    review check_eaf112ff735c_6 1 e = positive check_eaf112ff735c_6.mode ↔
    e.scope check_eaf112ff735c_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eaf112ff735c_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eaf112ff735c_6 1 e
set_option maxRecDepth 4096 in
example : tests check_eaf112ff735c_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eaf112ff735c_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第十一条（节选）　科普的主要形式：（一）举办科学技术活动周、科普讲座、专题报告和科普展览；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6256590e2fc5_11 : Rule :=
  ⟨"科普的主要形式", .includeItem, ["举办科学技术活动周、科普讲座、专题报告和科普展览"]⟩
theorem rule_6256590e2fc5_11 (e : Evidence) :
    review check_6256590e2fc5_11 1 e = positive check_6256590e2fc5_11.mode ↔
    e.scope check_6256590e2fc5_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6256590e2fc5_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6256590e2fc5_11 1 e
set_option maxRecDepth 4096 in
example : tests check_6256590e2fc5_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6256590e2fc5_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省科学技术资金投入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3249b947594
原文节选
第十六条（节选）　各级人民政府财政预算安排的科技经费主要用于：（一）农业科研、先进适用技术和科技成果的推广应用；
原列首项的适用要件与按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4f9d5559754f_16 : Rule :=
  ⟨"各级人民政府财政预算安排的科技经费主要用于", .includeItem, ["农业科研、先进适用技术和科技成果的推广应用"]⟩
theorem rule_4f9d5559754f_16 (e : Evidence) :
    review check_4f9d5559754f_16 1 e = positive check_4f9d5559754f_16.mode ↔
    e.scope check_4f9d5559754f_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4f9d5559754f_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4f9d5559754f_16 1 e
set_option maxRecDepth 4096 in
example : tests check_4f9d5559754f_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4f9d5559754f_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
