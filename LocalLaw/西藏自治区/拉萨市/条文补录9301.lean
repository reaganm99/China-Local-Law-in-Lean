import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第二十九条（节选）　市人大常委会可以撤销由市人大常委会任命和决定任命的下列本市国家机关工作人员的职务：（一）市人大常委会副秘书长；（二）市人民政府秘书长、局长、委（办）主任；（三）市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员；（四）市人民检察院副检察长、检察委员会委员、检察员。
按项核对可选方式
-/
def check_bf5276af94bf_29 : Rule :=
  ⟨"市人大常委会可以撤销由市人大常委会任命和决定任命的下列本市国家机关工作人员的职务：", .option, ["市人大常委会副秘书长", "市人民政府秘书长、局长、委（办）主任", "市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员", "市人民检察院副检察长、检察委员会委员、检察员"]⟩
theorem rule_bf5276af94bf_29 (i : Nat) (e : Evidence) :
    review check_bf5276af94bf_29 i e = positive check_bf5276af94bf_29.mode ↔
    e.scope check_bf5276af94bf_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bf5276af94bf_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bf5276af94bf_29 i e
example : tests check_bf5276af94bf_29 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第三十一条（节选）　市、县（区）人民政府及其有关部门应当构建亲清政商关系，建立政企沟通机制，通过下列方式听取有关企业和行业协会商会意见建议，帮助企业解决发展中的重大问题：（一）邀请企业、行业协会商会代表列席政府有关经济工作会议；（二）在官方网站、微信公众号与企业、行业协会商会交流；（三）走访企业，组织企业、行业协会商会座谈、调研，了解企业或者行业发展状况。
按项核对办理要求
-/
def check_d487ee24f5d7_31 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门应当构建亲清政商关系，建立政企沟通机制，通过下列方式听取有关企业和行业协会商会意见建议，帮助企业解决发展中的重大问题：", .duty, ["邀请企业、行业协会商会代表列席政府有关经济工作会议", "在官方网站、微信公众号与企业、行业协会商会交流", "走访企业，组织企业、行业协会商会座谈、调研，了解企业或者行业发展状况"]⟩
theorem rule_d487ee24f5d7_31 (i : Nat) (e : Evidence) :
    review check_d487ee24f5d7_31 i e = positive check_d487ee24f5d7_31.mode ↔
    e.scope check_d487ee24f5d7_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d487ee24f5d7_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d487ee24f5d7_31 i e
example : tests check_d487ee24f5d7_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第六十九条（节选）　下列规范性文件，应当报送市人民代表大会常务委员会备案：（一）市人民政府制定的规章；（二）市人民政府及其办公室制定的行政规范性文件；（三）市监察委员会制定或者会同有关国家机关制定的监察规范性文件；（四）市中级人民法院、市人民检察院制定或者会同有关国家机关制定的司法规范性文件；（五）各县（区）人民代表大会及其常务委员会制定的规范性文件；（六）依法应当报送备案的其他规范性文件。
按项核对办理要求
-/
def check_44fe35306cd6_69 : Rule :=
  ⟨"下列规范性文件，应当报送市人民代表大会常务委员会备案：", .duty, ["市人民政府制定的规章", "市人民政府及其办公室制定的行政规范性文件", "市监察委员会制定或者会同有关国家机关制定的监察规范性文件", "市中级人民法院、市人民检察院制定或者会同有关国家机关制定的司法规范性文件", "各县（区）人民代表大会及其常务委员会制定的规范性文件", "依法应当报送备案的其他规范性文件"]⟩
theorem rule_44fe35306cd6_69 (i : Nat) (e : Evidence) :
    review check_44fe35306cd6_69 i e = positive check_44fe35306cd6_69.mode ↔
    e.scope check_44fe35306cd6_69.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_44fe35306cd6_69 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_44fe35306cd6_69 i e
example : tests check_44fe35306cd6_69 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第十三条（节选）　行政主管部门及其执法人员在履行监督检查职责时，可以采取以下措施:（一）向相关单位和个人调查、了解有关情况;（二）进入生产经营场所、产品存放地实施现场检查;（三）查阅、复制有关的合同、票据、账簿等资料;（四）对生产、销售和提供的塑料购物袋进行抽样检查;（五）法律法规规定可以采取的其他措施。
按项核对可选方式
-/
def check_2d1ca9f2a705_13 : Rule :=
  ⟨"行政主管部门及其执法人员在履行监督检查职责时，可以采取以下措施:", .option, ["向相关单位和个人调查、了解有关情况", "进入生产经营场所、产品存放地实施现场检查", "查阅、复制有关的合同、票据、账簿等资料", "对生产、销售和提供的塑料购物袋进行抽样检查", "法律法规规定可以采取的其他措施"]⟩
