import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第三十六条（节选）　体育健身活动场所管理单位应当保障健身者的人身安全，并遵守下列规定：（一）有健全的安全和管理制度；（二）有健全的服务规范；（三）使用的设施、设备和器材符合国家规定；（四）在醒目位置标明设施、设备的使用方法、注意事项及危险提示，并按照国家标准要求设置公共信息图形符号；（五）国家和自治区的其他规定。
逐项履行和适用性核对
-/
def check_1ed447b22618_36 : Rule :=
  ⟨"体育健身活动场所管理单位应当保障健身者的人身安全，并遵守下列规定：", .joint, "有健全的安全和管理制度", "有健全的服务规范", ["使用的设施、设备和器材符合国家规定",
   "在醒目位置标明设施、设备的使用方法、注意事项及危险提示，并按照国家标准要求设置公共信息图形符号",
   "国家和自治区的其他规定"]⟩
theorem rule_1ed447b22618_36 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1ed447b22618_36 s xs = hit check_1ed447b22618_36.mode ↔
      s = .yes ∧ xs.length = count check_1ed447b22618_36 ∧ witness check_1ed447b22618_36.mode ∈ xs :=
  hit_iff check_1ed447b22618_36 s xs
example : tests check_1ed447b22618_36 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第三十九条（节选）　规范性文件不存在本条例第二十四条规定的情形，但是有下列情形之一的，备案审查工作机构应当提醒制定机关在实施和修改规范性文件时予以注意：（一）引用的法律、法规已经修改或者废止；（二）条文序号错误；（三）规定的事项不明确；（四）可能造成理解歧义、执行不当等问题；（五）其他可能影响规范性文件适用的情形。
择一事由和适用性核对
-/
def check_db7642a8880c_39 : Rule :=
  ⟨"规范性文件不存在本条例第二十四条规定的情形，但是有下列情形之一的，备案审查工作机构应当提醒制定机关在实施和修改规范性文件时予以注意：", .trigger, "引用的法律、法规已经修改或者废止", "条文序号错误", ["规定的事项不明确",
   "可能造成理解歧义、执行不当等问题",
   "其他可能影响规范性文件适用的情形"]⟩
theorem rule_db7642a8880c_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_db7642a8880c_39 s xs = hit check_db7642a8880c_39.mode ↔
      s = .yes ∧ xs.length = count check_db7642a8880c_39 ∧ witness check_db7642a8880c_39.mode ∈ xs :=
  hit_iff check_db7642a8880c_39 s xs
example : tests check_db7642a8880c_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第十四条（节选）　地方金融组织应当依法开展经营，不得从事下列活动：（一）伪造、变造、转让、出租、出借许可证件或者批准文件；（二）设置违反公平原则的交易条件；（三）利用关联交易或者内部交易向股东和其他关系人进行利益输送；（四）进行虚假宣传、欺诈、内幕交易、操纵市场等违法活动。
逐项禁止与行为发生核对
-/
def check_a9879d8c88d0_14 : Rule :=
  ⟨"地方金融组织应当依法开展经营，不得从事下列活动：", .ban, "伪造、变造、转让、出租、出借许可证件或者批准文件", "设置违反公平原则的交易条件", ["利用关联交易或者内部交易向股东和其他关系人进行利益输送",
   "进行虚假宣传、欺诈、内幕交易、操纵市场等违法活动"]⟩
theorem rule_a9879d8c88d0_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a9879d8c88d0_14 s xs = hit check_a9879d8c88d0_14.mode ↔
      s = .yes ∧ xs.length = count check_a9879d8c88d0_14 ∧ witness check_a9879d8c88d0_14.mode ∈ xs :=
  hit_iff check_a9879d8c88d0_14 s xs
