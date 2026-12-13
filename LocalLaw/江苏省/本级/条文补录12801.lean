import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第十三条（节选）　县级以上地方各级人民代表大会常务委员会负责下列信访事项：（一）对本级人民代表大会及其常务委员会作出的决议、决定和制定、批准的地方性法规的意见和建议；（二）对本级人民代表大会及其常务委员会工作的意见和建议；（三）对本级人民代表大会及其常务委员会选举、任命的人员履职行为的建议、批评和意见；（四）对本级人民代表大会代表执行代表职务的建议、批评和意见；（五）对本级人民政府、监察委员会、人民法院、人民检察院工作的建议、批评和意见；（六）对下一级人民代表大会及其常务委员会作出的决议、决定的意见和建议；（七）依法应当由人民代表大会及其常务委员会负责的其他信访事项。
列举事项的分项归属
-/
def check_b6b5b679d27a_13 : Rule :=
  ⟨"县级以上地方各级人民代表大会常务委员会负责下列信访事项：", .candidate, ["对本级人民代表大会及其常务委员会作出的决议、决定和制定、批准的地方性法规的意见和建议", "对本级人民代表大会及其常务委员会工作的意见和建议", "对本级人民代表大会及其常务委员会选举、任命的人员履职行为的建议、批评和意见", "对本级人民代表大会代表执行代表职务的建议、批评和意见", "对本级人民政府、监察委员会、人民法院、人民检察院工作的建议、批评和意见", "对下一级人民代表大会及其常务委员会作出的决议、决定的意见和建议", "依法应当由人民代表大会及其常务委员会负责的其他信访事项"]⟩
theorem rule_b6b5b679d27a_13 (e : Evidence) :
    confirmed check_b6b5b679d27a_13 e = true ↔ e.sameCase = true ∧ e.common check_b6b5b679d27a_13.head = .yes ∧
      (∃ s ∈ check_b6b5b679d27a_13.items, matched check_b6b5b679d27a_13 e s = true) ∧
      (requiresAll check_b6b5b679d27a_13.mode = true → ∀ s ∈ check_b6b5b679d27a_13.items, accounted check_b6b5b679d27a_13 e s = true) :=
  confirmed_iff check_b6b5b679d27a_13 e
set_option maxRecDepth 4096 in
example : tests check_b6b5b679d27a_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第十四条（节选）　人民政府及其工作部门负责下列信访事项：（一）对本行政区域内的经济、文化和社会事业等的意见和建议；（二）对行政机关执行法律、法规、规章和本级人民代表大会及其常务委员会的决议、决定以及上级行政机关决定、命令的意见和建议；（三）对行政机关制定的规章、决定、命令等规范性文件的意见和建议；（四）对行政机关及其工作人员的建议、批评和意见或者不服其职务行为的投诉请求；（五）对行政机关职权范围内应予解决的事项的投诉请求；（六）对法律、法规授权的管理公共事务的组织及其工作人员的建议、批评和意见或者不服其职务行为的投诉请求；（七）对社会团体或者企业事业单位中由国家行政机关任命、派出的人员的建议、批评和意见或者不服其职务行为的投诉请求；（八）对村（居）民委员会及其成员的建议、批评和意见或者不服其职务行为的投诉请求；（九）依法应当由人民政府及其工作部门负责的其他信访事项。
列举事项的分项归属
-/
def check_b6b5b679d27a_14 : Rule :=
  ⟨"人民政府及其工作部门负责下列信访事项：", .candidate, ["对本行政区域内的经济、文化和社会事业等的意见和建议", "对行政机关执行法律、法规、规章和本级人民代表大会及其常务委员会的决议、决定以及上级行政机关决定、命令的意见和建议", "对行政机关制定的规章、决定、命令等规范性文件的意见和建议", "对行政机关及其工作人员的建议、批评和意见或者不服其职务行为的投诉请求", "对行政机关职权范围内应予解决的事项的投诉请求", "对法律、法规授权的管理公共事务的组织及其工作人员的建议、批评和意见或者不服其职务行为的投诉请求", "对社会团体或者企业事业单位中由国家行政机关任命、派出的人员的建议、批评和意见或者不服其职务行为的投诉请求", "对村（居）民委员会及其成员的建议、批评和意见或者不服其职务行为的投诉请求", "依法应当由人民政府及其工作部门负责的其他信访事项"]⟩
