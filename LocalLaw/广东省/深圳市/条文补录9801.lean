import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第四十七条（节选）　价格方案批准后，由价格主管部门通过新闻媒体向社会公布，并组织实施。
办理事项与权限核对
-/
def check_0549520b35d8_47 : Rule :=
  ⟨"价格方案批准后，", "价格主管部门", none, "通过新闻媒体向社会公布，并组织实施", false⟩
theorem rule_0549520b35d8_47 (e : Evidence) :
    review check_0549520b35d8_47 e = seen check_0549520b35d8_47 ↔
    e.scope check_0549520b35d8_47.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0549520b35d8_47.principal = .yes ∧ e.competent check_0549520b35d8_47.principal check_0549520b35d8_47.act = .yes ∧
    partnerStatus check_0549520b35d8_47 e = .yes ∧ e.recorded check_0549520b35d8_47.act = .yes :=
  seen_iff check_0549520b35d8_47 e
example : tests check_0549520b35d8_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第四十一条（节选）　常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案的修改说明，由分组会议进行审议。
办理事项与权限核对
-/
def check_eed50226ea34_41 : Rule :=
  ⟨"常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案的修改说明，", "分组会议", none, "进行审议", false⟩
theorem rule_eed50226ea34_41 (e : Evidence) :
    review check_eed50226ea34_41 e = seen check_eed50226ea34_41 ↔
    e.scope check_eed50226ea34_41.context = .yes ∧ e.linked = .yes ∧
    e.actor check_eed50226ea34_41.principal = .yes ∧ e.competent check_eed50226ea34_41.principal check_eed50226ea34_41.act = .yes ∧
    partnerStatus check_eed50226ea34_41 e = .yes ∧ e.recorded check_eed50226ea34_41.act = .yes :=
  seen_iff check_eed50226ea34_41 e
example : tests check_eed50226ea34_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第六十六条（节选）　制定、修改或者废止深圳市法规，由市人民代表大会常务委员会法制工作机构根据需要就有关问题征求广东省人民代表大会常务委员会法制工作机构的意见。
办理事项与权限核对
-/
def check_eed50226ea34_66 : Rule :=
  ⟨"制定、修改或者废止深圳市法规，", "市人民代表大会常务委员会法制工作机构", none, "根据需要就有关问题征求广东省人民代表大会常务委员会法制工作机构的意见", false⟩
theorem rule_eed50226ea34_66 (e : Evidence) :
    review check_eed50226ea34_66 e = seen check_eed50226ea34_66 ↔
    e.scope check_eed50226ea34_66.context = .yes ∧ e.linked = .yes ∧
    e.actor check_eed50226ea34_66.principal = .yes ∧ e.competent check_eed50226ea34_66.principal check_eed50226ea34_66.act = .yes ∧
    partnerStatus check_eed50226ea34_66 e = .yes ∧ e.recorded check_eed50226ea34_66.act = .yes :=
  seen_iff check_eed50226ea34_66 e
example : tests check_eed50226ea34_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第八十三条（节选）　常务委员会法制工作机构认为需要答复的，由常务委员会办事机构根据常务委员会法制工作机构拟定的答复意见予以答复。
办理事项与权限核对
-/
def check_eed50226ea34_83 : Rule :=
  ⟨"常务委员会法制工作机构认为需要答复的，", "常务委员会办事机构", none, "根据常务委员会法制工作机构拟定的答复意见予以答复", false⟩
theorem rule_eed50226ea34_83 (e : Evidence) :
    review check_eed50226ea34_83 e = seen check_eed50226ea34_83 ↔
    e.scope check_eed50226ea34_83.context = .yes ∧ e.linked = .yes ∧
    e.actor check_eed50226ea34_83.principal = .yes ∧ e.competent check_eed50226ea34_83.principal check_eed50226ea34_83.act = .yes ∧
    partnerStatus check_eed50226ea34_83 e = .yes ∧ e.recorded check_eed50226ea34_83.act = .yes :=
  seen_iff check_eed50226ea34_83 e
