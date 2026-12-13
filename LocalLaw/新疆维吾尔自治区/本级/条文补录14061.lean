import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第十二条（节选）　专业技术人员可以通过下列形式接受继续教育：（一）进修班、培训班和研修班；（二）在教学、科研、生产单位进修；（三）参加国内外学术会议和学术讲座；（四）出国（出境）进修、培训；（五）本单位、本系统、本行业组织的培训和有考核的自学；（六）远程教育；（七）参加对口支援省、市有关单位的委培；（八）其他形式的继续教育。
按项核对可选方式
-/
def check_57e0f1838940_12 : Rule :=
  ⟨"专业技术人员可以通过下列形式接受继续教育：", .option, ["进修班、培训班和研修班", "在教学、科研、生产单位进修", "参加国内外学术会议和学术讲座", "出国（出境）进修、培训", "本单位、本系统、本行业组织的培训和有考核的自学", "远程教育", "参加对口支援省、市有关单位的委培", "其他形式的继续教育"]⟩
theorem rule_57e0f1838940_12 (i : Nat) (e : Evidence) :
    review check_57e0f1838940_12 i e = positive check_57e0f1838940_12.mode ↔
    e.scope check_57e0f1838940_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_57e0f1838940_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_57e0f1838940_12 i e
example : tests check_57e0f1838940_12 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第二十九条（节选）　人民调解委员会调解民间纠纷，一般按照下列程序进行：（一）核对当事人、代理人和证人身份，并告知当事人调解规则及各自在调解活动中的权利和义务；（二）由当事人阐明主张，陈述事实和理由，并提供证据；（三）询问当事人和证人，核对有关证据，查明事实，分清责任；（四）向当事人讲解有关法律、法规、规章和政策，对当事人进行耐心疏导教育；（五）在当事人平等协商、互谅互让的基础上，提出纠纷解决方案；（六）帮助当事人自愿达成调解协议；（七）宣布调解结果。
按项核对办理规定
-/
def check_9d83558788e6_29 : Rule :=
  ⟨"人民调解委员会调解民间纠纷，一般按照下列程序进行：", .standard, ["核对当事人、代理人和证人身份，并告知当事人调解规则及各自在调解活动中的权利和义务", "由当事人阐明主张，陈述事实和理由，并提供证据", "询问当事人和证人，核对有关证据，查明事实，分清责任", "向当事人讲解有关法律、法规、规章和政策，对当事人进行耐心疏导教育", "在当事人平等协商、互谅互让的基础上，提出纠纷解决方案", "帮助当事人自愿达成调解协议", "宣布调解结果"]⟩
theorem rule_9d83558788e6_29 (i : Nat) (e : Evidence) :
    review check_9d83558788e6_29 i e = positive check_9d83558788e6_29.mode ↔
    e.scope check_9d83558788e6_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d83558788e6_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9d83558788e6_29 i e
example : tests check_9d83558788e6_29 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第十八条（节选）　行政机关对申请办理的政务服务事项,根据下列情形分别作出处理:（一）属于本机关办理的,申请材料齐全、符合法定形式的,应当即时受理;（二）不属于本机关办理的,应当即时告知申请人,退还申请材料,并告知其办理机关或者咨询途径;（三）申请材料错误可以即时更正的,申请人更正后,应当即时受理;（四）符合容缺受理条件的，应当先予受理，并一次性告知需要补正或者更正的内容和期限，逾期未补正、更正或者补正、更正后仍不符合要求的，行政机关应当撤销受理并说明理由；（五）申请事项不属于政务服务事项清单范围的,应当即时告知申请人不予受理,退还申请材料。
按项核对办理规定
-/
def check_cd4ddf46377b_18 : Rule :=
  ⟨"行政机关对申请办理的政务服务事项,根据下列情形分别作出处理:", .standard, ["属于本机关办理的,申请材料齐全、符合法定形式的,应当即时受理", "不属于本机关办理的,应当即时告知申请人,退还申请材料,并告知其办理机关或者咨询途径", "申请材料错误可以即时更正的,申请人更正后,应当即时受理", "符合容缺受理条件的，应当先予受理，并一次性告知需要补正或者更正的内容和期限，逾期未补正、更正或者补正、更正后仍不符合要求的，行政机关应当撤销受理并说明理由", "申请事项不属于政务服务事项清单范围的,应当即时告知申请人不予受理,退还申请材料"]⟩
theorem rule_cd4ddf46377b_18 (i : Nat) (e : Evidence) :
    review check_cd4ddf46377b_18 i e = positive check_cd4ddf46377b_18.mode ↔
    e.scope check_cd4ddf46377b_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cd4ddf46377b_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cd4ddf46377b_18 i e
example : tests check_cd4ddf46377b_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第二十条（节选）　农村集体经济组织必须严格执行国家财务制度和现金管理制度，并遵守下列规定：（一）现金管理实行钱账分管，非出纳员不准管理现金；（二）会计、出纳要定期核对账目，做到账款相符；（三）集体提留统一由财会人员收取，并出具收据；（四）不准公款私存或个人挪用；（五）出纳员必须遵守库存现金限额，不得坐支，不得以白条顶库；（六）严格开支审批手续，对不符合财务制度的开支，财会人员有权拒付。
按项核对办理要求
-/
def check_381786643e01_20 : Rule :=
  ⟨"农村集体经济组织必须严格执行国家财务制度和现金管理制度，并遵守下列规定：", .duty, ["现金管理实行钱账分管，非出纳员不准管理现金", "会计、出纳要定期核对账目，做到账款相符", "集体提留统一由财会人员收取，并出具收据", "不准公款私存或个人挪用", "出纳员必须遵守库存现金限额，不得坐支，不得以白条顶库", "严格开支审批手续，对不符合财务制度的开支，财会人员有权拒付"]⟩
