import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第七条（节选）　市、县级市、区人民政府及其有关部门应当对在义务教育均衡发展工作中作出突出贡献的社会组织和个人给予表彰、奖励。
层级履行核对
-/
def check_823bd5d3c5d8_7 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "对在义务教育均衡发展工作中作出突出贡献的社会组织和个人给予表彰、奖励"⟩
theorem rule_823bd5d3c5d8_7 (e : Evidence) :
    review check_823bd5d3c5d8_7 e = .differentLevel ↔
    (e check_823bd5d3c5d8_7).area = .yes ∧ ∃ k, (e check_823bd5d3c5d8_7).category = some k ∧
      k ∉ check_823bd5d3c5d8_7.named := other_level_iff check_823bd5d3c5d8_7 e
example : tests check_823bd5d3c5d8_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第六条（节选）　市、县级市、区人民政府应当运用互联网、大数据、区块链、人工智能等现代信息技术，以数字赋能为牵引，建设数字政府，发展智慧生活场景，打造开放、有序、健康、安全的数字营商环境。
层级履行核对
-/
def check_fdb5285a6d90_6 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "运用互联网、大数据、区块链、人工智能等现代信息技术，以数字赋能为牵引，建设数字政府，发展智慧生活场景，打造开放、有序、健康、安全的数字营商环境"⟩
theorem rule_fdb5285a6d90_6 (e : Evidence) :
    review check_fdb5285a6d90_6 e = .differentLevel ↔
    (e check_fdb5285a6d90_6).area = .yes ∧ ∃ k, (e check_fdb5285a6d90_6).category = some k ∧
      k ∉ check_fdb5285a6d90_6.named := other_level_iff check_fdb5285a6d90_6 e
example : tests check_fdb5285a6d90_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第七条（节选）　市、县级市、区人民政府应当加强与长江三角洲区域相关城市优化营商环境的交流合作，以建设环太湖科创圈、苏锡常都市圈为重点，推进政务服务标准统一、资质互认、跨域通办，加大区域内市场要素自由流动，强化执法工作协同，提升区域整体营商环境水平。
层级履行核对
-/
def check_fdb5285a6d90_7 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "加强与长江三角洲区域相关城市优化营商环境的交流合作，以建设环太湖科创圈、苏锡常都市圈为重点，推进政务服务标准统一、资质互认、跨域通办，加大区域内市场要素自由流动，强化执法工作协同，提升区域整体营商环境水平"⟩
theorem rule_fdb5285a6d90_7 (e : Evidence) :
    review check_fdb5285a6d90_7 e = .differentLevel ↔
    (e check_fdb5285a6d90_7).area = .yes ∧ ∃ k, (e check_fdb5285a6d90_7).category = some k ∧
      k ∉ check_fdb5285a6d90_7.named := other_level_iff check_fdb5285a6d90_7 e
example : tests check_fdb5285a6d90_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第三十二条（节选）　市、县级市、区人民政府应当制定纾困解难政策，建立健全重大突发事件市场主体纾困救助机制，对因自然灾害、事故灾难或者公共卫生事件等突发事件造成市场主体普遍性经营困难的，及时进行纾困救助。
层级履行核对
-/
def check_fdb5285a6d90_32 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "制定纾困解难政策，建立健全重大突发事件市场主体纾困救助机制，对因自然灾害、事故灾难或者公共卫生事件等突发事件造成市场主体普遍性经营困难的，及时进行纾困救助"⟩
theorem rule_fdb5285a6d90_32 (e : Evidence) :
    review check_fdb5285a6d90_32 e = .differentLevel ↔
    (e check_fdb5285a6d90_32).area = .yes ∧ ∃ k, (e check_fdb5285a6d90_32).category = some k ∧
      k ∉ check_fdb5285a6d90_32.named := other_level_iff check_fdb5285a6d90_32 e
