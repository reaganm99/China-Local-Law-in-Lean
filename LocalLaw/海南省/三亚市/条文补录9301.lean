import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第九条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）法律规定由市人民代表大会制定地方性法规的事项；（二）市人民代表大会及其常务委员会立法制度；（三）本市特别重大事项；（四）市人民代表大会认为应当由其制定地方性法规的事项。
按项核对地方立法事项
-/
def check_f499fe853f4c_9 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["法律规定由市人民代表大会制定地方性法规的事项", "市人民代表大会及其常务委员会立法制度", "本市特别重大事项", "市人民代表大会认为应当由其制定地方性法规的事项"]⟩
theorem rule_f499fe853f4c_9 (i : Nat) (e : Evidence) :
    review check_f499fe853f4c_9 i e = positive check_f499fe853f4c_9.mode ↔
    e.scope check_f499fe853f4c_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f499fe853f4c_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f499fe853f4c_9 i e
example : tests check_f499fe853f4c_9 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第二十条（节选）　对历史建筑按照下列规定实施分类保护：（一）历史文化价值高或者科学、艺术价值高，具有典型代表性的历史建筑，认定为一类历史建筑，不得改变建筑原有的立面造型、表面材质、色调、结构体系、平面布局和有特色的室内装饰；（二）历史文化价值较高或者科学、艺术价值较高，具有一定代表性的历史建筑，认定为二类历史建筑，不得改变建筑原有的立面造型、表面材质、色调和主要平面布局;（三）具有一定的历史文化或者科学、艺术价值的历史建筑，认定为三类历史建筑，不得改变建筑原有的立面造型、表面材质和色调。
按项核对办理规定
-/
def check_f3a2a7d50f39_20 : Rule :=
  ⟨"对历史建筑按照下列规定实施分类保护：", .standard, ["历史文化价值高或者科学、艺术价值高，具有典型代表性的历史建筑，认定为一类历史建筑，不得改变建筑原有的立面造型、表面材质、色调、结构体系、平面布局和有特色的室内装饰", "历史文化价值较高或者科学、艺术价值较高，具有一定代表性的历史建筑，认定为二类历史建筑，不得改变建筑原有的立面造型、表面材质、色调和主要平面布局", "具有一定的历史文化或者科学、艺术价值的历史建筑，认定为三类历史建筑，不得改变建筑原有的立面造型、表面材质和色调"]⟩
theorem rule_f3a2a7d50f39_20 (i : Nat) (e : Evidence) :
    review check_f3a2a7d50f39_20 i e = positive check_f3a2a7d50f39_20.mode ↔
    e.scope check_f3a2a7d50f39_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f3a2a7d50f39_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f3a2a7d50f39_20 i e
example : tests check_f3a2a7d50f39_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第二十八条（节选）　在历史文化名镇、名村核心保护范围内开展下列活动，应当保护其传统格局、历史风貌和历史建筑，并制订历史文化保护方案，依法办理相关手续：（一）开设店铺；（二）从事住宿、餐饮、娱乐业；（三）开办博物馆、展览馆、民俗传习馆所；（四）举办大型表演活动；（五）拍摄电影、电视；（六）设置广告、标牌；（七）其他可能影响传统格局、历史风貌或者历史建筑的经营活动。
按项核对办理要求
-/
def check_f3a2a7d50f39_28 : Rule :=
  ⟨"在历史文化名镇、名村核心保护范围内开展下列活动，应当保护其传统格局、历史风貌和历史建筑，并制订历史文化保护方案，依法办理相关手续：", .duty, ["开设店铺", "从事住宿、餐饮、娱乐业", "开办博物馆、展览馆、民俗传习馆所", "举办大型表演活动", "拍摄电影、电视", "设置广告、标牌", "其他可能影响传统格局、历史风貌或者历史建筑的经营活动"]⟩
theorem rule_f3a2a7d50f39_28 (i : Nat) (e : Evidence) :
    review check_f3a2a7d50f39_28 i e = positive check_f3a2a7d50f39_28.mode ↔
    e.scope check_f3a2a7d50f39_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f3a2a7d50f39_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f3a2a7d50f39_28 i e
example : tests check_f3a2a7d50f39_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第二十五条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）关于年度环境状况和环境保护目标完成情况的报告；（四）关于国有资产管理情况的报告；（五）关于政府债务管理情况的报告；（六）执法检查报告；（七）关于市人民代表大会会议主席团交付审议的代表提出的议案办理情况的报告；（八）关于市人民代表大会会议代表建议、批评和意见办理情况的报告；（九）关于备案审查工作情况的报告；（十）其他报告。
按项核对审议与决定事项
-/
def check_5c7e6830570b_25 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "关于年度环境状况和环境保护目标完成情况的报告", "关于国有资产管理情况的报告", "关于政府债务管理情况的报告", "执法检查报告", "关于市人民代表大会会议主席团交付审议的代表提出的议案办理情况的报告", "关于市人民代表大会会议代表建议、批评和意见办理情况的报告", "关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_5c7e6830570b_25 (i : Nat) (e : Evidence) :
    review check_5c7e6830570b_25 i e = positive check_5c7e6830570b_25.mode ↔
    e.scope check_5c7e6830570b_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c7e6830570b_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c7e6830570b_25 i e
example : tests check_5c7e6830570b_25 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
