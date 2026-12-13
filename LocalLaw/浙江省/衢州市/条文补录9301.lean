import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第十六条（节选）　有关国家机关下列工作事项应当依托人大代表联络站，听取人大代表和人民群众的意见建议：（一）编制立法计划、制定地方性法规和政府规章、开展立法后评估等立法工作；（二）编制监督计划、审议专项工作报告、开展执法检查等监督工作；（三）征集民生实事候选项目；（四）涉及改革发展稳定的重大问题、重大规划、重要政策的制定和实施工作；（五）其他依法应当听取人大代表和人民群众意见建议的事项。
按项核对办理要求
-/
def check_599152f2ac93_16 : Rule :=
  ⟨"有关国家机关下列工作事项应当依托人大代表联络站，听取人大代表和人民群众的意见建议：", .duty, ["编制立法计划、制定地方性法规和政府规章、开展立法后评估等立法工作", "编制监督计划、审议专项工作报告、开展执法检查等监督工作", "征集民生实事候选项目", "涉及改革发展稳定的重大问题、重大规划、重要政策的制定和实施工作", "其他依法应当听取人大代表和人民群众意见建议的事项"]⟩
theorem rule_599152f2ac93_16 (i : Nat) (e : Evidence) :
    review check_599152f2ac93_16 i e = positive check_599152f2ac93_16.mode ↔
    e.scope check_599152f2ac93_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_599152f2ac93_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_599152f2ac93_16 i e
example : tests check_599152f2ac93_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第二十一条（节选）　鼓励金融机构采取下列措施，降低企业信贷成本：（一）根据贷款市场报价利率和不同企业客群特征，推广差异化服务定价机制，加大对小微企业、科技创新、绿色发展等领域的优惠支持；（二）优化对企业的贷款期限管理，依法依规开展无还本续贷等业务；（三）对信用状况良好的企业，合理增加中长期贷款和信用贷款支持；（四）适度提高小微企业不良贷款容忍度。
按项核对政策支持
-/
def check_99ca78556179_21 : Rule :=
  ⟨"鼓励金融机构采取下列措施，降低企业信贷成本：", .support, ["根据贷款市场报价利率和不同企业客群特征，推广差异化服务定价机制，加大对小微企业、科技创新、绿色发展等领域的优惠支持", "优化对企业的贷款期限管理，依法依规开展无还本续贷等业务", "对信用状况良好的企业，合理增加中长期贷款和信用贷款支持", "适度提高小微企业不良贷款容忍度"]⟩
theorem rule_99ca78556179_21 (i : Nat) (e : Evidence) :
    review check_99ca78556179_21 i e = positive check_99ca78556179_21.mode ↔
    e.scope check_99ca78556179_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_99ca78556179_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_99ca78556179_21 i e
example : tests check_99ca78556179_21 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第三十六条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，应当通过下列方式发挥市人民代表大会代表的作用:（一）就地方性法规草案或者草案修改稿征求有关代表的意见;（二）按照代表分专业有重点参与立法工作机制的要求,邀请有关代表全程参与立法调研,听取代表意见;（三）必要时,组织有关代表赴代表联络站听取人民群众的意见；（四）其他方式。
按项核对办理要求
-/
def check_d830d133f043_36 : Rule :=
  ⟨"法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，应当通过下列方式发挥市人民代表大会代表的作用:", .duty, ["就地方性法规草案或者草案修改稿征求有关代表的意见", "按照代表分专业有重点参与立法工作机制的要求,邀请有关代表全程参与立法调研,听取代表意见", "必要时,组织有关代表赴代表联络站听取人民群众的意见", "其他方式"]⟩
theorem rule_d830d133f043_36 (i : Nat) (e : Evidence) :
    review check_d830d133f043_36 i e = positive check_d830d133f043_36.mode ↔
    e.scope check_d830d133f043_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d830d133f043_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d830d133f043_36 i e
