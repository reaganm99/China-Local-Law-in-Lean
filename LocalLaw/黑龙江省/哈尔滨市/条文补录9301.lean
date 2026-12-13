import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第四条（节选）　下列事项应当由市人民代表大会制定地方性法规：（一）法律规定由设区的市人民代表大会规定的事项；（二）规范市人民代表大会自身活动的事项；（三）本市需要制定地方性法规的重大事项。
按项核对地方立法事项
-/
def check_bfd4409ecff7_4 : Rule :=
  ⟨"下列事项应当由市人民代表大会制定地方性法规：", .legislation, ["法律规定由设区的市人民代表大会规定的事项", "规范市人民代表大会自身活动的事项", "本市需要制定地方性法规的重大事项"]⟩
theorem rule_bfd4409ecff7_4 (i : Nat) (e : Evidence) :
    review check_bfd4409ecff7_4 i e = positive check_bfd4409ecff7_4.mode ↔
    e.scope check_bfd4409ecff7_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bfd4409ecff7_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bfd4409ecff7_4 i e
example : tests check_bfd4409ecff7_4 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第十二条（节选）　农村垃圾清理责任人按照下列规定确定：（一）村内的道路、河道、坑塘、沟渠、林带、文化广场等公共区域和公共建筑，村民委员会为责任人；（二）集市、农贸市场，管理者为责任人；（三）商铺、餐饮、娱乐等场所，经营者为责任人；（四）施工现场，施工单位为责任人；（五）法人和非法人组织的办公、生产经营场所，单位为责任人；（六）村民宅基地范围内，居住人、房主委托的管理人或者庭院实际耕种人为责任人；（七）承包地，承包人或者实际耕种人为责任人。
按项核对办理规定
-/
def check_88a5f9195744_12 : Rule :=
  ⟨"农村垃圾清理责任人按照下列规定确定：", .standard, ["村内的道路、河道、坑塘、沟渠、林带、文化广场等公共区域和公共建筑，村民委员会为责任人", "集市、农贸市场，管理者为责任人", "商铺、餐饮、娱乐等场所，经营者为责任人", "施工现场，施工单位为责任人", "法人和非法人组织的办公、生产经营场所，单位为责任人", "村民宅基地范围内，居住人、房主委托的管理人或者庭院实际耕种人为责任人", "承包地，承包人或者实际耕种人为责任人"]⟩
theorem rule_88a5f9195744_12 (i : Nat) (e : Evidence) :
    review check_88a5f9195744_12 i e = positive check_88a5f9195744_12.mode ↔
    e.scope check_88a5f9195744_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_88a5f9195744_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_88a5f9195744_12 i e
example : tests check_88a5f9195744_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第四十二条（节选）　中央大街历史文化街区和道外传统商市历史文化街区应当按照下列规定实施保护：（一）修缮和装饰中央大街历史文化街区和道外传统商市历史文化街区内的沿街建筑，应当按照建筑的历史环境风貌和文化特色要求，遵循建筑设计的形态、色彩、风格、尺度和比例关系，符合有关质量标准;（二）中央大街、靖宇街两侧沿街历史建筑和不可移动文物中的建筑物、构筑物牌匾装饰总面积不得超过该立面总面积的百分之五，其他建筑牌匾装饰总面积不得超过该立面总面积的百分之八,不得遮挡历史建筑和不可移动文物中的建筑物、构筑物的装饰和体现建筑特征的重要构件;（三）中央大街、靖宇街建设控制地带内临街新建建筑，应当与中央大街界面、靖宇街界面保持延续性;（四）中央大街历史文化街区和道外传统商市历史文化街区的保护与更新应当有计划地改造影响街区风貌的建筑物、构筑物和其他设施。
按项核对办理要求
-/
def check_826390397154_42 : Rule :=
  ⟨"中央大街历史文化街区和道外传统商市历史文化街区应当按照下列规定实施保护：", .duty, ["修缮和装饰中央大街历史文化街区和道外传统商市历史文化街区内的沿街建筑，应当按照建筑的历史环境风貌和文化特色要求，遵循建筑设计的形态、色彩、风格、尺度和比例关系，符合有关质量标准", "中央大街、靖宇街两侧沿街历史建筑和不可移动文物中的建筑物、构筑物牌匾装饰总面积不得超过该立面总面积的百分之五，其他建筑牌匾装饰总面积不得超过该立面总面积的百分之八,不得遮挡历史建筑和不可移动文物中的建筑物、构筑物的装饰和体现建筑特征的重要构件", "中央大街、靖宇街建设控制地带内临街新建建筑，应当与中央大街界面、靖宇街界面保持延续性", "中央大街历史文化街区和道外传统商市历史文化街区的保护与更新应当有计划地改造影响街区风貌的建筑物、构筑物和其他设施"]⟩
