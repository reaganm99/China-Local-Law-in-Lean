import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文节选
第十八条（节选）　建筑垃圾管理主管部门和相关主管部门应当及时向建筑垃圾处置信息共享平台提供下列信息：（一）建筑垃圾产生与需求信息；（二）建筑垃圾运输单位及运输车辆信息；（三）建筑垃圾处理场信息；（四）与建筑垃圾处置相关的行政执法信息。
按项核对办理要求
-/
def check_7d02ce5c07da_18 : Rule :=
  ⟨"建筑垃圾管理主管部门和相关主管部门应当及时向建筑垃圾处置信息共享平台提供下列信息：", .duty, ["建筑垃圾产生与需求信息", "建筑垃圾运输单位及运输车辆信息", "建筑垃圾处理场信息", "与建筑垃圾处置相关的行政执法信息"]⟩
theorem rule_7d02ce5c07da_18 (i : Nat) (e : Evidence) :
    review check_7d02ce5c07da_18 i e = positive check_7d02ce5c07da_18.mode ↔
    e.scope check_7d02ce5c07da_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7d02ce5c07da_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7d02ce5c07da_18 i e
example : tests check_7d02ce5c07da_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第十二条（节选）　鼓励单位和个人通过下列形式，支持、参与非物质文化遗产保护、保存工作：（一）设立助学金、奖学金；（二）设立研究机构；（三）兴办传承体验设施；（四）发展文化创意产业；（五）组织开展志愿服务活动；（六）开展其他支持、参与非物质文化遗产保护、保存工作的活动。
按项核对政策支持
-/
def check_06aadd6bd363_12 : Rule :=
  ⟨"鼓励单位和个人通过下列形式，支持、参与非物质文化遗产保护、保存工作：", .support, ["设立助学金、奖学金", "设立研究机构", "兴办传承体验设施", "发展文化创意产业", "组织开展志愿服务活动", "开展其他支持、参与非物质文化遗产保护、保存工作的活动"]⟩
theorem rule_06aadd6bd363_12 (i : Nat) (e : Evidence) :
    review check_06aadd6bd363_12 i e = positive check_06aadd6bd363_12.mode ↔
    e.scope check_06aadd6bd363_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_06aadd6bd363_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_06aadd6bd363_12 i e
example : tests check_06aadd6bd363_12 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第十条（节选）　热爱祖国，遵守下列行为规范：（一）维护国家安全、荣誉和利益。（二）依法制作、升挂、悬挂或者使用国旗、国徽及其图案，奏唱、播放或者使用国歌。（三）维护英雄烈士尊严和合法权益，爱护英雄烈士纪念设施，自觉维护其庄重、肃穆的氛围。（四）其他热爱祖国的行为规范。
按项核对办理规定
-/
def check_9d27e3a0d5f8_10 : Rule :=
  ⟨"热爱祖国，遵守下列行为规范：", .standard, ["维护国家安全、荣誉和利益", "依法制作、升挂、悬挂或者使用国旗、国徽及其图案，奏唱、播放或者使用国歌", "维护英雄烈士尊严和合法权益，爱护英雄烈士纪念设施，自觉维护其庄重、肃穆的氛围", "其他热爱祖国的行为规范"]⟩
theorem rule_9d27e3a0d5f8_10 (i : Nat) (e : Evidence) :
    review check_9d27e3a0d5f8_10 i e = positive check_9d27e3a0d5f8_10.mode ↔
    e.scope check_9d27e3a0d5f8_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d27e3a0d5f8_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9d27e3a0d5f8_10 i e
