import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第四条（节选）　市、县（市、区）人民政府应当结合本地实际，在全面提高普惠均等营商环境水平基础上，依法探索符合本地产业高质量发展需要的优化营商环境具体措施，打造对标国内外先进标准、体现本地特色、彰显本地优势的营商环境制度创新、典型案例、最佳实践。
层级履行核对
-/
def check_51c0390a6eaf_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合本地实际，在全面提高普惠均等营商环境水平基础上，依法探索符合本地产业高质量发展需要的优化营商环境具体措施，打造对标国内外先进标准、体现本地特色、彰显本地优势的营商环境制度创新、典型案例、最佳实践"⟩
theorem rule_51c0390a6eaf_4 (e : Evidence) :
    review check_51c0390a6eaf_4 e = .differentLevel ↔
    (e check_51c0390a6eaf_4).area = .yes ∧ ∃ k, (e check_51c0390a6eaf_4).category = some k ∧
      k ∉ check_51c0390a6eaf_4.named := other_level_iff check_51c0390a6eaf_4 e
example : tests check_51c0390a6eaf_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第六条（节选）　市、县（市、区）人民政府应当对照国家营商环境评价体系，以市场主体和社会公众满意度为导向，完善优化营商环境的政策措施，发挥营商环境评价体系的引领和督促作用。
层级履行核对
-/
def check_51c0390a6eaf_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对照国家营商环境评价体系，以市场主体和社会公众满意度为导向，完善优化营商环境的政策措施，发挥营商环境评价体系的引领和督促作用"⟩
theorem rule_51c0390a6eaf_6 (e : Evidence) :
    review check_51c0390a6eaf_6 e = .differentLevel ↔
    (e check_51c0390a6eaf_6).area = .yes ∧ ∃ k, (e check_51c0390a6eaf_6).category = some k ∧
      k ∉ check_51c0390a6eaf_6.named := other_level_iff check_51c0390a6eaf_6 e
example : tests check_51c0390a6eaf_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第七条（节选）　市、县（市、区）人民政府应当适应新业态、新模式发展的需要，推动数字技术与政务服务深度融合，推行错时、延时、预约、全天候政务服务，打造优质营商服务品牌。
层级履行核对
-/
def check_51c0390a6eaf_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "适应新业态、新模式发展的需要，推动数字技术与政务服务深度融合，推行错时、延时、预约、全天候政务服务，打造优质营商服务品牌"⟩
theorem rule_51c0390a6eaf_7 (e : Evidence) :
    review check_51c0390a6eaf_7 e = .differentLevel ↔
    (e check_51c0390a6eaf_7).area = .yes ∧ ∃ k, (e check_51c0390a6eaf_7).category = some k ∧
      k ∉ check_51c0390a6eaf_7.named := other_level_iff check_51c0390a6eaf_7 e
example : tests check_51c0390a6eaf_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第十三条（节选）　市、县（市、区）人民政府及其有关部门应当实行开办企业全流程网上办理，企业营业执照申领、印章刻制、涉税业务办理、预约银行开户、社保登记、住房公积金缴存登记等一网填报、合并申请、一次办理。
层级履行核对
-/
def check_51c0390a6eaf_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "实行开办企业全流程网上办理，企业营业执照申领、印章刻制、涉税业务办理、预约银行开户、社保登记、住房公积金缴存登记等一网填报、合并申请、一次办理"⟩
theorem rule_51c0390a6eaf_13 (e : Evidence) :
    review check_51c0390a6eaf_13 e = .differentLevel ↔
    (e check_51c0390a6eaf_13).area = .yes ∧ ∃ k, (e check_51c0390a6eaf_13).category = some k ∧
      k ∉ check_51c0390a6eaf_13.named := other_level_iff check_51c0390a6eaf_13 e
example : tests check_51c0390a6eaf_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当依托政务信息资源共享交换平台提供金融服务信息，组织金融机构与中小企业融资服务对接，为市场主体提供高效便利的金融支持。
层级履行核对
-/
def check_51c0390a6eaf_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "依托政务信息资源共享交换平台提供金融服务信息，组织金融机构与中小企业融资服务对接，为市场主体提供高效便利的金融支持"⟩
theorem rule_51c0390a6eaf_21 (e : Evidence) :
    review check_51c0390a6eaf_21 e = .differentLevel ↔
    (e check_51c0390a6eaf_21).area = .yes ∧ ∃ k, (e check_51c0390a6eaf_21).category = some k ∧
      k ∉ check_51c0390a6eaf_21.named := other_level_iff check_51c0390a6eaf_21 e
