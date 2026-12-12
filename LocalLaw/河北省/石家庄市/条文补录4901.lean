import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第四十二条（节选）　城市供水主管部门应当对供水单位执行国家城市供水水质标准情况进行监督检查。卫生计生主管部门应当对城市供水水质进行监测，监测结果及时在政府网站上公示。
两项义务分句核对
-/
def check_6b8c23510926_42 : Rule :=
  ⟨⟨"城市供水主管部门", .must, "对供水单位执行国家城市供水水质标准情况进行监督检查"⟩, ⟨"卫生计生主管部门", .must, "对城市供水水质进行监测，监测结果及时在政府网站上公示"⟩⟩
theorem rule_6b8c23510926_42 (e : Evidence) :
    review check_6b8c23510926_42 e = (.satisfied, .satisfied) ↔
      (e.applies true check_6b8c23510926_42.first = .yes ∧ e.happened true check_6b8c23510926_42.first = desired .must) ∧
      (e.applies false check_6b8c23510926_42.second = .yes ∧ e.happened false check_6b8c23510926_42.second = desired .must) :=
  both_iff check_6b8c23510926_42 e
example : tests check_6b8c23510926_42 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第十七条（节选）　国家机关、企业事业单位、社会组织、村(居)民委员会应当按照有关规定,采取多种形式开展健康教育与健康促进工作。工会、共青团、妇联等团体应当结合自身特点,针对职工、青少年、妇女儿童等群体关注的健康问题,做好宣传和健康干预。
两项义务分句核对
-/
def check_b79d3df4ead1_17 : Rule :=
  ⟨⟨"国家机关、企业事业单位、社会组织、村(居)民委员会", .must, "按照有关规定,采取多种形式开展健康教育与健康促进工作"⟩, ⟨"工会、共青团、妇联等团体", .must, "结合自身特点,针对职工、青少年、妇女儿童等群体关注的健康问题,做好宣传和健康干预"⟩⟩
theorem rule_b79d3df4ead1_17 (e : Evidence) :
    review check_b79d3df4ead1_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b79d3df4ead1_17.first = .yes ∧ e.happened true check_b79d3df4ead1_17.first = desired .must) ∧
      (e.applies false check_b79d3df4ead1_17.second = .yes ∧ e.happened false check_b79d3df4ead1_17.second = desired .must) :=
  both_iff check_b79d3df4ead1_17 e
example : tests check_b79d3df4ead1_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第八条（节选）　单位、家庭和个人应当自觉遵守生活垃圾分类管理的相关规定，履行源头减量和分类投放义务，承担生活垃圾产生者责任。机关、事业单位、社会团体等各类公共机构应当带头开展生活垃圾源头减量、分类工作，发挥示范作用。
两项义务分句核对
-/
def check_675c1008128c_8 : Rule :=
  ⟨⟨"单位、家庭和个人", .must, "自觉遵守生活垃圾分类管理的相关规定，履行源头减量和分类投放义务，承担生活垃圾产生者责任"⟩, ⟨"机关、事业单位、社会团体等各类公共机构", .must, "带头开展生活垃圾源头减量、分类工作，发挥示范作用"⟩⟩
theorem rule_675c1008128c_8 (e : Evidence) :
    review check_675c1008128c_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_675c1008128c_8.first = .yes ∧ e.happened true check_675c1008128c_8.first = desired .must) ∧
      (e.applies false check_675c1008128c_8.second = .yes ∧ e.happened false check_675c1008128c_8.second = desired .must) :=
  both_iff check_675c1008128c_8 e
example : tests check_675c1008128c_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
