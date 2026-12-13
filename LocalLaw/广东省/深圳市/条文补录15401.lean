import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第十一条（节选）　有下列情况之一的，应当配建专用停车场：（一）各类行政事业性机关单位的办公场所、体育场（馆）、影（剧）院、展览馆、图书馆、医院、旅游景点、车站、码头、航空港等公共建筑或者场所；（二）建筑面积在五千平方米以上的商场、酒店、仓库、餐饮娱乐等经营性场所。
连续编号分项核对·择一事由的触发
-/
def check_e77d893e5646_11 : Rule :=
  ⟨"有下列情况之一的，应当配建专用停车场：", .reason, ["各类行政事业性机关单位的办公场所、体育场（馆）、影（剧）院、展览馆、图书馆、医院、旅游景点、车站、码头、航空港等公共建筑或者场所", "建筑面积在五千平方米以上的商场、酒店、仓库、餐饮娱乐等经营性场所"]⟩
theorem rule_e77d893e5646_11 (e : Evidence) :
    confirmed check_e77d893e5646_11 e = true ↔ e.sameCase = true ∧ e.common check_e77d893e5646_11.head = .yes ∧
      (∃ s ∈ check_e77d893e5646_11.items, matched check_e77d893e5646_11 e s = true) ∧
      (requiresAll check_e77d893e5646_11.mode = true → ∀ s ∈ check_e77d893e5646_11.items, accounted check_e77d893e5646_11 e s = true) :=
  confirmed_iff check_e77d893e5646_11 e
set_option maxRecDepth 4096 in
example : tests check_e77d893e5646_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第十一条（节选）　下列事项由市人民代表大会制定法规：（一）市人民代表大会法定职责和议事程序的具体规定；（二）市人民代表大会及其常务委员会的立法程序；（三）本市全局性、长远性重大改革事项以及其他特别重大的事项；（四）其他需要由市人民代表大会制定法规的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_eed50226ea34_11 : Rule :=
  ⟨"下列事项由市人民代表大会制定法规：", .candidate, ["市人民代表大会法定职责和议事程序的具体规定", "市人民代表大会及其常务委员会的立法程序", "本市全局性、长远性重大改革事项以及其他特别重大的事项", "其他需要由市人民代表大会制定法规的事项"]⟩
theorem rule_eed50226ea34_11 (e : Evidence) :
    confirmed check_eed50226ea34_11 e = true ↔ e.sameCase = true ∧ e.common check_eed50226ea34_11.head = .yes ∧
      (∃ s ∈ check_eed50226ea34_11.items, matched check_eed50226ea34_11 e s = true) ∧
      (requiresAll check_eed50226ea34_11.mode = true → ∀ s ∈ check_eed50226ea34_11.items, accounted check_eed50226ea34_11 e s = true) :=
  confirmed_iff check_eed50226ea34_11 e
set_option maxRecDepth 4096 in
example : tests check_eed50226ea34_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第三十四条（节选）　用人单位可以从员工工资中扣减下列费用：（一）员工赔偿因本人原因造成用人单位经济损失的费用；（二）经员工本人同意的其他费用。
连续编号分项核对·列举事项的分项归属
-/
def check_6ddc9235b69d_34 : Rule :=
  ⟨"用人单位可以从员工工资中扣减下列费用：", .candidate, ["员工赔偿因本人原因造成用人单位经济损失的费用", "经员工本人同意的其他费用"]⟩
theorem rule_6ddc9235b69d_34 (e : Evidence) :
    confirmed check_6ddc9235b69d_34 e = true ↔ e.sameCase = true ∧ e.common check_6ddc9235b69d_34.head = .yes ∧
      (∃ s ∈ check_6ddc9235b69d_34.items, matched check_6ddc9235b69d_34 e s = true) ∧
      (requiresAll check_6ddc9235b69d_34.mode = true → ∀ s ∈ check_6ddc9235b69d_34.items, accounted check_6ddc9235b69d_34 e s = true) :=
  confirmed_iff check_6ddc9235b69d_34 e