example : tests check_fdb5285a6d90_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第六十四条（节选）　市、县级市、区人民政府应当加快建设全国性交通枢纽，完善综合交通基础设施布局，构建现代开放综合立体交通运输体系，推动交通运输的市域一体化和长江三角洲区域一体化，优化公共交通服务，为市场主体提供高效、安全、便捷的运输保障服务。
层级履行核对
-/
def check_fdb5285a6d90_64 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "加快建设全国性交通枢纽，完善综合交通基础设施布局，构建现代开放综合立体交通运输体系，推动交通运输的市域一体化和长江三角洲区域一体化，优化公共交通服务，为市场主体提供高效、安全、便捷的运输保障服务"⟩
theorem rule_fdb5285a6d90_64 (e : Evidence) :
    review check_fdb5285a6d90_64 e = .differentLevel ↔
    (e check_fdb5285a6d90_64).area = .yes ∧ ∃ k, (e check_fdb5285a6d90_64).category = some k ∧
      k ∉ check_fdb5285a6d90_64.named := other_level_iff check_fdb5285a6d90_64 e
example : tests check_fdb5285a6d90_64 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第六十九条（节选）　市、县级市、区人民政府应当构建亲清新型政商关系，健全政企沟通机制，采取多种形式及时倾听和回应市场主体的合理反映和诉求，依法帮助市场主体协调解决生产经营中遇到的困难和问题，保障市场主体正常开展生产经营活动。
层级履行核对
-/
def check_fdb5285a6d90_69 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "构建亲清新型政商关系，健全政企沟通机制，采取多种形式及时倾听和回应市场主体的合理反映和诉求，依法帮助市场主体协调解决生产经营中遇到的困难和问题，保障市场主体正常开展生产经营活动"⟩
theorem rule_fdb5285a6d90_69 (e : Evidence) :
    review check_fdb5285a6d90_69 e = .differentLevel ↔
    (e check_fdb5285a6d90_69).area = .yes ∧ ∃ k, (e check_fdb5285a6d90_69).category = some k ∧
      k ∉ check_fdb5285a6d90_69.named := other_level_iff check_fdb5285a6d90_69 e
example : tests check_fdb5285a6d90_69 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第三十五条（节选）　市、县级市、区人民政府及其有关部门应当根据产业发展需求，结合特色优势，统筹推进低空经济产业特色园区规划和开发建设，完善配套基础设施和综合服务。
层级履行核对
-/
def check_87fabaf35add_35 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "根据产业发展需求，结合特色优势，统筹推进低空经济产业特色园区规划和开发建设，完善配套基础设施和综合服务"⟩
theorem rule_87fabaf35add_35 (e : Evidence) :
    review check_87fabaf35add_35 e = .differentLevel ↔
    (e check_87fabaf35add_35).area = .yes ∧ ∃ k, (e check_87fabaf35add_35).category = some k ∧
      k ∉ check_87fabaf35add_35.named := other_level_iff check_87fabaf35add_35 e
example : tests check_87fabaf35add_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第二十二条（节选）　市、县级市、区人民政府及其有关部门应当利用大数据、互联网等技术，加强信息归集共享和应用，推行远程监管、移动监管、预警防控等非现场监管。
层级履行核对
-/
def check_5ca36d02107e_22 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "利用大数据、互联网等技术，加强信息归集共享和应用，推行远程监管、移动监管、预警防控等非现场监管"⟩
theorem rule_5ca36d02107e_22 (e : Evidence) :
    review check_5ca36d02107e_22 e = .differentLevel ↔
    (e check_5ca36d02107e_22).area = .yes ∧ ∃ k, (e check_5ca36d02107e_22).category = some k ∧
      k ∉ check_5ca36d02107e_22.named := other_level_iff check_5ca36d02107e_22 e
example : tests check_5ca36d02107e_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第二十三条（节选）　市、县级市、区人民政府及其有关部门应当构建以信用为基础的新型监管机制，建立对经营者的信用承诺、信用公示、信用评价、信用风险管理等制度，依法开展分级分类精细化管理。
层级履行核对
-/
def check_5ca36d02107e_23 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "构建以信用为基础的新型监管机制，建立对经营者的信用承诺、信用公示、信用评价、信用风险管理等制度，依法开展分级分类精细化管理"⟩
theorem rule_5ca36d02107e_23 (e : Evidence) :
    review check_5ca36d02107e_23 e = .differentLevel ↔
    (e check_5ca36d02107e_23).area = .yes ∧ ∃ k, (e check_5ca36d02107e_23).category = some k ∧
      k ∉ check_5ca36d02107e_23.named := other_level_iff check_5ca36d02107e_23 e
