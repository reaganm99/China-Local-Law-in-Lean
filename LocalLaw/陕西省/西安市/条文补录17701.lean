import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第七十八条（节选）　违反本条例规定，造成历史城区、历史文化街区、历史地段、历史文化名镇、名村、历史建筑损害，致使国家利益或者社会公共利益受到侵害的，法律规定的机关和有关组织可以依法提起公益诉讼，市、区县人民政府及其有关部门应当配合、支持。
相邻行为分别核对可选行为与义务
-/
def check_d27836e9ba4b_78 : Rule :=
  ⟨⟨"违反本条例规定，造成历史城区、历史文化街区、历史地段、历史文化名镇、名村、历史建筑损害，致使国家利益或者社会公共利益受到侵害的，法律规定的机关和有关组织", .option, "依法提起公益诉讼"⟩, ⟨"市、区县人民政府及其有关部门", .duty, "配合、支持"⟩⟩
theorem rule_d27836e9ba4b_78 (a b : Evidence) :
    review check_d27836e9ba4b_78 a b =
      (interpret check_d27836e9ba4b_78.first.mode .yes, interpret check_d27836e9ba4b_78.second.mode .yes) ↔
      (a.applies check_d27836e9ba4b_78.first = .yes ∧ a.occurrence check_d27836e9ba4b_78.first = .yes) ∧
      (b.applies check_d27836e9ba4b_78.second = .yes ∧ b.occurrence check_d27836e9ba4b_78.second = .yes) :=
  review_iff check_d27836e9ba4b_78 a b
example : tests check_d27836e9ba4b_78 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第四十八条（节选）　市住房建设行政主管部门应当依法对高能耗的国家机关办公建筑和两万平方米以上的新建公共建筑进行能源审计，并将审计结果向社会公布，建筑所有权人或者使用权人应当按照审计结果进行节能改造。
相邻行为分别核对义务与义务
-/
def check_954c46650cc6_48 : Rule :=
  ⟨⟨"市住房建设行政主管部门", .duty, "依法对高能耗的国家机关办公建筑和两万平方米以上的新建公共建筑进行能源审计，并将审计结果向社会公布"⟩, ⟨"建筑所有权人或者使用权人", .duty, "按照审计结果进行节能改造"⟩⟩
theorem rule_954c46650cc6_48 (a b : Evidence) :
    review check_954c46650cc6_48 a b =
      (interpret check_954c46650cc6_48.first.mode .yes, interpret check_954c46650cc6_48.second.mode .yes) ↔
      (a.applies check_954c46650cc6_48.first = .yes ∧ a.occurrence check_954c46650cc6_48.first = .yes) ∧
      (b.applies check_954c46650cc6_48.second = .yes ∧ b.occurrence check_954c46650cc6_48.second = .yes) :=
  review_iff check_954c46650cc6_48 a b
example : tests check_954c46650cc6_48 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第六十四条（节选）　物业服务企业可以根据物业服务合同约定，聘请专业机构承担设施设备维修养护、清洁卫生、园林绿化、工程施工等专项服务，但不得将该物业管理区域全部物业服务一并委托或者转交给其他单位或者个人。
相邻行为分别核对可选行为与禁止
-/
def check_299bd6a0a564_64 : Rule :=
  ⟨⟨"物业服务企业", .option, "根据物业服务合同约定，聘请专业机构承担设施设备维修养护、清洁卫生、园林绿化、工程施工等专项服务"⟩, ⟨"但", .ban, "将该物业管理区域全部物业服务一并委托或者转交给其他单位或者个人"⟩⟩
theorem rule_299bd6a0a564_64 (a b : Evidence) :
    review check_299bd6a0a564_64 a b =
      (interpret check_299bd6a0a564_64.first.mode .yes, interpret check_299bd6a0a564_64.second.mode .yes) ↔
      (a.applies check_299bd6a0a564_64.first = .yes ∧ a.occurrence check_299bd6a0a564_64.first = .yes) ∧
      (b.applies check_299bd6a0a564_64.second = .yes ∧ b.occurrence check_299bd6a0a564_64.second = .yes) :=
  review_iff check_299bd6a0a564_64 a b
example : tests check_299bd6a0a564_64 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

end LocalLaw.Supplement
