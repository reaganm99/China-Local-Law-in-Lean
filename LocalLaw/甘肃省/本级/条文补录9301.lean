import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第十九条（节选）　年中召开的乡镇人民代表大会会议，根据实际情况，可以安排下列议程：（一）听取和审议乡镇人民政府上半年工作情况的报告；（二）听取和审议乡镇人民政府有关民主法治建设的重大措施以及区域发展总体规划、城镇建设、重大民生工程、重大建设项目等专项工作报告；（三）审查和批准本级预算调整方案、本级决算；（四）选举及其他事项。
按项核对可选方式
-/
def check_1c91a4cc3275_19 : Rule :=
  ⟨"年中召开的乡镇人民代表大会会议，根据实际情况，可以安排下列议程：", .option, ["听取和审议乡镇人民政府上半年工作情况的报告", "听取和审议乡镇人民政府有关民主法治建设的重大措施以及区域发展总体规划、城镇建设、重大民生工程、重大建设项目等专项工作报告", "审查和批准本级预算调整方案、本级决算", "选举及其他事项"]⟩
theorem rule_1c91a4cc3275_19 (i : Nat) (e : Evidence) :
    review check_1c91a4cc3275_19 i e = positive check_1c91a4cc3275_19.mode ↔
    e.scope check_1c91a4cc3275_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1c91a4cc3275_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1c91a4cc3275_19 i e
example : tests check_1c91a4cc3275_19 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d6bb34de1
原文节选
第六条（节选）　下列事项按照审批权限报请批准时，应当报告常务委员会：（一）省人民政府行政管理体制改革、机构改革和机构编制管理的有关情况；（二）本省县级以上行政区划的调整、变更及民族自治地方的建立、变动的情况；（三）同国外建立省际友好关系的情况。
按项核对办理要求
-/
def check_b167f1712d38_6 : Rule :=
  ⟨"下列事项按照审批权限报请批准时，应当报告常务委员会：", .duty, ["省人民政府行政管理体制改革、机构改革和机构编制管理的有关情况", "本省县级以上行政区划的调整、变更及民族自治地方的建立、变动的情况", "同国外建立省际友好关系的情况"]⟩
theorem rule_b167f1712d38_6 (i : Nat) (e : Evidence) :
    review check_b167f1712d38_6 i e = positive check_b167f1712d38_6.mode ↔
    e.scope check_b167f1712d38_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b167f1712d38_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b167f1712d38_6 i e
