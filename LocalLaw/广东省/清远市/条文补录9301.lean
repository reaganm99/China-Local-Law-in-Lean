import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第三十七条（节选）　物业服务收费实行包干制的，物业服务人不得向业主分摊已列入物业服务定价成本的下列费用：（一）物业服务人办公、生活的自用水电费用；（二）物业管理区域绿化养护、园林水池喷泉、值班室、保安亭的水电费用；（三）在物业管理区域开展喜庆、宣传、装饰等公共活动的水电费用；（四）利用物业共用部位、共用设施设备开展经营活动的水电费用；（五）法律法规规定或者物业服务合同约定不应当由业主分摊的其他费用。
按项核对明列禁止
-/
def check_5f4a28452e50_37 : Rule :=
  ⟨"物业服务收费实行包干制的，物业服务人不得向业主分摊已列入物业服务定价成本的下列费用：", .ban, ["物业服务人办公、生活的自用水电费用", "物业管理区域绿化养护、园林水池喷泉、值班室、保安亭的水电费用", "在物业管理区域开展喜庆、宣传、装饰等公共活动的水电费用", "利用物业共用部位、共用设施设备开展经营活动的水电费用", "法律法规规定或者物业服务合同约定不应当由业主分摊的其他费用"]⟩
theorem rule_5f4a28452e50_37 (i : Nat) (e : Evidence) :
    review check_5f4a28452e50_37 i e = positive check_5f4a28452e50_37.mode ↔
    e.scope check_5f4a28452e50_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f4a28452e50_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5f4a28452e50_37 i e
example : tests check_5f4a28452e50_37 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第五十二条（节选）　物业共用设施设备的维修、更新、改造费用，除法定或者约定应当由建设单位或者物业服务人承担外，不能使用物业专项维修资金的，按照下列规定处理：（一）物业管理区域全体业主共有的物业共用部位、共用设施设备，由全体业主按照各自拥有房屋建筑面积的比例共同承担；（二）单幢房屋内业主共有的物业共用部位、共用设施设备，由该幢房屋的全体业主按照各自拥有房屋建筑面积的比例共同承担；（三）一个单元内业主共有的物业共用部位、共用设施设备，由单元内的业主按照各自拥有房屋建筑面积的比例共同承担。
按项核对办理要求
-/
def check_5f4a28452e50_52 : Rule :=
  ⟨"物业共用设施设备的维修、更新、改造费用，除法定或者约定应当由建设单位或者物业服务人承担外，不能使用物业专项维修资金的，按照下列规定处理：", .duty, ["物业管理区域全体业主共有的物业共用部位、共用设施设备，由全体业主按照各自拥有房屋建筑面积的比例共同承担", "单幢房屋内业主共有的物业共用部位、共用设施设备，由该幢房屋的全体业主按照各自拥有房屋建筑面积的比例共同承担", "一个单元内业主共有的物业共用部位、共用设施设备，由单元内的业主按照各自拥有房屋建筑面积的比例共同承担"]⟩
theorem rule_5f4a28452e50_52 (i : Nat) (e : Evidence) :
    review check_5f4a28452e50_52 i e = positive check_5f4a28452e50_52.mode ↔
    e.scope check_5f4a28452e50_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f4a28452e50_52 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5f4a28452e50_52 i e
example : tests check_5f4a28452e50_52 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第五十六条（节选）　业主大会成立前，需要利用物业共有部位、共有设施设备进行经营的，应当在前期物业服务合同或者临时管理规约中明确下列事项：（一）可以开展经营的场地范围；（二）公共收益的财务管理要求、审计办法；（三）相关合同、会计凭证等档案的建立、公示及查询办法；（四）每季度公示公共收益收支情况；（五）物业服务企业管理服务费用或者委托经营成本的标准；（六）公共收益的使用范围、程序、方法；（七）对可能影响业主公共利益的经营性活动的禁止性要求。
按项核对办理要求
-/
def check_5f4a28452e50_56 : Rule :=
  ⟨"业主大会成立前，需要利用物业共有部位、共有设施设备进行经营的，应当在前期物业服务合同或者临时管理规约中明确下列事项：", .duty, ["可以开展经营的场地范围", "公共收益的财务管理要求、审计办法", "相关合同、会计凭证等档案的建立、公示及查询办法", "每季度公示公共收益收支情况", "物业服务企业管理服务费用或者委托经营成本的标准", "公共收益的使用范围、程序、方法", "对可能影响业主公共利益的经营性活动的禁止性要求"]⟩