theorem rule_b6b5b679d27a_14 (e : Evidence) :
    confirmed check_b6b5b679d27a_14 e = true ↔ e.sameCase = true ∧ e.common check_b6b5b679d27a_14.head = .yes ∧
      (∃ s ∈ check_b6b5b679d27a_14.items, matched check_b6b5b679d27a_14 e s = true) ∧
      (requiresAll check_b6b5b679d27a_14.mode = true → ∀ s ∈ check_b6b5b679d27a_14.items, accounted check_b6b5b679d27a_14 e s = true) :=
  confirmed_iff check_b6b5b679d27a_14 e
set_option maxRecDepth 4096 in
example : tests check_b6b5b679d27a_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第十八条（节选）　信访工作机构代表国家机关处理信访事项，具体承担下列工作：（一）登记、受理、转送、交办信访事项；（二）协调处理和督查、督办信访事项；（三）调查研究信访情况，研判信访形势，提出工作意见、建议；（四）指导、督促、检查、考核信访工作，落实信访工作标准化体系建设要求；（五）开展人民建议征集，反映社情民意；（六）宣传法律、法规和政策；（七）法律、法规规定的其他职责。
列举事项的分项归属
-/
def check_b6b5b679d27a_18 : Rule :=
  ⟨"信访工作机构代表国家机关处理信访事项，具体承担下列工作：", .candidate, ["登记、受理、转送、交办信访事项", "协调处理和督查、督办信访事项", "调查研究信访情况，研判信访形势，提出工作意见、建议", "指导、督促、检查、考核信访工作，落实信访工作标准化体系建设要求", "开展人民建议征集，反映社情民意", "宣传法律、法规和政策", "法律、法规规定的其他职责"]⟩
theorem rule_b6b5b679d27a_18 (e : Evidence) :
    confirmed check_b6b5b679d27a_18 e = true ↔ e.sameCase = true ∧ e.common check_b6b5b679d27a_18.head = .yes ∧
      (∃ s ∈ check_b6b5b679d27a_18.items, matched check_b6b5b679d27a_18 e s = true) ∧
      (requiresAll check_b6b5b679d27a_18.mode = true → ∀ s ∈ check_b6b5b679d27a_18.items, accounted check_b6b5b679d27a_18 e s = true) :=
  confirmed_iff check_b6b5b679d27a_18 e
set_option maxRecDepth 4096 in
example : tests check_b6b5b679d27a_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第二十一条（节选）　下列资产属于农村集体资产：（一）依法属于集体所有的土地和森林、山岭、荒地、滩涂、水域等资源性资产；（二）集体所有的用于生产经营的建筑物、构筑物、设施设备、库存物品、各种货币资产、集体投资兴办的企业及其所持有的其他经济组织的资产份额、无形资产等经营性资产；（三）集体所有的用于公共服务的教育、科技、文化、卫生、体育等方面的非经营性资产；（四）集体所有的其他有形和无形资产。
列举事项的分项归属
-/
def check_59d375b99fa9_21 : Rule :=
  ⟨"下列资产属于农村集体资产：", .candidate, ["依法属于集体所有的土地和森林、山岭、荒地、滩涂、水域等资源性资产", "集体所有的用于生产经营的建筑物、构筑物、设施设备、库存物品、各种货币资产、集体投资兴办的企业及其所持有的其他经济组织的资产份额、无形资产等经营性资产", "集体所有的用于公共服务的教育、科技、文化、卫生、体育等方面的非经营性资产", "集体所有的其他有形和无形资产"]⟩
theorem rule_59d375b99fa9_21 (e : Evidence) :
    confirmed check_59d375b99fa9_21 e = true ↔ e.sameCase = true ∧ e.common check_59d375b99fa9_21.head = .yes ∧
      (∃ s ∈ check_59d375b99fa9_21.items, matched check_59d375b99fa9_21 e s = true) ∧
      (requiresAll check_59d375b99fa9_21.mode = true → ∀ s ∈ check_59d375b99fa9_21.items, accounted check_59d375b99fa9_21 e s = true) :=
  confirmed_iff check_59d375b99fa9_21 e
