import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第三十七条（节选）　鼓励创新创业主体开展以下农业创新创业活动：（一）探索农业与加工业、服务业的深度融合，打造农村一二三产业之间的循环经济发展新模式；（二）发展具有地方特色的林下经济、庭院经济、民宿经济，盘活闲置的土地、房屋、设施等资源；（三）开展高端智能、丘陵山区适用的现代农机装备研发应用，发展现代设施农业、智慧农业；（四）其他农业创新创业活动。
按项核对政策支持
-/
def check_ca920355f6b8_37 : Rule :=
  ⟨"鼓励创新创业主体开展以下农业创新创业活动：", .support, ["探索农业与加工业、服务业的深度融合，打造农村一二三产业之间的循环经济发展新模式", "发展具有地方特色的林下经济、庭院经济、民宿经济，盘活闲置的土地、房屋、设施等资源", "开展高端智能、丘陵山区适用的现代农机装备研发应用，发展现代设施农业、智慧农业", "其他农业创新创业活动"]⟩
theorem rule_ca920355f6b8_37 (i : Nat) (e : Evidence) :
    review check_ca920355f6b8_37 i e = positive check_ca920355f6b8_37.mode ↔
    e.scope check_ca920355f6b8_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca920355f6b8_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ca920355f6b8_37 i e
example : tests check_ca920355f6b8_37 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第二十三条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定市人民代表大会及其常务委员会立法程序的；（二）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（三）其他应当由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_91a94061c1d1_23 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定市人民代表大会及其常务委员会立法程序的", "规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "其他应当由市人民代表大会制定地方性法规的"]⟩
theorem rule_91a94061c1d1_23 (i : Nat) (e : Evidence) :
    review check_91a94061c1d1_23 i e = positive check_91a94061c1d1_23.mode ↔
    e.scope check_91a94061c1d1_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91a94061c1d1_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_91a94061c1d1_23 i e
example : tests check_91a94061c1d1_23 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第三十七条（节选）　下列事项由市人民代表大会常务委员会制定地方性法规：（一）对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的；（二）市人民代表大会授权常务委员会作规定的；（三）法律规定可以由设区的市制定地方性法规的。
按项核对地方立法事项
-/
def check_91a94061c1d1_37 : Rule :=
  ⟨"下列事项由市人民代表大会常务委员会制定地方性法规：", .legislation, ["对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作具体规定的", "市人民代表大会授权常务委员会作规定的", "法律规定可以由设区的市制定地方性法规的"]⟩
theorem rule_91a94061c1d1_37 (i : Nat) (e : Evidence) :
    review check_91a94061c1d1_37 i e = positive check_91a94061c1d1_37.mode ↔
    e.scope check_91a94061c1d1_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91a94061c1d1_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_91a94061c1d1_37 i e
example : tests check_91a94061c1d1_37 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第三十六条（节选）　客家围龙屋保护资金应当重点保障列入保护名录客家围龙屋的保护利用，并主要用于以下支出：（一）保护规划编制的费用；（二）客家围龙屋的维护修缮费用；（三）调查、认定及档案管理的费用；（四）保护管理信息系统建设和维护的费用；（五）编制维修、设计方案的费用；（六）保护标识制作、设置的费用；（七）促进客家围龙屋合理利用的费用；（八）培训古民居建筑工匠，培育和引进传统建筑保护专业人才的费用；（九）奖励补助措施的费用；（十）其他保护所需的必要费用。
按项核对办理要求
-/
def check_45641bf89798_36 : Rule :=
  ⟨"客家围龙屋保护资金应当重点保障列入保护名录客家围龙屋的保护利用，并主要用于以下支出：", .duty, ["保护规划编制的费用", "客家围龙屋的维护修缮费用", "调查、认定及档案管理的费用", "保护管理信息系统建设和维护的费用", "编制维修、设计方案的费用", "保护标识制作、设置的费用", "促进客家围龙屋合理利用的费用", "培训古民居建筑工匠，培育和引进传统建筑保护专业人才的费用", "奖励补助措施的费用", "其他保护所需的必要费用"]⟩
theorem rule_45641bf89798_36 (i : Nat) (e : Evidence) :
    review check_45641bf89798_36 i e = positive check_45641bf89798_36.mode ↔
    e.scope check_45641bf89798_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_45641bf89798_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_45641bf89798_36 i e