example : tests check_d830d133f043_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第三十八条（节选）　鼓励组织和个人在历史文化街区内依法从事下列活动：（一）拍摄影视作品、书画创作、设立文化创作基地、发展围棋、根雕、赏石等文化创意产业；（二）组织西安高腔等当地传统戏曲和民间艺术、民俗、传统技艺等非物质文化遗产的展演；（三）开设各类专题博物馆、陈列馆以及艺术品、民间藏品交易展示场馆；（四）开发南孔古城游、儒学文化游等特色旅游；（五）经营民宿和特色餐饮、小吃；（六）制作、销售、展示衢州名优特产品、民间工艺品、旅游纪念品；（七）举办其他有利于历史文化街区保护和历史文化传承、传播的活动。
按项核对政策支持
-/
def check_4b0f51f78fb4_38 : Rule :=
  ⟨"鼓励组织和个人在历史文化街区内依法从事下列活动：", .support, ["拍摄影视作品、书画创作、设立文化创作基地、发展围棋、根雕、赏石等文化创意产业", "组织西安高腔等当地传统戏曲和民间艺术、民俗、传统技艺等非物质文化遗产的展演", "开设各类专题博物馆、陈列馆以及艺术品、民间藏品交易展示场馆", "开发南孔古城游、儒学文化游等特色旅游", "经营民宿和特色餐饮、小吃", "制作、销售、展示衢州名优特产品、民间工艺品、旅游纪念品", "举办其他有利于历史文化街区保护和历史文化传承、传播的活动"]⟩
theorem rule_4b0f51f78fb4_38 (i : Nat) (e : Evidence) :
    review check_4b0f51f78fb4_38 i e = positive check_4b0f51f78fb4_38.mode ↔
    e.scope check_4b0f51f78fb4_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b0f51f78fb4_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4b0f51f78fb4_38 i e
example : tests check_4b0f51f78fb4_38 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第八条（节选）　鼓励具有中国共产党党员、公职人员身份的村（居）民做好下列工作：（一）到居住地登记基本信息，参与村、社区共建共治；（二）符合条件的，担任居住地所在网格兼职网格员；（三）按照要求开展联系村（居）民家庭的联户活动；（四）完成其他城乡网格化服务管理工作。
按项核对政策支持
-/
def check_5846782de0c8_8 : Rule :=
  ⟨"鼓励具有中国共产党党员、公职人员身份的村（居）民做好下列工作：", .support, ["到居住地登记基本信息，参与村、社区共建共治", "符合条件的，担任居住地所在网格兼职网格员", "按照要求开展联系村（居）民家庭的联户活动", "完成其他城乡网格化服务管理工作"]⟩
theorem rule_5846782de0c8_8 (i : Nat) (e : Evidence) :
    review check_5846782de0c8_8 i e = positive check_5846782de0c8_8.mode ↔
    e.scope check_5846782de0c8_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5846782de0c8_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5846782de0c8_8 i e
example : tests check_5846782de0c8_8 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第二十三条（节选）　禁止任何单位和个人实施下列破坏海绵城市设施设备或者影响其功能的行为：（一）损坏或者擅自挖掘、拆除、改动、占用海绵城市设施；（二）向海绵城市设施排入污水或者倾倒、堆放、丢弃、遗撒固体废物；（三）其他破坏海绵城市设施的行为。
按项核对明列禁止
-/
def check_bf81089d071e_23 : Rule :=
  ⟨"禁止任何单位和个人实施下列破坏海绵城市设施设备或者影响其功能的行为：", .ban, ["损坏或者擅自挖掘、拆除、改动、占用海绵城市设施", "向海绵城市设施排入污水或者倾倒、堆放、丢弃、遗撒固体废物", "其他破坏海绵城市设施的行为"]⟩
theorem rule_bf81089d071e_23 (i : Nat) (e : Evidence) :
    review check_bf81089d071e_23 i e = positive check_bf81089d071e_23.mode ↔
    e.scope check_bf81089d071e_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bf81089d071e_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bf81089d071e_23 i e
