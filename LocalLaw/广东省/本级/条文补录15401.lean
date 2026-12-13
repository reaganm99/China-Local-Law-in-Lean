import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《广东省保税区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
原文节选
第七条（节选）　保税区管委会履行下列职责：（一）依法制定和公布保税区行政管理规定；（二）编制保税区经济和社会发展规划，经所在地市人民政府批准后组织实施；（三）按照规定权限审批投资者在保税区的投资项目；（四）保税区土地的开发和建设，办理土地使用权出让、转让、发证等具体业务和管理工作；保税区基建工程的报建审核、发证、招标投标监督、工程质量监督及房地产登记、发证、交易等方面的管理事项；（五）统一管理保税区内供水、供电、供气等公共事业；（六）按照有关规定决定保税区内行政、事业单位的干部、职工的调配和任免；按照有关权限审核保税区中方人员的因公出国、出境。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_10d60a1ac5a5_7 : Rule :=
  ⟨"保税区管委会履行下列职责：", .role, ["依法制定和公布保税区行政管理规定", "编制保税区经济和社会发展规划，经所在地市人民政府批准后组织实施", "按照规定权限审批投资者在保税区的投资项目", "保税区土地的开发和建设，办理土地使用权出让、转让、发证等具体业务和管理工作；保税区基建工程的报建审核、发证、招标投标监督、工程质量监督及房地产登记、发证、交易等方面的管理事项", "统一管理保税区内供水、供电、供气等公共事业", "按照有关规定决定保税区内行政、事业单位的干部、职工的调配和任免；按照有关权限审核保税区中方人员的因公出国、出境"]⟩
theorem rule_10d60a1ac5a5_7 (e : Evidence) :
    confirmed check_10d60a1ac5a5_7 e = true ↔ e.sameCase = true ∧ e.common check_10d60a1ac5a5_7.head = .yes ∧
      (∃ s ∈ check_10d60a1ac5a5_7.items, matched check_10d60a1ac5a5_7 e s = true) ∧
      (requiresAll check_10d60a1ac5a5_7.mode = true → ∀ s ∈ check_10d60a1ac5a5_7.items, accounted check_10d60a1ac5a5_7 e s = true) :=
  confirmed_iff check_10d60a1ac5a5_7 e
set_option maxRecDepth 4096 in
example : tests check_10d60a1ac5a5_7 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第二十八条（节选）　县级以上人民政府可以根据实际情况和公众需求，在国家和省购买公共文化服务的指导性意见和目录范围内，向社会力量购买以下公共文化服务：（一）公益性文化产品的创作与传播；（二）公益性文化活动的组织与承办；（三）中华优秀传统文化的保护、传承与展示；（四）公共文化设施的运营和管理；（五）其他有关公共文化产品和服务。
连续编号分项核对·列举事项的分项归属
-/
def check_984b277318d8_28 : Rule :=
  ⟨"县级以上人民政府可以根据实际情况和公众需求，在国家和省购买公共文化服务的指导性意见和目录范围内，向社会力量购买以下公共文化服务：", .candidate, ["公益性文化产品的创作与传播", "公益性文化活动的组织与承办", "中华优秀传统文化的保护、传承与展示", "公共文化设施的运营和管理", "其他有关公共文化产品和服务"]⟩
theorem rule_984b277318d8_28 (e : Evidence) :
    confirmed check_984b277318d8_28 e = true ↔ e.sameCase = true ∧ e.common check_984b277318d8_28.head = .yes ∧
      (∃ s ∈ check_984b277318d8_28.items, matched check_984b277318d8_28 e s = true) ∧
      (requiresAll check_984b277318d8_28.mode = true → ∀ s ∈ check_984b277318d8_28.items, accounted check_984b277318d8_28 e s = true) :=
  confirmed_iff check_984b277318d8_28 e
set_option maxRecDepth 4096 in
example : tests check_984b277318d8_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第十一条（节选）　禁止生产、销售下列农业机械产品：（一）国家明令淘汰的；（二）假冒他人品牌、厂名、厂址的；（三）无产品检验合格证或者不符合产品标准的；（四）依法必须进行认证而未经认证的；（五）依法实行工业产品生产许可证管理而未取得许可证的；（六）利用残次零配件或者报废农业机械的发动机、方向机、变速器、车架等部件拼装的；（七）法律、法规规定禁止生产、销售的其他农业机械产品。
连续编号分项核对·列举禁令的行为命中
-/
def check_4180d4cc159d_11 : Rule :=
  ⟨"禁止生产、销售下列农业机械产品：", .prohibited, ["国家明令淘汰的", "假冒他人品牌、厂名、厂址的", "无产品检验合格证或者不符合产品标准的", "依法必须进行认证而未经认证的", "依法实行工业产品生产许可证管理而未取得许可证的", "利用残次零配件或者报废农业机械的发动机、方向机、变速器、车架等部件拼装的", "法律、法规规定禁止生产、销售的其他农业机械产品"]⟩
theorem rule_4180d4cc159d_11 (e : Evidence) :
    confirmed check_4180d4cc159d_11 e = true ↔ e.sameCase = true ∧ e.common check_4180d4cc159d_11.head = .yes ∧
      (∃ s ∈ check_4180d4cc159d_11.items, matched check_4180d4cc159d_11 e s = true) ∧
      (requiresAll check_4180d4cc159d_11.mode = true → ∀ s ∈ check_4180d4cc159d_11.items, accounted check_4180d4cc159d_11 e s = true) :=
  confirmed_iff check_4180d4cc159d_11 e
set_option maxRecDepth 4096 in
example : tests check_4180d4cc159d_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第十条（节选）　农村集体经济组织因下列情形办理非交易性质的产权变更登记手续的，县级以上人民政府及其有关部门免收相关费用，按照国家有关规定适用税收优惠等政策：（一）集体资产登记主体由村民自治组织或者其他组织变更登记为农村集体经济组织的；（二）因行政区划调整或者集体资产产权制度改革等情形引起变更登记的；（三）因农村集体经济组织合并、分立等情形引起变更登记的。
连续编号分项核对·列举事项的分项归属
-/
def check_4726bd58a5b3_10 : Rule :=
  ⟨"农村集体经济组织因下列情形办理非交易性质的产权变更登记手续的，县级以上人民政府及其有关部门免收相关费用，按照国家有关规定适用税收优惠等政策：", .candidate, ["集体资产登记主体由村民自治组织或者其他组织变更登记为农村集体经济组织的", "因行政区划调整或者集体资产产权制度改革等情形引起变更登记的", "因农村集体经济组织合并、分立等情形引起变更登记的"]⟩
theorem rule_4726bd58a5b3_10 (e : Evidence) :
    confirmed check_4726bd58a5b3_10 e = true ↔ e.sameCase = true ∧ e.common check_4726bd58a5b3_10.head = .yes ∧
      (∃ s ∈ check_4726bd58a5b3_10.items, matched check_4726bd58a5b3_10 e s = true) ∧
      (requiresAll check_4726bd58a5b3_10.mode = true → ∀ s ∈ check_4726bd58a5b3_10.items, accounted check_4726bd58a5b3_10 e s = true) :=
  confirmed_iff check_4726bd58a5b3_10 e
set_option maxRecDepth 4096 in
example : tests check_4726bd58a5b3_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第二十三条（节选）　人力资源社会保障行政部门依法对下列事项实施劳动保障监察：（一）用人单位制定直接涉及劳动者切身利益的规章制度的情况；（二）用人单位建立用工管理台账的情况；（三）用人单位与劳动者订立劳动合同、约定试用期及其他必备条款、交付劳动合同文本、出具解除或者终止劳动关系证明等情况；（四）用人单位执行最低工资标准、支付劳动者工资、经济补偿金及赔偿金的情况；（五）用人单位遵守有关就业登记备案的规定，以及遵守台、港、澳人员在内地就业和外国人在中国境内就业规定的情况；（六）用人单位遵守女职工、未成年工特殊劳动保护规定和禁止使用童工规定的情况；（七）用人单位遵守工作时间和休息休假规定的情况；（八）用人单位办理社会保险登记的情况；（九）劳务派遣单位、用工单位遵守劳务派遣有关规定的情况；（十）外国企业常驻代表机构、涉外就业服务单位遵守有关聘用中国雇员管理规定的情况；（十一）职业中介机构、职业技能培训机构和职业技能考核鉴定机构遵守有关职业介绍、职业技能培训和职业技能考核鉴定规定的情况；（十二）社会保险服务机构遵守养老、失业、工伤保险相关规定的情况；（十三）实习、见习单位遵守有关学生实习、见习劳动保障法律法规的情况；（十四）法律、法规和规章规定的其他劳动保障监督检查事项。
连续编号分项核对·列举事项的分项归属
-/
def check_65bb8addd3c0_23 : Rule :=
  ⟨"人力资源社会保障行政部门依法对下列事项实施劳动保障监察：", .candidate, ["用人单位制定直接涉及劳动者切身利益的规章制度的情况", "用人单位建立用工管理台账的情况", "用人单位与劳动者订立劳动合同、约定试用期及其他必备条款、交付劳动合同文本、出具解除或者终止劳动关系证明等情况", "用人单位执行最低工资标准、支付劳动者工资、经济补偿金及赔偿金的情况", "用人单位遵守有关就业登记备案的规定，以及遵守台、港、澳人员在内地就业和外国人在中国境内就业规定的情况", "用人单位遵守女职工、未成年工特殊劳动保护规定和禁止使用童工规定的情况", "用人单位遵守工作时间和休息休假规定的情况", "用人单位办理社会保险登记的情况", "劳务派遣单位、用工单位遵守劳务派遣有关规定的情况", "外国企业常驻代表机构、涉外就业服务单位遵守有关聘用中国雇员管理规定的情况", "职业中介机构、职业技能培训机构和职业技能考核鉴定机构遵守有关职业介绍、职业技能培训和职业技能考核鉴定规定的情况", "社会保险服务机构遵守养老、失业、工伤保险相关规定的情况", "实习、见习单位遵守有关学生实习、见习劳动保障法律法规的情况", "法律、法规和规章规定的其他劳动保障监督检查事项"]⟩
theorem rule_65bb8addd3c0_23 (e : Evidence) :
    confirmed check_65bb8addd3c0_23 e = true ↔ e.sameCase = true ∧ e.common check_65bb8addd3c0_23.head = .yes ∧
      (∃ s ∈ check_65bb8addd3c0_23.items, matched check_65bb8addd3c0_23 e s = true) ∧
      (requiresAll check_65bb8addd3c0_23.mode = true → ∀ s ∈ check_65bb8addd3c0_23.items, accounted check_65bb8addd3c0_23 e s = true) :=
  confirmed_iff check_65bb8addd3c0_23 e
set_option maxRecDepth 4096 in
example : tests check_65bb8addd3c0_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第九条（节选）　省人民政府司法行政部门依法对从事下列司法鉴定事项的司法鉴定机构和司法鉴定人进行登记管理：（一）法医类鉴定；（二）物证类鉴定；（三）声像资料鉴定；（四）环境损害鉴定；（五）国家规定的其他鉴定事项。
连续编号分项核对·列举事项的分项归属
-/
def check_30a0141263f9_9 : Rule :=
  ⟨"省人民政府司法行政部门依法对从事下列司法鉴定事项的司法鉴定机构和司法鉴定人进行登记管理：", .candidate, ["法医类鉴定", "物证类鉴定", "声像资料鉴定", "环境损害鉴定", "国家规定的其他鉴定事项"]⟩
theorem rule_30a0141263f9_9 (e : Evidence) :
    confirmed check_30a0141263f9_9 e = true ↔ e.sameCase = true ∧ e.common check_30a0141263f9_9.head = .yes ∧
      (∃ s ∈ check_30a0141263f9_9.items, matched check_30a0141263f9_9 e s = true) ∧
      (requiresAll check_30a0141263f9_9.mode = true → ∀ s ∈ check_30a0141263f9_9.items, accounted check_30a0141263f9_9 e s = true) :=
  confirmed_iff check_30a0141263f9_9 e
set_option maxRecDepth 4096 in
example : tests check_30a0141263f9_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第五十三条（节选）　省和地级以上市人民政府司法行政部门应当就下列事项，对司法鉴定机构、司法鉴定人开展监督、检查：（一）保持法定登记条件的情况；（二）制定和执行司法鉴定机构内部管理制度的情况；（三）遵守鉴定程序、技术操作规范的情况；（四）遵守职业道德和执业纪律的情况；（五）执行鉴定收费管理规定的情况；（六）遵守相关法律、法规等规定的情况；（七）法律、法规规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_30a0141263f9_53 : Rule :=
  ⟨"省和地级以上市人民政府司法行政部门应当就下列事项，对司法鉴定机构、司法鉴定人开展监督、检查：", .candidate, ["保持法定登记条件的情况", "制定和执行司法鉴定机构内部管理制度的情况", "遵守鉴定程序、技术操作规范的情况", "遵守职业道德和执业纪律的情况", "执行鉴定收费管理规定的情况", "遵守相关法律、法规等规定的情况", "法律、法规规定的其他事项"]⟩
theorem rule_30a0141263f9_53 (e : Evidence) :
    confirmed check_30a0141263f9_53 e = true ↔ e.sameCase = true ∧ e.common check_30a0141263f9_53.head = .yes ∧
      (∃ s ∈ check_30a0141263f9_53.items, matched check_30a0141263f9_53 e s = true) ∧
      (requiresAll check_30a0141263f9_53.mode = true → ∀ s ∈ check_30a0141263f9_53.items, accounted check_30a0141263f9_53 e s = true) :=
  confirmed_iff check_30a0141263f9_53 e
set_option maxRecDepth 4096 in
example : tests check_30a0141263f9_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第十条（节选）　下列情形不作为代表建议、批评和意见提出：（一）对列入本级人民代表大会会议议程的各项议案、报告的修改意见；（二）涉及解决代表本人或者亲属个人问题的；（三）代表本人的或者代转他人的申诉、控告和检举类来信的；（四）涉及国家监察机关、审判机关、检察机关依法处理的具体案件的；（五）属于学术探讨、产品推介的；（六）没有实际内容的；（七）其他不应当作为代表建议、批评和意见的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_80a74871a5b7_10 : Rule :=
  ⟨"下列情形不作为代表建议、批评和意见提出：", .candidate, ["对列入本级人民代表大会会议议程的各项议案、报告的修改意见", "涉及解决代表本人或者亲属个人问题的", "代表本人的或者代转他人的申诉、控告和检举类来信的", "涉及国家监察机关、审判机关、检察机关依法处理的具体案件的", "属于学术探讨、产品推介的", "没有实际内容的", "其他不应当作为代表建议、批评和意见的情形"]⟩
theorem rule_80a74871a5b7_10 (e : Evidence) :
    confirmed check_80a74871a5b7_10 e = true ↔ e.sameCase = true ∧ e.common check_80a74871a5b7_10.head = .yes ∧
      (∃ s ∈ check_80a74871a5b7_10.items, matched check_80a74871a5b7_10 e s = true) ∧
      (requiresAll check_80a74871a5b7_10.mode = true → ∀ s ∈ check_80a74871a5b7_10.items, accounted check_80a74871a5b7_10 e s = true) :=
  confirmed_iff check_80a74871a5b7_10 e