theorem rule_381786643e01_20 (i : Nat) (e : Evidence) :
    review check_381786643e01_20 i e = positive check_381786643e01_20.mode ↔
    e.scope check_381786643e01_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_381786643e01_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_381786643e01_20 i e
example : tests check_381786643e01_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区农田地膜管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14d546b3036
原文节选
第四条（节选）　农田地膜管理应当坚持以下原则：（一）政府推动、政策引导、公众参与、依法管理；（二）标准化、减量化、资源化、无害化；（三）谁污染谁治理，谁受益谁治理；（四）保护优先，预防为主，综合治理，持续改善。
按项核对办理要求
-/
def check_dc94de050e7d_4 : Rule :=
  ⟨"农田地膜管理应当坚持以下原则：", .duty, ["政府推动、政策引导、公众参与、依法管理", "标准化、减量化、资源化、无害化", "谁污染谁治理，谁受益谁治理", "保护优先，预防为主，综合治理，持续改善"]⟩
theorem rule_dc94de050e7d_4 (i : Nat) (e : Evidence) :
    review check_dc94de050e7d_4 i e = positive check_dc94de050e7d_4.mode ↔
    e.scope check_dc94de050e7d_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dc94de050e7d_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dc94de050e7d_4 i e
example : tests check_dc94de050e7d_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区南疆地区普及高中阶段教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d8045d2ea633d
原文节选
第二十四条（节选）　学校不得实施下列行为：（一）拒绝接受适龄学生入学；（二）违反规定开除学生或者擅自办理退学手续；（三）其他违反法律、法规的行为。
按项核对明列禁止
-/
def check_b0c8c12349de_24 : Rule :=
  ⟨"学校不得实施下列行为：", .ban, ["拒绝接受适龄学生入学", "违反规定开除学生或者擅自办理退学手续", "其他违反法律、法规的行为"]⟩
theorem rule_b0c8c12349de_24 (i : Nat) (e : Evidence) :
    review check_b0c8c12349de_24 i e = positive check_b0c8c12349de_24.mode ↔
    e.scope check_b0c8c12349de_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b0c8c12349de_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b0c8c12349de_24 i e
example : tests check_b0c8c12349de_24 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第十三条（节选）　发展规划的编制遵循以下原则：（一）坚持贯彻落实科学发展观；（二）坚持从实际出发，遵循自然规律、经济规律和社会发展规律；（三）坚持科学化、民主化，广泛听取社会各界的意见；（四）坚持统筹兼顾，加强各级各类规划之间的衔接和协调；（五）坚持社会主义市场经济体制的改革方向，充分发挥市场配置资源的基础性作用。
按项核对办理规定
-/
def check_5d7268523e8a_13 : Rule :=
  ⟨"发展规划的编制遵循以下原则：", .standard, ["坚持贯彻落实科学发展观", "坚持从实际出发，遵循自然规律、经济规律和社会发展规律", "坚持科学化、民主化，广泛听取社会各界的意见", "坚持统筹兼顾，加强各级各类规划之间的衔接和协调", "坚持社会主义市场经济体制的改革方向，充分发挥市场配置资源的基础性作用"]⟩
theorem rule_5d7268523e8a_13 (i : Nat) (e : Evidence) :
    review check_5d7268523e8a_13 i e = positive check_5d7268523e8a_13.mode ↔
    e.scope check_5d7268523e8a_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d7268523e8a_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5d7268523e8a_13 i e
example : tests check_5d7268523e8a_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第二十条（节选）　发展规划的衔接遵循以下原则：（一）下级发展规划符合上级发展规划；（二）专项规划和区域规划符合本级和上级国民经济和社会发展总体规划，与土地利用总体规划和城乡规划相衔接；（三）专项规划之间不得相互矛盾。
按项核对办理规定
-/
def check_5d7268523e8a_20 : Rule :=
  ⟨"发展规划的衔接遵循以下原则：", .standard, ["下级发展规划符合上级发展规划", "专项规划和区域规划符合本级和上级国民经济和社会发展总体规划，与土地利用总体规划和城乡规划相衔接", "专项规划之间不得相互矛盾"]⟩
theorem rule_5d7268523e8a_20 (i : Nat) (e : Evidence) :
    review check_5d7268523e8a_20 i e = positive check_5d7268523e8a_20.mode ↔
    e.scope check_5d7268523e8a_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5d7268523e8a_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5d7268523e8a_20 i e
example : tests check_5d7268523e8a_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第十七条（节选）　个人申请登记从事司法鉴定业务，应当由拟执业的司法鉴定机构向司法行政机关提交下列材料：（一）申请表；（二）身份证、专业技术职称、行业执业资格、学历、符合特殊行业要求的相关资格、从事相关专业工作经历、专业技术水平评价以及业务成果等证明材料；（三）应当提交的其他材料。
按项核对办理要求
-/
def check_4a59f2d6ac94_17 : Rule :=
  ⟨"个人申请登记从事司法鉴定业务，应当由拟执业的司法鉴定机构向司法行政机关提交下列材料：", .duty, ["申请表", "身份证、专业技术职称、行业执业资格、学历、符合特殊行业要求的相关资格、从事相关专业工作经历、专业技术水平评价以及业务成果等证明材料", "应当提交的其他材料"]⟩
theorem rule_4a59f2d6ac94_17 (i : Nat) (e : Evidence) :
    review check_4a59f2d6ac94_17 i e = positive check_4a59f2d6ac94_17.mode ↔
    e.scope check_4a59f2d6ac94_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4a59f2d6ac94_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4a59f2d6ac94_17 i e