example : tests check_5ca36d02107e_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第三十三条（节选）　市、县级市、区人民政府应当根据需要统筹安排中小企业转贷应急资金，为符合条件的中小企业转贷提供短期资金服务。
层级履行核对
-/
def check_f3e718aa6b43_33 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "根据需要统筹安排中小企业转贷应急资金，为符合条件的中小企业转贷提供短期资金服务"⟩
theorem rule_f3e718aa6b43_33 (e : Evidence) :
    review check_f3e718aa6b43_33 e = .differentLevel ↔
    (e check_f3e718aa6b43_33).area = .yes ∧ ∃ k, (e check_f3e718aa6b43_33).category = some k ∧
      k ∉ check_f3e718aa6b43_33.named := other_level_iff check_f3e718aa6b43_33 e
example : tests check_f3e718aa6b43_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第四条（节选）　市、县级市、区人民政府应当将和美乡村工作纳入国民经济和社会发展规划，加强组织领导，协调解决和美乡村工作中的重大问题，将和美乡村工作作为乡村振兴考核评价、工作年度报告和监督检查的重要内容。
层级履行核对
-/
def check_11cef00b7965_4 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "将和美乡村工作纳入国民经济和社会发展规划，加强组织领导，协调解决和美乡村工作中的重大问题，将和美乡村工作作为乡村振兴考核评价、工作年度报告和监督检查的重要内容"⟩
theorem rule_11cef00b7965_4 (e : Evidence) :
    review check_11cef00b7965_4 e = .differentLevel ↔
    (e check_11cef00b7965_4).area = .yes ∧ ∃ k, (e check_11cef00b7965_4).category = some k ∧
      k ∉ check_11cef00b7965_4.named := other_level_iff check_11cef00b7965_4 e
example : tests check_11cef00b7965_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第三十二条（节选）　市、县级市、区人民政府应当巩固提升农村电力保障水平，开展配套电网改造，发展太阳能等清洁能源，按照燃气发展规划和专项规划推进农村燃气管网建设。
层级履行核对
-/
def check_11cef00b7965_32 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "巩固提升农村电力保障水平，开展配套电网改造，发展太阳能等清洁能源，按照燃气发展规划和专项规划推进农村燃气管网建设"⟩
theorem rule_11cef00b7965_32 (e : Evidence) :
    review check_11cef00b7965_32 e = .differentLevel ↔
    (e check_11cef00b7965_32).area = .yes ∧ ∃ k, (e check_11cef00b7965_32).category = some k ∧
      k ∉ check_11cef00b7965_32.named := other_level_iff check_11cef00b7965_32 e
example : tests check_11cef00b7965_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第五十一条（节选）　市、县级市、区人民政府应当坚持绿色发展理念，建立健全城乡融合发展机制和政策体系，统筹城乡产业发展、基础设施、公共服务等布局，提升乡村产业发展水平、乡村建设水平和乡村治理水平。
层级履行核对
-/
def check_11cef00b7965_51 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "坚持绿色发展理念，建立健全城乡融合发展机制和政策体系，统筹城乡产业发展、基础设施、公共服务等布局，提升乡村产业发展水平、乡村建设水平和乡村治理水平"⟩
theorem rule_11cef00b7965_51 (e : Evidence) :
    review check_11cef00b7965_51 e = .differentLevel ↔
    (e check_11cef00b7965_51).area = .yes ∧ ∃ k, (e check_11cef00b7965_51).category = some k ∧
      k ∉ check_11cef00b7965_51.named := other_level_iff check_11cef00b7965_51 e
example : tests check_11cef00b7965_51 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第六十六条（节选）　市、县级市、区人民政府应当根据本行政区域内可能发生的生产安全事故的特点和危害，采取专项储备、协议储备等相结合的方式，分级储备必要的安全生产应急救援装备和物资，并及时更新和补充。
层级履行核对
-/
def check_3f1138a69e6d_66 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "根据本行政区域内可能发生的生产安全事故的特点和危害，采取专项储备、协议储备等相结合的方式，分级储备必要的安全生产应急救援装备和物资，并及时更新和补充"⟩
theorem rule_3f1138a69e6d_66 (e : Evidence) :
    review check_3f1138a69e6d_66 e = .differentLevel ↔
    (e check_3f1138a69e6d_66).area = .yes ∧ ∃ k, (e check_3f1138a69e6d_66).category = some k ∧
      k ∉ check_3f1138a69e6d_66.named := other_level_iff check_3f1138a69e6d_66 e
