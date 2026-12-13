import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第二十二条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（二）规定市人民代表大会及其常务委员会立法程序的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_e7f25b64f67b_22 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "规定市人民代表大会及其常务委员会立法程序的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_e7f25b64f67b_22 (i : Nat) (e : Evidence) :
    review check_e7f25b64f67b_22 i e = positive check_e7f25b64f67b_22.mode ↔
    e.scope check_e7f25b64f67b_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7f25b64f67b_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e7f25b64f67b_22 i e
example : tests check_e7f25b64f67b_22 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第三十六条（节选）　下列事项由市人民代表大会常务委员会制定地方性法规：（一）对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的；（二）市人民代表大会授权常务委员会作出规定的；（三）法律规定其他可以由设区的市作出规定的。
按项核对地方立法事项
-/
def check_e7f25b64f67b_36 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定地方性法规：", .legislation, ["对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的", "市人民代表大会授权常务委员会作出规定的", "法律规定其他可以由设区的市作出规定的"]⟩
theorem rule_e7f25b64f67b_36 (i : Nat) (e : Evidence) :
    review check_e7f25b64f67b_36 i e = positive check_e7f25b64f67b_36.mode ↔
    e.scope check_e7f25b64f67b_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7f25b64f67b_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e7f25b64f67b_36 i e
example : tests check_e7f25b64f67b_36 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第二十二条（节选）　在传承弘扬红色文化方面，倡导下列文明行为：（一）参加红色教育、红色宣讲和红色旅游，阅读红色经典，传唱红色歌曲。（二）宣传、弘扬英雄烈士的事迹和精神，讲好河源红色故事。（三）爱护革命旧址等红色资源，主动向有关部门提供、捐献红色文史资料或者红色文物。（四）鼓励开展红色文化调查研究和学术研究，创作红色文化题材文学艺术作品。（五）其他传承弘扬红色文化的文明行为。
按项核对政策支持
-/
def check_d4e6b0b673cf_22 : Rule :=
  ⟨"在传承弘扬红色文化方面，倡导下列文明行为：", .support, ["参加红色教育、红色宣讲和红色旅游，阅读红色经典，传唱红色歌曲", "宣传、弘扬英雄烈士的事迹和精神，讲好河源红色故事", "爱护革命旧址等红色资源，主动向有关部门提供、捐献红色文史资料或者红色文物", "鼓励开展红色文化调查研究和学术研究，创作红色文化题材文学艺术作品", "其他传承弘扬红色文化的文明行为"]⟩
theorem rule_d4e6b0b673cf_22 (i : Nat) (e : Evidence) :
    review check_d4e6b0b673cf_22 i e = positive check_d4e6b0b673cf_22.mode ↔
    e.scope check_d4e6b0b673cf_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4e6b0b673cf_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d4e6b0b673cf_22 i e
example : tests check_d4e6b0b673cf_22 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第二十三条（节选）　在传承弘扬客家优秀传统文化方面，倡导下列文明行为：（一）传承客家传统美德，弘扬客家优良家风家训，发扬客家人爱国爱乡、忠厚传家、崇文重教、恭俭勤劳、和衷共济等客家人文精神。（二）保护历史文化街区、客家特色民居与历史建筑等。（三）保护和传承客家方言、客家民间艺术、客家传统技艺以及客家民俗文化等，支持河源客家山歌、紫金花朝戏、和平墩头蓝纺织技艺、龙川杂技、忠信花灯等非物质文化遗产的发展。（四）捐赠客家文物或者将客家文物交付相关部门使用。（五）其他传承弘扬客家优秀传统文化的文明行为。
按项核对政策支持
-/
def check_d4e6b0b673cf_23 : Rule :=
  ⟨"在传承弘扬客家优秀传统文化方面，倡导下列文明行为：", .support, ["传承客家传统美德，弘扬客家优良家风家训，发扬客家人爱国爱乡、忠厚传家、崇文重教、恭俭勤劳、和衷共济等客家人文精神", "保护历史文化街区、客家特色民居与历史建筑等", "保护和传承客家方言、客家民间艺术、客家传统技艺以及客家民俗文化等，支持河源客家山歌、紫金花朝戏、和平墩头蓝纺织技艺、龙川杂技、忠信花灯等非物质文化遗产的发展", "捐赠客家文物或者将客家文物交付相关部门使用", "其他传承弘扬客家优秀传统文化的文明行为"]⟩
theorem rule_d4e6b0b673cf_23 (i : Nat) (e : Evidence) :
    review check_d4e6b0b673cf_23 i e = positive check_d4e6b0b673cf_23.mode ↔
    e.scope check_d4e6b0b673cf_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4e6b0b673cf_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d4e6b0b673cf_23 i e
example : tests check_d4e6b0b673cf_23 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
