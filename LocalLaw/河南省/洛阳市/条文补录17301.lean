import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第二条（节选）　本条例所称的维护社会治安见义勇为（以下简称见义勇为），是指公民在国家利益、集体利益或者他人的人身安全、财产安全受到不法侵害时，挺身而出同违法犯罪行为作斗争的行为。
地方用语在完整释义下的个案归类
-/
def check_2cb6c1df2582_2 : Rule :=
  ⟨"维护社会治安见义勇为（以下简称见义勇为）", "公民在国家利益、集体利益或者他人的人身安全、财产安全受到不法侵害时，挺身而出同违法犯罪行为作斗争的行为"⟩
theorem rule_2cb6c1df2582_2 (e : Review) :
    assess check_2cb6c1df2582_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2cb6c1df2582_2.term = .yes ∧
      ((e.description check_2cb6c1df2582_2.meaning = .yes ∧ e.usage check_2cb6c1df2582_2.term = .no) ∨
       (e.description check_2cb6c1df2582_2.meaning = .no ∧ e.usage check_2cb6c1df2582_2.term = .yes)) :=
  conflict_iff check_2cb6c1df2582_2 e
example : tests check_2cb6c1df2582_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第三条（节选）　本条例所称县乡公路是指连接城间、城乡间、乡间能行驶汽车，不属于国道、省道，经县级以上交通行政主管部门验收认定的公共道路。
地方用语在完整释义下的个案归类
-/
def check_488d2070ba75_3 : Rule :=
  ⟨"县乡公路", "连接城间、城乡间、乡间能行驶汽车，不属于国道、省道，经县级以上交通行政主管部门验收认定的公共道路"⟩
theorem rule_488d2070ba75_3 (e : Review) :
    assess check_488d2070ba75_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_488d2070ba75_3.term = .yes ∧
      ((e.description check_488d2070ba75_3.meaning = .yes ∧ e.usage check_488d2070ba75_3.term = .no) ∨
       (e.description check_488d2070ba75_3.meaning = .no ∧ e.usage check_488d2070ba75_3.term = .yes)) :=
  conflict_iff check_488d2070ba75_3 e
example : tests check_488d2070ba75_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第二条（节选）　本条例所称城市公共交通设施（以下简称公交设施），是指为保障城市公共交通，配套建设的停车场（站）、枢纽站、候车亭、站牌、供配电设施以及智能通讯系统等设施。
地方用语在完整释义下的个案归类
-/
def check_f26ccb379476_2 : Rule :=
  ⟨"城市公共交通设施（以下简称公交设施）", "为保障城市公共交通，配套建设的停车场（站）、枢纽站、候车亭、站牌、供配电设施以及智能通讯系统等设施"⟩
theorem rule_f26ccb379476_2 (e : Review) :
    assess check_f26ccb379476_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f26ccb379476_2.term = .yes ∧
      ((e.description check_f26ccb379476_2.meaning = .yes ∧ e.usage check_f26ccb379476_2.term = .no) ∨
       (e.description check_f26ccb379476_2.meaning = .no ∧ e.usage check_f26ccb379476_2.term = .yes)) :=
  conflict_iff check_f26ccb379476_2 e
example : tests check_f26ccb379476_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第三条（节选）　本条例所称湿地，是指常年或者季节性积水地带、水域，包括沼泽湿地、湖泊湿地、河流湿地等自然湿地，以及重点保护野生动物栖息地、野生植物原生地和生物多样性等人工湿地。
地方用语在完整释义下的个案归类
-/
def check_feaebb307d06_3 : Rule :=
  ⟨"湿地", "常年或者季节性积水地带、水域，包括沼泽湿地、湖泊湿地、河流湿地等自然湿地，以及重点保护野生动物栖息地、野生植物原生地和生物多样性等人工湿地"⟩
theorem rule_feaebb307d06_3 (e : Review) :
    assess check_feaebb307d06_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_feaebb307d06_3.term = .yes ∧
      ((e.description check_feaebb307d06_3.meaning = .yes ∧ e.usage check_feaebb307d06_3.term = .no) ∨
       (e.description check_feaebb307d06_3.meaning = .no ∧ e.usage check_feaebb307d06_3.term = .yes)) :=
  conflict_iff check_feaebb307d06_3 e
example : tests check_feaebb307d06_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
