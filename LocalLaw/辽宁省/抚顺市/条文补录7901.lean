import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第四十三条（节选）　地方性法规有以下情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_b5313527971d_43 : Rule :=
  ⟨"地方性法规有以下情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_b5313527971d_43 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b5313527971d_43 s xs = hit check_b5313527971d_43.mode ↔
      s = .yes ∧ xs.length = count check_b5313527971d_43 ∧ witness check_b5313527971d_43.mode ∈ xs :=
  hit_iff check_b5313527971d_43 s xs
example : tests check_b5313527971d_43 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第四十九条（节选）　地方性法规有以下情况之一的，应当予以修改或废止：（一）与宪法、法律、行政法规、省地方性法规相抵触的；（二）已不适应实际需要的；（三）其他情况需要修改或废止的。
择一事由和适用性核对
-/
def check_b5313527971d_49 : Rule :=
  ⟨"地方性法规有以下情况之一的，应当予以修改或废止：", .trigger, "与宪法、法律、行政法规、省地方性法规相抵触的", "已不适应实际需要的", ["其他情况需要修改或废止的"]⟩
theorem rule_b5313527971d_49 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b5313527971d_49 s xs = hit check_b5313527971d_49.mode ↔
      s = .yes ∧ xs.length = count check_b5313527971d_49 ∧ witness check_b5313527971d_49.mode ∈ xs :=
  hit_iff check_b5313527971d_49 s xs
example : tests check_b5313527971d_49 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第二十三条（节选）　供水企业应当遵守下列规定：（一）不得擅自停止供水；（二）按照价格行政主管部门批准的水价标准计量收费；（三）安装的结算水表符合国家计量规定，并定期检定、更换和维修；（四）按照国家有关规定，供水企业职工应当持证上岗，设置对外服务窗口，公开服务内容、收费、维修标准;（五）按照规定向城市供水、用水行政主管部门、卫生行政主管部门定期报送相关资料；（六）按照国家规定设置供水管网水压测压点，保证供水管网压力符合国家规定的标准。
逐项履行和适用性核对
-/
def check_80292d0d0b18_23 : Rule :=
  ⟨"供水企业应当遵守下列规定：", .joint, "不得擅自停止供水", "按照价格行政主管部门批准的水价标准计量收费", ["安装的结算水表符合国家计量规定，并定期检定、更换和维修",
   "按照国家有关规定，供水企业职工应当持证上岗，设置对外服务窗口，公开服务内容、收费、维修标准",
   "按照规定向城市供水、用水行政主管部门、卫生行政主管部门定期报送相关资料",
   "按照国家规定设置供水管网水压测压点，保证供水管网压力符合国家规定的标准"]⟩
theorem rule_80292d0d0b18_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_80292d0d0b18_23 s xs = hit check_80292d0d0b18_23.mode ↔
      s = .yes ∧ xs.length = count check_80292d0d0b18_23 ∧ witness check_80292d0d0b18_23.mode ∈ xs :=
  hit_iff check_80292d0d0b18_23 s xs
example : tests check_80292d0d0b18_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第二十三条（节选）　乘客遇有下列情况之一的，可以拒绝支付车费：（一）客运出租汽车无计价器、计价器无有效检定合格证或者有计价器不使用的；（二）驾驶员不使用统一的出租汽车车费票据的；（三）客运出租汽车在起价费里程内发生故障，不能完成运送服务的；（四）未经乘客同意，中途招揽他人同乘的。
择一事由和适用性核对
-/
def check_b84f5c8a54a7_23 : Rule :=
  ⟨"乘客遇有下列情况之一的，可以拒绝支付车费：", .trigger, "客运出租汽车无计价器、计价器无有效检定合格证或者有计价器不使用的", "驾驶员不使用统一的出租汽车车费票据的", ["客运出租汽车在起价费里程内发生故障，不能完成运送服务的",
   "未经乘客同意，中途招揽他人同乘的"]⟩
theorem rule_b84f5c8a54a7_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b84f5c8a54a7_23 s xs = hit check_b84f5c8a54a7_23.mode ↔
      s = .yes ∧ xs.length = count check_b84f5c8a54a7_23 ∧ witness check_b84f5c8a54a7_23.mode ∈ xs :=
  hit_iff check_b84f5c8a54a7_23 s xs