example : tests check_b167f1712d38_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第三十一条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）省人民政府关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）省人民政府关于上一年度省级财政决算草案的报告，关于上一年度省级预算执行和其他财政收支情况的审计工作报告，关于上一年度省级预算执行和其他财政收支审计查出问题整改情况的报告；（三）省人民政府关于法治政府建设情况的报告；（四）省人民政府关于年度环境状况和环境保护目标完成情况的报告；（五）省人民政府关于国有资产管理情况的报告；（六）省人民政府关于地方金融工作有关情况的报告；（七）常务委员会执法检查组提出的执法检查报告；（八）专门委员会关于省人民代表大会会议主席团交付的代表议案审议结果或者处理意见的报告；（九）代表工作机构和有关机关关于省人民代表大会代表建议、批评和意见办理情况的报告；（十）常务委员会法制工作委员会关于备案审查工作情况的报告；（十一）其他报告。
按项核对审议与决定事项
-/
def check_98e040e8498d_31 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["省人民政府关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "省人民政府关于上一年度省级财政决算草案的报告，关于上一年度省级预算执行和其他财政收支情况的审计工作报告，关于上一年度省级预算执行和其他财政收支审计查出问题整改情况的报告", "省人民政府关于法治政府建设情况的报告", "省人民政府关于年度环境状况和环境保护目标完成情况的报告", "省人民政府关于国有资产管理情况的报告", "省人民政府关于地方金融工作有关情况的报告", "常务委员会执法检查组提出的执法检查报告", "专门委员会关于省人民代表大会会议主席团交付的代表议案审议结果或者处理意见的报告", "代表工作机构和有关机关关于省人民代表大会代表建议、批评和意见办理情况的报告", "常务委员会法制工作委员会关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_98e040e8498d_31 (i : Nat) (e : Evidence) :
    review check_98e040e8498d_31 i e = positive check_98e040e8498d_31.mode ↔
    e.scope check_98e040e8498d_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_98e040e8498d_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_98e040e8498d_31 i e
example : tests check_98e040e8498d_31 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第七条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案；（三）决定列席会议人员名单；（四）会议的其他准备事项。
按项核对列明工作
-/
def check_12b985e4e692_7 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_12b985e4e692_7 (i : Nat) (e : Evidence) :
    review check_12b985e4e692_7 i e = positive check_12b985e4e692_7.mode ↔
    e.scope check_12b985e4e692_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12b985e4e692_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_12b985e4e692_7 i e
example : tests check_12b985e4e692_7 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第十二条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）会议日程；（二）副秘书长的人选；（三）会议期间代表提出议案的截止时间；（四）其他需要决定的事项。
按项核对审议与决定事项
-/
def check_12b985e4e692_12 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["会议日程", "副秘书长的人选", "会议期间代表提出议案的截止时间", "其他需要决定的事项"]⟩
theorem rule_12b985e4e692_12 (i : Nat) (e : Evidence) :
    review check_12b985e4e692_12 i e = positive check_12b985e4e692_12.mode ↔
    e.scope check_12b985e4e692_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12b985e4e692_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_12b985e4e692_12 i e
example : tests check_12b985e4e692_12 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第五条（节选）　科技成果持有者可以采用下列方式进行科技成果转化：(一)自行投资实施转化；(二)向他人转让该科技成果；(三)许可他人使用该科技成果；(四)以该科技成果作为合作条件，与他人共同实施转化；(五)以该科技成果作价投资，折算股份或者出资比例；(六)其他协商确定的方式。
按项核对可选方式
-/
def check_b231509666f4_5 : Rule :=
  ⟨"科技成果持有者可以采用下列方式进行科技成果转化：", .option, ["自行投资实施转化", "向他人转让该科技成果", "许可他人使用该科技成果", "以该科技成果作为合作条件，与他人共同实施转化", "以该科技成果作价投资，折算股份或者出资比例", "其他协商确定的方式"]⟩
theorem rule_b231509666f4_5 (i : Nat) (e : Evidence) :
    review check_b231509666f4_5 i e = positive check_b231509666f4_5.mode ↔
    e.scope check_b231509666f4_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b231509666f4_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b231509666f4_5 i e
example : tests check_b231509666f4_5 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286be7922a5b
原文节选
第六条（节选）　对下列科技成果转化项目，县级以上人民政府通过政府采购、研究开发资助、后补助、发布产业技术指导目录、示范推广等方式予以支持：(一)能够显著提高产业技术水平、经济效益或者能够形成促进社会经济健康发展的新产业的；(二)能够显著提高国家安全能力和公共安全水平的；(三)能够合理开发和利用资源、节约能源、降低消耗以及防治环境污染、保护生态、提高应对气候变化和防灾减灾能力的；(四)能够改善民生和提高公共健康水平的；(五)能够促进高产、优质、高效、生态、安全农业或者农村经济发展的；(六)能够加快少数民族地区、边远地区、贫困地区社会经济发展的。
按项核对政策支持
-/
def check_b231509666f4_6 : Rule :=
  ⟨"对下列科技成果转化项目，县级以上人民政府通过政府采购、研究开发资助、后补助、发布产业技术指导目录、示范推广等方式予以支持：", .support, ["能够显著提高产业技术水平、经济效益或者能够形成促进社会经济健康发展的新产业的", "能够显著提高国家安全能力和公共安全水平的", "能够合理开发和利用资源、节约能源、降低消耗以及防治环境污染、保护生态、提高应对气候变化和防灾减灾能力的", "能够改善民生和提高公共健康水平的", "能够促进高产、优质、高效、生态、安全农业或者农村经济发展的", "能够加快少数民族地区、边远地区、贫困地区社会经济发展的"]⟩
theorem rule_b231509666f4_6 (i : Nat) (e : Evidence) :
    review check_b231509666f4_6 i e = positive check_b231509666f4_6.mode ↔
    e.scope check_b231509666f4_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b231509666f4_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b231509666f4_6 i e
example : tests check_b231509666f4_6 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第四十五条（节选）　在公路及公路用地范围之内实施下列行为，应当经县级以上人民政府交通运输主管部门或者其他有关部门许可或者批准同意：（一）因修建铁路、机场、供电、水利、通信等建设工程需要占用、挖掘公路、公路用地或者使公路改线的；（二）跨越、穿越公路修建桥梁、渡槽或者架设、埋设管道、电缆等设施的；（三）在公路用地范围内架设、埋设管道、电缆等设施的；（四）利用公路桥梁、公路隧道、涵洞铺设电缆等设施的；（五）在公路用地范围内或者利用跨越公路的设施设置非公路标志的；（六）在公路上增设或者改造平面交叉道口的；（七）更新采伐护路林的。
按项核对办理要求
-/
def check_85b302223cfa_45 : Rule :=
  ⟨"在公路及公路用地范围之内实施下列行为，应当经县级以上人民政府交通运输主管部门或者其他有关部门许可或者批准同意：", .duty, ["因修建铁路、机场、供电、水利、通信等建设工程需要占用、挖掘公路、公路用地或者使公路改线的", "跨越、穿越公路修建桥梁、渡槽或者架设、埋设管道、电缆等设施的", "在公路用地范围内架设、埋设管道、电缆等设施的", "利用公路桥梁、公路隧道、涵洞铺设电缆等设施的", "在公路用地范围内或者利用跨越公路的设施设置非公路标志的", "在公路上增设或者改造平面交叉道口的", "更新采伐护路林的"]⟩
theorem rule_85b302223cfa_45 (i : Nat) (e : Evidence) :
    review check_85b302223cfa_45 i e = positive check_85b302223cfa_45.mode ↔
    e.scope check_85b302223cfa_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_85b302223cfa_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_85b302223cfa_45 i e
example : tests check_85b302223cfa_45 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第四十八条（节选）　县级以上人民政府应当按照下列标准确定公路用地范围：（一）公路两侧有边沟（坡顶截水沟、坡脚护坡道）的，其用地范围为边沟外缘起不少于一米的区域；（二）公路两侧无边沟的，其用地范围为路堤或者护坡道坡脚向外不少于一米的区域。
按项核对办理要求
-/
def check_85b302223cfa_48 : Rule :=
  ⟨"县级以上人民政府应当按照下列标准确定公路用地范围：", .duty, ["公路两侧有边沟（坡顶截水沟、坡脚护坡道）的，其用地范围为边沟外缘起不少于一米的区域", "公路两侧无边沟的，其用地范围为路堤或者护坡道坡脚向外不少于一米的区域"]⟩
theorem rule_85b302223cfa_48 (i : Nat) (e : Evidence) :
    review check_85b302223cfa_48 i e = positive check_85b302223cfa_48.mode ↔
    e.scope check_85b302223cfa_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_85b302223cfa_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_85b302223cfa_48 i e
example : tests check_85b302223cfa_48 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第十五条（节选）　禁止生产、销售下列农业机械：（一）不符合国家技术规范强制性要求的；（二）不符合农业机械安全技术标准的；（三）依法实行工业产品生产许可证管理而未取得许可证的；（四）依法应当进行认证而未经认证的；（五）利用残次零配件或者报废农业机械的发动机、方向机、变速器、车架等部件拼装的；（六）国家明令淘汰的；（七）法律、行政法规禁止生产、销售的其他农业机械。
按项核对明列禁止
-/
def check_34baffc9cf3a_15 : Rule :=
  ⟨"禁止生产、销售下列农业机械：", .ban, ["不符合国家技术规范强制性要求的", "不符合农业机械安全技术标准的", "依法实行工业产品生产许可证管理而未取得许可证的", "依法应当进行认证而未经认证的", "利用残次零配件或者报废农业机械的发动机、方向机、变速器、车架等部件拼装的", "国家明令淘汰的", "法律、行政法规禁止生产、销售的其他农业机械"]⟩
theorem rule_34baffc9cf3a_15 (i : Nat) (e : Evidence) :
    review check_34baffc9cf3a_15 i e = positive check_34baffc9cf3a_15.mode ↔
    e.scope check_34baffc9cf3a_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_34baffc9cf3a_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_34baffc9cf3a_15 i e
example : tests check_34baffc9cf3a_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第十一条（节选）　省人民政府农业农村主管部门应当建立种质资源库（场、区、圃），并根据需要建立种质资源保护区和种质资源保护地，重点保护下列种质资源：（一）列入国家和本省重点保护名录的天然农作物种质资源；（二）珍稀、濒危和本省特有的农作物种质资源；（三）具有特色优势或者特殊价值的农作物种质资源；（四）其他具有保护价值的种质资源。
按项核对办理要求
-/
def check_3f8c023d0159_11 : Rule :=
  ⟨"省人民政府农业农村主管部门应当建立种质资源库（场、区、圃），并根据需要建立种质资源保护区和种质资源保护地，重点保护下列种质资源：", .duty, ["列入国家和本省重点保护名录的天然农作物种质资源", "珍稀、濒危和本省特有的农作物种质资源", "具有特色优势或者特殊价值的农作物种质资源", "其他具有保护价值的种质资源"]⟩
theorem rule_3f8c023d0159_11 (i : Nat) (e : Evidence) :
    review check_3f8c023d0159_11 i e = positive check_3f8c023d0159_11.mode ↔
    e.scope check_3f8c023d0159_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3f8c023d0159_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3f8c023d0159_11 i e
example : tests check_3f8c023d0159_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第十九条（节选）　经营者应当向消费者出具载明下列内容的凭据：(一)双方名称或者姓名、联系方式等；(二)经营者收款账户信息、预收金额、支付方式、履约保证措施；(三)兑付商品或者服务项目的内容、地点、数量、质量以及兑付计算种类、收费标准、扣费方式；(四)履行期限以及经营场所自有或者租赁、租期；(五)风险提示；(六)赠送权益的使用范围、条件及退款的处理方式；(七)变更、中止、终止等情形预收款的处理方式；(八)退款计算方法、渠道、手续费；(九)挂失、补办、转让方式；(十)消费记录、余额查询方式；(十一)违约责任；(十二)解决争议的方法。
按项核对办理要求
-/
def check_15dd48d27e6a_19 : Rule :=
  ⟨"经营者应当向消费者出具载明下列内容的凭据：", .duty, ["双方名称或者姓名、联系方式等", "经营者收款账户信息、预收金额、支付方式、履约保证措施", "兑付商品或者服务项目的内容、地点、数量、质量以及兑付计算种类、收费标准、扣费方式", "履行期限以及经营场所自有或者租赁、租期", "风险提示", "赠送权益的使用范围、条件及退款的处理方式", "变更、中止、终止等情形预收款的处理方式", "退款计算方法、渠道、手续费", "挂失、补办、转让方式", "消费记录、余额查询方式", "违约责任", "解决争议的方法"]⟩
theorem rule_15dd48d27e6a_19 (i : Nat) (e : Evidence) :
    review check_15dd48d27e6a_19 i e = positive check_15dd48d27e6a_19.mode ↔
    e.scope check_15dd48d27e6a_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_15dd48d27e6a_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_15dd48d27e6a_19 i e
example : tests check_15dd48d27e6a_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文节选
第十一条（节选）　审计查出问题整改情况按照下列要求向本级人大常委会报告：（一）本级预算执行和其他财政收支审计查出问题整改情况，由本级人民政府相关负责人报告或者由人民政府委托审计机关主要负责人报告；（二）审计查出问题比较多的部门、单位整改情况，由其部门、单位主要负责人报告；（三）本级人大常委会要求开展的专项审计查出问题整改情况，由审计机关主要负责人报告。
按项核对办理规定
-/
def check_703e67c27460_11 : Rule :=
  ⟨"审计查出问题整改情况按照下列要求向本级人大常委会报告：", .standard, ["本级预算执行和其他财政收支审计查出问题整改情况，由本级人民政府相关负责人报告或者由人民政府委托审计机关主要负责人报告", "审计查出问题比较多的部门、单位整改情况，由其部门、单位主要负责人报告", "本级人大常委会要求开展的专项审计查出问题整改情况，由审计机关主要负责人报告"]⟩
theorem rule_703e67c27460_11 (i : Nat) (e : Evidence) :
    review check_703e67c27460_11 i e = positive check_703e67c27460_11.mode ↔
    e.scope check_703e67c27460_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_703e67c27460_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_703e67c27460_11 i e
example : tests check_703e67c27460_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第九条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）省、市（州）人民政府制定的规章；（二）县级以上地方各级人民政府及其办公厅（室）制定的行政规范性文件；（三）监察委员会或者其会同有关国家机关制定的监察规范性文件；（四）人民法院、人民检察院或者其会同有关国家机关制定的司法规范性文件；（五）其他应当依法向本级人民代表大会常务委员会报送备案的规范性文件。
按项核对办理要求
-/
def check_d8449a05defa_9 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .duty, ["省、市（州）人民政府制定的规章", "县级以上地方各级人民政府及其办公厅（室）制定的行政规范性文件", "监察委员会或者其会同有关国家机关制定的监察规范性文件", "人民法院、人民检察院或者其会同有关国家机关制定的司法规范性文件", "其他应当依法向本级人民代表大会常务委员会报送备案的规范性文件"]⟩
theorem rule_d8449a05defa_9 (i : Nat) (e : Evidence) :
    review check_d8449a05defa_9 i e = positive check_d8449a05defa_9.mode ↔
    e.scope check_d8449a05defa_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d8449a05defa_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d8449a05defa_9 i e
example : tests check_d8449a05defa_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第十条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）市（州）和县（市、区）人民代表大会及其常务委员会作出的决议、决定等规范性文件；（二）乡（镇）人民代表大会作出的决议、决定等规范性文件；（三）依法应当向上一级人民代表大会常务委员会报送备案的其他规范性文件。
按项核对办理要求
-/
def check_d8449a05defa_10 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["市（州）和县（市、区）人民代表大会及其常务委员会作出的决议、决定等规范性文件", "乡（镇）人民代表大会作出的决议、决定等规范性文件", "依法应当向上一级人民代表大会常务委员会报送备案的其他规范性文件"]⟩
theorem rule_d8449a05defa_10 (i : Nat) (e : Evidence) :
    review check_d8449a05defa_10 i e = positive check_d8449a05defa_10.mode ↔
    e.scope check_d8449a05defa_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d8449a05defa_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d8449a05defa_10 i e
example : tests check_d8449a05defa_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第九条（节选）　县级以上工商行政管理部门和其他有关行政管理部门对下列含有格式条款的合同，依照法律、行政法规的规定，应当对提供格式条款一方订立合同行为进行监督管理：（一）房屋买卖、转让、租赁合同；（二）物业管理合同；（三）旅游合同；（四）供用电、水、气、热力合同；（五）邮政、电信合同；（六）其他含有格式条款的合同。
按项核对办理要求
-/
def check_997b5354c23e_9 : Rule :=
  ⟨"县级以上工商行政管理部门和其他有关行政管理部门对下列含有格式条款的合同，依照法律、行政法规的规定，应当对提供格式条款一方订立合同行为进行监督管理：", .duty, ["房屋买卖、转让、租赁合同", "物业管理合同", "旅游合同", "供用电、水、气、热力合同", "邮政、电信合同", "其他含有格式条款的合同"]⟩
theorem rule_997b5354c23e_9 (i : Nat) (e : Evidence) :
    review check_997b5354c23e_9 i e = positive check_997b5354c23e_9.mode ↔
    e.scope check_997b5354c23e_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_997b5354c23e_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_997b5354c23e_9 i e
example : tests check_997b5354c23e_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第十四条（节选）　当事人不得采用下列手段与他人订立或者履行合同：（一）伪造合同或者虚构合同主体或者盗用、假冒他人名义订立合同的；（二）为他人利用合同进行违法活动提供营业执照、盖有公章的空白合同书、证明、函件和银行帐户的；（三）无履约能力或者夸大履约能力，采取欺诈手段订立合同，在获取合同约定的价款、酬金或者货物后，在合同约定的期限内不履行合同义务或者只履行部分合同义务，又不退还对方当事人价款、酬金（含利息）或者货物的；（四）当事人一方无正当理由中止履行合同或者不履行合同，不退还所收定金、质量保证金、履约保证金、预付款、材料款或者拒不支付加工费的；（五）利用虚假广告和信息，诱人订立合同，骗取中介费、立项费、培训费等费用的；（六）以伪造、变造、作废的票据或者其他虚假产权证明作担保订立合同的；（七）以提供优惠合作（合伙、联营、加工）条件为名，通过合同推销假冒伪劣产品或者高价购进有关设备，损害合作方或者他人合法权益的；（八）挥霍或者低价销售对方当事人的财物，不履行合同义务的；（九）订立使对方当事人根本无法履行的合同的；（十）采用其他欺诈手段订立或者履行合同的。
按项核对明列禁止
-/
def check_997b5354c23e_14 : Rule :=
  ⟨"当事人不得采用下列手段与他人订立或者履行合同：", .ban, ["伪造合同或者虚构合同主体或者盗用、假冒他人名义订立合同的", "为他人利用合同进行违法活动提供营业执照、盖有公章的空白合同书、证明、函件和银行帐户的", "无履约能力或者夸大履约能力，采取欺诈手段订立合同，在获取合同约定的价款、酬金或者货物后，在合同约定的期限内不履行合同义务或者只履行部分合同义务，又不退还对方当事人价款、酬金（含利息）或者货物的", "当事人一方无正当理由中止履行合同或者不履行合同，不退还所收定金、质量保证金、履约保证金、预付款、材料款或者拒不支付加工费的", "利用虚假广告和信息，诱人订立合同，骗取中介费、立项费、培训费等费用的", "以伪造、变造、作废的票据或者其他虚假产权证明作担保订立合同的", "以提供优惠合作（合伙、联营、加工）条件为名，通过合同推销假冒伪劣产品或者高价购进有关设备，损害合作方或者他人合法权益的", "挥霍或者低价销售对方当事人的财物，不履行合同义务的", "订立使对方当事人根本无法履行的合同的", "采用其他欺诈手段订立或者履行合同的"]⟩
theorem rule_997b5354c23e_14 (i : Nat) (e : Evidence) :
    review check_997b5354c23e_14 i e = positive check_997b5354c23e_14.mode ↔
    e.scope check_997b5354c23e_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_997b5354c23e_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_997b5354c23e_14 i e
example : tests check_997b5354c23e_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第十五条（节选）　当事人不得采用下列手段危害国家利益、社会公共利益和他人合法权益：（一）通过贿赂订立、履行合同骗取资产的；（二）通过合资、合作或者联营合同，无偿或者未经评估低价占有国有资产的；（三）利用合同倒卖国家禁止或者限制自由买卖的商品的；（四）擅自变更或者解除国家任务和国家订货合同的；（五）利用合同非法转让、转包、转租资产，牟取非法收入的；（六）通过合同非法改变资产所有权的；（七）其他利用合同危害国家利益、社会公共利益和他人合法权益的。
按项核对明列禁止
-/
def check_997b5354c23e_15 : Rule :=
  ⟨"当事人不得采用下列手段危害国家利益、社会公共利益和他人合法权益：", .ban, ["通过贿赂订立、履行合同骗取资产的", "通过合资、合作或者联营合同，无偿或者未经评估低价占有国有资产的", "利用合同倒卖国家禁止或者限制自由买卖的商品的", "擅自变更或者解除国家任务和国家订货合同的", "利用合同非法转让、转包、转租资产，牟取非法收入的", "通过合同非法改变资产所有权的", "其他利用合同危害国家利益、社会公共利益和他人合法权益的"]⟩
theorem rule_997b5354c23e_15 (i : Nat) (e : Evidence) :
    review check_997b5354c23e_15 i e = positive check_997b5354c23e_15.mode ↔
    e.scope check_997b5354c23e_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_997b5354c23e_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_997b5354c23e_15 i e
example : tests check_997b5354c23e_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第九条（节选）　下列情形应当以普通话为基本用语：（一）国家机关、人民团体、事业单位的公务活动用语；（二）幼儿园、学校及其他教育机构的教育教学和校园用语；（三）广播电视和网络等媒体的播音、主持、采访用语，电影、电视剧及话剧用语，汉语文音像制品用语；（四）公共服务行业直接面向公众的服务用语。
按项核对办理要求
-/
def check_539e7d7ce588_9 : Rule :=
  ⟨"下列情形应当以普通话为基本用语：", .duty, ["国家机关、人民团体、事业单位的公务活动用语", "幼儿园、学校及其他教育机构的教育教学和校园用语", "广播电视和网络等媒体的播音、主持、采访用语，电影、电视剧及话剧用语，汉语文音像制品用语", "公共服务行业直接面向公众的服务用语"]⟩
theorem rule_539e7d7ce588_9 (i : Nat) (e : Evidence) :
    review check_539e7d7ce588_9 i e = positive check_539e7d7ce588_9.mode ↔
    e.scope check_539e7d7ce588_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_539e7d7ce588_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_539e7d7ce588_9 i e
example : tests check_539e7d7ce588_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第十一条（节选）　下列情形应当以规范汉字为基本用字：（一）国家机关、人民团体、事业单位的名称、公文、公务印章的用字；（二）幼儿园、学校及其他教育机构的教育教学和校园用字;（三）各类名称牌、标志牌、指示牌、标语、会标、广告、告示、招牌的用字；（四）汉语文出版物的用字；（五）影视、舞台字幕和网络用字；（六）地名、公共设施的名称用字；（七）商品包装和说明用字；（八）公共服务行业的服务用字。
按项核对办理要求
-/
def check_539e7d7ce588_11 : Rule :=
  ⟨"下列情形应当以规范汉字为基本用字：", .duty, ["国家机关、人民团体、事业单位的名称、公文、公务印章的用字", "幼儿园、学校及其他教育机构的教育教学和校园用字", "各类名称牌、标志牌、指示牌、标语、会标、广告、告示、招牌的用字", "汉语文出版物的用字", "影视、舞台字幕和网络用字", "地名、公共设施的名称用字", "商品包装和说明用字", "公共服务行业的服务用字"]⟩
theorem rule_539e7d7ce588_11 (i : Nat) (e : Evidence) :
    review check_539e7d7ce588_11 i e = positive check_539e7d7ce588_11.mode ↔
    e.scope check_539e7d7ce588_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_539e7d7ce588_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_539e7d7ce588_11 i e
example : tests check_539e7d7ce588_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第五条（节选）　省人民代表大会及其常务委员会可以就下列事项制定地方性法规：（一）为执行法律、行政法规的规定，需要根据本行政区域的实际情况作出具体规定的事项；（二）属于地方性事务需要作出规定的事项；（三）除立法法规定只能制定法律的事项外，国家尚未制定法律、行政法规的事项；（四）全国人民代表大会及其常务委员会授权地方作出规定的事项。
按项核对地方立法事项
-/
def check_32091514bb1a_5 : Rule :=
  ⟨"省人民代表大会及其常务委员会可以就下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规的规定，需要根据本行政区域的实际情况作出具体规定的事项", "属于地方性事务需要作出规定的事项", "除立法法规定只能制定法律的事项外，国家尚未制定法律、行政法规的事项", "全国人民代表大会及其常务委员会授权地方作出规定的事项"]⟩
