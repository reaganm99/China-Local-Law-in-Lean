import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第四十六条（节选）　有下列情形之一的，由有关人民政府自然资源主管部门报经原批准用地的人民政府或者有批准权的人民政府批准，可以收回国有土地使用权：（一）为实施城市规划进行旧城区改建以及其他公共利益需要，确需使用土地的；（二）土地出让等有偿使用合同约定的使用期限届满，土地使用者未申请续期或者申请续期未获批准的；（三）因单位撤销、迁移等原因，停止使用原划拨的国有土地的；（四）公路、铁路、机场、矿场等经核准报废的。
择一事由和适用性核对
-/
def check_ee9f3207d4c1_46 : Rule :=
  ⟨"有下列情形之一的，由有关人民政府自然资源主管部门报经原批准用地的人民政府或者有批准权的人民政府批准，可以收回国有土地使用权：", .trigger, "为实施城市规划进行旧城区改建以及其他公共利益需要，确需使用土地的", "土地出让等有偿使用合同约定的使用期限届满，土地使用者未申请续期或者申请续期未获批准的", ["因单位撤销、迁移等原因，停止使用原划拨的国有土地的",
   "公路、铁路、机场、矿场等经核准报废的"]⟩
theorem rule_ee9f3207d4c1_46 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ee9f3207d4c1_46 s xs = hit check_ee9f3207d4c1_46.mode ↔
      s = .yes ∧ xs.length = count check_ee9f3207d4c1_46 ∧ witness check_ee9f3207d4c1_46.mode ∈ xs :=
  hit_iff check_ee9f3207d4c1_46 s xs
example : tests check_ee9f3207d4c1_46 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第三十三条（节选）　有下列情形之一的，评标委员会可以否决相应投标：（一）开标时合格投标人不足三个，没有达到预期的竞争性；（二）所有投标报价都超过标底的上限，招标人无力承受的；（三）所有投标人在实质上都没有响应招标文件要求。
择一事由和适用性核对
-/
def check_8362e02d1fea_33 : Rule :=
  ⟨"有下列情形之一的，评标委员会可以否决相应投标：", .trigger, "开标时合格投标人不足三个，没有达到预期的竞争性", "所有投标报价都超过标底的上限，招标人无力承受的", ["所有投标人在实质上都没有响应招标文件要求"]⟩
theorem rule_8362e02d1fea_33 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8362e02d1fea_33 s xs = hit check_8362e02d1fea_33.mode ↔
      s = .yes ∧ xs.length = count check_8362e02d1fea_33 ∧ witness check_8362e02d1fea_33.mode ∈ xs :=
  hit_iff check_8362e02d1fea_33 s xs
example : tests check_8362e02d1fea_33 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第十条（节选）　公民应当遵守环境卫生管理规范，维护公共环境卫生，合理使用环境卫生设施，自觉遵守下列规定：（一）维护建筑物、构筑物、地面和其他公共设施整洁，不随意涂写、刻画、粘贴、喷涂；（二）牌匾、橱窗、条幅、电子屏标语及商业广告等使用的文字语言规范准确；（三）维护公共场所整洁，不乱发广告、传单；（四）减少吸烟行为，不在禁止吸烟的场所（区域）吸烟；（五）养成爱护环境的行为习惯，不随地吐痰、便溺，不乱扔口香糖、塑料袋、果皮、纸屑等废弃物，不乱倒生活垃圾、污水；（六）爱护公共场所花草树木和绿化设施，不采摘花果、攀折树木、损坏绿地；（七）保持公厕卫生，爱护公厕设施，文明如厕；（八）文明祭祀，不随意在城区道路抛撒、焚烧丧葬祭奠物品。
逐项履行和适用性核对
-/
def check_011995cd4a72_10 : Rule :=
  ⟨"公民应当遵守环境卫生管理规范，维护公共环境卫生，合理使用环境卫生设施，自觉遵守下列规定：", .joint, "维护建筑物、构筑物、地面和其他公共设施整洁，不随意涂写、刻画、粘贴、喷涂", "牌匾、橱窗、条幅、电子屏标语及商业广告等使用的文字语言规范准确", ["维护公共场所整洁，不乱发广告、传单",
   "减少吸烟行为，不在禁止吸烟的场所（区域）吸烟",
   "养成爱护环境的行为习惯，不随地吐痰、便溺，不乱扔口香糖、塑料袋、果皮、纸屑等废弃物，不乱倒生活垃圾、污水",
   "爱护公共场所花草树木和绿化设施，不采摘花果、攀折树木、损坏绿地",
   "保持公厕卫生，爱护公厕设施，文明如厕",
   "文明祭祀，不随意在城区道路抛撒、焚烧丧葬祭奠物品"]⟩
theorem rule_011995cd4a72_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_011995cd4a72_10 s xs = hit check_011995cd4a72_10.mode ↔
      s = .yes ∧ xs.length = count check_011995cd4a72_10 ∧ witness check_011995cd4a72_10.mode ∈ xs :=
  hit_iff check_011995cd4a72_10 s xs