set_option maxRecDepth 4096 in
example : tests check_80a74871a5b7_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第三条（节选）　人民代表大会常务委员会任免或者通过本级人民代表大会或其常务委员会的下列职务：（一）任免专门委员会的个别副主任委员和部分委员；（二）任免工作委员会主任、副主任、委员；（三）任免省、设区的市人民代表大会常务委员会副秘书长，县、自治县、不设区的市、市辖区人民代表大会常务委员会办公室主任、副主任；（四）任免代表资格审查委员会主任委员、副主任委员、委员；（五）任免县、自治县、不设区的市、市辖区人民代表大会常务委员会街道工作委员会主任、副主任、委员；（六）通过特定问题调查委员会的组成人员。
连续编号分项核对·列举事项的分项归属
-/
def check_a81b6e60a31f_3 : Rule :=
  ⟨"人民代表大会常务委员会任免或者通过本级人民代表大会或其常务委员会的下列职务：", .candidate, ["任免专门委员会的个别副主任委员和部分委员", "任免工作委员会主任、副主任、委员", "任免省、设区的市人民代表大会常务委员会副秘书长，县、自治县、不设区的市、市辖区人民代表大会常务委员会办公室主任、副主任", "任免代表资格审查委员会主任委员、副主任委员、委员", "任免县、自治县、不设区的市、市辖区人民代表大会常务委员会街道工作委员会主任、副主任、委员", "通过特定问题调查委员会的组成人员"]⟩
theorem rule_a81b6e60a31f_3 (e : Evidence) :
    confirmed check_a81b6e60a31f_3 e = true ↔ e.sameCase = true ∧ e.common check_a81b6e60a31f_3.head = .yes ∧
      (∃ s ∈ check_a81b6e60a31f_3.items, matched check_a81b6e60a31f_3 e s = true) ∧
      (requiresAll check_a81b6e60a31f_3.mode = true → ∀ s ∈ check_a81b6e60a31f_3.items, accounted check_a81b6e60a31f_3 e s = true) :=
  confirmed_iff check_a81b6e60a31f_3 e
set_option maxRecDepth 4096 in
example : tests check_a81b6e60a31f_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第四条（节选）　人民代表大会常务委员会决定任免本级人民政府组成人员的下列职务：（一）人民代表大会闭会期间，决定副省长、副市长、副县长、副区长的个别任免；（二）根据省长、市长、县长、区长的提名，决定人民政府秘书长、厅长、局长、委员会主任、科长的任免。
连续编号分项核对·列举事项的分项归属
-/
def check_a81b6e60a31f_4 : Rule :=
  ⟨"人民代表大会常务委员会决定任免本级人民政府组成人员的下列职务：", .candidate, ["人民代表大会闭会期间，决定副省长、副市长、副县长、副区长的个别任免", "根据省长、市长、县长、区长的提名，决定人民政府秘书长、厅长、局长、委员会主任、科长的任免"]⟩
theorem rule_a81b6e60a31f_4 (e : Evidence) :
    confirmed check_a81b6e60a31f_4 e = true ↔ e.sameCase = true ∧ e.common check_a81b6e60a31f_4.head = .yes ∧
      (∃ s ∈ check_a81b6e60a31f_4.items, matched check_a81b6e60a31f_4 e s = true) ∧
      (requiresAll check_a81b6e60a31f_4.mode = true → ∀ s ∈ check_a81b6e60a31f_4.items, accounted check_a81b6e60a31f_4 e s = true) :=
  confirmed_iff check_a81b6e60a31f_4 e
set_option maxRecDepth 4096 in
example : tests check_a81b6e60a31f_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第七条（节选）　人民代表大会常务委员会任免或者批准任免地方检察机关检察人员的下列职务：（一）根据本级人民检察院检察长的提名，任免人民检察院副检察长、检察委员会委员、检察员；（二）根据省、设区的市级人民检察院检察长的提名，任免其依法设立作为派出机构的人民检察院（分院）检察长、副检察长、检察委员会委员、检察员；（三）根据本级人民检察院检察长的提请，批准任免下一级人民检察院检察长；（四）根据全国人民代表大会常务委员会的有关规定，任免专门人民检察院检察人员的有关职务。
连续编号分项核对·列举事项的分项归属
-/
def check_a81b6e60a31f_7 : Rule :=
  ⟨"人民代表大会常务委员会任免或者批准任免地方检察机关检察人员的下列职务：", .candidate, ["根据本级人民检察院检察长的提名，任免人民检察院副检察长、检察委员会委员、检察员", "根据省、设区的市级人民检察院检察长的提名，任免其依法设立作为派出机构的人民检察院（分院）检察长、副检察长、检察委员会委员、检察员", "根据本级人民检察院检察长的提请，批准任免下一级人民检察院检察长", "根据全国人民代表大会常务委员会的有关规定，任免专门人民检察院检察人员的有关职务"]⟩
theorem rule_a81b6e60a31f_7 (e : Evidence) :
    confirmed check_a81b6e60a31f_7 e = true ↔ e.sameCase = true ∧ e.common check_a81b6e60a31f_7.head = .yes ∧
      (∃ s ∈ check_a81b6e60a31f_7.items, matched check_a81b6e60a31f_7 e s = true) ∧
      (requiresAll check_a81b6e60a31f_7.mode = true → ∀ s ∈ check_a81b6e60a31f_7.items, accounted check_a81b6e60a31f_7 e s = true) :=
  confirmed_iff check_a81b6e60a31f_7 e
set_option maxRecDepth 4096 in
example : tests check_a81b6e60a31f_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第五条（节选）　人大常委会讨论、决定本行政区域内重大事项的范围主要有：（一）审查批准本级国民经济和社会发展规划计划的调整方案；（二）审查批准本级预算的调整方案；（三）审查批准本级财政决算；（四）审议通过城市总体规划的修改；（五）决定授予地方的荣誉称号；（六）民主法治建设的重大措施；（七）城镇建设的重大措施；（八）涉及人民群众切身利益的重要领域和关键环节的重大改革举措；（九）教育、就业、医疗卫生、养老、住房、扶贫、社会救助、公共服务等方面的重大民生工程；（十）对经济社会发展有重大影响的重大建设项目；（十一）法律规定属于本级人大常委会讨论、决定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_5feec32a7dcd_5 : Rule :=
  ⟨"人大常委会讨论、决定本行政区域内重大事项的范围主要有：", .candidate, ["审查批准本级国民经济和社会发展规划计划的调整方案", "审查批准本级预算的调整方案", "审查批准本级财政决算", "审议通过城市总体规划的修改", "决定授予地方的荣誉称号", "民主法治建设的重大措施", "城镇建设的重大措施", "涉及人民群众切身利益的重要领域和关键环节的重大改革举措", "教育、就业、医疗卫生、养老、住房、扶贫、社会救助、公共服务等方面的重大民生工程", "对经济社会发展有重大影响的重大建设项目", "法律规定属于本级人大常委会讨论、决定的其他事项"]⟩
theorem rule_5feec32a7dcd_5 (e : Evidence) :
    confirmed check_5feec32a7dcd_5 e = true ↔ e.sameCase = true ∧ e.common check_5feec32a7dcd_5.head = .yes ∧
      (∃ s ∈ check_5feec32a7dcd_5.items, matched check_5feec32a7dcd_5 e s = true) ∧
      (requiresAll check_5feec32a7dcd_5.mode = true → ∀ s ∈ check_5feec32a7dcd_5.items, accounted check_5feec32a7dcd_5 e s = true) :=
  confirmed_iff check_5feec32a7dcd_5 e
set_option maxRecDepth 4096 in
example : tests check_5feec32a7dcd_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第十一条（节选）　市场开办者或者市场服务管理机构根据市场情况为经营者、消费者提供下列服务：（一）在市场设立投诉点接受投诉并及时转送有关单位；（二）提供市场信息；（三）设置法定、合格的复检计量器具；（四）为设立邮政、通讯、金融、保险、运输等服务设施提供条件。
连续编号分项核对·列举事项的分项归属
-/
def check_a240eddbb710_11 : Rule :=
  ⟨"市场开办者或者市场服务管理机构根据市场情况为经营者、消费者提供下列服务：", .candidate, ["在市场设立投诉点接受投诉并及时转送有关单位", "提供市场信息", "设置法定、合格的复检计量器具", "为设立邮政、通讯、金融、保险、运输等服务设施提供条件"]⟩
theorem rule_a240eddbb710_11 (e : Evidence) :
    confirmed check_a240eddbb710_11 e = true ↔ e.sameCase = true ∧ e.common check_a240eddbb710_11.head = .yes ∧
      (∃ s ∈ check_a240eddbb710_11.items, matched check_a240eddbb710_11 e s = true) ∧
      (requiresAll check_a240eddbb710_11.mode = true → ∀ s ∈ check_a240eddbb710_11.items, accounted check_a240eddbb710_11 e s = true) :=
  confirmed_iff check_a240eddbb710_11 e
set_option maxRecDepth 4096 in
example : tests check_a240eddbb710_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第四十条（节选）　下列事项除应当由省人民代表大会制定地方性法规的以外，省人民代表大会常务委员会可以制定地方性法规：（一）为执行法律、行政法规的规定，需要根据本行政区域的实际情况作具体规定的；（二）属于地方性事务需要作规定的；（三）除立法法第十一条规定只能制定法律的事项外，国家尚未制定法律、行政法规的；（四）全国人民代表大会及其常务委员会授权地方作规定的；（五）省人民代表大会授权常务委员会作规定的；（六）法律规定的其他应当由地方作规定的。
连续编号分项核对·列举事项的分项归属
-/
def check_a9ef6a47ad76_40 : Rule :=
  ⟨"下列事项除应当由省人民代表大会制定地方性法规的以外，省人民代表大会常务委员会可以制定地方性法规：", .candidate, ["为执行法律、行政法规的规定，需要根据本行政区域的实际情况作具体规定的", "属于地方性事务需要作规定的", "除立法法第十一条规定只能制定法律的事项外，国家尚未制定法律、行政法规的", "全国人民代表大会及其常务委员会授权地方作规定的", "省人民代表大会授权常务委员会作规定的", "法律规定的其他应当由地方作规定的"]⟩
theorem rule_a9ef6a47ad76_40 (e : Evidence) :
    confirmed check_a9ef6a47ad76_40 e = true ↔ e.sameCase = true ∧ e.common check_a9ef6a47ad76_40.head = .yes ∧
      (∃ s ∈ check_a9ef6a47ad76_40.items, matched check_a9ef6a47ad76_40 e s = true) ∧
      (requiresAll check_a9ef6a47ad76_40.mode = true → ∀ s ∈ check_a9ef6a47ad76_40.items, accounted check_a9ef6a47ad76_40 e s = true) :=
  confirmed_iff check_a9ef6a47ad76_40 e
set_option maxRecDepth 4096 in
example : tests check_a9ef6a47ad76_40 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第二十九条（节选）　生活垃圾分类处理应当按照下列要求进行：（一）可回收物交由资源化利用企业进行回收利用；（二）厨余垃圾采用生化处理技术、产沼、堆肥以及其他资源化利用或者无害化方式处理，禁止畜禽养殖场、养殖小区利用未经无害化处理的厨余垃圾饲喂畜禽；（三）有害垃圾按照国家危险废物管理等有关规定进行无害化处理；（四）其他垃圾采用焚烧发电、卫生填埋等方式进行无害化处理。
连续编号分项核对·列举事项的分项归属
-/
def check_f58a6e422c0b_29 : Rule :=
  ⟨"生活垃圾分类处理应当按照下列要求进行：", .candidate, ["可回收物交由资源化利用企业进行回收利用", "厨余垃圾采用生化处理技术、产沼、堆肥以及其他资源化利用或者无害化方式处理，禁止畜禽养殖场、养殖小区利用未经无害化处理的厨余垃圾饲喂畜禽", "有害垃圾按照国家危险废物管理等有关规定进行无害化处理", "其他垃圾采用焚烧发电、卫生填埋等方式进行无害化处理"]⟩
theorem rule_f58a6e422c0b_29 (e : Evidence) :
    confirmed check_f58a6e422c0b_29 e = true ↔ e.sameCase = true ∧ e.common check_f58a6e422c0b_29.head = .yes ∧
      (∃ s ∈ check_f58a6e422c0b_29.items, matched check_f58a6e422c0b_29 e s = true) ∧
      (requiresAll check_f58a6e422c0b_29.mode = true → ∀ s ∈ check_f58a6e422c0b_29.items, accounted check_f58a6e422c0b_29 e s = true) :=
  confirmed_iff check_f58a6e422c0b_29 e
set_option maxRecDepth 4096 in
example : tests check_f58a6e422c0b_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省城镇华侨房屋征收补偿规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd25c9d95efa
原文节选
第三条（节选）　本规定所称华侨房屋是指以下房屋：（一）华侨、归侨的私有房屋；（二）中华人民共和国成立后用侨汇购建的私有房屋；（三）依法继承华侨、归侨的私有房屋。
连续编号分项核对·列举事项的分项归属
-/
def check_f3b68abb5c63_3 : Rule :=
  ⟨"本规定所称华侨房屋是指以下房屋：", .candidate, ["华侨、归侨的私有房屋", "中华人民共和国成立后用侨汇购建的私有房屋", "依法继承华侨、归侨的私有房屋"]⟩
theorem rule_f3b68abb5c63_3 (e : Evidence) :
    confirmed check_f3b68abb5c63_3 e = true ↔ e.sameCase = true ∧ e.common check_f3b68abb5c63_3.head = .yes ∧
      (∃ s ∈ check_f3b68abb5c63_3.items, matched check_f3b68abb5c63_3 e s = true) ∧
      (requiresAll check_f3b68abb5c63_3.mode = true → ∀ s ∈ check_f3b68abb5c63_3.items, accounted check_f3b68abb5c63_3 e s = true) :=
  confirmed_iff check_f3b68abb5c63_3 e
set_option maxRecDepth 4096 in
example : tests check_f3b68abb5c63_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第二十一条（节选）　下列人员在同等条件下，按照如下顺序对出租的房屋有优先承租权：（一）房屋共有人；（二）原承租人。
连续编号分项核对·列举事项的分项归属
-/
def check_82befb60cb79_21 : Rule :=
  ⟨"下列人员在同等条件下，按照如下顺序对出租的房屋有优先承租权：", .candidate, ["房屋共有人", "原承租人"]⟩
theorem rule_82befb60cb79_21 (e : Evidence) :
    confirmed check_82befb60cb79_21 e = true ↔ e.sameCase = true ∧ e.common check_82befb60cb79_21.head = .yes ∧
      (∃ s ∈ check_82befb60cb79_21.items, matched check_82befb60cb79_21 e s = true) ∧
      (requiresAll check_82befb60cb79_21.mode = true → ∀ s ∈ check_82befb60cb79_21.items, accounted check_82befb60cb79_21 e s = true) :=
  confirmed_iff check_82befb60cb79_21 e
set_option maxRecDepth 4096 in
example : tests check_82befb60cb79_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第七条（节选）　失业保险基金由下列各项构成：（一）失业保险费；（二）失业保险基金的利息；（三）滞纳金；（四）财政补贴；（五）依法纳入失业保险基金的其他资金。
连续编号分项核对·列举事项的分项归属
-/
def check_9a248f14b8e5_7 : Rule :=
  ⟨"失业保险基金由下列各项构成：", .candidate, ["失业保险费", "失业保险基金的利息", "滞纳金", "财政补贴", "依法纳入失业保险基金的其他资金"]⟩
theorem rule_9a248f14b8e5_7 (e : Evidence) :
    confirmed check_9a248f14b8e5_7 e = true ↔ e.sameCase = true ∧ e.common check_9a248f14b8e5_7.head = .yes ∧
      (∃ s ∈ check_9a248f14b8e5_7.items, matched check_9a248f14b8e5_7 e s = true) ∧
      (requiresAll check_9a248f14b8e5_7.mode = true → ∀ s ∈ check_9a248f14b8e5_7.items, accounted check_9a248f14b8e5_7 e s = true) :=
  confirmed_iff check_9a248f14b8e5_7 e