theorem rule_32091514bb1a_5 (i : Nat) (e : Evidence) :
    review check_32091514bb1a_5 i e = positive check_32091514bb1a_5.mode ↔
    e.scope check_32091514bb1a_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32091514bb1a_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_32091514bb1a_5 i e
example : tests check_32091514bb1a_5 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第六条（节选）　下列事项，由省人民代表大会制定地方性法规：（一）本行政区域特别重大的事项；（二）涉及人民代表大会法定职权、议事程序作出具体规定的事项；（三）法律规定应当由人民代表大会制定法规的事项；（四）人民代表大会认为应当由自己制定法规的事项；（五）常务委员会认为应当提请人民代表大会制定法规的事项。
按项核对地方立法事项
-/
def check_32091514bb1a_6 : Rule :=
  ⟨"下列事项，由省人民代表大会制定地方性法规：", .legislation, ["本行政区域特别重大的事项", "涉及人民代表大会法定职权、议事程序作出具体规定的事项", "法律规定应当由人民代表大会制定法规的事项", "人民代表大会认为应当由自己制定法规的事项", "常务委员会认为应当提请人民代表大会制定法规的事项"]⟩
theorem rule_32091514bb1a_6 (i : Nat) (e : Evidence) :
    review check_32091514bb1a_6 i e = positive check_32091514bb1a_6.mode ↔
    e.scope check_32091514bb1a_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32091514bb1a_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_32091514bb1a_6 i e
