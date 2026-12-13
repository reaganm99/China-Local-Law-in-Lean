import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第四十二条（节选）　在自贸试验区推行以下改革，促进租赁业发展：（一）支持自贸试验区内租赁公司利用国家外汇储备，开展飞机、新型船舶、海洋工程结构物和大型成套进口设备等租赁业务。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fa197034e485_42 : Rule :=
  ⟨"在自贸试验区推行以下改革，促进租赁业发展", .includeItem, ["支持自贸试验区内租赁公司利用国家外汇储备，开展飞机、新型船舶、海洋工程结构物和大型成套进口设备等租赁业务"]⟩
theorem rule_fa197034e485_42 (e : Evidence) :
    review check_fa197034e485_42 1 e = positive check_fa197034e485_42.mode ↔
    e.scope check_fa197034e485_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa197034e485_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fa197034e485_42 1 e
set_option maxRecDepth 4096 in
example : tests check_fa197034e485_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fa197034e485_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第五十三条（节选）　对有下列情形的组织和个人，由市和区人民政府或者中医药主管部门依法给予表彰、奖励：（一）在中医药医疗、教育、科研和管理等方面取得突出成绩的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fe8bfe3d2452_53 : Rule :=
  ⟨"对有下列情形的组织和个人，由市和区人民政府或者中医药主管部门依法给予表彰、奖励", .includeItem, ["在中医药医疗、教育、科研和管理等方面取得突出成绩的"]⟩
theorem rule_fe8bfe3d2452_53 (e : Evidence) :
    review check_fe8bfe3d2452_53 1 e = positive check_fe8bfe3d2452_53.mode ↔
    e.scope check_fe8bfe3d2452_53.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe8bfe3d2452_53 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fe8bfe3d2452_53 1 e
set_option maxRecDepth 4096 in
example : tests check_fe8bfe3d2452_53 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fe8bfe3d2452_53 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第二十七条（节选）　下列人员准予行使选举权利：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6c08b68ed8d9_27 : Rule :=
  ⟨"下列人员准予行使选举权利", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_6c08b68ed8d9_27 (e : Evidence) :
    review check_6c08b68ed8d9_27 1 e = positive check_6c08b68ed8d9_27.mode ↔
    e.scope check_6c08b68ed8d9_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6c08b68ed8d9_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6c08b68ed8d9_27 1 e
set_option maxRecDepth 4096 in
example : tests check_6c08b68ed8d9_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6c08b68ed8d9_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第二十一条（节选）　患者及其家属和其他人员应当遵守法律、法规、规章和医院安全秩序管理制度，不得有下列妨碍医院医疗秩序的行为：（一）大声喧哗、吵闹，扰乱医疗秩序；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2fec6f709158_21 : Rule :=
  ⟨"患者及其家属和其他人员应当遵守法律、法规、规章和医院安全秩序管理制度，不得有下列妨碍医院医疗秩序的行为", .includeItem, ["大声喧哗、吵闹，扰乱医疗秩序"]⟩
theorem rule_2fec6f709158_21 (e : Evidence) :
    review check_2fec6f709158_21 1 e = positive check_2fec6f709158_21.mode ↔
    e.scope check_2fec6f709158_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2fec6f709158_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2fec6f709158_21 1 e
set_option maxRecDepth 4096 in
example : tests check_2fec6f709158_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2fec6f709158_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第十四条（节选）　医疗保健机构提供下列孕产期保健服务：（一）为准备怀孕的夫妻提供孕前健康指导咨询、孕前医学检查和健康状况评估；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2f6c88a4c174_14 : Rule :=
  ⟨"医疗保健机构提供下列孕产期保健服务", .includeItem, ["为准备怀孕的夫妻提供孕前健康指导咨询、孕前医学检查和健康状况评估"]⟩
theorem rule_2f6c88a4c174_14 (e : Evidence) :
    review check_2f6c88a4c174_14 1 e = positive check_2f6c88a4c174_14.mode ↔
    e.scope check_2f6c88a4c174_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2f6c88a4c174_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2f6c88a4c174_14 1 e
set_option maxRecDepth 4096 in
example : tests check_2f6c88a4c174_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2f6c88a4c174_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第二十七条（节选）　举行集会、游行、示威，必须遵守下列规定：（一）不得包围、冲击国家机关；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_630fae7820ff_27 : Rule :=
  ⟨"举行集会、游行、示威，必须遵守下列规定", .includeItem, ["不得包围、冲击国家机关"]⟩
theorem rule_630fae7820ff_27 (e : Evidence) :
    review check_630fae7820ff_27 1 e = positive check_630fae7820ff_27.mode ↔
    e.scope check_630fae7820ff_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_630fae7820ff_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_630fae7820ff_27 1 e
