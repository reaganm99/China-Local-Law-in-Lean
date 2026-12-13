import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第三十九条（节选）　用户和供水企业对计量水表准确度有异议的，可以向法定计量检定机构申请检定，检定费用按照下列规定处理：（一）水表准确度符合国家计量检定规程的，检定费用由申请检定方承担；（二）水表准确度不符合国家计量检定规程，且计量不准确是因用户责任所致的，供水企业应当负责校准或者更换水表，检定费用、计量差额水费以及水表校准更换所需费用由用户承担；（三）水表准确度不符合国家计量检定规程，且计量不准确非用户责任所致的，供水企业应当负责校准或者更换水表，检定费用、计量差额水费以及水表校准更换所需费用由供水企业承担。
连续编号分项核对·列举事项的分项归属
-/
def check_e6bc8387b3b0_39 : Rule :=
  ⟨"用户和供水企业对计量水表准确度有异议的，可以向法定计量检定机构申请检定，检定费用按照下列规定处理：", .candidate, ["水表准确度符合国家计量检定规程的，检定费用由申请检定方承担", "水表准确度不符合国家计量检定规程，且计量不准确是因用户责任所致的，供水企业应当负责校准或者更换水表，检定费用、计量差额水费以及水表校准更换所需费用由用户承担", "水表准确度不符合国家计量检定规程，且计量不准确非用户责任所致的，供水企业应当负责校准或者更换水表，检定费用、计量差额水费以及水表校准更换所需费用由供水企业承担"]⟩
theorem rule_e6bc8387b3b0_39 (e : Evidence) :
    confirmed check_e6bc8387b3b0_39 e = true ↔ e.sameCase = true ∧ e.common check_e6bc8387b3b0_39.head = .yes ∧
      (∃ s ∈ check_e6bc8387b3b0_39.items, matched check_e6bc8387b3b0_39 e s = true) ∧
      (requiresAll check_e6bc8387b3b0_39.mode = true → ∀ s ∈ check_e6bc8387b3b0_39.items, accounted check_e6bc8387b3b0_39 e s = true) :=
  confirmed_iff check_e6bc8387b3b0_39 e
set_option maxRecDepth 4096 in
example : tests check_e6bc8387b3b0_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第六条（节选）　市、县（区）有关部门应当按照下列职责做好控烟工作：（一）卫生健康行政主管部门负责对各级各类医疗卫生机构、计划生育技术服务机构的控烟工作进行监督管理；（二）教育行政主管部门负责对所属各级各类学校、托幼机构和其他教育机构的控烟工作进行监督管理，并加强烟草烟雾危害健康教育；（三）机关单位负责对本机关以及所属单位工作场所的控烟工作进行监督管理；（四）交通运输行政主管部门负责对公共交通工具及其有关工作场所和公共场所的控烟工作进行监督管理；（五）文化旅游、公安、体育行政主管部门分别负责对文化娱乐场所、宾馆、体育场和旅游景点的控烟工作进行监督管理；（六）市场监管行政主管部门负责对商场（店）、餐饮场所、药品和医疗器械经营场所的控烟工作以及各种形式的烟草广告进行监督管理；（七）县（区）人民政府的街道办事处、乡（镇）人民政府负责对本辖区内的中央在兰、省在兰和外地驻兰单位以及设在社区的棋牌娱乐、老年活动等公共场所的控烟工作进行监督管理；（八）其他有关行政主管部门和行业部门及企事业单位应当做好其管辖区域内控烟工作的监督管理。
连续编号分项核对·列举事项的分项归属
-/
def check_0910a5af7287_6 : Rule :=
  ⟨"市、县（区）有关部门应当按照下列职责做好控烟工作：", .candidate, ["卫生健康行政主管部门负责对各级各类医疗卫生机构、计划生育技术服务机构的控烟工作进行监督管理", "教育行政主管部门负责对所属各级各类学校、托幼机构和其他教育机构的控烟工作进行监督管理，并加强烟草烟雾危害健康教育", "机关单位负责对本机关以及所属单位工作场所的控烟工作进行监督管理", "交通运输行政主管部门负责对公共交通工具及其有关工作场所和公共场所的控烟工作进行监督管理", "文化旅游、公安、体育行政主管部门分别负责对文化娱乐场所、宾馆、体育场和旅游景点的控烟工作进行监督管理", "市场监管行政主管部门负责对商场（店）、餐饮场所、药品和医疗器械经营场所的控烟工作以及各种形式的烟草广告进行监督管理", "县（区）人民政府的街道办事处、乡（镇）人民政府负责对本辖区内的中央在兰、省在兰和外地驻兰单位以及设在社区的棋牌娱乐、老年活动等公共场所的控烟工作进行监督管理", "其他有关行政主管部门和行业部门及企事业单位应当做好其管辖区域内控烟工作的监督管理"]⟩