example : tests check_4a59f2d6ac94_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第三十六条（节选）　经审查，认为规范性文件不存在本条例第二十一条规定的情形，但是有下列情形之一的，备案审查工作机构可以建议制定机关予以改正：（一）引用的法律、法规已经修改或者废止；（二）条文序号错误；（三）规定的事项不明确；（四）可能造成理解歧义、执行不当等问题；（五）其他可能影响规范性文件适用的情形。
按项核对择一事由
-/
def check_b10fe4d451d5_36 : Rule :=
  ⟨"经审查，认为规范性文件不存在本条例第二十一条规定的情形，但是有下列情形之一的，备案审查工作机构可以建议制定机关予以改正：", .trigger, ["引用的法律、法规已经修改或者废止", "条文序号错误", "规定的事项不明确", "可能造成理解歧义、执行不当等问题", "其他可能影响规范性文件适用的情形"]⟩
theorem rule_b10fe4d451d5_36 (i : Nat) (e : Evidence) :
    review check_b10fe4d451d5_36 i e = positive check_b10fe4d451d5_36.mode ↔
    e.scope check_b10fe4d451d5_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b10fe4d451d5_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b10fe4d451d5_36 i e
example : tests check_b10fe4d451d5_36 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第三十六条（节选）　申请办理转移登记应当提交房屋权属证书或者登记证明，并根据办理事项提交下列文件：（一）房屋买卖合同；（二）房屋交换、分割、合并协议书；（三）赠与合同；（四）遗赠、继承证明；（五）法律、法规规定的其他文件。
按项核对办理要求
-/
def check_9305dbd0e8f0_36 : Rule :=
  ⟨"申请办理转移登记应当提交房屋权属证书或者登记证明，并根据办理事项提交下列文件：", .duty, ["房屋买卖合同", "房屋交换、分割、合并协议书", "赠与合同", "遗赠、继承证明", "法律、法规规定的其他文件"]⟩
theorem rule_9305dbd0e8f0_36 (i : Nat) (e : Evidence) :
    review check_9305dbd0e8f0_36 i e = positive check_9305dbd0e8f0_36.mode ↔
    e.scope check_9305dbd0e8f0_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9305dbd0e8f0_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9305dbd0e8f0_36 i e
example : tests check_9305dbd0e8f0_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第三十九条（节选）　申请办理变更登记应当提交房屋权属证书或者登记证明，并根据办理事项提交下列文件：（一）当事人共同签署的分家析产清单或者分割清单；（二）城市规划部门批准翻建、改建房屋的文件；（三）土地部门批准改变土地使用权取得方式、期限或者用途的文件或者补交土地出让金的证明；（四）房屋面积测绘报告；（五）夫妻双方签署同意变更房屋权属登记的书面证明；（六）法律、法规规定的其他文件。
按项核对办理要求
-/
def check_9305dbd0e8f0_39 : Rule :=
  ⟨"申请办理变更登记应当提交房屋权属证书或者登记证明，并根据办理事项提交下列文件：", .duty, ["当事人共同签署的分家析产清单或者分割清单", "城市规划部门批准翻建、改建房屋的文件", "土地部门批准改变土地使用权取得方式、期限或者用途的文件或者补交土地出让金的证明", "房屋面积测绘报告", "夫妻双方签署同意变更房屋权属登记的书面证明", "法律、法规规定的其他文件"]⟩
theorem rule_9305dbd0e8f0_39 (i : Nat) (e : Evidence) :
    review check_9305dbd0e8f0_39 i e = positive check_9305dbd0e8f0_39.mode ↔
    e.scope check_9305dbd0e8f0_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9305dbd0e8f0_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9305dbd0e8f0_39 i e
example : tests check_9305dbd0e8f0_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第四十五条（节选）　有下列情形之一的，除通过更正可以补救的外，登记机构应当依职权进行注销登记，并书面告知有关当事人：（一）房屋权属登记申报材料不实的；（二）登记机构工作失误造成房屋权属登记不实的；（三）有关国家机关持已经生效的法律文件，要求办理注销登记的；（四）法律、法规规定的其他情形。
按项核对择一事由
-/
def check_9305dbd0e8f0_45 : Rule :=
  ⟨"有下列情形之一的，除通过更正可以补救的外，登记机构应当依职权进行注销登记，并书面告知有关当事人：", .trigger, ["房屋权属登记申报材料不实的", "登记机构工作失误造成房屋权属登记不实的", "有关国家机关持已经生效的法律文件，要求办理注销登记的", "法律、法规规定的其他情形"]⟩
theorem rule_9305dbd0e8f0_45 (i : Nat) (e : Evidence) :
    review check_9305dbd0e8f0_45 i e = positive check_9305dbd0e8f0_45.mode ↔
    e.scope check_9305dbd0e8f0_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9305dbd0e8f0_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9305dbd0e8f0_45 i e
example : tests check_9305dbd0e8f0_45 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第五条（节选）　塔里木河流域水资源的利用、节约、保护和管理应当坚持下列原则：（一）全面规划、标本兼治、综合利用、科学保护、讲求效益，发挥水资源的多种功能；（二）源流与干流，上、中、下游、左岸与右岸、地表水与地下水之间统筹兼顾，协调发展；（三）经济发展与生态环境保护相结合，优先保障城乡居民生活用水，合理配置生产、生态用水；（四）用水实行总量控制和定额管理相结合，厉行计划用水、节约用水和水资源有偿使用。
按项核对办理要求
-/
def check_8786994bacf9_5 : Rule :=
  ⟨"塔里木河流域水资源的利用、节约、保护和管理应当坚持下列原则：", .duty, ["全面规划、标本兼治、综合利用、科学保护、讲求效益，发挥水资源的多种功能", "源流与干流，上、中、下游、左岸与右岸、地表水与地下水之间统筹兼顾，协调发展", "经济发展与生态环境保护相结合，优先保障城乡居民生活用水，合理配置生产、生态用水", "用水实行总量控制和定额管理相结合，厉行计划用水、节约用水和水资源有偿使用"]⟩