example : tests check_bf81089d071e_23 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第三条（节选）　矛盾纠纷预防和多元化解工作应当践行社会主义核心价值观，坚持和发展新时代“枫桥经验”，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，并遵循下列原则：（一）遵守法律、法规，执行国家政策；（二）尊重公序良俗；（三）尊重当事人意愿；（四）鼓励以和解、调解等非诉讼方式及时就地化解；（五）公平、公正、高效、便民。
按项核对办理要求
-/
def check_f84fb5fab109_3 : Rule :=
  ⟨"矛盾纠纷预防和多元化解工作应当践行社会主义核心价值观，坚持和发展新时代“枫桥经验”，坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑，并遵循下列原则：", .duty, ["遵守法律、法规，执行国家政策", "尊重公序良俗", "尊重当事人意愿", "鼓励以和解、调解等非诉讼方式及时就地化解", "公平、公正、高效、便民"]⟩
theorem rule_f84fb5fab109_3 (i : Nat) (e : Evidence) :
    review check_f84fb5fab109_3 i e = positive check_f84fb5fab109_3.mode ↔
    e.scope check_f84fb5fab109_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f84fb5fab109_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f84fb5fab109_3 i e
example : tests check_f84fb5fab109_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第十条（节选）　下列数据应当依法向区域碳账户归集：（一）供电、供气、供热、供油等供能单位依法按月提供的全市以及各区块、各行业的能源供应数据；（二）用煤单位依法按月提供的煤炭消费数据；（三）工业生产过程碳排放企业依法按月提供的石灰石消耗量等生产过程碳排放核算所需数据。
按项核对办理要求
-/
def check_4d16a80d1738_10 : Rule :=
  ⟨"下列数据应当依法向区域碳账户归集：", .duty, ["供电、供气、供热、供油等供能单位依法按月提供的全市以及各区块、各行业的能源供应数据", "用煤单位依法按月提供的煤炭消费数据", "工业生产过程碳排放企业依法按月提供的石灰石消耗量等生产过程碳排放核算所需数据"]⟩
theorem rule_4d16a80d1738_10 (i : Nat) (e : Evidence) :
    review check_4d16a80d1738_10 i e = positive check_4d16a80d1738_10.mode ↔
    e.scope check_4d16a80d1738_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d16a80d1738_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4d16a80d1738_10 i e
example : tests check_4d16a80d1738_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《衢州市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d1f16c2049
原文节选
第八条（节选）　支持职业学校和企业在下列方面开展合作：（一）推行中国特色学徒制；（二）开展教育教学改革，合作设置专业，构建课程体系、研发课程标准、开发特色教材等；（三）开展职业教育教师培养培训和教学创新团队建设，共建教师实践流动站、“双师型”教师培养培训基地等；（四）联合开展企业职工培训、学历教育；（五）共建实习实训基地、企业培训中心等，开展教学实习、技能实训、岗位体验、就业实践、考核评价；（六）共建产业学院、共富学院、驻企服务站和技能大师工作室等，开展科技攻关、技术服务、产品研发、成果转化；（七）依法引进优质职业教育资源；（八）联合开展职业技能竞赛等活动，评选优秀实习实训学生，培养能工巧匠、大国工匠等；（九）其他方面或者形式的合作。
按项核对政策支持
-/
def check_0bf9c85e0836_8 : Rule :=
  ⟨"支持职业学校和企业在下列方面开展合作：", .support, ["推行中国特色学徒制", "开展教育教学改革，合作设置专业，构建课程体系、研发课程标准、开发特色教材等", "开展职业教育教师培养培训和教学创新团队建设，共建教师实践流动站、“双师型”教师培养培训基地等", "联合开展企业职工培训、学历教育", "共建实习实训基地、企业培训中心等，开展教学实习、技能实训、岗位体验、就业实践、考核评价", "共建产业学院、共富学院、驻企服务站和技能大师工作室等，开展科技攻关、技术服务、产品研发、成果转化", "依法引进优质职业教育资源", "联合开展职业技能竞赛等活动，评选优秀实习实训学生，培养能工巧匠、大国工匠等", "其他方面或者形式的合作"]⟩
theorem rule_0bf9c85e0836_8 (i : Nat) (e : Evidence) :
    review check_0bf9c85e0836_8 i e = positive check_0bf9c85e0836_8.mode ↔
    e.scope check_0bf9c85e0836_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0bf9c85e0836_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0bf9c85e0836_8 i e
example : tests check_0bf9c85e0836_8 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