example : tests check_32091514bb1a_6 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第十七条（节选）　常务委员会对专项工作报告，重点审议下列内容：（一）报告机关是否依法开展有关专项工作；（二）报告的情况是否客观真实；（三）工作的成效、存在的问题和原因；（四）改进工作的措施；（五）其他需要重点审议的内容。
按项核对审议与决定事项
-/
def check_e774851a4655_17 : Rule :=
  ⟨"常务委员会对专项工作报告，重点审议下列内容：", .agenda, ["报告机关是否依法开展有关专项工作", "报告的情况是否客观真实", "工作的成效、存在的问题和原因", "改进工作的措施", "其他需要重点审议的内容"]⟩
theorem rule_e774851a4655_17 (i : Nat) (e : Evidence) :
    review check_e774851a4655_17 i e = positive check_e774851a4655_17.mode ↔
    e.scope check_e774851a4655_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e774851a4655_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e774851a4655_17 i e
example : tests check_e774851a4655_17 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第二十七条（节选）　常务委员会对国民经济和社会发展计划的执行情况报告，重点审查下列内容：（一）贯彻国家决策部署，落实本级人民代表大会的决议要求情况；（二）本级人民政府工作报告确定的目标任务，特别是约束性指标的完成情况；（三）重点任务和重大工程项目的进展情况；（四）计划执行过程中存在的主要困难和问题及其原因；（五）未达到预期进度指标和任务的说明和解释；（六）推动计划完成的对策举措；（七）其他需要重点审查的内容。
按项核对审议与决定事项
-/
def check_e774851a4655_27 : Rule :=
  ⟨"常务委员会对国民经济和社会发展计划的执行情况报告，重点审查下列内容：", .agenda, ["贯彻国家决策部署，落实本级人民代表大会的决议要求情况", "本级人民政府工作报告确定的目标任务，特别是约束性指标的完成情况", "重点任务和重大工程项目的进展情况", "计划执行过程中存在的主要困难和问题及其原因", "未达到预期进度指标和任务的说明和解释", "推动计划完成的对策举措", "其他需要重点审查的内容"]⟩
theorem rule_e774851a4655_27 (i : Nat) (e : Evidence) :
    review check_e774851a4655_27 i e = positive check_e774851a4655_27.mode ↔
    e.scope check_e774851a4655_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e774851a4655_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e774851a4655_27 i e
example : tests check_e774851a4655_27 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第六十六条（节选）　常务委员会组成人员可以就下列事项提出质询案：（一）有关执行法律、行政法规、地方性法规方面的问题；（二）有关执行上级和本级人民代表大会及其常务委员会的决议、决定方面的问题；（三）有关经济建设、社会发展方面的重大问题；（四）人民群众反映强烈的问题；（五）其他需要质询的事项。
按项核对可选方式
-/
def check_e774851a4655_66 : Rule :=
  ⟨"常务委员会组成人员可以就下列事项提出质询案：", .option, ["有关执行法律、行政法规、地方性法规方面的问题", "有关执行上级和本级人民代表大会及其常务委员会的决议、决定方面的问题", "有关经济建设、社会发展方面的重大问题", "人民群众反映强烈的问题", "其他需要质询的事项"]⟩
theorem rule_e774851a4655_66 (i : Nat) (e : Evidence) :
    review check_e774851a4655_66 i e = positive check_e774851a4655_66.mode ↔
    e.scope check_e774851a4655_66.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e774851a4655_66 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e774851a4655_66 i e
example : tests check_e774851a4655_66 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第二十六条（节选）　征收下列土地，应当报国务院批准：（一）永久基本农田；（二）永久基本农田以外的耕地超过三十五公顷的；（三）其他土地超过七十公顷的。
按项核对办理要求
-/
def check_b31370d62281_26 : Rule :=
  ⟨"征收下列土地，应当报国务院批准：", .duty, ["永久基本农田", "永久基本农田以外的耕地超过三十五公顷的", "其他土地超过七十公顷的"]⟩
theorem rule_b31370d62281_26 (i : Nat) (e : Evidence) :
    review check_b31370d62281_26 i e = positive check_b31370d62281_26.mode ↔
    e.scope check_b31370d62281_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b31370d62281_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b31370d62281_26 i e
