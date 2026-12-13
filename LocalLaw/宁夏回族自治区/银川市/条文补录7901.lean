import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第三十九条（节选）　自然资源主管部门对城乡规划的实施情况进行监督检查，有权采取以下措施：（一）要求有关单位和人员提供与监督事项有关的文件、资料，并进行复制；（二）要求有关单位和人员就监督事项涉及的问题作出解释和说明，并根据需要进入现场进行勘测；（三）责令有关单位和人员停止违反有关城乡规划的法律、法规的行为。
逐项可选行为核对
-/
def check_1b8f1ea5abd0_39 : Rule :=
  ⟨"自然资源主管部门对城乡规划的实施情况进行监督检查，有权采取以下措施：", .option, "要求有关单位和人员提供与监督事项有关的文件、资料，并进行复制", "要求有关单位和人员就监督事项涉及的问题作出解释和说明，并根据需要进入现场进行勘测", ["责令有关单位和人员停止违反有关城乡规划的法律、法规的行为"]⟩
theorem rule_1b8f1ea5abd0_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1b8f1ea5abd0_39 s xs = hit check_1b8f1ea5abd0_39.mode ↔
      s = .yes ∧ xs.length = count check_1b8f1ea5abd0_39 ∧ witness check_1b8f1ea5abd0_39.mode ∈ xs :=
  hit_iff check_1b8f1ea5abd0_39 s xs
example : tests check_1b8f1ea5abd0_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第四十条（节选）　凿井施工单位，应当具备相应的资质等级，并遵守下列规定：（一）按照施工设计方案进行施工；（二）施工成井前，应当按照物探技术取得水文地质资料；（三）机井的布局和取水层位，不得任意变更或者扩大；（四）做好分层止水措施，咸水层位应当严密封闭。
逐项履行和适用性核对
-/
def check_7a952116babf_40 : Rule :=
  ⟨"凿井施工单位，应当具备相应的资质等级，并遵守下列规定：", .joint, "按照施工设计方案进行施工", "施工成井前，应当按照物探技术取得水文地质资料", ["机井的布局和取水层位，不得任意变更或者扩大",
   "做好分层止水措施，咸水层位应当严密封闭"]⟩
theorem rule_7a952116babf_40 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7a952116babf_40 s xs = hit check_7a952116babf_40.mode ↔
      s = .yes ∧ xs.length = count check_7a952116babf_40 ∧ witness check_7a952116babf_40.mode ∈ xs :=
  hit_iff check_7a952116babf_40 s xs
example : tests check_7a952116babf_40 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第二十七条（节选）　业主委员会委员应当是本物业管理区域内的自然人业主或者单位业主授权的自然人代表，并符合下列条件：（一）具有完全民事行为能力；（二）热心公益事业，责任心强，具备一定组织能力；（三）遵守法律法规，履行业主义务；（四）具备履行职务的健康条件和文化水平。
逐项履行和适用性核对
-/
def check_c722dd296872_27 : Rule :=
  ⟨"业主委员会委员应当是本物业管理区域内的自然人业主或者单位业主授权的自然人代表，并符合下列条件：", .joint, "具有完全民事行为能力", "热心公益事业，责任心强，具备一定组织能力", ["遵守法律法规，履行业主义务",
   "具备履行职务的健康条件和文化水平"]⟩
theorem rule_c722dd296872_27 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c722dd296872_27 s xs = hit check_c722dd296872_27.mode ↔
      s = .yes ∧ xs.length = count check_c722dd296872_27 ∧ witness check_c722dd296872_27.mode ∈ xs :=
  hit_iff check_c722dd296872_27 s xs
example : tests check_c722dd296872_27 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《银川市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128131272539d
原文节选
第三条（节选）　凡遵守中华人民共和国宪法、法律、法规，本人自愿并符合下列条件之一的市外人士，可以授予“银川市荣誉市民”（以下简称荣誉市民）称号：（一）为本市教育、科技、文化、卫生、体育等社会公益事业和福利事业，贡献突出的；（二）为本市开拓国内外市场，开展经贸活动，贡献突出的；（三）为本市工业、农业、基础设施、环境保护、高新技术和其他产业发展，贡献突出的；（四）为本市引进人才、资金、先进技术和关键设备，或者帮助培训专业技术人员和管理人员，贡献突出的；（五）为促进本市对外交往，建立友好城市关系，开展交流合作，以及促进海峡两岸交流，贡献突出的；（六）为本市经济建设和社会发展提出或者提供有重要理论价值或者现实意义的建议、信息，并产生重大经济效益或者社会效益的；（七）为本市做出其他突出贡献的。
择一事由和适用性核对
-/
def check_a1a482f196f5_3 : Rule :=
  ⟨"凡遵守中华人民共和国宪法、法律、法规，本人自愿并符合下列条件之一的市外人士，可以授予“银川市荣誉市民”（以下简称荣誉市民）称号：", .trigger, "为本市教育、科技、文化、卫生、体育等社会公益事业和福利事业，贡献突出的", "为本市开拓国内外市场，开展经贸活动，贡献突出的", ["为本市工业、农业、基础设施、环境保护、高新技术和其他产业发展，贡献突出的",
   "为本市引进人才、资金、先进技术和关键设备，或者帮助培训专业技术人员和管理人员，贡献突出的",
   "为促进本市对外交往，建立友好城市关系，开展交流合作，以及促进海峡两岸交流，贡献突出的",
   "为本市经济建设和社会发展提出或者提供有重要理论价值或者现实意义的建议、信息，并产生重大经济效益或者社会效益的",
   "为本市做出其他突出贡献的"]⟩
theorem rule_a1a482f196f5_3 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a1a482f196f5_3 s xs = hit check_a1a482f196f5_3.mode ↔
      s = .yes ∧ xs.length = count check_a1a482f196f5_3 ∧ witness check_a1a482f196f5_3.mode ∈ xs :=
  hit_iff check_a1a482f196f5_3 s xs
example : tests check_a1a482f196f5_3 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
