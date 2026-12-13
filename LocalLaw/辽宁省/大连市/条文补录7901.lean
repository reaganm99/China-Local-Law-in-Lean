import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第三十条（节选）　华侨合法权益受到侵害的，可以依法通过下列途径解决：（一）协商和解或者申请调解;（二）向侨务主管部门或者其他有关部门投诉;（三）申请行政裁决、行政复议;（四）申请仲裁;（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_54ae7fbd9045_30 : Rule :=
  ⟨"华侨合法权益受到侵害的，可以依法通过下列途径解决：", .option, "协商和解或者申请调解", "向侨务主管部门或者其他有关部门投诉", ["申请行政裁决、行政复议",
   "申请仲裁",
   "向人民法院提起诉讼"]⟩
theorem rule_54ae7fbd9045_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_54ae7fbd9045_30 s xs = hit check_54ae7fbd9045_30.mode ↔
      s = .yes ∧ xs.length = count check_54ae7fbd9045_30 ∧ witness check_54ae7fbd9045_30.mode ∈ xs :=
  hit_iff check_54ae7fbd9045_30 s xs
example : tests check_54ae7fbd9045_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第十八条（节选）　燃气经营者应当履行法律法规规定的安全生产管理职责，并遵守下列规定：（一）设置安全生产管理机构或者配备安全生产管理人员，制定安全管理制度并将燃气安全纳入安全生产管理工作目标；（二）保证维持正常运营和保障安全生产条件所需的资金投入；（三）设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志；（四）对承担管理责任的燃气设施定期进行巡查、检测、维修和维护，及时消除安全事故隐患；（五）对本企业安全生产条件每三年至少进行一次安全评价，提出安全评价报告；（六）对从业人员进行安全生产教育和培训。
逐项履行和适用性核对
-/
def check_5f04f24adbbb_18 : Rule :=
  ⟨"燃气经营者应当履行法律法规规定的安全生产管理职责，并遵守下列规定：", .joint, "设置安全生产管理机构或者配备安全生产管理人员，制定安全管理制度并将燃气安全纳入安全生产管理工作目标", "保证维持正常运营和保障安全生产条件所需的资金投入", ["设置燃气设施防腐、绝缘、防雷、降压、隔离等保护装置和安全警示标志",
   "对承担管理责任的燃气设施定期进行巡查、检测、维修和维护，及时消除安全事故隐患",
   "对本企业安全生产条件每三年至少进行一次安全评价，提出安全评价报告",
   "对从业人员进行安全生产教育和培训"]⟩
theorem rule_5f04f24adbbb_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5f04f24adbbb_18 s xs = hit check_5f04f24adbbb_18.mode ↔
      s = .yes ∧ xs.length = count check_5f04f24adbbb_18 ∧ witness check_5f04f24adbbb_18.mode ∈ xs :=
  hit_iff check_5f04f24adbbb_18 s xs
example : tests check_5f04f24adbbb_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第二十九条（节选）　旅行社安排购物场所和付费旅游项目，应当遵守下列规定：（一）购物场所和付费旅游项目合法营业并向社会公众开放;（二）向旅游者告知购物场所、付费旅游项目的基本信息，提示可能存在的消费风险;（三）旅行社及其从业人员不得获取回扣等不正当利益。
逐项履行和适用性核对
-/
def check_fbac4d2b03b2_29 : Rule :=
  ⟨"旅行社安排购物场所和付费旅游项目，应当遵守下列规定：", .joint, "购物场所和付费旅游项目合法营业并向社会公众开放", "向旅游者告知购物场所、付费旅游项目的基本信息，提示可能存在的消费风险", ["旅行社及其从业人员不得获取回扣等不正当利益"]⟩
theorem rule_fbac4d2b03b2_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fbac4d2b03b2_29 s xs = hit check_fbac4d2b03b2_29.mode ↔
      s = .yes ∧ xs.length = count check_fbac4d2b03b2_29 ∧ witness check_fbac4d2b03b2_29.mode ∈ xs :=
  hit_iff check_fbac4d2b03b2_29 s xs
example : tests check_fbac4d2b03b2_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第三十三条（节选）　单位和个人应当依法在指定的地点分类投放生活垃圾，并符合下列要求：（一）居民家庭生活中产生的厨余垃圾沥干水分后投放；（二）餐饮经营者、单位食堂等产生的厨余垃圾（以下称为餐厨垃圾），进行渣水分离或者油水分离，且不得混入竹木类、废弃餐具等不利于后期处理的杂质后投放；（三）有害垃圾采取防止破损或渗漏的处理措施后投放。
逐项履行和适用性核对
-/
def check_4f9a76a581cd_33 : Rule :=
  ⟨"单位和个人应当依法在指定的地点分类投放生活垃圾，并符合下列要求：", .joint, "居民家庭生活中产生的厨余垃圾沥干水分后投放", "餐饮经营者、单位食堂等产生的厨余垃圾（以下称为餐厨垃圾），进行渣水分离或者油水分离，且不得混入竹木类、废弃餐具等不利于后期处理的杂质后投放", ["有害垃圾采取防止破损或渗漏的处理措施后投放"]⟩
theorem rule_4f9a76a581cd_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4f9a76a581cd_33 s xs = hit check_4f9a76a581cd_33.mode ↔
      s = .yes ∧ xs.length = count check_4f9a76a581cd_33 ∧ witness check_4f9a76a581cd_33.mode ∈ xs :=
  hit_iff check_4f9a76a581cd_33 s xs
example : tests check_4f9a76a581cd_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