theorem rule_8786994bacf9_5 (i : Nat) (e : Evidence) :
    review check_8786994bacf9_5 i e = positive check_8786994bacf9_5.mode ↔
    e.scope check_8786994bacf9_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8786994bacf9_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8786994bacf9_5 i e
example : tests check_8786994bacf9_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第四十一条（节选）　城市道路保洁作业应当符合下列防尘规定：（一）城市主要道路推广使用清洁动力机械化清扫等低尘作业方式；（二）采用专人清扫道路的，应当符合市容环境卫生作业规范；（三）城市生活垃圾、工程余土、下水道清淤污泥应当及时清运，不得在道路上堆积；（四）城市主要道路的机动车道应当采用洒水降尘等方式抑尘。
按项核对办理要求
-/
def check_651d17aa03ad_41 : Rule :=
  ⟨"城市道路保洁作业应当符合下列防尘规定：", .duty, ["城市主要道路推广使用清洁动力机械化清扫等低尘作业方式", "采用专人清扫道路的，应当符合市容环境卫生作业规范", "城市生活垃圾、工程余土、下水道清淤污泥应当及时清运，不得在道路上堆积", "城市主要道路的机动车道应当采用洒水降尘等方式抑尘"]⟩
theorem rule_651d17aa03ad_41 (i : Nat) (e : Evidence) :
    review check_651d17aa03ad_41 i e = positive check_651d17aa03ad_41.mode ↔
    e.scope check_651d17aa03ad_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_651d17aa03ad_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_651d17aa03ad_41 i e
example : tests check_651d17aa03ad_41 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第十二条（节选）　科技服务机构可以提供下列服务：（一）科技成果信息的搜集、筛选、加工、发布；（二）科技成果的评估、交易服务；（三）知识产权、标准信息检索与分析；（四）科技成果展示、推介及与产业技术需求对接；（五）技术经纪人、技术经理人等科技成果转化专业人才培训；（六）其他科技成果转化服务。
按项核对可选方式
-/
def check_949a73e321a1_12 : Rule :=
  ⟨"科技服务机构可以提供下列服务：", .option, ["科技成果信息的搜集、筛选、加工、发布", "科技成果的评估、交易服务", "知识产权、标准信息检索与分析", "科技成果展示、推介及与产业技术需求对接", "技术经纪人、技术经理人等科技成果转化专业人才培训", "其他科技成果转化服务"]⟩
theorem rule_949a73e321a1_12 (i : Nat) (e : Evidence) :
    review check_949a73e321a1_12 i e = positive check_949a73e321a1_12.mode ↔
    e.scope check_949a73e321a1_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_949a73e321a1_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_949a73e321a1_12 i e
example : tests check_949a73e321a1_12 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第十九条（节选）　开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，应当符合国土空间规划，对水资源和生态环境影响等进行科学论证和评估，并按照下列权限审批：（一）一次性开发30公顷以下的，由县（市）人民政府批准；（二）一次性开发超过30公顷不足130公顷的，由州、市（地）人民政府（行政公署）批准；（三）一次性开发超过130公顷以上的，由自治区人民政府批准。
按项核对办理要求
-/
def check_07312b78c923_19 : Rule :=
  ⟨"开发未确定土地使用权的国有荒山、荒地、荒滩从事种植业、林业、畜牧业、渔业生产的，应当符合国土空间规划，对水资源和生态环境影响等进行科学论证和评估，并按照下列权限审批：", .duty, ["一次性开发30公顷以下的，由县（市）人民政府批准", "一次性开发超过30公顷不足130公顷的，由州、市（地）人民政府（行政公署）批准", "一次性开发超过130公顷以上的，由自治区人民政府批准"]⟩
theorem rule_07312b78c923_19 (i : Nat) (e : Evidence) :
    review check_07312b78c923_19 i e = positive check_07312b78c923_19.mode ↔
    e.scope check_07312b78c923_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_07312b78c923_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_07312b78c923_19 i e
example : tests check_07312b78c923_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第二十条（节选）　经批准开发未确定土地使用权的国有荒山、荒地、荒滩，从事种植业、林业、畜牧业、渔业生产，有下列情形之一的，经原批准的人民政府批准，由当地设区的市、县（市）人民政府自然资源主管部门收回土地使用权：（一）二年内未开发的；（二）擅自改变土地用途的；（三）开发后的土地连续闲置二年的。
按项核对择一事由
-/
def check_07312b78c923_20 : Rule :=
  ⟨"经批准开发未确定土地使用权的国有荒山、荒地、荒滩，从事种植业、林业、畜牧业、渔业生产，有下列情形之一的，经原批准的人民政府批准，由当地设区的市、县（市）人民政府自然资源主管部门收回土地使用权：", .trigger, ["二年内未开发的", "擅自改变土地用途的", "开发后的土地连续闲置二年的"]⟩
theorem rule_07312b78c923_20 (i : Nat) (e : Evidence) :
    review check_07312b78c923_20 i e = positive check_07312b78c923_20.mode ↔
    e.scope check_07312b78c923_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_07312b78c923_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_07312b78c923_20 i e
