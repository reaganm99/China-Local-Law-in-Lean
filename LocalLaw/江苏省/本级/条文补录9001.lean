import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《江苏省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821
原文节选
第十六条（节选）　省人民代表大会有关专门委员会、常务委员会有关工作机构审议、研究议案，应当通过走访、调研、座谈等方式听取提出议案的代表以及有关方面代表的意见，
办理要求中的列举方式核对
-/
def check_c1245f747905_16 : Rule :=
  ⟨"省人民代表大会有关专门委员会、常务委员会有关工作机构审议、研究议案，应当通过", ["走访", "调研", "座谈"], "方式", "听取提出议案的代表以及有关方面代表的意见"⟩
theorem rule_c1245f747905_16 (e : Evidence) :
    review check_c1245f747905_16 e = .listed ↔ matched check_c1245f747905_16 e :=
  listed_iff check_c1245f747905_16 e
example : tests check_c1245f747905_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第二十五条（节选）　省人民代表大会会议通过广播、电视、报刊、网络等媒体进行公开报道。
列明手段与对应事项核对
-/
def check_294b2a91c307_25 : Rule :=
  ⟨"省人民代表大会会议通过", ["广播", "电视", "报刊", "网络"], "媒体", "进行公开报道"⟩
theorem rule_294b2a91c307_25 (e : Evidence) :
    review check_294b2a91c307_25 e = .listed ↔ matched check_294b2a91c307_25 e :=
  listed_iff check_294b2a91c307_25 e
example : tests check_294b2a91c307_25 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第五十三条（节选）　本省鼓励部门、地方、行业建立科技成果评价信息服务平台，利用大数据、人工智能等技术手段，开发信息化评价工具，综合运用概念验证、技术预测、创新大赛等方式，推广标准化评价，
列明手段与对应事项核对
-/
def check_dffa907e08c8_53 : Rule :=
  ⟨"本省鼓励部门、地方、行业建立科技成果评价信息服务平台，利用大数据、人工智能等技术手段，开发信息化评价工具，综合运用", ["概念验证", "技术预测", "创新大赛"], "方式", "推广标准化评价"⟩
theorem rule_dffa907e08c8_53 (e : Evidence) :
    review check_dffa907e08c8_53 e = .listed ↔ matched check_dffa907e08c8_53 e :=
  listed_iff check_dffa907e08c8_53 e
example : tests check_dffa907e08c8_53 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第五条（节选）　本省会同上海市、浙江省通过规划统筹、标准统一、平台共建、资源共享、资质互认、数据互通等方式，畅通要素流动，
列明手段与对应事项核对
-/
def check_49cd1e9671ef_5 : Rule :=
  ⟨"本省会同上海市、浙江省通过", ["规划统筹", "标准统一", "平台共建", "资源共享", "资质互认", "数据互通"], "方式", "畅通要素流动"⟩
theorem rule_49cd1e9671ef_5 (e : Evidence) :
    review check_49cd1e9671ef_5 e = .listed ↔ matched check_49cd1e9671ef_5 e :=
  listed_iff check_49cd1e9671ef_5 e
example : tests check_49cd1e9671ef_5 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第十九条（节选）　通过政策、补贴等措施鼓励金融机构支持农村扶贫开发地区发展，
列明手段与对应事项核对
-/
def check_bd0e0ea9d2b9_19 : Rule :=
  ⟨"通过", ["政策", "补贴"], "措施", "鼓励金融机构支持农村扶贫开发地区发展"⟩
theorem rule_bd0e0ea9d2b9_19 (e : Evidence) :
    review check_bd0e0ea9d2b9_19 e = .listed ↔ matched check_bd0e0ea9d2b9_19 e :=
  listed_iff check_bd0e0ea9d2b9_19 e
example : tests check_bd0e0ea9d2b9_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第十一条（节选）　省人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释和批准地方性法规等形式，增强立法的系统性、整体性、协同性、时效性，
列明手段与对应事项核对
-/
def check_b6c8d2f959a6_11 : Rule :=
  ⟨"省人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止", "解释和批准地方性法规"], "形式", "增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_b6c8d2f959a6_11 (e : Evidence) :
    review check_b6c8d2f959a6_11 e = .listed ↔ matched check_b6c8d2f959a6_11 e :=
  listed_iff check_b6c8d2f959a6_11 e