example : tests check_51c0390a6eaf_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当完善社会信用体系建设，持续推进政务诚信、商务诚信、社会诚信和司法公信建设，提高社会诚信意识和信用水平，维护信用信息安全，严格保护商业秘密和个人隐私。
层级履行核对
-/
def check_51c0390a6eaf_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "完善社会信用体系建设，持续推进政务诚信、商务诚信、社会诚信和司法公信建设，提高社会诚信意识和信用水平，维护信用信息安全，严格保护商业秘密和个人隐私"⟩
theorem rule_51c0390a6eaf_23 (e : Evidence) :
    review check_51c0390a6eaf_23 e = .differentLevel ↔
    (e check_51c0390a6eaf_23).area = .yes ∧ ∃ k, (e check_51c0390a6eaf_23).category = some k ∧
      k ∉ check_51c0390a6eaf_23.named := other_level_iff check_51c0390a6eaf_23 e
example : tests check_51c0390a6eaf_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当细化政务服务标准，制定政务服务事项标准化流程，依托一个办理平台，统一线上线下服务标准，对同一事项无差别受理、同标准办理。
层级履行核对
-/
def check_51c0390a6eaf_29 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "细化政务服务标准，制定政务服务事项标准化流程，依托一个办理平台，统一线上线下服务标准，对同一事项无差别受理、同标准办理"⟩
theorem rule_51c0390a6eaf_29 (e : Evidence) :
    review check_51c0390a6eaf_29 e = .differentLevel ↔
    (e check_51c0390a6eaf_29).area = .yes ∧ ∃ k, (e check_51c0390a6eaf_29).category = some k ∧
      k ∉ check_51c0390a6eaf_29.named := other_level_iff check_51c0390a6eaf_29 e
example : tests check_51c0390a6eaf_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第四十八条（节选）　市、县（市、区）人民政府及其有关部门应当整合律师、公证、司法鉴定、调解、仲裁等公共法律服务资源，加快推进公共法律服务体系建设，全面提升公共法律服务能力和水平，为优化营商环境提供全方位法律服务。
层级履行核对
-/
def check_51c0390a6eaf_48 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "整合律师、公证、司法鉴定、调解、仲裁等公共法律服务资源，加快推进公共法律服务体系建设，全面提升公共法律服务能力和水平，为优化营商环境提供全方位法律服务"⟩
theorem rule_51c0390a6eaf_48 (e : Evidence) :
    review check_51c0390a6eaf_48 e = .differentLevel ↔
    (e check_51c0390a6eaf_48).area = .yes ∧ ∃ k, (e check_51c0390a6eaf_48).category = some k ∧
      k ∉ check_51c0390a6eaf_48.named := other_level_iff check_51c0390a6eaf_48 e
example : tests check_51c0390a6eaf_48 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第五十四条（节选）　市、县（市、区）人民政府应当优化交通基础设施布局，加快区域交通一体化建设，实现多种交通方式互联互通，发展绿色交通，畅通物流运输，提高交通运输公共服务均等化水平。
层级履行核对
-/
def check_51c0390a6eaf_54 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "优化交通基础设施布局，加快区域交通一体化建设，实现多种交通方式互联互通，发展绿色交通，畅通物流运输，提高交通运输公共服务均等化水平"⟩
theorem rule_51c0390a6eaf_54 (e : Evidence) :
    review check_51c0390a6eaf_54 e = .differentLevel ↔
    (e check_51c0390a6eaf_54).area = .yes ∧ ∃ k, (e check_51c0390a6eaf_54).category = some k ∧
      k ∉ check_51c0390a6eaf_54.named := other_level_iff check_51c0390a6eaf_54 e
example : tests check_51c0390a6eaf_54 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当在永久性绿地区域设置显著标识，注明永久性绿地名称、界址、确定时间、管理责任单位等内容。
层级履行核对
-/
def check_ff61b9dc1ac9_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在永久性绿地区域设置显著标识，注明永久性绿地名称、界址、确定时间、管理责任单位等内容"⟩
theorem rule_ff61b9dc1ac9_25 (e : Evidence) :
    review check_ff61b9dc1ac9_25 e = .differentLevel ↔
    (e check_ff61b9dc1ac9_25).area = .yes ∧ ∃ k, (e check_ff61b9dc1ac9_25).category = some k ∧
      k ∉ check_ff61b9dc1ac9_25.named := other_level_iff check_ff61b9dc1ac9_25 e