example : tests check_3f1138a69e6d_66 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第八条（节选）　市、县级市、区人民政府应当依托长江三角洲区域养老服务一体化协作机制，加强养老服务相关交流合作，推动区域标准互认、人才互流、信息共享、资源共用，提升区域养老服务协同发展水平。
层级履行核对
-/
def check_61d4f2868fa2_8 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "依托长江三角洲区域养老服务一体化协作机制，加强养老服务相关交流合作，推动区域标准互认、人才互流、信息共享、资源共用，提升区域养老服务协同发展水平"⟩
theorem rule_61d4f2868fa2_8 (e : Evidence) :
    review check_61d4f2868fa2_8 e = .differentLevel ↔
    (e check_61d4f2868fa2_8).area = .yes ∧ ∃ k, (e check_61d4f2868fa2_8).category = some k ∧
      k ∉ check_61d4f2868fa2_8.named := other_level_iff check_61d4f2868fa2_8 e
example : tests check_61d4f2868fa2_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第二十四条（节选）　市、县级市、区人民政府应当运用教育督导结果，以教育评价改革为引领，统筹推进育人方式、办学模式、管理体制、保障机制改革，提升教育质量。
层级履行核对
-/
def check_a851c0dc8868_24 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "运用教育督导结果，以教育评价改革为引领，统筹推进育人方式、办学模式、管理体制、保障机制改革，提升教育质量"⟩
theorem rule_a851c0dc8868_24 (e : Evidence) :
    review check_a851c0dc8868_24 e = .differentLevel ↔
    (e check_a851c0dc8868_24).area = .yes ∧ ∃ k, (e check_a851c0dc8868_24).category = some k ∧
      k ∉ check_a851c0dc8868_24.named := other_level_iff check_a851c0dc8868_24 e
example : tests check_a851c0dc8868_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第七条（节选）　市、县级市、区人民政府应当对促进旅游业发展作出显著贡献的单位和个人，给予奖励。
层级履行核对
-/
def check_f83dc4fde213_7 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "对促进旅游业发展作出显著贡献的单位和个人，给予奖励"⟩
theorem rule_f83dc4fde213_7 (e : Evidence) :
    review check_f83dc4fde213_7 e = .differentLevel ↔
    (e check_f83dc4fde213_7).area = .yes ∧ ∃ k, (e check_f83dc4fde213_7).category = some k ∧
      k ∉ check_f83dc4fde213_7.named := other_level_iff check_f83dc4fde213_7 e
example : tests check_f83dc4fde213_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第五十二条（节选）　市、县级市、区人民政府应当对无障碍环境建设进行统筹规划，综合协调，满足残疾人实际需求。
层级履行核对
-/
def check_cd04728146cd_52 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "对无障碍环境建设进行统筹规划，综合协调，满足残疾人实际需求"⟩
theorem rule_cd04728146cd_52 (e : Evidence) :
    review check_cd04728146cd_52 e = .differentLevel ↔
    (e check_cd04728146cd_52).area = .yes ∧ ∃ k, (e check_cd04728146cd_52).category = some k ∧
      k ∉ check_cd04728146cd_52.named := other_level_iff check_cd04728146cd_52 e
example : tests check_cd04728146cd_52 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第六条（节选）　市、县级市、区人民政府应当在国家和省、市地表水控制断面建立健全水生态环境质量改善责任体系和以控制单元为基础的水生态环境管理机制。
层级履行核对
-/
def check_163d6b0a7b41_6 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "在国家和省、市地表水控制断面建立健全水生态环境质量改善责任体系和以控制单元为基础的水生态环境管理机制"⟩
theorem rule_163d6b0a7b41_6 (e : Evidence) :
    review check_163d6b0a7b41_6 e = .differentLevel ↔
    (e check_163d6b0a7b41_6).area = .yes ∧ ∃ k, (e check_163d6b0a7b41_6).category = some k ∧
      k ∉ check_163d6b0a7b41_6.named := other_level_iff check_163d6b0a7b41_6 e
