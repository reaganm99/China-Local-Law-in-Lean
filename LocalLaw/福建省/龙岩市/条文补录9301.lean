import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第十九条（节选）　市、县（市、区）人民政府应当采取措施保证中小学校、幼儿园按照规划进行建设，政府建设的中小学校、幼儿园建设资金按照下列渠道筹措：（一）财政拨款;（二）依法征收的城市教育费附加；（三）社会组织和个人的捐资;（四）法律、法规规定的其他渠道筹措的资金。
按项核对办理要求
-/
def check_7629b2acbbe3_19 : Rule :=
  ⟨"市、县（市、区）人民政府应当采取措施保证中小学校、幼儿园按照规划进行建设，政府建设的中小学校、幼儿园建设资金按照下列渠道筹措：", .duty, ["财政拨款", "依法征收的城市教育费附加", "社会组织和个人的捐资", "法律、法规规定的其他渠道筹措的资金"]⟩
theorem rule_7629b2acbbe3_19 (i : Nat) (e : Evidence) :
    review check_7629b2acbbe3_19 i e = positive check_7629b2acbbe3_19.mode ↔
    e.scope check_7629b2acbbe3_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7629b2acbbe3_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7629b2acbbe3_19 i e
example : tests check_7629b2acbbe3_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第六条（节选）　市人民代表大会及其常务委员会在不同上位法相抵触的前提下，根据本行政区域的实际情况，可以就城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定地方性法规：（一）为执行法律、行政法规和本省地方性法规，需要作具体规定的事项；（二）属于本市地方性事务需要制定地方性法规的事项。
按项核对地方立法事项
-/
def check_b974e8d83f89_6 : Rule :=
  ⟨"市人民代表大会及其常务委员会在不同上位法相抵触的前提下，根据本行政区域的实际情况，可以就城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规和本省地方性法规，需要作具体规定的事项", "属于本市地方性事务需要制定地方性法规的事项"]⟩
theorem rule_b974e8d83f89_6 (i : Nat) (e : Evidence) :
    review check_b974e8d83f89_6 i e = positive check_b974e8d83f89_6.mode ↔
    e.scope check_b974e8d83f89_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b974e8d83f89_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b974e8d83f89_6 i e
example : tests check_b974e8d83f89_6 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第七条（节选）　下列事项由市人民代表大会依照法定权限制定地方性法规：（一）法律规定由市人民代表大会规定的事项；（二）属于本市需要制定地方性法规的特别重大事项。
按项核对地方立法事项
-/
def check_b974e8d83f89_7 : Rule :=
  ⟨"下列事项由市人民代表大会依照法定权限制定地方性法规：", .legislation, ["法律规定由市人民代表大会规定的事项", "属于本市需要制定地方性法规的特别重大事项"]⟩
theorem rule_b974e8d83f89_7 (i : Nat) (e : Evidence) :
    review check_b974e8d83f89_7 i e = positive check_b974e8d83f89_7.mode ↔
    e.scope check_b974e8d83f89_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b974e8d83f89_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b974e8d83f89_7 i e
example : tests check_b974e8d83f89_7 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第二十六条（节选）　农村厕所粪污应当按照以下模式分类处置：（一）化粪池的尾水接入农村生活污水处理系统或者乡镇污水处理设施进行处理；（二）未纳入生活污水处理系统的，通过三格式化粪池处理后，其出水可以排入农田、林地、山地、湿地消纳吸收利用；（三）不能及时无害化处理或者资源化利用的，有关部门应当指导农户规范建设化粪池并定期组织农户清掏，确保不漏不堵。
按项核对办理要求
-/
def check_3599a8bb4526_26 : Rule :=
  ⟨"农村厕所粪污应当按照以下模式分类处置：", .duty, ["化粪池的尾水接入农村生活污水处理系统或者乡镇污水处理设施进行处理", "未纳入生活污水处理系统的，通过三格式化粪池处理后，其出水可以排入农田、林地、山地、湿地消纳吸收利用", "不能及时无害化处理或者资源化利用的，有关部门应当指导农户规范建设化粪池并定期组织农户清掏，确保不漏不堵"]⟩
theorem rule_3599a8bb4526_26 (i : Nat) (e : Evidence) :
    review check_3599a8bb4526_26 i e = positive check_3599a8bb4526_26.mode ↔
    e.scope check_3599a8bb4526_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3599a8bb4526_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3599a8bb4526_26 i e