example : tests check_b31370d62281_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门应当按照有关规定对就业困难人员实施以下就业扶持：（一）提供免费公共就业服务；（二）对职业培训、创业培训和职业技能鉴定给予补贴；（三）对在公益性岗位工作的，给予岗位补贴和社会保险补贴；（四）对自主创业的，给予免费创业服务、创业担保贷款和贷款贴息，以及有关税收优惠和行政事业性收费减免；（五）对实现灵活就业并办理就业登记手续、参加社会保险的，给予灵活就业人员社会保险补贴。
按项核对办理要求
-/
def check_dfe0c77d9a1e_47 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当按照有关规定对就业困难人员实施以下就业扶持：", .duty, ["提供免费公共就业服务", "对职业培训、创业培训和职业技能鉴定给予补贴", "对在公益性岗位工作的，给予岗位补贴和社会保险补贴", "对自主创业的，给予免费创业服务、创业担保贷款和贷款贴息，以及有关税收优惠和行政事业性收费减免", "对实现灵活就业并办理就业登记手续、参加社会保险的，给予灵活就业人员社会保险补贴"]⟩
theorem rule_dfe0c77d9a1e_47 (i : Nat) (e : Evidence) :
    review check_dfe0c77d9a1e_47 i e = positive check_dfe0c77d9a1e_47.mode ↔
    e.scope check_dfe0c77d9a1e_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dfe0c77d9a1e_47 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dfe0c77d9a1e_47 i e
example : tests check_dfe0c77d9a1e_47 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第三十一条（节选）　公益广告应当保证质量，内容符合下列规定:(一)价值导向正确，符合国家法律法规和社会主义核心价值观；(二)体现国家和社会公共利益;(三)艺术表现形式得当，文化品位良好；(四)语言文字使用规范。
按项核对办理要求
-/
def check_78669e779933_31 : Rule :=
  ⟨"公益广告应当保证质量，内容符合下列规定:", .duty, ["价值导向正确，符合国家法律法规和社会主义核心价值观", "体现国家和社会公共利益", "艺术表现形式得当，文化品位良好", "语言文字使用规范"]⟩
theorem rule_78669e779933_31 (i : Nat) (e : Evidence) :
    review check_78669e779933_31 i e = positive check_78669e779933_31.mode ↔
    e.scope check_78669e779933_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_78669e779933_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_78669e779933_31 i e
example : tests check_78669e779933_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第二十八条（节选）　下列建筑工程必须实行监理：（一）重点建设工程；（二）大中型公用事业工程；（三）各类校舍工程；（四）住宅小区工程；（五）利用外国政府或者国际组织贷款、资助资金的工程；（六）国家规定必须实行监理的其他工程。
按项核对办理要求
-/
def check_29f5b95a65f5_28 : Rule :=
  ⟨"下列建筑工程必须实行监理：", .duty, ["重点建设工程", "大中型公用事业工程", "各类校舍工程", "住宅小区工程", "利用外国政府或者国际组织贷款、资助资金的工程", "国家规定必须实行监理的其他工程"]⟩
theorem rule_29f5b95a65f5_28 (i : Nat) (e : Evidence) :
    review check_29f5b95a65f5_28 i e = positive check_29f5b95a65f5_28.mode ↔
    e.scope check_29f5b95a65f5_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_29f5b95a65f5_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_29f5b95a65f5_28 i e
example : tests check_29f5b95a65f5_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第十条（节选）　执法人员应当具备以下条件：(一)遵纪守法、忠于职守、客观公正、清正廉洁；(二)经过法律基础知识和建设执法业务知识培训；(三)取得国家或者省人民政府颁发的行政执法证；(四)法律、法规规定的其他条件。
按项核对办理要求
-/
def check_92de523f6f46_10 : Rule :=
  ⟨"执法人员应当具备以下条件：", .duty, ["遵纪守法、忠于职守、客观公正、清正廉洁", "经过法律基础知识和建设执法业务知识培训", "取得国家或者省人民政府颁发的行政执法证", "法律、法规规定的其他条件"]⟩
theorem rule_92de523f6f46_10 (i : Nat) (e : Evidence) :
    review check_92de523f6f46_10 i e = positive check_92de523f6f46_10.mode ↔
    e.scope check_92de523f6f46_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_92de523f6f46_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_92de523f6f46_10 i e
example : tests check_92de523f6f46_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省建设行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345b5109046a3
原文节选
第十三条（节选）　执法人员进行执法活动时，可以采取下列方式：(一)依法责令停止违法行为；(二)查阅、复制和摄录与案件有关的台账、日志、凭证、合同等有关资料；(三)进入与建设活动有关的生产经营场所、施工现场、货物存放等场所进行检查；(四)询问当事人和其他有关人员与建设活动有关的情况并调查取证；(五)法律、法规规定的其他方式。
按项核对可选方式
-/
def check_92de523f6f46_13 : Rule :=
  ⟨"执法人员进行执法活动时，可以采取下列方式：", .option, ["依法责令停止违法行为", "查阅、复制和摄录与案件有关的台账、日志、凭证、合同等有关资料", "进入与建设活动有关的生产经营场所、施工现场、货物存放等场所进行检查", "询问当事人和其他有关人员与建设活动有关的情况并调查取证", "法律、法规规定的其他方式"]⟩
theorem rule_92de523f6f46_13 (i : Nat) (e : Evidence) :
    review check_92de523f6f46_13 i e = positive check_92de523f6f46_13.mode ↔
    e.scope check_92de523f6f46_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_92de523f6f46_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_92de523f6f46_13 i e
example : tests check_92de523f6f46_13 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第四条（节选）　在本省行政区域内进行下列工程建设的项目，包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，必须进行招标：（一）大型基础设施、公用事业等关系社会公共利益、公众安全的项目；（二）全部或者部分使用国有资金投资或者国家融资的项目；（三）使用国际组织或者外国政府贷款、援助资金的项目。
按项核对办理要求
-/
def check_bbe0c75b8c95_4 : Rule :=
  ⟨"在本省行政区域内进行下列工程建设的项目，包括项目的勘察、设计、施工、监理以及与工程建设有关的重要设备、材料等的采购，必须进行招标：", .duty, ["大型基础设施、公用事业等关系社会公共利益、公众安全的项目", "全部或者部分使用国有资金投资或者国家融资的项目", "使用国际组织或者外国政府贷款、援助资金的项目"]⟩
theorem rule_bbe0c75b8c95_4 (i : Nat) (e : Evidence) :
    review check_bbe0c75b8c95_4 i e = positive check_bbe0c75b8c95_4.mode ↔
    e.scope check_bbe0c75b8c95_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bbe0c75b8c95_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bbe0c75b8c95_4 i e
example : tests check_bbe0c75b8c95_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第三十条（节选）　倡导下列文明健康生活方式：（一）文明就餐，不铺张浪费，使用公筷公勺取餐，推行分餐制；（二）低碳生活，节约水、电、气等资源；（三）绿色出行，优先选择乘坐、使用公共交通工具；（四）热爱学习，崇尚科学，情趣健康，抵制愚昧迷信及其他低俗活动；（五）法律、法规的其他规定。
按项核对政策支持
-/
def check_7b990d1ddba2_30 : Rule :=
  ⟨"倡导下列文明健康生活方式：", .support, ["文明就餐，不铺张浪费，使用公筷公勺取餐，推行分餐制", "低碳生活，节约水、电、气等资源", "绿色出行，优先选择乘坐、使用公共交通工具", "热爱学习，崇尚科学，情趣健康，抵制愚昧迷信及其他低俗活动", "法律、法规的其他规定"]⟩
theorem rule_7b990d1ddba2_30 (i : Nat) (e : Evidence) :
    review check_7b990d1ddba2_30 i e = positive check_7b990d1ddba2_30.mode ↔
    e.scope check_7b990d1ddba2_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7b990d1ddba2_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7b990d1ddba2_30 i e
example : tests check_7b990d1ddba2_30 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第十条（节选）　涉案财物价格认定应当按照下列程序进行：（一）提出机关提出协助书；（二）价格认定机构受理；（三）价格认定机构对涉案财物查验、调查、测算、论证；（四）价格认定机构出具价格认定结论书；（五）价格认定机构向提出机关送达价格认定结论书。
按项核对办理要求
-/
def check_1aced5cf45ae_10 : Rule :=
  ⟨"涉案财物价格认定应当按照下列程序进行：", .duty, ["提出机关提出协助书", "价格认定机构受理", "价格认定机构对涉案财物查验、调查、测算、论证", "价格认定机构出具价格认定结论书", "价格认定机构向提出机关送达价格认定结论书"]⟩