set_option maxRecDepth 4096 in
example : tests check_6ddc9235b69d_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第四十五条（节选）　市、区总工会应当在工会经费中设立职工权益保障专项资金并配备专业人员，就下列事项在必要时提供支持和帮助：（一）基层工会委员会为争取提高劳动报酬、改善劳动条件等正当利益进行集体谈判的；（二）会员和职工因劳动权益受到侵害依法申请仲裁、提起诉讼的；（三）工会组织及其工作人员因履行职责受到阻挠、限制或者遭受打击报复的；（四）市、区总工会认为需要提供支持和帮助的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_9e380eab44db_45 : Rule :=
  ⟨"市、区总工会应当在工会经费中设立职工权益保障专项资金并配备专业人员，就下列事项在必要时提供支持和帮助：", .candidate, ["基层工会委员会为争取提高劳动报酬、改善劳动条件等正当利益进行集体谈判的", "会员和职工因劳动权益受到侵害依法申请仲裁、提起诉讼的", "工会组织及其工作人员因履行职责受到阻挠、限制或者遭受打击报复的", "市、区总工会认为需要提供支持和帮助的其他事项"]⟩
theorem rule_9e380eab44db_45 (e : Evidence) :
    confirmed check_9e380eab44db_45 e = true ↔ e.sameCase = true ∧ e.common check_9e380eab44db_45.head = .yes ∧
      (∃ s ∈ check_9e380eab44db_45.items, matched check_9e380eab44db_45 e s = true) ∧
      (requiresAll check_9e380eab44db_45.mode = true → ∀ s ∈ check_9e380eab44db_45.items, accounted check_9e380eab44db_45 e s = true) :=
  confirmed_iff check_9e380eab44db_45 e
set_option maxRecDepth 4096 in
example : tests check_9e380eab44db_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《深圳市建筑市场严重违法行为特别处理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235
原文节选
第三条（节选）　施工单位违反安全生产、工程质量管理规定，导致事故发生的，由市住房建设部门按照下列规定暂扣其资质证书：（一）发生一般事故的，暂扣期限为一个月至三个月；（二）发生较大事故的，暂扣期限为四个月至六个月；（三）发生重大事故或者特别重大事故的，暂扣期限为七个月至十二个月。
连续编号分项核对·列举事项的分项归属
-/
def check_74ddd4c36ca9_3 : Rule :=
  ⟨"施工单位违反安全生产、工程质量管理规定，导致事故发生的，由市住房建设部门按照下列规定暂扣其资质证书：", .candidate, ["发生一般事故的，暂扣期限为一个月至三个月", "发生较大事故的，暂扣期限为四个月至六个月", "发生重大事故或者特别重大事故的，暂扣期限为七个月至十二个月"]⟩
theorem rule_74ddd4c36ca9_3 (e : Evidence) :
    confirmed check_74ddd4c36ca9_3 e = true ↔ e.sameCase = true ∧ e.common check_74ddd4c36ca9_3.head = .yes ∧
      (∃ s ∈ check_74ddd4c36ca9_3.items, matched check_74ddd4c36ca9_3 e s = true) ∧
      (requiresAll check_74ddd4c36ca9_3.mode = true → ∀ s ∈ check_74ddd4c36ca9_3.items, accounted check_74ddd4c36ca9_3 e s = true) :=
  confirmed_iff check_74ddd4c36ca9_3 e
set_option maxRecDepth 4096 in
example : tests check_74ddd4c36ca9_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《深圳市建筑市场严重违法行为特别处理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235
原文节选
第四条（节选）　工程勘察、设计、监理、检测等单位对事故发生负有责任的，由市住房建设部门按照下列规定暂扣其资质证书：（一）发生一般事故的，暂扣期限为一个月至二个月；（二）发生较大事故的，暂扣期限为三个月至四个月；（三）发生重大事故或者特别重大事故的，暂扣期限为五个月至六个月。
连续编号分项核对·列举事项的分项归属
-/
def check_74ddd4c36ca9_4 : Rule :=
  ⟨"工程勘察、设计、监理、检测等单位对事故发生负有责任的，由市住房建设部门按照下列规定暂扣其资质证书：", .candidate, ["发生一般事故的，暂扣期限为一个月至二个月", "发生较大事故的，暂扣期限为三个月至四个月", "发生重大事故或者特别重大事故的，暂扣期限为五个月至六个月"]⟩