set_option maxRecDepth 4096 in
example : tests check_9a248f14b8e5_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第十二条（节选）　失业保险基金用于下列支出：（一）失业保险金；（二）失业人员领取失业保险金期间的职工基本医疗保险费；（三）失业人员在领取失业保险金期间死亡的，其遗属领取的丧葬补助金和抚恤金；（四）失业人员领取失业保险金期间接受职业介绍、职业培训的补贴；（五）省人民政府按照国家有关规定批准的预防失业、促进就业支出；（六）国务院规定或者批准的与失业保险有关的其他费用。
连续编号分项核对·列举事项的分项归属
-/
def check_9a248f14b8e5_12 : Rule :=
  ⟨"失业保险基金用于下列支出：", .candidate, ["失业保险金", "失业人员领取失业保险金期间的职工基本医疗保险费", "失业人员在领取失业保险金期间死亡的，其遗属领取的丧葬补助金和抚恤金", "失业人员领取失业保险金期间接受职业介绍、职业培训的补贴", "省人民政府按照国家有关规定批准的预防失业、促进就业支出", "国务院规定或者批准的与失业保险有关的其他费用"]⟩
theorem rule_9a248f14b8e5_12 (e : Evidence) :
    confirmed check_9a248f14b8e5_12 e = true ↔ e.sameCase = true ∧ e.common check_9a248f14b8e5_12.head = .yes ∧
      (∃ s ∈ check_9a248f14b8e5_12.items, matched check_9a248f14b8e5_12 e s = true) ∧
      (requiresAll check_9a248f14b8e5_12.mode = true → ∀ s ∈ check_9a248f14b8e5_12.items, accounted check_9a248f14b8e5_12 e s = true) :=
  confirmed_iff check_9a248f14b8e5_12 e
set_option maxRecDepth 4096 in
example : tests check_9a248f14b8e5_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第十五条（节选）　失业人员同时符合下列条件的，可以领取失业保险金，并按照规定享受其他失业保险待遇：（一）失业前用人单位和本人已经缴纳失业保险费累计满一年，或者不满一年但本人有失业保险金领取期限的；（二）非因本人意愿中断就业的；（三）已经办理失业登记，并有求职要求的。
连续编号分项核对·列举事项的分项归属
-/
def check_9a248f14b8e5_15 : Rule :=
  ⟨"失业人员同时符合下列条件的，可以领取失业保险金，并按照规定享受其他失业保险待遇：", .candidate, ["失业前用人单位和本人已经缴纳失业保险费累计满一年，或者不满一年但本人有失业保险金领取期限的", "非因本人意愿中断就业的", "已经办理失业登记，并有求职要求的"]⟩
theorem rule_9a248f14b8e5_15 (e : Evidence) :
    confirmed check_9a248f14b8e5_15 e = true ↔ e.sameCase = true ∧ e.common check_9a248f14b8e5_15.head = .yes ∧
      (∃ s ∈ check_9a248f14b8e5_15.items, matched check_9a248f14b8e5_15 e s = true) ∧
      (requiresAll check_9a248f14b8e5_15.mode = true → ∀ s ∈ check_9a248f14b8e5_15.items, accounted check_9a248f14b8e5_15 e s = true) :=
  confirmed_iff check_9a248f14b8e5_15 e
set_option maxRecDepth 4096 in
example : tests check_9a248f14b8e5_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第六十四条（节选）　学校、学生或者学生监护人可以按照以下方式处理学生人身损害赔偿争议：（一）自行协商；（二）向学校主管部门申请行政调解；（三）向学校所在地的校园安全事故纠纷调解组织申请调解；（四）向学校所在地的乡镇、街道人民调解委员会申请调解；（五）依法向人民法院提起诉讼。
连续编号分项核对·列举事项的分项归属
-/
def check_1f6be3fb7d81_64 : Rule :=
  ⟨"学校、学生或者学生监护人可以按照以下方式处理学生人身损害赔偿争议：", .candidate, ["自行协商", "向学校主管部门申请行政调解", "向学校所在地的校园安全事故纠纷调解组织申请调解", "向学校所在地的乡镇、街道人民调解委员会申请调解", "依法向人民法院提起诉讼"]⟩
theorem rule_1f6be3fb7d81_64 (e : Evidence) :
    confirmed check_1f6be3fb7d81_64 e = true ↔ e.sameCase = true ∧ e.common check_1f6be3fb7d81_64.head = .yes ∧
      (∃ s ∈ check_1f6be3fb7d81_64.items, matched check_1f6be3fb7d81_64 e s = true) ∧
      (requiresAll check_1f6be3fb7d81_64.mode = true → ∀ s ∈ check_1f6be3fb7d81_64.items, accounted check_1f6be3fb7d81_64 e s = true) :=
  confirmed_iff check_1f6be3fb7d81_64 e
set_option maxRecDepth 4096 in
example : tests check_1f6be3fb7d81_64 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第十九条（节选）　生产经营单位应当依法保障其从业人员享有下列权利：（一）依法享受工伤保险待遇；（二）参加安全生产教育和培训；（三）了解作业场所、工作岗位存在的危险、危害因素及防范和应急措施，获得工作所需的合格劳动防护用品；（四）对本单位安全生产工作提出建议，对存在的问题提出批评、检举和控告；（五）拒绝违章指挥和强令冒险作业，发现直接危及人身安全紧急情况时，有权停止作业或者采取可能的应急措施后撤离作业场所；（六）因事故受到损害后依法要求赔偿；（七）法律、法规规定的其他权利。
连续编号分项核对·列举事项的分项归属
-/
def check_030df7071791_19 : Rule :=
  ⟨"生产经营单位应当依法保障其从业人员享有下列权利：", .candidate, ["依法享受工伤保险待遇", "参加安全生产教育和培训", "了解作业场所、工作岗位存在的危险、危害因素及防范和应急措施，获得工作所需的合格劳动防护用品", "对本单位安全生产工作提出建议，对存在的问题提出批评、检举和控告", "拒绝违章指挥和强令冒险作业，发现直接危及人身安全紧急情况时，有权停止作业或者采取可能的应急措施后撤离作业场所", "因事故受到损害后依法要求赔偿", "法律、法规规定的其他权利"]⟩
theorem rule_030df7071791_19 (e : Evidence) :
    confirmed check_030df7071791_19 e = true ↔ e.sameCase = true ∧ e.common check_030df7071791_19.head = .yes ∧
      (∃ s ∈ check_030df7071791_19.items, matched check_030df7071791_19 e s = true) ∧
      (requiresAll check_030df7071791_19.mode = true → ∀ s ∈ check_030df7071791_19.items, accounted check_030df7071791_19 e s = true) :=
  confirmed_iff check_030df7071791_19 e
set_option maxRecDepth 4096 in
example : tests check_030df7071791_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第四十六条（节选）　基层人民法院采取下列方式对人民调解工作进行业务指导：（一）通过司法确认等审判活动对人民调解工作进行指导，提出意见和建议；（二）协助司法行政部门做好人民调解员培训工作；（三）组织人民调解员旁听审判活动和参与庭审前的辅助性工作；（四）其他对人民调解工作的业务指导方式。
连续编号分项核对·列举事项的分项归属
-/
def check_7bba3c8420ee_46 : Rule :=
  ⟨"基层人民法院采取下列方式对人民调解工作进行业务指导：", .candidate, ["通过司法确认等审判活动对人民调解工作进行指导，提出意见和建议", "协助司法行政部门做好人民调解员培训工作", "组织人民调解员旁听审判活动和参与庭审前的辅助性工作", "其他对人民调解工作的业务指导方式"]⟩
theorem rule_7bba3c8420ee_46 (e : Evidence) :
    confirmed check_7bba3c8420ee_46 e = true ↔ e.sameCase = true ∧ e.common check_7bba3c8420ee_46.head = .yes ∧
      (∃ s ∈ check_7bba3c8420ee_46.items, matched check_7bba3c8420ee_46 e s = true) ∧
      (requiresAll check_7bba3c8420ee_46.mode = true → ∀ s ∈ check_7bba3c8420ee_46.items, accounted check_7bba3c8420ee_46 e s = true) :=
  confirmed_iff check_7bba3c8420ee_46 e
set_option maxRecDepth 4096 in
example : tests check_7bba3c8420ee_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第五十九条（节选）　下列纠纷当事人申请人民调解委员会调解的，可以参照本办法执行：（一）法人、其他组织之间涉及民事权利义务争议的民间纠纷；（二）涉外民间纠纷；（三）治安案件中涉及民事责任的纠纷；（四）当事人和解的刑事案件中涉及民事责任的纠纷。
连续编号分项核对·列举事项的分项归属
-/
def check_7bba3c8420ee_59 : Rule :=
  ⟨"下列纠纷当事人申请人民调解委员会调解的，可以参照本办法执行：", .candidate, ["法人、其他组织之间涉及民事权利义务争议的民间纠纷", "涉外民间纠纷", "治安案件中涉及民事责任的纠纷", "当事人和解的刑事案件中涉及民事责任的纠纷"]⟩
theorem rule_7bba3c8420ee_59 (e : Evidence) :
    confirmed check_7bba3c8420ee_59 e = true ↔ e.sameCase = true ∧ e.common check_7bba3c8420ee_59.head = .yes ∧
      (∃ s ∈ check_7bba3c8420ee_59.items, matched check_7bba3c8420ee_59 e s = true) ∧
      (requiresAll check_7bba3c8420ee_59.mode = true → ∀ s ∈ check_7bba3c8420ee_59.items, accounted check_7bba3c8420ee_59 e s = true) :=
  confirmed_iff check_7bba3c8420ee_59 e
set_option maxRecDepth 4096 in
example : tests check_7bba3c8420ee_59 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第二十四条（节选）　律师会见时可以向犯罪嫌疑人、被告人了解与案件有关的以下情况：（一）犯罪嫌疑人、被告人的基本情况；（二）犯罪嫌疑人、被告人是否实施或者参与所涉嫌的犯罪；（三）犯罪嫌疑人、被告人关于案件事实和情节的陈述；（四）犯罪嫌疑人、被告人关于其无罪、罪轻的辩解；（五）被采取强制措施的法律手续是否完备，程序是否合法；（六）被讯问或者被采取强制措施后其人身权利、诉讼权利是否受到侵犯；（七）其他需要了解的与案件有关的情况。
连续编号分项核对·列举事项的分项归属
-/
def check_3f7309f9e04f_24 : Rule :=
  ⟨"律师会见时可以向犯罪嫌疑人、被告人了解与案件有关的以下情况：", .candidate, ["犯罪嫌疑人、被告人的基本情况", "犯罪嫌疑人、被告人是否实施或者参与所涉嫌的犯罪", "犯罪嫌疑人、被告人关于案件事实和情节的陈述", "犯罪嫌疑人、被告人关于其无罪、罪轻的辩解", "被采取强制措施的法律手续是否完备，程序是否合法", "被讯问或者被采取强制措施后其人身权利、诉讼权利是否受到侵犯", "其他需要了解的与案件有关的情况"]⟩
theorem rule_3f7309f9e04f_24 (e : Evidence) :
    confirmed check_3f7309f9e04f_24 e = true ↔ e.sameCase = true ∧ e.common check_3f7309f9e04f_24.head = .yes ∧
      (∃ s ∈ check_3f7309f9e04f_24.items, matched check_3f7309f9e04f_24 e s = true) ∧
      (requiresAll check_3f7309f9e04f_24.mode = true → ∀ s ∈ check_3f7309f9e04f_24.items, accounted check_3f7309f9e04f_24 e s = true) :=
  confirmed_iff check_3f7309f9e04f_24 e
set_option maxRecDepth 4096 in
example : tests check_3f7309f9e04f_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第十六条（节选）　投标人之间不得有下列情形：（一）不同投标人编制的投标文件的实质性内容存在两处以上细节错误一致；（二）不同投标人的投标文件由同一电子设备编制、打包加密或者上传，不同投标人的投标文件由同一投标人的电子设备打印、复印；（三）不同投标人的投标文件由同一投标人送达或者分发；（四）参加投标活动的人员为同一标段其他投标人的在职人员；（五）不同投标人的投标保证金从投标人各自的基本账户转出，但是，所需资金来自同一单位或者个人账户；（六）法律、行政法规规定的其他禁止情形。
连续编号分项核对·列举禁令的行为命中
-/
def check_5a53884468f0_16 : Rule :=
  ⟨"投标人之间不得有下列情形：", .prohibited, ["不同投标人编制的投标文件的实质性内容存在两处以上细节错误一致", "不同投标人的投标文件由同一电子设备编制、打包加密或者上传，不同投标人的投标文件由同一投标人的电子设备打印、复印", "不同投标人的投标文件由同一投标人送达或者分发", "参加投标活动的人员为同一标段其他投标人的在职人员", "不同投标人的投标保证金从投标人各自的基本账户转出，但是，所需资金来自同一单位或者个人账户", "法律、行政法规规定的其他禁止情形"]⟩
theorem rule_5a53884468f0_16 (e : Evidence) :
    confirmed check_5a53884468f0_16 e = true ↔ e.sameCase = true ∧ e.common check_5a53884468f0_16.head = .yes ∧
      (∃ s ∈ check_5a53884468f0_16.items, matched check_5a53884468f0_16 e s = true) ∧
      (requiresAll check_5a53884468f0_16.mode = true → ∀ s ∈ check_5a53884468f0_16.items, accounted check_5a53884468f0_16 e s = true) :=
  confirmed_iff check_5a53884468f0_16 e
set_option maxRecDepth 4096 in
example : tests check_5a53884468f0_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第二十四条（节选）　新建、改建、扩建下列建设项目，申请人应当在申请办理取水许可手续时向审批机关提交具有相应资质的单位编制的建设项目水资源论证报告书：（一）日取地表水五千立方米以上的；（二）日取地下水一百立方米以上以及在地下水限制开采区开采地下水的；（三）水力发电总装机一千千瓦以上的；（四）洗矿、造纸、电镀、印染、规模养殖等污染较大的。
连续编号分项核对·列举事项的分项归属
-/
def check_f60d1610963a_24 : Rule :=
  ⟨"新建、改建、扩建下列建设项目，申请人应当在申请办理取水许可手续时向审批机关提交具有相应资质的单位编制的建设项目水资源论证报告书：", .candidate, ["日取地表水五千立方米以上的", "日取地下水一百立方米以上以及在地下水限制开采区开采地下水的", "水力发电总装机一千千瓦以上的", "洗矿、造纸、电镀、印染、规模养殖等污染较大的"]⟩
theorem rule_f60d1610963a_24 (e : Evidence) :
    confirmed check_f60d1610963a_24 e = true ↔ e.sameCase = true ∧ e.common check_f60d1610963a_24.head = .yes ∧
      (∃ s ∈ check_f60d1610963a_24.items, matched check_f60d1610963a_24 e s = true) ∧
      (requiresAll check_f60d1610963a_24.mode = true → ∀ s ∈ check_f60d1610963a_24.items, accounted check_f60d1610963a_24 e s = true) :=
  confirmed_iff check_f60d1610963a_24 e
set_option maxRecDepth 4096 in
example : tests check_f60d1610963a_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第二十八条（节选）　消费者与经营者因商品和服务质量发生争议需要进行检测、鉴定的，可以由下列机构进行检测、鉴定，所需费用由责任方承担：（一）双方约定的检测、鉴定机构；（二）国家法定的检测、鉴定机构；（三）受理投诉的行政部门、消费者委员会指定的检测、鉴定机构。
连续编号分项核对·列举事项的分项归属
-/
def check_4b7ae1f89117_28 : Rule :=
  ⟨"消费者与经营者因商品和服务质量发生争议需要进行检测、鉴定的，可以由下列机构进行检测、鉴定，所需费用由责任方承担：", .candidate, ["双方约定的检测、鉴定机构", "国家法定的检测、鉴定机构", "受理投诉的行政部门、消费者委员会指定的检测、鉴定机构"]⟩
theorem rule_4b7ae1f89117_28 (e : Evidence) :
    confirmed check_4b7ae1f89117_28 e = true ↔ e.sameCase = true ∧ e.common check_4b7ae1f89117_28.head = .yes ∧
      (∃ s ∈ check_4b7ae1f89117_28.items, matched check_4b7ae1f89117_28 e s = true) ∧
      (requiresAll check_4b7ae1f89117_28.mode = true → ∀ s ∈ check_4b7ae1f89117_28.items, accounted check_4b7ae1f89117_28 e s = true) :=
  confirmed_iff check_4b7ae1f89117_28 e
