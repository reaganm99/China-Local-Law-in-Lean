import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第三十五条（节选）　华侨合法权益受到侵害或者发生争议的，可以向县级以上人民政府侨务部门和有关部门投诉，也可以通过下列途径解决：（一）协商和解或者调解解决；（二）申请仲裁；（三）申请行政复议；（四）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_e4b29cf23f13_35 : Rule :=
  ⟨"华侨合法权益受到侵害或者发生争议的，可以向县级以上人民政府侨务部门和有关部门投诉，也可以通过下列途径解决：", .option, "协商和解或者调解解决", "申请仲裁", ["申请行政复议",
   "向人民法院提起诉讼"]⟩
theorem rule_e4b29cf23f13_35 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e4b29cf23f13_35 s xs = hit check_e4b29cf23f13_35.mode ↔
      s = .yes ∧ xs.length = count check_e4b29cf23f13_35 ∧ witness check_e4b29cf23f13_35.mode ∈ xs :=
  hit_iff check_e4b29cf23f13_35 s xs
example : tests check_e4b29cf23f13_35 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第三十四条（节选）　经审查，认为规范性文件不存在本条例第十三条至第十五条规定的情形，但是有下列情形之一的，备案审查工作机构应当建议制定机关在实施和修改规范性文件时予以处理：（一）引用的法律、法规已经修改或者废止；（二）规定的事项不明确；（三）可能造成理解歧义、执行不当等问题；（四）其他可能影响规范性文件适用的情形。
择一事由和适用性核对
-/
def check_062169a98956_34 : Rule :=
  ⟨"经审查，认为规范性文件不存在本条例第十三条至第十五条规定的情形，但是有下列情形之一的，备案审查工作机构应当建议制定机关在实施和修改规范性文件时予以处理：", .trigger, "引用的法律、法规已经修改或者废止", "规定的事项不明确", ["可能造成理解歧义、执行不当等问题",
   "其他可能影响规范性文件适用的情形"]⟩
theorem rule_062169a98956_34 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_062169a98956_34 s xs = hit check_062169a98956_34.mode ↔
      s = .yes ∧ xs.length = count check_062169a98956_34 ∧ witness check_062169a98956_34.mode ∈ xs :=
  hit_iff check_062169a98956_34 s xs
example : tests check_062169a98956_34 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第三十九条（节选）　有下列情形之一的，不得批准临时建设：（一）占用道路、河道或者机场、铁路、公路建设控制范围内土地的;（二）占用绿地、广场、公共停车场（库）、文物保护范围或者其他公共活动场地的;（三）占用高压走廊、压占地下管线或者影响管线敷设的;（四）市（县）人民政府规定的其他情形。
择一事由和适用性核对
-/
def check_8182a9dcd187_39 : Rule :=
  ⟨"有下列情形之一的，不得批准临时建设：", .trigger, "占用道路、河道或者机场、铁路、公路建设控制范围内土地的", "占用绿地、广场、公共停车场（库）、文物保护范围或者其他公共活动场地的", ["占用高压走廊、压占地下管线或者影响管线敷设的",
   "市（县）人民政府规定的其他情形"]⟩
theorem rule_8182a9dcd187_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8182a9dcd187_39 s xs = hit check_8182a9dcd187_39.mode ↔
      s = .yes ∧ xs.length = count check_8182a9dcd187_39 ∧ witness check_8182a9dcd187_39.mode ∈ xs :=
  hit_iff check_8182a9dcd187_39 s xs
