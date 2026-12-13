import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第四十条（节选）　经人民调解委员会调解达成协议，有下列情形之一的，应当制作调解协议书：（一）当事人要求制作调解协议书的；（二）有给付内容且不能即时履行完毕的；（三）调解重大、疑难、复杂纠纷的；（四）人民调解委员会认为应当制作调解协议书的其他情形。
择一事由和适用性核对
-/
def check_7bba3c8420ee_40 : Rule :=
  ⟨"经人民调解委员会调解达成协议，有下列情形之一的，应当制作调解协议书：", .trigger, "当事人要求制作调解协议书的", "有给付内容且不能即时履行完毕的", ["调解重大、疑难、复杂纠纷的",
   "人民调解委员会认为应当制作调解协议书的其他情形"]⟩
theorem rule_7bba3c8420ee_40 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_7bba3c8420ee_40 s xs = hit check_7bba3c8420ee_40.mode ↔
      s = .yes ∧ xs.length = count check_7bba3c8420ee_40 ∧ witness check_7bba3c8420ee_40.mode ∈ xs :=
  hit_iff check_7bba3c8420ee_40 s xs
example : tests check_7bba3c8420ee_40 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第十一条（节选）　经营者收购、销售商品或者提供服务，不得有下列变相提高价格或者压低价格的行为：（一）抬高等级销售商品或者收取费用；（二）降低服务标准，减少服务内容；（三）以假充真，以次充好；（四）偷工减料，短尺少秤；（五）压低等级收购商品。
逐项禁止与行为发生核对
-/
def check_a286ee24b324_11 : Rule :=
  ⟨"经营者收购、销售商品或者提供服务，不得有下列变相提高价格或者压低价格的行为：", .ban, "抬高等级销售商品或者收取费用", "降低服务标准，减少服务内容", ["以假充真，以次充好",
   "偷工减料，短尺少秤",
   "压低等级收购商品"]⟩
theorem rule_a286ee24b324_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a286ee24b324_11 s xs = hit check_a286ee24b324_11.mode ↔
      s = .yes ∧ xs.length = count check_a286ee24b324_11 ∧ witness check_a286ee24b324_11.mode ∈ xs :=
  hit_iff check_a286ee24b324_11 s xs
example : tests check_a286ee24b324_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第三十八条（节选）　县级以上人民政府住房城乡建设、交通运输、水行政等主管部门履行监督检查职责时，有权采取下列措施：（一）进入被检查单位工作场所和工程现场进行检查；（二）要求被检查单位提供有关工程质量文件、资料并对有关情况作出说明；（三）查封、扣押进入工程现场的假冒伪劣或者涉嫌假冒伪劣的建筑材料、商品混凝土、混凝土预制构件、建筑构配件和设备，并依法作出处理；（四）发现存在影响工程质量问题的，责令改正或者停工整改。
逐项可选行为核对
-/
def check_fd2496bc8ea2_38 : Rule :=
  ⟨"县级以上人民政府住房城乡建设、交通运输、水行政等主管部门履行监督检查职责时，有权采取下列措施：", .option, "进入被检查单位工作场所和工程现场进行检查", "要求被检查单位提供有关工程质量文件、资料并对有关情况作出说明", ["查封、扣押进入工程现场的假冒伪劣或者涉嫌假冒伪劣的建筑材料、商品混凝土、混凝土预制构件、建筑构配件和设备，并依法作出处理",
   "发现存在影响工程质量问题的，责令改正或者停工整改"]⟩
theorem rule_fd2496bc8ea2_38 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fd2496bc8ea2_38 s xs = hit check_fd2496bc8ea2_38.mode ↔
      s = .yes ∧ xs.length = count check_fd2496bc8ea2_38 ∧ witness check_fd2496bc8ea2_38.mode ∈ xs :=
  hit_iff check_fd2496bc8ea2_38 s xs
example : tests check_fd2496bc8ea2_38 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .chosen, .unused, .chosen, .chosen, .chosen, .pending, .chosen, .unused] := by rfl

/- 《广东省建设工程项目使用袋装水泥和现场搅拌混凝土行政许可规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d83e775d
原文节选
第五条（节选）　办理行政许可应当符合下列情形之一：（一）因交通运输条件限制，专业运输车辆无法到达施工现场的；（二）建设工程项目施工现场三十公里以内，没有预拌混凝土供应的；（三）使用特种类型混凝土等特殊原因的。
择一事由和适用性核对
-/
def check_5213b25b3178_5 : Rule :=
  ⟨"办理行政许可应当符合下列情形之一：", .trigger, "因交通运输条件限制，专业运输车辆无法到达施工现场的", "建设工程项目施工现场三十公里以内，没有预拌混凝土供应的", ["使用特种类型混凝土等特殊原因的"]⟩
