import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第二十五条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）决算报告、审计工作报告、审计查出问题整改情况的报告；（三）市人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）市人民政府关于全国民族团结进步模范区创建工作情况的报告；（五）市人民政府关于高原经济高质量发展先行区创建工作情况的报告；（六）市人民政府关于国家生态文明高地创建工作情况的报告；（七）市人民政府关于国家固边兴边富民行动示范区创建工作情况的报告；（八）市人民政府关于国有资产管理情况的报告；（九）市人民政府关于债务管理情况的报告；（十）常务委员会执法检查组提出的执法检查报告；（十一）专门委员会关于人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（十二）常务委员会办公室和有关部门关于人民代表大会会议代表建议、批评和意见办理情况的报告；（十三）关于备案审查工作情况的报告；（十四）其他报告。
按项核对审议与决定事项
-/
def check_f515d6b96ae2_25 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "决算报告、审计工作报告、审计查出问题整改情况的报告", "市人民政府关于年度环境状况和环境保护目标完成情况的报告", "市人民政府关于全国民族团结进步模范区创建工作情况的报告", "市人民政府关于高原经济高质量发展先行区创建工作情况的报告", "市人民政府关于国家生态文明高地创建工作情况的报告", "市人民政府关于国家固边兴边富民行动示范区创建工作情况的报告", "市人民政府关于国有资产管理情况的报告", "市人民政府关于债务管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "常务委员会办公室和有关部门关于人民代表大会会议代表建议、批评和意见办理情况的报告", "关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_f515d6b96ae2_25 (i : Nat) (e : Evidence) :
    review check_f515d6b96ae2_25 i e = positive check_f515d6b96ae2_25.mode ↔
    e.scope check_f515d6b96ae2_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f515d6b96ae2_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f515d6b96ae2_25 i e
example : tests check_f515d6b96ae2_25 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第十三条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_64f67de40245_13 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_64f67de40245_13 (i : Nat) (e : Evidence) :
    review check_64f67de40245_13 i e = positive check_64f67de40245_13.mode ↔
    e.scope check_64f67de40245_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_64f67de40245_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_64f67de40245_13 i e
example : tests check_64f67de40245_13 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第十二条（节选）　按照下列规定构建城乡规划体系：（一）以城乡发展战略为指导，编制城市、镇的总体规划；（二）根据农牧区经济社会发展需要，编制乡规划、村庄规划；（三）依据总体规划，编制控制性详细规划，根据需要编制重要地块和建设项目的修建性详细规划；（四）按照总体规划要求和行业发展需要，编制各类专项规划；（五）对产业发展、生态保护等有特殊要求的区域，编制特定区域规划；（六）根据城市规划编制的不同阶段、不同区域的特点和管理需求，编制相应类型的城市设计。
按项核对办理规定
-/
def check_0ad143170747_12 : Rule :=
  ⟨"按照下列规定构建城乡规划体系：", .standard, ["以城乡发展战略为指导，编制城市、镇的总体规划", "根据农牧区经济社会发展需要，编制乡规划、村庄规划", "依据总体规划，编制控制性详细规划，根据需要编制重要地块和建设项目的修建性详细规划", "按照总体规划要求和行业发展需要，编制各类专项规划", "对产业发展、生态保护等有特殊要求的区域，编制特定区域规划", "根据城市规划编制的不同阶段、不同区域的特点和管理需求，编制相应类型的城市设计"]⟩
theorem rule_0ad143170747_12 (i : Nat) (e : Evidence) :
    review check_0ad143170747_12 i e = positive check_0ad143170747_12.mode ↔
    e.scope check_0ad143170747_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0ad143170747_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0ad143170747_12 i e