set_option maxRecDepth 4096 in
example : tests check_4b7ae1f89117_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第三十六条（节选）　行政机关有下列情形之一的，由上级机关责令限期改正：（一）擅自调整规划纲要内容和实施步骤的；（二）组织编制的专项规划，不符合规划纲要要求的；（三）未按照本条例规定制订实施规划纲要年度工作计划的；（四）未按照本条例规定定期报告本地区、本部门实施规划纲要工作进展情况的；（五）其他不符合规划纲要总体要求，出现重大失误造成严重后果的。
连续编号分项核对·择一事由的触发
-/
def check_7ac62ae1d96d_36 : Rule :=
  ⟨"行政机关有下列情形之一的，由上级机关责令限期改正：", .reason, ["擅自调整规划纲要内容和实施步骤的", "组织编制的专项规划，不符合规划纲要要求的", "未按照本条例规定制订实施规划纲要年度工作计划的", "未按照本条例规定定期报告本地区、本部门实施规划纲要工作进展情况的", "其他不符合规划纲要总体要求，出现重大失误造成严重后果的"]⟩
theorem rule_7ac62ae1d96d_36 (e : Evidence) :
    confirmed check_7ac62ae1d96d_36 e = true ↔ e.sameCase = true ∧ e.common check_7ac62ae1d96d_36.head = .yes ∧
      (∃ s ∈ check_7ac62ae1d96d_36.items, matched check_7ac62ae1d96d_36 e s = true) ∧
      (requiresAll check_7ac62ae1d96d_36.mode = true → ∀ s ∈ check_7ac62ae1d96d_36.items, accounted check_7ac62ae1d96d_36 e s = true) :=
  confirmed_iff check_7ac62ae1d96d_36 e
set_option maxRecDepth 4096 in
example : tests check_7ac62ae1d96d_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第十四条（节选）　根据立地条件，以及母树、幼苗幼树、萌蘖根株等情况，封山育林可分为以下类型和确定相应的封育年限：（一）乔木型，封育年限六至八年；（二）乔灌型，封育年限五至七年；（三）灌木型，封育年限四至五年；（四）竹林型，封育年限四至五年；（五）灌草型，封育年限二至四年。
连续编号分项核对·列举事项的分项归属
-/
def check_5507fd7bc510_14 : Rule :=
  ⟨"根据立地条件，以及母树、幼苗幼树、萌蘖根株等情况，封山育林可分为以下类型和确定相应的封育年限：", .candidate, ["乔木型，封育年限六至八年", "乔灌型，封育年限五至七年", "灌木型，封育年限四至五年", "竹林型，封育年限四至五年", "灌草型，封育年限二至四年"]⟩
theorem rule_5507fd7bc510_14 (e : Evidence) :
    confirmed check_5507fd7bc510_14 e = true ↔ e.sameCase = true ∧ e.common check_5507fd7bc510_14.head = .yes ∧
      (∃ s ∈ check_5507fd7bc510_14.items, matched check_5507fd7bc510_14 e s = true) ∧
      (requiresAll check_5507fd7bc510_14.mode = true → ∀ s ∈ check_5507fd7bc510_14.items, accounted check_5507fd7bc510_14 e s = true) :=
  confirmed_iff check_5507fd7bc510_14 e
set_option maxRecDepth 4096 in
example : tests check_5507fd7bc510_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第二十七条（节选）　设立优质岭南中药材生产基地，应当因地制宜、合理布局，并符合以下条件：（一）具有适宜种植岭南中药材的地理、土壤、气候等自然条件；（二）已经形成科学的种植方法、良好的质量控制方法，具有一定的资源、技术和效益等优势；（三）属于生产道地、珍贵、濒危、渐危岭南中药材的特定地区，或者已经形成种植规模、在中药材市场占有较高份额的岭南中药材主产地区；（四）生产的岭南中药材应当以药用为主或者优先作为药用。
连续编号分项核对·逐项要求的履行记录
-/
def check_9a527fc6e3f4_27 : Rule :=
  ⟨"设立优质岭南中药材生产基地，应当因地制宜、合理布局，并符合以下条件：", .duty, ["具有适宜种植岭南中药材的地理、土壤、气候等自然条件", "已经形成科学的种植方法、良好的质量控制方法，具有一定的资源、技术和效益等优势", "属于生产道地、珍贵、濒危、渐危岭南中药材的特定地区，或者已经形成种植规模、在中药材市场占有较高份额的岭南中药材主产地区", "生产的岭南中药材应当以药用为主或者优先作为药用"]⟩
theorem rule_9a527fc6e3f4_27 (e : Evidence) :
    confirmed check_9a527fc6e3f4_27 e = true ↔ e.sameCase = true ∧ e.common check_9a527fc6e3f4_27.head = .yes ∧
      (∃ s ∈ check_9a527fc6e3f4_27.items, matched check_9a527fc6e3f4_27 e s = true) ∧
      (requiresAll check_9a527fc6e3f4_27.mode = true → ∀ s ∈ check_9a527fc6e3f4_27.items, accounted check_9a527fc6e3f4_27 e s = true) :=
  confirmed_iff check_9a527fc6e3f4_27 e
set_option maxRecDepth 4096 in
example : tests check_9a527fc6e3f4_27 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第五十三条（节选）　县级以上人民政府市场监督管理部门应当依法查处下列行为：（一）擅自扩大岭南中药材商标使用范围；（二）非法转让或者未经许可使用岭南中药材商标；（三）擅自使用、伪造地理标志名称或者专用标志；（四）使用与专用标志相近、易产生误解的名称或者标识以及可能误导消费者的文字或者图案标识，造成消费者误认。
连续编号分项核对·列举事项的分项归属
-/
def check_9a527fc6e3f4_53 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门应当依法查处下列行为：", .candidate, ["擅自扩大岭南中药材商标使用范围", "非法转让或者未经许可使用岭南中药材商标", "擅自使用、伪造地理标志名称或者专用标志", "使用与专用标志相近、易产生误解的名称或者标识以及可能误导消费者的文字或者图案标识，造成消费者误认"]⟩
theorem rule_9a527fc6e3f4_53 (e : Evidence) :
    confirmed check_9a527fc6e3f4_53 e = true ↔ e.sameCase = true ∧ e.common check_9a527fc6e3f4_53.head = .yes ∧
      (∃ s ∈ check_9a527fc6e3f4_53.items, matched check_9a527fc6e3f4_53 e s = true) ∧
      (requiresAll check_9a527fc6e3f4_53.mode = true → ∀ s ∈ check_9a527fc6e3f4_53.items, accounted check_9a527fc6e3f4_53 e s = true) :=
  confirmed_iff check_9a527fc6e3f4_53 e
set_option maxRecDepth 4096 in
example : tests check_9a527fc6e3f4_53 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f406eb3412
原文节选
第三条（节选）　工会依法维护劳动者的合法权益，对用人单位遵守劳动法律、法规的下列情况进行监督：（一）劳动者平等就业权利保障规定的执行情况；（二）劳动合同的订立、履行、变更、终止、解除等有关劳动合同规定的执行情况；（三）集体合同的订立、履行、变更、续签等有关集体合同规定的执行情况；（四）有关工作时间、休息、休假规定的执行情况；（五）工资支付形式和发放时间、加班工资、最低工资标准等有关工资报酬规定的执行情况；（六）有关劳动安全卫生、职工伤亡和职业病危害处理规定的执行情况；（七）有关职工养老、工伤、失业、医疗、计划生育等社会保险、福利待遇规定的执行情况；（八）有关女职工和未成年工劳动保护规定的执行情况；（九）有关职业培训和职业技能考核规定的执行情况；（十）其他法律、法规有关规定的执行情况。
连续编号分项核对·列举事项的分项归属
-/
def check_b96782351f07_3 : Rule :=
  ⟨"工会依法维护劳动者的合法权益，对用人单位遵守劳动法律、法规的下列情况进行监督：", .candidate, ["劳动者平等就业权利保障规定的执行情况", "劳动合同的订立、履行、变更、终止、解除等有关劳动合同规定的执行情况", "集体合同的订立、履行、变更、续签等有关集体合同规定的执行情况", "有关工作时间、休息、休假规定的执行情况", "工资支付形式和发放时间、加班工资、最低工资标准等有关工资报酬规定的执行情况", "有关劳动安全卫生、职工伤亡和职业病危害处理规定的执行情况", "有关职工养老、工伤、失业、医疗、计划生育等社会保险、福利待遇规定的执行情况", "有关女职工和未成年工劳动保护规定的执行情况", "有关职业培训和职业技能考核规定的执行情况", "其他法律、法规有关规定的执行情况"]⟩
theorem rule_b96782351f07_3 (e : Evidence) :
    confirmed check_b96782351f07_3 e = true ↔ e.sameCase = true ∧ e.common check_b96782351f07_3.head = .yes ∧
      (∃ s ∈ check_b96782351f07_3.items, matched check_b96782351f07_3 e s = true) ∧
      (requiresAll check_b96782351f07_3.mode = true → ∀ s ∈ check_b96782351f07_3.items, accounted check_b96782351f07_3 e s = true) :=
  confirmed_iff check_b96782351f07_3 e
set_option maxRecDepth 4096 in
example : tests check_b96782351f07_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第十六条（节选）　县级以上人民政府应当对已认定的传统工艺美术品种和技艺，采取下列保护措施：（一）搜集、整理、建立档案；（二）征集、收藏优秀代表作品；（三）工艺技术需要保密的，依法确定密级；（四）资助研究、培养人才；（五）根据传统工艺美术品种和技艺自身特性所需的其他必要保护措施。
连续编号分项核对·逐项要求的履行记录
-/
def check_b2616f76cfd7_16 : Rule :=
  ⟨"县级以上人民政府应当对已认定的传统工艺美术品种和技艺，采取下列保护措施：", .duty, ["搜集、整理、建立档案", "征集、收藏优秀代表作品", "工艺技术需要保密的，依法确定密级", "资助研究、培养人才", "根据传统工艺美术品种和技艺自身特性所需的其他必要保护措施"]⟩
theorem rule_b2616f76cfd7_16 (e : Evidence) :
    confirmed check_b2616f76cfd7_16 e = true ↔ e.sameCase = true ∧ e.common check_b2616f76cfd7_16.head = .yes ∧
      (∃ s ∈ check_b2616f76cfd7_16.items, matched check_b2616f76cfd7_16 e s = true) ∧
      (requiresAll check_b2616f76cfd7_16.mode = true → ∀ s ∈ check_b2616f76cfd7_16.items, accounted check_b2616f76cfd7_16 e s = true) :=
  confirmed_iff check_b2616f76cfd7_16 e
set_option maxRecDepth 4096 in
example : tests check_b2616f76cfd7_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第十四条（节选）　用人单位按照有关规定从劳动者工资中代扣下列款项：（一）劳动者应当缴纳的个人所得税；（二）劳动者个人应当缴纳的各项社会保险费和住房公积金；（三）人民法院判决、裁定代扣的抚养费、赡养费、扶养费；（四）法律、法规规定或者双方约定应当代扣的其他款项。
连续编号分项核对·列举事项的分项归属
-/
def check_f9550d03b971_14 : Rule :=
  ⟨"用人单位按照有关规定从劳动者工资中代扣下列款项：", .candidate, ["劳动者应当缴纳的个人所得税", "劳动者个人应当缴纳的各项社会保险费和住房公积金", "人民法院判决、裁定代扣的抚养费、赡养费、扶养费", "法律、法规规定或者双方约定应当代扣的其他款项"]⟩
theorem rule_f9550d03b971_14 (e : Evidence) :
    confirmed check_f9550d03b971_14 e = true ↔ e.sameCase = true ∧ e.common check_f9550d03b971_14.head = .yes ∧
      (∃ s ∈ check_f9550d03b971_14.items, matched check_f9550d03b971_14 e s = true) ∧
      (requiresAll check_f9550d03b971_14.mode = true → ∀ s ∈ check_f9550d03b971_14.items, accounted check_f9550d03b971_14 e s = true) :=
  confirmed_iff check_f9550d03b971_14 e
set_option maxRecDepth 4096 in
example : tests check_f9550d03b971_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第五十六条（节选）　逾期不支付的，责令用人单位按照应付金额百分之五十以上一倍以下的标准计算，向劳动者加付赔偿金：（一）拖欠或者克扣劳动者工资的；（二）支付劳动者工资低于当地最低工资标准的；（三）拒不支付或者不按照规定支付劳动者加班或者延长工作时间工资的。
连续编号分项核对·列举事项的分项归属
-/
def check_f9550d03b971_56 : Rule :=
  ⟨"逾期不支付的，责令用人单位按照应付金额百分之五十以上一倍以下的标准计算，向劳动者加付赔偿金：", .candidate, ["拖欠或者克扣劳动者工资的", "支付劳动者工资低于当地最低工资标准的", "拒不支付或者不按照规定支付劳动者加班或者延长工作时间工资的"]⟩
theorem rule_f9550d03b971_56 (e : Evidence) :
    confirmed check_f9550d03b971_56 e = true ↔ e.sameCase = true ∧ e.common check_f9550d03b971_56.head = .yes ∧
      (∃ s ∈ check_f9550d03b971_56.items, matched check_f9550d03b971_56 e s = true) ∧
      (requiresAll check_f9550d03b971_56.mode = true → ∀ s ∈ check_f9550d03b971_56.items, accounted check_f9550d03b971_56 e s = true) :=
  confirmed_iff check_f9550d03b971_56 e
set_option maxRecDepth 4096 in
example : tests check_f9550d03b971_56 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第二十九条（节选）　监管部门实施监督检查时，可以依法行使下列职权：（一）询问有关人员，要求其提供有关材料；（二）查阅、复制、登记保存有关的合同、销售凭证、账簿、电子文档等资料；（三）查封场所、设施或者财物，扣押财物；（四）法律、法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_4dc9ee201108_29 : Rule :=
  ⟨"监管部门实施监督检查时，可以依法行使下列职权：", .candidate, ["询问有关人员，要求其提供有关材料", "查阅、复制、登记保存有关的合同、销售凭证、账簿、电子文档等资料", "查封场所、设施或者财物，扣押财物", "法律、法规规定的其他职权"]⟩
theorem rule_4dc9ee201108_29 (e : Evidence) :
    confirmed check_4dc9ee201108_29 e = true ↔ e.sameCase = true ∧ e.common check_4dc9ee201108_29.head = .yes ∧
      (∃ s ∈ check_4dc9ee201108_29.items, matched check_4dc9ee201108_29 e s = true) ∧
      (requiresAll check_4dc9ee201108_29.mode = true → ∀ s ∈ check_4dc9ee201108_29.items, accounted check_4dc9ee201108_29 e s = true) :=
  confirmed_iff check_4dc9ee201108_29 e