example : tests check_07312b78c923_20 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第二十三条（节选）　建设项目占用国土空间规划确定的未利用地的，根据土地利用年度计划确定的控制指标，按照下列规定权限批准：（一）国家、自治区审批的建设项目和跨州、市（地）的建设项目，由自治区人民政府批准；（二）州、市（地）审批的建设项目和跨县（市）的建设项目，由州、市（地）人民政府（行政公署）批准，报自治区人民政府备案；（三）县（市）审批的建设项目和乡（镇）村企业、乡（镇）村公共设施、公益事业、农村道路、水利设施建设等和村民建住宅，由县（市）人民政府批准，报州、市（地）人民政府（行政公署）备案。
按项核对办理规定
-/
def check_07312b78c923_23 : Rule :=
  ⟨"建设项目占用国土空间规划确定的未利用地的，根据土地利用年度计划确定的控制指标，按照下列规定权限批准：", .standard, ["国家、自治区审批的建设项目和跨州、市（地）的建设项目，由自治区人民政府批准", "州、市（地）审批的建设项目和跨县（市）的建设项目，由州、市（地）人民政府（行政公署）批准，报自治区人民政府备案", "县（市）审批的建设项目和乡（镇）村企业、乡（镇）村公共设施、公益事业、农村道路、水利设施建设等和村民建住宅，由县（市）人民政府批准，报州、市（地）人民政府（行政公署）备案"]⟩
theorem rule_07312b78c923_23 (i : Nat) (e : Evidence) :
    review check_07312b78c923_23 i e = positive check_07312b78c923_23.mode ↔
    e.scope check_07312b78c923_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_07312b78c923_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_07312b78c923_23 i e
example : tests check_07312b78c923_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第二十一条（节选）　县级以上人民政府应当在下列时限内对其组织编制的城乡规划实施情况进行评估：（一）自治区城镇体系规划、区域性城镇体系规划、跨区域专项规划批准实施后8年内；（二）城市总体规划、镇总体规划批准实施后四年内。
按项核对办理要求
-/
def check_751548831eca_21 : Rule :=
  ⟨"县级以上人民政府应当在下列时限内对其组织编制的城乡规划实施情况进行评估：", .duty, ["自治区城镇体系规划、区域性城镇体系规划、跨区域专项规划批准实施后8年内", "城市总体规划、镇总体规划批准实施后四年内"]⟩
theorem rule_751548831eca_21 (i : Nat) (e : Evidence) :
    review check_751548831eca_21 i e = positive check_751548831eca_21.mode ↔
    e.scope check_751548831eca_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_751548831eca_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_751548831eca_21 i e
example : tests check_751548831eca_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第二十五条（节选）　城乡规划有下列情形之一的，修改无效：（一）不符合法定修改条件的；（二）超越审批权限、违反审批程序的；（三）城镇体系规划、区域性城镇体系规划、跨区域专项规划和城市总体规划未对原规划的实施情况进行总结并向原审批机关报告的，涉及城市总体规划、镇总体规划强制性内容，未向原审批机关提出专题报告并经其同意的；（四）未对控制性详细规划修改的必要性进行论证，未征求规划地段内利害关系人的意见，未向原审批机关提出专题报告，并经其同意的，或者涉及城市总体规划、镇总体规划的强制性内容未修改总体规划的。
按项核对择一事由
-/
def check_751548831eca_25 : Rule :=
  ⟨"城乡规划有下列情形之一的，修改无效：", .trigger, ["不符合法定修改条件的", "超越审批权限、违反审批程序的", "城镇体系规划、区域性城镇体系规划、跨区域专项规划和城市总体规划未对原规划的实施情况进行总结并向原审批机关报告的，涉及城市总体规划、镇总体规划强制性内容，未向原审批机关提出专题报告并经其同意的", "未对控制性详细规划修改的必要性进行论证，未征求规划地段内利害关系人的意见，未向原审批机关提出专题报告，并经其同意的，或者涉及城市总体规划、镇总体规划的强制性内容未修改总体规划的"]⟩
theorem rule_751548831eca_25 (i : Nat) (e : Evidence) :
    review check_751548831eca_25 i e = positive check_751548831eca_25.mode ↔
    e.scope check_751548831eca_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_751548831eca_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_751548831eca_25 i e
example : tests check_751548831eca_25 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第三十三条（节选）　城乡规划行政主管部门对建设用地规划许可证申请人提出规划条件，应当对下列事项提出明确要求：（一）出让地块的位置、使用性质、用地范围；（二）土地使用强度，主要包括容积率、建筑密度和建筑高度；（三）避难场所、疏散通道的设置；（四）核定建筑节能、绿地、市政设施与公共服务设施的配置、交通出入口方位、汽车停放车位、车库和物业服务用房等要求；（五）对房地产开发项目提出的保障性住房建设要求；（六）法律、法规、规章规定的其他事项和有关规范、标准的强制性内容。
按项核对办理要求
-/
def check_751548831eca_33 : Rule :=
  ⟨"城乡规划行政主管部门对建设用地规划许可证申请人提出规划条件，应当对下列事项提出明确要求：", .duty, ["出让地块的位置、使用性质、用地范围", "土地使用强度，主要包括容积率、建筑密度和建筑高度", "避难场所、疏散通道的设置", "核定建筑节能、绿地、市政设施与公共服务设施的配置、交通出入口方位、汽车停放车位、车库和物业服务用房等要求", "对房地产开发项目提出的保障性住房建设要求", "法律、法规、规章规定的其他事项和有关规范、标准的强制性内容"]⟩
theorem rule_751548831eca_33 (i : Nat) (e : Evidence) :
    review check_751548831eca_33 i e = positive check_751548831eca_33.mode ↔
    e.scope check_751548831eca_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_751548831eca_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_751548831eca_33 i e
example : tests check_751548831eca_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第十一条（节选）　下列区域应当划定为重点治理区：（一）绿洲外围风沙防治区；（二）河流沿岸水蚀区、湖泊周边区；（三）其他水土流失较为严重，对当地或者下游经济社会发展产生严重影响的区域。
按项核对办理要求
-/
def check_8e3612cdba1d_11 : Rule :=
  ⟨"下列区域应当划定为重点治理区：", .duty, ["绿洲外围风沙防治区", "河流沿岸水蚀区、湖泊周边区", "其他水土流失较为严重，对当地或者下游经济社会发展产生严重影响的区域"]⟩