theorem rule_0910a5af7287_6 (e : Evidence) :
    confirmed check_0910a5af7287_6 e = true ↔ e.sameCase = true ∧ e.common check_0910a5af7287_6.head = .yes ∧
      (∃ s ∈ check_0910a5af7287_6.items, matched check_0910a5af7287_6 e s = true) ∧
      (requiresAll check_0910a5af7287_6.mode = true → ∀ s ∈ check_0910a5af7287_6.items, accounted check_0910a5af7287_6 e s = true) :=
  confirmed_iff check_0910a5af7287_6 e
set_option maxRecDepth 4096 in
example : tests check_0910a5af7287_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第十四条（节选）　下列城市绿地、树木和园林设施的管理责任分别是:（一）公共绿地、生产绿地、防护绿地、风景林地的树木及设施，由市、区（县）城市园林绿化行政主管部门及所属专业单位负责管理；（二）单位附属绿地的树木及设施，由该单位负责管理；单位管界内防护绿地的绿化和养护，由该单位按国家有关规定管理；（三）居住区绿地的树木及设施，由产权单位管理，产权单位确无能力管理的，由所在区（县）城市园林绿化行政主管部门根据实际情况确定的单位管理；（四）铁路、公路两侧的绿化，由铁路和公路主管部门按国家有关规定负责建设和管护。
连续编号分项核对·列举事项的分项归属
-/
def check_ea376b4fdee0_14 : Rule :=
  ⟨"下列城市绿地、树木和园林设施的管理责任分别是:", .candidate, ["公共绿地、生产绿地、防护绿地、风景林地的树木及设施，由市、区（县）城市园林绿化行政主管部门及所属专业单位负责管理", "单位附属绿地的树木及设施，由该单位负责管理；单位管界内防护绿地的绿化和养护，由该单位按国家有关规定管理", "居住区绿地的树木及设施，由产权单位管理，产权单位确无能力管理的，由所在区（县）城市园林绿化行政主管部门根据实际情况确定的单位管理", "铁路、公路两侧的绿化，由铁路和公路主管部门按国家有关规定负责建设和管护"]⟩
theorem rule_ea376b4fdee0_14 (e : Evidence) :
    confirmed check_ea376b4fdee0_14 e = true ↔ e.sameCase = true ∧ e.common check_ea376b4fdee0_14.head = .yes ∧
      (∃ s ∈ check_ea376b4fdee0_14.items, matched check_ea376b4fdee0_14 e s = true) ∧
      (requiresAll check_ea376b4fdee0_14.mode = true → ∀ s ∈ check_ea376b4fdee0_14.items, accounted check_ea376b4fdee0_14 e s = true) :=
  confirmed_iff check_ea376b4fdee0_14 e
set_option maxRecDepth 4096 in
example : tests check_ea376b4fdee0_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第二十二条（节选）　在城市绿地及其保护范围内，任何单位和个人都不准有下列行为:（一）攀树折枝，伤害树木、绿篱，践踏绿地草坪；（二）依树搭棚盖房，或在行道树树冠范围和距绿地、绿篱、花坛1.5米范围内设置煎、烤、蒸、煮等摊点；（三）在树上钉钉、拴绳挂物、拴系牲畜、倚靠车辆；（四）放牧捕猎，焚烧枯枝落叶，生火取暖或野炊；（五）倾倒垃圾、污水；（六）设置影响园林景观的标牌等；（七）堆放物料，硬化树坑；（八）撞伤、撞倒树木，损坏园林设施；（九）其他损坏城市园林绿地、树木花草和园林设施的行为。
连续编号分项核对·列举事项的分项归属
-/
def check_ea376b4fdee0_22 : Rule :=
  ⟨"在城市绿地及其保护范围内，任何单位和个人都不准有下列行为:", .candidate, ["攀树折枝，伤害树木、绿篱，践踏绿地草坪", "依树搭棚盖房，或在行道树树冠范围和距绿地、绿篱、花坛1.5米范围内设置煎、烤、蒸、煮等摊点", "在树上钉钉、拴绳挂物、拴系牲畜、倚靠车辆", "放牧捕猎，焚烧枯枝落叶，生火取暖或野炊", "倾倒垃圾、污水", "设置影响园林景观的标牌等", "堆放物料，硬化树坑", "撞伤、撞倒树木，损坏园林设施", "其他损坏城市园林绿地、树木花草和园林设施的行为"]⟩
theorem rule_ea376b4fdee0_22 (e : Evidence) :
    confirmed check_ea376b4fdee0_22 e = true ↔ e.sameCase = true ∧ e.common check_ea376b4fdee0_22.head = .yes ∧
      (∃ s ∈ check_ea376b4fdee0_22.items, matched check_ea376b4fdee0_22 e s = true) ∧
      (requiresAll check_ea376b4fdee0_22.mode = true → ∀ s ∈ check_ea376b4fdee0_22.items, accounted check_ea376b4fdee0_22 e s = true) :=
  confirmed_iff check_ea376b4fdee0_22 e