example : tests check_163d6b0a7b41_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第三十五条（节选）　市、县级市、区人民政府应当严格水资源管理，实施用水总量、用水效率控制，加强饮用水水源地保护，实现水资源可持续利用。
层级履行核对
-/
def check_163d6b0a7b41_35 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "严格水资源管理，实施用水总量、用水效率控制，加强饮用水水源地保护，实现水资源可持续利用"⟩
theorem rule_163d6b0a7b41_35 (e : Evidence) :
    review check_163d6b0a7b41_35 e = .differentLevel ↔
    (e check_163d6b0a7b41_35).area = .yes ∧ ∃ k, (e check_163d6b0a7b41_35).category = some k ∧
      k ∉ check_163d6b0a7b41_35.named := other_level_iff check_163d6b0a7b41_35 e
example : tests check_163d6b0a7b41_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第四十九条（节选）　市、县级市、区人民政府应当遵循自然恢复为主的原则，对河湖流域实施生态化治理，整治黑臭水体，恢复和保持水体的自我净化和修复功能。
层级履行核对
-/
def check_163d6b0a7b41_49 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "遵循自然恢复为主的原则，对河湖流域实施生态化治理，整治黑臭水体，恢复和保持水体的自我净化和修复功能"⟩
theorem rule_163d6b0a7b41_49 (e : Evidence) :
    review check_163d6b0a7b41_49 e = .differentLevel ↔
    (e check_163d6b0a7b41_49).area = .yes ∧ ∃ k, (e check_163d6b0a7b41_49).category = some k ∧
      k ∉ check_163d6b0a7b41_49.named := other_level_iff check_163d6b0a7b41_49 e
example : tests check_163d6b0a7b41_49 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第四十条（节选）　市、县级市、区人民政府应当对具备条件的河道两岸滨水公共空间的各类公共绿地进行建设和改造，提升绿化景观和生态质量，逐步实现绿道贯通，推动河道两岸滨水公共空间内漫步道、跑步道、骑行道连续贯通，建设安全舒适、景观协调、畅通便捷的公共慢行系统。
层级履行核对
-/
def check_5aba2b9d4b26_40 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "对具备条件的河道两岸滨水公共空间的各类公共绿地进行建设和改造，提升绿化景观和生态质量，逐步实现绿道贯通，推动河道两岸滨水公共空间内漫步道、跑步道、骑行道连续贯通，建设安全舒适、景观协调、畅通便捷的公共慢行系统"⟩
theorem rule_5aba2b9d4b26_40 (e : Evidence) :
    review check_5aba2b9d4b26_40 e = .differentLevel ↔
    (e check_5aba2b9d4b26_40).area = .yes ∧ ∃ k, (e check_5aba2b9d4b26_40).category = some k ∧
      k ∉ check_5aba2b9d4b26_40.named := other_level_iff check_5aba2b9d4b26_40 e
example : tests check_5aba2b9d4b26_40 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第三十二条（节选）　市、县级市、区人民政府及其有关部门应当依托城市运行管理平台，运用大数据、物联网等技术，提升海绵城市建设管理信息化水平。
层级履行核对
-/
def check_7af869af640b_32 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "依托城市运行管理平台，运用大数据、物联网等技术，提升海绵城市建设管理信息化水平"⟩
theorem rule_7af869af640b_32 (e : Evidence) :
    review check_7af869af640b_32 e = .differentLevel ↔
    (e check_7af869af640b_32).area = .yes ∧ ∃ k, (e check_7af869af640b_32).category = some k ∧
      k ∉ check_7af869af640b_32.named := other_level_iff check_7af869af640b_32 e
example : tests check_7af869af640b_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第十四条（节选）　市、县级市、区人民政府应当对湿地保护规划的实施情况进行监督检查，督促指导相关部门依法做好湿地保护工作。
层级履行核对
-/
def check_11af47361a40_14 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "对湿地保护规划的实施情况进行监督检查，督促指导相关部门依法做好湿地保护工作"⟩
theorem rule_11af47361a40_14 (e : Evidence) :
    review check_11af47361a40_14 e = .differentLevel ↔
    (e check_11af47361a40_14).area = .yes ∧ ∃ k, (e check_11af47361a40_14).category = some k ∧
      k ∉ check_11af47361a40_14.named := other_level_iff check_11af47361a40_14 e
