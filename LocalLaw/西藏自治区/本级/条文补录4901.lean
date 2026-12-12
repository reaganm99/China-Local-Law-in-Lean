import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第七条（节选）　中小企业应当依法经营、诚实守信，遵守国家劳动用工、安全生产、职业卫生、社会保障、资源环境、质量标准、知识产权、财政税收等方面的法律、法规，遵守社会公德和行业规范，规范内部管理，提高经营管理水平，不得损害国家利益、社会公共利益和劳动者合法权益。
先义务后禁止分句核对
-/
def check_f0133d5db50e_7 : Rule :=
  ⟨⟨"中小企业", .must, "依法经营、诚实守信，遵守国家劳动用工、安全生产、职业卫生、社会保障、资源环境、质量标准、知识产权、财政税收等方面的法律、法规，遵守社会公德和行业规范，规范内部管理，提高经营管理水平"⟩, ⟨"中小企业", .mustNot, "损害国家利益、社会公共利益和劳动者合法权益"⟩⟩
theorem rule_f0133d5db50e_7 (e : Evidence) :
    review check_f0133d5db50e_7 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f0133d5db50e_7.first = .yes ∧ e.happened true check_f0133d5db50e_7.first = desired .must) ∧
      (e.applies false check_f0133d5db50e_7.second = .yes ∧ e.happened false check_f0133d5db50e_7.second = desired .mustNot) :=
  both_iff check_f0133d5db50e_7 e
example : tests check_f0133d5db50e_7 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第二十八条（节选）　教师应当取得国家规定的教师资格。县级以上人民政府教育行政部门应当对教师的任职资格进行考核，经考核合格的,发给相应的教师资格证书。
两项义务分句核对
-/
def check_b7c3d480147a_28 : Rule :=
  ⟨⟨"教师", .must, "取得国家规定的教师资格"⟩, ⟨"县级以上人民政府教育行政部门", .must, "对教师的任职资格进行考核，经考核合格的,发给相应的教师资格证书"⟩⟩
theorem rule_b7c3d480147a_28 (e : Evidence) :
    review check_b7c3d480147a_28 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b7c3d480147a_28.first = .yes ∧ e.happened true check_b7c3d480147a_28.first = desired .must) ∧
      (e.applies false check_b7c3d480147a_28.second = .yes ∧ e.happened false check_b7c3d480147a_28.second = desired .must) :=
  both_iff check_b7c3d480147a_28 e
example : tests check_b7c3d480147a_28 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第三十六条（节选）　学校和教师应当按照国家和自治区确定的教学内容和课程设置开展教学活动，创新教学方法，保证教学要求，提高教学质量。学校应当根据有关规定，结合实际，开设藏语文、国家通用语言文字课程，适时开设外语课程。
两项义务分句核对
-/
def check_b7c3d480147a_36 : Rule :=
  ⟨⟨"学校和教师", .must, "按照国家和自治区确定的教学内容和课程设置开展教学活动，创新教学方法，保证教学要求，提高教学质量"⟩, ⟨"学校", .must, "根据有关规定，结合实际，开设藏语文、国家通用语言文字课程，适时开设外语课程"⟩⟩
theorem rule_b7c3d480147a_36 (e : Evidence) :
    review check_b7c3d480147a_36 e = (.satisfied, .satisfied) ↔
      (e.applies true check_b7c3d480147a_36.first = .yes ∧ e.happened true check_b7c3d480147a_36.first = desired .must) ∧
      (e.applies false check_b7c3d480147a_36.second = .yes ∧ e.happened false check_b7c3d480147a_36.second = desired .must) :=
  both_iff check_b7c3d480147a_36 e
example : tests check_b7c3d480147a_36 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第二十三条（节选）　县级以上各级总工会应当通过多种形式和途径，协助人民政府开展促进就业工作。县级以上各级总工会应当依法为所属工会组织和职工提供法律援助等法律服务；
两项义务分句核对
-/
def check_6b3e1c481ee2_23 : Rule :=
  ⟨⟨"县级以上各级总工会", .must, "通过多种形式和途径，协助人民政府开展促进就业工作"⟩, ⟨"县级以上各级总工会", .must, "依法为所属工会组织和职工提供法律援助等法律服务"⟩⟩
theorem rule_6b3e1c481ee2_23 (e : Evidence) :
    review check_6b3e1c481ee2_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_6b3e1c481ee2_23.first = .yes ∧ e.happened true check_6b3e1c481ee2_23.first = desired .must) ∧
      (e.applies false check_6b3e1c481ee2_23.second = .yes ∧ e.happened false check_6b3e1c481ee2_23.second = desired .must) :=
  both_iff check_6b3e1c481ee2_23 e
example : tests check_6b3e1c481ee2_23 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第四十八条（节选）　美容、美发服务业经营者应当具备相应的技术、设备条件，确保消费者的身体健康和生命安全，并按国家规定或者约定的标准合理收取费用，不得价外加价。
先义务后禁止分句核对
-/
def check_eb986fca3ed3_48 : Rule :=
  ⟨⟨"美容、美发服务业经营者", .must, "具备相应的技术、设备条件，确保消费者的身体健康和生命安全，并按国家规定或者约定的标准合理收取费用"⟩, ⟨"美容、美发服务业经营者", .mustNot, "价外加价"⟩⟩
theorem rule_eb986fca3ed3_48 (e : Evidence) :
    review check_eb986fca3ed3_48 e = (.satisfied, .satisfied) ↔
      (e.applies true check_eb986fca3ed3_48.first = .yes ∧ e.happened true check_eb986fca3ed3_48.first = desired .must) ∧
      (e.applies false check_eb986fca3ed3_48.second = .yes ∧ e.happened false check_eb986fca3ed3_48.second = desired .mustNot) :=
  both_iff check_eb986fca3ed3_48 e
example : tests check_eb986fca3ed3_48 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第十五条（节选）　气象主管机构、水文机构应当掌握降雨、墒情实况，分别预测降雨趋势和河流、湖泊、水库水情趋势，并适时向当地人民政府防汛抗旱指挥机构提供相关的气象信息和水文信息。地勘机构应当对易旱地区抗旱打井提供地下水源信息。
两项义务分句核对
-/
def check_cc96109000b4_15 : Rule :=
  ⟨⟨"气象主管机构、水文机构", .must, "掌握降雨、墒情实况，分别预测降雨趋势和河流、湖泊、水库水情趋势，并适时向当地人民政府防汛抗旱指挥机构提供相关的气象信息和水文信息"⟩, ⟨"地勘机构", .must, "对易旱地区抗旱打井提供地下水源信息"⟩⟩
theorem rule_cc96109000b4_15 (e : Evidence) :
    review check_cc96109000b4_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_cc96109000b4_15.first = .yes ∧ e.happened true check_cc96109000b4_15.first = desired .must) ∧
      (e.applies false check_cc96109000b4_15.second = .yes ∧ e.happened false check_cc96109000b4_15.second = desired .must) :=
  both_iff check_cc96109000b4_15 e
example : tests check_cc96109000b4_15 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
