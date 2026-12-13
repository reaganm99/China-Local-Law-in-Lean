import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第三条（节选）　本条例所称公共厕所（以下简称公厕），是指在公共场所独立设置或者附设于其他建筑物，供社会公众使用的厕所。
地方用语在完整释义下的个案归类
-/
def check_a88d2e34a41d_3 : Rule :=
  ⟨"公共厕所（以下简称公厕）", "在公共场所独立设置或者附设于其他建筑物，供社会公众使用的厕所"⟩
theorem rule_a88d2e34a41d_3 (e : Review) :
    assess check_a88d2e34a41d_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a88d2e34a41d_3.term = .yes ∧
      ((e.description check_a88d2e34a41d_3.meaning = .yes ∧ e.usage check_a88d2e34a41d_3.term = .no) ∨
       (e.description check_a88d2e34a41d_3.meaning = .no ∧ e.usage check_a88d2e34a41d_3.term = .yes)) :=
  conflict_iff check_a88d2e34a41d_3 e
example : tests check_a88d2e34a41d_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第三条（节选）　本条例所称房屋使用安全管理，是指房屋使用过程中的检查、维护、白蚁防治、安全鉴定、维修加固、危险治理以及装修、改造管理等安全管理活动。
地方用语在完整释义下的个案归类
-/
def check_fdf4e9e1e583_3 : Rule :=
  ⟨"房屋使用安全管理", "房屋使用过程中的检查、维护、白蚁防治、安全鉴定、维修加固、危险治理以及装修、改造管理等安全管理活动"⟩
theorem rule_fdf4e9e1e583_3 (e : Review) :
    assess check_fdf4e9e1e583_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fdf4e9e1e583_3.term = .yes ∧
      ((e.description check_fdf4e9e1e583_3.meaning = .yes ∧ e.usage check_fdf4e9e1e583_3.term = .no) ∨
       (e.description check_fdf4e9e1e583_3.meaning = .no ∧ e.usage check_fdf4e9e1e583_3.term = .yes)) :=
  conflict_iff check_fdf4e9e1e583_3 e
example : tests check_fdf4e9e1e583_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第三条（节选）　本条例所称社会急救医疗，是指对急危重症患者在事发现场以及转送医疗机构过程中的院前、院外紧急医疗救护。
地方用语在完整释义下的个案归类
-/
def check_584a32c36a02_3 : Rule :=
  ⟨"社会急救医疗", "对急危重症患者在事发现场以及转送医疗机构过程中的院前、院外紧急医疗救护"⟩
theorem rule_584a32c36a02_3 (e : Review) :
    assess check_584a32c36a02_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_584a32c36a02_3.term = .yes ∧
      ((e.description check_584a32c36a02_3.meaning = .yes ∧ e.usage check_584a32c36a02_3.term = .no) ∨
       (e.description check_584a32c36a02_3.meaning = .no ∧ e.usage check_584a32c36a02_3.term = .yes)) :=
  conflict_iff check_584a32c36a02_3 e
example : tests check_584a32c36a02_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