example : tests check_0ad143170747_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第十二条（节选）　维护公共秩序，遵守下列规定：（一）在公共场所言行举止文明；（二）爱护公共设施，不得侵占、损坏、移动公共设施；（三）开展娱乐、健身、网络直播、商业宣传等活动，合理选择活动的时间、地点和方式，不得影响他人工作和生活；（四）观看文艺演出、体育比赛、各类展览等，服从管理、遵守秩序；（五）其他维护公共秩序的文明行为规定。
按项核对办理规定
-/
def check_70d7f58dc077_12 : Rule :=
  ⟨"维护公共秩序，遵守下列规定：", .standard, ["在公共场所言行举止文明", "爱护公共设施，不得侵占、损坏、移动公共设施", "开展娱乐、健身、网络直播、商业宣传等活动，合理选择活动的时间、地点和方式，不得影响他人工作和生活", "观看文艺演出、体育比赛、各类展览等，服从管理、遵守秩序", "其他维护公共秩序的文明行为规定"]⟩
theorem rule_70d7f58dc077_12 (i : Nat) (e : Evidence) :
    review check_70d7f58dc077_12 i e = positive check_70d7f58dc077_12.mode ↔
    e.scope check_70d7f58dc077_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_70d7f58dc077_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_70d7f58dc077_12 i e
example : tests check_70d7f58dc077_12 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第十七条（节选）　文明旅游，遵守下列规定：（一）尊重当地风俗习惯、文化传统和宗教信仰；（二）爱护文物古迹、风景名胜等文化旅游资源，不刻划、涂污、损坏景区景观和旅游设施，不违反规定拍照、录像；（三）服从景区景点管理，排队购票，有序观光，维护环境卫生；（四）野外宿营、郊游踏青、过林卡等户外活动，自行清理所产生的垃圾；（五）其他文明旅游的行为规定。
按项核对办理规定
-/
def check_70d7f58dc077_17 : Rule :=
  ⟨"文明旅游，遵守下列规定：", .standard, ["尊重当地风俗习惯、文化传统和宗教信仰", "爱护文物古迹、风景名胜等文化旅游资源，不刻划、涂污、损坏景区景观和旅游设施，不违反规定拍照、录像", "服从景区景点管理，排队购票，有序观光，维护环境卫生", "野外宿营、郊游踏青、过林卡等户外活动，自行清理所产生的垃圾", "其他文明旅游的行为规定"]⟩
theorem rule_70d7f58dc077_17 (i : Nat) (e : Evidence) :
    review check_70d7f58dc077_17 i e = positive check_70d7f58dc077_17.mode ↔
    e.scope check_70d7f58dc077_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_70d7f58dc077_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_70d7f58dc077_17 i e
example : tests check_70d7f58dc077_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日喀则市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc
原文节选
第十九条（节选）　倡导文明健康绿色环保生活方式，鼓励和支持下列行为：（一）文明节庆，文明婚丧嫁娶；（二）低碳生活，节约水、电、油、气等资源；（三）分类投放垃圾，减少使用塑料袋等一次性用品；（四）文明用餐，使用公筷公勺，不酗酒、不劝酒；（五）优先选择步行、骑自行车、乘坐公共交通工具等方式出行；（六）其他文明健康绿色环保的生活方式。
按项核对政策支持
-/
def check_70d7f58dc077_19 : Rule :=
  ⟨"倡导文明健康绿色环保生活方式，鼓励和支持下列行为：", .support, ["文明节庆，文明婚丧嫁娶", "低碳生活，节约水、电、油、气等资源", "分类投放垃圾，减少使用塑料袋等一次性用品", "文明用餐，使用公筷公勺，不酗酒、不劝酒", "优先选择步行、骑自行车、乘坐公共交通工具等方式出行", "其他文明健康绿色环保的生活方式"]⟩
theorem rule_70d7f58dc077_19 (i : Nat) (e : Evidence) :
    review check_70d7f58dc077_19 i e = positive check_70d7f58dc077_19.mode ↔
    e.scope check_70d7f58dc077_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_70d7f58dc077_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_70d7f58dc077_19 i e