theorem rule_1aced5cf45ae_10 (i : Nat) (e : Evidence) :
    review check_1aced5cf45ae_10 i e = positive check_1aced5cf45ae_10.mode ↔
    e.scope check_1aced5cf45ae_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1aced5cf45ae_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1aced5cf45ae_10 i e
example : tests check_1aced5cf45ae_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第十九条（节选）　架空输配电线路的杆塔基础使用的土地，按照以下规定计算基础面积：（一）铁塔按照其基础外露部分外侧向外延伸一米所形成的四边形计算；（二）杆坑和拉线坑面积按照每坑二平方米计算；（三）用以保护杆塔基础的围堰或者挡土墙，以该杆塔基础的围堰或者挡土墙的水平投影面积计算。
按项核对办理规定
-/
def check_24a561237054_19 : Rule :=
  ⟨"架空输配电线路的杆塔基础使用的土地，按照以下规定计算基础面积：", .standard, ["铁塔按照其基础外露部分外侧向外延伸一米所形成的四边形计算", "杆坑和拉线坑面积按照每坑二平方米计算", "用以保护杆塔基础的围堰或者挡土墙，以该杆塔基础的围堰或者挡土墙的水平投影面积计算"]⟩
theorem rule_24a561237054_19 (i : Nat) (e : Evidence) :
    review check_24a561237054_19 i e = positive check_24a561237054_19.mode ↔
    e.scope check_24a561237054_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_24a561237054_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_24a561237054_19 i e
example : tests check_24a561237054_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161e0cb840df3
原文节选
第三条（节选）　矛盾纠纷多元预防化解工作应当坚持和发展新时代“枫桥经验”，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，并遵循以下原则：（一）预防为主，和解调解优先；（二）合法自愿，公平公正；（三）便民高效，注重就地解决、实质化解；（四）属地管理，谁主管谁负责。
按项核对办理要求
-/
def check_0a64da2d4846_3 : Rule :=
  ⟨"矛盾纠纷多元预防化解工作应当坚持和发展新时代“枫桥经验”，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，并遵循以下原则：", .duty, ["预防为主，和解调解优先", "合法自愿，公平公正", "便民高效，注重就地解决、实质化解", "属地管理，谁主管谁负责"]⟩
theorem rule_0a64da2d4846_3 (i : Nat) (e : Evidence) :
    review check_0a64da2d4846_3 i e = positive check_0a64da2d4846_3.mode ↔
    e.scope check_0a64da2d4846_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0a64da2d4846_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0a64da2d4846_3 i e
example : tests check_0a64da2d4846_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第十三条（节选）　信用主体的下列信息应当作为基础信息，纳入信用主体的信用记录：（一）自然人的身份识别信息；（二）法人和非法人组织名称、统一社会信用代码等注册登记信息；（三）行政许可等信息；（四）法律、法规规定应当作为基础信息予以归集的其他信息。
按项核对办理要求
-/
def check_8569de9331d4_13 : Rule :=
  ⟨"信用主体的下列信息应当作为基础信息，纳入信用主体的信用记录：", .duty, ["自然人的身份识别信息", "法人和非法人组织名称、统一社会信用代码等注册登记信息", "行政许可等信息", "法律、法规规定应当作为基础信息予以归集的其他信息"]⟩
theorem rule_8569de9331d4_13 (i : Nat) (e : Evidence) :
    review check_8569de9331d4_13 i e = positive check_8569de9331d4_13.mode ↔
    e.scope check_8569de9331d4_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8569de9331d4_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8569de9331d4_13 i e
example : tests check_8569de9331d4_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第十五条（节选）　信用主体的下列信息应当作为其他信息，纳入信用主体信用记录：（一）表彰、奖励等信息；（二）参加社会公益、志愿服务等信息；（三）信用评价信息；（四）信用承诺及履约信息；（五）国家和本省规定的其他与信用状况有关的公共信用信息。
按项核对办理要求
-/
def check_8569de9331d4_15 : Rule :=
  ⟨"信用主体的下列信息应当作为其他信息，纳入信用主体信用记录：", .duty, ["表彰、奖励等信息", "参加社会公益、志愿服务等信息", "信用评价信息", "信用承诺及履约信息", "国家和本省规定的其他与信用状况有关的公共信用信息"]⟩
theorem rule_8569de9331d4_15 (i : Nat) (e : Evidence) :
    review check_8569de9331d4_15 i e = positive check_8569de9331d4_15.mode ↔
    e.scope check_8569de9331d4_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8569de9331d4_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8569de9331d4_15 i e
example : tests check_8569de9331d4_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第三十二条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织在法定权限范围内，可以对没有失信信息记录的守信主体采取以下激励措施：（一）在实施行政许可中，根据实际情况给予优先办理、容缺受理、简化程序等便利服务措施；（二）在财政性资金和项目支持中，列为同等条件下的优先选择对象；（三）在公共资源交易中，给予信用加分、提升信用等次等便利；（四）在日常监管中，对于符合条件的，优化检查频次；（五）国家和本省规定的其他激励措施。
按项核对可选方式
-/
def check_8569de9331d4_32 : Rule :=
  ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织在法定权限范围内，可以对没有失信信息记录的守信主体采取以下激励措施：", .option, ["在实施行政许可中，根据实际情况给予优先办理、容缺受理、简化程序等便利服务措施", "在财政性资金和项目支持中，列为同等条件下的优先选择对象", "在公共资源交易中，给予信用加分、提升信用等次等便利", "在日常监管中，对于符合条件的，优化检查频次", "国家和本省规定的其他激励措施"]⟩
theorem rule_8569de9331d4_32 (i : Nat) (e : Evidence) :
    review check_8569de9331d4_32 i e = positive check_8569de9331d4_32.mode ↔
    e.scope check_8569de9331d4_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8569de9331d4_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8569de9331d4_32 i e
example : tests check_8569de9331d4_32 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第二十二条（节选）　保护责任人按照下列规定确定：（一）国家所有的，其使用人或者管理人为保护责任人；（二）集体所有的，该集体组织为保护责任人；（三）个人所有的，其所有人或者使用人为保护责任人；（四）权属不明确的，所在地乡镇人民政府、街道办事处为保护责任人，或者由县级人民政府指定专门机构或者专人负责保护管理。
按项核对办理规定
-/
def check_746700117999_22 : Rule :=
  ⟨"保护责任人按照下列规定确定：", .standard, ["国家所有的，其使用人或者管理人为保护责任人", "集体所有的，该集体组织为保护责任人", "个人所有的，其所有人或者使用人为保护责任人", "权属不明确的，所在地乡镇人民政府、街道办事处为保护责任人，或者由县级人民政府指定专门机构或者专人负责保护管理"]⟩
theorem rule_746700117999_22 (i : Nat) (e : Evidence) :
    review check_746700117999_22 i e = positive check_746700117999_22.mode ↔
    e.scope check_746700117999_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_746700117999_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_746700117999_22 i e
example : tests check_746700117999_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第九条（节选）　下列事项应当向职工代表大会报告，由职工代表大会审议通过：（一）集体合同草案以及劳动工资分配、劳动安全卫生、女职工权益保护和保险福利等专项集体合同草案；（二）职工福利基金使用、企业公益金使用、住房公积金和社会保险费缴纳等方案；（三）劳动模范推荐人选；（四）国有、集体及其控股企业的劳动用工管理制度、职工教育培训制度、企业年金制度、考核奖惩办法、工资调整方案、奖金分配方案、改革改制中的职工安置方案和涉及职工切身利益的其他重要事项；（五）事业单位的岗位设置及聘用方案、工资奖金分配方案、考核奖惩办法、改革中的职工安置方案和涉及职工切身利益的其他重要事项；（六）法律法规规定或者企业、事业单位、社会组织与工会协商确定应当提交职工代表大会审议通过的其他事项。
按项核对办理要求
-/
def check_90463e8bf2b2_9 : Rule :=
  ⟨"下列事项应当向职工代表大会报告，由职工代表大会审议通过：", .duty, ["集体合同草案以及劳动工资分配、劳动安全卫生、女职工权益保护和保险福利等专项集体合同草案", "职工福利基金使用、企业公益金使用、住房公积金和社会保险费缴纳等方案", "劳动模范推荐人选", "国有、集体及其控股企业的劳动用工管理制度、职工教育培训制度、企业年金制度、考核奖惩办法、工资调整方案、奖金分配方案、改革改制中的职工安置方案和涉及职工切身利益的其他重要事项", "事业单位的岗位设置及聘用方案、工资奖金分配方案、考核奖惩办法、改革中的职工安置方案和涉及职工切身利益的其他重要事项", "法律法规规定或者企业、事业单位、社会组织与工会协商确定应当提交职工代表大会审议通过的其他事项"]⟩
