import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第二十七条（节选）　以划拨方式提供国有土地使用权的建设项目，建设单位或者个人应当持下列材料，向城乡规划主管部门申请办理建设用地规划许可证：（一）建设用地规划许可申请书；（二）建设项目批准、核准或者备案文件；（三）国土资源主管部门关于建设项目用地的预审意见；（四）用地范围的现状地形图；（五）法律、法规规定的其他相关材料。
按项核对办理要求
-/
def check_1e8de67a4b4a_27 : Rule :=
  ⟨"以划拨方式提供国有土地使用权的建设项目，建设单位或者个人应当持下列材料，向城乡规划主管部门申请办理建设用地规划许可证：", .duty, ["建设用地规划许可申请书", "建设项目批准、核准或者备案文件", "国土资源主管部门关于建设项目用地的预审意见", "用地范围的现状地形图", "法律、法规规定的其他相关材料"]⟩
theorem rule_1e8de67a4b4a_27 (i : Nat) (e : Evidence) :
    review check_1e8de67a4b4a_27 i e = positive check_1e8de67a4b4a_27.mode ↔
    e.scope check_1e8de67a4b4a_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e8de67a4b4a_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1e8de67a4b4a_27 i e
example : tests check_1e8de67a4b4a_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第三十条（节选）　以出让方式取得国有土地使用权的建设项目，建设单位或者个人应当持下列材料，向城乡规划主管部门申请办理建设用地规划许可证：（一）建设用地规划许可申请书；（二）建设项目批准、核准或者备案文件；（三）国有土地使用权出让合同及所附宗地图；（四）用地范围的现状地形图；（五）法律、法规规定的其他相关材料。
按项核对办理要求
-/
def check_1e8de67a4b4a_30 : Rule :=
  ⟨"以出让方式取得国有土地使用权的建设项目，建设单位或者个人应当持下列材料，向城乡规划主管部门申请办理建设用地规划许可证：", .duty, ["建设用地规划许可申请书", "建设项目批准、核准或者备案文件", "国有土地使用权出让合同及所附宗地图", "用地范围的现状地形图", "法律、法规规定的其他相关材料"]⟩
theorem rule_1e8de67a4b4a_30 (i : Nat) (e : Evidence) :
    review check_1e8de67a4b4a_30 i e = positive check_1e8de67a4b4a_30.mode ↔
    e.scope check_1e8de67a4b4a_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e8de67a4b4a_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1e8de67a4b4a_30 i e
example : tests check_1e8de67a4b4a_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《孝感市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0329e9d201162
原文节选
第十八条（节选）　城市绿地养护管理责任按照下列规定确定：（一）政府投资建设的公园绿地、广场绿地、道路绿地由城市绿化主管部门负责；（二）单位附属绿地由所在单位负责；（三）居住区绿地由业主或者业主委托的物业服务企业负责；（四）生产绿地由其经营单位负责；（五）其他绿地由其所有权人负责。
按项核对办理规定
-/
def check_9a0586dae762_18 : Rule :=
  ⟨"城市绿地养护管理责任按照下列规定确定：", .standard, ["政府投资建设的公园绿地、广场绿地、道路绿地由城市绿化主管部门负责", "单位附属绿地由所在单位负责", "居住区绿地由业主或者业主委托的物业服务企业负责", "生产绿地由其经营单位负责", "其他绿地由其所有权人负责"]⟩
theorem rule_9a0586dae762_18 (i : Nat) (e : Evidence) :
    review check_9a0586dae762_18 i e = positive check_9a0586dae762_18.mode ↔
    e.scope check_9a0586dae762_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9a0586dae762_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9a0586dae762_18 i e
example : tests check_9a0586dae762_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《孝感市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae28738675b7
原文节选
第十八条（节选）　提倡文明健康、绿色环保的生活方式，倡导和鼓励下列行为：（一）节约使用水、电、油、气等资源；（二）优先使用节能和可循环利用的产品，减少使用一次性用品；（三）优先选择乘坐、使用公共交通工具或者非机动车出行；（四）爱惜粮食，适量点餐，节约用餐，提倡分餐，使用公筷公勺；（五）移风易俗，文明节俭操办婚丧嫁娶等事宜，抵制人情攀比、厚葬薄养、大操大办、铺张浪费等陋习；（六）其他文明健康、绿色环保生活方式的行为。
按项核对政策支持
-/
def check_f8042fac423a_18 : Rule :=
  ⟨"提倡文明健康、绿色环保的生活方式，倡导和鼓励下列行为：", .support, ["节约使用水、电、油、气等资源", "优先使用节能和可循环利用的产品，减少使用一次性用品", "优先选择乘坐、使用公共交通工具或者非机动车出行", "爱惜粮食，适量点餐，节约用餐，提倡分餐，使用公筷公勺", "移风易俗，文明节俭操办婚丧嫁娶等事宜，抵制人情攀比、厚葬薄养、大操大办、铺张浪费等陋习", "其他文明健康、绿色环保生活方式的行为"]⟩
theorem rule_f8042fac423a_18 (i : Nat) (e : Evidence) :
    review check_f8042fac423a_18 i e = positive check_f8042fac423a_18.mode ↔
    e.scope check_f8042fac423a_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f8042fac423a_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f8042fac423a_18 i e
example : tests check_f8042fac423a_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第十一条（节选）　既有住宅加装电梯所需资金，可以通过以下途径筹集：（一）加装人协商分摊；（二）使用符合条件的财政补贴；（三）使用符合规定的住房公积金等资金；（四）社会投资、社会捐赠等其他合法资金。
按项核对可选方式
-/
def check_20238084f8b0_11 : Rule :=
  ⟨"既有住宅加装电梯所需资金，可以通过以下途径筹集：", .option, ["加装人协商分摊", "使用符合条件的财政补贴", "使用符合规定的住房公积金等资金", "社会投资、社会捐赠等其他合法资金"]⟩
theorem rule_20238084f8b0_11 (i : Nat) (e : Evidence) :
    review check_20238084f8b0_11 i e = positive check_20238084f8b0_11.mode ↔
    e.scope check_20238084f8b0_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_20238084f8b0_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_20238084f8b0_11 i e
example : tests check_20238084f8b0_11 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
