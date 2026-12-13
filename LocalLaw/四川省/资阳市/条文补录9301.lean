import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第十一条（节选）　鼓励金融机构在依法依规、风险可控的前提下，采取下列措施，创新金融产品，优化融资流程，提高融资效率，降低融资成本：（一）对信用良好且符合条件的民营企业、中小微企业提供免担保、利率优惠、审批快捷的融资服务，按市场化原则合理增加中长期信贷投放；（二）通过动产、知识产权、股权、保单、订单质押以及应收账款保理等融资担保形式，拓展市场主体融资渠道；（三）优化对民营企业、中小微企业等的贷款期限管理，依法依规开展无还本续贷业务；（四）加强与科技企业合作，运用金融科技手段为市场主体提供融资便利；（五）其他金融创新措施。
按项核对政策支持
-/
def check_e2b28ad575cd_11 : Rule :=
  ⟨"鼓励金融机构在依法依规、风险可控的前提下，采取下列措施，创新金融产品，优化融资流程，提高融资效率，降低融资成本：", .support, ["对信用良好且符合条件的民营企业、中小微企业提供免担保、利率优惠、审批快捷的融资服务，按市场化原则合理增加中长期信贷投放", "通过动产、知识产权、股权、保单、订单质押以及应收账款保理等融资担保形式，拓展市场主体融资渠道", "优化对民营企业、中小微企业等的贷款期限管理，依法依规开展无还本续贷业务", "加强与科技企业合作，运用金融科技手段为市场主体提供融资便利", "其他金融创新措施"]⟩
theorem rule_e2b28ad575cd_11 (i : Nat) (e : Evidence) :
    review check_e2b28ad575cd_11 i e = positive check_e2b28ad575cd_11.mode ↔
    e.scope check_e2b28ad575cd_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e2b28ad575cd_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e2b28ad575cd_11 i e
example : tests check_e2b28ad575cd_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第二十条（节选）　施工单位、资源化利用企业应当依照下列规定，优先安排建筑垃圾分类利用：（一）工程渣土，用于工程自身或者运输至其他工程用于基坑回填、低洼填平、堆山造景、绿地覆土、土地复耕等需要；（二）工程泥浆，用于建筑垃圾资源化利用企业回收生产利用，或者按照规范技术固化处理后用于基坑回填等需要；（三）工程弃料、拆除弃料、装修垃圾，用于建筑垃圾资源化利用企业回收生产利用等需要。
按项核对办理要求
-/
def check_5652cb56fbaf_20 : Rule :=
  ⟨"施工单位、资源化利用企业应当依照下列规定，优先安排建筑垃圾分类利用：", .duty, ["工程渣土，用于工程自身或者运输至其他工程用于基坑回填、低洼填平、堆山造景、绿地覆土、土地复耕等需要", "工程泥浆，用于建筑垃圾资源化利用企业回收生产利用，或者按照规范技术固化处理后用于基坑回填等需要", "工程弃料、拆除弃料、装修垃圾，用于建筑垃圾资源化利用企业回收生产利用等需要"]⟩
theorem rule_5652cb56fbaf_20 (i : Nat) (e : Evidence) :
    review check_5652cb56fbaf_20 i e = positive check_5652cb56fbaf_20.mode ↔
    e.scope check_5652cb56fbaf_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5652cb56fbaf_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5652cb56fbaf_20 i e
example : tests check_5652cb56fbaf_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《资阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd
原文节选
第二十六条（节选）　建设单位在销售物业时，应当以书面说明和图纸形式告知买受人，并在销售现场显著位置公示下列内容：（一）物业服务区域的范围；（二）前期物业服务合同和临时管理规约；（三）物业服务用房、业主委员会议事活动用房的位置、面积；（四）物业共有部分及共用设施设备的名称、位置及权属；（五）规划用于停放机动车、非机动车的车位、车库位置、数量、面积及权属；（六）规划的公共绿地的位置和面积；（七）生活垃圾收集站点、公厕等其他需要明示的场所和设施设备；（八）规划有调整的内容；（九）法律法规规定的其他事项。
按项核对办理要求
-/
def check_8a1feecfd901_26 : Rule :=
  ⟨"建设单位在销售物业时，应当以书面说明和图纸形式告知买受人，并在销售现场显著位置公示下列内容：", .duty, ["物业服务区域的范围", "前期物业服务合同和临时管理规约", "物业服务用房、业主委员会议事活动用房的位置、面积", "物业共有部分及共用设施设备的名称、位置及权属", "规划用于停放机动车、非机动车的车位、车库位置、数量、面积及权属", "规划的公共绿地的位置和面积", "生活垃圾收集站点、公厕等其他需要明示的场所和设施设备", "规划有调整的内容", "法律法规规定的其他事项"]⟩
theorem rule_8a1feecfd901_26 (i : Nat) (e : Evidence) :
    review check_8a1feecfd901_26 i e = positive check_8a1feecfd901_26.mode ↔
    e.scope check_8a1feecfd901_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8a1feecfd901_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8a1feecfd901_26 i e
example : tests check_8a1feecfd901_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
