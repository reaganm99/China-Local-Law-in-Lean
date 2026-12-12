import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第四十五条（节选）　县级以上人民政府应当因地制宜促进农业转移人口进城落户，保障进城落户农民合法土地权益，不得以退出土地承包经营权、宅基地使用权、集体收益分配权等作为农民进城落户的条件；
先义务后禁止分句核对
-/
def check_c42008274b45_45 : Rule :=
  ⟨⟨"县级以上人民政府", .must, "因地制宜促进农业转移人口进城落户，保障进城落户农民合法土地权益"⟩, ⟨"县级以上人民政府", .mustNot, "以退出土地承包经营权、宅基地使用权、集体收益分配权等作为农民进城落户的条件"⟩⟩
theorem rule_c42008274b45_45 (e : Evidence) :
    review check_c42008274b45_45 e = (.satisfied, .satisfied) ↔
      (e.applies true check_c42008274b45_45.first = .yes ∧ e.happened true check_c42008274b45_45.first = desired .must) ∧
      (e.applies false check_c42008274b45_45.second = .yes ∧ e.happened false check_c42008274b45_45.second = desired .mustNot) :=
  both_iff check_c42008274b45_45 e
example : tests check_c42008274b45_45 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第三十三条（节选）　企业工会应当根据经费独立管理的原则，建立工会经费预算、决算和审查监督制度，进行工会经费收支情况定期审查，审查结果向会员大会或者会员代表大会报告。企业工会应当自觉接受企业内部审计和上级工会对工会经费和资产的审计、审查。
两项义务分句核对
-/
def check_7f8c9d6542a0_33 : Rule :=
  ⟨⟨"企业工会", .must, "根据经费独立管理的原则，建立工会经费预算、决算和审查监督制度，进行工会经费收支情况定期审查，审查结果向会员大会或者会员代表大会报告"⟩, ⟨"企业工会", .must, "自觉接受企业内部审计和上级工会对工会经费和资产的审计、审查"⟩⟩
theorem rule_7f8c9d6542a0_33 (e : Evidence) :
    review check_7f8c9d6542a0_33 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7f8c9d6542a0_33.first = .yes ∧ e.happened true check_7f8c9d6542a0_33.first = desired .must) ∧
      (e.applies false check_7f8c9d6542a0_33.second = .yes ∧ e.happened false check_7f8c9d6542a0_33.second = desired .must) :=
  both_iff check_7f8c9d6542a0_33 e
example : tests check_7f8c9d6542a0_33 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《云南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b2d285094159
原文节选
第三条（节选）　不设区的市、市辖区、县、镇人民政府及其派出机关应当指导、支持和帮助居民委员会发展工作，为居民委员会创造必要的工作条件。机关、团体、部队、企业事业组织应当尊重居民委员会依法享有的权利，支持所在地居民委员会的工作。
两项义务分句核对
-/
def check_ec663dc1983d_3 : Rule :=
  ⟨⟨"不设区的市、市辖区、县、镇人民政府及其派出机关", .must, "指导、支持和帮助居民委员会发展工作，为居民委员会创造必要的工作条件"⟩, ⟨"机关、团体、部队、企业事业组织", .must, "尊重居民委员会依法享有的权利，支持所在地居民委员会的工作"⟩⟩
theorem rule_ec663dc1983d_3 (e : Evidence) :
    review check_ec663dc1983d_3 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ec663dc1983d_3.first = .yes ∧ e.happened true check_ec663dc1983d_3.first = desired .must) ∧
      (e.applies false check_ec663dc1983d_3.second = .yes ∧ e.happened false check_ec663dc1983d_3.second = desired .must) :=
  both_iff check_ec663dc1983d_3 e