example : tests check_8182a9dcd187_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第十九条（节选）　公民应当自觉维护城市环境卫生，不得有下列影响公共环境卫生的行为：（一）随地吐痰、便溺；（二）乱扔瓜果皮核、纸屑、烟蒂、饮料罐、饭盒、口香糖、塑料袋等废弃物；（三）乱倒污水、粪便，乱弃动物尸体；（四）在露天场地或者公共垃圾收集容器内焚烧树叶、垃圾或者其他废弃物；（五）在道路或者公共场所抛撒、焚烧物品；（六）法律、法规规定的其他影响城市环境卫生的行为。
逐项禁止与行为发生核对
-/
def check_9cd7a1ce2d4c_19 : Rule :=
  ⟨"公民应当自觉维护城市环境卫生，不得有下列影响公共环境卫生的行为：", .ban, "随地吐痰、便溺", "乱扔瓜果皮核、纸屑、烟蒂、饮料罐、饭盒、口香糖、塑料袋等废弃物", ["乱倒污水、粪便，乱弃动物尸体",
   "在露天场地或者公共垃圾收集容器内焚烧树叶、垃圾或者其他废弃物",
   "在道路或者公共场所抛撒、焚烧物品",
   "法律、法规规定的其他影响城市环境卫生的行为"]⟩
theorem rule_9cd7a1ce2d4c_19 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9cd7a1ce2d4c_19 s xs = hit check_9cd7a1ce2d4c_19.mode ↔
      s = .yes ∧ xs.length = count check_9cd7a1ce2d4c_19 ∧ witness check_9cd7a1ce2d4c_19.mode ∈ xs :=
  hit_iff check_9cd7a1ce2d4c_19 s xs
example : tests check_9cd7a1ce2d4c_19 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第二十三条（节选）　台湾同胞投资者的合法权益受到侵害或者发生民事纠纷时，可以通过下列途径解决：（一）协商或者调解解决；（二）向台湾事务办事机构或者有关主管部门投诉；（三）申请行政复议；（四）提交仲裁机构裁决；（五）向人民法院提起诉讼。
逐项可选行为核对
-/
def check_fad502b8d07c_23 : Rule :=
  ⟨"台湾同胞投资者的合法权益受到侵害或者发生民事纠纷时，可以通过下列途径解决：", .option, "协商或者调解解决", "向台湾事务办事机构或者有关主管部门投诉", ["申请行政复议",
   "提交仲裁机构裁决",
   "向人民法院提起诉讼"]⟩
theorem rule_fad502b8d07c_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fad502b8d07c_23 s xs = hit check_fad502b8d07c_23.mode ↔
      s = .yes ∧ xs.length = count check_fad502b8d07c_23 ∧ witness check_fad502b8d07c_23.mode ∈ xs :=
  hit_iff check_fad502b8d07c_23 s xs
example : tests check_fad502b8d07c_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第二十五条（节选）　凡到贫困山区县从事教育教学工作的非贫困县籍的具有中等专业以上学历的教师和教育工作者，除享受同类地区教师工资待遇外，还可以享受以下优惠待遇：（一）具有大中专学历的教师和教育工作者在试用期或者见习期领取定级工资；（二）优先安排家属子女就读就业；（三）优先解决住房。
逐项权利行使核对
-/
def check_db3efb96d407_25 : Rule :=
  ⟨"凡到贫困山区县从事教育教学工作的非贫困县籍的具有中等专业以上学历的教师和教育工作者，除享受同类地区教师工资待遇外，还可以享受以下优惠待遇：", .right, "具有大中专学历的教师和教育工作者在试用期或者见习期领取定级工资", "优先安排家属子女就读就业", ["优先解决住房"]⟩
theorem rule_db3efb96d407_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_db3efb96d407_25 s xs = hit check_db3efb96d407_25.mode ↔
      s = .yes ∧ xs.length = count check_db3efb96d407_25 ∧ witness check_db3efb96d407_25.mode ∈ xs :=
  hit_iff check_db3efb96d407_25 s xs