theorem rule_8e3612cdba1d_11 (i : Nat) (e : Evidence) :
    review check_8e3612cdba1d_11 i e = positive check_8e3612cdba1d_11.mode ↔
    e.scope check_8e3612cdba1d_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8e3612cdba1d_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8e3612cdba1d_11 i e
example : tests check_8e3612cdba1d_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第二十条（节选）　用能单位应当建立健全能源管理体系,加强能源利用全过程管理，制定并实施节能计划，采取技术可行、经济合理的节能措施，科学利用能源，降低能源消耗，并做好下列工作：（一）建立节能目标责任制和节能奖惩激励制度；（二）加强能源计量管理，配备经依法检定合格的能源计量器具；（三）建立月度能源消费统计台账和能源利用情况分析制度；（四）定期开展节能教育和岗位节能培训；（五）法律、法规规定的其他节能保障工作。
按项核对列明工作
-/
def check_9c5d8ecfc70d_20 : Rule :=
  ⟨"用能单位应当建立健全能源管理体系,加强能源利用全过程管理，制定并实施节能计划，采取技术可行、经济合理的节能措施，科学利用能源，降低能源消耗，并做好下列工作：", .task, ["建立节能目标责任制和节能奖惩激励制度", "加强能源计量管理，配备经依法检定合格的能源计量器具", "建立月度能源消费统计台账和能源利用情况分析制度", "定期开展节能教育和岗位节能培训", "法律、法规规定的其他节能保障工作"]⟩
theorem rule_9c5d8ecfc70d_20 (i : Nat) (e : Evidence) :
    review check_9c5d8ecfc70d_20 i e = positive check_9c5d8ecfc70d_20.mode ↔
    e.scope check_9c5d8ecfc70d_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c5d8ecfc70d_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9c5d8ecfc70d_20 i e
example : tests check_9c5d8ecfc70d_20 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第二十五条（节选）　能源审计主要包括下列内容：（一）用能单位节能管理制度及其执行情况，能源计量及统计状况，节能系统、设备运行状况；（二）用能单位能源消费结构、流程及能源平衡分析；（三）主要工艺能源指标与单位产品能耗指标计算分析；（四）产值能耗指标与能源成本指标节能量计算分析；（五）影响能源消耗变化因素的分析；（六）节能项目的财务和经济效益评价；（七）查找存在节能潜力的用能环节，提出合理使用能源的建议；（八）前一次能源审计提出的合理使用能源建议的落实情况。
按项核对列明范围
-/
def check_9c5d8ecfc70d_25 : Rule :=
  ⟨"能源审计主要包括下列内容：", .includeItem, ["用能单位节能管理制度及其执行情况，能源计量及统计状况，节能系统、设备运行状况", "用能单位能源消费结构、流程及能源平衡分析", "主要工艺能源指标与单位产品能耗指标计算分析", "产值能耗指标与能源成本指标节能量计算分析", "影响能源消耗变化因素的分析", "节能项目的财务和经济效益评价", "查找存在节能潜力的用能环节，提出合理使用能源的建议", "前一次能源审计提出的合理使用能源建议的落实情况"]⟩
theorem rule_9c5d8ecfc70d_25 (i : Nat) (e : Evidence) :
    review check_9c5d8ecfc70d_25 i e = positive check_9c5d8ecfc70d_25.mode ↔
    e.scope check_9c5d8ecfc70d_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c5d8ecfc70d_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9c5d8ecfc70d_25 i e
example : tests check_9c5d8ecfc70d_25 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第十三条（节选）　招标发包应当符合下列基本程序：（一）招标方发布招标公告或者投标邀请书，组织编制资格预审文件、招标文件和工程标底，公布招标信息，对投标单位进行资格预审、组织现场踏勘；（二）投标方编制并递交投标文件；（三）招标方组织开标、评标、定标，与中标方签订承包合同。
按项核对办理要求
-/
def check_3ed6fe051900_13 : Rule :=
  ⟨"招标发包应当符合下列基本程序：", .duty, ["招标方发布招标公告或者投标邀请书，组织编制资格预审文件、招标文件和工程标底，公布招标信息，对投标单位进行资格预审、组织现场踏勘", "投标方编制并递交投标文件", "招标方组织开标、评标、定标，与中标方签订承包合同"]⟩
theorem rule_3ed6fe051900_13 (i : Nat) (e : Evidence) :
    review check_3ed6fe051900_13 i e = positive check_3ed6fe051900_13.mode ↔
    e.scope check_3ed6fe051900_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ed6fe051900_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3ed6fe051900_13 i e
example : tests check_3ed6fe051900_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第十九条（节选）　总承包单位依照总承包合同的约定或征得发包方同意，可以按下列方式对承包工程中的部分工程实施分包：（一）勘察、设计总承包单位可以将总包工程中的某一专业或非主体部分的勘察、设计业务发包给具有相应资质等级的承包单位；（二）施工总承包单位可以将总包工程中工艺技术性较强的专业部分和规定限额以上的装饰装修工程发包给具有相应资质等级的承包单位，但建筑工程主体结构的施工必须自行完成。
按项核对可选方式
-/
def check_3ed6fe051900_19 : Rule :=
  ⟨"总承包单位依照总承包合同的约定或征得发包方同意，可以按下列方式对承包工程中的部分工程实施分包：", .option, ["勘察、设计总承包单位可以将总包工程中的某一专业或非主体部分的勘察、设计业务发包给具有相应资质等级的承包单位", "施工总承包单位可以将总包工程中工艺技术性较强的专业部分和规定限额以上的装饰装修工程发包给具有相应资质等级的承包单位，但建筑工程主体结构的施工必须自行完成"]⟩
