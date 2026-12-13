import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第二十四条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（二）规定市人民代表大会及其常务委员会立法程序的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_77da23ff9927_24 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "规定市人民代表大会及其常务委员会立法程序的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_77da23ff9927_24 (i : Nat) (e : Evidence) :
    review check_77da23ff9927_24 i e = positive check_77da23ff9927_24.mode ↔
    e.scope check_77da23ff9927_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_77da23ff9927_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_77da23ff9927_24 i e
example : tests check_77da23ff9927_24 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第三十八条（节选）　下列事项由市人民代表大会常务委员会制定地方性法规：（一）城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的；（二）市人民代表大会授权常务委员会规定的；（三）法律规定由设区的市制定地方性法规的。
按项核对地方立法事项
-/
def check_77da23ff9927_38 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定地方性法规：", .legislation, ["城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的", "市人民代表大会授权常务委员会规定的", "法律规定由设区的市制定地方性法规的"]⟩
theorem rule_77da23ff9927_38 (i : Nat) (e : Evidence) :
    review check_77da23ff9927_38 i e = positive check_77da23ff9927_38.mode ↔
    e.scope check_77da23ff9927_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_77da23ff9927_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_77da23ff9927_38 i e
example : tests check_77da23ff9927_38 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第十四条（节选）　公民应当弘扬家庭美德，传承良好家风，自觉遵守以下文明行为规范：（一）家庭成员互相尊重，互相扶持；（二）夫妻和睦，互敬互爱；（三）尊敬长辈，赡养、帮助老人；（四）关爱未成年人健康成长，教育其养成文明行为习惯；（五）应当遵守的其他家庭文明规范。
按项核对办理要求
-/
def check_c6ed0a405891_14 : Rule :=
  ⟨"公民应当弘扬家庭美德，传承良好家风，自觉遵守以下文明行为规范：", .duty, ["家庭成员互相尊重，互相扶持", "夫妻和睦，互敬互爱", "尊敬长辈，赡养、帮助老人", "关爱未成年人健康成长，教育其养成文明行为习惯", "应当遵守的其他家庭文明规范"]⟩
theorem rule_c6ed0a405891_14 (i : Nat) (e : Evidence) :
    review check_c6ed0a405891_14 i e = positive check_c6ed0a405891_14.mode ↔
    e.scope check_c6ed0a405891_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c6ed0a405891_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c6ed0a405891_14 i e
example : tests check_c6ed0a405891_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第十八条（节选）　公民应当文明旅游，自觉遵守以下文明行为规范：（一）尊重当地民俗、宗教信仰和礼仪禁忌；（二）保护当地生态和环境，爱护旅游资源和公共设施，不得在文物古迹上刻划、涂画、张贴，不得攀爬、损坏文物，不得违反规定拍照、录像；（三）服从景区引导和管理，不喧哗吵闹，排队遵守秩序，不并行挡道，不在公共场所高声交谈；（四）不前往私设景点、无市场经营主体景点和其他未开发开放区域游玩；（五）应当遵守的其他旅游文明规范。
按项核对办理要求
-/
def check_c6ed0a405891_18 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守以下文明行为规范：", .duty, ["尊重当地民俗、宗教信仰和礼仪禁忌", "保护当地生态和环境，爱护旅游资源和公共设施，不得在文物古迹上刻划、涂画、张贴，不得攀爬、损坏文物，不得违反规定拍照、录像", "服从景区引导和管理，不喧哗吵闹，排队遵守秩序，不并行挡道，不在公共场所高声交谈", "不前往私设景点、无市场经营主体景点和其他未开发开放区域游玩", "应当遵守的其他旅游文明规范"]⟩
theorem rule_c6ed0a405891_18 (i : Nat) (e : Evidence) :
    review check_c6ed0a405891_18 i e = positive check_c6ed0a405891_18.mode ↔
    e.scope check_c6ed0a405891_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c6ed0a405891_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c6ed0a405891_18 i e
example : tests check_c6ed0a405891_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
