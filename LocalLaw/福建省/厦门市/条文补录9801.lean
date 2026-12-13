import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第十七条（节选）　代表建议、批评和意见由市人大常委会代表工作机构通过信息化系统交有关机关、组织研究办理。
办理事项与权限核对
-/
def check_f8b6c7fc22d6_17 : Rule :=
  ⟨"代表建议、批评和意见", "市人大常委会代表工作机构", none, "通过信息化系统交有关机关、组织研究办理", false⟩
theorem rule_f8b6c7fc22d6_17 (e : Evidence) :
    review check_f8b6c7fc22d6_17 e = seen check_f8b6c7fc22d6_17 ↔
    e.scope check_f8b6c7fc22d6_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f8b6c7fc22d6_17.principal = .yes ∧ e.competent check_f8b6c7fc22d6_17.principal check_f8b6c7fc22d6_17.act = .yes ∧
    partnerStatus check_f8b6c7fc22d6_17 e = .yes ∧ e.recorded check_f8b6c7fc22d6_17.act = .yes :=
  seen_iff check_f8b6c7fc22d6_17 e
example : tests check_f8b6c7fc22d6_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第三十六条（节选）　常务委员会第一次审议法规案前，由有关专门委员会进行审议，提出审议报告和草案修改建议稿。
办理事项与权限核对
-/
def check_1da5582e4105_36 : Rule :=
  ⟨"常务委员会第一次审议法规案前，", "有关专门委员会", none, "进行审议，提出审议报告和草案修改建议稿", false⟩
theorem rule_1da5582e4105_36 (e : Evidence) :
    review check_1da5582e4105_36 e = seen check_1da5582e4105_36 ↔
    e.scope check_1da5582e4105_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1da5582e4105_36.principal = .yes ∧ e.competent check_1da5582e4105_36.principal check_1da5582e4105_36.act = .yes ∧
    partnerStatus check_1da5582e4105_36 e = .yes ∧ e.recorded check_1da5582e4105_36.act = .yes :=
  seen_iff check_1da5582e4105_36 e
example : tests check_1da5582e4105_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第五十七条（节选）　城市道路与公路相交叉、重叠部分，由市政行政主管部门与交通行政主管部门依照职责分工进行管理。
办理事项与权限核对
-/
def check_18b1a9e58074_57 : Rule :=
  ⟨"城市道路与公路相交叉、重叠部分，", "市政行政主管部门与交通行政主管部门", none, "依照职责分工进行管理", false⟩
theorem rule_18b1a9e58074_57 (e : Evidence) :
    review check_18b1a9e58074_57 e = seen check_18b1a9e58074_57 ↔
    e.scope check_18b1a9e58074_57.context = .yes ∧ e.linked = .yes ∧
    e.actor check_18b1a9e58074_57.principal = .yes ∧ e.competent check_18b1a9e58074_57.principal check_18b1a9e58074_57.act = .yes ∧
    partnerStatus check_18b1a9e58074_57 e = .yes ∧ e.recorded check_18b1a9e58074_57.act = .yes :=
  seen_iff check_18b1a9e58074_57 e
example : tests check_18b1a9e58074_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第十六条（节选）　丧失劳动能力，且无经济来源的归侨、侨眷，由民政部门按照民政救济对象的标准给予救济。
办理事项与权限核对
-/
def check_7d9ddf058f06_16 : Rule :=
  ⟨"丧失劳动能力，且无经济来源的归侨、侨眷，", "民政部门", none, "按照民政救济对象的标准给予救济", false⟩
theorem rule_7d9ddf058f06_16 (e : Evidence) :
    review check_7d9ddf058f06_16 e = seen check_7d9ddf058f06_16 ↔
    e.scope check_7d9ddf058f06_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7d9ddf058f06_16.principal = .yes ∧ e.competent check_7d9ddf058f06_16.principal check_7d9ddf058f06_16.act = .yes ∧
    partnerStatus check_7d9ddf058f06_16 e = .yes ∧ e.recorded check_7d9ddf058f06_16.act = .yes :=
  seen_iff check_7d9ddf058f06_16 e
example : tests check_7d9ddf058f06_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第十八条（节选）　具体范围由市人民政府划定。
办理事项与权限核对
-/
def check_7f80dd1bf002_18 : Rule :=
  ⟨"具体范围", "市人民政府", none, "划定", false⟩
theorem rule_7f80dd1bf002_18 (e : Evidence) :
    review check_7f80dd1bf002_18 e = seen check_7f80dd1bf002_18 ↔
    e.scope check_7f80dd1bf002_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7f80dd1bf002_18.principal = .yes ∧ e.competent check_7f80dd1bf002_18.principal check_7f80dd1bf002_18.act = .yes ∧
    partnerStatus check_7f80dd1bf002_18 e = .yes ∧ e.recorded check_7f80dd1bf002_18.act = .yes :=
  seen_iff check_7f80dd1bf002_18 e
example : tests check_7f80dd1bf002_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