example : tests check_3599a8bb4526_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第三十一条（节选）　责任人按下列规定确定：（一）村民的宅基地和居住地，村民或者使用人为责任人；（二）农村承包地，承包者或者经营者为责任人；（三）村范围内的道路、河流、沟渠、湖泊等公共空间，村民委员会为责任人；（四）集市、农贸市场，管理者为责任人；（五）旅游、餐饮、娱乐、商店、广场、公共绿地等公共场所，经营者和管理者为责任人；（六）各类法人及社会组织的办公和经营场所，该单位为责任人；（七）施工现场，施工单位为责任人。
按项核对办理规定
-/
def check_3599a8bb4526_31 : Rule :=
  ⟨"责任人按下列规定确定：", .standard, ["村民的宅基地和居住地，村民或者使用人为责任人", "农村承包地，承包者或者经营者为责任人", "村范围内的道路、河流、沟渠、湖泊等公共空间，村民委员会为责任人", "集市、农贸市场，管理者为责任人", "旅游、餐饮、娱乐、商店、广场、公共绿地等公共场所，经营者和管理者为责任人", "各类法人及社会组织的办公和经营场所，该单位为责任人", "施工现场，施工单位为责任人"]⟩
theorem rule_3599a8bb4526_31 (i : Nat) (e : Evidence) :
    review check_3599a8bb4526_31 i e = positive check_3599a8bb4526_31.mode ↔
    e.scope check_3599a8bb4526_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3599a8bb4526_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3599a8bb4526_31 i e
example : tests check_3599a8bb4526_31 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第十八条（节选）　对巡查或者其他途径发现的问题，市、县、乡三级河长应当按照下列规定处理：（一）属于自身职责范围或者应由本级人民政府相关主管部门处理的，应当及时处理或者协调督促相关单位按照职责分工予以处理；（二）依照职责应当由上级河长或者上级人民政府相关主管部门处理的，提请上一级河长协调处理；（三）依照职责应当由下级河长或者下级人民政府相关主管部门处理的，督促下一级河长处理。
按项核对办理要求
-/
def check_7a4ff55686e5_18 : Rule :=
  ⟨"对巡查或者其他途径发现的问题，市、县、乡三级河长应当按照下列规定处理：", .duty, ["属于自身职责范围或者应由本级人民政府相关主管部门处理的，应当及时处理或者协调督促相关单位按照职责分工予以处理", "依照职责应当由上级河长或者上级人民政府相关主管部门处理的，提请上一级河长协调处理", "依照职责应当由下级河长或者下级人民政府相关主管部门处理的，督促下一级河长处理"]⟩
theorem rule_7a4ff55686e5_18 (i : Nat) (e : Evidence) :
    review check_7a4ff55686e5_18 i e = positive check_7a4ff55686e5_18.mode ↔
    e.scope check_7a4ff55686e5_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7a4ff55686e5_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7a4ff55686e5_18 i e
example : tests check_7a4ff55686e5_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第十七条（节选）　县级文化主管部门可以通过聘请客家文化保护专职人员，或者通过政府购买服务方式委托相关专业人员承担下列职责：（一）负责收集、整理、统计辖区内客家文化资源的基础数据；（二）按照规定对保护名录对象进行巡查和保护；（三）宣传客家文化保护相关法律、法规和方针政策。
按项核对明列职责
-/
def check_c731c0733e39_17 : Rule :=
  ⟨"县级文化主管部门可以通过聘请客家文化保护专职人员，或者通过政府购买服务方式委托相关专业人员承担下列职责：", .role, ["负责收集、整理、统计辖区内客家文化资源的基础数据", "按照规定对保护名录对象进行巡查和保护", "宣传客家文化保护相关法律、法规和方针政策"]⟩
theorem rule_c731c0733e39_17 (i : Nat) (e : Evidence) :
    review check_c731c0733e39_17 i e = positive check_c731c0733e39_17.mode ↔
    e.scope check_c731c0733e39_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c731c0733e39_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c731c0733e39_17 i e