set_option maxRecDepth 4096 in
example : tests check_4dc9ee201108_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第十一条（节选）　监理单位应当依法对建设工程实施监理，承担下列质量义务：（一）成立项目监理机构，配备相应数量的监理人员；（二）不得指定建筑材料、商品混凝土、混凝土预制构件、建筑构配件和设备的生产、供应单位；（三）发现勘察设计文件不符合工程建设技术标准的，及时责令施工单位停止执行，告知建设单位由建设单位处理，发现违反法律、法规和工程建设强制性标准问题的，报住房城乡建设主管部门或者交通运输、水行政等主管部门处理；（四）发现建筑材料、商品混凝土、混凝土预制构件、建筑构配件和设备存在质量问题的，及时要求施工单位停止使用；（五）发现施工单位不按照审查合格的施工图设计文件施工或者有其他违法违规行为的，及时予以制止；（六）不得执行建设单位发出的违反法律、法规和工程建设强制性标准的指令；（七）按照技术标准和国家有关规定组织或者参加工程质量验收和工程竣工验收；对涉及结构安全和主要使用功能的重要部位、重要环节的隐蔽工程验收，提前报告有关行政主管部门或者其委托的工程质量监督机构；（八）按月向有关行政主管部门或者其委托的工程质量监督机构提交工程质量监理报告。
连续编号分项核对·逐项要求的履行记录
-/
def check_fd2496bc8ea2_11 : Rule :=
  ⟨"监理单位应当依法对建设工程实施监理，承担下列质量义务：", .duty, ["成立项目监理机构，配备相应数量的监理人员", "不得指定建筑材料、商品混凝土、混凝土预制构件、建筑构配件和设备的生产、供应单位", "发现勘察设计文件不符合工程建设技术标准的，及时责令施工单位停止执行，告知建设单位由建设单位处理，发现违反法律、法规和工程建设强制性标准问题的，报住房城乡建设主管部门或者交通运输、水行政等主管部门处理", "发现建筑材料、商品混凝土、混凝土预制构件、建筑构配件和设备存在质量问题的，及时要求施工单位停止使用", "发现施工单位不按照审查合格的施工图设计文件施工或者有其他违法违规行为的，及时予以制止", "不得执行建设单位发出的违反法律、法规和工程建设强制性标准的指令", "按照技术标准和国家有关规定组织或者参加工程质量验收和工程竣工验收；对涉及结构安全和主要使用功能的重要部位、重要环节的隐蔽工程验收，提前报告有关行政主管部门或者其委托的工程质量监督机构", "按月向有关行政主管部门或者其委托的工程质量监督机构提交工程质量监理报告"]⟩
theorem rule_fd2496bc8ea2_11 (e : Evidence) :
    confirmed check_fd2496bc8ea2_11 e = true ↔ e.sameCase = true ∧ e.common check_fd2496bc8ea2_11.head = .yes ∧
      (∃ s ∈ check_fd2496bc8ea2_11.items, matched check_fd2496bc8ea2_11 e s = true) ∧
      (requiresAll check_fd2496bc8ea2_11.mode = true → ∀ s ∈ check_fd2496bc8ea2_11.items, accounted check_fd2496bc8ea2_11 e s = true) :=
  confirmed_iff check_fd2496bc8ea2_11 e
set_option maxRecDepth 4096 in
example : tests check_fd2496bc8ea2_11 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第十五条（节选）　县级以上人民政府及发展改革、科技、工业和信息化等有关部门应当结合本地实际，引导支持数字产业基地和园区建设，重点培育下列数字产业集群：（一）新一代电子信息；（二）软件与信息服务；（三）超高清视频显示；（四）半导体与集成电路；（五）智能机器人；（六）区块链与量子信息；（七）数字创意；（八）其他重要数字产业集群。
连续编号分项核对·列举事项的分项归属
-/
def check_d52d99da2583_15 : Rule :=
  ⟨"县级以上人民政府及发展改革、科技、工业和信息化等有关部门应当结合本地实际，引导支持数字产业基地和园区建设，重点培育下列数字产业集群：", .candidate, ["新一代电子信息", "软件与信息服务", "超高清视频显示", "半导体与集成电路", "智能机器人", "区块链与量子信息", "数字创意", "其他重要数字产业集群"]⟩
theorem rule_d52d99da2583_15 (e : Evidence) :
    confirmed check_d52d99da2583_15 e = true ↔ e.sameCase = true ∧ e.common check_d52d99da2583_15.head = .yes ∧
      (∃ s ∈ check_d52d99da2583_15.items, matched check_d52d99da2583_15 e s = true) ∧
      (requiresAll check_d52d99da2583_15.mode = true → ∀ s ∈ check_d52d99da2583_15.items, accounted check_d52d99da2583_15 e s = true) :=
  confirmed_iff check_d52d99da2583_15 e
set_option maxRecDepth 4096 in
example : tests check_d52d99da2583_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第十二条（节选）　在遵循公共场所文明礼仪方面，自觉遵守下列规定：（一）着装整洁得体，言行举止文明有礼；（二）遵守公共秩序，有序礼让；（三）等候服务依次排队；（四）爱护公共设施，不得侵占、损毁或者以不恰当方式使用公共设施；（五）在公共场所不得大声喧哗，控制手机及其他电子产品外放音量，避免干扰他人；开展歌舞、健身等活动时，遵守环境噪音管理有关规定；（六）参观展览会、博览会和观看文艺演出、体育比赛等，遵守活动现场秩序，不得乱丢垃圾；成年人教育、引导随行未成年人遵循参观、观看礼仪；（七）其他公共场所文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_74e9b18dd9da_12 : Rule :=
  ⟨"在遵循公共场所文明礼仪方面，自觉遵守下列规定：", .candidate, ["着装整洁得体，言行举止文明有礼", "遵守公共秩序，有序礼让", "等候服务依次排队", "爱护公共设施，不得侵占、损毁或者以不恰当方式使用公共设施", "在公共场所不得大声喧哗，控制手机及其他电子产品外放音量，避免干扰他人；开展歌舞、健身等活动时，遵守环境噪音管理有关规定", "参观展览会、博览会和观看文艺演出、体育比赛等，遵守活动现场秩序，不得乱丢垃圾；成年人教育、引导随行未成年人遵循参观、观看礼仪", "其他公共场所文明行为规范"]⟩
theorem rule_74e9b18dd9da_12 (e : Evidence) :
    confirmed check_74e9b18dd9da_12 e = true ↔ e.sameCase = true ∧ e.common check_74e9b18dd9da_12.head = .yes ∧
      (∃ s ∈ check_74e9b18dd9da_12.items, matched check_74e9b18dd9da_12 e s = true) ∧
      (requiresAll check_74e9b18dd9da_12.mode = true → ∀ s ∈ check_74e9b18dd9da_12.items, accounted check_74e9b18dd9da_12 e s = true) :=
  confirmed_iff check_74e9b18dd9da_12 e
set_option maxRecDepth 4096 in
example : tests check_74e9b18dd9da_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第十五条（节选）　在维护城乡社区公共文明方面，自觉遵守下列规定：（一）遵守村规民约、居民公约、社区管理规约，配合社区工作者、物业服务企业依法依规开展服务和管理工作；（二）邻里之间和睦相处，依法、友善处理矛盾纠纷；（三）不得从建筑物、构筑物内向外抛掷物品；（四）不得违法搭建建筑物、构筑物；（五）遵守电动车消防安全管理有关规定，将电动车停放在安全地点，确保充电安全，不在建筑物内的共用通道、电梯间、楼梯间、安全出口处等公共区域停放电动自行车、电动摩托车和电动三轮车或者为其充电；（六）进行装修装饰作业、文化娱乐、体育锻炼等活动时，遵守作业、作息时间和环境噪声管理等有关规定；（七）其他社区文明行为规范。
连续编号分项核对·列举事项的分项归属
-/
def check_74e9b18dd9da_15 : Rule :=
  ⟨"在维护城乡社区公共文明方面，自觉遵守下列规定：", .candidate, ["遵守村规民约、居民公约、社区管理规约，配合社区工作者、物业服务企业依法依规开展服务和管理工作", "邻里之间和睦相处，依法、友善处理矛盾纠纷", "不得从建筑物、构筑物内向外抛掷物品", "不得违法搭建建筑物、构筑物", "遵守电动车消防安全管理有关规定，将电动车停放在安全地点，确保充电安全，不在建筑物内的共用通道、电梯间、楼梯间、安全出口处等公共区域停放电动自行车、电动摩托车和电动三轮车或者为其充电", "进行装修装饰作业、文化娱乐、体育锻炼等活动时，遵守作业、作息时间和环境噪声管理等有关规定", "其他社区文明行为规范"]⟩
theorem rule_74e9b18dd9da_15 (e : Evidence) :
    confirmed check_74e9b18dd9da_15 e = true ↔ e.sameCase = true ∧ e.common check_74e9b18dd9da_15.head = .yes ∧
      (∃ s ∈ check_74e9b18dd9da_15.items, matched check_74e9b18dd9da_15 e s = true) ∧
      (requiresAll check_74e9b18dd9da_15.mode = true → ∀ s ∈ check_74e9b18dd9da_15.items, accounted check_74e9b18dd9da_15 e s = true) :=
  confirmed_iff check_74e9b18dd9da_15 e
set_option maxRecDepth 4096 in
example : tests check_74e9b18dd9da_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省新型农村集体经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb04d6b3437
原文节选
第八条（节选）　各级人民政府和有关部门应当支持和指导农村集体经济组织通过多种途径提高农村集体经济效益，因地制宜创新发展模式，主要有：（一）与国有企业、民营企业、农民专业合作社、供销合作社等市场主体开展合作经营；（二）通过村组联合、村村联合或者镇村联合等方式，依法设立或者参与设立公司，集中集约投资、联合发展；（三）合作或者自主开发经营异地项目，促进土地、资金、技术、管理等资源优势互补和优化配置；（四）通过政府引导、金融机构融资、企业运营、农村集体经济组织入股的方式，依法运营村企合作项目；（五）其他合法、适宜的发展模式。
连续编号分项核对·列举事项的分项归属
-/
def check_dcaef41681b2_8 : Rule :=
  ⟨"各级人民政府和有关部门应当支持和指导农村集体经济组织通过多种途径提高农村集体经济效益，因地制宜创新发展模式，主要有：", .candidate, ["与国有企业、民营企业、农民专业合作社、供销合作社等市场主体开展合作经营", "通过村组联合、村村联合或者镇村联合等方式，依法设立或者参与设立公司，集中集约投资、联合发展", "合作或者自主开发经营异地项目，促进土地、资金、技术、管理等资源优势互补和优化配置", "通过政府引导、金融机构融资、企业运营、农村集体经济组织入股的方式，依法运营村企合作项目", "其他合法、适宜的发展模式"]⟩
theorem rule_dcaef41681b2_8 (e : Evidence) :
    confirmed check_dcaef41681b2_8 e = true ↔ e.sameCase = true ∧ e.common check_dcaef41681b2_8.head = .yes ∧
      (∃ s ∈ check_dcaef41681b2_8.items, matched check_dcaef41681b2_8 e s = true) ∧
      (requiresAll check_dcaef41681b2_8.mode = true → ∀ s ∈ check_dcaef41681b2_8.items, accounted check_dcaef41681b2_8 e s = true) :=
  confirmed_iff check_dcaef41681b2_8 e
set_option maxRecDepth 4096 in
example : tests check_dcaef41681b2_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第七条（节选）　各级人民政府和有关部门对有下列情况之一成绩显著的组织和个人，给予表彰和奖励：（一）教育、帮助未成年人健康成长的；（二）提供、兴建未成年人活动场所或者设施的；（三）创作出有利于未成年人健康成长的优秀作品的；（四）援救处于危险境地的未成年人的；（五）捐建、捐助未成年人福利机构等支持未成年人福利事业的；（六）预防未成年人违法犯罪的；（七）教育、挽救、改造违法犯罪未成年人的；（八）为残疾、刑满释放、解除教养等未成年人提供就学、就业的；（九）维护未成年人合法权益的；（十）其他推动未成年人保护工作的。
连续编号分项核对·择一事由的触发
-/
def check_a2efe1393b67_7 : Rule :=
  ⟨"各级人民政府和有关部门对有下列情况之一成绩显著的组织和个人，给予表彰和奖励：", .reason, ["教育、帮助未成年人健康成长的", "提供、兴建未成年人活动场所或者设施的", "创作出有利于未成年人健康成长的优秀作品的", "援救处于危险境地的未成年人的", "捐建、捐助未成年人福利机构等支持未成年人福利事业的", "预防未成年人违法犯罪的", "教育、挽救、改造违法犯罪未成年人的", "为残疾、刑满释放、解除教养等未成年人提供就学、就业的", "维护未成年人合法权益的", "其他推动未成年人保护工作的"]⟩
theorem rule_a2efe1393b67_7 (e : Evidence) :
    confirmed check_a2efe1393b67_7 e = true ↔ e.sameCase = true ∧ e.common check_a2efe1393b67_7.head = .yes ∧
      (∃ s ∈ check_a2efe1393b67_7.items, matched check_a2efe1393b67_7 e s = true) ∧
      (requiresAll check_a2efe1393b67_7.mode = true → ∀ s ∈ check_a2efe1393b67_7.items, accounted check_a2efe1393b67_7 e s = true) :=
  confirmed_iff check_a2efe1393b67_7 e
set_option maxRecDepth 4096 in
example : tests check_a2efe1393b67_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第十八条（节选）　监督管理部门查处案件时，可以依法行使下列职权：（一）询问有关的生产者、销售者、提供服务者和利害关系人、证明人，并要求其提供有关资料；（二）检查有关的财物、场所，查阅、复制、登记保存有关的合同、原始记录、销售凭证、帐册等资料；（三）查封、扣押有假冒伪劣重大嫌疑的商品以及有关的原材料、半成品、工具、设备；（四）法律、法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_cc1bc7fc310f_18 : Rule :=
  ⟨"监督管理部门查处案件时，可以依法行使下列职权：", .candidate, ["询问有关的生产者、销售者、提供服务者和利害关系人、证明人，并要求其提供有关资料", "检查有关的财物、场所，查阅、复制、登记保存有关的合同、原始记录、销售凭证、帐册等资料", "查封、扣押有假冒伪劣重大嫌疑的商品以及有关的原材料、半成品、工具、设备", "法律、法规规定的其他职权"]⟩
theorem rule_cc1bc7fc310f_18 (e : Evidence) :
    confirmed check_cc1bc7fc310f_18 e = true ↔ e.sameCase = true ∧ e.common check_cc1bc7fc310f_18.head = .yes ∧
      (∃ s ∈ check_cc1bc7fc310f_18.items, matched check_cc1bc7fc310f_18 e s = true) ∧
      (requiresAll check_cc1bc7fc310f_18.mode = true → ∀ s ∈ check_cc1bc7fc310f_18.items, accounted check_cc1bc7fc310f_18 e s = true) :=
  confirmed_iff check_cc1bc7fc310f_18 e
set_option maxRecDepth 4096 in
example : tests check_cc1bc7fc310f_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第二条（节选）　本省行政区域内下列水利工程的管理、保护和利用适用本条例：（一）防洪、防潮、排涝工程；（二）蓄水、引水、供水、提水和农业灌溉工程；（三）防渍、治碱工程；（四）水利水电工程；（五）水土保持工程；（六）水文勘测、三防（防汛、防风、防旱）通讯工程；（七）其他水资源保护、利用和防治水害的工程。
连续编号分项核对·列举事项的分项归属
-/
def check_986893156eb5_2 : Rule :=
  ⟨"本省行政区域内下列水利工程的管理、保护和利用适用本条例：", .candidate, ["防洪、防潮、排涝工程", "蓄水、引水、供水、提水和农业灌溉工程", "防渍、治碱工程", "水利水电工程", "水土保持工程", "水文勘测、三防（防汛、防风、防旱）通讯工程", "其他水资源保护、利用和防治水害的工程"]⟩
theorem rule_986893156eb5_2 (e : Evidence) :
    confirmed check_986893156eb5_2 e = true ↔ e.sameCase = true ∧ e.common check_986893156eb5_2.head = .yes ∧
      (∃ s ∈ check_986893156eb5_2.items, matched check_986893156eb5_2 e s = true) ∧
      (requiresAll check_986893156eb5_2.mode = true → ∀ s ∈ check_986893156eb5_2.items, accounted check_986893156eb5_2 e s = true) :=
  confirmed_iff check_986893156eb5_2 e
