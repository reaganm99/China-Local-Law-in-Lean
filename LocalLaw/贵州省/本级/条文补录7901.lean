import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第四十三条（节选）　经人民调解委员会调解达成协议，有下列情形之一的，应当制作调解协议书：（一）当事人要求制作调解协议书的；（二）有给付内容且不能即时履行完毕的；（三）调解重大、疑难、复杂纠纷的；（四）人民调解委员会认为应当制作调解协议书的其他情形。
择一事由和适用性核对
-/
def check_b073536c1d8f_43 : Rule :=
  ⟨"经人民调解委员会调解达成协议，有下列情形之一的，应当制作调解协议书：", .trigger, "当事人要求制作调解协议书的", "有给付内容且不能即时履行完毕的", ["调解重大、疑难、复杂纠纷的",
   "人民调解委员会认为应当制作调解协议书的其他情形"]⟩
theorem rule_b073536c1d8f_43 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b073536c1d8f_43 s xs = hit check_b073536c1d8f_43.mode ↔
      s = .yes ∧ xs.length = count check_b073536c1d8f_43 ∧ witness check_b073536c1d8f_43.mode ∈ xs :=
  hit_iff check_b073536c1d8f_43 s xs
example : tests check_b073536c1d8f_43 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第十四条（节选）　经营者进行有奖销售不得存在下列情形：（一）所设奖的种类、兑奖条件、奖金金额或者奖品等有奖销售信息不明确，影响兑奖；（二）有奖销售活动开始后，无正当理由变更所设奖的种类、兑奖条件、奖金金额或者奖品等有奖销售信息；（三）采用谎称有奖或者故意让内定人员中奖等欺骗方式进行有奖销售；（四）抽奖式的有奖销售，最高奖的金额超过五万元。
逐项禁止与行为发生核对
-/
def check_023d3308a771_14 : Rule :=
  ⟨"经营者进行有奖销售不得存在下列情形：", .ban, "所设奖的种类、兑奖条件、奖金金额或者奖品等有奖销售信息不明确，影响兑奖", "有奖销售活动开始后，无正当理由变更所设奖的种类、兑奖条件、奖金金额或者奖品等有奖销售信息", ["采用谎称有奖或者故意让内定人员中奖等欺骗方式进行有奖销售",
   "抽奖式的有奖销售，最高奖的金额超过五万元"]⟩
theorem rule_023d3308a771_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_023d3308a771_14 s xs = hit check_023d3308a771_14.mode ↔
      s = .yes ∧ xs.length = count check_023d3308a771_14 ∧ witness check_023d3308a771_14.mode ∈ xs :=
  hit_iff check_023d3308a771_14 s xs
example : tests check_023d3308a771_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第四十七条（节选）　县级以上人民政府城乡规划主管部门对城乡规划的实施情况进行监督检查，有权采取以下措施：（一）进入被检查单位的工作场所进行检查；（二）要求被检查的单位和人员提供与监督检查事项有关的文件、资料及其他材料，并进行查阅或者复制；（三）要求被检查的单位和人员就监督事项涉及的问题作出解释和说明；（四）责令被检查的单位和人员停止违反法律、法规的行为；（五）法律、法规规定的其他措施。
逐项可选行为核对
-/
def check_92bb440979f4_47 : Rule :=
  ⟨"县级以上人民政府城乡规划主管部门对城乡规划的实施情况进行监督检查，有权采取以下措施：", .option, "进入被检查单位的工作场所进行检查", "要求被检查的单位和人员提供与监督检查事项有关的文件、资料及其他材料，并进行查阅或者复制", ["要求被检查的单位和人员就监督事项涉及的问题作出解释和说明",
   "责令被检查的单位和人员停止违反法律、法规的行为",
   "法律、法规规定的其他措施"]⟩
theorem rule_92bb440979f4_47 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_92bb440979f4_47 s xs = hit check_92bb440979f4_47.mode ↔
      s = .yes ∧ xs.length = count check_92bb440979f4_47 ∧ witness check_92bb440979f4_47.mode ∈ xs :=
  hit_iff check_92bb440979f4_47 s xs