set_option maxRecDepth 4096 in
example : tests check_59d375b99fa9_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第三条（节选）　农民专业合作社以其成员为主要服务对象，开展以下一种或者多种业务：（一）农业生产资料的购买、使用；（二）农产品的生产、销售、加工、运输、贮藏及其他相关服务；（三）农村民间工艺及制品、休闲农业和乡村旅游资源的开发经营等；（四）与农业生产经营有关的技术、信息、设施建设运营等服务。
列举事项的分项归属
-/
def check_fdf7ffda665f_3 : Rule :=
  ⟨"农民专业合作社以其成员为主要服务对象，开展以下一种或者多种业务：", .candidate, ["农业生产资料的购买、使用", "农产品的生产、销售、加工、运输、贮藏及其他相关服务", "农村民间工艺及制品、休闲农业和乡村旅游资源的开发经营等", "与农业生产经营有关的技术、信息、设施建设运营等服务"]⟩
theorem rule_fdf7ffda665f_3 (e : Evidence) :
    confirmed check_fdf7ffda665f_3 e = true ↔ e.sameCase = true ∧ e.common check_fdf7ffda665f_3.head = .yes ∧
      (∃ s ∈ check_fdf7ffda665f_3.items, matched check_fdf7ffda665f_3 e s = true) ∧
      (requiresAll check_fdf7ffda665f_3.mode = true → ∀ s ∈ check_fdf7ffda665f_3.items, accounted check_fdf7ffda665f_3 e s = true) :=
  confirmed_iff check_fdf7ffda665f_3 e
set_option maxRecDepth 4096 in
example : tests check_fdf7ffda665f_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第六十条（节选）　投标人有下列行为之一造成招标人重新招标的，招标人重新招标时可以拒绝其参加投标：（一）资格预审合格后，投标人无正当理由不获取招标文件或者获取招标文件后放弃投标；（二）在投标截止时间后撤销投标文件；（三）放弃中标；（四）串通投标；（五）存在弄虚作假行为；（六）以可能影响履约的异常低价参加投标；（七）其他违反法律、法规的行为。
择一事由的触发
-/
def check_1f012bf1d8d5_60 : Rule :=
  ⟨"投标人有下列行为之一造成招标人重新招标的，招标人重新招标时可以拒绝其参加投标：", .reason, ["资格预审合格后，投标人无正当理由不获取招标文件或者获取招标文件后放弃投标", "在投标截止时间后撤销投标文件", "放弃中标", "串通投标", "存在弄虚作假行为", "以可能影响履约的异常低价参加投标", "其他违反法律、法规的行为"]⟩
theorem rule_1f012bf1d8d5_60 (e : Evidence) :
    confirmed check_1f012bf1d8d5_60 e = true ↔ e.sameCase = true ∧ e.common check_1f012bf1d8d5_60.head = .yes ∧
      (∃ s ∈ check_1f012bf1d8d5_60.items, matched check_1f012bf1d8d5_60 e s = true) ∧
      (requiresAll check_1f012bf1d8d5_60.mode = true → ∀ s ∈ check_1f012bf1d8d5_60.items, accounted check_1f012bf1d8d5_60 e s = true) :=
  confirmed_iff check_1f012bf1d8d5_60 e
set_option maxRecDepth 4096 in
example : tests check_1f012bf1d8d5_60 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百一十七条（节选）　行政协议适用于下列事项：（一）政府特许经营；（二）土地、房屋等征收征用补偿；（三）矿业权等国有自然资源使用权出让；（四）政府投资的保障性住房的租赁、买卖等；（五）政府与社会资本合作；（六）可以订立行政协议的其他事项。
列举事项的分项归属
-/
def check_9058c6e11002_117 : Rule :=
  ⟨"行政协议适用于下列事项：", .candidate, ["政府特许经营", "土地、房屋等征收征用补偿", "矿业权等国有自然资源使用权出让", "政府投资的保障性住房的租赁、买卖等", "政府与社会资本合作", "可以订立行政协议的其他事项"]⟩