example : tests check_9d27e3a0d5f8_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第十八条（节选）　维护网络电信文明，遵守下列行为规范：（一）不利用网络编造、发布、传播虚假、低级庸俗等不良信息。（二）不利用网络侵害他人人格权、知识产权和其他合法权益。（三）不利用网络进行赌博、诈骗。（四）不拨打骚扰电话、发送骚扰信息。（五）其他维护网络电信文明的行为规范。
按项核对办理规定
-/
def check_9d27e3a0d5f8_18 : Rule :=
  ⟨"维护网络电信文明，遵守下列行为规范：", .standard, ["不利用网络编造、发布、传播虚假、低级庸俗等不良信息", "不利用网络侵害他人人格权、知识产权和其他合法权益", "不利用网络进行赌博、诈骗", "不拨打骚扰电话、发送骚扰信息", "其他维护网络电信文明的行为规范"]⟩
theorem rule_9d27e3a0d5f8_18 (i : Nat) (e : Evidence) :
    review check_9d27e3a0d5f8_18 i e = positive check_9d27e3a0d5f8_18.mode ↔
    e.scope check_9d27e3a0d5f8_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d27e3a0d5f8_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9d27e3a0d5f8_18 i e
example : tests check_9d27e3a0d5f8_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第二十六条（节选）　崇尚健康生活，践行绿色理念，倡导下列行为：（一）适度备餐、点餐，文明、健康用餐，倡导分餐制，使用公筷公勺，不强行劝酒、酗酒。（二）节俭操办喜丧事宜，抵制铺张浪费、高价彩礼、恶俗闹婚等陋习。（三）厚养薄葬，绿色殡葬，绿色祭祀。（四）参与全民阅读、全民普法、全民健身等活动。（五）节约水、粮食、电力、天然气、燃油等资源，减少使用不可降解塑料袋、不可降解一次性塑料餐具、一次性塑料用品。（六）优先选择步行、骑车、拼车或者乘坐公共交通工具出行。（七）其他崇尚健康生活、践行绿色理念的行为。
按项核对政策支持
-/
def check_9d27e3a0d5f8_26 : Rule :=
  ⟨"崇尚健康生活，践行绿色理念，倡导下列行为：", .support, ["适度备餐、点餐，文明、健康用餐，倡导分餐制，使用公筷公勺，不强行劝酒、酗酒", "节俭操办喜丧事宜，抵制铺张浪费、高价彩礼、恶俗闹婚等陋习", "厚养薄葬，绿色殡葬，绿色祭祀", "参与全民阅读、全民普法、全民健身等活动", "节约水、粮食、电力、天然气、燃油等资源，减少使用不可降解塑料袋、不可降解一次性塑料餐具、一次性塑料用品", "优先选择步行、骑车、拼车或者乘坐公共交通工具出行", "其他崇尚健康生活、践行绿色理念的行为"]⟩
theorem rule_9d27e3a0d5f8_26 (i : Nat) (e : Evidence) :
    review check_9d27e3a0d5f8_26 i e = positive check_9d27e3a0d5f8_26.mode ↔
    e.scope check_9d27e3a0d5f8_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d27e3a0d5f8_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9d27e3a0d5f8_26 i e
example : tests check_9d27e3a0d5f8_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第十三条（节选）　既有住宅加装电梯所需资金，可以通过以下途径筹集：（一）加装主体协商分摊；（二）符合条件的财政补贴；（三）符合规定的住宅专项维修资金、住房公积金；（四）社会投资、社会捐赠；（五）其他资金。
按项核对可选方式
-/
def check_4f107cc1857d_13 : Rule :=
  ⟨"既有住宅加装电梯所需资金，可以通过以下途径筹集：", .option, ["加装主体协商分摊", "符合条件的财政补贴", "符合规定的住宅专项维修资金、住房公积金", "社会投资、社会捐赠", "其他资金"]⟩
theorem rule_4f107cc1857d_13 (i : Nat) (e : Evidence) :
    review check_4f107cc1857d_13 i e = positive check_4f107cc1857d_13.mode ↔
    e.scope check_4f107cc1857d_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4f107cc1857d_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4f107cc1857d_13 i e
example : tests check_4f107cc1857d_13 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
