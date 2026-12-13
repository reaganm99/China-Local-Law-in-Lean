import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第六条（节选）　市人民代表大会及其常务委员会可以在城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面就下列事项制定地方性法规：（一）为执行法律、行政法规和省地方性法规，需要根据本市的实际情况作具体规定的事项；（二）属于本市地方性事务需要制定地方性法规的事项；（三）国家尚未制定法律或者行政法规或者省尚未制定地方性法规的，根据本市的具体情况和实际，需要先行制定地方性法规的事项。
按项核对地方立法事项
-/
def check_b81f696610d8_6 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以在城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面就下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规和省地方性法规，需要根据本市的实际情况作具体规定的事项", "属于本市地方性事务需要制定地方性法规的事项", "国家尚未制定法律或者行政法规或者省尚未制定地方性法规的，根据本市的具体情况和实际，需要先行制定地方性法规的事项"]⟩
theorem rule_b81f696610d8_6 (i : Nat) (e : Evidence) :
    review check_b81f696610d8_6 i e = positive check_b81f696610d8_6.mode ↔
    e.scope check_b81f696610d8_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b81f696610d8_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b81f696610d8_6 i e
example : tests check_b81f696610d8_6 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第十八条（节选）　鼓励市场主体依法开展下列活动：（一）研究和传承非物质文化遗产、拍摄影视作品、发展文化创意产业、设立文化研究基地；（二）发展以商、学、研、养、闲为特色的旅游新业态；（三）组织旅游演艺、艺术展览、民俗和旅游节庆活动；（四）制作和销售旅游纪念品、传统特色产品；（五）研发、收藏、展示、交易民间工艺品；（六）其他能够展示海丝文化、闽南文化、宗教文化和华侨文化等泉州多元文化的活动。
按项核对政策支持
-/
def check_046eb2027b2f_18 : Rule :=
  ⟨"鼓励市场主体依法开展下列活动：", .support, ["研究和传承非物质文化遗产、拍摄影视作品、发展文化创意产业、设立文化研究基地", "发展以商、学、研、养、闲为特色的旅游新业态", "组织旅游演艺、艺术展览、民俗和旅游节庆活动", "制作和销售旅游纪念品、传统特色产品", "研发、收藏、展示、交易民间工艺品", "其他能够展示海丝文化、闽南文化、宗教文化和华侨文化等泉州多元文化的活动"]⟩
theorem rule_046eb2027b2f_18 (i : Nat) (e : Evidence) :
    review check_046eb2027b2f_18 i e = positive check_046eb2027b2f_18.mode ↔
    e.scope check_046eb2027b2f_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_046eb2027b2f_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_046eb2027b2f_18 i e
example : tests check_046eb2027b2f_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《泉州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb0fe63bf8
原文节选
第十九条（节选）　保护管理责任人按照下列规定确定：（一）国有的海丝史迹，使用人为保护管理责任人；（二）非国有的海丝史迹，所有人为保护管理责任人；（三）没有所有人、使用人或者所有人、使用人不明确的海丝史迹，由所在地市、县（市、区）人民政府确定保护管理责任人；（四）海丝史迹为宗教活动场所的，由宗教主管部门确定保护管理责任人。
按项核对办理规定
-/
def check_65606d3832da_19 : Rule :=
  ⟨"保护管理责任人按照下列规定确定：", .standard, ["国有的海丝史迹，使用人为保护管理责任人", "非国有的海丝史迹，所有人为保护管理责任人", "没有所有人、使用人或者所有人、使用人不明确的海丝史迹，由所在地市、县（市、区）人民政府确定保护管理责任人", "海丝史迹为宗教活动场所的，由宗教主管部门确定保护管理责任人"]⟩
theorem rule_65606d3832da_19 (i : Nat) (e : Evidence) :
    review check_65606d3832da_19 i e = positive check_65606d3832da_19.mode ↔
    e.scope check_65606d3832da_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65606d3832da_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_65606d3832da_19 i e
example : tests check_65606d3832da_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