example : tests check_eed50226ea34_83 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《深圳市安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017406027deb4eb1
原文节选
第三十二条（节选）　具体办法由市人民政府另行制定。
办理事项与权限核对
-/
def check_622b7411ad0a_32 : Rule :=
  ⟨"具体办法", "市人民政府", none, "另行制定", false⟩
theorem rule_622b7411ad0a_32 (e : Evidence) :
    review check_622b7411ad0a_32 e = seen check_622b7411ad0a_32 ↔
    e.scope check_622b7411ad0a_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_622b7411ad0a_32.principal = .yes ∧ e.competent check_622b7411ad0a_32.principal check_622b7411ad0a_32.act = .yes ∧
    partnerStatus check_622b7411ad0a_32 e = .yes ∧ e.recorded check_622b7411ad0a_32.act = .yes :=
  seen_iff check_622b7411ad0a_32 e
example : tests check_622b7411ad0a_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第十一条（节选）　对在法律援助工作中做出突出贡献的组织和个人，由市、区人民政府给予表彰奖励。
办理事项与权限核对
-/
def check_f5ff2b8418a7_11 : Rule :=
  ⟨"对在法律援助工作中做出突出贡献的组织和个人，", "市、区人民政府", none, "给予表彰奖励", false⟩
theorem rule_f5ff2b8418a7_11 (e : Evidence) :
    review check_f5ff2b8418a7_11 e = seen check_f5ff2b8418a7_11 ↔
    e.scope check_f5ff2b8418a7_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f5ff2b8418a7_11.principal = .yes ∧ e.competent check_f5ff2b8418a7_11.principal check_f5ff2b8418a7_11.act = .yes ∧
    partnerStatus check_f5ff2b8418a7_11 e = .yes ∧ e.recorded check_f5ff2b8418a7_11.act = .yes :=
  seen_iff check_f5ff2b8418a7_11 e
example : tests check_f5ff2b8418a7_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第十三条（节选）　经济困难标准由市人民政府根据本市的经济发展状况和法律援助事业的实际情况制定并发布。
办理事项与权限核对
-/
def check_f5ff2b8418a7_13 : Rule :=
  ⟨"经济困难标准", "市人民政府", none, "根据本市的经济发展状况和法律援助事业的实际情况制定并发布", false⟩
theorem rule_f5ff2b8418a7_13 (e : Evidence) :
    review check_f5ff2b8418a7_13 e = seen check_f5ff2b8418a7_13 ↔
    e.scope check_f5ff2b8418a7_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f5ff2b8418a7_13.principal = .yes ∧ e.competent check_f5ff2b8418a7_13.principal check_f5ff2b8418a7_13.act = .yes ∧
    partnerStatus check_f5ff2b8418a7_13 e = .yes ∧ e.recorded check_f5ff2b8418a7_13.act = .yes :=
  seen_iff check_f5ff2b8418a7_13 e
example : tests check_f5ff2b8418a7_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第九条（节选）　具体办法由市人民政府根据不同区域的自然地理条件和经济社会发展水平另行制定。
办理事项与权限核对
-/
def check_cff8faa8eba1_9 : Rule :=
  ⟨"具体办法", "市人民政府", none, "根据不同区域的自然地理条件和经济社会发展水平另行制定", false⟩
theorem rule_cff8faa8eba1_9 (e : Evidence) :
    review check_cff8faa8eba1_9 e = seen check_cff8faa8eba1_9 ↔
    e.scope check_cff8faa8eba1_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_cff8faa8eba1_9.principal = .yes ∧ e.competent check_cff8faa8eba1_9.principal check_cff8faa8eba1_9.act = .yes ∧
    partnerStatus check_cff8faa8eba1_9 e = .yes ∧ e.recorded check_cff8faa8eba1_9.act = .yes :=
  seen_iff check_cff8faa8eba1_9 e
example : tests check_cff8faa8eba1_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