example : tests check_70d7f58dc077_19 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第十一条（节选）　尚未依法办理房屋所有权登记，但符合下列情况之一的为业主：（一）因人民法院、仲裁机构的法律文书或者人民政府的征收决定等取得房屋所有权的；（二）因买卖、赠与、拆迁补偿等旨在转移所有权的行为已经合法占有建筑物专有部分的；（三）因合法建造等事实行为取得房屋所有权的；（四）基于与建设单位之间的商品房买卖民事法律行为已经合法占有建筑物专有部分的；（五）法律法规规定的其他情形。
按项核对择一事由
-/
def check_b6f896f333dd_11 : Rule :=
  ⟨"尚未依法办理房屋所有权登记，但符合下列情况之一的为业主：", .trigger, ["因人民法院、仲裁机构的法律文书或者人民政府的征收决定等取得房屋所有权的", "因买卖、赠与、拆迁补偿等旨在转移所有权的行为已经合法占有建筑物专有部分的", "因合法建造等事实行为取得房屋所有权的", "基于与建设单位之间的商品房买卖民事法律行为已经合法占有建筑物专有部分的", "法律法规规定的其他情形"]⟩
theorem rule_b6f896f333dd_11 (i : Nat) (e : Evidence) :
    review check_b6f896f333dd_11 i e = positive check_b6f896f333dd_11.mode ↔
    e.scope check_b6f896f333dd_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b6f896f333dd_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b6f896f333dd_11 i e
example : tests check_b6f896f333dd_11 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第十四条（节选）　业主大会成立后，业主委员会应当将下列事项告知建设单位、物业服务人：（一）管理规约；（二）业主大会议事规则；（三）业主委员会工作规则；（四）业主大会、业主委员会的其他决定。
按项核对办理要求
-/
def check_b6f896f333dd_14 : Rule :=
  ⟨"业主大会成立后，业主委员会应当将下列事项告知建设单位、物业服务人：", .duty, ["管理规约", "业主大会议事规则", "业主委员会工作规则", "业主大会、业主委员会的其他决定"]⟩
theorem rule_b6f896f333dd_14 (i : Nat) (e : Evidence) :
    review check_b6f896f333dd_14 i e = positive check_b6f896f333dd_14.mode ↔
    e.scope check_b6f896f333dd_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b6f896f333dd_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b6f896f333dd_14 i e
example : tests check_b6f896f333dd_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第十六条（节选）　经业主大会决定，业主委员会可以从下列渠道筹集业主大会、业主委员会工作经费：（一）全体业主共有部分的经营收益；（二）全体业主筹集；（三）业主自愿捐赠等其他合法方式。
按项核对可选方式
-/
def check_b6f896f333dd_16 : Rule :=
  ⟨"经业主大会决定，业主委员会可以从下列渠道筹集业主大会、业主委员会工作经费：", .option, ["全体业主共有部分的经营收益", "全体业主筹集", "业主自愿捐赠等其他合法方式"]⟩
theorem rule_b6f896f333dd_16 (i : Nat) (e : Evidence) :
    review check_b6f896f333dd_16 i e = positive check_b6f896f333dd_16.mode ↔
    e.scope check_b6f896f333dd_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b6f896f333dd_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b6f896f333dd_16 i e
example : tests check_b6f896f333dd_16 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第十五条（节选）　个人养犬应当符合下列条件:(一)有合法身份证明;(二)有完全民事行为能力;(三)有在禁止养犬区域以外的固定住所，并具备圈养、拴养条件；（四）其他法定条件。
按项核对办理要求
-/
def check_9595ac088bfd_15 : Rule :=
  ⟨"个人养犬应当符合下列条件:", .duty, ["有合法身份证明", "有完全民事行为能力", "有在禁止养犬区域以外的固定住所，并具备圈养、拴养条件", "其他法定条件"]⟩
theorem rule_9595ac088bfd_15 (i : Nat) (e : Evidence) :
    review check_9595ac088bfd_15 i e = positive check_9595ac088bfd_15.mode ↔
    e.scope check_9595ac088bfd_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9595ac088bfd_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9595ac088bfd_15 i e
example : tests check_9595ac088bfd_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
