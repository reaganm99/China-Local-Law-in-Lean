import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第二十八条（节选）　鼓励、支持公民、法人和其他组织在历史文化街区保护范围内开展下列活动：（一）设立博物馆、陈列馆、纪念馆；（二）开展民间艺术表演活动；（三）设置非物质文化遗产代表性传承人工作室、传习所等；（四）制作、经营传统手工艺品；（五）开办、经营文化客栈、民俗客栈、特色餐饮；（六）制作、销售旅游纪念品、传统特色产品；（七）其他保护性利用活动。
按项核对政策支持
-/
def check_cea88217bc4f_28 : Rule :=
  ⟨"鼓励、支持公民、法人和其他组织在历史文化街区保护范围内开展下列活动：", .support, ["设立博物馆、陈列馆、纪念馆", "开展民间艺术表演活动", "设置非物质文化遗产代表性传承人工作室、传习所等", "制作、经营传统手工艺品", "开办、经营文化客栈、民俗客栈、特色餐饮", "制作、销售旅游纪念品、传统特色产品", "其他保护性利用活动"]⟩
theorem rule_cea88217bc4f_28 (i : Nat) (e : Evidence) :
    review check_cea88217bc4f_28 i e = positive check_cea88217bc4f_28.mode ↔
    e.scope check_cea88217bc4f_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cea88217bc4f_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cea88217bc4f_28 i e
example : tests check_cea88217bc4f_28 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第三十条（节选）　住房城乡建设主管部门应当根据历史建筑的历史文化、科学、艺术价值以及存续年份、完好程度等情况，按照下列规定确定历史建筑保护类别和相应的保护要求，实行分类保护：（一）历史文化价值高或者科学、艺术价值高，具有典型代表性的历史建筑，其建筑的外部风貌、主要平面布局、特色结构和构件不得改变；（二）历史文化价值较高或者科学、艺术价值较高，具有一定代表性的历史建筑，其建筑的外部风貌、特色结构和构件不得改变；（三）具有一定的历史文化或者科学、艺术价值的历史建筑，其建筑的主要外部风貌、特色构件不得改变。
按项核对办理要求
-/
def check_cea88217bc4f_30 : Rule :=
  ⟨"住房城乡建设主管部门应当根据历史建筑的历史文化、科学、艺术价值以及存续年份、完好程度等情况，按照下列规定确定历史建筑保护类别和相应的保护要求，实行分类保护：", .duty, ["历史文化价值高或者科学、艺术价值高，具有典型代表性的历史建筑，其建筑的外部风貌、主要平面布局、特色结构和构件不得改变", "历史文化价值较高或者科学、艺术价值较高，具有一定代表性的历史建筑，其建筑的外部风貌、特色结构和构件不得改变", "具有一定的历史文化或者科学、艺术价值的历史建筑，其建筑的主要外部风貌、特色构件不得改变"]⟩
theorem rule_cea88217bc4f_30 (i : Nat) (e : Evidence) :
    review check_cea88217bc4f_30 i e = positive check_cea88217bc4f_30.mode ↔
    e.scope check_cea88217bc4f_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cea88217bc4f_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cea88217bc4f_30 i e
example : tests check_cea88217bc4f_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文节选
第十八条（节选）　禁止携带犬只进入下列区域、场所：（一）禁止养犬区域；（二）博物馆、展览馆、图书馆、档案馆、影剧院和体育场馆等文化体育场所；（三）学生上学、放学高峰期的幼儿园和中小学校门口；（四）除出租汽车外的公共交通工具和候车室；（五）公园、广场中明确禁止携带犬只进入的区域；（六）法律、法规规定的其他区域、场所。
按项核对明列禁止
-/
def check_70207eab974d_18 : Rule :=
  ⟨"禁止携带犬只进入下列区域、场所：", .ban, ["禁止养犬区域", "博物馆、展览馆、图书馆、档案馆、影剧院和体育场馆等文化体育场所", "学生上学、放学高峰期的幼儿园和中小学校门口", "除出租汽车外的公共交通工具和候车室", "公园、广场中明确禁止携带犬只进入的区域", "法律、法规规定的其他区域、场所"]⟩
theorem rule_70207eab974d_18 (i : Nat) (e : Evidence) :
    review check_70207eab974d_18 i e = positive check_70207eab974d_18.mode ↔
    e.scope check_70207eab974d_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_70207eab974d_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_70207eab974d_18 i e
example : tests check_70207eab974d_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第七条（节选）　下列事项由市人民代表大会制定地方性法规：（一）法律规定由市人民代表大会作出规定的事项；（二）规定本市特别重大的事项。
按项核对地方立法事项
-/
def check_89df44f09412_7 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["法律规定由市人民代表大会作出规定的事项", "规定本市特别重大的事项"]⟩
theorem rule_89df44f09412_7 (i : Nat) (e : Evidence) :
    review check_89df44f09412_7 i e = positive check_89df44f09412_7.mode ↔
    e.scope check_89df44f09412_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_89df44f09412_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_89df44f09412_7 i e
example : tests check_89df44f09412_7 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第二十八条（节选）　鼓励单位和个人在古镇范围内开展下列活动：（一）设立各种类型的博物馆、展览馆；（二）设立传统手工作坊，制作民间工艺品和旅游产品；（三）民间艺术表演；（四）民间工艺品收藏、交易、展示；（五）其他具有地方特色的相关活动。
按项核对政策支持
-/
def check_ce885d2d1320_28 : Rule :=
  ⟨"鼓励单位和个人在古镇范围内开展下列活动：", .support, ["设立各种类型的博物馆、展览馆", "设立传统手工作坊，制作民间工艺品和旅游产品", "民间艺术表演", "民间工艺品收藏、交易、展示", "其他具有地方特色的相关活动"]⟩
theorem rule_ce885d2d1320_28 (i : Nat) (e : Evidence) :
    review check_ce885d2d1320_28 i e = positive check_ce885d2d1320_28.mode ↔
    e.scope check_ce885d2d1320_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce885d2d1320_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ce885d2d1320_28 i e
example : tests check_ce885d2d1320_28 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
