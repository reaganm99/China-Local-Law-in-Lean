import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第三条（节选）　本条例所称的爱国卫生工作，是指政府组织领导，动员全民参与，增强公共卫生意识，消除危害健康因素，预防疾病，改善环境质量和生活质量，提高全民健康水平的社会性卫生活动。
地方用语在完整释义下的个案归类
-/
def check_e7f66d2f8b24_3 : Rule :=
  ⟨"爱国卫生工作", "政府组织领导，动员全民参与，增强公共卫生意识，消除危害健康因素，预防疾病，改善环境质量和生活质量，提高全民健康水平的社会性卫生活动"⟩
theorem rule_e7f66d2f8b24_3 (e : Review) :
    assess check_e7f66d2f8b24_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_e7f66d2f8b24_3.term = .yes ∧
      ((e.description check_e7f66d2f8b24_3.meaning = .yes ∧ e.usage check_e7f66d2f8b24_3.term = .no) ∨
       (e.description check_e7f66d2f8b24_3.meaning = .no ∧ e.usage check_e7f66d2f8b24_3.term = .yes)) :=
  conflict_iff check_e7f66d2f8b24_3 e
example : tests check_e7f66d2f8b24_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第三条（节选）　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、行政法规规定视为生活垃圾的固体废物。
地方用语在完整释义下的个案归类
-/
def check_29d522835563_3 : Rule :=
  ⟨"生活垃圾", "在日常生活中或者为日常生活提供服务的活动中产生的固体废物以及法律、行政法规规定视为生活垃圾的固体废物"⟩
theorem rule_29d522835563_3 (e : Review) :
    assess check_29d522835563_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_29d522835563_3.term = .yes ∧
      ((e.description check_29d522835563_3.meaning = .yes ∧ e.usage check_29d522835563_3.term = .no) ∨
       (e.description check_29d522835563_3.meaning = .no ∧ e.usage check_29d522835563_3.term = .yes)) :=
  conflict_iff check_29d522835563_3 e
example : tests check_29d522835563_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第二条（节选）　本条例所称科学技术普及（以下简称科普），是指以公众易于理解、接受、参与的方式，普及自然科学和社会科学知识，倡导科学方法，传播科学思想，弘扬科学精神，推广科学技术的活动。
地方用语在完整释义下的个案归类
-/
def check_beb278225c00_2 : Rule :=
  ⟨"科学技术普及（以下简称科普）", "以公众易于理解、接受、参与的方式，普及自然科学和社会科学知识，倡导科学方法，传播科学思想，弘扬科学精神，推广科学技术的活动"⟩
theorem rule_beb278225c00_2 (e : Review) :
    assess check_beb278225c00_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_beb278225c00_2.term = .yes ∧
      ((e.description check_beb278225c00_2.meaning = .yes ∧ e.usage check_beb278225c00_2.term = .no) ∨
       (e.description check_beb278225c00_2.meaning = .no ∧ e.usage check_beb278225c00_2.term = .yes)) :=
  conflict_iff check_beb278225c00_2 e
example : tests check_beb278225c00_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文节选
第三条（节选）　本规定所称街道居民议事，是指区、县（市）人民代表大会常务委员会在街道设立的工作委员会（以下简称人大街道工委），在中国共产党街道工作委员会（以下简称街道党工委）的领导下，组织成立街道居民议事会，通过召开居民议事会会议等方式，围绕经济社会文化和生态保护等事项，开展民主议事、民主协商的活动。
地方用语在完整释义下的个案归类
-/
def check_5cd558f4c739_3 : Rule :=
  ⟨"街道居民议事", "区、县（市）人民代表大会常务委员会在街道设立的工作委员会（以下简称人大街道工委），在中国共产党街道工作委员会（以下简称街道党工委）的领导下，组织成立街道居民议事会，通过召开居民议事会会议等方式，围绕经济社会文化和生态保护等事项，开展民主议事、民主协商的活动"⟩
theorem rule_5cd558f4c739_3 (e : Review) :
    assess check_5cd558f4c739_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5cd558f4c739_3.term = .yes ∧
      ((e.description check_5cd558f4c739_3.meaning = .yes ∧ e.usage check_5cd558f4c739_3.term = .no) ∨
       (e.description check_5cd558f4c739_3.meaning = .no ∧ e.usage check_5cd558f4c739_3.term = .yes)) :=
  conflict_iff check_5cd558f4c739_3 e
example : tests check_5cd558f4c739_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