theorem rule_74ddd4c36ca9_4 (e : Evidence) :
    confirmed check_74ddd4c36ca9_4 e = true ↔ e.sameCase = true ∧ e.common check_74ddd4c36ca9_4.head = .yes ∧
      (∃ s ∈ check_74ddd4c36ca9_4.items, matched check_74ddd4c36ca9_4 e s = true) ∧
      (requiresAll check_74ddd4c36ca9_4.mode = true → ∀ s ∈ check_74ddd4c36ca9_4.items, accounted check_74ddd4c36ca9_4 e s = true) :=
  confirmed_iff check_74ddd4c36ca9_4 e
set_option maxRecDepth 4096 in
example : tests check_74ddd4c36ca9_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第十二条（节选）　符合下列条件的公民，可以向法律援助机构申请无偿法律援助：（一）符合本市规定的经济困难标准；（二）申请事项依法在本市审理或者处理；（三）申请事项有法律依据和事实证据。
连续编号分项核对·列举事项的分项归属
-/
def check_f5ff2b8418a7_12 : Rule :=
  ⟨"符合下列条件的公民，可以向法律援助机构申请无偿法律援助：", .candidate, ["符合本市规定的经济困难标准", "申请事项依法在本市审理或者处理", "申请事项有法律依据和事实证据"]⟩
theorem rule_f5ff2b8418a7_12 (e : Evidence) :
    confirmed check_f5ff2b8418a7_12 e = true ↔ e.sameCase = true ∧ e.common check_f5ff2b8418a7_12.head = .yes ∧
      (∃ s ∈ check_f5ff2b8418a7_12.items, matched check_f5ff2b8418a7_12 e s = true) ∧
      (requiresAll check_f5ff2b8418a7_12.mode = true → ∀ s ∈ check_f5ff2b8418a7_12.items, accounted check_f5ff2b8418a7_12 e s = true) :=
  confirmed_iff check_f5ff2b8418a7_12 e
set_option maxRecDepth 4096 in
example : tests check_f5ff2b8418a7_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第二十三条（节选）　公民申请代理或刑事辩护的法律援助，应当填写《法律援助申请表》，并提交下列材料：（一）身份证或者其他有效身份证件，代理申请人还应当提交有代理权的证明；（二）经济状况证明；（三）与申请事项和请求相关的证据材料。
连续编号分项核对·逐项要求的履行记录
-/
def check_f5ff2b8418a7_23 : Rule :=
  ⟨"公民申请代理或刑事辩护的法律援助，应当填写《法律援助申请表》，并提交下列材料：", .duty, ["身份证或者其他有效身份证件，代理申请人还应当提交有代理权的证明", "经济状况证明", "与申请事项和请求相关的证据材料"]⟩
theorem rule_f5ff2b8418a7_23 (e : Evidence) :
    confirmed check_f5ff2b8418a7_23 e = true ↔ e.sameCase = true ∧ e.common check_f5ff2b8418a7_23.head = .yes ∧
      (∃ s ∈ check_f5ff2b8418a7_23.items, matched check_f5ff2b8418a7_23 e s = true) ∧
      (requiresAll check_f5ff2b8418a7_23.mode = true → ∀ s ∈ check_f5ff2b8418a7_23.items, accounted check_f5ff2b8418a7_23 e s = true) :=
  confirmed_iff check_f5ff2b8418a7_23 e
set_option maxRecDepth 4096 in
example : tests check_f5ff2b8418a7_23 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第四十六条（节选）　对于下列事项，申请人可以向市、区人民政府设立的法律援助机构申请辅助性法律援助：（一）申请事项为请求工伤、医疗事故人身损害赔偿的；（二）依法请求国家赔偿的；（三）请求给予社会保险待遇的；（四）请求发给抚恤金的；（五）请求给付赡养费、抚养费、扶养费的；（六）请求支付劳动报酬的；（七）主张因见义勇为行为产生的权益的。
连续编号分项核对·列举事项的分项归属
-/
def check_f5ff2b8418a7_46 : Rule :=
  ⟨"对于下列事项，申请人可以向市、区人民政府设立的法律援助机构申请辅助性法律援助：", .candidate, ["申请事项为请求工伤、医疗事故人身损害赔偿的", "依法请求国家赔偿的", "请求给予社会保险待遇的", "请求发给抚恤金的", "请求给付赡养费、抚养费、扶养费的", "请求支付劳动报酬的", "主张因见义勇为行为产生的权益的"]⟩