theorem rule_5f4a28452e50_56 (i : Nat) (e : Evidence) :
    review check_5f4a28452e50_56 i e = positive check_5f4a28452e50_56.mode ↔
    e.scope check_5f4a28452e50_56.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f4a28452e50_56 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5f4a28452e50_56 i e
example : tests check_5f4a28452e50_56 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第五十八条（节选）　按照业主大会决定使用公共收益的，可以用于以下方面：（一）维修、更新、改造、增设物业共用部位、共用设施设备；（二）开展业主公益活动；（三）业主委员会或者物业管理委员会的工作经费、津贴以及聘用专职工作人员的薪酬；（四）补充物业专项维修资金；（五）业主大会议事规则和管理规约约定的其他事项。
按项核对可选方式
-/
def check_5f4a28452e50_58 : Rule :=
  ⟨"按照业主大会决定使用公共收益的，可以用于以下方面：", .option, ["维修、更新、改造、增设物业共用部位、共用设施设备", "开展业主公益活动", "业主委员会或者物业管理委员会的工作经费、津贴以及聘用专职工作人员的薪酬", "补充物业专项维修资金", "业主大会议事规则和管理规约约定的其他事项"]⟩
theorem rule_5f4a28452e50_58 (i : Nat) (e : Evidence) :
    review check_5f4a28452e50_58 i e = positive check_5f4a28452e50_58.mode ↔
    e.scope check_5f4a28452e50_58.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f4a28452e50_58 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5f4a28452e50_58 i e
example : tests check_5f4a28452e50_58 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第二十四条（节选）　下列事项由市人民代表大会制定地方性法规：（一）规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的；（二）规定市人民代表大会及其常务委员会立法程序的；（三）其他必须由市人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_90a8829823c6_24 : Rule :=
  ⟨"下列事项由市人民代表大会制定地方性法规：", .legislation, ["规定本市城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面特别重大事项的", "规定市人民代表大会及其常务委员会立法程序的", "其他必须由市人民代表大会制定地方性法规的"]⟩
theorem rule_90a8829823c6_24 (i : Nat) (e : Evidence) :
    review check_90a8829823c6_24 i e = positive check_90a8829823c6_24.mode ↔
    e.scope check_90a8829823c6_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_90a8829823c6_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_90a8829823c6_24 i e
example : tests check_90a8829823c6_24 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第三十九条（节选）　下列事项由常务委员会制定地方性法规：（一）对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作出具体规定的；（二）市人民代表大会授权常务委员会作出规定的；（三）法律规定其他可以由设区的市作出规定的。
按项核对地方立法事项
-/
def check_90a8829823c6_39 : Rule :=
  ⟨"下列事项由常务委员会制定地方性法规：", .legislation, ["对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项作出具体规定的", "市人民代表大会授权常务委员会作出规定的", "法律规定其他可以由设区的市作出规定的"]⟩
theorem rule_90a8829823c6_39 (i : Nat) (e : Evidence) :
    review check_90a8829823c6_39 i e = positive check_90a8829823c6_39.mode ↔
    e.scope check_90a8829823c6_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_90a8829823c6_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_90a8829823c6_39 i e
example : tests check_90a8829823c6_39 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文节选
第九条（节选）　建设工程的施工单位应当配备施工现场建筑垃圾管理人员，采取污染防治措施，按照下列规定加强施工现场管理：（一）分类收集、堆放建筑垃圾；（二）及时处置建筑垃圾，不能及时处置的，落实防尘、防渗、防滑坡等措施；（三）对工程泥浆实施泥水分离，规范排放，有条件的应当进行干化处理；（四）硬化施工工地出入口道路，配备车辆冲洗设备，确保运输车辆净车出场；（五）法律、法规规定的其他要求。
按项核对办理要求
-/
def check_2fe13f818a82_9 : Rule :=
  ⟨"建设工程的施工单位应当配备施工现场建筑垃圾管理人员，采取污染防治措施，按照下列规定加强施工现场管理：", .duty, ["分类收集、堆放建筑垃圾", "及时处置建筑垃圾，不能及时处置的，落实防尘、防渗、防滑坡等措施", "对工程泥浆实施泥水分离，规范排放，有条件的应当进行干化处理", "硬化施工工地出入口道路，配备车辆冲洗设备，确保运输车辆净车出场", "法律、法规规定的其他要求"]⟩
theorem rule_2fe13f818a82_9 (i : Nat) (e : Evidence) :
    review check_2fe13f818a82_9 i e = positive check_2fe13f818a82_9.mode ↔
    e.scope check_2fe13f818a82_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2fe13f818a82_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2fe13f818a82_9 i e
