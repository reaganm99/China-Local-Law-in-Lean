import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第十八条（节选）　从事职业介绍服务，应当向县级人民政府人力资源社会保障部门申请取得行政许可，并具备下列条件：（一）有营业执照；（二）有章程和管理制度；（三）有与其业务范围和规模相适应的固定场所、设施、专职工作人员。
逐项履行和适用性核对
-/
def check_06004adb6b71_18 : Rule :=
  ⟨"从事职业介绍服务，应当向县级人民政府人力资源社会保障部门申请取得行政许可，并具备下列条件：", .joint, "有营业执照", "有章程和管理制度", ["有与其业务范围和规模相适应的固定场所、设施、专职工作人员"]⟩
theorem rule_06004adb6b71_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_06004adb6b71_18 s xs = hit check_06004adb6b71_18.mode ↔
      s = .yes ∧ xs.length = count check_06004adb6b71_18 ∧ witness check_06004adb6b71_18.mode ∈ xs :=
  hit_iff check_06004adb6b71_18 s xs
example : tests check_06004adb6b71_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第二十九条（节选）　县级以上人民政府农业农村、林业、卫生健康等行政主管部门对外来物种进行监督检查，可以依法行使下列职权：（一）进入生产经营场所或者其他有关场所进行检查；（二）询问被检查人，并要求其提供与外来物种有关的证明材料或者其他资料；（三）查阅或者复制与外来物种有关的档案、账册等资料；（四）责令停止违法行为；（五）对擅自引入、生产经营的外来物种进行查封、扣押。
逐项可选行为核对
-/
def check_a23e6517915b_29 : Rule :=
  ⟨"县级以上人民政府农业农村、林业、卫生健康等行政主管部门对外来物种进行监督检查，可以依法行使下列职权：", .option, "进入生产经营场所或者其他有关场所进行检查", "询问被检查人，并要求其提供与外来物种有关的证明材料或者其他资料", ["查阅或者复制与外来物种有关的档案、账册等资料",
   "责令停止违法行为",
   "对擅自引入、生产经营的外来物种进行查封、扣押"]⟩
theorem rule_a23e6517915b_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a23e6517915b_29 s xs = hit check_a23e6517915b_29.mode ↔
      s = .yes ∧ xs.length = count check_a23e6517915b_29 ∧ witness check_a23e6517915b_29.mode ∈ xs :=
  hit_iff check_a23e6517915b_29 s xs
example : tests check_a23e6517915b_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第十二条（节选）　台湾同胞投资，享受下列优惠政策:（一）比照适用外商投资的优惠政策；（二）国家促进中部地区发展的优惠政策；（三）国家和本省支持企业、产业发展的相关优惠政策；（四）国家和本省规定的其他鼓励台湾同胞投资的优惠政策。
逐项权利行使核对
-/
def check_48b801e6f720_12 : Rule :=
  ⟨"台湾同胞投资，享受下列优惠政策:", .right, "比照适用外商投资的优惠政策", "国家促进中部地区发展的优惠政策", ["国家和本省支持企业、产业发展的相关优惠政策",
   "国家和本省规定的其他鼓励台湾同胞投资的优惠政策"]⟩
theorem rule_48b801e6f720_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_48b801e6f720_12 s xs = hit check_48b801e6f720_12.mode ↔
      s = .yes ∧ xs.length = count check_48b801e6f720_12 ∧ witness check_48b801e6f720_12.mode ∈ xs :=
  hit_iff check_48b801e6f720_12 s xs