theorem rule_2d1ca9f2a705_13 (i : Nat) (e : Evidence) :
    review check_2d1ca9f2a705_13 i e = positive check_2d1ca9f2a705_13.mode ↔
    e.scope check_2d1ca9f2a705_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d1ca9f2a705_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2d1ca9f2a705_13 i e
example : tests check_2d1ca9f2a705_13 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第十六条（节选）　建筑垃圾运输单位在运输过程中应当随车携带建筑垃圾处置核准文件并遵守下列规定：（一）不得沿途丢弃，随意倾倒建筑垃圾；（二）按照规定的时间、路线、方式运至经许可的建筑垃圾消纳场所；（三）采取密闭或者其他措施防止建筑垃圾遗撒；（四）保持车辆外部整洁，禁止带泥驶入城市道路；（五）运输车辆的行驶记录仪及卫星定位等电子装置确保正常使用；（六）法律、法规规定的其他义务。
按项核对办理要求
-/
def check_d62f32ccbf35_16 : Rule :=
  ⟨"建筑垃圾运输单位在运输过程中应当随车携带建筑垃圾处置核准文件并遵守下列规定：", .duty, ["不得沿途丢弃，随意倾倒建筑垃圾", "按照规定的时间、路线、方式运至经许可的建筑垃圾消纳场所", "采取密闭或者其他措施防止建筑垃圾遗撒", "保持车辆外部整洁，禁止带泥驶入城市道路", "运输车辆的行驶记录仪及卫星定位等电子装置确保正常使用", "法律、法规规定的其他义务"]⟩
theorem rule_d62f32ccbf35_16 (i : Nat) (e : Evidence) :
    review check_d62f32ccbf35_16 i e = positive check_d62f32ccbf35_16.mode ↔
    e.scope check_d62f32ccbf35_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d62f32ccbf35_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d62f32ccbf35_16 i e
example : tests check_d62f32ccbf35_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第十八条（节选）　施工单位、资源化利用企业应当按照下列规定，优先安排建筑垃圾分类利用：（一）工程渣土，用于工程自身或者运输至其他工程用于低洼填平、堆山造景、矿坑填埋等需要；（二）工程泥浆，用于建筑垃圾资源化利用企业回收生产利用，或者按照规范技术固化处理后用于基坑回填等需要；（三）工程弃料、拆除弃料、装饰装修垃圾，用于建筑垃圾资源化利用企业回收生产利用等需要。
按项核对办理要求
-/
def check_d62f32ccbf35_18 : Rule :=
  ⟨"施工单位、资源化利用企业应当按照下列规定，优先安排建筑垃圾分类利用：", .duty, ["工程渣土，用于工程自身或者运输至其他工程用于低洼填平、堆山造景、矿坑填埋等需要", "工程泥浆，用于建筑垃圾资源化利用企业回收生产利用，或者按照规范技术固化处理后用于基坑回填等需要", "工程弃料、拆除弃料、装饰装修垃圾，用于建筑垃圾资源化利用企业回收生产利用等需要"]⟩
theorem rule_d62f32ccbf35_18 (i : Nat) (e : Evidence) :
    review check_d62f32ccbf35_18 i e = positive check_d62f32ccbf35_18.mode ↔
    e.scope check_d62f32ccbf35_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d62f32ccbf35_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d62f32ccbf35_18 i e
example : tests check_d62f32ccbf35_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第二十二条（节选）　海绵城市设施应当按照下列规定确定运行维护责任人：（一）政府投资建设的海绵城市设施，相关职能部门或者其受托人为运行维护责任人；（二）社会资本投资建设的海绵城市设施，所有权人或者其受托人为运行维护责任人；（三）通过特许经营、政府与社会资本合作等模式投资建设的海绵城市设施，合同约定负责运行维护的主体为运行维护责任人；（四）运行维护单位不明确的，由市、县（区）人民政府确定运行维护责任人。
按项核对办理要求
-/
def check_f4b7430b8971_22 : Rule :=
  ⟨"海绵城市设施应当按照下列规定确定运行维护责任人：", .duty, ["政府投资建设的海绵城市设施，相关职能部门或者其受托人为运行维护责任人", "社会资本投资建设的海绵城市设施，所有权人或者其受托人为运行维护责任人", "通过特许经营、政府与社会资本合作等模式投资建设的海绵城市设施，合同约定负责运行维护的主体为运行维护责任人", "运行维护单位不明确的，由市、县（区）人民政府确定运行维护责任人"]⟩