example : tests check_ff61b9dc1ac9_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第十条（节选）　市、县（市、区）人民政府及有关部门应当通过报刊、广播、电视、网络等新闻媒体，加强城镇容貌和环境卫生法律、法规的宣传，增强公民的城镇容貌和环境卫生保护意识，提高公民的公共道德水平。
层级履行核对
-/
def check_4142b0dcd456_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "通过报刊、广播、电视、网络等新闻媒体，加强城镇容貌和环境卫生法律、法规的宣传，增强公民的城镇容貌和环境卫生保护意识，提高公民的公共道德水平"⟩
theorem rule_4142b0dcd456_10 (e : Evidence) :
    review check_4142b0dcd456_10 e = .differentLevel ↔
    (e check_4142b0dcd456_10).area = .yes ∧ ∃ k, (e check_4142b0dcd456_10).category = some k ∧
      k ∉ check_4142b0dcd456_10.named := other_level_iff check_4142b0dcd456_10 e
example : tests check_4142b0dcd456_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第六十三条（节选）　市、县（市、区）人民政府应当保障城市管理人员、装备、技术等方面的资金投入。
层级履行核对
-/
def check_4142b0dcd456_63 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "保障城市管理人员、装备、技术等方面的资金投入"⟩
theorem rule_4142b0dcd456_63 (e : Evidence) :
    review check_4142b0dcd456_63 e = .differentLevel ↔
    (e check_4142b0dcd456_63).area = .yes ∧ ∃ k, (e check_4142b0dcd456_63).category = some k ∧
      k ∉ check_4142b0dcd456_63.named := other_level_iff check_4142b0dcd456_63 e
example : tests check_4142b0dcd456_63 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第十五条（节选）　市、县（市、区）人民政府文物行政部门负责对本行政区域内的考古调查、勘探、发掘工作依法进行管理和监督，加强考古工地检查，规范考古行为。
层级职责核对
-/
def check_7ab21dc29727_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "文物行政部门"), false, .assignment, "对本行政区域内的考古调查、勘探、发掘工作依法进行管理和监督，加强考古工地检查，规范考古行为"⟩
theorem rule_7ab21dc29727_15 (e : Evidence) :
    review check_7ab21dc29727_15 e = .differentLevel ↔
    (e check_7ab21dc29727_15).area = .yes ∧ ∃ k, (e check_7ab21dc29727_15).category = some k ∧
      k ∉ check_7ab21dc29727_15.named := other_level_iff check_7ab21dc29727_15 e
example : tests check_7ab21dc29727_15 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当发挥本行政区域文物资源优势，依托文物保护单位、博物馆、纪念馆、考古遗址公园等开展文物主题旅游、文化研学等特色活动，推动文物资源与旅游产业融合发展。
层级履行核对
-/
def check_7ab21dc29727_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发挥本行政区域文物资源优势，依托文物保护单位、博物馆、纪念馆、考古遗址公园等开展文物主题旅游、文化研学等特色活动，推动文物资源与旅游产业融合发展"⟩
theorem rule_7ab21dc29727_24 (e : Evidence) :
    review check_7ab21dc29727_24 e = .differentLevel ↔
    (e check_7ab21dc29727_24).area = .yes ∧ ∃ k, (e check_7ab21dc29727_24).category = some k ∧
      k ∉ check_7ab21dc29727_24.named := other_level_iff check_7ab21dc29727_24 e
example : tests check_7ab21dc29727_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当采取措施，引导、鼓励社会力量通过捐赠、投资等方式参与文物修缮、文化展示、活化利用活动，或者通过知识宣讲、看护巡查等方式参与文物保护相关工作。
层级履行核对
-/
def check_7ab21dc29727_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取措施，引导、鼓励社会力量通过捐赠、投资等方式参与文物修缮、文化展示、活化利用活动，或者通过知识宣讲、看护巡查等方式参与文物保护相关工作"⟩
theorem rule_7ab21dc29727_28 (e : Evidence) :
    review check_7ab21dc29727_28 e = .differentLevel ↔
    (e check_7ab21dc29727_28).area = .yes ∧ ∃ k, (e check_7ab21dc29727_28).category = some k ∧
      k ∉ check_7ab21dc29727_28.named := other_level_iff check_7ab21dc29727_28 e