set_option maxRecDepth 4096 in
example : tests check_986893156eb5_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第二十一条（节选）　下列区域不得设置消纳场或者专门存放地：（一）饮用水水源保护区、自然保护区、地质公园、森林公园、湿地公园、泥石流易发区和崩塌、滑坡危险区；（二）河道、湖泊和水利工程管理范围；（三）危及铁路、公路等设施安全的区域；（四）危及基础设施、公共设施、工矿企业、居民生活和防洪等安全的区域；（五）其他依法不能设置消纳场或者专门存放地的区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_ffbf3ebc24fb_21 : Rule :=
  ⟨"下列区域不得设置消纳场或者专门存放地：", .prohibited, ["饮用水水源保护区、自然保护区、地质公园、森林公园、湿地公园、泥石流易发区和崩塌、滑坡危险区", "河道、湖泊和水利工程管理范围", "危及铁路、公路等设施安全的区域", "危及基础设施、公共设施、工矿企业、居民生活和防洪等安全的区域", "其他依法不能设置消纳场或者专门存放地的区域"]⟩
theorem rule_ffbf3ebc24fb_21 (e : Evidence) :
    confirmed check_ffbf3ebc24fb_21 e = true ↔ e.sameCase = true ∧ e.common check_ffbf3ebc24fb_21.head = .yes ∧
      (∃ s ∈ check_ffbf3ebc24fb_21.items, matched check_ffbf3ebc24fb_21 e s = true) ∧
      (requiresAll check_ffbf3ebc24fb_21.mode = true → ∀ s ∈ check_ffbf3ebc24fb_21.items, accounted check_ffbf3ebc24fb_21 e s = true) :=
  confirmed_iff check_ffbf3ebc24fb_21 e
set_option maxRecDepth 4096 in
example : tests check_ffbf3ebc24fb_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第二十八条（节选）　水文测站所在地人民政府应当根据国家水文技术标准，按照以下要求划定水文监测环境的保护范围，并在保护范围边界设立地面标志：（一）东江、西江、北江、韩江、榕江、练江、鉴江、漠阳江、九州江和其他集水面积大于三千平方公里的河流，珠江、韩江三角洲网河区重要干流水道的监测河段以及国家重要水文站所在河段，以水文基本监测断面的上、下游各一千米为边界，其他河流以水文基本监测断面的上、下游各五百米为边界；（二）沿海风暴潮位站以基本监测断面周围二百米为边界；（三）水文监测场地以监测场地周围三十米、其他监测设施周围二十米为边界。
连续编号分项核对·列举事项的分项归属
-/
def check_a1b48d54ba55_28 : Rule :=
  ⟨"水文测站所在地人民政府应当根据国家水文技术标准，按照以下要求划定水文监测环境的保护范围，并在保护范围边界设立地面标志：", .candidate, ["东江、西江、北江、韩江、榕江、练江、鉴江、漠阳江、九州江和其他集水面积大于三千平方公里的河流，珠江、韩江三角洲网河区重要干流水道的监测河段以及国家重要水文站所在河段，以水文基本监测断面的上、下游各一千米为边界，其他河流以水文基本监测断面的上、下游各五百米为边界", "沿海风暴潮位站以基本监测断面周围二百米为边界", "水文监测场地以监测场地周围三十米、其他监测设施周围二十米为边界"]⟩
theorem rule_a1b48d54ba55_28 (e : Evidence) :
    confirmed check_a1b48d54ba55_28 e = true ↔ e.sameCase = true ∧ e.common check_a1b48d54ba55_28.head = .yes ∧
      (∃ s ∈ check_a1b48d54ba55_28.items, matched check_a1b48d54ba55_28 e s = true) ∧
      (requiresAll check_a1b48d54ba55_28.mode = true → ∀ s ∈ check_a1b48d54ba55_28.items, accounted check_a1b48d54ba55_28 e s = true) :=
  confirmed_iff check_a1b48d54ba55_28 e
set_option maxRecDepth 4096 in
example : tests check_a1b48d54ba55_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第五十一条（节选）　本条例下列用语的含义是：（一）河道采砂是指在河道（含水库库区、湖泊）管理范围内采挖砂、石、土等的行为；（二）采砂作业工具是指采砂船舶、挖掘机械、吊杆机械、分离机械及其他相关机械和工具；（三）采砂船舶是指具有采砂功能的各类排水或者非排水的船、艇、筏以及其他水上移动装置。
连续编号分项核对·列举事项的分项归属
-/
def check_bdb86caab565_51 : Rule :=
  ⟨"本条例下列用语的含义是：", .candidate, ["河道采砂是指在河道（含水库库区、湖泊）管理范围内采挖砂、石、土等的行为", "采砂作业工具是指采砂船舶、挖掘机械、吊杆机械、分离机械及其他相关机械和工具", "采砂船舶是指具有采砂功能的各类排水或者非排水的船、艇、筏以及其他水上移动装置"]⟩
theorem rule_bdb86caab565_51 (e : Evidence) :
    confirmed check_bdb86caab565_51 e = true ↔ e.sameCase = true ∧ e.common check_bdb86caab565_51.head = .yes ∧
      (∃ s ∈ check_bdb86caab565_51.items, matched check_bdb86caab565_51 e s = true) ∧
      (requiresAll check_bdb86caab565_51.mode = true → ∀ s ∈ check_bdb86caab565_51.items, accounted check_bdb86caab565_51 e s = true) :=
  confirmed_iff check_bdb86caab565_51 e
set_option maxRecDepth 4096 in
example : tests check_bdb86caab565_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第二十七条（节选）　办理渔业船舶所有权注销登记的，所有人应当填写注销登记申请表，并向发证机关交回下列材料：（一）渔业船舶所有权登记证书；（二）渔业船舶国籍证书。
连续编号分项核对·列举事项的分项归属
-/
def check_1f04223f90c3_27 : Rule :=
  ⟨"办理渔业船舶所有权注销登记的，所有人应当填写注销登记申请表，并向发证机关交回下列材料：", .candidate, ["渔业船舶所有权登记证书", "渔业船舶国籍证书"]⟩
theorem rule_1f04223f90c3_27 (e : Evidence) :
    confirmed check_1f04223f90c3_27 e = true ↔ e.sameCase = true ∧ e.common check_1f04223f90c3_27.head = .yes ∧
      (∃ s ∈ check_1f04223f90c3_27.items, matched check_1f04223f90c3_27 e s = true) ∧
      (requiresAll check_1f04223f90c3_27.mode = true → ∀ s ∈ check_1f04223f90c3_27.items, accounted check_1f04223f90c3_27 e s = true) :=
  confirmed_iff check_1f04223f90c3_27 e
set_option maxRecDepth 4096 in
example : tests check_1f04223f90c3_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第五十条（节选）　下列公共场所禁止吸烟：（一）城市市区室内公共场所和室内公共办公场所；（二）托儿所、幼儿园、中小学校、少年宫、青少年活动中心、教育培训机构以及儿童福利院等以未成年人为主要活动人群的公共场所；（三）各级各类医疗卫生机构的室内区域、妇幼保健机构和儿童医院；（四）体育场馆室内的观众坐席和比赛区域、健身场所室内的运动区域；（五）公共交通工具和公共电梯内；（六）根据举办大型活动需要设立的临时禁止吸烟区域；（七）法律、法规、规章规定的其他公共场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_27e71cb82a11_50 : Rule :=
  ⟨"下列公共场所禁止吸烟：", .prohibited, ["城市市区室内公共场所和室内公共办公场所", "托儿所、幼儿园、中小学校、少年宫、青少年活动中心、教育培训机构以及儿童福利院等以未成年人为主要活动人群的公共场所", "各级各类医疗卫生机构的室内区域、妇幼保健机构和儿童医院", "体育场馆室内的观众坐席和比赛区域、健身场所室内的运动区域", "公共交通工具和公共电梯内", "根据举办大型活动需要设立的临时禁止吸烟区域", "法律、法规、规章规定的其他公共场所"]⟩
theorem rule_27e71cb82a11_50 (e : Evidence) :
    confirmed check_27e71cb82a11_50 e = true ↔ e.sameCase = true ∧ e.common check_27e71cb82a11_50.head = .yes ∧
      (∃ s ∈ check_27e71cb82a11_50.items, matched check_27e71cb82a11_50 e s = true) ∧
      (requiresAll check_27e71cb82a11_50.mode = true → ∀ s ∈ check_27e71cb82a11_50.items, accounted check_27e71cb82a11_50 e s = true) :=
  confirmed_iff check_27e71cb82a11_50 e
set_option maxRecDepth 4096 in
example : tests check_27e71cb82a11_50 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第二十条（节选）　禁止销售、出租有下列情形的特种设备及相关产品：（一）未取得许可生产的；（二）未经检验或者检验不合格的；（三）国家或者省明令淘汰、禁止制造、强制报废的。
连续编号分项核对·列举禁令的行为命中
-/
def check_ecbb29321be5_20 : Rule :=
  ⟨"禁止销售、出租有下列情形的特种设备及相关产品：", .prohibited, ["未取得许可生产的", "未经检验或者检验不合格的", "国家或者省明令淘汰、禁止制造、强制报废的"]⟩
theorem rule_ecbb29321be5_20 (e : Evidence) :
    confirmed check_ecbb29321be5_20 e = true ↔ e.sameCase = true ∧ e.common check_ecbb29321be5_20.head = .yes ∧
      (∃ s ∈ check_ecbb29321be5_20.items, matched check_ecbb29321be5_20 e s = true) ∧
      (requiresAll check_ecbb29321be5_20.mode = true → ∀ s ∈ check_ecbb29321be5_20.items, accounted check_ecbb29321be5_20 e s = true) :=
  confirmed_iff check_ecbb29321be5_20 e
set_option maxRecDepth 4096 in
example : tests check_ecbb29321be5_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第八条（节选）　电梯投入使用前，应当按照下列规定明确使用管理人：（一）新安装电梯未移交所有权人的，项目建设单位为使用管理人；（二）自行管理的，所有权人为使用管理人；（三）委托物业服务企业或者其他管理人管理的，受托人为使用管理人；（四）出租配有电梯的场所，可以约定电梯的使用管理人；没有约定的，按照本条第二项、第三项明确电梯使用管理人。
连续编号分项核对·列举事项的分项归属
-/
def check_14da31b3fd67_8 : Rule :=
  ⟨"电梯投入使用前，应当按照下列规定明确使用管理人：", .candidate, ["新安装电梯未移交所有权人的，项目建设单位为使用管理人", "自行管理的，所有权人为使用管理人", "委托物业服务企业或者其他管理人管理的，受托人为使用管理人", "出租配有电梯的场所，可以约定电梯的使用管理人；没有约定的，按照本条第二项、第三项明确电梯使用管理人"]⟩
theorem rule_14da31b3fd67_8 (e : Evidence) :
    confirmed check_14da31b3fd67_8 e = true ↔ e.sameCase = true ∧ e.common check_14da31b3fd67_8.head = .yes ∧
      (∃ s ∈ check_14da31b3fd67_8.items, matched check_14da31b3fd67_8 e s = true) ∧
      (requiresAll check_14da31b3fd67_8.mode = true → ∀ s ∈ check_14da31b3fd67_8.items, accounted check_14da31b3fd67_8 e s = true) :=
  confirmed_iff check_14da31b3fd67_8 e
set_option maxRecDepth 4096 in
example : tests check_14da31b3fd67_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第二十七条（节选）　电梯更新、改造、修理费用按照以下规定解决：（一）已交存住宅专项维修资金但未划转业主大会管理的，由使用管理人持有关资料向住房和城乡建设部门申请列支，住房和城乡建设部门审核同意后，向专户管理银行发出划转住宅专项维修资金的通知；（二）已交存住宅专项维修资金且已划转业主大会管理的，由使用管理人提请业主委员会审核同意，并报住房和城乡建设部门备案，由业主委员会向专户管理银行发出划转住宅专项维修资金的通知；（三）使用公有住房住宅专项维修资金的，由使用管理人报负责管理公有住房住宅专项维修资金的部门审核同意，由负责管理公有住房住宅专项维修资金的部门向专户管理银行发出划转住宅专项维修资金的通知；（四）未交存住宅专项维修资金或者住宅专项维修资金交存不足的，由电梯所有权人承担；属于共有的，由共有权人依照法律、法规以及国家和省的有关规定分摊相关费用，电梯共有权人依法另有约定的从其约定。
连续编号分项核对·列举事项的分项归属
-/
def check_14da31b3fd67_27 : Rule :=
  ⟨"电梯更新、改造、修理费用按照以下规定解决：", .candidate, ["已交存住宅专项维修资金但未划转业主大会管理的，由使用管理人持有关资料向住房和城乡建设部门申请列支，住房和城乡建设部门审核同意后，向专户管理银行发出划转住宅专项维修资金的通知", "已交存住宅专项维修资金且已划转业主大会管理的，由使用管理人提请业主委员会审核同意，并报住房和城乡建设部门备案，由业主委员会向专户管理银行发出划转住宅专项维修资金的通知", "使用公有住房住宅专项维修资金的，由使用管理人报负责管理公有住房住宅专项维修资金的部门审核同意，由负责管理公有住房住宅专项维修资金的部门向专户管理银行发出划转住宅专项维修资金的通知", "未交存住宅专项维修资金或者住宅专项维修资金交存不足的，由电梯所有权人承担；属于共有的，由共有权人依照法律、法规以及国家和省的有关规定分摊相关费用，电梯共有权人依法另有约定的从其约定"]⟩
theorem rule_14da31b3fd67_27 (e : Evidence) :
    confirmed check_14da31b3fd67_27 e = true ↔ e.sameCase = true ∧ e.common check_14da31b3fd67_27.head = .yes ∧
      (∃ s ∈ check_14da31b3fd67_27.items, matched check_14da31b3fd67_27 e s = true) ∧
      (requiresAll check_14da31b3fd67_27.mode = true → ∀ s ∈ check_14da31b3fd67_27.items, accounted check_14da31b3fd67_27 e s = true) :=
  confirmed_iff check_14da31b3fd67_27 e
set_option maxRecDepth 4096 in
example : tests check_14da31b3fd67_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第三十二条（节选）　各级盐业行政主管部门和工商行政管理、质量技术监督、卫生行政、公安等部门按其职责查处盐业违法行为时，可以行使下列职权：（一）对违法生产、加工、储运、购销盐产品，制售假冒伪劣盐产品，违法购买、调运省外的盐产品（包括到达本省铁路货运站场、铁路专线、港口码头的伪报货物品名和收货人的盐产品，已经交付收货人或者尚未交付收货人的盐产品，省外单位、企业或者个人直接违法调运的盐产品）的违法行为进行检查，并依法暂扣盐产品和制假设备，必备时，经行政执法部门负责人批准，可以暂扣运盐工具；（二）查阅、复制与盐业违法行为有关的运输票据，合同、销售凭证、帐册等资料，询问违法当事人及向有关单位或者个人调查取证；（三）对查获的违法盐产品或者其他违法物品，经调查并公告后仍无法查明违法当事人的，按无主货物依法收缴；（四）法律、法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_c7a0b5ac66f3_32 : Rule :=
  ⟨"各级盐业行政主管部门和工商行政管理、质量技术监督、卫生行政、公安等部门按其职责查处盐业违法行为时，可以行使下列职权：", .candidate, ["对违法生产、加工、储运、购销盐产品，制售假冒伪劣盐产品，违法购买、调运省外的盐产品（包括到达本省铁路货运站场、铁路专线、港口码头的伪报货物品名和收货人的盐产品，已经交付收货人或者尚未交付收货人的盐产品，省外单位、企业或者个人直接违法调运的盐产品）的违法行为进行检查，并依法暂扣盐产品和制假设备，必备时，经行政执法部门负责人批准，可以暂扣运盐工具", "查阅、复制与盐业违法行为有关的运输票据，合同、销售凭证、帐册等资料，询问违法当事人及向有关单位或者个人调查取证", "对查获的违法盐产品或者其他违法物品，经调查并公告后仍无法查明违法当事人的，按无主货物依法收缴", "法律、法规规定的其他职权"]⟩
