import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第二条（节选）　本条例所称公益林，是指为了维护和改善生态环境、保护生物多样性，以提供森林生态和社会服务为主要目的的森林、林木和林地。
地方用语在完整释义下的个案归类
-/
def check_849f0217b32c_2 : Rule :=
  ⟨"公益林", "为了维护和改善生态环境、保护生物多样性，以提供森林生态和社会服务为主要目的的森林、林木和林地"⟩
theorem rule_849f0217b32c_2 (e : Review) :
    assess check_849f0217b32c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_849f0217b32c_2.term = .yes ∧
      ((e.description check_849f0217b32c_2.meaning = .yes ∧ e.usage check_849f0217b32c_2.term = .no) ∨
       (e.description check_849f0217b32c_2.meaning = .no ∧ e.usage check_849f0217b32c_2.term = .yes)) :=
  conflict_iff check_849f0217b32c_2 e
example : tests check_849f0217b32c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第三条（节选）　本条例所称出租汽车，是指按照乘客意愿提供客运服务的七座及七座以下乘用车，包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）。
地方用语在完整释义下的个案归类
-/
def check_402b60b11e76_3 : Rule :=
  ⟨"出租汽车", "按照乘客意愿提供客运服务的七座及七座以下乘用车，包括巡游出租汽车（以下简称巡游车）和网络预约出租汽车（以下简称网约车）"⟩
theorem rule_402b60b11e76_3 (e : Review) :
    assess check_402b60b11e76_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_402b60b11e76_3.term = .yes ∧
      ((e.description check_402b60b11e76_3.meaning = .yes ∧ e.usage check_402b60b11e76_3.term = .no) ∨
       (e.description check_402b60b11e76_3.meaning = .no ∧ e.usage check_402b60b11e76_3.term = .yes)) :=
  conflict_iff check_402b60b11e76_3 e
example : tests check_402b60b11e76_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第三条（节选）　本条例所称地下综合管廊（以下简称管廊），是指建设于地下用于容纳两类以上工程管线的构筑物以及附属设施，包括干线管廊、支线管廊和缆线管廊。
地方用语在完整释义下的个案归类
-/
def check_a61a62e2ed06_3 : Rule :=
  ⟨"地下综合管廊（以下简称管廊）", "建设于地下用于容纳两类以上工程管线的构筑物以及附属设施，包括干线管廊、支线管廊和缆线管廊"⟩
theorem rule_a61a62e2ed06_3 (e : Review) :
    assess check_a61a62e2ed06_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a61a62e2ed06_3.term = .yes ∧
      ((e.description check_a61a62e2ed06_3.meaning = .yes ∧ e.usage check_a61a62e2ed06_3.term = .no) ∨
       (e.description check_a61a62e2ed06_3.meaning = .no ∧ e.usage check_a61a62e2ed06_3.term = .yes)) :=
  conflict_iff check_a61a62e2ed06_3 e
example : tests check_a61a62e2ed06_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第二条（节选）　本条例所称清真食品，是指按照回族、维吾尔族等少数民族（以下简称具有清真饮食习惯的少数民族）的传统习俗制作的符合清真要求的食品。
地方用语在完整释义下的个案归类
-/
def check_5663b490f8fb_2 : Rule :=
  ⟨"清真食品", "按照回族、维吾尔族等少数民族（以下简称具有清真饮食习惯的少数民族）的传统习俗制作的符合清真要求的食品"⟩
theorem rule_5663b490f8fb_2 (e : Review) :
    assess check_5663b490f8fb_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5663b490f8fb_2.term = .yes ∧
      ((e.description check_5663b490f8fb_2.meaning = .yes ∧ e.usage check_5663b490f8fb_2.term = .no) ∨
       (e.description check_5663b490f8fb_2.meaning = .no ∧ e.usage check_5663b490f8fb_2.term = .yes)) :=
  conflict_iff check_5663b490f8fb_2 e
example : tests check_5663b490f8fb_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南宁市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe94cf2e12eb
原文节选
第二条（节选）　本条例所称社会急救医疗，是指对急、危、重伤病员及灾害性、突发性事件伤病员，在事发现场及转送医疗机构接诊的院前紧急医疗救护。
地方用语在完整释义下的个案归类
-/
def check_22dd605bb453_2 : Rule :=
  ⟨"社会急救医疗", "对急、危、重伤病员及灾害性、突发性事件伤病员，在事发现场及转送医疗机构接诊的院前紧急医疗救护"⟩
theorem rule_22dd605bb453_2 (e : Review) :
    assess check_22dd605bb453_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_22dd605bb453_2.term = .yes ∧
      ((e.description check_22dd605bb453_2.meaning = .yes ∧ e.usage check_22dd605bb453_2.term = .no) ∨
       (e.description check_22dd605bb453_2.meaning = .no ∧ e.usage check_22dd605bb453_2.term = .yes)) :=
  conflict_iff check_22dd605bb453_2 e
example : tests check_22dd605bb453_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第三条（节选）　本条例所称违法建设，是指依法应当取得但未取得建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证以及未按照规划许可证的规定进行的建设。
地方用语在完整释义下的个案归类
-/
def check_c3eb31063bae_3 : Rule :=
  ⟨"违法建设", "依法应当取得但未取得建设工程规划许可证、乡村建设规划许可证、临时建设规划许可证以及未按照规划许可证的规定进行的建设"⟩
theorem rule_c3eb31063bae_3 (e : Review) :
    assess check_c3eb31063bae_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c3eb31063bae_3.term = .yes ∧
      ((e.description check_c3eb31063bae_3.meaning = .yes ∧ e.usage check_c3eb31063bae_3.term = .no) ∨
       (e.description check_c3eb31063bae_3.meaning = .no ∧ e.usage check_c3eb31063bae_3.term = .yes)) :=
  conflict_iff check_c3eb31063bae_3 e
example : tests check_c3eb31063bae_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
