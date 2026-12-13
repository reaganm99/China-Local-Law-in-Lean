import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第十条（节选）　村庄规划应当分类编制、因地制宜，包括以下具体内容:（一）确定规划区范围，自然村落布局，村民聚居点布局和用地规模，住房选址、层数、高度、布局、风貌等规划要求;（二）保护自然风貌、民族风貌、历史风貌和人文风貌，坚持与自然相协调，培育建筑风貌和村庄特色；（三）村庄基础设施和公共服务设施等各项建设的用地布局、建设要求;（四）对耕地等自然资源和历史文化遗产保护、防灾减灾等作出具体安排。
按项核对办理要求
-/
def check_d61771679628_10 : Rule :=
  ⟨"村庄规划应当分类编制、因地制宜，包括以下具体内容:", .duty, ["确定规划区范围，自然村落布局，村民聚居点布局和用地规模，住房选址、层数、高度、布局、风貌等规划要求", "保护自然风貌、民族风貌、历史风貌和人文风貌，坚持与自然相协调，培育建筑风貌和村庄特色", "村庄基础设施和公共服务设施等各项建设的用地布局、建设要求", "对耕地等自然资源和历史文化遗产保护、防灾减灾等作出具体安排"]⟩
theorem rule_d61771679628_10 (i : Nat) (e : Evidence) :
    review check_d61771679628_10 i e = positive check_d61771679628_10.mode ↔
    e.scope check_d61771679628_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d61771679628_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d61771679628_10 i e
example : tests check_d61771679628_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第二十一条（节选）　村民申请建房，应当持下列材料向村民委员会提出申请：（一）农村宅基地和建房（规划许可）申请表；（二）农村宅基地使用承诺书；（三）住房建设工程设计方案或者政府提供的通用设计图；（四）申请人身份证和户口簿。
按项核对办理要求
-/
def check_d61771679628_21 : Rule :=
  ⟨"村民申请建房，应当持下列材料向村民委员会提出申请：", .duty, ["农村宅基地和建房（规划许可）申请表", "农村宅基地使用承诺书", "住房建设工程设计方案或者政府提供的通用设计图", "申请人身份证和户口簿"]⟩
theorem rule_d61771679628_21 (i : Nat) (e : Evidence) :
    review check_d61771679628_21 i e = positive check_d61771679628_21.mode ↔
    e.scope check_d61771679628_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d61771679628_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d61771679628_21 i e
example : tests check_d61771679628_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