theorem rule_c7a0b5ac66f3_32 (e : Evidence) :
    confirmed check_c7a0b5ac66f3_32 e = true ↔ e.sameCase = true ∧ e.common check_c7a0b5ac66f3_32.head = .yes ∧
      (∃ s ∈ check_c7a0b5ac66f3_32.items, matched check_c7a0b5ac66f3_32 e s = true) ∧
      (requiresAll check_c7a0b5ac66f3_32.mode = true → ∀ s ∈ check_c7a0b5ac66f3_32.items, accounted check_c7a0b5ac66f3_32 e s = true) :=
  confirmed_iff check_c7a0b5ac66f3_32 e
set_option maxRecDepth 4096 in
example : tests check_c7a0b5ac66f3_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第二十一条（节选）　县级以上人民政府对本省户籍的以下老年人、残疾人以及未成年人给予特困人员供养：（一）无劳动能力、无生活来源且无法定赡养、抚养、扶养义务人的；（二）无劳动能力、无生活来源且其法定赡养、抚养、扶养义务人无赡养、抚养、扶养能力的。
连续编号分项核对·列举事项的分项归属
-/
def check_8df9b92c80c1_21 : Rule :=
  ⟨"县级以上人民政府对本省户籍的以下老年人、残疾人以及未成年人给予特困人员供养：", .candidate, ["无劳动能力、无生活来源且无法定赡养、抚养、扶养义务人的", "无劳动能力、无生活来源且其法定赡养、抚养、扶养义务人无赡养、抚养、扶养能力的"]⟩
theorem rule_8df9b92c80c1_21 (e : Evidence) :
    confirmed check_8df9b92c80c1_21 e = true ↔ e.sameCase = true ∧ e.common check_8df9b92c80c1_21.head = .yes ∧
      (∃ s ∈ check_8df9b92c80c1_21.items, matched check_8df9b92c80c1_21 e s = true) ∧
      (requiresAll check_8df9b92c80c1_21.mode = true → ∀ s ∈ check_8df9b92c80c1_21.items, accounted check_8df9b92c80c1_21 e s = true) :=
  confirmed_iff check_8df9b92c80c1_21 e
set_option maxRecDepth 4096 in
example : tests check_8df9b92c80c1_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第二十二条（节选）　特困人员供养的内容包括：（一）供给粮油、副食品、生活用燃料、服装、被褥等日常生活用品和零用钱；（二）对生活不能自理的给予日常生活、住院等必要的照料；（三）全额资助参加城乡居民基本医疗保险的个人缴费部分；（四）全额救助经基本医疗保险、大病保险及各类补充医疗保险、商业保险等报销后个人负担的合规医疗费用；（五）集中供养的特困人员死亡后的丧葬事宜由供养服务机构办理，分散供养的特困人员死亡后的丧葬事宜由乡镇人民政府、街道办事处委托村民委员会、居民委员会或者其亲属办理；（六）按照国家和省有关规定免除殡葬基本服务费，其余必要的丧葬费用按照特困人员六个月基本生活供养标准从基本生活供养资金中核销。
连续编号分项核对·列举事项的分项归属
-/
def check_8df9b92c80c1_22 : Rule :=
  ⟨"特困人员供养的内容包括：", .candidate, ["供给粮油、副食品、生活用燃料、服装、被褥等日常生活用品和零用钱", "对生活不能自理的给予日常生活、住院等必要的照料", "全额资助参加城乡居民基本医疗保险的个人缴费部分", "全额救助经基本医疗保险、大病保险及各类补充医疗保险、商业保险等报销后个人负担的合规医疗费用", "集中供养的特困人员死亡后的丧葬事宜由供养服务机构办理，分散供养的特困人员死亡后的丧葬事宜由乡镇人民政府、街道办事处委托村民委员会、居民委员会或者其亲属办理", "按照国家和省有关规定免除殡葬基本服务费，其余必要的丧葬费用按照特困人员六个月基本生活供养标准从基本生活供养资金中核销"]⟩
theorem rule_8df9b92c80c1_22 (e : Evidence) :
    confirmed check_8df9b92c80c1_22 e = true ↔ e.sameCase = true ∧ e.common check_8df9b92c80c1_22.head = .yes ∧
      (∃ s ∈ check_8df9b92c80c1_22.items, matched check_8df9b92c80c1_22 e s = true) ∧
      (requiresAll check_8df9b92c80c1_22.mode = true → ∀ s ∈ check_8df9b92c80c1_22.items, accounted check_8df9b92c80c1_22 e s = true) :=
  confirmed_iff check_8df9b92c80c1_22 e
set_option maxRecDepth 4096 in
example : tests check_8df9b92c80c1_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第三十三条（节选）　下列人员可以按规定享受相关医疗救助：（一）具有本省户籍的最低生活保障家庭成员、特困供养人员、孤儿，以及县级以上人民政府规定且按照有关程序在医疗保障部门备案的特殊困难人员；（二）具有本省户籍的低收入家庭中的老年人、未成年人、重度残疾人和重病患者；（三）具有本地户籍或者符合条件的持本地居住证的常住人口、当年在本省基本医疗保险协议管理医疗机构住院治疗疾病和诊治门诊特定项目，其个人负担的符合规定的医疗费用达到或者超过家庭年可支配总收入的百分之六十，且家庭资产总值低于户籍所在地或者居住地规定的上限的；（四）县级以上人民政府规定的其他特殊困难人员。
连续编号分项核对·列举事项的分项归属
-/
def check_8df9b92c80c1_33 : Rule :=
  ⟨"下列人员可以按规定享受相关医疗救助：", .candidate, ["具有本省户籍的最低生活保障家庭成员、特困供养人员、孤儿，以及县级以上人民政府规定且按照有关程序在医疗保障部门备案的特殊困难人员", "具有本省户籍的低收入家庭中的老年人、未成年人、重度残疾人和重病患者", "具有本地户籍或者符合条件的持本地居住证的常住人口、当年在本省基本医疗保险协议管理医疗机构住院治疗疾病和诊治门诊特定项目，其个人负担的符合规定的医疗费用达到或者超过家庭年可支配总收入的百分之六十，且家庭资产总值低于户籍所在地或者居住地规定的上限的", "县级以上人民政府规定的其他特殊困难人员"]⟩
theorem rule_8df9b92c80c1_33 (e : Evidence) :
    confirmed check_8df9b92c80c1_33 e = true ↔ e.sameCase = true ∧ e.common check_8df9b92c80c1_33.head = .yes ∧
      (∃ s ∈ check_8df9b92c80c1_33.items, matched check_8df9b92c80c1_33 e s = true) ∧
      (requiresAll check_8df9b92c80c1_33.mode = true → ∀ s ∈ check_8df9b92c80c1_33.items, accounted check_8df9b92c80c1_33 e s = true) :=
  confirmed_iff check_8df9b92c80c1_33 e
set_option maxRecDepth 4096 in
example : tests check_8df9b92c80c1_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第三十五条（节选）　医疗救助采取下列方式：（一）对本条例第三十三条第一项规定的人员、通过审批的本条例第三十三条第二项规定的人员参加城乡居民基本医疗保险的个人缴费部分，给予全额资助；参加职工基本医疗保险的个人缴费部分，按照不低于资助参加城乡居民基本医疗保险的水平给予资助；（二）对本条例第三十三条第一项规定的人员，通过审批的本条例第三十三条第二项、第三项、第四项规定的人员，经基本医疗保险、大病保险和其他补充医疗保险支付后，个人及其家庭难以承担的符合规定的基本医疗自负费用，给予补助。
连续编号分项核对·列举事项的分项归属
-/
def check_8df9b92c80c1_35 : Rule :=
  ⟨"医疗救助采取下列方式：", .candidate, ["对本条例第三十三条第一项规定的人员、通过审批的本条例第三十三条第二项规定的人员参加城乡居民基本医疗保险的个人缴费部分，给予全额资助；参加职工基本医疗保险的个人缴费部分，按照不低于资助参加城乡居民基本医疗保险的水平给予资助", "对本条例第三十三条第一项规定的人员，通过审批的本条例第三十三条第二项、第三项、第四项规定的人员，经基本医疗保险、大病保险和其他补充医疗保险支付后，个人及其家庭难以承担的符合规定的基本医疗自负费用，给予补助"]⟩
theorem rule_8df9b92c80c1_35 (e : Evidence) :
    confirmed check_8df9b92c80c1_35 e = true ↔ e.sameCase = true ∧ e.common check_8df9b92c80c1_35.head = .yes ∧
      (∃ s ∈ check_8df9b92c80c1_35.items, matched check_8df9b92c80c1_35 e s = true) ∧
      (requiresAll check_8df9b92c80c1_35.mode = true → ∀ s ∈ check_8df9b92c80c1_35.items, accounted check_8df9b92c80c1_35 e s = true) :=
  confirmed_iff check_8df9b92c80c1_35 e
set_option maxRecDepth 4096 in
example : tests check_8df9b92c80c1_35 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第七十八条（节选）　利用财政性资金设立的高等学校、科研机构等单位的下列财政科研经费支出纳入绩效工资总量并单列管理，不纳入绩效工资总量调控基数：（一）从财政科研经费间接费用中提取的绩效支出；（二）从财政稳定支持科研经费中提取的奖励支出；（三）年薪制高层次人才的薪酬支出。
连续编号分项核对·列举事项的分项归属
-/
def check_85cd4dd0c58e_78 : Rule :=
  ⟨"利用财政性资金设立的高等学校、科研机构等单位的下列财政科研经费支出纳入绩效工资总量并单列管理，不纳入绩效工资总量调控基数：", .candidate, ["从财政科研经费间接费用中提取的绩效支出", "从财政稳定支持科研经费中提取的奖励支出", "年薪制高层次人才的薪酬支出"]⟩
theorem rule_85cd4dd0c58e_78 (e : Evidence) :
    confirmed check_85cd4dd0c58e_78 e = true ↔ e.sameCase = true ∧ e.common check_85cd4dd0c58e_78.head = .yes ∧
      (∃ s ∈ check_85cd4dd0c58e_78.items, matched check_85cd4dd0c58e_78 e s = true) ∧
      (requiresAll check_85cd4dd0c58e_78.mode = true → ∀ s ∈ check_85cd4dd0c58e_78.items, accounted check_85cd4dd0c58e_78 e s = true) :=
  confirmed_iff check_85cd4dd0c58e_78 e
set_option maxRecDepth 4096 in
example : tests check_85cd4dd0c58e_78 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第九十一条（节选）　有违背科研诚信或者科技伦理规范行为的，由有关主管部门或者人员所在单位按照法律法规和有关规定，单独或者合并采取以下处理措施：（一）警告；（二）责令限期改正；（三）一定范围内或者公开通报批评；（四）终止、撤销有关财政性资金支持的科技活动；（五）追回部分或者全部已拨付的财政性资金，没收违法所得；（六）撤销奖励或者称号，追回奖金；（七）取消一定期限内财政性资金支持的科技活动管理资格；（八）禁止一定期限内承担或者参与财政性资金支持的科技活动以及申请相关科技活动行政许可；（九）记入科研诚信严重失信行为档案；（十）其他处理措施。
连续编号分项核对·列举事项的分项归属
-/
def check_85cd4dd0c58e_91 : Rule :=
  ⟨"有违背科研诚信或者科技伦理规范行为的，由有关主管部门或者人员所在单位按照法律法规和有关规定，单独或者合并采取以下处理措施：", .candidate, ["警告", "责令限期改正", "一定范围内或者公开通报批评", "终止、撤销有关财政性资金支持的科技活动", "追回部分或者全部已拨付的财政性资金，没收违法所得", "撤销奖励或者称号，追回奖金", "取消一定期限内财政性资金支持的科技活动管理资格", "禁止一定期限内承担或者参与财政性资金支持的科技活动以及申请相关科技活动行政许可", "记入科研诚信严重失信行为档案", "其他处理措施"]⟩
theorem rule_85cd4dd0c58e_91 (e : Evidence) :
    confirmed check_85cd4dd0c58e_91 e = true ↔ e.sameCase = true ∧ e.common check_85cd4dd0c58e_91.head = .yes ∧
      (∃ s ∈ check_85cd4dd0c58e_91.items, matched check_85cd4dd0c58e_91 e s = true) ∧
      (requiresAll check_85cd4dd0c58e_91.mode = true → ∀ s ∈ check_85cd4dd0c58e_91.items, accounted check_85cd4dd0c58e_91 e s = true) :=
  confirmed_iff check_85cd4dd0c58e_91 e
set_option maxRecDepth 4096 in
example : tests check_85cd4dd0c58e_91 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第二十八条（节选）　指定医疗机构出现下列情形之一，由省人民政府卫生健康主管部门将其移出指定医疗机构名单：（一）提供虚假申请材料的；（二）违反本条例规定造成重大医疗事故的；（三）按照本条例第二十七条规定，被责令改正拒不改正的。
连续编号分项核对·择一事由的触发
-/
def check_8311c39bb2bf_28 : Rule :=
  ⟨"指定医疗机构出现下列情形之一，由省人民政府卫生健康主管部门将其移出指定医疗机构名单：", .reason, ["提供虚假申请材料的", "违反本条例规定造成重大医疗事故的", "按照本条例第二十七条规定，被责令改正拒不改正的"]⟩
theorem rule_8311c39bb2bf_28 (e : Evidence) :
    confirmed check_8311c39bb2bf_28 e = true ↔ e.sameCase = true ∧ e.common check_8311c39bb2bf_28.head = .yes ∧
      (∃ s ∈ check_8311c39bb2bf_28.items, matched check_8311c39bb2bf_28 e s = true) ∧
      (requiresAll check_8311c39bb2bf_28.mode = true → ∀ s ∈ check_8311c39bb2bf_28.items, accounted check_8311c39bb2bf_28 e s = true) :=
  confirmed_iff check_8311c39bb2bf_28 e
set_option maxRecDepth 4096 in
example : tests check_8311c39bb2bf_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第十七条（节选）　县级以上红十字会依法采取下列方式开展公开募捐：（一）组织义演、义卖、义展、义拍等；（二）在公共场所设置红十字募捐箱；（三）设立募集接收点，接受救灾救助物资；（四）通过广播、电视、报刊、网络等媒体发布募捐信息；（五）其他公开募捐方式。
连续编号分项核对·列举事项的分项归属
-/
def check_fc2036c8f60a_17 : Rule :=
  ⟨"县级以上红十字会依法采取下列方式开展公开募捐：", .candidate, ["组织义演、义卖、义展、义拍等", "在公共场所设置红十字募捐箱", "设立募集接收点，接受救灾救助物资", "通过广播、电视、报刊、网络等媒体发布募捐信息", "其他公开募捐方式"]⟩
theorem rule_fc2036c8f60a_17 (e : Evidence) :
    confirmed check_fc2036c8f60a_17 e = true ↔ e.sameCase = true ∧ e.common check_fc2036c8f60a_17.head = .yes ∧
      (∃ s ∈ check_fc2036c8f60a_17.items, matched check_fc2036c8f60a_17 e s = true) ∧
      (requiresAll check_fc2036c8f60a_17.mode = true → ∀ s ∈ check_fc2036c8f60a_17.items, accounted check_fc2036c8f60a_17 e s = true) :=
  confirmed_iff check_fc2036c8f60a_17 e
set_option maxRecDepth 4096 in
example : tests check_fc2036c8f60a_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第三十三条（节选）　有下列情形之一的，不得担任股份合作企业的董事、执行董事、监事、经理:（一）无民事行为能力或者被限制民事行为能力；（二）因犯有贪污、贿赂、侵占财产、挪用财产罪或者破坏社会经济秩序罪，被判处刑罚，执行期满未逾三年，或者因犯罪被剥夺政治权利，执行期满未逾三年；（三）担任因经营不善破产清算的企业的董事或者厂长、经理，并对该企业的破产负有个人责任的，自该企业破产清算完结之日起未逾二年的；（四）担任因违法被吊销营业执照的企业的法定代表人，并负有个人责任的，自该企业被吊销营业执照之日起未逾二年；（五）个人所负数额较大的债务到期未清偿。
连续编号分项核对·列举禁令的行为命中
-/
def check_6cddcc966663_33 : Rule :=
  ⟨"有下列情形之一的，不得担任股份合作企业的董事、执行董事、监事、经理:", .prohibited, ["无民事行为能力或者被限制民事行为能力", "因犯有贪污、贿赂、侵占财产、挪用财产罪或者破坏社会经济秩序罪，被判处刑罚，执行期满未逾三年，或者因犯罪被剥夺政治权利，执行期满未逾三年", "担任因经营不善破产清算的企业的董事或者厂长、经理，并对该企业的破产负有个人责任的，自该企业破产清算完结之日起未逾二年的", "担任因违法被吊销营业执照的企业的法定代表人，并负有个人责任的，自该企业被吊销营业执照之日起未逾二年", "个人所负数额较大的债务到期未清偿"]⟩
