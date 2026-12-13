import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《汕头市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014
原文节选
第二十一条（节选）　禁止在下列地区建设公墓：（一）耕地、林地；（二）城市公园、风景名胜区、文物保护区和自然保护区；（三）水库及河海堤防工程和水源保护区；（四）铁路和公路（国道、省道）两侧。
按项核对明列禁止
-/
def check_f739e30f605d_21 : Rule :=
  ⟨"禁止在下列地区建设公墓：", .ban, ["耕地、林地", "城市公园、风景名胜区、文物保护区和自然保护区", "水库及河海堤防工程和水源保护区", "铁路和公路（国道、省道）两侧"]⟩
theorem rule_f739e30f605d_21 (i : Nat) (e : Evidence) :
    review check_f739e30f605d_21 i e = positive check_f739e30f605d_21.mode ↔
    e.scope check_f739e30f605d_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f739e30f605d_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f739e30f605d_21 i e
example : tests check_f739e30f605d_21 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第三条（节选）　本条例保护传承的对象，包括下列具有历史、美学、艺术价值的潮剧表现形式以及相关的实物和场所：（一）潮剧的代表性剧目、剧本、唱腔、语言、音乐、曲谱、传统表演艺术、舞台美术等；（二）与潮剧密切相关的化妆技艺以及乐器、服装、道具、布景、盔头、头饰等制作技艺；（三）与潮剧密切相关的历史档案、文献资料、器具实物、场所设施；（四）潮剧特有的传统习俗；（五）与潮剧密切相关的其他保护传承对象。
按项核对列明范围
-/
def check_9eb90714e863_3 : Rule :=
  ⟨"本条例保护传承的对象，包括下列具有历史、美学、艺术价值的潮剧表现形式以及相关的实物和场所：", .includeItem, ["潮剧的代表性剧目、剧本、唱腔、语言、音乐、曲谱、传统表演艺术、舞台美术等", "与潮剧密切相关的化妆技艺以及乐器、服装、道具、布景、盔头、头饰等制作技艺", "与潮剧密切相关的历史档案、文献资料、器具实物、场所设施", "潮剧特有的传统习俗", "与潮剧密切相关的其他保护传承对象"]⟩
theorem rule_9eb90714e863_3 (i : Nat) (e : Evidence) :
    review check_9eb90714e863_3 i e = positive check_9eb90714e863_3.mode ↔
    e.scope check_9eb90714e863_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9eb90714e863_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9eb90714e863_3 i e
example : tests check_9eb90714e863_3 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第八条（节选）　市、区（县）人民政府应当采取下列措施，整治提升农村人居环境，建设宜居宜业健康乡村：（一）加强农村生活污水治理，因地制宜实施治理管控，强化建设运维管理，确保农村生活污水治理设施和管网有效运行，水质达标；（二）推行农村生活垃圾处理，逐步升级换代生活垃圾收运处置设施设备，建立分类投放、分类收集、分类运输、分类处理的农村生活垃圾管理系统，实现农村生活垃圾源头分类、源头减量和资源化利用；（三）推进农村厕所改造提升，按照粪便无害化处理的标准和要求配套建设或者改造卫生户厕，并配置与人口密度相适应的无害化卫生公共厕所，统筹治理农村厕所尾水和生活污水。
按项核对办理要求
-/
def check_35bcfddca7e8_8 : Rule :=
  ⟨"市、区（县）人民政府应当采取下列措施，整治提升农村人居环境，建设宜居宜业健康乡村：", .duty, ["加强农村生活污水治理，因地制宜实施治理管控，强化建设运维管理，确保农村生活污水治理设施和管网有效运行，水质达标", "推行农村生活垃圾处理，逐步升级换代生活垃圾收运处置设施设备，建立分类投放、分类收集、分类运输、分类处理的农村生活垃圾管理系统，实现农村生活垃圾源头分类、源头减量和资源化利用", "推进农村厕所改造提升，按照粪便无害化处理的标准和要求配套建设或者改造卫生户厕，并配置与人口密度相适应的无害化卫生公共厕所，统筹治理农村厕所尾水和生活污水"]⟩
theorem rule_35bcfddca7e8_8 (i : Nat) (e : Evidence) :
    review check_35bcfddca7e8_8 i e = positive check_35bcfddca7e8_8.mode ↔
    e.scope check_35bcfddca7e8_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_35bcfddca7e8_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_35bcfddca7e8_8 i e