example : tests check_db3efb96d407_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第七条（节选）　集会、游行、示威申请书应载明下列事项：（一）负责人的姓名、性别、年龄、职业、居民身份证统一编号或者其他身份证件名称、工作单位、常住地址以及联系电话；（二）集会、游行、示威的目的、方式、标语、口号及其他宣传品的内容；（三）集会、游行、示威的人数、日期、起止时间、集合地、解散地、行进路线、集会场所和维持秩序的人数及其佩戴的标志；（四）集会、游行、示威使用音响器材的名称、种类、数量，车辆、船舶数量。
逐项履行和适用性核对
-/
def check_f5ce9bba9c43_7 : Rule :=
  ⟨"集会、游行、示威申请书应载明下列事项：", .joint, "负责人的姓名、性别、年龄、职业、居民身份证统一编号或者其他身份证件名称、工作单位、常住地址以及联系电话", "集会、游行、示威的目的、方式、标语、口号及其他宣传品的内容", ["集会、游行、示威的人数、日期、起止时间、集合地、解散地、行进路线、集会场所和维持秩序的人数及其佩戴的标志",
   "集会、游行、示威使用音响器材的名称、种类、数量，车辆、船舶数量"]⟩
theorem rule_f5ce9bba9c43_7 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f5ce9bba9c43_7 s xs = hit check_f5ce9bba9c43_7.mode ↔
      s = .yes ∧ xs.length = count check_f5ce9bba9c43_7 ∧ witness check_f5ce9bba9c43_7.mode ∈ xs :=
  hit_iff check_f5ce9bba9c43_7 s xs
example : tests check_f5ce9bba9c43_7 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第十一条（节选）　志愿者享有以下权利：（一）自愿加入或者退出志愿服务组织；（二）自愿参加志愿服务活动，有权拒绝参加与志愿服务无关或者超出其能力的活动；（三）获得与志愿服务相关的真实、完整的信息；（四）接受志愿服务所需的知识和技能培训；（五）获得从事志愿服务活动必要的条件和保障；（六）要求志愿服务组织出具本人的志愿服务证明；（七）参加志愿服务活动遭受人身意外伤害时，获得相应的救助；（八）对志愿服务组织进行监督，提出意见和建议；（九）法律、法规以及志愿服务组织章程规定的其他权利。
逐项权利行使核对
-/
def check_2ea001829bc1_11 : Rule :=
  ⟨"志愿者享有以下权利：", .right, "自愿加入或者退出志愿服务组织", "自愿参加志愿服务活动，有权拒绝参加与志愿服务无关或者超出其能力的活动", ["获得与志愿服务相关的真实、完整的信息",
   "接受志愿服务所需的知识和技能培训",
   "获得从事志愿服务活动必要的条件和保障",
   "要求志愿服务组织出具本人的志愿服务证明",
   "参加志愿服务活动遭受人身意外伤害时，获得相应的救助",
   "对志愿服务组织进行监督，提出意见和建议",
   "法律、法规以及志愿服务组织章程规定的其他权利"]⟩
theorem rule_2ea001829bc1_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2ea001829bc1_11 s xs = hit check_2ea001829bc1_11.mode ↔
      s = .yes ∧ xs.length = count check_2ea001829bc1_11 ∧ witness check_2ea001829bc1_11.mode ∈ xs :=
  hit_iff check_2ea001829bc1_11 s xs
example : tests check_2ea001829bc1_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第九条（节选）　民族乡（镇）的国家机关除行使《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》第九条和第六十一条所赋予的职权外，还可以行使下列职权：（一）制定管理和开发本民族乡（镇）境内自然资源的规划和发展少数民族经济及社会事业的特殊措施；（二）制定本民族乡（镇）民族团结进步公约。
逐项可选行为核对
-/
def check_862d13e5b518_9 : Rule :=
  ⟨"民族乡（镇）的国家机关除行使《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》第九条和第六十一条所赋予的职权外，还可以行使下列职权：", .option, "制定管理和开发本民族乡（镇）境内自然资源的规划和发展少数民族经济及社会事业的特殊措施", "制定本民族乡（镇）民族团结进步公约", []⟩