example : tests check_2fe13f818a82_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第十九条（节选）　各级人民政府及有关部门应当科学规划，合理布局，建设完善下列公共设施：（一）公交站牌、交通标志标线等交通设施；（二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施；（三）盲道、坡道、电梯等无障碍设施和母婴室、爱心座椅、轮椅等便民设施；（四）“一米线”等文明引导标识；（五）公共厕所、垃圾收集处理等环卫设施；（六）广告栏、宣传栏等公益宣传设施；（七）公共图书馆、流动图书馆和公共阅报栏（屏）等全民阅读设施；（八）其他与文明行为促进有关的设施。
按项核对办理要求
-/
def check_d5f9d5512713_19 : Rule :=
  ⟨"各级人民政府及有关部门应当科学规划，合理布局，建设完善下列公共设施：", .duty, ["公交站牌、交通标志标线等交通设施", "人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施", "盲道、坡道、电梯等无障碍设施和母婴室、爱心座椅、轮椅等便民设施", "“一米线”等文明引导标识", "公共厕所、垃圾收集处理等环卫设施", "广告栏、宣传栏等公益宣传设施", "公共图书馆、流动图书馆和公共阅报栏（屏）等全民阅读设施", "其他与文明行为促进有关的设施"]⟩
theorem rule_d5f9d5512713_19 (i : Nat) (e : Evidence) :
    review check_d5f9d5512713_19 i e = positive check_d5f9d5512713_19.mode ↔
    e.scope check_d5f9d5512713_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5f9d5512713_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d5f9d5512713_19 i e
example : tests check_d5f9d5512713_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第十四条（节选）　非物质文化遗产代表性项目的代表性传承人应当依法履行义务，并享有下列权利：（一）开展传授、展示技艺、讲学、文艺创作、学术研究、整理出版等活动；（二）享受传承人补助经费；（三）申报专业技术职称；（四）在开展代表性项目的传承活动时，申请免费使用相关非物质文化遗产传承场所；（五）开展传承活动确有困难的，可以申请文化主管部门予以支持；（六）提出非物质文化遗产保护工作的意见、建议；（七）其他与非物质文化遗产保护相关的权利。
按项核对权利行使
-/
def check_c8746c05a9b6_14 : Rule :=
  ⟨"非物质文化遗产代表性项目的代表性传承人应当依法履行义务，并享有下列权利：", .right, ["开展传授、展示技艺、讲学、文艺创作、学术研究、整理出版等活动", "享受传承人补助经费", "申报专业技术职称", "在开展代表性项目的传承活动时，申请免费使用相关非物质文化遗产传承场所", "开展传承活动确有困难的，可以申请文化主管部门予以支持", "提出非物质文化遗产保护工作的意见、建议", "其他与非物质文化遗产保护相关的权利"]⟩
theorem rule_c8746c05a9b6_14 (i : Nat) (e : Evidence) :
    review check_c8746c05a9b6_14 i e = positive check_c8746c05a9b6_14.mode ↔
    e.scope check_c8746c05a9b6_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8746c05a9b6_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c8746c05a9b6_14 i e
example : tests check_c8746c05a9b6_14 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《清远市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a
原文节选
第二十条（节选）　对国家、省级非物质文化遗产代表性项目按照下列规定保护：（一）对国家级非物质文化遗产代表性项目，支持设立专题展示、传习场所或者非物质文化遗产馆，支持国家级代表性传承人设立名家工作室；（二）对省级非物质文化遗产代表性项目，根据需要设立专题展示、传习场所或者非物质文化遗产馆，支持省级代表性传承人设立名家工作室。
按项核对办理规定
-/
def check_c8746c05a9b6_20 : Rule :=
  ⟨"对国家、省级非物质文化遗产代表性项目按照下列规定保护：", .standard, ["对国家级非物质文化遗产代表性项目，支持设立专题展示、传习场所或者非物质文化遗产馆，支持国家级代表性传承人设立名家工作室", "对省级非物质文化遗产代表性项目，根据需要设立专题展示、传习场所或者非物质文化遗产馆，支持省级代表性传承人设立名家工作室"]⟩
theorem rule_c8746c05a9b6_20 (i : Nat) (e : Evidence) :
    review check_c8746c05a9b6_20 i e = positive check_c8746c05a9b6_20.mode ↔
    e.scope check_c8746c05a9b6_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8746c05a9b6_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c8746c05a9b6_20 i e
example : tests check_c8746c05a9b6_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