set_option maxRecDepth 4096 in
example : tests check_ea376b4fdee0_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《兰州市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03dbb30df764d
原文节选
第三十条（节选）　负责机动车排气污染防治工作的市、县（区）有关部门应当按照下列规定，履行监督管理职责：（一）交通运输部门负责对机动车排气污染治理维修企业进行监督管理；（二）市场监管部门负责对机动车生产企业的产品质量，机动车排放检验机构、机动车车用燃料、润滑油和添加剂的质量和销售等活动进行监督管理；（三）住建、农业农村等部门配合市生态环境主管部门、机构，按照各自职责，负责对非道路移动机械排气污染的监督管理。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_cb1297de6897_30 : Rule :=
  ⟨"负责机动车排气污染防治工作的市、县（区）有关部门应当按照下列规定，履行监督管理职责：", .role, ["交通运输部门负责对机动车排气污染治理维修企业进行监督管理", "市场监管部门负责对机动车生产企业的产品质量，机动车排放检验机构、机动车车用燃料、润滑油和添加剂的质量和销售等活动进行监督管理", "住建、农业农村等部门配合市生态环境主管部门、机构，按照各自职责，负责对非道路移动机械排气污染的监督管理"]⟩
theorem rule_cb1297de6897_30 (e : Evidence) :
    confirmed check_cb1297de6897_30 e = true ↔ e.sameCase = true ∧ e.common check_cb1297de6897_30.head = .yes ∧
      (∃ s ∈ check_cb1297de6897_30.items, matched check_cb1297de6897_30 e s = true) ∧
      (requiresAll check_cb1297de6897_30.mode = true → ∀ s ∈ check_cb1297de6897_30.items, accounted check_cb1297de6897_30 e s = true) :=
  confirmed_iff check_cb1297de6897_30 e
set_option maxRecDepth 4096 in
example : tests check_cb1297de6897_30 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第十条（节选）　药品经营企业和使用单位采购药品，应当查验、索取、留存销售凭证和以下加盖供货单位印章的资料：（一）《药品生产许可证》或者《药品经营许可证》和营业执照复印件；（二）《药品生产质量管理规范》或者《药品经营质量管理规范》认证证书和药品的批准证明文件复印件;（三）药品销售法人授权委托书；（四）销售人员有效身份证明复印件；（五）外埠药品生产、经营企业相关备案资料；（六）其他应当查验、索取、留存的资料。
连续编号分项核对·列举事项的分项归属
-/
def check_42fd2c4c8f83_10 : Rule :=
  ⟨"药品经营企业和使用单位采购药品，应当查验、索取、留存销售凭证和以下加盖供货单位印章的资料：", .candidate, ["《药品生产许可证》或者《药品经营许可证》和营业执照复印件", "《药品生产质量管理规范》或者《药品经营质量管理规范》认证证书和药品的批准证明文件复印件", "药品销售法人授权委托书", "销售人员有效身份证明复印件", "外埠药品生产、经营企业相关备案资料", "其他应当查验、索取、留存的资料"]⟩
theorem rule_42fd2c4c8f83_10 (e : Evidence) :
    confirmed check_42fd2c4c8f83_10 e = true ↔ e.sameCase = true ∧ e.common check_42fd2c4c8f83_10.head = .yes ∧
      (∃ s ∈ check_42fd2c4c8f83_10.items, matched check_42fd2c4c8f83_10 e s = true) ∧
      (requiresAll check_42fd2c4c8f83_10.mode = true → ∀ s ∈ check_42fd2c4c8f83_10.items, accounted check_42fd2c4c8f83_10 e s = true) :=
  confirmed_iff check_42fd2c4c8f83_10 e
set_option maxRecDepth 4096 in
example : tests check_42fd2c4c8f83_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第十九条（节选）　医疗器械经营企业和使用单位采购医疗器械，应当查验、索取、留存销售凭证和以下加盖供货单位印章的资料：（一）《医疗器械生产企业许可证》或者《医疗器械经营企业许可证》和营业执照复印件；（二）《医疗器械注册证》和《医疗器械注册登记表》复印件；（三）医疗器械销售法人授权委托书；（四）销售人员有效身份证明复印件；（五）外埠医疗器械生产、经营企业相关备案资料；（六）其他应当查验、索取、留存的资料。
连续编号分项核对·列举事项的分项归属
-/
def check_42fd2c4c8f83_19 : Rule :=
  ⟨"医疗器械经营企业和使用单位采购医疗器械，应当查验、索取、留存销售凭证和以下加盖供货单位印章的资料：", .candidate, ["《医疗器械生产企业许可证》或者《医疗器械经营企业许可证》和营业执照复印件", "《医疗器械注册证》和《医疗器械注册登记表》复印件", "医疗器械销售法人授权委托书", "销售人员有效身份证明复印件", "外埠医疗器械生产、经营企业相关备案资料", "其他应当查验、索取、留存的资料"]⟩
