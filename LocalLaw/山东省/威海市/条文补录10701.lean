import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第三条（节选）　传统村落保护传承利用应当注重村落风貌完整性、文化真实性和生态可持续性，遵循整体保护、合理利用、活态传承，政府引导、村民主体、社会参与的原则。
主语或事项与履行记录
-/
def check_820066c043cf_3 : Rule :=
  ⟨"传统村落保护传承利用", .subject, "应当注重村落风貌完整性、文化真实性和生态可持续性，遵循整体保护、合理利用、活态传承，政府引导、村民主体、社会参与的原则"⟩
theorem rule_820066c043cf_3 (e : Evidence) :
    review check_820066c043cf_3 e = .supports ↔ e.scope check_820066c043cf_3.lead = .yes ∧
      e.subject check_820066c043cf_3.lead = .yes ∧ frameMatches check_820066c043cf_3 e = .yes ∧ e.excepted = .no ∧
      found check_820066c043cf_3 e true = true ∧ found check_820066c043cf_3 e false = false :=
  support_iff check_820066c043cf_3 e
example : tests check_820066c043cf_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第三十二条（节选）　现场讲解和广播、电视、报刊、互联网等媒体宣传、传播刘公岛的历史文化，应当立足史实，坚持正确舆论导向，弘扬社会主义核心价值观。
主语或事项与履行记录
-/
def check_c4c35e0d212c_32 : Rule :=
  ⟨"现场讲解和广播、电视、报刊、互联网等媒体宣传、传播刘公岛的历史文化，", .subject, "应当立足史实，坚持正确舆论导向，弘扬社会主义核心价值观"⟩
theorem rule_c4c35e0d212c_32 (e : Evidence) :
    review check_c4c35e0d212c_32 e = .supports ↔ e.scope check_c4c35e0d212c_32.lead = .yes ∧
      e.subject check_c4c35e0d212c_32.lead = .yes ∧ frameMatches check_c4c35e0d212c_32 e = .yes ∧ e.excepted = .no ∧
      found check_c4c35e0d212c_32 e true = true ∧ found check_c4c35e0d212c_32 e false = false :=
  support_iff check_c4c35e0d212c_32 e
example : tests check_c4c35e0d212c_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第八条（节选）　制定地方性法规应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
主语或事项与履行记录
-/
def check_8dabf71afec6_8 : Rule :=
  ⟨"制定地方性法规", .subject, "应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_8dabf71afec6_8 (e : Evidence) :
    review check_8dabf71afec6_8 e = .supports ↔ e.scope check_8dabf71afec6_8.lead = .yes ∧
      e.subject check_8dabf71afec6_8.lead = .yes ∧ frameMatches check_8dabf71afec6_8 e = .yes ∧ e.excepted = .no ∧
      found check_8dabf71afec6_8 e true = true ∧ found check_8dabf71afec6_8 e false = false :=
  support_iff check_8dabf71afec6_8 e
example : tests check_8dabf71afec6_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第五十六条（节选）　市人民政府、市人民代表大会各专门委员会提出的地方性法规案，应当分别经市人民政府常务会议或者全体会议、专门委员会会议讨论通过。
主语或事项与履行记录
-/
def check_8dabf71afec6_56 : Rule :=
  ⟨"市人民政府、市人民代表大会各专门委员会提出的地方性法规案，", .subject, "应当分别经市人民政府常务会议或者全体会议、专门委员会会议讨论通过"⟩
theorem rule_8dabf71afec6_56 (e : Evidence) :
    review check_8dabf71afec6_56 e = .supports ↔ e.scope check_8dabf71afec6_56.lead = .yes ∧
      e.subject check_8dabf71afec6_56.lead = .yes ∧ frameMatches check_8dabf71afec6_56 e = .yes ∧ e.excepted = .no ∧
      found check_8dabf71afec6_56 e true = true ∧ found check_8dabf71afec6_56 e false = false :=
  support_iff check_8dabf71afec6_56 e
example : tests check_8dabf71afec6_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第十一条（节选）　市、区（县级市）人民政府城乡供水主管部门应当会同有关部门依据国土空间总体规划，编制城乡供水规划，按照法定程序报经批准后组织实施。
主语或事项与履行记录
-/
def check_0aad0ee87cbc_11 : Rule :=
  ⟨"市、区（县级市）人民政府城乡供水主管部门", .subject, "应当会同有关部门依据国土空间总体规划，编制城乡供水规划，按照法定程序报经批准后组织实施"⟩