example : tests check_7ab21dc29727_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当加快河湖水系贯通工程建设，因地制宜建设水源涵养林、沿河沿湖植被等生态缓冲带。
层级履行核对
-/
def check_037a28b8c8f0_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加快河湖水系贯通工程建设，因地制宜建设水源涵养林、沿河沿湖植被等生态缓冲带"⟩
theorem rule_037a28b8c8f0_25 (e : Evidence) :
    review check_037a28b8c8f0_25 e = .differentLevel ↔
    (e check_037a28b8c8f0_25).area = .yes ∧ ∃ k, (e check_037a28b8c8f0_25).category = some k ∧
      k ∉ check_037a28b8c8f0_25.named := other_level_iff check_037a28b8c8f0_25 e
example : tests check_037a28b8c8f0_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当统筹兼顾，维持河流的合理水量（水位）和湖泊、水库以及地下水体的合理水位，保障生态用水需求。
层级履行核对
-/
def check_037a28b8c8f0_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "统筹兼顾，维持河流的合理水量（水位）和湖泊、水库以及地下水体的合理水位，保障生态用水需求"⟩
theorem rule_037a28b8c8f0_26 (e : Evidence) :
    review check_037a28b8c8f0_26 e = .differentLevel ↔
    (e check_037a28b8c8f0_26).area = .yes ∧ ∃ k, (e check_037a28b8c8f0_26).category = some k ∧
      k ∉ check_037a28b8c8f0_26.named := other_level_iff check_037a28b8c8f0_26 e
example : tests check_037a28b8c8f0_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当出台再生水利用的政策措施，提高再生水使用率，推进再生水输配管网建设。
层级履行核对
-/
def check_037a28b8c8f0_39 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "出台再生水利用的政策措施，提高再生水使用率，推进再生水输配管网建设"⟩
theorem rule_037a28b8c8f0_39 (e : Evidence) :
    review check_037a28b8c8f0_39 e = .differentLevel ↔
    (e check_037a28b8c8f0_39).area = .yes ∧ ∃ k, (e check_037a28b8c8f0_39).category = some k ∧
      k ∉ check_037a28b8c8f0_39.named := other_level_iff check_037a28b8c8f0_39 e
example : tests check_037a28b8c8f0_39 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第四十一条（节选）　市、县（市、区）人民政府应当在河流交汇处、河滩地、采煤塌陷区、入湖口、湖滨带以及重点污染防治河段等区域，因地制宜建设水质净化工程，保障水体水质。
层级履行核对
-/
def check_037a28b8c8f0_41 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在河流交汇处、河滩地、采煤塌陷区、入湖口、湖滨带以及重点污染防治河段等区域，因地制宜建设水质净化工程，保障水体水质"⟩
theorem rule_037a28b8c8f0_41 (e : Evidence) :
    review check_037a28b8c8f0_41 e = .differentLevel ↔
    (e check_037a28b8c8f0_41).area = .yes ∧ ∃ k, (e check_037a28b8c8f0_41).category = some k ∧
      k ∉ check_037a28b8c8f0_41.named := other_level_iff check_037a28b8c8f0_41 e
example : tests check_037a28b8c8f0_41 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第五十七条（节选）　市、县（市、区）人民政府应当统筹推进农村生活污水治理，因地制宜选择治理方式，积极推进农村生活污水收集和处理设施建设，并建立运行管护机制，保障规范稳定运行。
层级履行核对
-/
def check_037a28b8c8f0_57 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "统筹推进农村生活污水治理，因地制宜选择治理方式，积极推进农村生活污水收集和处理设施建设，并建立运行管护机制，保障规范稳定运行"⟩
theorem rule_037a28b8c8f0_57 (e : Evidence) :
    review check_037a28b8c8f0_57 e = .differentLevel ↔
    (e check_037a28b8c8f0_57).area = .yes ∧ ∃ k, (e check_037a28b8c8f0_57).category = some k ∧
      k ∉ check_037a28b8c8f0_57.named := other_level_iff check_037a28b8c8f0_57 e
example : tests check_037a28b8c8f0_57 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第三十二条（节选）　市人民政府城乡水务部门负责泗河水资源的统一调度和监督管理，制定水量分配方案和水量调度计划。
层级职责核对
-/
def check_e4bb4907277a_32 : Rule :=
  ⟨"市人民政府", [.city], (some "城乡水务部门"), false, .assignment, "泗河水资源的统一调度和监督管理，制定水量分配方案和水量调度计划"⟩
theorem rule_e4bb4907277a_32 (e : Evidence) :
    review check_e4bb4907277a_32 e = .differentLevel ↔
    (e check_e4bb4907277a_32).area = .yes ∧ ∃ k, (e check_e4bb4907277a_32).category = some k ∧
      k ∉ check_e4bb4907277a_32.named := other_level_iff check_e4bb4907277a_32 e
