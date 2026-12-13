import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第十一条（节选）　公民应当坚持绿色生活，践行下列行为规范：（一）节约水、电、气等公共资源；（二）减少使用塑料袋和一次性餐具；（三）优先乘用公共交通工具；（四）文明节俭办理节庆、婚嫁事宜；（五）绿色殡葬、文明祭扫。
按项核对办理要求
-/
def check_cee220edd7db_11 : Rule :=
  ⟨"公民应当坚持绿色生活，践行下列行为规范：", .duty, ["节约水、电、气等公共资源", "减少使用塑料袋和一次性餐具", "优先乘用公共交通工具", "文明节俭办理节庆、婚嫁事宜", "绿色殡葬、文明祭扫"]⟩
theorem rule_cee220edd7db_11 (i : Nat) (e : Evidence) :
    review check_cee220edd7db_11 i e = positive check_cee220edd7db_11.mode ↔
    e.scope check_cee220edd7db_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cee220edd7db_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cee220edd7db_11 i e
example : tests check_cee220edd7db_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第十三条（节选）　公民应当文明用餐，践行下列行为规范：（一）厉行节约，按需点餐，不铺张浪费；（二）爱惜粮食，提倡“光盘行动”；（三）公共场所用餐时不喧哗吵闹；（四）不过分劝酒，不酗酒。
按项核对办理要求
-/
def check_cee220edd7db_13 : Rule :=
  ⟨"公民应当文明用餐，践行下列行为规范：", .duty, ["厉行节约，按需点餐，不铺张浪费", "爱惜粮食，提倡“光盘行动”", "公共场所用餐时不喧哗吵闹", "不过分劝酒，不酗酒"]⟩
theorem rule_cee220edd7db_13 (i : Nat) (e : Evidence) :
    review check_cee220edd7db_13 i e = positive check_cee220edd7db_13.mode ↔
    e.scope check_cee220edd7db_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cee220edd7db_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cee220edd7db_13 i e
example : tests check_cee220edd7db_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第十七条（节选）　公民应当文明旅游，践行下列行为规范：（一）尊重当地的风俗习惯、文化传统和宗教信仰；（二）不得刻划、涂污或者以其他方式损坏景物，不得损坏旅游景区景点内的公共设施；（三）不得从事有损革命遗址和纪念设施环境、氛围的活动；（四）不得违反规定攀爬、触摸文物或者对文物进行拍照摄像；（五）不得污损、破坏宾馆酒店的物品、设施。
按项核对办理要求
-/
def check_cee220edd7db_17 : Rule :=
  ⟨"公民应当文明旅游，践行下列行为规范：", .duty, ["尊重当地的风俗习惯、文化传统和宗教信仰", "不得刻划、涂污或者以其他方式损坏景物，不得损坏旅游景区景点内的公共设施", "不得从事有损革命遗址和纪念设施环境、氛围的活动", "不得违反规定攀爬、触摸文物或者对文物进行拍照摄像", "不得污损、破坏宾馆酒店的物品、设施"]⟩
theorem rule_cee220edd7db_17 (i : Nat) (e : Evidence) :
    review check_cee220edd7db_17 i e = positive check_cee220edd7db_17.mode ↔
    e.scope check_cee220edd7db_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cee220edd7db_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cee220edd7db_17 i e
example : tests check_cee220edd7db_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第二十八条（节选）　经业主大会授权，业主委员会可以对下列事项作出决定：（一）占用业主共有的道路或者其他场地用于停放汽车；（二）对物业管理区域内公共、共用车库、道路、场地停放汽车收取汽车停放费；（三）利用业主共有部分从事广告等经营性活动；（四）公共收益的使用；（五）法律、法规规定可以由业主大会授权业主委员会决定的其他事项。
按项核对可选方式
-/
def check_f185a5f37f86_28 : Rule :=
  ⟨"经业主大会授权，业主委员会可以对下列事项作出决定：", .option, ["占用业主共有的道路或者其他场地用于停放汽车", "对物业管理区域内公共、共用车库、道路、场地停放汽车收取汽车停放费", "利用业主共有部分从事广告等经营性活动", "公共收益的使用", "法律、法规规定可以由业主大会授权业主委员会决定的其他事项"]⟩
theorem rule_f185a5f37f86_28 (i : Nat) (e : Evidence) :
    review check_f185a5f37f86_28 i e = positive check_f185a5f37f86_28.mode ↔
    e.scope check_f185a5f37f86_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f185a5f37f86_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f185a5f37f86_28 i e
example : tests check_f185a5f37f86_28 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