theorem rule_862d13e5b518_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_862d13e5b518_9 s xs = hit check_862d13e5b518_9.mode ↔
      s = .yes ∧ xs.length = count check_862d13e5b518_9 ∧ witness check_862d13e5b518_9.mode ∈ xs :=
  hit_iff check_862d13e5b518_9 s xs
example : tests check_862d13e5b518_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第三十二条（节选）　县级以上人民政府有关部门履行河道采砂监督管理职责时，有权采取下列措施：（一）进入采砂生产、运输、存放场所进行调查、取证；（二）要求采（运）砂单位和个人如实提供与河道采（运）砂有关的文件、证照、资料；（三）责令采（运）砂单位和个人停止违法采（运）砂行为；（四）依法扣押非法采砂船舶（机具）、运砂船舶（车辆）以及非法采（运）的砂石。
逐项可选行为核对
-/
def check_4eae8bf072a2_32 : Rule :=
  ⟨"县级以上人民政府有关部门履行河道采砂监督管理职责时，有权采取下列措施：", .option, "进入采砂生产、运输、存放场所进行调查、取证", "要求采（运）砂单位和个人如实提供与河道采（运）砂有关的文件、证照、资料", ["责令采（运）砂单位和个人停止违法采（运）砂行为",
   "依法扣押非法采砂船舶（机具）、运砂船舶（车辆）以及非法采（运）的砂石"]⟩
theorem rule_4eae8bf072a2_32 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4eae8bf072a2_32 s xs = hit check_4eae8bf072a2_32.mode ↔
      s = .yes ∧ xs.length = count check_4eae8bf072a2_32 ∧ witness check_4eae8bf072a2_32.mode ∈ xs :=
  hit_iff check_4eae8bf072a2_32 s xs
example : tests check_4eae8bf072a2_32 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第十七条（节选）　采矿权人在采矿许可证有效期内，有下列情况之一的，应向地质矿产管理部门申请办理采矿许可证变更登记手续：（一）变更矿区范围；（二）变更主要开采矿种；（三）变更露天、地下等开采方式；（四）变更矿山企业性质、名称；（五）转让采矿权。
择一事由和适用性核对
-/
def check_5816917c217b_17 : Rule :=
  ⟨"采矿权人在采矿许可证有效期内，有下列情况之一的，应向地质矿产管理部门申请办理采矿许可证变更登记手续：", .trigger, "变更矿区范围", "变更主要开采矿种", ["变更露天、地下等开采方式",
   "变更矿山企业性质、名称",
   "转让采矿权"]⟩
theorem rule_5816917c217b_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5816917c217b_17 s xs = hit check_5816917c217b_17.mode ↔
      s = .yes ∧ xs.length = count check_5816917c217b_17 ∧ witness check_5816917c217b_17.mode ∈ xs :=
  hit_iff check_5816917c217b_17 s xs
example : tests check_5816917c217b_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第二十七条（节选）　血防地区各级人民政府及其有关主管部门对符合以下条件之一的单位和个人，给予表彰或者奖励：（一）血防地区县级或者乡级行政区达到血防预期目标的；（二）血防工作成效显著的；（三）对血防工作有突出贡献的；（四）在血防科研工作中取得显著成绩的。
择一事由和适用性核对
-/
def check_3a961b5359b9_27 : Rule :=
  ⟨"血防地区各级人民政府及其有关主管部门对符合以下条件之一的单位和个人，给予表彰或者奖励：", .trigger, "血防地区县级或者乡级行政区达到血防预期目标的", "血防工作成效显著的", ["对血防工作有突出贡献的",
   "在血防科研工作中取得显著成绩的"]⟩
theorem rule_3a961b5359b9_27 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3a961b5359b9_27 s xs = hit check_3a961b5359b9_27.mode ↔
      s = .yes ∧ xs.length = count check_3a961b5359b9_27 ∧ witness check_3a961b5359b9_27.mode ∈ xs :=
  hit_iff check_3a961b5359b9_27 s xs
example : tests check_3a961b5359b9_27 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