example : tests check_11af47361a40_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第二十七条（节选）　市、县级市、区人民政府应当制定政策措施，支持农村集体经济组织及其成员在集体土地上修复或者建设湿地，改善农村生态环境。
层级履行核对
-/
def check_11af47361a40_27 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "制定政策措施，支持农村集体经济组织及其成员在集体土地上修复或者建设湿地，改善农村生态环境"⟩
theorem rule_11af47361a40_27 (e : Evidence) :
    review check_11af47361a40_27 e = .differentLevel ↔
    (e check_11af47361a40_27).area = .yes ∧ ∃ k, (e check_11af47361a40_27).category = some k ∧
      k ∉ check_11af47361a40_27.named := other_level_iff check_11af47361a40_27 e
example : tests check_11af47361a40_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第三十一条（节选）　市、县级市、区人民政府应当对列入名录的湿地设置保护界标，界标上标明湿地名称、保护级别、保护范围、设立单位、管理单位等内容。
层级履行核对
-/
def check_11af47361a40_31 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "对列入名录的湿地设置保护界标，界标上标明湿地名称、保护级别、保护范围、设立单位、管理单位等内容"⟩
theorem rule_11af47361a40_31 (e : Evidence) :
    review check_11af47361a40_31 e = .differentLevel ↔
    (e check_11af47361a40_31).area = .yes ∧ ∃ k, (e check_11af47361a40_31).category = some k ∧
      k ∉ check_11af47361a40_31.named := other_level_iff check_11af47361a40_31 e
example : tests check_11af47361a40_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第八条（节选）　市、县级市、区人民政府及其有关部门应当加强知识产权知识的宣传普及，营造鼓励创新、保护创造的良好环境，增强全社会的知识产权意识。
层级履行核对
-/
def check_dbbea5e914b4_8 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "加强知识产权知识的宣传普及，营造鼓励创新、保护创造的良好环境，增强全社会的知识产权意识"⟩
theorem rule_dbbea5e914b4_8 (e : Evidence) :
    review check_dbbea5e914b4_8 e = .differentLevel ↔
    (e check_dbbea5e914b4_8).area = .yes ∧ ∃ k, (e check_dbbea5e914b4_8).category = some k ∧
      k ∉ check_dbbea5e914b4_8.named := other_level_iff check_dbbea5e914b4_8 e
example : tests check_dbbea5e914b4_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第十一条（节选）　市、县级市、区人民政府及其有关部门应当综合运用财政、税收、金融、产业、科技、人才等政策措施，推动建立市场主导、政府引导、社会参与、产学研相结合的知识产权创新体系，推动知识产权高质量创造和运用。
层级履行核对
-/
def check_dbbea5e914b4_11 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "综合运用财政、税收、金融、产业、科技、人才等政策措施，推动建立市场主导、政府引导、社会参与、产学研相结合的知识产权创新体系，推动知识产权高质量创造和运用"⟩
theorem rule_dbbea5e914b4_11 (e : Evidence) :
    review check_dbbea5e914b4_11 e = .differentLevel ↔
    (e check_dbbea5e914b4_11).area = .yes ∧ ∃ k, (e check_dbbea5e914b4_11).category = some k ∧
      k ∉ check_dbbea5e914b4_11.named := other_level_iff check_dbbea5e914b4_11 e
example : tests check_dbbea5e914b4_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第三十二条（节选）　市、县级市、区人民政府应当综合运用法律、行政、技术、社会治理等多种措施，推动建立行政保护与司法保护、政府监管与行业自律、自我保护与社会共治相结合的知识产权保护体系。
层级履行核对
-/
def check_dbbea5e914b4_32 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "综合运用法律、行政、技术、社会治理等多种措施，推动建立行政保护与司法保护、政府监管与行业自律、自我保护与社会共治相结合的知识产权保护体系"⟩
theorem rule_dbbea5e914b4_32 (e : Evidence) :
    review check_dbbea5e914b4_32 e = .differentLevel ↔
    (e check_dbbea5e914b4_32).area = .yes ∧ ∃ k, (e check_dbbea5e914b4_32).category = some k ∧
      k ∉ check_dbbea5e914b4_32.named := other_level_iff check_dbbea5e914b4_32 e