example : tests check_35bcfddca7e8_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第十八条（节选）　架空电力线路的杆、塔基础占用土地的面积，按照下列规定计算：（一）塔以其基础外露部分外侧向外延伸1米所形成的四边形计算；（二）拉线杆、塔的主坑和拉线坑，按每坑2至3平方米计算；（三）用以保护杆、塔基础的围堰或者挡土墙，以其实际占用面积计算。
按项核对办理规定
-/
def check_efe8b96558f0_18 : Rule :=
  ⟨"架空电力线路的杆、塔基础占用土地的面积，按照下列规定计算：", .standard, ["塔以其基础外露部分外侧向外延伸1米所形成的四边形计算", "拉线杆、塔的主坑和拉线坑，按每坑2至3平方米计算", "用以保护杆、塔基础的围堰或者挡土墙，以其实际占用面积计算"]⟩
theorem rule_efe8b96558f0_18 (i : Nat) (e : Evidence) :
    review check_efe8b96558f0_18 i e = positive check_efe8b96558f0_18.mode ↔
    e.scope check_efe8b96558f0_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_efe8b96558f0_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_efe8b96558f0_18 i e
example : tests check_efe8b96558f0_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第三十六条（节选）　电力行政主管部门应当会同有关部门、电力设施所有人或者其委托的管理人采取下列措施，保护电力设施：（一）建立电力线路沿线群众护线组织，或者委托电力线路沿线的镇人民政府、街道办事处建立群众护线组织，并加强对群众护线组织的业务指导；（二）在林区和城镇、厂矿、学校、车站、码头、集贸市场等人口密集地段以及人员活动频繁地区的电力设施保护区的区界上设立标志，标明保护区的宽度和保护规定；（三）在架空电力线路穿越的国道、省道和车流量较大的县道以及铁路、航道、桥梁、水利工程设施的重要区段设立标志，标明电力线路保护区的宽度和导线距穿越物体之间的安全距离；（四）在电力线路设备平台保护区的区界上设立安全标志；（五）地下电缆、水底电缆敷设后，应当设立永久性标志，并将地下电缆、水底电缆所在位置书面通知有关部门。
按项核对办理要求
-/
def check_efe8b96558f0_36 : Rule :=
  ⟨"电力行政主管部门应当会同有关部门、电力设施所有人或者其委托的管理人采取下列措施，保护电力设施：", .duty, ["建立电力线路沿线群众护线组织，或者委托电力线路沿线的镇人民政府、街道办事处建立群众护线组织，并加强对群众护线组织的业务指导", "在林区和城镇、厂矿、学校、车站、码头、集贸市场等人口密集地段以及人员活动频繁地区的电力设施保护区的区界上设立标志，标明保护区的宽度和保护规定", "在架空电力线路穿越的国道、省道和车流量较大的县道以及铁路、航道、桥梁、水利工程设施的重要区段设立标志，标明电力线路保护区的宽度和导线距穿越物体之间的安全距离", "在电力线路设备平台保护区的区界上设立安全标志", "地下电缆、水底电缆敷设后，应当设立永久性标志，并将地下电缆、水底电缆所在位置书面通知有关部门"]⟩
theorem rule_efe8b96558f0_36 (i : Nat) (e : Evidence) :
    review check_efe8b96558f0_36 i e = positive check_efe8b96558f0_36.mode ↔
    e.scope check_efe8b96558f0_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_efe8b96558f0_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_efe8b96558f0_36 i e
example : tests check_efe8b96558f0_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第五条（节选）　行政执法监督机关应当对下列事项进行监督：（一）法律、法规、规章的执行情况；（二）行政执法机关及其行政执法人员是否符合法定资格；（三）行政执法行为是否合法、适当；（四）行政执法机关是否正确履行法定职责；（五）行政执法责任制、行政执法投诉制度的建立和执行情况；（六）对行政管理相对人违法行为的调查处理情况；（七）其他行政执法工作情况。
按项核对办理要求
-/
def check_b08768e9fe3f_5 : Rule :=
  ⟨"行政执法监督机关应当对下列事项进行监督：", .duty, ["法律、法规、规章的执行情况", "行政执法机关及其行政执法人员是否符合法定资格", "行政执法行为是否合法、适当", "行政执法机关是否正确履行法定职责", "行政执法责任制、行政执法投诉制度的建立和执行情况", "对行政管理相对人违法行为的调查处理情况", "其他行政执法工作情况"]⟩
theorem rule_b08768e9fe3f_5 (i : Nat) (e : Evidence) :
    review check_b08768e9fe3f_5 i e = positive check_b08768e9fe3f_5.mode ↔
    e.scope check_b08768e9fe3f_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b08768e9fe3f_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b08768e9fe3f_5 i e
example : tests check_b08768e9fe3f_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