example : tests check_45641bf89798_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第十八条（节选）　市、县级人民政府可以组织和引导企业、个人和相关单位开展下列活动，促进客家菜的推广交流：（一）走出本地，向外拓展业务，赴客属、客商集中的国家或者地区开展客家菜饮食文化交流与宣传，推介客家菜美食，扩大客家菜的影响力；（二）与潮州菜（潮汕菜）、广府菜以及全国各大菜系交流合作，借鉴外来菜系的食材采用和烹饪方式，推广客家菜食材、菜品和制作技艺；（三）开设客家菜饮食文化专题展览；（四）举办或者参加全国性客家菜大赛、全球性客家菜大赛等赛事。
按项核对可选方式
-/
def check_825d5d748cb5_18 : Rule :=
  ⟨"市、县级人民政府可以组织和引导企业、个人和相关单位开展下列活动，促进客家菜的推广交流：", .option, ["走出本地，向外拓展业务，赴客属、客商集中的国家或者地区开展客家菜饮食文化交流与宣传，推介客家菜美食，扩大客家菜的影响力", "与潮州菜（潮汕菜）、广府菜以及全国各大菜系交流合作，借鉴外来菜系的食材采用和烹饪方式，推广客家菜食材、菜品和制作技艺", "开设客家菜饮食文化专题展览", "举办或者参加全国性客家菜大赛、全球性客家菜大赛等赛事"]⟩
theorem rule_825d5d748cb5_18 (i : Nat) (e : Evidence) :
    review check_825d5d748cb5_18 i e = positive check_825d5d748cb5_18.mode ↔
    e.scope check_825d5d748cb5_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_825d5d748cb5_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_825d5d748cb5_18 i e
example : tests check_825d5d748cb5_18 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第十八条（节选）　在文明旅游方面，自觉遵守下列规定：（一）尊重当地风俗习惯、文化传统和宗教信仰，遵守景区景点管理规定；（二）爱护文物古迹、风景名胜等旅游资源，不得以刻划、涂污等方式损坏文物古迹；（三）保护生态环境，不乱扔废弃物；（四）旅游经营者不得实施强制交易行为；（五）其他文明旅游行为规范。
按项核对办理规定
-/
def check_33f646c2e048_18 : Rule :=
  ⟨"在文明旅游方面，自觉遵守下列规定：", .standard, ["尊重当地风俗习惯、文化传统和宗教信仰，遵守景区景点管理规定", "爱护文物古迹、风景名胜等旅游资源，不得以刻划、涂污等方式损坏文物古迹", "保护生态环境，不乱扔废弃物", "旅游经营者不得实施强制交易行为", "其他文明旅游行为规范"]⟩
theorem rule_33f646c2e048_18 (i : Nat) (e : Evidence) :
    review check_33f646c2e048_18 i e = positive check_33f646c2e048_18.mode ↔
    e.scope check_33f646c2e048_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_33f646c2e048_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_33f646c2e048_18 i e
example : tests check_33f646c2e048_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第二十条（节选）　在维护校园文明方面，自觉遵守下列规定:（一）坚持立德树人，培养德智体美劳全面发展的社会主义建设者和接班人，培育优良校风、教风、学风；（二）加强法治和安全宣传教育，加强校园欺凌行为的预防治理，建设安全文明校园，维护校园以及周边安全环境；（三）加强道德教育，开展主题实践活动，加大典型宣传力度，弘扬中华优秀传统文化；（四）加强礼仪礼节教育和心理健康教育，培育文明行为习惯；（五）教育主管部门应当支持、指导、监督学校及其教师依法依规实施教育惩戒，学校及其教师对违反校规校纪的学生依法依规实施教育惩戒；（六）学校应当加强师德师风建设，规范教育教学活动，教师不得对学生实施体罚、变相体罚或者其他侮辱人格尊严的行为；（七）学生、家长、监护人以及其他人员，应当尊师重教，不得实施扰乱教学秩序和危害师生人身财产安全的行为；（八）其他校园文明行为规范。
按项核对办理规定
-/
def check_33f646c2e048_20 : Rule :=
  ⟨"在维护校园文明方面，自觉遵守下列规定:", .standard, ["坚持立德树人，培养德智体美劳全面发展的社会主义建设者和接班人，培育优良校风、教风、学风", "加强法治和安全宣传教育，加强校园欺凌行为的预防治理，建设安全文明校园，维护校园以及周边安全环境", "加强道德教育，开展主题实践活动，加大典型宣传力度，弘扬中华优秀传统文化", "加强礼仪礼节教育和心理健康教育，培育文明行为习惯", "教育主管部门应当支持、指导、监督学校及其教师依法依规实施教育惩戒，学校及其教师对违反校规校纪的学生依法依规实施教育惩戒", "学校应当加强师德师风建设，规范教育教学活动，教师不得对学生实施体罚、变相体罚或者其他侮辱人格尊严的行为", "学生、家长、监护人以及其他人员，应当尊师重教，不得实施扰乱教学秩序和危害师生人身财产安全的行为", "其他校园文明行为规范"]⟩
theorem rule_33f646c2e048_20 (i : Nat) (e : Evidence) :
    review check_33f646c2e048_20 i e = positive check_33f646c2e048_20.mode ↔
    e.scope check_33f646c2e048_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_33f646c2e048_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_33f646c2e048_20 i e
