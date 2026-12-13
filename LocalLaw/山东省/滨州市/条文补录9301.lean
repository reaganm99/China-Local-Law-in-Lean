import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第三条（节选）　吕剧文化保护传承对象，包括下列具有历史、文学、艺术、美学价值的吕剧传统文化表现形式和相关实物、场所：（一）吕剧的代表性剧目、音乐、表演技艺、唱腔以及民俗、方言；（二）与吕剧相关的化妆技艺以及乐器、服饰、道具等实物及其制作、使用技艺；（三）与吕剧相关的历史场所、文献档案、影音资料等；（四）其他需要保护传承的对象。
按项核对列明范围
-/
def check_a942eebba908_3 : Rule :=
  ⟨"吕剧文化保护传承对象，包括下列具有历史、文学、艺术、美学价值的吕剧传统文化表现形式和相关实物、场所：", .includeItem, ["吕剧的代表性剧目、音乐、表演技艺、唱腔以及民俗、方言", "与吕剧相关的化妆技艺以及乐器、服饰、道具等实物及其制作、使用技艺", "与吕剧相关的历史场所、文献档案、影音资料等", "其他需要保护传承的对象"]⟩
theorem rule_a942eebba908_3 (i : Nat) (e : Evidence) :
    review check_a942eebba908_3 i e = positive check_a942eebba908_3.mode ↔
    e.scope check_a942eebba908_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a942eebba908_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a942eebba908_3 i e
example : tests check_a942eebba908_3 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第八条（节选）　鼓励公民、法人和其他组织通过下列方式参与吕剧文化保护传承：（一）举办吕剧演出、提供设施场地、赞助吕剧活动、支持吕剧传播推广等；（二）整理、翻译、出版吕剧文献、典籍、影像等；（三）捐赠吕剧相关文献档案、影音资料、实物等；（四）资助其他吕剧文化保护传承活动。
按项核对政策支持
-/
def check_a942eebba908_8 : Rule :=
  ⟨"鼓励公民、法人和其他组织通过下列方式参与吕剧文化保护传承：", .support, ["举办吕剧演出、提供设施场地、赞助吕剧活动、支持吕剧传播推广等", "整理、翻译、出版吕剧文献、典籍、影像等", "捐赠吕剧相关文献档案、影音资料、实物等", "资助其他吕剧文化保护传承活动"]⟩
theorem rule_a942eebba908_8 (i : Nat) (e : Evidence) :
    review check_a942eebba908_8 i e = positive check_a942eebba908_8.mode ↔
    e.scope check_a942eebba908_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a942eebba908_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a942eebba908_8 i e
example : tests check_a942eebba908_8 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文节选
第十四条（节选）　市、有关县（市、区）人民政府文化和旅游主管部门可以采取下列措施，支持吕剧代表性传承人开展传承、传播活动：（一）提供必要的传承场所；（二）提供必要的经费资助；（三）组织开展交流、培训等活动；（四）支持其参与社会公益性活动；（五）支持其开展吕剧传承、传播活动的其他措施。
按项核对可选方式
-/
def check_a942eebba908_14 : Rule :=
  ⟨"市、有关县（市、区）人民政府文化和旅游主管部门可以采取下列措施，支持吕剧代表性传承人开展传承、传播活动：", .option, ["提供必要的传承场所", "提供必要的经费资助", "组织开展交流、培训等活动", "支持其参与社会公益性活动", "支持其开展吕剧传承、传播活动的其他措施"]⟩
theorem rule_a942eebba908_14 (i : Nat) (e : Evidence) :
    review check_a942eebba908_14 i e = positive check_a942eebba908_14.mode ↔
    e.scope check_a942eebba908_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a942eebba908_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a942eebba908_14 i e