theorem rule_826390397154_42 (i : Nat) (e : Evidence) :
    review check_826390397154_42 i e = positive check_826390397154_42.mode ↔
    e.scope check_826390397154_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_826390397154_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_826390397154_42 i e
example : tests check_826390397154_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第四十四条（节选）　历史建筑应当按照下列规定实施分类保护：（一）一类历史建筑，不得改变建筑原有的立面造型、表面材质、色调、结构体系、平面布局和有特色的室内装饰;（二）二类历史建筑，不得改变建筑原有的立面造型、表面材质、色调和主要平面布局;（三）三类历史建筑，不得改变建筑原有的立面造型、表面材质和色调。
按项核对办理要求
-/
def check_826390397154_44 : Rule :=
  ⟨"历史建筑应当按照下列规定实施分类保护：", .duty, ["一类历史建筑，不得改变建筑原有的立面造型、表面材质、色调、结构体系、平面布局和有特色的室内装饰", "二类历史建筑，不得改变建筑原有的立面造型、表面材质、色调和主要平面布局", "三类历史建筑，不得改变建筑原有的立面造型、表面材质和色调"]⟩
theorem rule_826390397154_44 (i : Nat) (e : Evidence) :
    review check_826390397154_44 i e = positive check_826390397154_44.mode ↔
    e.scope check_826390397154_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_826390397154_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_826390397154_44 i e
example : tests check_826390397154_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第十五条（节选）　市、县（市）城乡规划主管部门应当组织编制下列区域的城市设计，经本级人民政府批准后，纳入控制性详细规划或者作为控制性详细规划相关内容的补充：（一）城市重要广场周边、商业中心区和车站、码头等交通枢纽区；（二）风景名胜区、文物保护区、历史文化保护街区；（三）沿江、滨水地区等城市重要景观地段；（四）本级人民政府规定的其他重要区域。
按项核对办理要求
-/
def check_74a9f6ad62ef_15 : Rule :=
  ⟨"市、县（市）城乡规划主管部门应当组织编制下列区域的城市设计，经本级人民政府批准后，纳入控制性详细规划或者作为控制性详细规划相关内容的补充：", .duty, ["城市重要广场周边、商业中心区和车站、码头等交通枢纽区", "风景名胜区、文物保护区、历史文化保护街区", "沿江、滨水地区等城市重要景观地段", "本级人民政府规定的其他重要区域"]⟩
theorem rule_74a9f6ad62ef_15 (i : Nat) (e : Evidence) :
    review check_74a9f6ad62ef_15 i e = positive check_74a9f6ad62ef_15.mode ↔
    e.scope check_74a9f6ad62ef_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74a9f6ad62ef_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_74a9f6ad62ef_15 i e