example : tests check_e4bb4907277a_32 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第十五条（节选）　县（市、区）人民政府自然资源主管部门应当在列入名录的一般湿地设立保护标志。
层级履行核对
-/
def check_868d250f2187_15 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "自然资源主管部门"), false, .duty, "在列入名录的一般湿地设立保护标志"⟩
theorem rule_868d250f2187_15 (e : Evidence) :
    review check_868d250f2187_15 e = .differentLevel ↔
    (e check_868d250f2187_15).area = .yes ∧ ∃ k, (e check_868d250f2187_15).category = some k ∧
      k ∉ check_868d250f2187_15.named := other_level_iff check_868d250f2187_15 e
example : tests check_868d250f2187_15 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第十九条（节选）　市、县（市、区）人民政府应当加强湿地修复工作，坚持自然恢复为主、自然恢复和人工修复相结合的原则，恢复湿地面积，提高湿地生态系统质量，对破碎化严重或者功能退化的湿地进行综合整治和修复，优先修复生态功能严重退化的重要湿地。
层级履行核对
-/
def check_868d250f2187_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "加强湿地修复工作，坚持自然恢复为主、自然恢复和人工修复相结合的原则，恢复湿地面积，提高湿地生态系统质量，对破碎化严重或者功能退化的湿地进行综合整治和修复，优先修复生态功能严重退化的重要湿地"⟩
theorem rule_868d250f2187_19 (e : Evidence) :
    review check_868d250f2187_19 e = .differentLevel ↔
    (e check_868d250f2187_19).area = .yes ∧ ∃ k, (e check_868d250f2187_19).category = some k ∧
      k ∉ check_868d250f2187_19.named := other_level_iff check_868d250f2187_19 e
example : tests check_868d250f2187_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第四条（节选）　市、县（市、区）人民政府应当坚持以水定城、以水定地、以水定人、以水定产，依据本行政区域水资源承载能力和用水总量、用水强度控制指标，合理规划人口、城市和产业发展，推进水资源节约集约利用。
层级履行核对
-/
def check_3cd031aac6db_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "坚持以水定城、以水定地、以水定人、以水定产，依据本行政区域水资源承载能力和用水总量、用水强度控制指标，合理规划人口、城市和产业发展，推进水资源节约集约利用"⟩
theorem rule_3cd031aac6db_4 (e : Evidence) :
    review check_3cd031aac6db_4 e = .differentLevel ↔
    (e check_3cd031aac6db_4).area = .yes ∧ ∃ k, (e check_3cd031aac6db_4).category = some k ∧
      k ∉ check_3cd031aac6db_4.named := other_level_iff check_3cd031aac6db_4 e
example : tests check_3cd031aac6db_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第十一条（节选）　市、县（市、区）人民政府应当结合现代水网建设，因地制宜推进水利工程建设和管护，建立与水资源优化配置相适应的水利工程体系。
层级履行核对
-/
def check_3cd031aac6db_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合现代水网建设，因地制宜推进水利工程建设和管护，建立与水资源优化配置相适应的水利工程体系"⟩
theorem rule_3cd031aac6db_11 (e : Evidence) :
    review check_3cd031aac6db_11 e = .differentLevel ↔
    (e check_3cd031aac6db_11).area = .yes ∧ ∃ k, (e check_3cd031aac6db_11).category = some k ∧
      k ∉ check_3cd031aac6db_11.named := other_level_iff check_3cd031aac6db_11 e
example : tests check_3cd031aac6db_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《济宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd
原文节选
第二十六条（节选）　市、县（市、区）人民政府市场监督管理部门应当会同水行政主管部门等相关部门，对节水产品及其认证标志、水效标识使用情况进行监督检查，依法查处违法销售行为和伪造冒用节水产品认证标志、水效标识的行为。
层级履行核对
-/
def check_3cd031aac6db_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "市场监督管理部门"), false, .duty, "会同水行政主管部门等相关部门，对节水产品及其认证标志、水效标识使用情况进行监督检查，依法查处违法销售行为和伪造冒用节水产品认证标志、水效标识的行为"⟩
theorem rule_3cd031aac6db_26 (e : Evidence) :
    review check_3cd031aac6db_26 e = .differentLevel ↔
    (e check_3cd031aac6db_26).area = .yes ∧ ∃ k, (e check_3cd031aac6db_26).category = some k ∧
      k ∉ check_3cd031aac6db_26.named := other_level_iff check_3cd031aac6db_26 e
example : tests check_3cd031aac6db_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