example : tests check_33f646c2e048_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第二十六条（节选）　在传承客家优秀传统文化方面，倡导下列行为：（一）传承客家传统美德，弘扬良好家风、家训，发扬客家人爱国爱乡、吃苦耐劳、开拓进取、崇先报本、崇文重教、忠厚传家、和衷共济等优秀精神品质；（二）保护和传承客家方言、客家民间艺术、客家传统技艺以及客家民俗文化等，支持客家山歌、广东汉剧等传统艺术形式的发展与创新，鼓励申报各级各类非物质文化遗产代表性项目和代表性传承人，推进客家传统节日振兴工程；（三）加强对文物保护单位、历史文化街区、历史文化名镇名村、历史建筑等的保护，鼓励捐献客家文物，或者将客家文物交付有关部门使用；（四）其他客家优秀传统文化传承行为。
按项核对政策支持
-/
def check_33f646c2e048_26 : Rule :=
  ⟨"在传承客家优秀传统文化方面，倡导下列行为：", .support, ["传承客家传统美德，弘扬良好家风、家训，发扬客家人爱国爱乡、吃苦耐劳、开拓进取、崇先报本、崇文重教、忠厚传家、和衷共济等优秀精神品质", "保护和传承客家方言、客家民间艺术、客家传统技艺以及客家民俗文化等，支持客家山歌、广东汉剧等传统艺术形式的发展与创新，鼓励申报各级各类非物质文化遗产代表性项目和代表性传承人，推进客家传统节日振兴工程", "加强对文物保护单位、历史文化街区、历史文化名镇名村、历史建筑等的保护，鼓励捐献客家文物，或者将客家文物交付有关部门使用", "其他客家优秀传统文化传承行为"]⟩
theorem rule_33f646c2e048_26 (i : Nat) (e : Evidence) :
    review check_33f646c2e048_26 i e = positive check_33f646c2e048_26.mode ↔
    e.scope check_33f646c2e048_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_33f646c2e048_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_33f646c2e048_26 i e
example : tests check_33f646c2e048_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第二十七条（节选）　在展现足球之乡风采方面，倡导下列行为：（一）举办各级各类社会足球赛事活动，发动社会各界参与，营造良好足球氛围，促进全民健身和体育锻炼；（二）开展公益性足球培训活动，举办足球技能启蒙、足球运动健康公益讲座和培训，组织社区家庭足球赛、少年儿童足球赛等趣味性比赛；（三）发挥足球文化遗产资源优势，推进体现梅州足球历史的文物保护工程建设；（四）参与足球运动时尊重对手、队友和裁判员，发扬公平竞赛精神，传承团结、拼搏、刻苦、进取的球乡精神；（五）其他展现足球之乡风采的文明行为。
按项核对政策支持
-/
def check_33f646c2e048_27 : Rule :=
  ⟨"在展现足球之乡风采方面，倡导下列行为：", .support, ["举办各级各类社会足球赛事活动，发动社会各界参与，营造良好足球氛围，促进全民健身和体育锻炼", "开展公益性足球培训活动，举办足球技能启蒙、足球运动健康公益讲座和培训，组织社区家庭足球赛、少年儿童足球赛等趣味性比赛", "发挥足球文化遗产资源优势，推进体现梅州足球历史的文物保护工程建设", "参与足球运动时尊重对手、队友和裁判员，发扬公平竞赛精神，传承团结、拼搏、刻苦、进取的球乡精神", "其他展现足球之乡风采的文明行为"]⟩
theorem rule_33f646c2e048_27 (i : Nat) (e : Evidence) :
    review check_33f646c2e048_27 i e = positive check_33f646c2e048_27.mode ↔
    e.scope check_33f646c2e048_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_33f646c2e048_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_33f646c2e048_27 i e
example : tests check_33f646c2e048_27 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第十四条（节选）　高等院校体育学院（足球学院）开展以下工作：（一）为青训工作提供专业技术指导；（二）培训足球教师、教练员、裁判员、管理人员等人员；（三）选派裁判员、管理人员参与青少年足球赛事服务；（四）组建男、女校队，参加国内、国际赛事。
按项核对列明工作
-/
def check_3a98f472df22_14 : Rule :=
  ⟨"高等院校体育学院（足球学院）开展以下工作：", .task, ["为青训工作提供专业技术指导", "培训足球教师、教练员、裁判员、管理人员等人员", "选派裁判员、管理人员参与青少年足球赛事服务", "组建男、女校队，参加国内、国际赛事"]⟩
theorem rule_3a98f472df22_14 (i : Nat) (e : Evidence) :
    review check_3a98f472df22_14 i e = positive check_3a98f472df22_14.mode ↔
    e.scope check_3a98f472df22_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a98f472df22_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a98f472df22_14 i e
example : tests check_3a98f472df22_14 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