set_option maxRecDepth 4096 in
example : tests check_630fae7820ff_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_630fae7820ff_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第三条（节选）　家庭医生签约服务包括下列内容：（一）常见病和多发病的中西医诊治、合理用药、就医指导等基本医疗服务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6fb6a990c229_3 : Rule :=
  ⟨"家庭医生签约服务包括下列内容", .includeItem, ["常见病和多发病的中西医诊治、合理用药、就医指导等基本医疗服务"]⟩
theorem rule_6fb6a990c229_3 (e : Evidence) :
    review check_6fb6a990c229_3 1 e = positive check_6fb6a990c229_3.mode ↔
    e.scope check_6fb6a990c229_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6fb6a990c229_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6fb6a990c229_3 1 e
set_option maxRecDepth 4096 in
example : tests check_6fb6a990c229_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6fb6a990c229_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第二十六条（节选）　经鉴定确认为危险房屋的，房屋所有人、使用人或者有关责任人应当分别按照下列情况处理：（一）采取适当安全技术措施处理后，解除危险的，可以继续使用；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e762b438bbcc_26 : Rule :=
  ⟨"经鉴定确认为危险房屋的，房屋所有人、使用人或者有关责任人应当分别按照下列情况处理", .includeItem, ["采取适当安全技术措施处理后，解除危险的，可以继续使用"]⟩
theorem rule_e762b438bbcc_26 (e : Evidence) :
    review check_e762b438bbcc_26 1 e = positive check_e762b438bbcc_26.mode ↔
    e.scope check_e762b438bbcc_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e762b438bbcc_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e762b438bbcc_26 1 e
set_option maxRecDepth 4096 in
example : tests check_e762b438bbcc_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e762b438bbcc_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第二十三条（节选）　气象灾害应急预案启动后，市和区、县人民政府应当根据气象灾害应急处置需要，组织有关部门采取下列相应应急措施：（一）划定气象灾害危险区域，情况紧急时，组织人员撤离、疏散，转移重要财产，开展自救互救；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_33053375771f_23 : Rule :=
  ⟨"气象灾害应急预案启动后，市和区、县人民政府应当根据气象灾害应急处置需要，组织有关部门采取下列相应应急措施", .duty, ["划定气象灾害危险区域，情况紧急时，组织人员撤离、疏散，转移重要财产，开展自救互救"]⟩
theorem rule_33053375771f_23 (e : Evidence) :
    review check_33053375771f_23 1 e = positive check_33053375771f_23.mode ↔
    e.scope check_33053375771f_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_33053375771f_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_33053375771f_23 1 e
set_option maxRecDepth 4096 in
example : tests check_33053375771f_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_33053375771f_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第十三条（节选）　面积大于八公顷且具备下列条件之一的湿地，可以列入市级重要湿地名录：（一）具有典型性、代表性、稀有性或者独特性的湿地；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_39ebd596ca3b_13 : Rule :=
  ⟨"面积大于八公顷且具备下列条件之一的湿地，可以列入市级重要湿地名录", .includeItem, ["具有典型性、代表性、稀有性或者独特性的湿地"]⟩
theorem rule_39ebd596ca3b_13 (e : Evidence) :
    review check_39ebd596ca3b_13 1 e = positive check_39ebd596ca3b_13.mode ↔
    e.scope check_39ebd596ca3b_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_39ebd596ca3b_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_39ebd596ca3b_13 1 e
set_option maxRecDepth 4096 in
example : tests check_39ebd596ca3b_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_39ebd596ca3b_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第二十五条（节选）　行政机关、法律法规授权的具有管理公共事务职能的组织在法定权限范围内，可以对没有失信信息记录的守信主体采取以下激励措施：（一）在实施行政许可中，根据实际情况给予优先办理、简化程序等便利服务措施；
首项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3f085cebdfae_25 : Rule :=
  ⟨"行政机关、法律法规授权的具有管理公共事务职能的组织在法定权限范围内，可以对没有失信信息记录的守信主体采取以下激励措施", .option, ["在实施行政许可中，根据实际情况给予优先办理、简化程序等便利服务措施"]⟩
theorem rule_3f085cebdfae_25 (e : Evidence) :
    review check_3f085cebdfae_25 1 e = positive check_3f085cebdfae_25.mode ↔
    e.scope check_3f085cebdfae_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3f085cebdfae_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3f085cebdfae_25 1 e