example : tests check_ec663dc1983d_3 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第六十八条（节选）　省、市、县人民政府有关部门和泸沽湖管理机构应当与四川省同级有关部门和泸沽湖管理机构建立联合执法机制，统一处罚裁量基准，协同开展泸沽湖执法监督检查，完善落实生态环境损害赔偿机制，预防、查处违法行为。省、市、县司法机关应当与四川省同级司法机关协同建立健全泸沽湖流域司法工作协作机制，推进跨行政区域一体化司法协作和多元联动，加强行政执法与刑事司法衔接工作，支持和推动流域生态环境保护公益诉讼，共同预防和惩治破坏流域生态环境的各类违法犯罪行为。
两项义务分句核对
-/
def check_73344a18beca_68 : Rule :=
  ⟨⟨"省、市、县人民政府有关部门和泸沽湖管理机构", .must, "与四川省同级有关部门和泸沽湖管理机构建立联合执法机制，统一处罚裁量基准，协同开展泸沽湖执法监督检查，完善落实生态环境损害赔偿机制，预防、查处违法行为"⟩, ⟨"省、市、县司法机关", .must, "与四川省同级司法机关协同建立健全泸沽湖流域司法工作协作机制，推进跨行政区域一体化司法协作和多元联动，加强行政执法与刑事司法衔接工作，支持和推动流域生态环境保护公益诉讼，共同预防和惩治破坏流域生态环境的各类违法犯罪行为"⟩⟩
theorem rule_73344a18beca_68 (e : Evidence) :
    review check_73344a18beca_68 e = (.satisfied, .satisfied) ↔
      (e.applies true check_73344a18beca_68.first = .yes ∧ e.happened true check_73344a18beca_68.first = desired .must) ∧
      (e.applies false check_73344a18beca_68.second = .yes ∧ e.happened false check_73344a18beca_68.second = desired .must) :=
  both_iff check_73344a18beca_68 e
example : tests check_73344a18beca_68 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《云南省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83423276d
原文节选
第三十四条（节选）　县级以上劳动保障行政部门、人事行政部门应当与同级工会建立劳动、人事法律监督的协作制度。县级以上劳动保障行政部门应当与同级工会和企业方代表建立劳动关系三方协商机制。
两项义务分句核对
-/
def check_64f566872831_34 : Rule :=
  ⟨⟨"县级以上劳动保障行政部门、人事行政部门", .must, "与同级工会建立劳动、人事法律监督的协作制度"⟩, ⟨"县级以上劳动保障行政部门", .must, "与同级工会和企业方代表建立劳动关系三方协商机制"⟩⟩
theorem rule_64f566872831_34 (e : Evidence) :
    review check_64f566872831_34 e = (.satisfied, .satisfied) ↔
      (e.applies true check_64f566872831_34.first = .yes ∧ e.happened true check_64f566872831_34.first = desired .must) ∧
      (e.applies false check_64f566872831_34.second = .yes ∧ e.happened false check_64f566872831_34.second = desired .must) :=
  both_iff check_64f566872831_34 e
example : tests check_64f566872831_34 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第十五条（节选）　教育行政部门、学校应当有针对性地开展未成年学生预防犯罪教育，通过举办讲座、座谈、培训等活动，介绍科学合理的教育方法，指导教职员工、未成年学生的父母或者其他监护人预防未成年人犯罪。学校应当建立健全与未成年学生父母或者其他监护人的联系制度，通过成立家长委员会、家长学校等方式，向未成年人的父母或者其他监护人介绍家庭教育方法和预防未成年人犯罪的相关知识。
两项义务分句核对
-/
def check_ad2cf94bfbcd_15 : Rule :=
  ⟨⟨"教育行政部门、学校", .must, "有针对性地开展未成年学生预防犯罪教育，通过举办讲座、座谈、培训等活动，介绍科学合理的教育方法，指导教职员工、未成年学生的父母或者其他监护人预防未成年人犯罪"⟩, ⟨"学校", .must, "建立健全与未成年学生父母或者其他监护人的联系制度，通过成立家长委员会、家长学校等方式，向未成年人的父母或者其他监护人介绍家庭教育方法和预防未成年人犯罪的相关知识"⟩⟩
theorem rule_ad2cf94bfbcd_15 (e : Evidence) :
    review check_ad2cf94bfbcd_15 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ad2cf94bfbcd_15.first = .yes ∧ e.happened true check_ad2cf94bfbcd_15.first = desired .must) ∧
      (e.applies false check_ad2cf94bfbcd_15.second = .yes ∧ e.happened false check_ad2cf94bfbcd_15.second = desired .must) :=
  both_iff check_ad2cf94bfbcd_15 e
example : tests check_ad2cf94bfbcd_15 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