theorem rule_0aad0ee87cbc_11 (e : Evidence) :
    review check_0aad0ee87cbc_11 e = .supports ↔ e.scope check_0aad0ee87cbc_11.lead = .yes ∧
      e.subject check_0aad0ee87cbc_11.lead = .yes ∧ frameMatches check_0aad0ee87cbc_11 e = .yes ∧ e.excepted = .no ∧
      found check_0aad0ee87cbc_11 e true = true ∧ found check_0aad0ee87cbc_11 e false = false :=
  support_iff check_0aad0ee87cbc_11 e
example : tests check_0aad0ee87cbc_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第六条（节选）　市、区（县级市）人民政府及其有关部门应当在此期间集中组织开展城市国际化宣传和国际经贸科技文化交流等活动。
主语或事项与履行记录
-/
def check_7ab13944d29f_6 : Rule :=
  ⟨"市、区（县级市）人民政府及其有关部门", .subject, "应当在此期间集中组织开展城市国际化宣传和国际经贸科技文化交流等活动"⟩
theorem rule_7ab13944d29f_6 (e : Evidence) :
    review check_7ab13944d29f_6 e = .supports ↔ e.scope check_7ab13944d29f_6.lead = .yes ∧
      e.subject check_7ab13944d29f_6.lead = .yes ∧ frameMatches check_7ab13944d29f_6 e = .yes ∧ e.excepted = .no ∧
      found check_7ab13944d29f_6 e true = true ∧ found check_7ab13944d29f_6 e false = false :=
  support_iff check_7ab13944d29f_6 e
example : tests check_7ab13944d29f_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第十七条（节选）　市、区（县级市）人民政府应当加强与国内外主流媒体的交流合作，多渠道开展城市形象宣传，全方位推介独具特色的威海元素和威海资源，提升本市的国际知名度和影响力。
主语或事项与履行记录
-/
def check_7ab13944d29f_17 : Rule :=
  ⟨"市、区（县级市）人民政府", .subject, "应当加强与国内外主流媒体的交流合作，多渠道开展城市形象宣传，全方位推介独具特色的威海元素和威海资源，提升本市的国际知名度和影响力"⟩
theorem rule_7ab13944d29f_17 (e : Evidence) :
    review check_7ab13944d29f_17 e = .supports ↔ e.scope check_7ab13944d29f_17.lead = .yes ∧
      e.subject check_7ab13944d29f_17.lead = .yes ∧ frameMatches check_7ab13944d29f_17 e = .yes ∧ e.excepted = .no ∧
      found check_7ab13944d29f_17 e true = true ∧ found check_7ab13944d29f_17 e false = false :=
  support_iff check_7ab13944d29f_17 e
example : tests check_7ab13944d29f_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第二十四条（节选）　市、区（县级市）文化和旅游主管部门应当以建设国际滨海休闲度假旅游目的地城市为目标，打造具有地方特色的旅游品牌，建设与国际接轨的旅游服务体系和旅游环境，满足游客的旅游需求。
主语或事项与履行记录
-/
def check_7ab13944d29f_24 : Rule :=
  ⟨"市、区（县级市）文化和旅游主管部门", .subject, "应当以建设国际滨海休闲度假旅游目的地城市为目标，打造具有地方特色的旅游品牌，建设与国际接轨的旅游服务体系和旅游环境，满足游客的旅游需求"⟩
theorem rule_7ab13944d29f_24 (e : Evidence) :
    review check_7ab13944d29f_24 e = .supports ↔ e.scope check_7ab13944d29f_24.lead = .yes ∧
      e.subject check_7ab13944d29f_24.lead = .yes ∧ frameMatches check_7ab13944d29f_24 e = .yes ∧ e.excepted = .no ∧
      found check_7ab13944d29f_24 e true = true ∧ found check_7ab13944d29f_24 e false = false :=
  support_iff check_7ab13944d29f_24 e