example : tests check_a942eebba908_14 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第十一条（节选）　下列区域应当列入城市景观风貌保护重点地区：（一）城市重要功能区；（二）城市重要交通节点；（三）重要的滨水地区、山前地区；（四）历史文化街区、传统建筑风貌区及其他需要进行景观风貌控制的街道，城市广场、公园绿地以及相邻地区；（五）对城市景观风貌具有重要影响的其他区域。
按项核对办理要求
-/
def check_6b1adc7dcc75_11 : Rule :=
  ⟨"下列区域应当列入城市景观风貌保护重点地区：", .duty, ["城市重要功能区", "城市重要交通节点", "重要的滨水地区、山前地区", "历史文化街区、传统建筑风貌区及其他需要进行景观风貌控制的街道，城市广场、公园绿地以及相邻地区", "对城市景观风貌具有重要影响的其他区域"]⟩
theorem rule_6b1adc7dcc75_11 (i : Nat) (e : Evidence) :
    review check_6b1adc7dcc75_11 i e = positive check_6b1adc7dcc75_11.mode ↔
    e.scope check_6b1adc7dcc75_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6b1adc7dcc75_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6b1adc7dcc75_11 i e
example : tests check_6b1adc7dcc75_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第十二条（节选）　在海岸带范围内，下列区域应当划为严格保护区域：（一）自然保护区的核心保护区；（二）水产种质资源保护区的核心区；（三）重要滨海湿地和候鸟栖息地；（四）具有特殊保护价值的海岸、入海河口、海湾等；（五）其他按照法律、法规应当严格保护的区域。
按项核对办理要求
-/
def check_f21cdff5701b_12 : Rule :=
  ⟨"在海岸带范围内，下列区域应当划为严格保护区域：", .duty, ["自然保护区的核心保护区", "水产种质资源保护区的核心区", "重要滨海湿地和候鸟栖息地", "具有特殊保护价值的海岸、入海河口、海湾等", "其他按照法律、法规应当严格保护的区域"]⟩
theorem rule_f21cdff5701b_12 (i : Nat) (e : Evidence) :
    review check_f21cdff5701b_12 i e = positive check_f21cdff5701b_12.mode ↔
    e.scope check_f21cdff5701b_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f21cdff5701b_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f21cdff5701b_12 i e
example : tests check_f21cdff5701b_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第十三条（节选）　在海岸带范围内，下列区域应当划为限制开发区域：（一）水产种质资源保护区的实验区；（二）产卵场、索饵场、洄游通道等重要渔业水域；（三）滨海海岸生态廊道；（四）海岸侵蚀岸段和生态环境脆弱岸段；（五）其他按照法律、法规应当限制开发的区域。
按项核对办理要求
-/
def check_f21cdff5701b_13 : Rule :=
  ⟨"在海岸带范围内，下列区域应当划为限制开发区域：", .duty, ["水产种质资源保护区的实验区", "产卵场、索饵场、洄游通道等重要渔业水域", "滨海海岸生态廊道", "海岸侵蚀岸段和生态环境脆弱岸段", "其他按照法律、法规应当限制开发的区域"]⟩
theorem rule_f21cdff5701b_13 (i : Nat) (e : Evidence) :
    review check_f21cdff5701b_13 i e = positive check_f21cdff5701b_13.mode ↔
    e.scope check_f21cdff5701b_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f21cdff5701b_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f21cdff5701b_13 i e
example : tests check_f21cdff5701b_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《滨州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
原文节选
第十六条（节选）　使用管理单位应当对以下电梯实施重点管理，根据电梯运行的实际状况，增加自行检查的频次和维护保养的项目、频次：（一）整机使用年限超过十五年的；（二）故障频率高影响正常使用的；（三）公众聚集场所使用的；（四）超高层建筑使用的；（五）其他情形需要重点管理的。
按项核对办理要求
-/
def check_292afea25931_16 : Rule :=
  ⟨"使用管理单位应当对以下电梯实施重点管理，根据电梯运行的实际状况，增加自行检查的频次和维护保养的项目、频次：", .duty, ["整机使用年限超过十五年的", "故障频率高影响正常使用的", "公众聚集场所使用的", "超高层建筑使用的", "其他情形需要重点管理的"]⟩
theorem rule_292afea25931_16 (i : Nat) (e : Evidence) :
    review check_292afea25931_16 i e = positive check_292afea25931_16.mode ↔
    e.scope check_292afea25931_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_292afea25931_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_292afea25931_16 i e
example : tests check_292afea25931_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
