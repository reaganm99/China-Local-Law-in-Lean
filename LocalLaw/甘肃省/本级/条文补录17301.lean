import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第三条（节选）　本条例所称专业技术人员继续教育(以下简称继续教育)，是指对专业技术人员进行的以补充、更新、拓展相关业务素质和专业技术方面的新理论、新知识、新技术、新方法，完善知识结构，提高专业技术水平和创新能力为目的的教育。
地方用语在完整释义下的个案归类
-/
def check_01d800fe30f9_3 : Rule :=
  ⟨"专业技术人员继续教育(以下简称继续教育)", "对专业技术人员进行的以补充、更新、拓展相关业务素质和专业技术方面的新理论、新知识、新技术、新方法，完善知识结构，提高专业技术水平和创新能力为目的的教育"⟩
theorem rule_01d800fe30f9_3 (e : Review) :
    assess check_01d800fe30f9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_01d800fe30f9_3.term = .yes ∧
      ((e.description check_01d800fe30f9_3.meaning = .yes ∧ e.usage check_01d800fe30f9_3.term = .no) ∨
       (e.description check_01d800fe30f9_3.meaning = .no ∧ e.usage check_01d800fe30f9_3.term = .yes)) :=
  conflict_iff check_01d800fe30f9_3 e
example : tests check_01d800fe30f9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第三条（节选）　本条例所称农产品质量安全，是指农产品质量达到规定的安全标准，符合保障人的健康、安全的要求。
地方用语在完整释义下的个案归类
-/
def check_f553e5b81196_3 : Rule :=
  ⟨"农产品质量安全", "农产品质量达到规定的安全标准，符合保障人的健康、安全的要求"⟩
theorem rule_f553e5b81196_3 (e : Review) :
    assess check_f553e5b81196_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f553e5b81196_3.term = .yes ∧
      ((e.description check_f553e5b81196_3.meaning = .yes ∧ e.usage check_f553e5b81196_3.term = .no) ∨
       (e.description check_f553e5b81196_3.meaning = .no ∧ e.usage check_f553e5b81196_3.term = .yes)) :=
  conflict_iff check_f553e5b81196_3 e
example : tests check_f553e5b81196_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第三条（节选）　本条例所称农村能源，是指沼气、秸秆、薪柴等生物质能和用于农村生产生活的太阳能、风能、地热能、微水能等能源。
地方用语在完整释义下的个案归类
-/
def check_81a17cc5c82d_3 : Rule :=
  ⟨"农村能源", "沼气、秸秆、薪柴等生物质能和用于农村生产生活的太阳能、风能、地热能、微水能等能源"⟩
theorem rule_81a17cc5c82d_3 (e : Review) :
    assess check_81a17cc5c82d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_81a17cc5c82d_3.term = .yes ∧
      ((e.description check_81a17cc5c82d_3.meaning = .yes ∧ e.usage check_81a17cc5c82d_3.term = .no) ∨
       (e.description check_81a17cc5c82d_3.meaning = .no ∧ e.usage check_81a17cc5c82d_3.term = .yes)) :=
  conflict_iff check_81a17cc5c82d_3 e
example : tests check_81a17cc5c82d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第二条（节选）　本条例所称见义勇为人员，是指不负有法定职责、法定义务或者约定义务，为保护国家利益、社会公共利益或者他人的人身安全、财产安全，与正在实施的违法犯罪行为作斗争或者在抢险、救灾、救人中，事迹突出的公民。
地方用语在完整释义下的个案归类
-/
def check_17d1838a5481_2 : Rule :=
  ⟨"见义勇为人员", "不负有法定职责、法定义务或者约定义务，为保护国家利益、社会公共利益或者他人的人身安全、财产安全，与正在实施的违法犯罪行为作斗争或者在抢险、救灾、救人中，事迹突出的公民"⟩
theorem rule_17d1838a5481_2 (e : Review) :
    assess check_17d1838a5481_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_17d1838a5481_2.term = .yes ∧
      ((e.description check_17d1838a5481_2.meaning = .yes ∧ e.usage check_17d1838a5481_2.term = .no) ∨
       (e.description check_17d1838a5481_2.meaning = .no ∧ e.usage check_17d1838a5481_2.term = .yes)) :=
  conflict_iff check_17d1838a5481_2 e
example : tests check_17d1838a5481_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第三十九条（节选）　本条例所称超限高层建筑工程，是指超出国家现行规范、规程所规定的适用高度和适用结构类型，或者体型特别不规则以及国家规定应当进行抗震设防专项审查的高层建筑工程。
地方用语在完整释义下的个案归类
-/
def check_87475d177329_39 : Rule :=
  ⟨"超限高层建筑工程", "超出国家现行规范、规程所规定的适用高度和适用结构类型，或者体型特别不规则以及国家规定应当进行抗震设防专项审查的高层建筑工程"⟩
theorem rule_87475d177329_39 (e : Review) :
    assess check_87475d177329_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_87475d177329_39.term = .yes ∧
      ((e.description check_87475d177329_39.meaning = .yes ∧ e.usage check_87475d177329_39.term = .no) ∨
       (e.description check_87475d177329_39.meaning = .no ∧ e.usage check_87475d177329_39.term = .yes)) :=
  conflict_iff check_87475d177329_39 e
example : tests check_87475d177329_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘肃省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199084f8d83270a
原文节选
第三条（节选）　本条例所称气候资源，是指能为人类活动提供可利用的气候要素中的物质、能量的总称，包括太阳辐射、风、云水、降水、热量、大气成分等资源。
地方用语在完整释义下的个案归类
-/
def check_b51748c5ba90_3 : Rule :=
  ⟨"气候资源", "能为人类活动提供可利用的气候要素中的物质、能量的总称，包括太阳辐射、风、云水、降水、热量、大气成分等资源"⟩
theorem rule_b51748c5ba90_3 (e : Review) :
    assess check_b51748c5ba90_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b51748c5ba90_3.term = .yes ∧
      ((e.description check_b51748c5ba90_3.meaning = .yes ∧ e.usage check_b51748c5ba90_3.term = .no) ∨
       (e.description check_b51748c5ba90_3.meaning = .no ∧ e.usage check_b51748c5ba90_3.term = .yes)) :=
  conflict_iff check_b51748c5ba90_3 e
example : tests check_b51748c5ba90_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第三条（节选）　本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。
地方用语在完整释义下的个案归类
-/
def check_3ff8b573fae6_3 : Rule :=
  ⟨"非物质文化遗产", "各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所"⟩
theorem rule_3ff8b573fae6_3 (e : Review) :
    assess check_3ff8b573fae6_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3ff8b573fae6_3.term = .yes ∧
      ((e.description check_3ff8b573fae6_3.meaning = .yes ∧ e.usage check_3ff8b573fae6_3.term = .no) ∨
       (e.description check_3ff8b573fae6_3.meaning = .no ∧ e.usage check_3ff8b573fae6_3.term = .yes)) :=
  conflict_iff check_3ff8b573fae6_3 e
example : tests check_3ff8b573fae6_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