example : tests check_48b801e6f720_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第五十条（节选）　履行市场监督管理职能的部门和其他有关行政部门在依法履行保护消费者合法权益的职责时，可以行使下列职权：（一）对涉嫌侵害消费者合法权益的生产、销售活动的场所实施现场检查；（二）向有关人员调查、了解与涉嫌侵害消费者合法权益的生产、销售活动有关的情况；（三）要求涉嫌违法当事人限期提供有关材料；（四）查阅、复制与涉嫌违法行为有关的合同、票据、账簿以及其他有关材料；（五）依法查封或者扣押有证据证明危害消费者人身、财产安全的商品；（六）法律、法规规定的其他职权。
逐项可选行为核对
-/
def check_9719d3949c56_50 : Rule :=
  ⟨"履行市场监督管理职能的部门和其他有关行政部门在依法履行保护消费者合法权益的职责时，可以行使下列职权：", .option, "对涉嫌侵害消费者合法权益的生产、销售活动的场所实施现场检查", "向有关人员调查、了解与涉嫌侵害消费者合法权益的生产、销售活动有关的情况", ["要求涉嫌违法当事人限期提供有关材料",
   "查阅、复制与涉嫌违法行为有关的合同、票据、账簿以及其他有关材料",
   "依法查封或者扣押有证据证明危害消费者人身、财产安全的商品",
   "法律、法规规定的其他职权"]⟩
theorem rule_9719d3949c56_50 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9719d3949c56_50 s xs = hit check_9719d3949c56_50.mode ↔
      s = .yes ∧ xs.length = count check_9719d3949c56_50 ∧ witness check_9719d3949c56_50.mode ∈ xs :=
  hit_iff check_9719d3949c56_50 s xs
example : tests check_9719d3949c56_50 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第九条（节选）　价格鉴证人员有下列情形之一的应当回避：（一）是本案当事人或者当事人的近亲属；（二）本人或者其近亲属与本案有利害关系；（三）其他可能影响公正鉴证的情形。
择一事由和适用性核对
-/
def check_1e5077812212_9 : Rule :=
  ⟨"价格鉴证人员有下列情形之一的应当回避：", .trigger, "是本案当事人或者当事人的近亲属", "本人或者其近亲属与本案有利害关系", ["其他可能影响公正鉴证的情形"]⟩
theorem rule_1e5077812212_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1e5077812212_9 s xs = hit check_1e5077812212_9.mode ↔
      s = .yes ∧ xs.length = count check_1e5077812212_9 ∧ witness check_1e5077812212_9.mode ∈ xs :=
  hit_iff check_1e5077812212_9 s xs
example : tests check_1e5077812212_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《湖南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd248eb052e3
原文节选
第二十六条（节选）　化解矛盾纠纷，可以通过下列途径进行：（一）和解；（二）调解；（三）行政裁决；（四）行政复议；（五）仲裁；（六）诉讼；（七）其他合法途径。
逐项可选行为核对
-/
def check_5972eb4140d5_26 : Rule :=
  ⟨"化解矛盾纠纷，可以通过下列途径进行：", .option, "和解", "调解", ["行政裁决",
   "行政复议",
   "仲裁",
   "诉讼",
   "其他合法途径"]⟩
theorem rule_5972eb4140d5_26 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5972eb4140d5_26 s xs = hit check_5972eb4140d5_26.mode ↔
      s = .yes ∧ xs.length = count check_5972eb4140d5_26 ∧ witness check_5972eb4140d5_26.mode ∈ xs :=
  hit_iff check_5972eb4140d5_26 s xs
example : tests check_5972eb4140d5_26 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第三十四条（节选）　展览会、展示会、博览会、交易会等展会活动的主办方、承办方应当依法履行知识产权保护义务，并遵守下列规定：（一）督促参展方对参展项目进行知识产权风险排查，并要求参展方作出参展项目不侵犯他人知识产权的承诺；（二）公开知识产权投诉受理、处置的程序和规则；（三）公开涉嫌侵犯知识产权参展产品的处理措施和申诉规则；（四）完整保存展会的知识产权纠纷信息与档案资料，配合行政机关开展调查、处理。
逐项履行和适用性核对
-/
def check_e35dfb48d30c_34 : Rule :=
  ⟨"展览会、展示会、博览会、交易会等展会活动的主办方、承办方应当依法履行知识产权保护义务，并遵守下列规定：", .joint, "督促参展方对参展项目进行知识产权风险排查，并要求参展方作出参展项目不侵犯他人知识产权的承诺", "公开知识产权投诉受理、处置的程序和规则", ["公开涉嫌侵犯知识产权参展产品的处理措施和申诉规则",
   "完整保存展会的知识产权纠纷信息与档案资料，配合行政机关开展调查、处理"]⟩