example : tests check_c731c0733e39_17 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第十四条（节选）　新建、改建、扩建建设项目应当按照下列要求建设海绵城市设施：（一）房屋建筑应当按照低影响开发要求规划建设雨水系统，提高雨水的积存和滞蓄能力；（二）人行道路、广场、停车场和运动场等地面公共服务设施建设，应当减少硬质铺装面积，采用透水铺装，并根据需要配套建设雨水收集利用设施，改变雨水快排、直排方式，增强对雨水的消纳功能；（三）公园和绿地建设应当因地制宜采取雨水花园、下凹式绿地、人工湿地、植草沟、雨水塘等低影响开发措施，增强海绵体功能，并为滞蓄周边区域雨水提供空间；（四）城市排水防涝设施建设应当改造和消除城市易积易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管建设和改造应当控制渗漏和污水溢流；（五）城市坑塘、河湖、湿地等水体应当合理有序开展水系连通，增强水体流动性和自我恢复功能，提高雨洪径流的调蓄调配能力；（六）工矿企业和工业厂区应当因地制宜建设雨水收集、净化、蓄存和利用设施；（七）法律、法规和国家、省、市有关海绵城市建设的其他规定要求。
按项核对办理要求
-/
def check_3b8c7ecd69cf_14 : Rule :=
  ⟨"新建、改建、扩建建设项目应当按照下列要求建设海绵城市设施：", .duty, ["房屋建筑应当按照低影响开发要求规划建设雨水系统，提高雨水的积存和滞蓄能力", "人行道路、广场、停车场和运动场等地面公共服务设施建设，应当减少硬质铺装面积，采用透水铺装，并根据需要配套建设雨水收集利用设施，改变雨水快排、直排方式，增强对雨水的消纳功能", "公园和绿地建设应当因地制宜采取雨水花园、下凹式绿地、人工湿地、植草沟、雨水塘等低影响开发措施，增强海绵体功能，并为滞蓄周边区域雨水提供空间", "城市排水防涝设施建设应当改造和消除城市易积易涝点，实施雨污分流，控制初期雨水污染，排入自然水体的雨水应当经过岸线净化，沿岸截流干管建设和改造应当控制渗漏和污水溢流", "城市坑塘、河湖、湿地等水体应当合理有序开展水系连通，增强水体流动性和自我恢复功能，提高雨洪径流的调蓄调配能力", "工矿企业和工业厂区应当因地制宜建设雨水收集、净化、蓄存和利用设施", "法律、法规和国家、省、市有关海绵城市建设的其他规定要求"]⟩
theorem rule_3b8c7ecd69cf_14 (i : Nat) (e : Evidence) :
    review check_3b8c7ecd69cf_14 i e = positive check_3b8c7ecd69cf_14.mode ↔
    e.scope check_3b8c7ecd69cf_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b8c7ecd69cf_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3b8c7ecd69cf_14 i e
example : tests check_3b8c7ecd69cf_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第二十一条（节选）　历史文化街区应当按照保护规划，划定核心保护范围和建设控制地带，并按照下列要求进行保护：（一）控制街区周边的景观环境，保持街区原有的空间格局与尺度，不得改变街巷肌理；（二）街区的核心保护范围内，除必要的基础设施和公共服务设施以外，不得进行新建、扩建活动；（三）街区的建设控制地带内，新建、改建、扩建建（构）筑物应当符合历史文化街区风貌保护和视觉景观要求，其高度、形式、体量、色彩和风格应当与街区风貌、特色相协调；（四）逐步搬迁街区内不符合保护规划、影响传统风貌的工厂、仓库。
按项核对办理要求
-/
def check_2a2e8e301f15_21 : Rule :=
  ⟨"历史文化街区应当按照保护规划，划定核心保护范围和建设控制地带，并按照下列要求进行保护：", .duty, ["控制街区周边的景观环境，保持街区原有的空间格局与尺度，不得改变街巷肌理", "街区的核心保护范围内，除必要的基础设施和公共服务设施以外，不得进行新建、扩建活动", "街区的建设控制地带内，新建、改建、扩建建（构）筑物应当符合历史文化街区风貌保护和视觉景观要求，其高度、形式、体量、色彩和风格应当与街区风貌、特色相协调", "逐步搬迁街区内不符合保护规划、影响传统风貌的工厂、仓库"]⟩
theorem rule_2a2e8e301f15_21 (i : Nat) (e : Evidence) :
    review check_2a2e8e301f15_21 i e = positive check_2a2e8e301f15_21.mode ↔
    e.scope check_2a2e8e301f15_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a2e8e301f15_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2a2e8e301f15_21 i e
example : tests check_2a2e8e301f15_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
