import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第二十八条（节选）　加油（气、氢）站与学校的安全距离应当符合国家标准。
标准规范核对
-/
def check_97450335b7fc_28 : Rule := ⟨.technical, "加油（气、氢）站与学校的安全距离", "符合", "国家标准", []⟩
theorem rule_97450335b7fc_28 (e : Evidence) :
    review check_97450335b7fc_28 e = .unmet ↔ gap check_97450335b7fc_28 e :=
  gap_iff check_97450335b7fc_28 e
example : tests check_97450335b7fc_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第三十六条（节选）　校外培训机构、校外托管机构、自习室的服务场所、设施应当符合消防、建筑、卫生、环保等法律法规和国家标准。
标准规范核对
-/
def check_97450335b7fc_36 : Rule := ⟨.technical, "校外培训机构、校外托管机构、自习室的服务场所、设施", "符合", "消防、建筑、卫生、环保等法律法规和国家标准", []⟩
theorem rule_97450335b7fc_36 (e : Evidence) :
    review check_97450335b7fc_36 e = .unmet ↔ gap check_97450335b7fc_36 e :=
  gap_iff check_97450335b7fc_36 e
example : tests check_97450335b7fc_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第三十九条（节选）　投诉、举报应当遵守法律、法规和有关规定，
规定要求核对
-/
def check_41a42e14d482_39 : Rule := ⟨.provisions, "投诉、举报", "遵守", "法律、法规和有关规定", []⟩
theorem rule_41a42e14d482_39 (e : Evidence) :
    review check_41a42e14d482_39 e = .unmet ↔ gap check_41a42e14d482_39 e :=
  gap_iff check_41a42e14d482_39 e
example : tests check_41a42e14d482_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第八条（节选）　农村公路规划应当符合国土空间规划和生态环境保护规划，
规划方案核对
-/
def check_896bd4a8338d_8 : Rule := ⟨.planning, "农村公路规划", "符合", "国土空间规划和生态环境保护规划", []⟩
theorem rule_896bd4a8338d_8 (e : Evidence) :
    review check_896bd4a8338d_8 e = .unmet ↔ gap check_896bd4a8338d_8 e :=
  gap_iff check_896bd4a8338d_8 e
example : tests check_896bd4a8338d_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第三条（节选）　大运河文化遗产保护应当坚持保护优先、活态传承、合理利用、共建共享的原则，
并列原则核对
-/
def check_fbddfb168f8a_3 : Rule := ⟨.principles, "大运河文化遗产保护", "坚持", "保护优先", ["活态传承", "合理利用", "共建共享"]⟩
theorem rule_fbddfb168f8a_3 (e : Evidence) :
    review check_fbddfb168f8a_3 e = .unmet ↔ gap check_fbddfb168f8a_3 e :=
  gap_iff check_fbddfb168f8a_3 e
example : tests check_fbddfb168f8a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第三条（节选）　燃气工作应当坚持统筹规划、保障安全、确保供应、规范服务、节能环保的原则。
并列原则核对
-/
def check_82a418a2be96_3 : Rule := ⟨.principles, "燃气工作", "坚持", "统筹规划", ["保障安全", "确保供应", "规范服务", "节能环保"]⟩
theorem rule_82a418a2be96_3 (e : Evidence) :
    review check_82a418a2be96_3 e = .unmet ↔ gap check_82a418a2be96_3 e :=
  gap_iff check_82a418a2be96_3 e
example : tests check_82a418a2be96_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第十二条（节选）　新建、改建、扩建燃气工程项目，应当符合国土空间规划和燃气专项规划，
规划方案核对
-/
def check_82a418a2be96_12 : Rule := ⟨.planning, "新建、改建、扩建燃气工程项目，", "符合", "国土空间规划和燃气专项规划", []⟩
theorem rule_82a418a2be96_12 (e : Evidence) :
    review check_82a418a2be96_12 e = .unmet ↔ gap check_82a418a2be96_12 e :=
  gap_iff check_82a418a2be96_12 e
example : tests check_82a418a2be96_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第五条（节选）　环城绿道工作应当坚持统一规划、因地制宜、绿色发展的原则。
并列原则核对
-/
def check_dfeeb3f234f6_5 : Rule := ⟨.principles, "环城绿道工作", "坚持", "统一规划", ["因地制宜", "绿色发展"]⟩
theorem rule_dfeeb3f234f6_5 (e : Evidence) :
    review check_dfeeb3f234f6_5 e = .unmet ↔ gap check_dfeeb3f234f6_5 e :=
  gap_iff check_dfeeb3f234f6_5 e
example : tests check_dfeeb3f234f6_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第十八条（节选）　既有住宅加装电梯应当遵循业主自愿、政府引导、保障安全的原则。
并列原则核对
-/
def check_89b9dfa76827_18 : Rule := ⟨.principles, "既有住宅加装电梯", "遵循", "业主自愿", ["政府引导", "保障安全"]⟩
theorem rule_89b9dfa76827_18 (e : Evidence) :
    review check_89b9dfa76827_18 e = .unmet ↔ gap check_89b9dfa76827_18 e :=
  gap_iff check_89b9dfa76827_18 e
example : tests check_89b9dfa76827_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