example : tests check_dbbea5e914b4_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第五十八条（节选）　市、县级市、区人民政府应当将社会治理智能化建设纳入智慧城市建设，统筹推进各类基础设施、系统平台和应用终端建设。
层级履行核对
-/
def check_db966d46a0bc_58 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "将社会治理智能化建设纳入智慧城市建设，统筹推进各类基础设施、系统平台和应用终端建设"⟩
theorem rule_db966d46a0bc_58 (e : Evidence) :
    review check_db966d46a0bc_58 e = .differentLevel ↔
    (e check_db966d46a0bc_58).area = .yes ∧ ∃ k, (e check_db966d46a0bc_58).category = some k ∧
      k ∉ check_db966d46a0bc_58.named := other_level_iff check_db966d46a0bc_58 e
example : tests check_db966d46a0bc_58 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第五十七条（节选）　市、县级市、区人民政府应当坚持政府投资基金的市场化运作，鼓励国内外创业投资基金、股权投资基金和运营机构在本市发展，引导社会资本投入优势支柱产业、战略性新兴产业、未来产业领域的创新创业项目。
层级履行核对
-/
def check_89eadd110cc4_57 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "坚持政府投资基金的市场化运作，鼓励国内外创业投资基金、股权投资基金和运营机构在本市发展，引导社会资本投入优势支柱产业、战略性新兴产业、未来产业领域的创新创业项目"⟩
theorem rule_89eadd110cc4_57 (e : Evidence) :
    review check_89eadd110cc4_57 e = .differentLevel ↔
    (e check_89eadd110cc4_57).area = .yes ∧ ∃ k, (e check_89eadd110cc4_57).category = some k ∧
      k ∉ check_89eadd110cc4_57.named := other_level_iff check_89eadd110cc4_57 e
example : tests check_89eadd110cc4_57 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第六十三条（节选）　市、县级市、区人民政府应当在全社会培养科技创新意识，弘扬科学家精神、企业家精神和工匠精神，营造尊重人才、激励创新、宽容失败的社会氛围。
层级履行核对
-/
def check_89eadd110cc4_63 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "在全社会培养科技创新意识，弘扬科学家精神、企业家精神和工匠精神，营造尊重人才、激励创新、宽容失败的社会氛围"⟩
theorem rule_89eadd110cc4_63 (e : Evidence) :
    review check_89eadd110cc4_63 e = .differentLevel ↔
    (e check_89eadd110cc4_63).area = .yes ∧ ∃ k, (e check_89eadd110cc4_63).category = some k ∧
      k ∉ check_89eadd110cc4_63.named := other_level_iff check_89eadd110cc4_63 e
example : tests check_89eadd110cc4_63 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第七十一条（节选）　市、县级市、区人民政府应当对在科技创新活动中做出突出贡献的单位和个人，按照有关规定给予奖励。
层级履行核对
-/
def check_89eadd110cc4_71 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "对在科技创新活动中做出突出贡献的单位和个人，按照有关规定给予奖励"⟩
theorem rule_89eadd110cc4_71 (e : Evidence) :
    review check_89eadd110cc4_71 e = .differentLevel ↔
    (e check_89eadd110cc4_71).area = .yes ∧ ∃ k, (e check_89eadd110cc4_71).category = some k ∧
      k ∉ check_89eadd110cc4_71.named := other_level_iff check_89eadd110cc4_71 e
example : tests check_89eadd110cc4_71 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第九条（节选）　市、县级市、区人民政府应当坚持开放合作发展精神卫生事业，加强精神卫生领域相关交流合作，推动提升精神卫生服务区域协同发展水平。
层级履行核对
-/
def check_e19c0cc1029a_9 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "坚持开放合作发展精神卫生事业，加强精神卫生领域相关交流合作，推动提升精神卫生服务区域协同发展水平"⟩
theorem rule_e19c0cc1029a_9 (e : Evidence) :
    review check_e19c0cc1029a_9 e = .differentLevel ↔
    (e check_e19c0cc1029a_9).area = .yes ∧ ∃ k, (e check_e19c0cc1029a_9).category = some k ∧
      k ∉ check_e19c0cc1029a_9.named := other_level_iff check_e19c0cc1029a_9 e
example : tests check_e19c0cc1029a_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第十一条（节选）　市、县级市、区人民政府应当将心理健康服务融入社会治理和精神文明建设工作，纳入健康城市评价指标体系。
层级履行核对
-/
def check_e19c0cc1029a_11 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "将心理健康服务融入社会治理和精神文明建设工作，纳入健康城市评价指标体系"⟩
theorem rule_e19c0cc1029a_11 (e : Evidence) :
    review check_e19c0cc1029a_11 e = .differentLevel ↔
    (e check_e19c0cc1029a_11).area = .yes ∧ ∃ k, (e check_e19c0cc1029a_11).category = some k ∧
      k ∉ check_e19c0cc1029a_11.named := other_level_iff check_e19c0cc1029a_11 e