theorem rule_90463e8bf2b2_9 (i : Nat) (e : Evidence) :
    review check_90463e8bf2b2_9 i e = positive check_90463e8bf2b2_9.mode ↔
    e.scope check_90463e8bf2b2_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_90463e8bf2b2_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_90463e8bf2b2_9 i e
example : tests check_90463e8bf2b2_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第十条（节选）　下列事项应当向职工代表大会报告，接受审查监督：（一）职工代表大会提案和意见建议办理情况；（二）职工代表大会决议和决定落实情况；（三）集体合同和专项集体合同履行情况；（四）劳动安全卫生标准执行、住房公积金缴纳、社会保险费缴纳和职工教育培训经费提取使用等情况；（五）法律法规规定或者企业、事业单位、社会组织与工会协商确定应当向职工代表大会报告并接受审查监督的其他事项。
按项核对办理要求
-/
def check_90463e8bf2b2_10 : Rule :=
  ⟨"下列事项应当向职工代表大会报告，接受审查监督：", .duty, ["职工代表大会提案和意见建议办理情况", "职工代表大会决议和决定落实情况", "集体合同和专项集体合同履行情况", "劳动安全卫生标准执行、住房公积金缴纳、社会保险费缴纳和职工教育培训经费提取使用等情况", "法律法规规定或者企业、事业单位、社会组织与工会协商确定应当向职工代表大会报告并接受审查监督的其他事项"]⟩
theorem rule_90463e8bf2b2_10 (i : Nat) (e : Evidence) :
    review check_90463e8bf2b2_10 i e = positive check_90463e8bf2b2_10.mode ↔
    e.scope check_90463e8bf2b2_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_90463e8bf2b2_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_90463e8bf2b2_10 i e
example : tests check_90463e8bf2b2_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第十七条（节选）　省人民政府可以按照自然保护区管理的有关规定在下列地区建立草原自然保护区：（一）具有代表性的草原类型；（二）珍稀濒危野生动植物分布区；（三）具有重要生态功能和经济科研价值的草原。
按项核对可选方式
-/
def check_5b8b8f54d7cc_17 : Rule :=
  ⟨"省人民政府可以按照自然保护区管理的有关规定在下列地区建立草原自然保护区：", .option, ["具有代表性的草原类型", "珍稀濒危野生动植物分布区", "具有重要生态功能和经济科研价值的草原"]⟩
theorem rule_5b8b8f54d7cc_17 (i : Nat) (e : Evidence) :
    review check_5b8b8f54d7cc_17 i e = positive check_5b8b8f54d7cc_17.mode ↔
    e.scope check_5b8b8f54d7cc_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5b8b8f54d7cc_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5b8b8f54d7cc_17 i e
example : tests check_5b8b8f54d7cc_17 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第二十条（节选）　专项行政执法监督检查按照以下规定进行：（一）政府法制工作机构应当对人民代表大会及其常务委员会提出的监督事项、人民政府交办的监督事项，组织专项行政执法监督检查并报告结果；（二）政府法制工作机构应当根据司法机关提出的司法建议开展专项行政执法监督检查并回复结果；（三）政府法制工作机构可以根据公民、法人和其他组织的申诉、控告、检举，适时组织专项行政执法监督检查；（四）政府法制工作机构可以根据新闻媒体反映的社会影响较大的事件，及时组织专项行政执法监督检查，监督检查结果应当向社会公布。
按项核对办理规定
-/
def check_36cd3de60d74_20 : Rule :=
  ⟨"专项行政执法监督检查按照以下规定进行：", .standard, ["政府法制工作机构应当对人民代表大会及其常务委员会提出的监督事项、人民政府交办的监督事项，组织专项行政执法监督检查并报告结果", "政府法制工作机构应当根据司法机关提出的司法建议开展专项行政执法监督检查并回复结果", "政府法制工作机构可以根据公民、法人和其他组织的申诉、控告、检举，适时组织专项行政执法监督检查", "政府法制工作机构可以根据新闻媒体反映的社会影响较大的事件，及时组织专项行政执法监督检查，监督检查结果应当向社会公布"]⟩
theorem rule_36cd3de60d74_20 (i : Nat) (e : Evidence) :
    review check_36cd3de60d74_20 i e = positive check_36cd3de60d74_20.mode ↔
    e.scope check_36cd3de60d74_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_36cd3de60d74_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_36cd3de60d74_20 i e
example : tests check_36cd3de60d74_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第六条（节选）　禁止制造、销售下列计量器具：（一）国家明令禁止或者淘汰的；（二）用不合格零配件组装、改装的；（三）以旧充新、以不合格冒充合格的；（四）法律、行政法规和国家禁止制造、销售的其他计量器具。
按项核对明列禁止
-/
def check_93924bd2c634_6 : Rule :=
  ⟨"禁止制造、销售下列计量器具：", .ban, ["国家明令禁止或者淘汰的", "用不合格零配件组装、改装的", "以旧充新、以不合格冒充合格的", "法律、行政法规和国家禁止制造、销售的其他计量器具"]⟩
theorem rule_93924bd2c634_6 (i : Nat) (e : Evidence) :
    review check_93924bd2c634_6 i e = positive check_93924bd2c634_6.mode ↔
    e.scope check_93924bd2c634_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_93924bd2c634_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_93924bd2c634_6 i e
example : tests check_93924bd2c634_6 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第三条（节选）　陇剧保护传承的对象，包括下列具有历史、艺术价值的陇剧表现形式以及相关的实物和场所：（一）陇剧的剧目、剧本、曲谱、声腔、语言、音乐、传统表演程式和技艺；（二）陇剧特有的乐器、服饰、道具、布景等实物以及其制作技艺；（三）与陇剧相关的历史档案、文献资料、影音资料、场所设施；（四）与陇剧相关的其他需要保护传承的对象。
按项核对列明范围
-/
def check_41afca0ff24d_3 : Rule :=
  ⟨"陇剧保护传承的对象，包括下列具有历史、艺术价值的陇剧表现形式以及相关的实物和场所：", .includeItem, ["陇剧的剧目、剧本、曲谱、声腔、语言、音乐、传统表演程式和技艺", "陇剧特有的乐器、服饰、道具、布景等实物以及其制作技艺", "与陇剧相关的历史档案、文献资料、影音资料、场所设施", "与陇剧相关的其他需要保护传承的对象"]⟩
theorem rule_41afca0ff24d_3 (i : Nat) (e : Evidence) :
    review check_41afca0ff24d_3 i e = positive check_41afca0ff24d_3.mode ↔
    e.scope check_41afca0ff24d_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_41afca0ff24d_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_41afca0ff24d_3 i e
example : tests check_41afca0ff24d_3 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第十七条（节选）　职工一方和用人单位应当就下列全部或者部分内容进行平等协商：(一)劳动报酬;(二)工作时间;(三)休息休假;(四)劳动安全卫生;(五)保险福利;(六)女职工特殊保护;(七)职工培训;(八)劳动管理制度;(九)劳动定额;(十)经济性裁员;(十一)用人单位生产经营发生重大变化时，职工工资性收入、保险福利等权益的保障办法;(十二)集体合同的协商程序、协商资料的提供、集体合同的适用范围及有效期限;(十三)集体合同变更、解除、终止的条件和违约责任；(十四)双方认为需要协商的与劳动关系有关的其他事项。
按项核对办理要求
-/
def check_b260650b176f_17 : Rule :=
  ⟨"职工一方和用人单位应当就下列全部或者部分内容进行平等协商：", .duty, ["劳动报酬", "工作时间", "休息休假", "劳动安全卫生", "保险福利", "女职工特殊保护", "职工培训", "劳动管理制度", "劳动定额", "经济性裁员", "用人单位生产经营发生重大变化时，职工工资性收入、保险福利等权益的保障办法", "集体合同的协商程序、协商资料的提供、集体合同的适用范围及有效期限", "集体合同变更、解除、终止的条件和违约责任", "双方认为需要协商的与劳动关系有关的其他事项"]⟩