theorem rule_3ed6fe051900_19 (i : Nat) (e : Evidence) :
    review check_3ed6fe051900_19 i e = positive check_3ed6fe051900_19.mode ↔
    e.scope check_3ed6fe051900_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ed6fe051900_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3ed6fe051900_19 i e
example : tests check_3ed6fe051900_19 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当为居住证持有人提供下列基本公共服务：（一）义务教育；（二）基本公共就业服务；（三）基本公共卫生服务和生育健康服务；（四）公共文化体育服务；（五）法律援助和其他法律服务；（六）住房保障服务；（七）社会保险参保服务；（八）老年人、残疾人优待服务；（九）社会救助服务；（十）缴存、提取和使用住房公积金；（十一）国家和自治区规定的其他基本公共服务。
按项核对办理要求
-/
def check_d4995dd07292_24 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当为居住证持有人提供下列基本公共服务：", .duty, ["义务教育", "基本公共就业服务", "基本公共卫生服务和生育健康服务", "公共文化体育服务", "法律援助和其他法律服务", "住房保障服务", "社会保险参保服务", "老年人、残疾人优待服务", "社会救助服务", "缴存、提取和使用住房公积金", "国家和自治区规定的其他基本公共服务"]⟩
theorem rule_d4995dd07292_24 (i : Nat) (e : Evidence) :
    review check_d4995dd07292_24 i e = positive check_d4995dd07292_24.mode ↔
    e.scope check_d4995dd07292_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4995dd07292_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d4995dd07292_24 i e
example : tests check_d4995dd07292_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第二十五条（节选）　居住证持有人可以在居住地享受下列便利：（一）按照国家有关规定办理出入境证件；（二）按照国家有关规定换领、补领居民身份证；（三）机动车登记；（四）申领机动车驾驶证；（五）报名参加职业资格考试、申请授予职业资格；（六）办理生育服务登记；（七）国家和自治区规定的其他便利。
按项核对可选方式
-/
def check_d4995dd07292_25 : Rule :=
  ⟨"居住证持有人可以在居住地享受下列便利：", .option, ["按照国家有关规定办理出入境证件", "按照国家有关规定换领、补领居民身份证", "机动车登记", "申领机动车驾驶证", "报名参加职业资格考试、申请授予职业资格", "办理生育服务登记", "国家和自治区规定的其他便利"]⟩
theorem rule_d4995dd07292_25 (i : Nat) (e : Evidence) :
    review check_d4995dd07292_25 i e = positive check_d4995dd07292_25.mode ↔
    e.scope check_d4995dd07292_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4995dd07292_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d4995dd07292_25 i e
example : tests check_d4995dd07292_25 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第七条（节选）　生产经营清真食品的企业和个体经营者，除具备法律、法规规定的食品生产经营条件外，还应当具备下列条件：（一）加工、保管、采购、销售等主要岗位的操作人员中应当有食用清真食品饮食习惯民族的人员；（二）有专用的加工、储运、销售清真食品的设备、设施。
按项核对办理要求
-/
def check_570a15be391c_7 : Rule :=
  ⟨"生产经营清真食品的企业和个体经营者，除具备法律、法规规定的食品生产经营条件外，还应当具备下列条件：", .duty, ["加工、保管、采购、销售等主要岗位的操作人员中应当有食用清真食品饮食习惯民族的人员", "有专用的加工、储运、销售清真食品的设备、设施"]⟩
theorem rule_570a15be391c_7 (i : Nat) (e : Evidence) :
    review check_570a15be391c_7 i e = positive check_570a15be391c_7.mode ↔
    e.scope check_570a15be391c_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_570a15be391c_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_570a15be391c_7 i e
example : tests check_570a15be391c_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第四十六条（节选）　建设单位交付前期物业，应当向物业服务人移交物业服务用房、物业共用部位、共用设施设备和下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图，分户验收等竣工验收资料；（二）共用设施设备清单及其安装、使用和保养、维修等技术资料；（三）物业管理区域划分相关文件资料；（四）园林施工图、树种清单；（五）物业质量保修文件和物业使用说明文件；（六）业主名册；（七）法律、法规规定或者双方约定交付的其他资料。
按项核对办理要求
-/
def check_4ff48313a194_46 : Rule :=
  ⟨"建设单位交付前期物业，应当向物业服务人移交物业服务用房、物业共用部位、共用设施设备和下列资料：", .duty, ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图，分户验收等竣工验收资料", "共用设施设备清单及其安装、使用和保养、维修等技术资料", "物业管理区域划分相关文件资料", "园林施工图、树种清单", "物业质量保修文件和物业使用说明文件", "业主名册", "法律、法规规定或者双方约定交付的其他资料"]⟩
theorem rule_4ff48313a194_46 (i : Nat) (e : Evidence) :
    review check_4ff48313a194_46 i e = positive check_4ff48313a194_46.mode ↔
    e.scope check_4ff48313a194_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4ff48313a194_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4ff48313a194_46 i e
example : tests check_4ff48313a194_46 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第九十条（节选）　县级以上人民政府住房城乡建设主管部门，街道办事处、乡镇人民政府，以及其他有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未按照规定的期限、条件划分物业管理区域；（二）未按照规定组织和指导成立业主大会筹备组、业主大会、业主委员会换届筹备组或者干预、阻挠业主委员会选举和换届；（三）发现违法行为或者接到举报投诉不及时处理；（四）其他不履行法定职责的行为。
按项核对择一事由
-/
def check_4ff48313a194_90 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门，街道办事处、乡镇人民政府，以及其他有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：", .trigger, ["未按照规定的期限、条件划分物业管理区域", "未按照规定组织和指导成立业主大会筹备组、业主大会、业主委员会换届筹备组或者干预、阻挠业主委员会选举和换届", "发现违法行为或者接到举报投诉不及时处理", "其他不履行法定职责的行为"]⟩
theorem rule_4ff48313a194_90 (i : Nat) (e : Evidence) :
    review check_4ff48313a194_90 i e = positive check_4ff48313a194_90.mode ↔
    e.scope check_4ff48313a194_90.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4ff48313a194_90 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4ff48313a194_90 i e