theorem rule_f5ff2b8418a7_46 (e : Evidence) :
    confirmed check_f5ff2b8418a7_46 e = true ↔ e.sameCase = true ∧ e.common check_f5ff2b8418a7_46.head = .yes ∧
      (∃ s ∈ check_f5ff2b8418a7_46.items, matched check_f5ff2b8418a7_46 e s = true) ∧
      (requiresAll check_f5ff2b8418a7_46.mode = true → ∀ s ∈ check_f5ff2b8418a7_46.items, accounted check_f5ff2b8418a7_46 e s = true) :=
  confirmed_iff check_f5ff2b8418a7_46 e
set_option maxRecDepth 4096 in
example : tests check_f5ff2b8418a7_46 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第十九条（节选）　下列船舶航行、靠泊、离泊或者移泊的，应当向引航机构申请引航：（一）在港口水域的外国籍船舶；（二）在港口水域的核动力船舶或者装载核燃料、核废料的船舶；（三）在港口水域的散装液体化学危险品船舶；（四）法律、法规规定需要引航的其他船舶。
连续编号分项核对·列举事项的分项归属
-/
def check_160e86615b3c_19 : Rule :=
  ⟨"下列船舶航行、靠泊、离泊或者移泊的，应当向引航机构申请引航：", .candidate, ["在港口水域的外国籍船舶", "在港口水域的核动力船舶或者装载核燃料、核废料的船舶", "在港口水域的散装液体化学危险品船舶", "法律、法规规定需要引航的其他船舶"]⟩
theorem rule_160e86615b3c_19 (e : Evidence) :
    confirmed check_160e86615b3c_19 e = true ↔ e.sameCase = true ∧ e.common check_160e86615b3c_19.head = .yes ∧
      (∃ s ∈ check_160e86615b3c_19.items, matched check_160e86615b3c_19 e s = true) ∧
      (requiresAll check_160e86615b3c_19.mode = true → ∀ s ∈ check_160e86615b3c_19.items, accounted check_160e86615b3c_19 e s = true) :=
  confirmed_iff check_160e86615b3c_19 e
set_option maxRecDepth 4096 in
example : tests check_160e86615b3c_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第十四条（节选）　价格鉴证机构和价格鉴证人，应当根据下列规定确定涉案物品在价格鉴证基准曰的合理价格：（一）实行国家定价的，按国家定价认证；（二）实行国家指导价的，以规定的中准价为基础，参照市场价格水平计算，其价格水平应当在国家规定范围内；（三）实行市场调节价的，比照市场中等价格计算，合理的价格水平应当不低于在正常生产经营情况下生产企业的生产成本或者经销企业的进货成本，不超过一般的利润率或者进销差率，接近该商品的行业生产平均成本加社会平均利润。
连续编号分项核对·列举事项的分项归属
-/
def check_ea2de79a9e9e_14 : Rule :=
  ⟨"价格鉴证机构和价格鉴证人，应当根据下列规定确定涉案物品在价格鉴证基准曰的合理价格：", .candidate, ["实行国家定价的，按国家定价认证", "实行国家指导价的，以规定的中准价为基础，参照市场价格水平计算，其价格水平应当在国家规定范围内", "实行市场调节价的，比照市场中等价格计算，合理的价格水平应当不低于在正常生产经营情况下生产企业的生产成本或者经销企业的进货成本，不超过一般的利润率或者进销差率，接近该商品的行业生产平均成本加社会平均利润"]⟩