theorem rule_e35dfb48d30c_34 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e35dfb48d30c_34 s xs = hit check_e35dfb48d30c_34.mode ↔
      s = .yes ∧ xs.length = count check_e35dfb48d30c_34 ∧ witness check_e35dfb48d30c_34.mode ∈ xs :=
  hit_iff check_e35dfb48d30c_34 s xs
example : tests check_e35dfb48d30c_34 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《湖南省网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017dea2a41241fc9
原文节选
第二十八条（节选）　实施数据收集、存储、加工、使用、提供、交易、公开等活动，有关单位和个人应当落实数据安全保护责任，采取必要措施确保数据安全，不得实施以下行为：（一）窃取或者以其他非法方式获取数据；（二）泄露或者篡改收集、存储的个人数据；（三）未经相关权利人同意，向他人出售或者提供个人数据；（四）违反法律、行政法规或者约定的其他数据活动。
逐项禁止与行为发生核对
-/
def check_b68416f482f4_28 : Rule :=
  ⟨"实施数据收集、存储、加工、使用、提供、交易、公开等活动，有关单位和个人应当落实数据安全保护责任，采取必要措施确保数据安全，不得实施以下行为：", .ban, "窃取或者以其他非法方式获取数据", "泄露或者篡改收集、存储的个人数据", ["未经相关权利人同意，向他人出售或者提供个人数据",
   "违反法律、行政法规或者约定的其他数据活动"]⟩
theorem rule_b68416f482f4_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b68416f482f4_28 s xs = hit check_b68416f482f4_28.mode ↔
      s = .yes ∧ xs.length = count check_b68416f482f4_28 ∧ witness check_b68416f482f4_28.mode ∈ xs :=
  hit_iff check_b68416f482f4_28 s xs
example : tests check_b68416f482f4_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第八条（节选）　设立小作坊应当向所在地县级人民政府市场监督管理部门申请食品生产加工小作坊许可证，并提供下列材料：（一）申请书；（二）食品生产设备布局图和食品生产工艺流程图；（三）食品生产主要设备设施清单；（四）专职或者兼职的食品安全专业技术人员、食品安全管理人员信息和食品安全管理制度。
逐项履行和适用性核对
-/
def check_8f5076f2d086_8 : Rule :=
  ⟨"设立小作坊应当向所在地县级人民政府市场监督管理部门申请食品生产加工小作坊许可证，并提供下列材料：", .joint, "申请书", "食品生产设备布局图和食品生产工艺流程图", ["食品生产主要设备设施清单",
   "专职或者兼职的食品安全专业技术人员、食品安全管理人员信息和食品安全管理制度"]⟩
theorem rule_8f5076f2d086_8 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8f5076f2d086_8 s xs = hit check_8f5076f2d086_8.mode ↔
      s = .yes ∧ xs.length = count check_8f5076f2d086_8 ∧ witness check_8f5076f2d086_8.mode ∈ xs :=
  hit_iff check_8f5076f2d086_8 s xs
example : tests check_8f5076f2d086_8 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第十七条（节选）　开办小餐饮应当向所在地县级人民政府市场监督管理部门申请食品小经营许可证，并提供下列材料：（一）申请书；（二）主体资格证明文件；（三）与食品经营相适应的主要设备设施、经营布局、操作流程等文件；（四）食品安全管理制度目录清单。
逐项履行和适用性核对
-/
def check_8f5076f2d086_17 : Rule :=
  ⟨"开办小餐饮应当向所在地县级人民政府市场监督管理部门申请食品小经营许可证，并提供下列材料：", .joint, "申请书", "主体资格证明文件", ["与食品经营相适应的主要设备设施、经营布局、操作流程等文件",
   "食品安全管理制度目录清单"]⟩
theorem rule_8f5076f2d086_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8f5076f2d086_17 s xs = hit check_8f5076f2d086_17.mode ↔
      s = .yes ∧ xs.length = count check_8f5076f2d086_17 ∧ witness check_8f5076f2d086_17.mode ∈ xs :=
  hit_iff check_8f5076f2d086_17 s xs
example : tests check_8f5076f2d086_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