example : tests check_4ff48313a194_90 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第三十八条（节选）　失信惩戒措施补充清单应当限制在下列范围：（一）在行政管理和公共服务工作中，限制享受有关便利化服务；（二）在享受财政性资金项目和政府优惠政策中，作出相应限制；（三）在日常监督管理中，列为重点监管对象，增加监督检查频次；（四）在公共资源交易中，予以信用减分或者降低信用等次；（五）在评先评优中，作出相应限制；（六）地方性法规规定的其他失信惩戒措施。
按项核对办理要求
-/
def check_e1a22fb29741_38 : Rule :=
  ⟨"失信惩戒措施补充清单应当限制在下列范围：", .duty, ["在行政管理和公共服务工作中，限制享受有关便利化服务", "在享受财政性资金项目和政府优惠政策中，作出相应限制", "在日常监督管理中，列为重点监管对象，增加监督检查频次", "在公共资源交易中，予以信用减分或者降低信用等次", "在评先评优中，作出相应限制", "地方性法规规定的其他失信惩戒措施"]⟩
theorem rule_e1a22fb29741_38 (i : Nat) (e : Evidence) :
    review check_e1a22fb29741_38 i e = positive check_e1a22fb29741_38.mode ↔
    e.scope check_e1a22fb29741_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e1a22fb29741_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e1a22fb29741_38 i e
example : tests check_e1a22fb29741_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第九条（节选）　鼓励公民、法人和其他组织通过网络制作、复制、发布、传播下列信息：（一）宣传习近平新时代中国特色社会主义思想，宣传党的理论、路线、方针、政策和新时代党的治疆方略；（二）弘扬社会主义核心价值观，宣传中华优秀传统文化，彰显中华民族现代文明；（三）弘扬中华传统美德，彰显中华民族昂扬向上的精神风貌，宣传英雄烈士、劳动模范、时代楷模、道德模范、民族团结进步模范等模范典型和先进事迹；（四）推进中华民族共同体建设，促进各民族交往交流交融；（五）反映新疆经济发展、社会稳定、民生改善、民族团结进步等实践成就，展现新疆自然风光、历史文化；（六）普及科学文化知识，讴歌真善美、倡导文明健康生活方式；（七）彰显中华文明与世界文明交流互鉴，展现人类优秀文明成果和共同价值，推动构建人类命运共同体；（八）其他符合新时代网络文明建设要求的内容。
按项核对政策支持
-/
def check_d5b18d4c8fee_9 : Rule :=
  ⟨"鼓励公民、法人和其他组织通过网络制作、复制、发布、传播下列信息：", .support, ["宣传习近平新时代中国特色社会主义思想，宣传党的理论、路线、方针、政策和新时代党的治疆方略", "弘扬社会主义核心价值观，宣传中华优秀传统文化，彰显中华民族现代文明", "弘扬中华传统美德，彰显中华民族昂扬向上的精神风貌，宣传英雄烈士、劳动模范、时代楷模、道德模范、民族团结进步模范等模范典型和先进事迹", "推进中华民族共同体建设，促进各民族交往交流交融", "反映新疆经济发展、社会稳定、民生改善、民族团结进步等实践成就，展现新疆自然风光、历史文化", "普及科学文化知识，讴歌真善美、倡导文明健康生活方式", "彰显中华文明与世界文明交流互鉴，展现人类优秀文明成果和共同价值，推动构建人类命运共同体", "其他符合新时代网络文明建设要求的内容"]⟩
theorem rule_d5b18d4c8fee_9 (i : Nat) (e : Evidence) :
    review check_d5b18d4c8fee_9 i e = positive check_d5b18d4c8fee_9.mode ↔
    e.scope check_d5b18d4c8fee_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5b18d4c8fee_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d5b18d4c8fee_9 i e
example : tests check_d5b18d4c8fee_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192aebbdf8a675c
原文节选
第六条（节选）　企业应当强化质量主体责任，推动开展以下质量促进活动：（一）推广运用先进技术手段和先进质量管理理念、方法，建立健全质量管理体系，提高质量管理水平；（二）加强质量技术创新和科技成果转化，加大技术创新投入，为社会提供安全、优质的产品、工程和服务；（三）制定和实施先进标准，实施品牌发展战略；（四）加强质量安全管理，采取有效措施提升质量安全水平；（五）强化诚信自律，践行质量承诺，树立对社会负责的良好形象；（六）开展其他质量促进活动。
按项核对办理要求
-/
def check_a65e1a4bdf0d_6 : Rule :=
  ⟨"企业应当强化质量主体责任，推动开展以下质量促进活动：", .duty, ["推广运用先进技术手段和先进质量管理理念、方法，建立健全质量管理体系，提高质量管理水平", "加强质量技术创新和科技成果转化，加大技术创新投入，为社会提供安全、优质的产品、工程和服务", "制定和实施先进标准，实施品牌发展战略", "加强质量安全管理，采取有效措施提升质量安全水平", "强化诚信自律，践行质量承诺，树立对社会负责的良好形象", "开展其他质量促进活动"]⟩
theorem rule_a65e1a4bdf0d_6 (i : Nat) (e : Evidence) :
    review check_a65e1a4bdf0d_6 i e = positive check_a65e1a4bdf0d_6.mode ↔
    e.scope check_a65e1a4bdf0d_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a65e1a4bdf0d_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a65e1a4bdf0d_6 i e
example : tests check_a65e1a4bdf0d_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
