import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《三亚市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851
原文节选
第三条（节选）　中小学校、幼儿园的规划建设，应当坚持党委领导、政府主导、科学规划、合理布局、统筹建设、重点保障、开放创新、社会参与的原则，贯彻教育优先发展理念，满足人民群众日益增长的教育需求，并与经济社会发展和人口变化趋势相适应。
主语或事项与履行记录
-/
def check_b5a4d57e07a4_3 : Rule :=
  ⟨"中小学校、幼儿园的规划建设，", .subject, "应当坚持党委领导、政府主导、科学规划、合理布局、统筹建设、重点保障、开放创新、社会参与的原则，贯彻教育优先发展理念，满足人民群众日益增长的教育需求，并与经济社会发展和人口变化趋势相适应"⟩
theorem rule_b5a4d57e07a4_3 (e : Evidence) :
    review check_b5a4d57e07a4_3 e = .supports ↔ e.scope check_b5a4d57e07a4_3.lead = .yes ∧
      e.subject check_b5a4d57e07a4_3.lead = .yes ∧ frameMatches check_b5a4d57e07a4_3 e = .yes ∧ e.excepted = .no ∧
      found check_b5a4d57e07a4_3 e true = true ∧ found check_b5a4d57e07a4_3 e false = false :=
  support_iff check_b5a4d57e07a4_3 e
example : tests check_b5a4d57e07a4_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第三十四条（节选）　市、区人民政府及有关部门、大社区综合服务机构、村（居）民委员会和其他社会组织，应当依照《海南省多元化解纠纷条例》的有关规定，按照各自职责，建立健全乡村民宿消费维权网络和咨询服务、调查、调解等工作机制，及时化解乡村民宿消费纠纷。
主语或事项与履行记录
-/
def check_c97512fdbe0e_34 : Rule :=
  ⟨"市、区人民政府及有关部门、大社区综合服务机构、村（居）民委员会和其他社会组织，", .subject, "应当依照《海南省多元化解纠纷条例》的有关规定，按照各自职责，建立健全乡村民宿消费维权网络和咨询服务、调查、调解等工作机制，及时化解乡村民宿消费纠纷"⟩
theorem rule_c97512fdbe0e_34 (e : Evidence) :
    review check_c97512fdbe0e_34 e = .supports ↔ e.scope check_c97512fdbe0e_34.lead = .yes ∧
      e.subject check_c97512fdbe0e_34.lead = .yes ∧ frameMatches check_c97512fdbe0e_34 e = .yes ∧ e.excepted = .no ∧
      found check_c97512fdbe0e_34 e true = true ∧ found check_c97512fdbe0e_34 e false = false :=
  support_iff check_c97512fdbe0e_34 e
example : tests check_c97512fdbe0e_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第六条（节选）　制定地方性法规应当从实际出发，适应本市全面深化改革开放和建设海南自由贸易港标杆城市的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任，体现地方特色。
主语或事项与履行记录
-/
def check_f499fe853f4c_6 : Rule :=
  ⟨"制定地方性法规", .subject, "应当从实际出发，适应本市全面深化改革开放和建设海南自由贸易港标杆城市的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任，体现地方特色"⟩
theorem rule_f499fe853f4c_6 (e : Evidence) :
    review check_f499fe853f4c_6 e = .supports ↔ e.scope check_f499fe853f4c_6.lead = .yes ∧
      e.subject check_f499fe853f4c_6.lead = .yes ∧ frameMatches check_f499fe853f4c_6 e = .yes ∧ e.excepted = .no ∧
      found check_f499fe853f4c_6 e true = true ∧ found check_f499fe853f4c_6 e false = false :=
  support_iff check_f499fe853f4c_6 e
example : tests check_f499fe853f4c_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第五十条（节选）　地方性法规应当明确规定施行日期。
主语或事项与履行记录
-/
def check_f499fe853f4c_50 : Rule :=
  ⟨"地方性法规", .subject, "应当明确规定施行日期"⟩
theorem rule_f499fe853f4c_50 (e : Evidence) :
    review check_f499fe853f4c_50 e = .supports ↔ e.scope check_f499fe853f4c_50.lead = .yes ∧
      e.subject check_f499fe853f4c_50.lead = .yes ∧ frameMatches check_f499fe853f4c_50 e = .yes ∧ e.excepted = .no ∧
      found check_f499fe853f4c_50 e true = true ∧ found check_f499fe853f4c_50 e false = false :=
  support_iff check_f499fe853f4c_50 e
example : tests check_f499fe853f4c_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第十八条（节选）　游人应当文明游园，爱护白鹭公园的生态环境和设施，遵守白鹭公园管理规定。
主语或事项与履行记录
-/
def check_0ceddbb4cf84_18 : Rule :=
  ⟨"游人", .subject, "应当文明游园，爱护白鹭公园的生态环境和设施，遵守白鹭公园管理规定"⟩
theorem rule_0ceddbb4cf84_18 (e : Evidence) :
    review check_0ceddbb4cf84_18 e = .supports ↔ e.scope check_0ceddbb4cf84_18.lead = .yes ∧
      e.subject check_0ceddbb4cf84_18.lead = .yes ∧ frameMatches check_0ceddbb4cf84_18 e = .yes ∧ e.excepted = .no ∧
      found check_0ceddbb4cf84_18 e true = true ∧ found check_0ceddbb4cf84_18 e false = false :=
  support_iff check_0ceddbb4cf84_18 e
example : tests check_0ceddbb4cf84_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第二十七条（节选）　常务委员会全体会议听取报告进行审议，报告人必须到会听取意见，回答询问。
主语或事项与履行记录
-/
def check_5c7e6830570b_27 : Rule :=
  ⟨"常务委员会全体会议听取报告进行审议，报告人", .subject, "必须到会听取意见，回答询问"⟩
theorem rule_5c7e6830570b_27 (e : Evidence) :
    review check_5c7e6830570b_27 e = .supports ↔ e.scope check_5c7e6830570b_27.lead = .yes ∧
      e.subject check_5c7e6830570b_27.lead = .yes ∧ frameMatches check_5c7e6830570b_27 e = .yes ∧ e.excepted = .no ∧
      found check_5c7e6830570b_27 e true = true ∧ found check_5c7e6830570b_27 e false = false :=
  support_iff check_5c7e6830570b_27 e
example : tests check_5c7e6830570b_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第三十七条（节选）　常务委员会组成人员和列席人员在常务委员会会议上发言应当有充分准备，简明扼要，紧扣议题。
主语或事项与履行记录
-/
def check_5c7e6830570b_37 : Rule :=
  ⟨"常务委员会组成人员和列席人员在常务委员会会议上发言", .subject, "应当有充分准备，简明扼要，紧扣议题"⟩
theorem rule_5c7e6830570b_37 (e : Evidence) :
    review check_5c7e6830570b_37 e = .supports ↔ e.scope check_5c7e6830570b_37.lead = .yes ∧
      e.subject check_5c7e6830570b_37.lead = .yes ∧ frameMatches check_5c7e6830570b_37 e = .yes ∧ e.excepted = .no ∧
      found check_5c7e6830570b_37 e true = true ∧ found check_5c7e6830570b_37 e false = false :=
  support_iff check_5c7e6830570b_37 e
example : tests check_5c7e6830570b_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