example : tests check_74a9f6ad62ef_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第二十六条（节选）　规划许可应当按照下列规定办理：（一）在城市、镇规划区内的，由建设项目所在地的市、县（市）城乡规划主管部门办理；（二）在乡、村庄规划区内的，由乡、镇人民政府初步审查后报市、县（市）城乡规划主管部门审批，村庄隶属于街道办事处的，由街道办事处负责初步审查；（三）跨县（市）行政区的，由市城乡规划主管部门办理。
按项核对办理要求
-/
def check_74a9f6ad62ef_26 : Rule :=
  ⟨"规划许可应当按照下列规定办理：", .duty, ["在城市、镇规划区内的，由建设项目所在地的市、县（市）城乡规划主管部门办理", "在乡、村庄规划区内的，由乡、镇人民政府初步审查后报市、县（市）城乡规划主管部门审批，村庄隶属于街道办事处的，由街道办事处负责初步审查", "跨县（市）行政区的，由市城乡规划主管部门办理"]⟩
theorem rule_74a9f6ad62ef_26 (i : Nat) (e : Evidence) :
    review check_74a9f6ad62ef_26 i e = positive check_74a9f6ad62ef_26.mode ↔
    e.scope check_74a9f6ad62ef_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74a9f6ad62ef_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_74a9f6ad62ef_26 i e
example : tests check_74a9f6ad62ef_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第二十一条（节选）　在城市公共供水水源取水设施周边，应当按照下列规定划定安全保护区：（一）距离地表水源取水设施边缘一百米以内的区域；（二）距离地下水源取水设施边缘三十米以内的区域；（三）距离水源水厂厂区十米以内的区域。
按项核对办理要求
-/
def check_5631913bfe46_21 : Rule :=
  ⟨"在城市公共供水水源取水设施周边，应当按照下列规定划定安全保护区：", .duty, ["距离地表水源取水设施边缘一百米以内的区域", "距离地下水源取水设施边缘三十米以内的区域", "距离水源水厂厂区十米以内的区域"]⟩
theorem rule_5631913bfe46_21 (i : Nat) (e : Evidence) :
    review check_5631913bfe46_21 i e = positive check_5631913bfe46_21.mode ↔
    e.scope check_5631913bfe46_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5631913bfe46_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5631913bfe46_21 i e
example : tests check_5631913bfe46_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第二十四条（节选）　在未进入地下管廊的城市公共供水设施的周边，应当按照下列规定划定安全保护区：（一）距离水源输水管道及其附属设施边缘两侧各五米以内的区域；（二）距离净水厂厂区十米以内的区域；（三）距离配水管道及其附属设施边缘两侧各三米以内的区域。
按项核对办理要求
-/
def check_5631913bfe46_24 : Rule :=
  ⟨"在未进入地下管廊的城市公共供水设施的周边，应当按照下列规定划定安全保护区：", .duty, ["距离水源输水管道及其附属设施边缘两侧各五米以内的区域", "距离净水厂厂区十米以内的区域", "距离配水管道及其附属设施边缘两侧各三米以内的区域"]⟩
theorem rule_5631913bfe46_24 (i : Nat) (e : Evidence) :
    review check_5631913bfe46_24 i e = positive check_5631913bfe46_24.mode ↔
    e.scope check_5631913bfe46_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5631913bfe46_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5631913bfe46_24 i e
example : tests check_5631913bfe46_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第十三条（节选）　城市排水设施维护运营责任按照下列规定划分：（一）公共排水设施，由城市公共排水设施维护运营单位负责；（二）封闭区域内的公共排水设施，封闭区域管理单位应当配合城市公共排水设施维护运营单位对设施进行维护管理，并签订排水设施安全保护协议；（三）公共排水设施建设工程及城市道路、桥涵工程配套建设的公共排水设施在完成建管交接前，由建设单位负责；（四）自建排水设施由产权单位或者使用单位负责。
按项核对办理规定
-/
def check_36aa82c3d685_13 : Rule :=
  ⟨"城市排水设施维护运营责任按照下列规定划分：", .standard, ["公共排水设施，由城市公共排水设施维护运营单位负责", "封闭区域内的公共排水设施，封闭区域管理单位应当配合城市公共排水设施维护运营单位对设施进行维护管理，并签订排水设施安全保护协议", "公共排水设施建设工程及城市道路、桥涵工程配套建设的公共排水设施在完成建管交接前，由建设单位负责", "自建排水设施由产权单位或者使用单位负责"]⟩