theorem rule_9058c6e11002_117 (e : Evidence) :
    confirmed check_9058c6e11002_117 e = true ↔ e.sameCase = true ∧ e.common check_9058c6e11002_117.head = .yes ∧
      (∃ s ∈ check_9058c6e11002_117.items, matched check_9058c6e11002_117 e s = true) ∧
      (requiresAll check_9058c6e11002_117.mode = true → ∀ s ∈ check_9058c6e11002_117.items, accounted check_9058c6e11002_117 e s = true) :=
  confirmed_iff check_9058c6e11002_117 e
set_option maxRecDepth 4096 in
example : tests check_9058c6e11002_117 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第二十五条（节选）　上道路行驶的机动车应当符合下列规定：（一）不得安装或者使用强光灯、高音喇叭、大功率音响、可变式号牌或者其他影响交通管理设施功能、影响通行安全的装置。（二）不得违反规定安装搭载人员的设备。（三）不得在前后窗粘贴遮挡驾驶视线的文字、图案，不得在车内前后窗台放置遮挡驾驶视线的物品，不得使用镜面反光遮阳膜，不得在汽车外车身放置、粘贴影响交通安全的物品。（四）号牌按照规定安装固封，保持清晰、完整，不得遮挡、倒置；取得临时号牌上道路行驶的，按照规定粘贴临时号牌；号牌变形、残缺、褪色或者字迹模糊的，及时申请换领。
逐项要求的履行记录
-/
def check_ea992f929534_25 : Rule :=
  ⟨"上道路行驶的机动车应当符合下列规定：", .duty, ["不得安装或者使用强光灯、高音喇叭、大功率音响、可变式号牌或者其他影响交通管理设施功能、影响通行安全的装置", "不得违反规定安装搭载人员的设备", "不得在前后窗粘贴遮挡驾驶视线的文字、图案，不得在车内前后窗台放置遮挡驾驶视线的物品，不得使用镜面反光遮阳膜，不得在汽车外车身放置、粘贴影响交通安全的物品", "号牌按照规定安装固封，保持清晰、完整，不得遮挡、倒置；取得临时号牌上道路行驶的，按照规定粘贴临时号牌；号牌变形、残缺、褪色或者字迹模糊的，及时申请换领"]⟩
theorem rule_ea992f929534_25 (e : Evidence) :
    confirmed check_ea992f929534_25 e = true ↔ e.sameCase = true ∧ e.common check_ea992f929534_25.head = .yes ∧
      (∃ s ∈ check_ea992f929534_25.items, matched check_ea992f929534_25 e s = true) ∧
      (requiresAll check_ea992f929534_25.mode = true → ∀ s ∈ check_ea992f929534_25.items, accounted check_ea992f929534_25 e s = true) :=
  confirmed_iff check_ea992f929534_25 e
set_option maxRecDepth 4096 in
example : tests check_ea992f929534_25 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第四十七条（节选）　下列车辆、工具不得在道路上通行：（一）叉车、场地观光游览车、滑板车、独轮车、平衡车等非道路车辆；（二）滑板、旱冰鞋等滑行工具；（三）法律、法规规定的其他不得在道路上通行的车辆、工具等。
列举禁令的行为命中
-/
def check_ea992f929534_47 : Rule :=
  ⟨"下列车辆、工具不得在道路上通行：", .prohibited, ["叉车、场地观光游览车、滑板车、独轮车、平衡车等非道路车辆", "滑板、旱冰鞋等滑行工具", "法律、法规规定的其他不得在道路上通行的车辆、工具等"]⟩
theorem rule_ea992f929534_47 (e : Evidence) :
    confirmed check_ea992f929534_47 e = true ↔ e.sameCase = true ∧ e.common check_ea992f929534_47.head = .yes ∧
      (∃ s ∈ check_ea992f929534_47.items, matched check_ea992f929534_47 e s = true) ∧
      (requiresAll check_ea992f929534_47.mode = true → ∀ s ∈ check_ea992f929534_47.items, accounted check_ea992f929534_47 e s = true) :=
  confirmed_iff check_ea992f929534_47 e
set_option maxRecDepth 4096 in
example : tests check_ea992f929534_47 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