theorem rule_b260650b176f_17 (i : Nat) (e : Evidence) :
    review check_b260650b176f_17 i e = positive check_b260650b176f_17.mode ↔
    e.scope check_b260650b176f_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b260650b176f_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b260650b176f_17 i e
example : tests check_b260650b176f_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第二十二条（节选）　协商会议前双方应当进行下列准备工作：(一)商定协商的议题、时间、地点等;（二）收集与协商议题有关的情况和资料;（三）了解与协商议题有关的法律、法规和其他有关规定;（四）共同确定一名非协商代表担任记录员；（五）其他需要准备的工作。
按项核对列明工作
-/
def check_b260650b176f_22 : Rule :=
  ⟨"协商会议前双方应当进行下列准备工作：", .task, ["商定协商的议题、时间、地点等", "收集与协商议题有关的情况和资料", "了解与协商议题有关的法律、法规和其他有关规定", "共同确定一名非协商代表担任记录员", "其他需要准备的工作"]⟩
theorem rule_b260650b176f_22 (i : Nat) (e : Evidence) :
    review check_b260650b176f_22 i e = positive check_b260650b176f_22.mode ↔
    e.scope check_b260650b176f_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b260650b176f_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b260650b176f_22 i e
example : tests check_b260650b176f_22 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第三十六条（节选）　区域性、行业性集体合同包括以下全部或者部分内容：(一)区域、行业范围内的基本工资标准及工资调整；(二)同类工种的劳动定额标准;(三)各工种、岗位的劳动安全和卫生标准;(四)女职工特殊劳动保护待遇；(五)各工种、岗位的职工培训；(六)需要进行平等协商的其他事项。
按项核对列明范围
-/
def check_b260650b176f_36 : Rule :=
  ⟨"区域性、行业性集体合同包括以下全部或者部分内容：", .includeItem, ["区域、行业范围内的基本工资标准及工资调整", "同类工种的劳动定额标准", "各工种、岗位的劳动安全和卫生标准", "女职工特殊劳动保护待遇", "各工种、岗位的职工培训", "需要进行平等协商的其他事项"]⟩
theorem rule_b260650b176f_36 (i : Nat) (e : Evidence) :
    review check_b260650b176f_36 i e = positive check_b260650b176f_36.mode ↔
    e.scope check_b260650b176f_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b260650b176f_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b260650b176f_36 i e
example : tests check_b260650b176f_36 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第二十九条（节选）　县级以上人民政府文化和旅游主管部门根据需要，采取下列措施，支持代表性传承人开展传承、传播活动：（一）提供必要的传承场所；（二）提供必要的经费资助其开展授徒、传艺、交流等活动；（三）支持其参与社会公益性活动；（四）资助有关技艺资料的整理、出版；（五）支持其开展传承、传播活动的其他措施。
按项核对政策支持
-/
def check_3ff8b573fae6_29 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门根据需要，采取下列措施，支持代表性传承人开展传承、传播活动：", .support, ["提供必要的传承场所", "提供必要的经费资助其开展授徒、传艺、交流等活动", "支持其参与社会公益性活动", "资助有关技艺资料的整理、出版", "支持其开展传承、传播活动的其他措施"]⟩
theorem rule_3ff8b573fae6_29 (i : Nat) (e : Evidence) :
    review check_3ff8b573fae6_29 i e = positive check_3ff8b573fae6_29.mode ↔
    e.scope check_3ff8b573fae6_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ff8b573fae6_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3ff8b573fae6_29 i e
example : tests check_3ff8b573fae6_29 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第三十五条（节选）　县级以上人大常委会对本级决算草案，重点审查下列内容：（一）预算收入情况；（二）支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况；（三）上年度结转资金使用情况和本年度资金结转情况；（四）资金结余情况；（五）本级预算调整及执行情况；（六）上级财政转移支付的安排使用情况以及向下级财政转移支付情况；（七）经批准举借债务的规模、结构、使用、偿还、项目实施等情况；（八）专项债务资金项目的收入、支出、还本付息、资产、绩效等情况，重大建设项目实施情况；（九）本级预算周转金规模和使用情况；（十）本级预备费使用情况；（十一）超收收入安排情况，预算稳定调节基金的规模和使用情况；（十二）预算绩效目标完成和财政政策实施效果情况；（十三）本级人民代表大会批准的预算决议落实情况；（十四）其他与决算有关的重要情况。
按项核对审议与决定事项
-/
def check_82d8b8c1f167_35 : Rule :=
  ⟨"县级以上人大常委会对本级决算草案，重点审查下列内容：", .agenda, ["预算收入情况", "支出政策实施情况和重点支出、重大投资项目资金的使用及绩效情况", "上年度结转资金使用情况和本年度资金结转情况", "资金结余情况", "本级预算调整及执行情况", "上级财政转移支付的安排使用情况以及向下级财政转移支付情况", "经批准举借债务的规模、结构、使用、偿还、项目实施等情况", "专项债务资金项目的收入、支出、还本付息、资产、绩效等情况，重大建设项目实施情况", "本级预算周转金规模和使用情况", "本级预备费使用情况", "超收收入安排情况，预算稳定调节基金的规模和使用情况", "预算绩效目标完成和财政政策实施效果情况", "本级人民代表大会批准的预算决议落实情况", "其他与决算有关的重要情况"]⟩
theorem rule_82d8b8c1f167_35 (i : Nat) (e : Evidence) :
    review check_82d8b8c1f167_35 i e = positive check_82d8b8c1f167_35.mode ↔
    e.scope check_82d8b8c1f167_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_82d8b8c1f167_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_82d8b8c1f167_35 i e
example : tests check_82d8b8c1f167_35 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第十八条（节选）　在风景名胜区内进行下列活动，应当经风景名胜区管理机构审核后，依照有关法律法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐等活动；（三）改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_32153ea0e1b6_18 : Rule :=
  ⟨"在风景名胜区内进行下列活动，应当经风景名胜区管理机构审核后，依照有关法律法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐等活动", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_32153ea0e1b6_18 (i : Nat) (e : Evidence) :
    review check_32153ea0e1b6_18 i e = positive check_32153ea0e1b6_18.mode ↔
    e.scope check_32153ea0e1b6_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_32153ea0e1b6_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_32153ea0e1b6_18 i e
example : tests check_32153ea0e1b6_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第十八条（节选）　食品小作坊禁止生产加工下列食品：（一）专供婴幼儿、孕产妇和其他特定人群的食品；（二）声称具有特定保健功能的食品；（三）乳制品（不含发酵乳）、饮料、冷冻饮品、速冻食品、罐头制品、果冻食品；（四）采用传统酿制工艺以外的其他方法生产酒类、酱油和醋；（五）接受委托生产加工或者分装食品；（六）国家和本省禁止生产加工的其他食品。
按项核对明列禁止
-/
def check_7331dedaea1a_18 : Rule :=
  ⟨"食品小作坊禁止生产加工下列食品：", .ban, ["专供婴幼儿、孕产妇和其他特定人群的食品", "声称具有特定保健功能的食品", "乳制品（不含发酵乳）、饮料、冷冻饮品、速冻食品、罐头制品、果冻食品", "采用传统酿制工艺以外的其他方法生产酒类、酱油和醋", "接受委托生产加工或者分装食品", "国家和本省禁止生产加工的其他食品"]⟩
theorem rule_7331dedaea1a_18 (i : Nat) (e : Evidence) :
    review check_7331dedaea1a_18 i e = positive check_7331dedaea1a_18.mode ↔
    e.scope check_7331dedaea1a_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7331dedaea1a_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7331dedaea1a_18 i e
example : tests check_7331dedaea1a_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第十二条（节选）　风景名胜区内从事下列行为，应当经管委会审核后，依照有关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐、演艺等活动；（三）改变水资源、水环境的自然状态；（四）拍摄电影电视；（五）采集物种标本；（六）其他影响风景名胜区景观、生态的活动。
按项核对办理要求
-/
def check_d24f97614274_12 : Rule :=
  ⟨"风景名胜区内从事下列行为，应当经管委会审核后，依照有关法律、法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐、演艺等活动", "改变水资源、水环境的自然状态", "拍摄电影电视", "采集物种标本", "其他影响风景名胜区景观、生态的活动"]⟩
theorem rule_d24f97614274_12 (i : Nat) (e : Evidence) :
    review check_d24f97614274_12 i e = positive check_d24f97614274_12.mode ↔
    e.scope check_d24f97614274_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d24f97614274_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d24f97614274_12 i e
example : tests check_d24f97614274_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
