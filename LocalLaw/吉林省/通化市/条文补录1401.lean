import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第五条（节选）　人参产业高质量发展规划应当符合国土空间规划。
规划方案核对
-/
def check_85df2b7f3237_5 : Rule := ⟨.planning, "人参产业高质量发展规划", "符合", "国土空间规划", []⟩
theorem rule_85df2b7f3237_5 (e : Evidence) :
    review check_85df2b7f3237_5 e = .unmet ↔ gap check_85df2b7f3237_5 e :=
  gap_iff check_85df2b7f3237_5 e
example : tests check_85df2b7f3237_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第三条（节选）　物业服务应当遵循权责一致、有偿服务、质价相符、公平公开的原则。
并列原则核对
-/
def check_60b93c32470a_3 : Rule := ⟨.principles, "物业服务", "遵循", "权责一致", ["有偿服务", "质价相符", "公平公开"]⟩
theorem rule_60b93c32470a_3 (e : Evidence) :
    review check_60b93c32470a_3 e = .unmet ↔ gap check_60b93c32470a_3 e :=
  gap_iff check_60b93c32470a_3 e
example : tests check_60b93c32470a_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第三条（节选）　房屋征收与补偿应当遵循决策民主、程序正当、结果公开的原则。
并列原则核对
-/
def check_bd5c2bb2fe08_3 : Rule := ⟨.principles, "房屋征收与补偿", "遵循", "决策民主", ["程序正当", "结果公开"]⟩
theorem rule_bd5c2bb2fe08_3 (e : Evidence) :
    review check_bd5c2bb2fe08_3 e = .unmet ↔ gap check_bd5c2bb2fe08_3 e :=
  gap_iff check_bd5c2bb2fe08_3 e
example : tests check_bd5c2bb2fe08_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第十条（节选）　分区规划应当符合总体规划，
规划方案核对
-/
def check_b6e1b55a61ba_10 : Rule := ⟨.planning, "分区规划", "符合", "总体规划", []⟩
theorem rule_b6e1b55a61ba_10 (e : Evidence) :
    review check_b6e1b55a61ba_10 e = .unmet ↔ gap check_b6e1b55a61ba_10 e :=
  gap_iff check_b6e1b55a61ba_10 e
example : tests check_b6e1b55a61ba_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第二十一条（节选）　利用地下空间进行建设的项目，应当符合地下空间开发利用规划。
规划方案核对
-/
def check_b6e1b55a61ba_21 : Rule := ⟨.planning, "利用地下空间进行建设的项目，", "符合", "地下空间开发利用规划", []⟩
theorem rule_b6e1b55a61ba_21 (e : Evidence) :
    review check_b6e1b55a61ba_21 e = .unmet ↔ gap check_b6e1b55a61ba_21 e :=
  gap_iff check_b6e1b55a61ba_21 e
example : tests check_b6e1b55a61ba_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第二十九条（节选）　滨水风景岸线建设应当符合城市设计和修建性详细规划。
规划方案核对
-/
def check_b6e1b55a61ba_29 : Rule := ⟨.planning, "滨水风景岸线建设", "符合", "城市设计和修建性详细规划", []⟩
theorem rule_b6e1b55a61ba_29 (e : Evidence) :
    review check_b6e1b55a61ba_29 e = .unmet ↔ gap check_b6e1b55a61ba_29 e :=
  gap_iff check_b6e1b55a61ba_29 e
example : tests check_b6e1b55a61ba_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第三条（节选）　城市供热应当遵循统一规划、分类分级管理、保障安全、规范服务、节能环保的原则，
并列原则核对
-/
def check_46eb281add11_3 : Rule := ⟨.principles, "城市供热", "遵循", "统一规划", ["分类分级管理", "保障安全", "规范服务", "节能环保"]⟩
theorem rule_46eb281add11_3 (e : Evidence) :
    review check_46eb281add11_3 e = .unmet ↔ gap check_46eb281add11_3 e :=
  gap_iff check_46eb281add11_3 e
example : tests check_46eb281add11_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第二十三条（节选）　在临街建筑物、构筑物和公共设施上设置景观照明设施，应当符合市、县两级人民政府的规定和城市景观照明专项规划。
规划方案核对
-/
def check_9af5cc345bba_23 : Rule := ⟨.planning, "在临街建筑物、构筑物和公共设施上设置景观照明设施，", "符合", "市、县两级人民政府的规定和城市景观照明专项规划", []⟩
theorem rule_9af5cc345bba_23 (e : Evidence) :
    review check_9af5cc345bba_23 e = .unmet ↔ gap check_9af5cc345bba_23 e :=
  gap_iff check_9af5cc345bba_23 e
example : tests check_9af5cc345bba_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第三条（节选）　浑江流域水环境保护应当遵循生态优先、绿色发展、源头控制、系统治理、损害担责的原则。
并列原则核对
-/
def check_8f5c0d76b74b_3 : Rule := ⟨.principles, "浑江流域水环境保护", "遵循", "生态优先", ["绿色发展", "源头控制", "系统治理", "损害担责"]⟩
theorem rule_8f5c0d76b74b_3 (e : Evidence) :
    review check_8f5c0d76b74b_3 e = .unmet ↔ gap check_8f5c0d76b74b_3 e :=
  gap_iff check_8f5c0d76b74b_3 e
example : tests check_8f5c0d76b74b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第三条（节选）　网络虚假信息治理应当坚持中国共产党的领导、政府管理、企业履责、社会监督、网民自律、依法推进、综合治理的原则。
并列原则核对
-/
def check_c0d975ff62b2_3 : Rule := ⟨.principles, "网络虚假信息治理", "坚持", "中国共产党的领导", ["政府管理", "企业履责", "社会监督", "网民自律", "依法推进", "综合治理"]⟩
theorem rule_c0d975ff62b2_3 (e : Evidence) :
    review check_c0d975ff62b2_3 e = .unmet ↔ gap check_c0d975ff62b2_3 e :=
  gap_iff check_c0d975ff62b2_3 e
example : tests check_c0d975ff62b2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