example : tests check_a9879d8c88d0_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第二十一条（节选）　筹备设立宗教活动场所应当由宗教团体向拟设立的宗教活动场所所在地旗县级人民政府宗教事务部门提出申请，填写《宗教活动场所筹备设立申请表》，并提交下列材料：（一）拟设立地信教公民的有关情况说明；（二）拟主持宗教活动的宗教教职人员或者符合本宗教规定的其他人员的基本情况及户籍、居民身份和教职身份证明；（三）拟成立的筹备组织成员的基本情况、户籍和居民身份证明，属宗教教职人员的还应当提供教职身份证明；（四）必要的资金证明和资金来源合法情况说明；（五）拟设立地点和拟设立场所的可行性说明；（六）依法需要提供的其他有关材料。
逐项履行和适用性核对
-/
def check_2e018201071f_21 : Rule :=
  ⟨"筹备设立宗教活动场所应当由宗教团体向拟设立的宗教活动场所所在地旗县级人民政府宗教事务部门提出申请，填写《宗教活动场所筹备设立申请表》，并提交下列材料：", .joint, "拟设立地信教公民的有关情况说明", "拟主持宗教活动的宗教教职人员或者符合本宗教规定的其他人员的基本情况及户籍、居民身份和教职身份证明", ["拟成立的筹备组织成员的基本情况、户籍和居民身份证明，属宗教教职人员的还应当提供教职身份证明",
   "必要的资金证明和资金来源合法情况说明",
   "拟设立地点和拟设立场所的可行性说明",
   "依法需要提供的其他有关材料"]⟩
theorem rule_2e018201071f_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2e018201071f_21 s xs = hit check_2e018201071f_21.mode ↔
      s = .yes ∧ xs.length = count check_2e018201071f_21 ∧ witness check_2e018201071f_21.mode ∈ xs :=
  hit_iff check_2e018201071f_21 s xs
example : tests check_2e018201071f_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第十六条（节选）　申请电动自行车登记，应当交验电动自行车，并提交下列材料：（一）电动自行车所有人的身份证明；（二）购车凭证或者其他合法来源凭证；（三）电动自行车整车出厂合格证明或者进口凭证。
逐项履行和适用性核对
-/
def check_9139632c2e46_16 : Rule :=
  ⟨"申请电动自行车登记，应当交验电动自行车，并提交下列材料：", .joint, "电动自行车所有人的身份证明", "购车凭证或者其他合法来源凭证", ["电动自行车整车出厂合格证明或者进口凭证"]⟩
theorem rule_9139632c2e46_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9139632c2e46_16 s xs = hit check_9139632c2e46_16.mode ↔
      s = .yes ∧ xs.length = count check_9139632c2e46_16 ∧ witness check_9139632c2e46_16.mode ∈ xs :=
  hit_iff check_9139632c2e46_16 s xs
example : tests check_9139632c2e46_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第三十八条（节选）　旗县级以上人民政府食品安全监督管理部门在对食品小作坊、小餐饮店、小食杂店和食品摊贩履行食品安全监督管理职责时，有权采取下列措施：（一）进入生产经营场所实施现场检查；（二）对生产经营的食品进行抽样检验；（三）查阅、复制有关合同、票据、账簿以及其他有关资料；（四）查封、扣押有证据证明不符合食品安全标准或者有证据证明存在安全隐患以及用于违法生产经营的食品、食品添加剂、食品相关产品；（五）查封违法从事生产经营活动的场所。
逐项可选行为核对
-/
def check_0c1b0e5c5225_38 : Rule :=
  ⟨"旗县级以上人民政府食品安全监督管理部门在对食品小作坊、小餐饮店、小食杂店和食品摊贩履行食品安全监督管理职责时，有权采取下列措施：", .option, "进入生产经营场所实施现场检查", "对生产经营的食品进行抽样检验", ["查阅、复制有关合同、票据、账簿以及其他有关资料",
   "查封、扣押有证据证明不符合食品安全标准或者有证据证明存在安全隐患以及用于违法生产经营的食品、食品添加剂、食品相关产品",
   "查封违法从事生产经营活动的场所"]⟩
theorem rule_0c1b0e5c5225_38 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0c1b0e5c5225_38 s xs = hit check_0c1b0e5c5225_38.mode ↔
      s = .yes ∧ xs.length = count check_0c1b0e5c5225_38 ∧ witness check_0c1b0e5c5225_38.mode ∈ xs :=
  hit_iff check_0c1b0e5c5225_38 s xs
example : tests check_0c1b0e5c5225_38 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

end LocalLaw.Supplement