example : tests check_b84f5c8a54a7_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第八条（节选）　公民应当维护市容和公共环境卫生，遵守下列规定：（一）养成健康生活习惯，不在禁止吸烟的场所吸烟；（二）爱护公共环境，遵守生活垃圾分类投放规定，不乱扔果皮、纸屑、烟头等垃圾，不随地吐痰、便溺；（三）维护市容整洁，按照规定及时清扫冰雪，维护公共场所和公共设施整洁，谨防在道路上发生泄漏、遗撒行为，不采摘花果、攀折树枝、损坏侵占绿地，不擅自在城市建成区内饲养畜禽，不乱涂、乱画、乱刻，不随意张贴、悬挂、发放广告传单；（四）增强生态意识，倡导低碳环保生活，避免过度包装，减少使用塑料制品和一次性餐具，保护水体环境，不向河流、库塘等沿岸和水体丢弃废弃物；（五）保护大气环境，不在禁止区域内露天烧烤，不在露天场所和垃圾收集容器内焚烧秸秆、树叶、垃圾或者其他废弃物；（六）移风易俗，文明举办节庆，不大操大办婚丧等活动；（七）提倡厚养薄葬、节俭治丧，文明祭祀，禁止在道路、广场、居民区、绿地、风景林地等公共场所抛撒、焚烧烧纸等封建迷信丧葬用品及逝者遗物，除国家民族政策允许外，禁止土葬；（八）其他维护市容和公共环境卫生的行为。
逐项履行和适用性核对
-/
def check_87b01219eacf_8 : Rule :=
  ⟨"公民应当维护市容和公共环境卫生，遵守下列规定：", .joint, "养成健康生活习惯，不在禁止吸烟的场所吸烟", "爱护公共环境，遵守生活垃圾分类投放规定，不乱扔果皮、纸屑、烟头等垃圾，不随地吐痰、便溺", ["维护市容整洁，按照规定及时清扫冰雪，维护公共场所和公共设施整洁，谨防在道路上发生泄漏、遗撒行为，不采摘花果、攀折树枝、损坏侵占绿地，不擅自在城市建成区内饲养畜禽，不乱涂、乱画、乱刻，不随意张贴、悬挂、发放广告传单",
   "增强生态意识，倡导低碳环保生活，避免过度包装，减少使用塑料制品和一次性餐具，保护水体环境，不向河流、库塘等沿岸和水体丢弃废弃物",
   "保护大气环境，不在禁止区域内露天烧烤，不在露天场所和垃圾收集容器内焚烧秸秆、树叶、垃圾或者其他废弃物",
   "移风易俗，文明举办节庆，不大操大办婚丧等活动",
   "提倡厚养薄葬、节俭治丧，文明祭祀，禁止在道路、广场、居民区、绿地、风景林地等公共场所抛撒、焚烧烧纸等封建迷信丧葬用品及逝者遗物，除国家民族政策允许外，禁止土葬",
   "其他维护市容和公共环境卫生的行为"]⟩
theorem rule_87b01219eacf_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_87b01219eacf_8 s xs = hit check_87b01219eacf_8.mode ↔
      s = .yes ∧ xs.length = count check_87b01219eacf_8 ∧ witness check_87b01219eacf_8.mode ∈ xs :=
  hit_iff check_87b01219eacf_8 s xs
example : tests check_87b01219eacf_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第二十八条（节选）　市级红色资源保护利用指导工作的机构应当会同党史、档案等部门和党校、高等院校、哲学社会科学研究等机构，吸纳民间红色资源研究组织，构建红色资源研究交流平台，开展下列工作：（一）对雷锋、杨靖宇等英雄模范、革命先烈精神的研究阐释；（二）对各县（区）涉及抗日战争起始地、解放战争转折地、新中国国歌素材地、抗美援朝出征地、共和国工业奠基地、雷锋精神发祥地等红色资源的发掘研究；（三）对改革开放和社会主义现代化建设新时期、中国特色社会主义新时代抗洪抢险、脱贫攻坚、抗疫、改革创新等红色精神的挖掘提炼；（四）推动红色资源理论和应用研究纳入哲学社会科学研究规划项目；（五）其他有益于红色资源保护利用的研究交流工作。
逐项履行和适用性核对
-/
def check_b828ce1a951d_28 : Rule :=
  ⟨"市级红色资源保护利用指导工作的机构应当会同党史、档案等部门和党校、高等院校、哲学社会科学研究等机构，吸纳民间红色资源研究组织，构建红色资源研究交流平台，开展下列工作：", .joint, "对雷锋、杨靖宇等英雄模范、革命先烈精神的研究阐释", "对各县（区）涉及抗日战争起始地、解放战争转折地、新中国国歌素材地、抗美援朝出征地、共和国工业奠基地、雷锋精神发祥地等红色资源的发掘研究", ["对改革开放和社会主义现代化建设新时期、中国特色社会主义新时代抗洪抢险、脱贫攻坚、抗疫、改革创新等红色精神的挖掘提炼",
   "推动红色资源理论和应用研究纳入哲学社会科学研究规划项目",
   "其他有益于红色资源保护利用的研究交流工作"]⟩
theorem rule_b828ce1a951d_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b828ce1a951d_28 s xs = hit check_b828ce1a951d_28.mode ↔
      s = .yes ∧ xs.length = count check_b828ce1a951d_28 ∧ witness check_b828ce1a951d_28.mode ∈ xs :=
  hit_iff check_b828ce1a951d_28 s xs
example : tests check_b828ce1a951d_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