set_option maxRecDepth 4096 in
example : tests check_3f085cebdfae_25 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3f085cebdfae_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第二十三条（节选）　有关部门和单位违反本办法规定，有下列情形之一的，对其主要负责人、负有责任的主管人员和其他责任人员依法给予降级或者撤职的处分；造成严重危害后果的，依法给予开除的处分；构成犯罪的，依法追究刑事责任：（一）未依照本办法的规定履行报告职责，对突发公共卫生事件隐瞒、缓报、谎报或者授意他人隐瞒、缓报、谎报的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_65f63c8970f6_23 : Rule :=
  ⟨"有关部门和单位违反本办法规定，有下列情形之一的，对其主要负责人、负有责任的主管人员和其他责任人员依法给予降级或者撤职的处分；造成严重危害后果的，依法给予开除的处分；构成犯罪的，依法追究刑事责任", .includeItem, ["未依照本办法的规定履行报告职责，对突发公共卫生事件隐瞒、缓报、谎报或者授意他人隐瞒、缓报、谎报的"]⟩
theorem rule_65f63c8970f6_23 (e : Evidence) :
    review check_65f63c8970f6_23 1 e = positive check_65f63c8970f6_23.mode ↔
    e.scope check_65f63c8970f6_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65f63c8970f6_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_65f63c8970f6_23 1 e
set_option maxRecDepth 4096 in
example : tests check_65f63c8970f6_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_65f63c8970f6_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第八条（节选）　肥料生产企业生产下列肥料产品，应当向市农业行政主管部门申请登记：（一）复混肥料、掺混肥料、配方肥；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f226822ee1b4_8 : Rule :=
  ⟨"肥料生产企业生产下列肥料产品，应当向市农业行政主管部门申请登记", .duty, ["复混肥料、掺混肥料、配方肥"]⟩
theorem rule_f226822ee1b4_8 (e : Evidence) :
    review check_f226822ee1b4_8 1 e = positive check_f226822ee1b4_8.mode ↔
    e.scope check_f226822ee1b4_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f226822ee1b4_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f226822ee1b4_8 1 e
set_option maxRecDepth 4096 in
example : tests check_f226822ee1b4_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f226822ee1b4_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第四十七条（节选）　院前医疗急救机构及其人员有下列行为之一的，由卫生健康主管部门责令改正，给予警告、通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未按照院前医疗急救服务标准和规范提供院前医疗急救服务的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_846e66bfed8a_47 : Rule :=
  ⟨"院前医疗急救机构及其人员有下列行为之一的，由卫生健康主管部门责令改正，给予警告、通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分", .includeItem, ["未按照院前医疗急救服务标准和规范提供院前医疗急救服务的"]⟩
theorem rule_846e66bfed8a_47 (e : Evidence) :
    review check_846e66bfed8a_47 1 e = positive check_846e66bfed8a_47.mode ↔
    e.scope check_846e66bfed8a_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_846e66bfed8a_47 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_846e66bfed8a_47 1 e
set_option maxRecDepth 4096 in
example : tests check_846e66bfed8a_47 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_846e66bfed8a_47 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第四十八条（节选）　医疗机构有下列行为之一的，由卫生健康主管部门责令改正，给予警告、通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：（一）拒绝、拖延接收患者的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_846e66bfed8a_48 : Rule :=
  ⟨"医疗机构有下列行为之一的，由卫生健康主管部门责令改正，给予警告、通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分", .includeItem, ["拒绝、拖延接收患者的"]⟩
theorem rule_846e66bfed8a_48 (e : Evidence) :
    review check_846e66bfed8a_48 1 e = positive check_846e66bfed8a_48.mode ↔
    e.scope check_846e66bfed8a_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_846e66bfed8a_48 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_846e66bfed8a_48 1 e
set_option maxRecDepth 4096 in
example : tests check_846e66bfed8a_48 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_846e66bfed8a_48 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第四十九条（节选）　有下列行为之一，构成违反治安管理行为的，由公安机关依法予以治安处罚；构成犯罪的，依法追究刑事责任：（一）恶意拨打、占用“120”呼叫号码和线路资源，致使院前医疗急救服务工作不能正常进行的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_846e66bfed8a_49 : Rule :=
  ⟨"有下列行为之一，构成违反治安管理行为的，由公安机关依法予以治安处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["恶意拨打、占用“120”呼叫号码和线路资源，致使院前医疗急救服务工作不能正常进行的"]⟩
theorem rule_846e66bfed8a_49 (e : Evidence) :
    review check_846e66bfed8a_49 1 e = positive check_846e66bfed8a_49.mode ↔
    e.scope check_846e66bfed8a_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_846e66bfed8a_49 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_846e66bfed8a_49 1 e
set_option maxRecDepth 4096 in
example : tests check_846e66bfed8a_49 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_846e66bfed8a_49 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