theorem rule_ea2de79a9e9e_14 (e : Evidence) :
    confirmed check_ea2de79a9e9e_14 e = true ↔ e.sameCase = true ∧ e.common check_ea2de79a9e9e_14.head = .yes ∧
      (∃ s ∈ check_ea2de79a9e9e_14.items, matched check_ea2de79a9e9e_14 e s = true) ∧
      (requiresAll check_ea2de79a9e9e_14.mode = true → ∀ s ∈ check_ea2de79a9e9e_14.items, accounted check_ea2de79a9e9e_14 e s = true) :=
  confirmed_iff check_ea2de79a9e9e_14 e
set_option maxRecDepth 4096 in
example : tests check_ea2de79a9e9e_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第十四条（节选）　对侵犯深圳大运会知识产权的违法行为，市场监管部门可以依法采取下列措施：（一）责令停止侵权行为并限期改正，消除影响；（二）没收、销毁侵权物品或者侵权标识、标记；（三）没收、销毁专门用于制造侵权物品、侵权标识、标记的材料、工具、设备；对侵犯深圳大运会知识产权的违法行为，依照法律、法规的规定，可以给予罚款的，从重处罚。
连续编号分项核对·列举事项的分项归属
-/
def check_dfaa6934c8e3_14 : Rule :=
  ⟨"对侵犯深圳大运会知识产权的违法行为，市场监管部门可以依法采取下列措施：", .candidate, ["责令停止侵权行为并限期改正，消除影响", "没收、销毁侵权物品或者侵权标识、标记", "没收、销毁专门用于制造侵权物品、侵权标识、标记的材料、工具、设备；对侵犯深圳大运会知识产权的违法行为，依照法律、法规的规定，可以给予罚款的，从重处罚"]⟩
theorem rule_dfaa6934c8e3_14 (e : Evidence) :
    confirmed check_dfaa6934c8e3_14 e = true ↔ e.sameCase = true ∧ e.common check_dfaa6934c8e3_14.head = .yes ∧
      (∃ s ∈ check_dfaa6934c8e3_14.items, matched check_dfaa6934c8e3_14 e s = true) ∧
      (requiresAll check_dfaa6934c8e3_14.mode = true → ∀ s ∈ check_dfaa6934c8e3_14.items, accounted check_dfaa6934c8e3_14 e s = true) :=
  confirmed_iff check_dfaa6934c8e3_14 e
set_option maxRecDepth 4096 in
example : tests check_dfaa6934c8e3_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第三十二条（节选）　职业训练机构违反本条例第十三条规定，由劳动部门按照下列规定予以处罚：（一）超越办学许可证范围进行职业训练活动的，责令限期改正，没收违法所得；逾期未改正的，处以一万元以上三万元以下罚款；（二）不按规定参加年审或者在年审中被发现不符合设立条件的，责令限期改正；逾期未改正的，吊销办学许可证；（三）出租、转让办学许可证的，责令限期改正，没收违法所得，处以一万元以上三万元以下罚款；逾期未改正的，吊销办学许可证。
连续编号分项核对·列举事项的分项归属
-/
def check_7dfff63d680e_32 : Rule :=
  ⟨"职业训练机构违反本条例第十三条规定，由劳动部门按照下列规定予以处罚：", .candidate, ["超越办学许可证范围进行职业训练活动的，责令限期改正，没收违法所得；逾期未改正的，处以一万元以上三万元以下罚款", "不按规定参加年审或者在年审中被发现不符合设立条件的，责令限期改正；逾期未改正的，吊销办学许可证", "出租、转让办学许可证的，责令限期改正，没收违法所得，处以一万元以上三万元以下罚款；逾期未改正的，吊销办学许可证"]⟩
theorem rule_7dfff63d680e_32 (e : Evidence) :
    confirmed check_7dfff63d680e_32 e = true ↔ e.sameCase = true ∧ e.common check_7dfff63d680e_32.head = .yes ∧
      (∃ s ∈ check_7dfff63d680e_32.items, matched check_7dfff63d680e_32 e s = true) ∧
      (requiresAll check_7dfff63d680e_32.mode = true → ∀ s ∈ check_7dfff63d680e_32.items, accounted check_7dfff63d680e_32 e s = true) :=
  confirmed_iff check_7dfff63d680e_32 e
set_option maxRecDepth 4096 in
example : tests check_7dfff63d680e_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
