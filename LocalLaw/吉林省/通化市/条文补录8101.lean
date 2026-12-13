import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第十七条（节选）　可以向常务委员会提出属于常务委员会职权范围内的议案，
向字限定与同案行为核对
-/
def check_9b4706e3e2e7_17 : Rule :=
  ⟨"", true, .toward, "常务委员会", "提出", "属于常务委员会职权范围内的议案"⟩
theorem rule_9b4706e3e2e7_17 (e : Evidence) :
    review check_9b4706e3e2e7_17 e = .matched ↔ confirmed check_9b4706e3e2e7_17 e :=
  matched_iff check_9b4706e3e2e7_17 e
example : tests check_9b4706e3e2e7_17 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第三十条（节选）　可以向常务委员会提出组织关于特定问题的调查委员会，
向字限定与同案行为核对
-/
def check_9b4706e3e2e7_30 : Rule :=
  ⟨"", true, .toward, "常务委员会", "提出", "组织关于特定问题的调查委员会"⟩
theorem rule_9b4706e3e2e7_30 (e : Evidence) :
    review check_9b4706e3e2e7_30 e = .matched ↔ confirmed check_9b4706e3e2e7_30 e :=
  matched_iff check_9b4706e3e2e7_30 e
example : tests check_9b4706e3e2e7_30 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第二十一条（节选）　市人民代表大会全体会议应当通过报刊、广播、电视、网络等媒体进行公开报道。
通过字限定与同案行为核对
-/
def check_cad2e06e1f75_21 : Rule :=
  ⟨"市人民代表大会全体会议", false, .channel, "报刊、广播、电视、网络等媒体", "进行", "公开报道"⟩
theorem rule_cad2e06e1f75_21 (e : Evidence) :
    review check_cad2e06e1f75_21 e = .matched ↔ confirmed check_cad2e06e1f75_21 e :=
  matched_iff check_cad2e06e1f75_21 e
example : tests check_cad2e06e1f75_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第二十条（节选）　街道办事处、乡镇人民政府应当对该申请进行核查，
对字限定与同案行为核对
-/
def check_60b93c32470a_20 : Rule :=
  ⟨"街道办事处、乡镇人民政府", false, .regarding, "该申请", "进行", "核查"⟩
theorem rule_60b93c32470a_20 (e : Evidence) :
    review check_60b93c32470a_20 e = .matched ↔ confirmed check_60b93c32470a_20 e :=
  matched_iff check_60b93c32470a_20 e
example : tests check_60b93c32470a_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第六十六条（节选）　常务委员会法制工作机构可以对地方性法规具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_1eeca84e8c15_66 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "地方性法规具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_1eeca84e8c15_66 (e : Evidence) :
    review check_1eeca84e8c15_66 e = .matched ↔ confirmed check_1eeca84e8c15_66 e :=
  matched_iff check_1eeca84e8c15_66 e
example : tests check_1eeca84e8c15_66 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第十三条（节选）　需要并入集中供热管网的建筑，建设单位或者房屋产权人应当向项目所在区域内热经营企业申请办理入网手续。
向字限定与同案行为核对
-/
def check_46eb281add11_13 : Rule :=
  ⟨"需要并入集中供热管网的建筑，建设单位或者房屋产权人", false, .toward, "项目所在区域内热经营企业", "申请办理", "入网手续"⟩
theorem rule_46eb281add11_13 (e : Evidence) :
    review check_46eb281add11_13 e = .matched ↔ confirmed check_46eb281add11_13 e :=
  matched_iff check_46eb281add11_13 e
example : tests check_46eb281add11_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第四十条（节选）　供热期内，市、区城市供热主管部门应当对供热运行服务和供热质量进行检查监督，
对字限定与同案行为核对
-/
def check_46eb281add11_40 : Rule :=
  ⟨"供热期内，市、区城市供热主管部门", false, .regarding, "供热运行服务和供热质量", "进行", "检查监督"⟩
theorem rule_46eb281add11_40 (e : Evidence) :
    review check_46eb281add11_40 e = .matched ↔ confirmed check_46eb281add11_40 e :=
  matched_iff check_46eb281add11_40 e
example : tests check_46eb281add11_40 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第二十七条（节选）　在室外举办大型文化、体育、娱乐、贸易、庆典、集会等活动，经批准临时占用道路及其他公共场地的，应当在活动场所内设置符合规定的垃圾分类收集设施和移动厕所，
在字限定与同案行为核对
-/
def check_9af5cc345bba_27 : Rule :=
  ⟨"在室外举办大型文化、体育、娱乐、贸易、庆典、集会等活动，经批准临时占用道路及其他公共场地的，", false, .setting, "活动场所内", "设置", "符合规定的垃圾分类收集设施和移动厕所"⟩
theorem rule_9af5cc345bba_27 (e : Evidence) :
    review check_9af5cc345bba_27 e = .matched ↔ confirmed check_9af5cc345bba_27 e :=
  matched_iff check_9af5cc345bba_27 e
example : tests check_9af5cc345bba_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第十条（节选）　市人民政府应当与浑江全流域流经地的同级人民政府建立跨区域合作联合协调机制，
与字限定与同案行为核对
-/
def check_8f5c0d76b74b_10 : Rule :=
  ⟨"市人民政府", false, .withParty, "浑江全流域流经地的同级人民政府", "建立", "跨区域合作联合协调机制"⟩
theorem rule_8f5c0d76b74b_10 (e : Evidence) :
    review check_8f5c0d76b74b_10 e = .matched ↔ confirmed check_8f5c0d76b74b_10 e :=
  matched_iff check_8f5c0d76b74b_10 e
example : tests check_8f5c0d76b74b_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