theorem rule_5213b25b3178_5 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5213b25b3178_5 s xs = hit check_5213b25b3178_5.mode ↔
      s = .yes ∧ xs.length = count check_5213b25b3178_5 ∧ witness check_5213b25b3178_5.mode ∈ xs :=
  hit_iff check_5213b25b3178_5 s xs
example : tests check_5213b25b3178_5 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第十五条（节选）　有下列情形之一的，志愿服务组织与志愿者应当签订志愿服务书面协议：（一）对人身安全、身心健康有较高风险的；（二）任何一方要求签订书面协议的；（三）法律、法规规定应当签订书面协议的。
择一事由和适用性核对
-/
def check_2965f1952397_15 : Rule :=
  ⟨"有下列情形之一的，志愿服务组织与志愿者应当签订志愿服务书面协议：", .trigger, "对人身安全、身心健康有较高风险的", "任何一方要求签订书面协议的", ["法律、法规规定应当签订书面协议的"]⟩
theorem rule_2965f1952397_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2965f1952397_15 s xs = hit check_2965f1952397_15.mode ↔
      s = .yes ∧ xs.length = count check_2965f1952397_15 ∧ witness check_2965f1952397_15.mode ∈ xs :=
  hit_iff check_2965f1952397_15 s xs
example : tests check_2965f1952397_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第二十三条（节选）　职业技能等级认定机构存在下列情形之一的，应当停止职业技能等级认定活动，省、地级以上市人民政府人力资源社会保障部门应当终止其职业技能等级认定备案：（一）无正当理由超过一年未开展职业技能等级认定的；（二）主动提出终止备案并经人力资源社会保障部门同意的；（三）解散、被宣告破产、被吊销营业执照、被责令关闭、被撤销等依法终止的；（四）法律、法规、规章规定应当停止职业技能等级认定活动的其他情形。
择一事由和适用性核对
-/
def check_eeaad685b987_23 : Rule :=
  ⟨"职业技能等级认定机构存在下列情形之一的，应当停止职业技能等级认定活动，省、地级以上市人民政府人力资源社会保障部门应当终止其职业技能等级认定备案：", .trigger, "无正当理由超过一年未开展职业技能等级认定的", "主动提出终止备案并经人力资源社会保障部门同意的", ["解散、被宣告破产、被吊销营业执照、被责令关闭、被撤销等依法终止的",
   "法律、法规、规章规定应当停止职业技能等级认定活动的其他情形"]⟩
theorem rule_eeaad685b987_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_eeaad685b987_23 s xs = hit check_eeaad685b987_23.mode ↔
      s = .yes ∧ xs.length = count check_eeaad685b987_23 ∧ witness check_eeaad685b987_23.mode ∈ xs :=
  hit_iff check_eeaad685b987_23 s xs
example : tests check_eeaad685b987_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第二十五条（节选）　河道采砂人应当服从有关部门的监督管理，并遵守下列规定：（一）按照河道采砂许可证的规定和河砂开采权出让合同的约定采砂；（二）不得在禁采区、临时禁采区、禁采期从事采砂作业；（三）每日19时至次日7时不得从事采砂作业；（四）不得损坏水工程、河岸、航道，破坏水生态环境；（五）不得伪造、变造河道采砂许可证，或者以买卖、出租、出借等方式非法转让河道采砂许可证；（六）不得妨碍水上交通安全；（七）不得为超载运砂提供便利；（八）法律法规规定的其他事项。
逐项履行和适用性核对
-/
def check_bdb86caab565_25 : Rule :=
  ⟨"河道采砂人应当服从有关部门的监督管理，并遵守下列规定：", .joint, "按照河道采砂许可证的规定和河砂开采权出让合同的约定采砂", "不得在禁采区、临时禁采区、禁采期从事采砂作业", ["每日19时至次日7时不得从事采砂作业",
   "不得损坏水工程、河岸、航道，破坏水生态环境",
   "不得伪造、变造河道采砂许可证，或者以买卖、出租、出借等方式非法转让河道采砂许可证",
   "不得妨碍水上交通安全",
   "不得为超载运砂提供便利",
   "法律法规规定的其他事项"]⟩
theorem rule_bdb86caab565_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bdb86caab565_25 s xs = hit check_bdb86caab565_25.mode ↔
      s = .yes ∧ xs.length = count check_bdb86caab565_25 ∧ witness check_bdb86caab565_25.mode ∈ xs :=
  hit_iff check_bdb86caab565_25 s xs