example : tests check_92bb440979f4_47 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第十条（节选）　慈善组织应当依照法律、法规和章程的规定开展慈善活动，遵守下列规定：（一）建立健全内部治理结构，明确决策、执行、监督等方面的职责权限；（二）执行国家统一的会计制度，依法进行会计核算，建立健全会计监督制度，并接受政府有关部门的监督管理；（三）建立健全公开募捐、定向募捐制度，严格募捐程序，不得欺骗、诱导、强迫募捐对象捐赠；（四）建立健全慈善捐赠制度，依法签订并履行捐赠协议；（五）建立健全捐赠财产接受、保值增值、专项基金管理、关联交易、重大投资理财、慈善信托管理、费用支出和管理、捐赠物资管理、固定资产管理、剩余资产处置等财产管理使用制度，加强财产管理；（六）建立健全项目管理制度，对慈善项目实施情况进行跟踪监督和绩效评估；（七）建立健全档案管理制度，开展慈善项目、专项基金档案等资料的收集、整理、归档、保管和利用工作；（八）建立健全信息公开制度，明确信息公开的范围、程序、时限、方式和责任，并依法向社会公开；（九）每年定期向登记的民政部门报送上一年度工作报告和财务会计报告；（十）法律、法规和章程规定的其他事项。
逐项履行和适用性核对
-/
def check_d6c709412b76_10 : Rule :=
  ⟨"慈善组织应当依照法律、法规和章程的规定开展慈善活动，遵守下列规定：", .joint, "建立健全内部治理结构，明确决策、执行、监督等方面的职责权限", "执行国家统一的会计制度，依法进行会计核算，建立健全会计监督制度，并接受政府有关部门的监督管理", ["建立健全公开募捐、定向募捐制度，严格募捐程序，不得欺骗、诱导、强迫募捐对象捐赠",
   "建立健全慈善捐赠制度，依法签订并履行捐赠协议",
   "建立健全捐赠财产接受、保值增值、专项基金管理、关联交易、重大投资理财、慈善信托管理、费用支出和管理、捐赠物资管理、固定资产管理、剩余资产处置等财产管理使用制度，加强财产管理",
   "建立健全项目管理制度，对慈善项目实施情况进行跟踪监督和绩效评估",
   "建立健全档案管理制度，开展慈善项目、专项基金档案等资料的收集、整理、归档、保管和利用工作",
   "建立健全信息公开制度，明确信息公开的范围、程序、时限、方式和责任，并依法向社会公开",
   "每年定期向登记的民政部门报送上一年度工作报告和财务会计报告",
   "法律、法规和章程规定的其他事项"]⟩
theorem rule_d6c709412b76_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d6c709412b76_10 s xs = hit check_d6c709412b76_10.mode ↔
      s = .yes ∧ xs.length = count check_d6c709412b76_10 ∧ witness check_d6c709412b76_10.mode ∈ xs :=
  hit_iff check_d6c709412b76_10 s xs
example : tests check_d6c709412b76_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第十五条（节选）　公民应当文明出行，自觉遵守下列规定：（一）乘坐公共交通工具文明等候，自觉排队，主动为老、幼、病、残、孕乘客让座；（二）按照道路交通安全管理规定驾驶车辆，停放车辆规范有序，服从管理；（三）行人应当在人行道内行走，没有人行道的靠道路右侧行走，不随意横穿道路、跨越道路隔离设施；（四）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_0b7bbd2bd614_15 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列规定：", .joint, "乘坐公共交通工具文明等候，自觉排队，主动为老、幼、病、残、孕乘客让座", "按照道路交通安全管理规定驾驶车辆，停放车辆规范有序，服从管理", ["行人应当在人行道内行走，没有人行道的靠道路右侧行走，不随意横穿道路、跨越道路隔离设施",
   "法律、法规的其他规定"]⟩
theorem rule_0b7bbd2bd614_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0b7bbd2bd614_15 s xs = hit check_0b7bbd2bd614_15.mode ↔
      s = .yes ∧ xs.length = count check_0b7bbd2bd614_15 ∧ witness check_0b7bbd2bd614_15.mode ∈ xs :=
  hit_iff check_0b7bbd2bd614_15 s xs
example : tests check_0b7bbd2bd614_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第十六条（节选）　公民应当文明旅游，自觉遵守下列规定：（一）遵守旅游管理规定，尊重当地风俗习惯和宗教信仰；（二）服从景区景点引导、管理，不从事危及他人以及自身人身财产安全的活动；（三）爱护公共环境卫生，保护生态环境，不破坏、毁损公共设施和文物古迹、风景名胜等旅游资源；（四）不向旅游从业人员提出不合理要求；（五）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_0b7bbd2bd614_16 : Rule :=
  ⟨"公民应当文明旅游，自觉遵守下列规定：", .joint, "遵守旅游管理规定，尊重当地风俗习惯和宗教信仰", "服从景区景点引导、管理，不从事危及他人以及自身人身财产安全的活动", ["爱护公共环境卫生，保护生态环境，不破坏、毁损公共设施和文物古迹、风景名胜等旅游资源",
   "不向旅游从业人员提出不合理要求",
   "法律、法规的其他规定"]⟩
theorem rule_0b7bbd2bd614_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0b7bbd2bd614_16 s xs = hit check_0b7bbd2bd614_16.mode ↔
      s = .yes ∧ xs.length = count check_0b7bbd2bd614_16 ∧ witness check_0b7bbd2bd614_16.mode ∈ xs :=
  hit_iff check_0b7bbd2bd614_16 s xs
example : tests check_0b7bbd2bd614_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第二十三条（节选）　拍卖企业拍卖文物前，应当报省人民政府文物行政主管部门审核，并提供下列材料：（一）拟拍卖文物的名称；（二）拟拍卖文物的图录；（三）拟拍卖文物的来源说明；（四）委托人姓名或者名称、住所及有效身份证件号码或者有效证照号码。
逐项履行和适用性核对
-/
def check_75e862d2e613_23 : Rule :=
  ⟨"拍卖企业拍卖文物前，应当报省人民政府文物行政主管部门审核，并提供下列材料：", .joint, "拟拍卖文物的名称", "拟拍卖文物的图录", ["拟拍卖文物的来源说明",
   "委托人姓名或者名称、住所及有效身份证件号码或者有效证照号码"]⟩
theorem rule_75e862d2e613_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_75e862d2e613_23 s xs = hit check_75e862d2e613_23.mode ↔
      s = .yes ∧ xs.length = count check_75e862d2e613_23 ∧ witness check_75e862d2e613_23.mode ∈ xs :=
  hit_iff check_75e862d2e613_23 s xs
example : tests check_75e862d2e613_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第五十一条（节选）　旅游者在旅游活动中享有下列权利：（一）自主选择旅游经营者、旅游服务方式和旅游服务项目，拒绝强制交易；（二）了解旅游服务的项目、内容、标准、费用等真实情况；（三）按照合同约定获得质价相符的旅游服务；（四）人格尊严、民族风俗习惯、宗教信仰、个人隐私受到尊重，人身自由不受侵犯；（五）人身、财产安全受到侵害的，有权依法获得赔偿；（六）人身、财产安全遇到危险时，有权请求救助和保护；（七）法律、法规规定的其他权利。
逐项权利行使核对
-/
def check_c368abf7ef45_51 : Rule :=
  ⟨"旅游者在旅游活动中享有下列权利：", .right, "自主选择旅游经营者、旅游服务方式和旅游服务项目，拒绝强制交易", "了解旅游服务的项目、内容、标准、费用等真实情况", ["按照合同约定获得质价相符的旅游服务",
   "人格尊严、民族风俗习惯、宗教信仰、个人隐私受到尊重，人身自由不受侵犯",
   "人身、财产安全受到侵害的，有权依法获得赔偿",
   "人身、财产安全遇到危险时，有权请求救助和保护",
   "法律、法规规定的其他权利"]⟩
