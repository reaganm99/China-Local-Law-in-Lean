import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第十一条（节选）　农村分散式饮用水水源保护范围按照下列标准划定：（一）河流型水源取水口上游不小于1000米，下游不小于100米，两岸陆域纵深不小于50米，但不超过集雨范围；（二）湖库型水源以取水口为中心、半径不小于200米范围的区域，但不超过集雨范围；（三）地下水型水源为取水口周边不小于30米范围。
按项核对办理规定
-/
def check_8221f45b0d5c_11 : Rule :=
  ⟨"农村分散式饮用水水源保护范围按照下列标准划定：", .standard, ["河流型水源取水口上游不小于1000米，下游不小于100米，两岸陆域纵深不小于50米，但不超过集雨范围", "湖库型水源以取水口为中心、半径不小于200米范围的区域，但不超过集雨范围", "地下水型水源为取水口周边不小于30米范围"]⟩
theorem rule_8221f45b0d5c_11 (i : Nat) (e : Evidence) :
    review check_8221f45b0d5c_11 i e = positive check_8221f45b0d5c_11.mode ↔
    e.scope check_8221f45b0d5c_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8221f45b0d5c_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8221f45b0d5c_11 i e
example : tests check_8221f45b0d5c_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第十六条（节选）　下列事项由市人民代表大会制定地方性法规：（一）城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（二）规定市人民代表大会及其常务委员会制定地方性法规程序的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_a8ca1805338b_16 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "规定市人民代表大会及其常务委员会制定地方性法规程序的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_a8ca1805338b_16 (i : Nat) (e : Evidence) :
    review check_a8ca1805338b_16 i e = positive check_a8ca1805338b_16.mode ↔
    e.scope check_a8ca1805338b_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a8ca1805338b_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a8ca1805338b_16 i e
example : tests check_a8ca1805338b_16 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第二十九条（节选）　下列事项由市人民代表大会常务委员会制定地方性法规：（一）城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的；（二）市人民代表大会授权常务委员会作规定的；（三）法律规定的其他由设区的市制定地方性法规的。
按项核对地方立法事项
-/
def check_a8ca1805338b_29 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定地方性法规：", .legislation, ["城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的", "市人民代表大会授权常务委员会作规定的", "法律规定的其他由设区的市制定地方性法规的"]⟩
theorem rule_a8ca1805338b_29 (i : Nat) (e : Evidence) :
    review check_a8ca1805338b_29 i e = positive check_a8ca1805338b_29.mode ↔
    e.scope check_a8ca1805338b_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a8ca1805338b_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a8ca1805338b_29 i e
example : tests check_a8ca1805338b_29 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第二十六条（节选）　鼓励和支持社会资本利用珠玑古巷历史文化资源开展下列活动：（一）设立主题博物馆、纪念馆、展览馆等；（二）研发文化产品；（三）开展崇祖敬宗联谊；（四）经营发展餐饮、民宿等旅游服务项目；（五）其他传承、利用珠玑古巷历史文化资源的活动。
按项核对政策支持
-/
def check_53ddcadd0308_26 : Rule :=
  ⟨"鼓励和支持社会资本利用珠玑古巷历史文化资源开展下列活动：", .support, ["设立主题博物馆、纪念馆、展览馆等", "研发文化产品", "开展崇祖敬宗联谊", "经营发展餐饮、民宿等旅游服务项目", "其他传承、利用珠玑古巷历史文化资源的活动"]⟩
theorem rule_53ddcadd0308_26 (i : Nat) (e : Evidence) :
    review check_53ddcadd0308_26 i e = positive check_53ddcadd0308_26.mode ↔
    e.scope check_53ddcadd0308_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_53ddcadd0308_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_53ddcadd0308_26 i e
example : tests check_53ddcadd0308_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