example : tests check_bdb86caab565_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第二十八条（节选）　运砂人在河道管理范围内运输河砂的应当服从有关部门的监督管理，并遵守下列规定：（一）持有的河砂合法来源证明应当在其载明的有效期限内单次使用，不得重复使用；（二）不得伪造、变造河砂合法来源证明，或者以买卖、出租、出借等方式非法转让河砂合法来源证明；（三）运载河砂数量应当符合河砂合法来源证明记载数量；（四）不得妨碍水上交通安全；（五）法律法规规定的其他事项。
逐项履行和适用性核对
-/
def check_bdb86caab565_28 : Rule :=
  ⟨"运砂人在河道管理范围内运输河砂的应当服从有关部门的监督管理，并遵守下列规定：", .joint, "持有的河砂合法来源证明应当在其载明的有效期限内单次使用，不得重复使用", "不得伪造、变造河砂合法来源证明，或者以买卖、出租、出借等方式非法转让河砂合法来源证明", ["运载河砂数量应当符合河砂合法来源证明记载数量",
   "不得妨碍水上交通安全",
   "法律法规规定的其他事项"]⟩
theorem rule_bdb86caab565_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_bdb86caab565_28 s xs = hit check_bdb86caab565_28.mode ↔
      s = .yes ∧ xs.length = count check_bdb86caab565_28 ∧ witness check_bdb86caab565_28.mode ∈ xs :=
  hit_iff check_bdb86caab565_28 s xs
example : tests check_bdb86caab565_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第二十八条（节选）　社会科学普及组织与社会科学普及工作者应当承担以下义务:（一）坚持科学态度，依法开展社会科学普及活动；（二）传播科学思想、科学方法和社会科学知识，开展各种形式的社会科学普及活动，推广社会科学普及研究成果；（三）学习新知识、新技术，提高社会科学文化素质，增强社会科学普及工作能力；（四）遵守法律、法规和本条例规定的其他义务。
逐项履行和适用性核对
-/
def check_c2e25f8bfe74_28 : Rule :=
  ⟨"社会科学普及组织与社会科学普及工作者应当承担以下义务:", .joint, "坚持科学态度，依法开展社会科学普及活动", "传播科学思想、科学方法和社会科学知识，开展各种形式的社会科学普及活动，推广社会科学普及研究成果", ["学习新知识、新技术，提高社会科学文化素质，增强社会科学普及工作能力",
   "遵守法律、法规和本条例规定的其他义务"]⟩
theorem rule_c2e25f8bfe74_28 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_c2e25f8bfe74_28 s xs = hit check_c2e25f8bfe74_28.mode ↔
      s = .yes ∧ xs.length = count check_c2e25f8bfe74_28 ∧ witness check_c2e25f8bfe74_28.mode ∈ xs :=
  hit_iff check_c2e25f8bfe74_28 s xs
example : tests check_c2e25f8bfe74_28 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第二十四条（节选）　有下列情形之一的，应当召开临时股东大会:（一）百分之十以上的普通股股东请求时；（二）董事会或者法定代表人认为必要时；（三）三分之一以上董事，或者监事提议时。
择一事由和适用性核对
-/
def check_6cddcc966663_24 : Rule :=
  ⟨"有下列情形之一的，应当召开临时股东大会:", .trigger, "百分之十以上的普通股股东请求时", "董事会或者法定代表人认为必要时", ["三分之一以上董事，或者监事提议时"]⟩
theorem rule_6cddcc966663_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6cddcc966663_24 s xs = hit check_6cddcc966663_24.mode ↔
      s = .yes ∧ xs.length = count check_6cddcc966663_24 ∧ witness check_6cddcc966663_24.mode ∈ xs :=
  hit_iff check_6cddcc966663_24 s xs
example : tests check_6cddcc966663_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第五十三条（节选）　道路运输经营者及相关业务经营者有下列情形之一，不再具备安全生产条件的，原审批机关应当撤销其原批准：（一）不具备原许可条件的；（二）存在重大安全隐患经整改仍不合格的。
择一事由和适用性核对
-/
def check_853061e5b1f4_53 : Rule :=
  ⟨"道路运输经营者及相关业务经营者有下列情形之一，不再具备安全生产条件的，原审批机关应当撤销其原批准：", .trigger, "不具备原许可条件的", "存在重大安全隐患经整改仍不合格的", []⟩
theorem rule_853061e5b1f4_53 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_853061e5b1f4_53 s xs = hit check_853061e5b1f4_53.mode ↔
      s = .yes ∧ xs.length = count check_853061e5b1f4_53 ∧ witness check_853061e5b1f4_53.mode ∈ xs :=
  hit_iff check_853061e5b1f4_53 s xs
example : tests check_853061e5b1f4_53 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement
