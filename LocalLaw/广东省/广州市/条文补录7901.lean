import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第五十二条（节选）　地方性法规有以下情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规公布施行后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_c864b564e634_52 : Rule :=
  ⟨"地方性法规有以下情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规公布施行后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_c864b564e634_52 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c864b564e634_52 s xs = hit check_c864b564e634_52.mode ↔
      s = .yes ∧ xs.length = count check_c864b564e634_52 ∧ witness check_c864b564e634_52.mode ∈ xs :=
  hit_iff check_c864b564e634_52 s xs
example : tests check_c864b564e634_52 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第三十九条（节选）　有下列情形之一的，由当事人申请预告登记：（一）预购商品房；（二）以预购商品房设定抵押及其抵押权的转让；（三）法律、法规规定的其他情形。
择一事由和适用性核对
-/
def check_05334fdfe300_39 : Rule :=
  ⟨"有下列情形之一的，由当事人申请预告登记：", .trigger, "预购商品房", "以预购商品房设定抵押及其抵押权的转让", ["法律、法规规定的其他情形"]⟩
theorem rule_05334fdfe300_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_05334fdfe300_39 s xs = hit check_05334fdfe300_39.mode ↔
      s = .yes ∧ xs.length = count check_05334fdfe300_39 ∧ witness check_05334fdfe300_39.mode ∈ xs :=
  hit_iff check_05334fdfe300_39 s xs
example : tests check_05334fdfe300_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第二十九条（节选）　申请珠江游经营行政许可的，申请人应具备以下条件：（一）依法注册的企业法人；（二）有与经营业务相适应的资金；（三）有符合珠江旅游管理要求的经营方案；（四）有良好的企业信用。
逐项履行和适用性核对
-/
def check_f7b9a5611aae_29 : Rule :=
  ⟨"申请珠江游经营行政许可的，申请人应具备以下条件：", .joint, "依法注册的企业法人", "有与经营业务相适应的资金", ["有符合珠江旅游管理要求的经营方案",
   "有良好的企业信用"]⟩
theorem rule_f7b9a5611aae_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f7b9a5611aae_29 s xs = hit check_f7b9a5611aae_29.mode ↔
      s = .yes ∧ xs.length = count check_f7b9a5611aae_29 ∧ witness check_f7b9a5611aae_29.mode ∈ xs :=
  hit_iff check_f7b9a5611aae_29 s xs
example : tests check_f7b9a5611aae_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第三十一条（节选）　旅游者在接受导游服务时，不得有下列有损导游人员人格尊严的行为：（一）强迫导游人员陪酒、陪唱；（二）以猥亵言行骚扰导游人员；（三）法律、法规规定的其他有损人格尊严的行为。
逐项禁止与行为发生核对
-/
def check_f7b9a5611aae_31 : Rule :=
  ⟨"旅游者在接受导游服务时，不得有下列有损导游人员人格尊严的行为：", .ban, "强迫导游人员陪酒、陪唱", "以猥亵言行骚扰导游人员", ["法律、法规规定的其他有损人格尊严的行为"]⟩
theorem rule_f7b9a5611aae_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f7b9a5611aae_31 s xs = hit check_f7b9a5611aae_31.mode ↔
      s = .yes ∧ xs.length = count check_f7b9a5611aae_31 ∧ witness check_f7b9a5611aae_31.mode ∈ xs :=
  hit_iff check_f7b9a5611aae_31 s xs
example : tests check_f7b9a5611aae_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第十二条（节选）　森林公园总体规划应包括下列内容：（一）区域位置、范围和面积等基本情况；（二）森林风景资源及其特点；（三）环境影响评价；（四）总体布局及功能区划；（五）森林风景资源的保护、培育、利用、管理措施及景区规划与建设条件；（六）组织机构、人员编制方案；（七）基础设施、旅游服务设施等工程项目及其投资概算和效益评估；（八）设计图纸及附件等。
逐项履行和适用性核对
-/
def check_0b64f3448075_12 : Rule :=
  ⟨"森林公园总体规划应包括下列内容：", .joint, "区域位置、范围和面积等基本情况", "森林风景资源及其特点", ["环境影响评价",
   "总体布局及功能区划",
   "森林风景资源的保护、培育、利用、管理措施及景区规划与建设条件",
   "组织机构、人员编制方案",
   "基础设施、旅游服务设施等工程项目及其投资概算和效益评估",
   "设计图纸及附件等"]⟩
theorem rule_0b64f3448075_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0b64f3448075_12 s xs = hit check_0b64f3448075_12.mode ↔
      s = .yes ∧ xs.length = count check_0b64f3448075_12 ∧ witness check_0b64f3448075_12.mode ∈ xs :=
  hit_iff check_0b64f3448075_12 s xs
example : tests check_0b64f3448075_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第三十三条（节选）　社会工作服务项目第三方评估机构及其评估人员不得有下列行为：（一）利用评估活动谋取不正当利益；（二）弄虚作假、徇私舞弊；（三）可能影响客观、公正开展评估工作的其他行为。
逐项禁止与行为发生核对
-/
def check_6b7cfa451e48_33 : Rule :=
  ⟨"社会工作服务项目第三方评估机构及其评估人员不得有下列行为：", .ban, "利用评估活动谋取不正当利益", "弄虚作假、徇私舞弊", ["可能影响客观、公正开展评估工作的其他行为"]⟩
theorem rule_6b7cfa451e48_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6b7cfa451e48_33 s xs = hit check_6b7cfa451e48_33.mode ↔
      s = .yes ∧ xs.length = count check_6b7cfa451e48_33 ∧ witness check_6b7cfa451e48_33.mode ∈ xs :=
  hit_iff check_6b7cfa451e48_33 s xs
example : tests check_6b7cfa451e48_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