example : tests check_7ab13944d29f_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第三十三条（节选）　在休闲船舶上服务的船员，应当经过相应的专业技术培训、考试和评估，取得海洋发展行政管理部门或者海事管理机构签发的船员适任证书。
主语或事项与履行记录
-/
def check_8fc48d1f0467_33 : Rule :=
  ⟨"在休闲船舶上服务的船员，", .subject, "应当经过相应的专业技术培训、考试和评估，取得海洋发展行政管理部门或者海事管理机构签发的船员适任证书"⟩
theorem rule_8fc48d1f0467_33 (e : Evidence) :
    review check_8fc48d1f0467_33 e = .supports ↔ e.scope check_8fc48d1f0467_33.lead = .yes ∧
      e.subject check_8fc48d1f0467_33.lead = .yes ∧ frameMatches check_8fc48d1f0467_33 e = .yes ∧ e.excepted = .no ∧
      found check_8fc48d1f0467_33 e true = true ∧ found check_8fc48d1f0467_33 e false = false :=
  support_iff check_8fc48d1f0467_33 e
example : tests check_8fc48d1f0467_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第三条（节选）　精致城市建设应当坚持以人民为中心，以社会主义核心价值观为引领，贯彻创新、协调、绿色、开放、共享的发展理念，坚持精当规划、精美设计、精心建设、精细管理、精准服务、精明增长，动员社会各界力量参与，促进城市高品质发展。
主语或事项与履行记录
-/
def check_a351da003a05_3 : Rule :=
  ⟨"精致城市建设", .subject, "应当坚持以人民为中心，以社会主义核心价值观为引领，贯彻创新、协调、绿色、开放、共享的发展理念，坚持精当规划、精美设计、精心建设、精细管理、精准服务、精明增长，动员社会各界力量参与，促进城市高品质发展"⟩
theorem rule_a351da003a05_3 (e : Evidence) :
    review check_a351da003a05_3 e = .supports ↔ e.scope check_a351da003a05_3.lead = .yes ∧
      e.subject check_a351da003a05_3.lead = .yes ∧ frameMatches check_a351da003a05_3 e = .yes ∧ e.excepted = .no ∧
      found check_a351da003a05_3 e true = true ∧ found check_a351da003a05_3 e false = false :=
  support_iff check_a351da003a05_3 e
example : tests check_a351da003a05_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第十条（节选）　制定绿色出行行动计划应当结合城市建设和改造，按照便捷、顺畅、安全的要求，同步建设立体步行系统和自行车交通系统，完善步行和自行车交通网络体系。
主语或事项与履行记录
-/
def check_a351da003a05_10 : Rule :=
  ⟨"制定绿色出行行动计划", .subject, "应当结合城市建设和改造，按照便捷、顺畅、安全的要求，同步建设立体步行系统和自行车交通系统，完善步行和自行车交通网络体系"⟩
theorem rule_a351da003a05_10 (e : Evidence) :
    review check_a351da003a05_10 e = .supports ↔ e.scope check_a351da003a05_10.lead = .yes ∧
      e.subject check_a351da003a05_10.lead = .yes ∧ frameMatches check_a351da003a05_10 e = .yes ∧ e.excepted = .no ∧
      found check_a351da003a05_10 e true = true ∧ found check_a351da003a05_10 e false = false :=
  support_iff check_a351da003a05_10 e
example : tests check_a351da003a05_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第十四条（节选）　城市公共厕所规划应当综合考虑城市地段功能、周边环境和人员密度等因素，优化点位布局，完善服务功能，方便公众就近如厕。
主语或事项与履行记录
-/
def check_a351da003a05_14 : Rule :=
  ⟨"城市公共厕所规划", .subject, "应当综合考虑城市地段功能、周边环境和人员密度等因素，优化点位布局，完善服务功能，方便公众就近如厕"⟩
theorem rule_a351da003a05_14 (e : Evidence) :
    review check_a351da003a05_14 e = .supports ↔ e.scope check_a351da003a05_14.lead = .yes ∧
      e.subject check_a351da003a05_14.lead = .yes ∧ frameMatches check_a351da003a05_14 e = .yes ∧ e.excepted = .no ∧
      found check_a351da003a05_14 e true = true ∧ found check_a351da003a05_14 e false = false :=
  support_iff check_a351da003a05_14 e
example : tests check_a351da003a05_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
