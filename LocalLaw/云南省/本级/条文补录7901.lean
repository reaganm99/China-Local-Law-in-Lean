import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第十条（节选）　省人民政府有关部门应当在省人民代表大会举行会议的30日前，向省人大财经委报告年度计划草案编制情况，并提供下列材料：（一）计划草案送审稿；（二）国务院及其有关部门关于计划编制的要求；（三）对经济社会发展等有重大影响的项目的说明材料；（四）其他相关材料。
逐项履行和适用性核对
-/
def check_45e8c844b237_10 : Rule :=
  ⟨"省人民政府有关部门应当在省人民代表大会举行会议的30日前，向省人大财经委报告年度计划草案编制情况，并提供下列材料：", .joint, "计划草案送审稿", "国务院及其有关部门关于计划编制的要求", ["对经济社会发展等有重大影响的项目的说明材料",
   "其他相关材料"]⟩
theorem rule_45e8c844b237_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_45e8c844b237_10 s xs = hit check_45e8c844b237_10.mode ↔
      s = .yes ∧ xs.length = count check_45e8c844b237_10 ∧ witness check_45e8c844b237_10.mode ∈ xs :=
  hit_iff check_45e8c844b237_10 s xs
example : tests check_45e8c844b237_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第四十一条（节选）　经审查，认为规范性文件不存在本条例第三章第二节规定的情形，但是有下列情形之一的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：（一）引用的法律、法规已经修改或者废止；（二）条文序号错误；（三）规定的事项不明确；（四）可能造成理解歧义、执行不当等问题；（五）其他可能影响规范性文件适用的情形。
择一事由和适用性核对
-/
def check_82e591382a37_41 : Rule :=
  ⟨"经审查，认为规范性文件不存在本条例第三章第二节规定的情形，但是有下列情形之一的，备案审查工作机构可以提醒制定机关在实施和修改规范性文件时予以注意：", .trigger, "引用的法律、法规已经修改或者废止", "条文序号错误", ["规定的事项不明确",
   "可能造成理解歧义、执行不当等问题",
   "其他可能影响规范性文件适用的情形"]⟩
theorem rule_82e591382a37_41 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_82e591382a37_41 s xs = hit check_82e591382a37_41.mode ↔
      s = .yes ∧ xs.length = count check_82e591382a37_41 ∧ witness check_82e591382a37_41.mode ∈ xs :=
  hit_iff check_82e591382a37_41 s xs
example : tests check_82e591382a37_41 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第二十四条（节选）　投标人不得有下列以他人名义投标的行为：（一）通过转让或者租借等方式从其他单位获取资格或者资质证书投标的；（二）由其他单位或者其他单位负责人在自己编制的投标文件上加盖印章或者签字的；（三）项目负责人或者主要技术人员不是本单位人员的；（四）投标保证金不是从投标人基本账户转出的；（五）其他以他人名义投标的行为。
逐项禁止与行为发生核对
-/
def check_9f542fa7761f_24 : Rule :=
  ⟨"投标人不得有下列以他人名义投标的行为：", .ban, "通过转让或者租借等方式从其他单位获取资格或者资质证书投标的", "由其他单位或者其他单位负责人在自己编制的投标文件上加盖印章或者签字的", ["项目负责人或者主要技术人员不是本单位人员的",
   "投标保证金不是从投标人基本账户转出的",
   "其他以他人名义投标的行为"]⟩
theorem rule_9f542fa7761f_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9f542fa7761f_24 s xs = hit check_9f542fa7761f_24.mode ↔
      s = .yes ∧ xs.length = count check_9f542fa7761f_24 ∧ witness check_9f542fa7761f_24.mode ∈ xs :=
  hit_iff check_9f542fa7761f_24 s xs
example : tests check_9f542fa7761f_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第二十七条（节选）　采矿权出租应具备下列条件：（一）采矿权属无争议；（二）在采矿许可证有效期内；（三）承租人有与所开采的矿种和采矿规模相适应的资金、技术条件；（四）完成矿山开采基础建设工程；（五）法律、行政法规规定的其他条件。
逐项履行和适用性核对
-/
def check_6f9021159113_27 : Rule :=
  ⟨"采矿权出租应具备下列条件：", .joint, "采矿权属无争议", "在采矿许可证有效期内", ["承租人有与所开采的矿种和采矿规模相适应的资金、技术条件",
   "完成矿山开采基础建设工程",
   "法律、行政法规规定的其他条件"]⟩
theorem rule_6f9021159113_27 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6f9021159113_27 s xs = hit check_6f9021159113_27.mode ↔
      s = .yes ∧ xs.length = count check_6f9021159113_27 ∧ witness check_6f9021159113_27.mode ∈ xs :=
  hit_iff check_6f9021159113_27 s xs
example : tests check_6f9021159113_27 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第九条（节选）　凡具有下列条件之一的，应当建立自然保护区：（一）有代表性的自然生态系统区域；（二）珍稀、濒危野生动植物物种的天然集中分布区域；（三）具有特殊保护价值的森林、湿地、水域；（四）具有重大科学文化价值的地质构造、溶洞、化石分布区、冰川、火山、温泉等自然遗迹。
择一事由和适用性核对
-/
def check_8c9a3280ebba_9 : Rule :=
  ⟨"凡具有下列条件之一的，应当建立自然保护区：", .trigger, "有代表性的自然生态系统区域", "珍稀、濒危野生动植物物种的天然集中分布区域", ["具有特殊保护价值的森林、湿地、水域",
   "具有重大科学文化价值的地质构造、溶洞、化石分布区、冰川、火山、温泉等自然遗迹"]⟩
theorem rule_8c9a3280ebba_9 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8c9a3280ebba_9 s xs = hit check_8c9a3280ebba_9.mode ↔
      s = .yes ∧ xs.length = count check_8c9a3280ebba_9 ∧ witness check_8c9a3280ebba_9.mode ∈ xs :=
  hit_iff check_8c9a3280ebba_9 s xs
example : tests check_8c9a3280ebba_9 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第二十条（节选）　营业性道路客运车辆的驾驶人，除应当持有合法、有效的机动车驾驶证和从业资格证外，并符合下列要求：（一）连续3年内每年没有违法12分记录或者被暂扣机动车驾驶证3个月以上的情形，以及没有发生重大以上交通责任事故；（二）不得有吸毒和酗酒等行为。
逐项履行和适用性核对
-/
def check_3448b42a8954_20 : Rule :=
  ⟨"营业性道路客运车辆的驾驶人，除应当持有合法、有效的机动车驾驶证和从业资格证外，并符合下列要求：", .joint, "连续3年内每年没有违法12分记录或者被暂扣机动车驾驶证3个月以上的情形，以及没有发生重大以上交通责任事故", "不得有吸毒和酗酒等行为", []⟩
theorem rule_3448b42a8954_20 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3448b42a8954_20 s xs = hit check_3448b42a8954_20.mode ↔
      s = .yes ∧ xs.length = count check_3448b42a8954_20 ∧ witness check_3448b42a8954_20.mode ∈ xs :=
  hit_iff check_3448b42a8954_20 s xs
example : tests check_3448b42a8954_20 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