theorem rule_f4b7430b8971_22 (i : Nat) (e : Evidence) :
    review check_f4b7430b8971_22 i e = positive check_f4b7430b8971_22.mode ↔
    e.scope check_f4b7430b8971_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f4b7430b8971_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f4b7430b8971_22 i e
example : tests check_f4b7430b8971_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第十条（节选）　物业服务区域内，建设单位应当按照下列规定配置物业服务用房：（一）建筑面积不低于《建设工程规划许可证》载明的房屋总建筑面积的千分之三，并不得少于一百平方米，其中业主委员会议事活动用房建筑面积不少于二十平方米；（二）具备水、电、气、通信等基本使用功能；（三）位于地面以上部分不低于物业用房建筑面积的百分之五十。
按项核对办理要求
-/
def check_6ce3c5d2fad8_10 : Rule :=
  ⟨"物业服务区域内，建设单位应当按照下列规定配置物业服务用房：", .duty, ["建筑面积不低于《建设工程规划许可证》载明的房屋总建筑面积的千分之三，并不得少于一百平方米，其中业主委员会议事活动用房建筑面积不少于二十平方米", "具备水、电、气、通信等基本使用功能", "位于地面以上部分不低于物业用房建筑面积的百分之五十"]⟩
theorem rule_6ce3c5d2fad8_10 (i : Nat) (e : Evidence) :
    review check_6ce3c5d2fad8_10 i e = positive check_6ce3c5d2fad8_10.mode ↔
    e.scope check_6ce3c5d2fad8_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ce3c5d2fad8_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6ce3c5d2fad8_10 i e
example : tests check_6ce3c5d2fad8_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第三十一条（节选）　业主大会成立后，业主委员会应当将下列事项告知建设单位、物业服务人：（一）管理规约；（二）业主大会议事规则；（三）业主委员会工作规则；（四）业主大会、业主委员会的其他决定。
按项核对办理要求
-/
def check_6ce3c5d2fad8_31 : Rule :=
  ⟨"业主大会成立后，业主委员会应当将下列事项告知建设单位、物业服务人：", .duty, ["管理规约", "业主大会议事规则", "业主委员会工作规则", "业主大会、业主委员会的其他决定"]⟩
theorem rule_6ce3c5d2fad8_31 (i : Nat) (e : Evidence) :
    review check_6ce3c5d2fad8_31 i e = positive check_6ce3c5d2fad8_31.mode ↔
    e.scope check_6ce3c5d2fad8_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ce3c5d2fad8_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6ce3c5d2fad8_31 i e
example : tests check_6ce3c5d2fad8_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第三十八条（节选）　经业主大会决定，业主委员会可以从下列渠道筹集业主大会、业主委员会工作经费：（一）全体业主共有部分的经营收益；（二）全体业主筹集；（三）业主自愿捐赠等其他合法方式。
按项核对可选方式
-/
def check_6ce3c5d2fad8_38 : Rule :=
  ⟨"经业主大会决定，业主委员会可以从下列渠道筹集业主大会、业主委员会工作经费：", .option, ["全体业主共有部分的经营收益", "全体业主筹集", "业主自愿捐赠等其他合法方式"]⟩
theorem rule_6ce3c5d2fad8_38 (i : Nat) (e : Evidence) :
    review check_6ce3c5d2fad8_38 i e = positive check_6ce3c5d2fad8_38.mode ↔
    e.scope check_6ce3c5d2fad8_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ce3c5d2fad8_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6ce3c5d2fad8_38 i e
example : tests check_6ce3c5d2fad8_38 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第二十六条（节选）　老城区内鼓励从事下列经营项目：（一）开办工艺品陈列室、展览馆、博物馆等文化旅游场馆；（二）无污染传统民间工艺品及旅游产品制作；（三）开办民俗客栈、旅馆、饭店等服务场所；（四）开发传统饮食业、开展娱乐业及民间艺术表演；（五）民间工艺品收藏、交易、展示；（六）其他应当鼓励的经营项目。
按项核对政策支持
-/
def check_f03be32c6508_26 : Rule :=
  ⟨"老城区内鼓励从事下列经营项目：", .support, ["开办工艺品陈列室、展览馆、博物馆等文化旅游场馆", "无污染传统民间工艺品及旅游产品制作", "开办民俗客栈、旅馆、饭店等服务场所", "开发传统饮食业、开展娱乐业及民间艺术表演", "民间工艺品收藏、交易、展示", "其他应当鼓励的经营项目"]⟩
theorem rule_f03be32c6508_26 (i : Nat) (e : Evidence) :
    review check_f03be32c6508_26 i e = positive check_f03be32c6508_26.mode ↔
    e.scope check_f03be32c6508_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f03be32c6508_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f03be32c6508_26 i e
example : tests check_f03be32c6508_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