theorem rule_42fd2c4c8f83_19 (e : Evidence) :
    confirmed check_42fd2c4c8f83_19 e = true ↔ e.sameCase = true ∧ e.common check_42fd2c4c8f83_19.head = .yes ∧
      (∃ s ∈ check_42fd2c4c8f83_19.items, matched check_42fd2c4c8f83_19 e s = true) ∧
      (requiresAll check_42fd2c4c8f83_19.mode = true → ∀ s ∈ check_42fd2c4c8f83_19.items, accounted check_42fd2c4c8f83_19 e s = true) :=
  confirmed_iff check_42fd2c4c8f83_19 e
set_option maxRecDepth 4096 in
example : tests check_42fd2c4c8f83_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第二十三条（节选）　医疗器械使用单位使用植入性医疗器械，应当建立并永久保存以下使用记录：（一）患者姓名、性别、年龄、住址、通讯地址、联系电话、病历号、手术时间、手术医师；（二）产品名称、注册证号、产品编号、规格型号、生产日期、生产批号、有效期；（三）生产企业名称、注册地址、生产地址、生产企业许可证号；（四）供货单位名称及其许可证号。
连续编号分项核对·列举事项的分项归属
-/
def check_42fd2c4c8f83_23 : Rule :=
  ⟨"医疗器械使用单位使用植入性医疗器械，应当建立并永久保存以下使用记录：", .candidate, ["患者姓名、性别、年龄、住址、通讯地址、联系电话、病历号、手术时间、手术医师", "产品名称、注册证号、产品编号、规格型号、生产日期、生产批号、有效期", "生产企业名称、注册地址、生产地址、生产企业许可证号", "供货单位名称及其许可证号"]⟩
theorem rule_42fd2c4c8f83_23 (e : Evidence) :
    confirmed check_42fd2c4c8f83_23 e = true ↔ e.sameCase = true ∧ e.common check_42fd2c4c8f83_23.head = .yes ∧
      (∃ s ∈ check_42fd2c4c8f83_23.items, matched check_42fd2c4c8f83_23 e s = true) ∧
      (requiresAll check_42fd2c4c8f83_23.mode = true → ∀ s ∈ check_42fd2c4c8f83_23.items, accounted check_42fd2c4c8f83_23 e s = true) :=
  confirmed_iff check_42fd2c4c8f83_23 e
set_option maxRecDepth 4096 in
example : tests check_42fd2c4c8f83_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第二十七条（节选）　市、县（区）药监部门履行药品和医疗器械产品安全监督管理职责时，依法行使下列职权：（一）进入生产经营场所实施现场检查，抽查检验药品和医疗器械；（二）查阅、复制相关的合同、票据、账簿等资料，对有证据证明可能危害人体健康的药品和医疗器械的相关资料，可以查封、扣押；（三）查封、扣押不符合法定要求的药品和医疗器械；（四）查封存在危害人体健康和生命安全重大隐患的生产经营场所；（五）法律、法规规定的其他职权。
连续编号分项核对·列举事项的分项归属
-/
def check_42fd2c4c8f83_27 : Rule :=
  ⟨"市、县（区）药监部门履行药品和医疗器械产品安全监督管理职责时，依法行使下列职权：", .candidate, ["进入生产经营场所实施现场检查，抽查检验药品和医疗器械", "查阅、复制相关的合同、票据、账簿等资料，对有证据证明可能危害人体健康的药品和医疗器械的相关资料，可以查封、扣押", "查封、扣押不符合法定要求的药品和医疗器械", "查封存在危害人体健康和生命安全重大隐患的生产经营场所", "法律、法规规定的其他职权"]⟩
theorem rule_42fd2c4c8f83_27 (e : Evidence) :
    confirmed check_42fd2c4c8f83_27 e = true ↔ e.sameCase = true ∧ e.common check_42fd2c4c8f83_27.head = .yes ∧
      (∃ s ∈ check_42fd2c4c8f83_27.items, matched check_42fd2c4c8f83_27 e s = true) ∧
      (requiresAll check_42fd2c4c8f83_27.mode = true → ∀ s ∈ check_42fd2c4c8f83_27.items, accounted check_42fd2c4c8f83_27 e s = true) :=
  confirmed_iff check_42fd2c4c8f83_27 e
set_option maxRecDepth 4096 in
example : tests check_42fd2c4c8f83_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