example : tests check_011995cd4a72_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第四十五条（节选）　有关行政部门在依法履行保护消费者合法权益职责时，可以行使下列职权：（一）对当事人涉嫌侵害消费者合法权益的生产、销售活动的场所实施现场检查；（二）向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌侵害消费者合法权益的生产、销售活动有关的情况；（三）要求涉嫌违法当事人限期提供有关证明资料；（四）查阅、复制当事人有关的合同、票据、账簿以及其他有关资料；（五）对涉嫌危害消费者人身、财产安全的商品依法予以查封或者扣押；（六）法律、法规规定的其他职权。
逐项可选行为核对
-/
def check_e832468b6ebf_45 : Rule :=
  ⟨"有关行政部门在依法履行保护消费者合法权益职责时，可以行使下列职权：", .option, "对当事人涉嫌侵害消费者合法权益的生产、销售活动的场所实施现场检查", "向当事人的法定代表人、主要负责人和其他有关人员调查、了解与涉嫌侵害消费者合法权益的生产、销售活动有关的情况", ["要求涉嫌违法当事人限期提供有关证明资料",
   "查阅、复制当事人有关的合同、票据、账簿以及其他有关资料",
   "对涉嫌危害消费者人身、财产安全的商品依法予以查封或者扣押",
   "法律、法规规定的其他职权"]⟩
theorem rule_e832468b6ebf_45 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e832468b6ebf_45 s xs = hit check_e832468b6ebf_45.mode ↔
      s = .yes ∧ xs.length = count check_e832468b6ebf_45 ∧ witness check_e832468b6ebf_45.mode ∈ xs :=
  hit_iff check_e832468b6ebf_45 s xs
example : tests check_e832468b6ebf_45 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第十三条（节选）　道路运输经营者应当建立健全道路运输经营管理制度，并遵守下列规定：（一）履行道路运输安全生产主体责任；（二）依法为其所属道路运输经营车辆向有关交通运输主管部门申领道路运输证件，并随车携带；（三）按照国家规定和标准，对道路运输经营车辆进行定期维护检测，确保车辆技术状况良好、排放符合国家和本省环保标准；（四）按照国家规定和标准，为道路运输经营车辆安装电子标识和卫星定位终端设备，不得擅自移除电子标识、关闭卫星定位终端设备、屏蔽卫星定位终端设备信号；（五）建立和完善各类台账和档案，并按照有关规定向交通运输主管部门如实报送有关资料和信息。
逐项履行和适用性核对
-/
def check_58bf283e4050_13 : Rule :=
  ⟨"道路运输经营者应当建立健全道路运输经营管理制度，并遵守下列规定：", .joint, "履行道路运输安全生产主体责任", "依法为其所属道路运输经营车辆向有关交通运输主管部门申领道路运输证件，并随车携带", ["按照国家规定和标准，对道路运输经营车辆进行定期维护检测，确保车辆技术状况良好、排放符合国家和本省环保标准",
   "按照国家规定和标准，为道路运输经营车辆安装电子标识和卫星定位终端设备，不得擅自移除电子标识、关闭卫星定位终端设备、屏蔽卫星定位终端设备信号",
   "建立和完善各类台账和档案，并按照有关规定向交通运输主管部门如实报送有关资料和信息"]⟩
theorem rule_58bf283e4050_13 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_58bf283e4050_13 s xs = hit check_58bf283e4050_13.mode ↔
      s = .yes ∧ xs.length = count check_58bf283e4050_13 ∧ witness check_58bf283e4050_13.mode ∈ xs :=
  hit_iff check_58bf283e4050_13 s xs
example : tests check_58bf283e4050_13 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第四十六条（节选）　县级人民政府市场监督管理部门对小作坊、小餐饮、小摊点履行食品安全监督管理职责时，有权采取下列措施：（一）进入生产经营场所实施现场检查；（二）对生产经营的食品进行抽样检验；（三）查阅、复制有关合同、票据、账簿以及其他有关资料；（四）依法查封、扣押有证据证明不符合食品安全标准或者有证据证明存在安全隐患的食品，违法使用的食品原料、食品添加剂与食品相关产品；（五）依法查封违法从事食品生产经营活动的场所。
逐项可选行为核对
-/
def check_aa22771d1c87_46 : Rule :=
  ⟨"县级人民政府市场监督管理部门对小作坊、小餐饮、小摊点履行食品安全监督管理职责时，有权采取下列措施：", .option, "进入生产经营场所实施现场检查", "对生产经营的食品进行抽样检验", ["查阅、复制有关合同、票据、账簿以及其他有关资料",
   "依法查封、扣押有证据证明不符合食品安全标准或者有证据证明存在安全隐患的食品，违法使用的食品原料、食品添加剂与食品相关产品",
   "依法查封违法从事食品生产经营活动的场所"]⟩
theorem rule_aa22771d1c87_46 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_aa22771d1c87_46 s xs = hit check_aa22771d1c87_46.mode ↔
      s = .yes ∧ xs.length = count check_aa22771d1c87_46 ∧ witness check_aa22771d1c87_46.mode ∈ xs :=
  hit_iff check_aa22771d1c87_46 s xs
example : tests check_aa22771d1c87_46 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

end LocalLaw.Supplement
