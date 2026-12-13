import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第十条（节选）　诉求人为了维护自身、他人合法权益或者公共利益，可以对经济发展、城市建设、社会管理、公共服务、民生需求等方面的事项向热线提出诉求。
对字限定与同案行为核对
-/
def check_40881c0ebe39_10 : Rule :=
  ⟨"诉求人为了维护自身、他人合法权益或者公共利益，", true, .regarding, "经济发展、城市建设、社会管理、公共服务、民生需求等方面的事项向热线", "提出", "诉求"⟩
theorem rule_40881c0ebe39_10 (e : Evidence) :
    review check_40881c0ebe39_10 e = .matched ↔ confirmed check_40881c0ebe39_10 e :=
  matched_iff check_40881c0ebe39_10 e
example : tests check_40881c0ebe39_10 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第六十五条（节选）　养老服务组织应当在醒目位置公示服务项目、收费标准。
在字限定与同案行为核对
-/
def check_dfa819ccc36d_65 : Rule :=
  ⟨"养老服务组织", false, .setting, "醒目位置", "公示", "服务项目、收费标准"⟩
theorem rule_dfa819ccc36d_65 (e : Evidence) :
    review check_dfa819ccc36d_65 e = .matched ↔ confirmed check_dfa819ccc36d_65 e :=
  matched_iff check_dfa819ccc36d_65 e
example : tests check_dfa819ccc36d_65 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第六十一条（节选）　市人民代表大会常务委员会法制工作机构可以对地方性法规的有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_a839ff582847_61 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", true, .regarding, "地方性法规的有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_a839ff582847_61 (e : Evidence) :
    review check_a839ff582847_61 e = .matched ↔ confirmed check_a839ff582847_61 e :=
  matched_iff check_a839ff582847_61 e
example : tests check_a839ff582847_61 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第二十七条（节选）　县（区）人民政府城镇容貌和环境卫生主管部门或者乡镇人民政府、街道办事处，应当在街巷、居民住宅区选择适当地点组织设置公共信息栏，
在字限定与同案行为核对
-/
def check_0321c164980a_27 : Rule :=
  ⟨"县（区）人民政府城镇容貌和环境卫生主管部门或者乡镇人民政府、街道办事处，", false, .setting, "街巷、居民住宅区选择适当地点", "组织", "设置公共信息栏"⟩
theorem rule_0321c164980a_27 (e : Evidence) :
    review check_0321c164980a_27 e = .matched ↔ confirmed check_0321c164980a_27 e :=
  matched_iff check_0321c164980a_27 e
example : tests check_0321c164980a_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第二十一条（节选）　市、县（区）人民政府文化和旅游主管部门应当与红色文化物质资源保护责任人签订保护责任书，
与字限定与同案行为核对
-/
def check_8f262eb76525_21 : Rule :=
  ⟨"市、县（区）人民政府文化和旅游主管部门", false, .withParty, "红色文化物质资源保护责任人", "签订", "保护责任书"⟩
theorem rule_8f262eb76525_21 (e : Evidence) :
    review check_8f262eb76525_21 e = .matched ↔ confirmed check_8f262eb76525_21 e :=
  matched_iff check_8f262eb76525_21 e
example : tests check_8f262eb76525_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第三十七条（节选）　市、县（区）有关部门、单位应当在交通要道和大型公共场所设置沂蒙精神宣传标识。
在字限定与同案行为核对
-/
def check_8f262eb76525_37 : Rule :=
  ⟨"市、县（区）有关部门、单位", false, .setting, "交通要道和大型公共场所", "设置", "沂蒙精神宣传标识"⟩
theorem rule_8f262eb76525_37 (e : Evidence) :
    review check_8f262eb76525_37 e = .matched ↔ confirmed check_8f262eb76525_37 e :=
  matched_iff check_8f262eb76525_37 e
example : tests check_8f262eb76525_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
