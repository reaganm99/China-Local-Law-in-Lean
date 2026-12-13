import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第十条（节选）　出租汽车客运经营企业应具备下列条件：（一）具有一定数量的可供营运的车辆；（二）有符合规定的停车场地和经营场所；（三）有相应数量的出租汽车客运驾驶员；（四）有适应出租汽车客运调度的通讯设施；（五）有相应资质的机务、质检、安全技术管理人员及健全的管理制度；（六）法律法规规定的其他条件。
逐项履行和适用性核对
-/
def check_4f130a964b2d_10 : Rule :=
  ⟨"出租汽车客运经营企业应具备下列条件：", .joint, "具有一定数量的可供营运的车辆", "有符合规定的停车场地和经营场所", ["有相应数量的出租汽车客运驾驶员",
   "有适应出租汽车客运调度的通讯设施",
   "有相应资质的机务、质检、安全技术管理人员及健全的管理制度",
   "法律法规规定的其他条件"]⟩
theorem rule_4f130a964b2d_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4f130a964b2d_10 s xs = hit check_4f130a964b2d_10.mode ↔
      s = .yes ∧ xs.length = count check_4f130a964b2d_10 ∧ witness check_4f130a964b2d_10.mode ∈ xs :=
  hit_iff check_4f130a964b2d_10 s xs
example : tests check_4f130a964b2d_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第十一条（节选）　出租汽车客运服务企业应具备下列条件：（一）有符合规定的停车场地和经营场所；（二）有适应出租汽车营运调度服务的通讯设施；（三）有相应资质的机务、质检、安全技术管理人员；（四）接受服务的出租汽车数量达到200辆以上；（五）法律法规规定的其他条件。
逐项履行和适用性核对
-/
def check_4f130a964b2d_11 : Rule :=
  ⟨"出租汽车客运服务企业应具备下列条件：", .joint, "有符合规定的停车场地和经营场所", "有适应出租汽车营运调度服务的通讯设施", ["有相应资质的机务、质检、安全技术管理人员",
   "接受服务的出租汽车数量达到200辆以上",
   "法律法规规定的其他条件"]⟩
theorem rule_4f130a964b2d_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4f130a964b2d_11 s xs = hit check_4f130a964b2d_11.mode ↔
      s = .yes ∧ xs.length = count check_4f130a964b2d_11 ∧ witness check_4f130a964b2d_11.mode ∈ xs :=
  hit_iff check_4f130a964b2d_11 s xs
example : tests check_4f130a964b2d_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第十二条（节选）　出租汽车个体经营者应具备下列条件：（一）有取得营运许可的出租汽车；（二）取得从业资格证件；（三）加入一个出租汽车服务企业，并与其签订合同；（四）有独立承担民事责任的能力；（五）法律法规规定的其他条件。
逐项履行和适用性核对
-/
def check_4f130a964b2d_12 : Rule :=
  ⟨"出租汽车个体经营者应具备下列条件：", .joint, "有取得营运许可的出租汽车", "取得从业资格证件", ["加入一个出租汽车服务企业，并与其签订合同",
   "有独立承担民事责任的能力",
   "法律法规规定的其他条件"]⟩
theorem rule_4f130a964b2d_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4f130a964b2d_12 s xs = hit check_4f130a964b2d_12.mode ↔
      s = .yes ∧ xs.length = count check_4f130a964b2d_12 ∧ witness check_4f130a964b2d_12.mode ∈ xs :=
  hit_iff check_4f130a964b2d_12 s xs
example : tests check_4f130a964b2d_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第三十二条（节选）　出租汽车客运经营企业、服务企业应遵守下列规定：（一）与从业人员签订劳动服务合同；（二）建立健全与经营方式相配套的管理制度；（三）受理乘客来信来访和投诉，及时协助管理机构查找被举报车辆，妥善处理相关事项；（四）办理投保承运人责任险、机动车交通事故责任强制保险、不低于十万元的商业第三者责任保险；（五）执行物价部门规定或合同约定的收费标准；（六）使用出租汽车客运专用发票；（七）定期向道路运输管理机构填报车辆管理档案和营运资料，并接受服务质量信誉考核；（八）参加培训。
逐项履行和适用性核对
-/
def check_4f130a964b2d_32 : Rule :=
  ⟨"出租汽车客运经营企业、服务企业应遵守下列规定：", .joint, "与从业人员签订劳动服务合同", "建立健全与经营方式相配套的管理制度", ["受理乘客来信来访和投诉，及时协助管理机构查找被举报车辆，妥善处理相关事项",
   "办理投保承运人责任险、机动车交通事故责任强制保险、不低于十万元的商业第三者责任保险",
   "执行物价部门规定或合同约定的收费标准",
   "使用出租汽车客运专用发票",
   "定期向道路运输管理机构填报车辆管理档案和营运资料，并接受服务质量信誉考核",
   "参加培训"]⟩
theorem rule_4f130a964b2d_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4f130a964b2d_32 s xs = hit check_4f130a964b2d_32.mode ↔
      s = .yes ∧ xs.length = count check_4f130a964b2d_32 ∧ witness check_4f130a964b2d_32.mode ∈ xs :=
  hit_iff check_4f130a964b2d_32 s xs
example : tests check_4f130a964b2d_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第四十条（节选）　鼓励和引导公民、法人和其他组织对正定古城资源实施保护性利用，可依法开展以下活动：（一）开设专题博物馆、传统文化展馆；（二）开办图书馆、美术馆、纪念馆；（三）生产销售传统手工艺品、民俗工艺品和旅游纪念品；（四）组织民间艺术表演和优秀民俗文化展演活动；（五）开展非物质文化遗产研究和文化创意、戏曲文学、影视剧、书画及摄影创作；（六）开展民间工艺品和古玩字画的展示和交易；（七）经营民俗特色客栈、现代与传统饮食、休闲旅游服务；（八）进行其他有利于正定古城保护的活动。
逐项可选行为核对
-/
def check_705e708effef_40 : Rule :=
  ⟨"鼓励和引导公民、法人和其他组织对正定古城资源实施保护性利用，可依法开展以下活动：", .option, "开设专题博物馆、传统文化展馆", "开办图书馆、美术馆、纪念馆", ["生产销售传统手工艺品、民俗工艺品和旅游纪念品",
   "组织民间艺术表演和优秀民俗文化展演活动",
   "开展非物质文化遗产研究和文化创意、戏曲文学、影视剧、书画及摄影创作",
   "开展民间工艺品和古玩字画的展示和交易",
   "经营民俗特色客栈、现代与传统饮食、休闲旅游服务",
   "进行其他有利于正定古城保护的活动"]⟩
theorem rule_705e708effef_40 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_705e708effef_40 s xs = hit check_705e708effef_40.mode ↔
      s = .yes ∧ xs.length = count check_705e708effef_40 ∧ witness check_705e708effef_40.mode ∈ xs :=
  hit_iff check_705e708effef_40 s xs
example : tests check_705e708effef_40 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

end LocalLaw.Supplement
