import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee
原文节选
第二十七条（节选）　乡村新建住房，应当配套建设卫生厕所或者对原有旱厕进行符合卫生要求的改造。
主语或事项与履行记录
-/
def check_d069bc92b48a_27 : Rule :=
  ⟨"乡村新建住房，", .subject, "应当配套建设卫生厕所或者对原有旱厕进行符合卫生要求的改造"⟩
theorem rule_d069bc92b48a_27 (e : Evidence) :
    review check_d069bc92b48a_27 e = .supports ↔ e.scope check_d069bc92b48a_27.lead = .yes ∧
      e.subject check_d069bc92b48a_27.lead = .yes ∧ frameMatches check_d069bc92b48a_27 e = .yes ∧ e.excepted = .no ∧
      found check_d069bc92b48a_27 e true = true ∧ found check_d069bc92b48a_27 e false = false :=
  support_iff check_d069bc92b48a_27 e
example : tests check_d069bc92b48a_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《伊犁哈萨克自治州各民族交往交流交融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e
原文节选
第三条（节选）　促进各民族交往交流交融，应当坚持中国共产党的领导，坚持以铸牢中华民族共同体意识为主线，坚持以人民为中心的发展思想，坚持法治思维和法治方式，使发展成果惠及民生，逐步实现各民族在空间、文化、经济、社会、心理等方面的全方位嵌入，引导各民族牢固树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念。
主语或事项与履行记录
-/
def check_276688aa370e_3 : Rule :=
  ⟨"促进各民族交往交流交融，", .subject, "应当坚持中国共产党的领导，坚持以铸牢中华民族共同体意识为主线，坚持以人民为中心的发展思想，坚持法治思维和法治方式，使发展成果惠及民生，逐步实现各民族在空间、文化、经济、社会、心理等方面的全方位嵌入，引导各民族牢固树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念"⟩
theorem rule_276688aa370e_3 (e : Evidence) :
    review check_276688aa370e_3 e = .supports ↔ e.scope check_276688aa370e_3.lead = .yes ∧
      e.subject check_276688aa370e_3.lead = .yes ∧ frameMatches check_276688aa370e_3 e = .yes ∧ e.excepted = .no ∧
      found check_276688aa370e_3 e true = true ∧ found check_276688aa370e_3 e false = false :=
  support_iff check_276688aa370e_3 e
set_option maxRecDepth 4096 in
example : tests check_276688aa370e_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第四十三条（节选）　河谷内县（市）人民政府所在地的城镇、兵团四师师部（可克达拉市政府）及其团场团部所在地应当加强公共设施建设和管理，按照统一规划、共享共用原则建设生活污水处理，生活垃圾无害化处理、供排水、集中供暖、燃气等公共设施。
主语或事项与履行记录
-/
def check_b9019dab9155_43 : Rule :=
  ⟨"河谷内县（市）人民政府所在地的城镇、兵团四师师部（可克达拉市政府）及其团场团部所在地", .subject, "应当加强公共设施建设和管理，按照统一规划、共享共用原则建设生活污水处理，生活垃圾无害化处理、供排水、集中供暖、燃气等公共设施"⟩
theorem rule_b9019dab9155_43 (e : Evidence) :
    review check_b9019dab9155_43 e = .supports ↔ e.scope check_b9019dab9155_43.lead = .yes ∧
      e.subject check_b9019dab9155_43.lead = .yes ∧ frameMatches check_b9019dab9155_43 e = .yes ∧ e.excepted = .no ∧
      found check_b9019dab9155_43 e true = true ∧ found check_b9019dab9155_43 e false = false :=
  support_iff check_b9019dab9155_43 e
example : tests check_b9019dab9155_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