theorem rule_c368abf7ef45_51 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c368abf7ef45_51 s xs = hit check_c368abf7ef45_51.mode ↔
      s = .yes ∧ xs.length = count check_c368abf7ef45_51 ∧ witness check_c368abf7ef45_51.mode ∈ xs :=
  hit_iff check_c368abf7ef45_51 s xs
example : tests check_c368abf7ef45_51 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第三十九条（节选）　水行政监督检查人员依法履行监督检查职责时，有权采取下列措施：（一）要求被检查单位或者个人提供有关文件、证照、资料；（二）要求被检查单位或者个人就预防和治理水土流失的有关情况作出说明；（三）进入现场进行调查、取证。
逐项可选行为核对
-/
def check_3fbbf88a4ed3_39 : Rule :=
  ⟨"水行政监督检查人员依法履行监督检查职责时，有权采取下列措施：", .option, "要求被检查单位或者个人提供有关文件、证照、资料", "要求被检查单位或者个人就预防和治理水土流失的有关情况作出说明", ["进入现场进行调查、取证"]⟩
theorem rule_3fbbf88a4ed3_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3fbbf88a4ed3_39 s xs = hit check_3fbbf88a4ed3_39.mode ↔
      s = .yes ∧ xs.length = count check_3fbbf88a4ed3_39 ∧ witness check_3fbbf88a4ed3_39.mode ∈ xs :=
  hit_iff check_3fbbf88a4ed3_39 s xs
example : tests check_3fbbf88a4ed3_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第十九条（节选）　禁止下列破坏湿地及其生态功能的行为：（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；（二）擅自填埋自然湿地，擅自采砂、采矿、取土；（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、抛撒、遗撒固体废物；（四）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投饵等污染湿地的种植养殖行为；（五）其他破坏湿地及其生态功能的行为。
逐项禁止与行为发生核对
-/
def check_e9596a42e5c3_19 : Rule :=
  ⟨"禁止下列破坏湿地及其生态功能的行为：", .ban, "开（围）垦、排干自然湿地，永久性截断自然湿地水源", "擅自填埋自然湿地，擅自采砂、采矿、取土", ["排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、抛撒、遗撒固体废物",
   "过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞，过度施肥、投药、投饵等污染湿地的种植养殖行为",
   "其他破坏湿地及其生态功能的行为"]⟩
theorem rule_e9596a42e5c3_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e9596a42e5c3_19 s xs = hit check_e9596a42e5c3_19.mode ↔
      s = .yes ∧ xs.length = count check_e9596a42e5c3_19 ∧ witness check_e9596a42e5c3_19.mode ∈ xs :=
  hit_iff check_e9596a42e5c3_19 s xs
example : tests check_e9596a42e5c3_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第十四条（节选）　生产涉及生活饮用水卫生安全的产品，应当向省人民政府卫生行政部门申领产品卫生许可证，并提供下列材料：（一）申请表；（二）产品材料和配方；（三）生产工艺及简图；（四）产品质量标准；（五）具备法定资质的检验机构出具的检验报告；（六）产品设计包装；（七）产品说明书；（八）产品中与水接触材料的卫生安全合格证明；（九）完整产品样品。
逐项履行和适用性核对
-/
def check_801b24a25628_14 : Rule :=
  ⟨"生产涉及生活饮用水卫生安全的产品，应当向省人民政府卫生行政部门申领产品卫生许可证，并提供下列材料：", .joint, "申请表", "产品材料和配方", ["生产工艺及简图",
   "产品质量标准",
   "具备法定资质的检验机构出具的检验报告",
   "产品设计包装",
   "产品说明书",
   "产品中与水接触材料的卫生安全合格证明",
   "完整产品样品"]⟩
theorem rule_801b24a25628_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_801b24a25628_14 s xs = hit check_801b24a25628_14.mode ↔
      s = .yes ∧ xs.length = count check_801b24a25628_14 ∧ witness check_801b24a25628_14.mode ∈ xs :=
  hit_iff check_801b24a25628_14 s xs
example : tests check_801b24a25628_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