example : tests check_e19c0cc1029a_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第三十八条（节选）　市、县级市、区人民政府应当改善精神卫生工作人员的工作条件，加强职业保护，建立符合精神卫生工作特点和技术劳务价值的人员薪酬制度，提高精神卫生工作人员的待遇水平，增强精神卫生工作职业吸引力。
层级履行核对
-/
def check_e19c0cc1029a_38 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "改善精神卫生工作人员的工作条件，加强职业保护，建立符合精神卫生工作特点和技术劳务价值的人员薪酬制度，提高精神卫生工作人员的待遇水平，增强精神卫生工作职业吸引力"⟩
theorem rule_e19c0cc1029a_38 (e : Evidence) :
    review check_e19c0cc1029a_38 e = .differentLevel ↔
    (e check_e19c0cc1029a_38).area = .yes ∧ ∃ k, (e check_e19c0cc1029a_38).category = some k ∧
      k ∉ check_e19c0cc1029a_38.named := other_level_iff check_e19c0cc1029a_38 e
example : tests check_e19c0cc1029a_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第二十四条（节选）　市、县级市、区人民政府应当通过组织开展职业技能竞赛等活动，提供展示交流技能技艺的平台，支持职业学校教师、学生和企业职工参加国内外高层次职业技能竞赛，促进培养更多高素质技术技能人才、能工巧匠和大国工匠。
层级履行核对
-/
def check_1b9d89d6a25f_24 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "通过组织开展职业技能竞赛等活动，提供展示交流技能技艺的平台，支持职业学校教师、学生和企业职工参加国内外高层次职业技能竞赛，促进培养更多高素质技术技能人才、能工巧匠和大国工匠"⟩
theorem rule_1b9d89d6a25f_24 (e : Evidence) :
    review check_1b9d89d6a25f_24 e = .differentLevel ↔
    (e check_1b9d89d6a25f_24).area = .yes ∧ ∃ k, (e check_1b9d89d6a25f_24).category = some k ∧
      k ∉ check_1b9d89d6a25f_24.named := other_level_iff check_1b9d89d6a25f_24 e
example : tests check_1b9d89d6a25f_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第四十三条（节选）　市、县级市、区人民政府应当优化教育经费支出结构，按照规定足额安排职业教育经费；
层级履行核对
-/
def check_1b9d89d6a25f_43 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], none, false, .duty, "优化教育经费支出结构，按照规定足额安排职业教育经费"⟩
theorem rule_1b9d89d6a25f_43 (e : Evidence) :
    review check_1b9d89d6a25f_43 e = .differentLevel ↔
    (e check_1b9d89d6a25f_43).area = .yes ∧ ∃ k, (e check_1b9d89d6a25f_43).category = some k ∧
      k ∉ check_1b9d89d6a25f_43.named := other_level_iff check_1b9d89d6a25f_43 e
example : tests check_1b9d89d6a25f_43 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文节选
第十八条（节选）　市、县级市、区人民政府及其有关部门应当重视和支持锡剧学术研究，资助锡剧保护传承研究项目，支持有条件的院校建设锡剧艺术研究机构，支持锡剧院团、学会、协会等开展艺术评论、理论研究和学术交流等工作。
层级履行核对
-/
def check_dfae19bd5462_18 : Rule :=
  ⟨"市、县级市、区人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "重视和支持锡剧学术研究，资助锡剧保护传承研究项目，支持有条件的院校建设锡剧艺术研究机构，支持锡剧院团、学会、协会等开展艺术评论、理论研究和学术交流等工作"⟩
theorem rule_dfae19bd5462_18 (e : Evidence) :
    review check_dfae19bd5462_18 e = .differentLevel ↔
    (e check_dfae19bd5462_18).area = .yes ∧ ∃ k, (e check_dfae19bd5462_18).category = some k ∧
      k ∉ check_dfae19bd5462_18.named := other_level_iff check_dfae19bd5462_18 e
example : tests check_dfae19bd5462_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
