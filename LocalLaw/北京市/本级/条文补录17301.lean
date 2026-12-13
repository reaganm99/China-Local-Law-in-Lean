import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第二条（节选）　本规定所称京津冀社会保障卡一卡通（以下简称京津冀一卡通），是指在京津冀三地行政区域内，以中华人民共和国社会保障卡（以下简称社会保障卡）作为载体，在人力资源、社会保障、医疗卫生、交通出行、旅游观光、文化体验等方面实现跨省通用、一卡多用，线上线下场景融合发展。
地方用语在完整释义下的个案归类
-/
def check_45d8995b8dcc_2 : Rule :=
  ⟨"京津冀社会保障卡一卡通（以下简称京津冀一卡通）", "在京津冀三地行政区域内，以中华人民共和国社会保障卡（以下简称社会保障卡）作为载体，在人力资源、社会保障、医疗卫生、交通出行、旅游观光、文化体验等方面实现跨省通用、一卡多用，线上线下场景融合发展"⟩
theorem rule_45d8995b8dcc_2 (e : Review) :
    assess check_45d8995b8dcc_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_45d8995b8dcc_2.term = .yes ∧
      ((e.description check_45d8995b8dcc_2.meaning = .yes ∧ e.usage check_45d8995b8dcc_2.term = .no) ∨
       (e.description check_45d8995b8dcc_2.meaning = .no ∧ e.usage check_45d8995b8dcc_2.term = .yes)) :=
  conflict_iff check_45d8995b8dcc_2 e
example : tests check_45d8995b8dcc_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第二条（节选）　本条例所称的科学技术普及（以下简称科普），是指采用公众易于理解和接受的方式向其传播科学技术知识、科学方法和科学思想。
地方用语在完整释义下的个案归类
-/
def check_d02355c26278_2 : Rule :=
  ⟨"科学技术普及（以下简称科普）", "采用公众易于理解和接受的方式向其传播科学技术知识、科学方法和科学思想"⟩
theorem rule_d02355c26278_2 (e : Review) :
    assess check_d02355c26278_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d02355c26278_2.term = .yes ∧
      ((e.description check_d02355c26278_2.meaning = .yes ∧ e.usage check_d02355c26278_2.term = .no) ∨
       (e.description check_d02355c26278_2.meaning = .no ∧ e.usage check_d02355c26278_2.term = .yes)) :=
  conflict_iff check_d02355c26278_2 e
example : tests check_d02355c26278_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第二条（节选）　本条例所称见义勇为，是指为保护国家、集体利益或者他人的人身、财产安全，不顾个人安危，与正在发生的违法犯罪作斗争或者抢险救灾的行为。
地方用语在完整释义下的个案归类
-/
def check_3a47361a5cba_2 : Rule :=
  ⟨"见义勇为", "为保护国家、集体利益或者他人的人身、财产安全，不顾个人安危，与正在发生的违法犯罪作斗争或者抢险救灾的行为"⟩
theorem rule_3a47361a5cba_2 (e : Review) :
    assess check_3a47361a5cba_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3a47361a5cba_2.term = .yes ∧
      ((e.description check_3a47361a5cba_2.meaning = .yes ∧ e.usage check_3a47361a5cba_2.term = .no) ∨
       (e.description check_3a47361a5cba_2.meaning = .no ∧ e.usage check_3a47361a5cba_2.term = .yes)) :=
  conflict_iff check_3a47361a5cba_2 e
example : tests check_3a47361a5cba_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第二十三条（节选）　本条例所称家属是指见义勇为人员的配偶、子女、父母，以及依靠见义勇为人员生活的十八周岁以下的弟妹、见义勇为人员自幼曾依靠其抚养长大现在又必须依靠见义勇为人员生活的其他亲属。
地方用语在完整释义下的个案归类
-/
def check_3a47361a5cba_23 : Rule :=
  ⟨"家属", "见义勇为人员的配偶、子女、父母，以及依靠见义勇为人员生活的十八周岁以下的弟妹、见义勇为人员自幼曾依靠其抚养长大现在又必须依靠见义勇为人员生活的其他亲属"⟩
theorem rule_3a47361a5cba_23 (e : Review) :
    assess check_3a47361a5cba_23 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3a47361a5cba_23.term = .yes ∧
      ((e.description check_3a47361a5cba_23.meaning = .yes ∧ e.usage check_3a47361a5cba_23.term = .no) ∨
       (e.description check_3a47361a5cba_23.meaning = .no ∧ e.usage check_3a47361a5cba_23.term = .yes)) :=
  conflict_iff check_3a47361a5cba_23 e
example : tests check_3a47361a5cba_23 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第二条（节选）　本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。
地方用语在完整释义下的个案归类
-/
def check_b5d83e6244aa_2 : Rule :=
  ⟨"非物质文化遗产", "各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所"⟩
theorem rule_b5d83e6244aa_2 (e : Review) :
    assess check_b5d83e6244aa_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b5d83e6244aa_2.term = .yes ∧
      ((e.description check_b5d83e6244aa_2.meaning = .yes ∧ e.usage check_b5d83e6244aa_2.term = .no) ∨
       (e.description check_b5d83e6244aa_2.meaning = .no ∧ e.usage check_b5d83e6244aa_2.term = .yes)) :=
  conflict_iff check_b5d83e6244aa_2 e
example : tests check_b5d83e6244aa_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