theorem rule_36aa82c3d685_13 (i : Nat) (e : Evidence) :
    review check_36aa82c3d685_13 i e = positive check_36aa82c3d685_13.mode ↔
    e.scope check_36aa82c3d685_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_36aa82c3d685_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_36aa82c3d685_13 i e
example : tests check_36aa82c3d685_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第十九条（节选）　遇下列天气，应当停止车行道、桥梁上的人工保洁作业：（一）能见度小于一百米；（二）六级以上风力；（三）其他严重影响作业安全的天气。
按项核对办理要求
-/
def check_9f4c47e96ee3_19 : Rule :=
  ⟨"遇下列天气，应当停止车行道、桥梁上的人工保洁作业：", .duty, ["能见度小于一百米", "六级以上风力", "其他严重影响作业安全的天气"]⟩
theorem rule_9f4c47e96ee3_19 (i : Nat) (e : Evidence) :
    review check_9f4c47e96ee3_19 i e = positive check_9f4c47e96ee3_19.mode ↔
    e.scope check_9f4c47e96ee3_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9f4c47e96ee3_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9f4c47e96ee3_19 i e
example : tests check_9f4c47e96ee3_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
原文节选
第二十二条（节选）　禁止在下列区域兴建公墓或者设置公益性墓地:（一）耕地、林地;（二）城市公园、风景名胜区和文物保护区;（三）距水库、河流堤坝和水源保护区三千米以内;（四）距铁路和公路主干线两侧各一千米以内;（五）法律、法规规定的其他区域。
按项核对明列禁止
-/
def check_1b7ca53c8619_22 : Rule :=
  ⟨"禁止在下列区域兴建公墓或者设置公益性墓地:", .ban, ["耕地、林地", "城市公园、风景名胜区和文物保护区", "距水库、河流堤坝和水源保护区三千米以内", "距铁路和公路主干线两侧各一千米以内", "法律、法规规定的其他区域"]⟩
theorem rule_1b7ca53c8619_22 (i : Nat) (e : Evidence) :
    review check_1b7ca53c8619_22 i e = positive check_1b7ca53c8619_22.mode ↔
    e.scope check_1b7ca53c8619_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b7ca53c8619_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1b7ca53c8619_22 i e
example : tests check_1b7ca53c8619_22 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第十二条（节选）　有关部门和单位应当按照下列规定，协助开展违法建设防控和查处工作：（一）市场监督管理部门对利用违法建设作为住所或者经营场所，不符合国家相关注册登记规定的，依法不予核发营业执照。（二）不动产登记机构对违法建设依法不予办理不动产设立、变更、转移、抵押等登记。（三）市政公用服务单位对违法建设工程或者利用已有违法建设从事生产经营的，不得提供供水、供电等服务。（四）建设工程设计、施工等单位不得承揽明知是违法建设的项目设计、施工等业务。
按项核对办理要求
-/
def check_348b32b5451e_12 : Rule :=
  ⟨"有关部门和单位应当按照下列规定，协助开展违法建设防控和查处工作：", .duty, ["市场监督管理部门对利用违法建设作为住所或者经营场所，不符合国家相关注册登记规定的，依法不予核发营业执照", "不动产登记机构对违法建设依法不予办理不动产设立、变更、转移、抵押等登记", "市政公用服务单位对违法建设工程或者利用已有违法建设从事生产经营的，不得提供供水、供电等服务", "建设工程设计、施工等单位不得承揽明知是违法建设的项目设计、施工等业务"]⟩
theorem rule_348b32b5451e_12 (i : Nat) (e : Evidence) :
    review check_348b32b5451e_12 i e = positive check_348b32b5451e_12.mode ↔
    e.scope check_348b32b5451e_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_348b32b5451e_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_348b32b5451e_12 i e
example : tests check_348b32b5451e_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