example : tests check_b6c8d2f959a6_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第十六条（节选）　地方各级人民政府可以通过政府购买服务、给予补助等方式，鼓励和支持村农业技术服务站点和农民技术人员开展农业技术推广。
可选手段及所属事项核对
-/
def check_ca67efd60384_16 : Rule :=
  ⟨"地方各级人民政府可以通过", ["政府购买服务", "给予补助"], "方式", "鼓励和支持村农业技术服务站点和农民技术人员开展农业技术推广"⟩
theorem rule_ca67efd60384_16 (e : Evidence) :
    review check_ca67efd60384_16 e = .listed ↔ matched check_ca67efd60384_16 e :=
  listed_iff check_ca67efd60384_16 e
example : tests check_ca67efd60384_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第二十一条（节选）　农业技术推广单位可以通过技术培训、现场观摩、入户指导、建立示范基地等方式，教育和引导农业劳动者、农业生产经营组织应用农业技术。
可选手段及所属事项核对
-/
def check_ca67efd60384_21 : Rule :=
  ⟨"农业技术推广单位可以通过", ["技术培训", "现场观摩", "入户指导", "建立示范基地"], "方式", "教育和引导农业劳动者、农业生产经营组织应用农业技术"⟩
theorem rule_ca67efd60384_21 (e : Evidence) :
    review check_ca67efd60384_21 e = .listed ↔ matched check_ca67efd60384_21 e :=
  listed_iff check_ca67efd60384_21 e
example : tests check_ca67efd60384_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第二十七条（节选）　有条件的地方应当通过提供场地、开办网站等方式给予支持。
办理要求中的列举方式核对
-/
def check_e3de8dab7a2d_27 : Rule :=
  ⟨"有条件的地方应当通过", ["提供场地", "开办网站"], "方式", "给予支持"⟩
theorem rule_e3de8dab7a2d_27 (e : Evidence) :
    review check_e3de8dab7a2d_27 e = .listed ↔ matched check_e3de8dab7a2d_27 e :=
  listed_iff check_e3de8dab7a2d_27 e
example : tests check_e3de8dab7a2d_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第二十五条（节选）　省人民代表大会常务委员会通过听取和审议专项工作报告、开展执法检查等方式，加强对本省推进长三角一卡通相关情况的监督。
列明手段与对应事项核对
-/
def check_a0f37e75dc86_25 : Rule :=
  ⟨"省人民代表大会常务委员会通过", ["听取和审议专项工作报告", "开展执法检查"], "方式", "加强对本省推进长三角一卡通相关情况的监督"⟩
theorem rule_a0f37e75dc86_25 (e : Evidence) :
    review check_a0f37e75dc86_25 e = .listed ↔ matched check_a0f37e75dc86_25 e :=
  listed_iff check_a0f37e75dc86_25 e
example : tests check_a0f37e75dc86_25 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第七条（节选）　建立健全社会保险基金的筹集机制，通过加强社会保险费征缴、财政预算补助、依法划转部分国有资产、社会筹集等措施，多渠道筹集社会保险基金。
列明手段与对应事项核对
-/
def check_5503d16dbad6_7 : Rule :=
  ⟨"建立健全社会保险基金的筹集机制，通过", ["加强社会保险费征缴", "财政预算补助", "依法划转部分国有资产", "社会筹集"], "措施", "多渠道筹集社会保险基金"⟩
theorem rule_5503d16dbad6_7 (e : Evidence) :
    review check_5503d16dbad6_7 e = .listed ↔ matched check_5503d16dbad6_7 e :=
  listed_iff check_5503d16dbad6_7 e
example : tests check_5503d16dbad6_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第二十九条（节选）　支持和引导软件领域创新成果通过申请专利和集成电路布图设计专有权登记、著作权登记等方式加强知识产权保护。
列明手段与对应事项核对
-/
def check_07f71b14e6f5_29 : Rule :=
  ⟨"支持和引导软件领域创新成果通过", ["申请专利和集成电路布图设计专有权登记", "著作权登记"], "方式", "加强知识产权保护"⟩
theorem rule_07f71b14e6f5_29 (e : Evidence) :
    review check_07f71b14e6f5_29 e = .listed ↔ matched check_07f71b14e6f5_29 e :=
  listed_iff check_07f71b14e6f5_29 e
example : tests check_07f71b14e6f5_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