theorem rule_6cddcc966663_33 (e : Evidence) :
    confirmed check_6cddcc966663_33 e = true ↔ e.sameCase = true ∧ e.common check_6cddcc966663_33.head = .yes ∧
      (∃ s ∈ check_6cddcc966663_33.items, matched check_6cddcc966663_33 e s = true) ∧
      (requiresAll check_6cddcc966663_33.mode = true → ∀ s ∈ check_6cddcc966663_33.items, accounted check_6cddcc966663_33 e s = true) :=
  confirmed_iff check_6cddcc966663_33 e
set_option maxRecDepth 4096 in
example : tests check_6cddcc966663_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第四十六条（节选）　企业因下列原因解散:（一）企业章程规定的解散事由出现时；（二）股东大会决定解散的；（三）因企业合并或者分立需要解散的；（四）因企业违法而被责令关闭的；（五）优先股超过企业股份总额百分之四十九的；（六）职工股东人数少于五人的；（七）本条例规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_6cddcc966663_46 : Rule :=
  ⟨"企业因下列原因解散:", .candidate, ["企业章程规定的解散事由出现时", "股东大会决定解散的", "因企业合并或者分立需要解散的", "因企业违法而被责令关闭的", "优先股超过企业股份总额百分之四十九的", "职工股东人数少于五人的", "本条例规定的其他情形"]⟩
theorem rule_6cddcc966663_46 (e : Evidence) :
    confirmed check_6cddcc966663_46 e = true ↔ e.sameCase = true ∧ e.common check_6cddcc966663_46.head = .yes ∧
      (∃ s ∈ check_6cddcc966663_46.items, matched check_6cddcc966663_46 e s = true) ∧
      (requiresAll check_6cddcc966663_46.mode = true → ∀ s ∈ check_6cddcc966663_46.items, accounted check_6cddcc966663_46 e s = true) :=
  confirmed_iff check_6cddcc966663_46 e
set_option maxRecDepth 4096 in
example : tests check_6cddcc966663_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第四十四条（节选）　发生交通事故后当事人未立即停车，未保护现场，或者有条件报案而不及时报案，致使事故基本事实无法查清的，应当按照下列规定承担事故责任：（一）一方当事人有上述行为的，承担全部责任；（二）当事人均有上述行为的，共同承担责任；但是，机动车与非机动车、行人发生交通事故的，由机动车一方承担事故主要责任。
连续编号分项核对·列举事项的分项归属
-/
def check_9798e26ad56c_44 : Rule :=
  ⟨"发生交通事故后当事人未立即停车，未保护现场，或者有条件报案而不及时报案，致使事故基本事实无法查清的，应当按照下列规定承担事故责任：", .candidate, ["一方当事人有上述行为的，承担全部责任", "当事人均有上述行为的，共同承担责任；但是，机动车与非机动车、行人发生交通事故的，由机动车一方承担事故主要责任"]⟩
theorem rule_9798e26ad56c_44 (e : Evidence) :
    confirmed check_9798e26ad56c_44 e = true ↔ e.sameCase = true ∧ e.common check_9798e26ad56c_44.head = .yes ∧
      (∃ s ∈ check_9798e26ad56c_44.items, matched check_9798e26ad56c_44 e s = true) ∧
      (requiresAll check_9798e26ad56c_44.mode = true → ∀ s ∈ check_9798e26ad56c_44.items, accounted check_9798e26ad56c_44 e s = true) :=
  confirmed_iff check_9798e26ad56c_44 e
set_option maxRecDepth 4096 in
example : tests check_9798e26ad56c_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第五十八条（节选）　公安机关交通管理部门和交通运输主管部门在监督检查过程中，发现道路运输车辆超限超载，应当立即予以制止，并采取下列措施：（一）对于客运超载的，责令经营者安排旅客改乘，经营者没有条件安排改乘的，交通运输主管部门可以安排旅客改乘，改乘的费用由超载运输旅客的经营者承担；（二）对于货运超载的，责令经营者自行卸载和保管超载货物，发生的费用由超载运输货物的经营者承担。
连续编号分项核对·逐项要求的履行记录
-/
def check_853061e5b1f4_58 : Rule :=
  ⟨"公安机关交通管理部门和交通运输主管部门在监督检查过程中，发现道路运输车辆超限超载，应当立即予以制止，并采取下列措施：", .duty, ["对于客运超载的，责令经营者安排旅客改乘，经营者没有条件安排改乘的，交通运输主管部门可以安排旅客改乘，改乘的费用由超载运输旅客的经营者承担", "对于货运超载的，责令经营者自行卸载和保管超载货物，发生的费用由超载运输货物的经营者承担"]⟩
theorem rule_853061e5b1f4_58 (e : Evidence) :
    confirmed check_853061e5b1f4_58 e = true ↔ e.sameCase = true ∧ e.common check_853061e5b1f4_58.head = .yes ∧
      (∃ s ∈ check_853061e5b1f4_58.items, matched check_853061e5b1f4_58 e s = true) ∧
      (requiresAll check_853061e5b1f4_58.mode = true → ∀ s ∈ check_853061e5b1f4_58.items, accounted check_853061e5b1f4_58 e s = true) :=
  confirmed_iff check_853061e5b1f4_58 e
set_option maxRecDepth 4096 in
example : tests check_853061e5b1f4_58 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第四十三条（节选）　对有严重不良行为的未成年人，公安机关可以根据具体情况，采取以下矫治教育措施：（一）予以训诫；（二）责令赔礼道歉、赔偿损失；（三）责令具结悔过；（四）责令定期报告活动情况；（五）责令遵守特定的行为规范，不得实施特定行为、接触特定人员或者进入特定场所；（六）责令接受心理辅导、行为矫治；（七）责令参加社会服务活动；（八）责令接受社会观护，由社会组织、有关机构在适当场所对未成年人进行教育、监督和管束；（九）其他适当的矫治教育措施。
连续编号分项核对·列举事项的分项归属
-/
def check_f20e1015ece9_43 : Rule :=
  ⟨"对有严重不良行为的未成年人，公安机关可以根据具体情况，采取以下矫治教育措施：", .candidate, ["予以训诫", "责令赔礼道歉、赔偿损失", "责令具结悔过", "责令定期报告活动情况", "责令遵守特定的行为规范，不得实施特定行为、接触特定人员或者进入特定场所", "责令接受心理辅导、行为矫治", "责令参加社会服务活动", "责令接受社会观护，由社会组织、有关机构在适当场所对未成年人进行教育、监督和管束", "其他适当的矫治教育措施"]⟩
theorem rule_f20e1015ece9_43 (e : Evidence) :
    confirmed check_f20e1015ece9_43 e = true ↔ e.sameCase = true ∧ e.common check_f20e1015ece9_43.head = .yes ∧
      (∃ s ∈ check_f20e1015ece9_43.items, matched check_f20e1015ece9_43 e s = true) ∧
      (requiresAll check_f20e1015ece9_43.mode = true → ∀ s ∈ check_f20e1015ece9_43.items, accounted check_f20e1015ece9_43 e s = true) :=
  confirmed_iff check_f20e1015ece9_43 e
set_option maxRecDepth 4096 in
example : tests check_f20e1015ece9_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第十四条（节选）　禁止食品小作坊生产加工下列食品：（一）乳制品、罐头制品等食品；（二）婴幼儿配方食品和其他专供特定人群的主辅食品；（三）声称具有保健功能的食品；（四）不符合食品安全标准的土榨花生油等食用油；（五）使用酒精勾兑的酒类；（六）国家和省规定的禁止生产的其他食品。
连续编号分项核对·列举禁令的行为命中
-/
def check_3a2b557dc59b_14 : Rule :=
  ⟨"禁止食品小作坊生产加工下列食品：", .prohibited, ["乳制品、罐头制品等食品", "婴幼儿配方食品和其他专供特定人群的主辅食品", "声称具有保健功能的食品", "不符合食品安全标准的土榨花生油等食用油", "使用酒精勾兑的酒类", "国家和省规定的禁止生产的其他食品"]⟩
theorem rule_3a2b557dc59b_14 (e : Evidence) :
    confirmed check_3a2b557dc59b_14 e = true ↔ e.sameCase = true ∧ e.common check_3a2b557dc59b_14.head = .yes ∧
      (∃ s ∈ check_3a2b557dc59b_14.items, matched check_3a2b557dc59b_14 e s = true) ∧
      (requiresAll check_3a2b557dc59b_14.mode = true → ∀ s ∈ check_3a2b557dc59b_14.items, accounted check_3a2b557dc59b_14 e s = true) :=
  confirmed_iff check_3a2b557dc59b_14 e
set_option maxRecDepth 4096 in
example : tests check_3a2b557dc59b_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第二十六条（节选）　食品摊贩应当履行下列食品安全责任：（一）不得经营来源不明的食品；（二）不得使用不符合食品安全标准或者要求的食品原料制作食品；（三）发现食品或者食品原料有安全隐患，应当立即停止生产销售，及时向食品药品监督管理部门或者乡镇人民政府、街道办事处报告；（四）配合食品药品监督管理部门的监督检查和抽样检验。
连续编号分项核对·逐项要求的履行记录
-/
def check_3a2b557dc59b_26 : Rule :=
  ⟨"食品摊贩应当履行下列食品安全责任：", .duty, ["不得经营来源不明的食品", "不得使用不符合食品安全标准或者要求的食品原料制作食品", "发现食品或者食品原料有安全隐患，应当立即停止生产销售，及时向食品药品监督管理部门或者乡镇人民政府、街道办事处报告", "配合食品药品监督管理部门的监督检查和抽样检验"]⟩
theorem rule_3a2b557dc59b_26 (e : Evidence) :
    confirmed check_3a2b557dc59b_26 e = true ↔ e.sameCase = true ∧ e.common check_3a2b557dc59b_26.head = .yes ∧
      (∃ s ∈ check_3a2b557dc59b_26.items, matched check_3a2b557dc59b_26 e s = true) ∧
      (requiresAll check_3a2b557dc59b_26.mode = true → ∀ s ∈ check_3a2b557dc59b_26.items, accounted check_3a2b557dc59b_26 e s = true) :=
  confirmed_iff check_3a2b557dc59b_26 e
set_option maxRecDepth 4096 in
example : tests check_3a2b557dc59b_26 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第八条（节选）　管委会行使以下职权：（一）实施国家的法律、法令和政策，执行上级政府的决议和命令；（二）依法制定开发区行政管理规定；（三）制定开发区经济和社会发展规划；（四）组织编制开发区城市建设总体规划、分区规划和详细规划；（五）审批（或报批）和管理国内外投资者在开发区的投资项目和计划；（六）审批和管理开发区的进出口计划和业务；（七）负责开发区土地的统一规划、征用、开发，并根据市政府的授权办理土地使用权出让、发证和管理的具体工作；负责区内基建工程的报建、招标、发证、施工和管理；负责区内房地产的登记、发证、交易和管理；（八）统筹管理开发区的财政和税收；（九）管理、监督、指导、协调开发区各类企业事业单位落实企业经营自主权，深化企业改革，增强企业活力，并为企业提供良好的服务；（十）在市政府外事部门的指导和配合下，负责处理开发区涉外事务，审批区内人员出入境有关事项；（十一）统一规划和管理开发区内的公益事业；（十二）统一管理和监督各部门设在开发区内分支机构的工作；（十三）负责开发区内行政、事业机构人员的编制的制定和人事干部、劳动用工的调配和管理；（十四）负责开发区治安和户籍管理，依法保护开发区内人身和财产不受侵犯，调处开发区内的有关纠纷；（十五）根据需要设立必要的办事机构，并按照规定权限任免、聘用和奖惩管委会机关及所属单位的工作人员；（十六）市政府授予的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_9c7d64412b9d_8 : Rule :=
  ⟨"管委会行使以下职权：", .candidate, ["实施国家的法律、法令和政策，执行上级政府的决议和命令", "依法制定开发区行政管理规定", "制定开发区经济和社会发展规划", "组织编制开发区城市建设总体规划、分区规划和详细规划", "审批（或报批）和管理国内外投资者在开发区的投资项目和计划", "审批和管理开发区的进出口计划和业务", "负责开发区土地的统一规划、征用、开发，并根据市政府的授权办理土地使用权出让、发证和管理的具体工作；负责区内基建工程的报建、招标、发证、施工和管理；负责区内房地产的登记、发证、交易和管理", "统筹管理开发区的财政和税收", "管理、监督、指导、协调开发区各类企业事业单位落实企业经营自主权，深化企业改革，增强企业活力，并为企业提供良好的服务", "在市政府外事部门的指导和配合下，负责处理开发区涉外事务，审批区内人员出入境有关事项", "统一规划和管理开发区内的公益事业", "统一管理和监督各部门设在开发区内分支机构的工作", "负责开发区内行政、事业机构人员的编制的制定和人事干部、劳动用工的调配和管理", "负责开发区治安和户籍管理，依法保护开发区内人身和财产不受侵犯，调处开发区内的有关纠纷", "根据需要设立必要的办事机构，并按照规定权限任免、聘用和奖惩管委会机关及所属单位的工作人员", "市政府授予的其他职权"]⟩
theorem rule_9c7d64412b9d_8 (e : Evidence) :
    confirmed check_9c7d64412b9d_8 e = true ↔ e.sameCase = true ∧ e.common check_9c7d64412b9d_8.head = .yes ∧
      (∃ s ∈ check_9c7d64412b9d_8.items, matched check_9c7d64412b9d_8 e s = true) ∧
      (requiresAll check_9c7d64412b9d_8.mode = true → ∀ s ∈ check_9c7d64412b9d_8.items, accounted check_9c7d64412b9d_8 e s = true) :=
  confirmed_iff check_9c7d64412b9d_8 e
set_option maxRecDepth 4096 in
example : tests check_9c7d64412b9d_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第十三条（节选）　开发区重点引进下列新技术：（一）与国内重点发展的新兴产业和产品有关的；（二）对国内和湛江市现有企业技术改造和产品更新换代有显著效果的；（三）产品能开拓外销市场的；（四）生产工艺和制造技术是国内外特别需要的；（五）与综合利用现有资源和自然资源有关的。
连续编号分项核对·列举事项的分项归属
-/
def check_9c7d64412b9d_13 : Rule :=
  ⟨"开发区重点引进下列新技术：", .candidate, ["与国内重点发展的新兴产业和产品有关的", "对国内和湛江市现有企业技术改造和产品更新换代有显著效果的", "产品能开拓外销市场的", "生产工艺和制造技术是国内外特别需要的", "与综合利用现有资源和自然资源有关的"]⟩
theorem rule_9c7d64412b9d_13 (e : Evidence) :
    confirmed check_9c7d64412b9d_13 e = true ↔ e.sameCase = true ∧ e.common check_9c7d64412b9d_13.head = .yes ∧
      (∃ s ∈ check_9c7d64412b9d_13.items, matched check_9c7d64412b9d_13 e s = true) ∧
      (requiresAll check_9c7d64412b9d_13.mode = true → ∀ s ∈ check_9c7d64412b9d_13.items, accounted check_9c7d64412b9d_13 e s = true) :=
  confirmed_iff check_9c7d64412b9d_13 e
set_option maxRecDepth 4096 in
example : tests check_9c7d64412b9d_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
