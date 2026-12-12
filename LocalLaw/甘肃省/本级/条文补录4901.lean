import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第三十七条（节选）　教师应当具有国家规定的教师资格，享有法律规定的权利，履行法律规定的义务。教师应当为人师表、言行雅正，有理想信念、有道德情操、有扎实学识、有仁爱之心，忠诚于党和人民的教育事业。
两项义务分句核对
-/
def check_94d3dd12bdde_37 : Rule :=
  ⟨⟨"教师", .must, "具有国家规定的教师资格，享有法律规定的权利，履行法律规定的义务"⟩, ⟨"教师", .must, "为人师表、言行雅正，有理想信念、有道德情操、有扎实学识、有仁爱之心，忠诚于党和人民的教育事业"⟩⟩
theorem rule_94d3dd12bdde_37 (e : Evidence) :
    review check_94d3dd12bdde_37 e = (.satisfied, .satisfied) ↔
      (e.applies true check_94d3dd12bdde_37.first = .yes ∧ e.happened true check_94d3dd12bdde_37.first = desired .must) ∧
      (e.applies false check_94d3dd12bdde_37.second = .yes ∧ e.happened false check_94d3dd12bdde_37.second = desired .must) :=
  both_iff check_94d3dd12bdde_37 e
example : tests check_94d3dd12bdde_37 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第三十八条（节选）　教师应当履行教育教学职责，按时完成教育教学计划，不得擅自停课或者改变教育教学计划。
先义务后禁止分句核对
-/
def check_94d3dd12bdde_38 : Rule :=
  ⟨⟨"教师", .must, "履行教育教学职责，按时完成教育教学计划"⟩, ⟨"教师", .mustNot, "擅自停课或者改变教育教学计划"⟩⟩
theorem rule_94d3dd12bdde_38 (e : Evidence) :
    review check_94d3dd12bdde_38 e = (.satisfied, .satisfied) ↔
      (e.applies true check_94d3dd12bdde_38.first = .yes ∧ e.happened true check_94d3dd12bdde_38.first = desired .must) ∧
      (e.applies false check_94d3dd12bdde_38.second = .yes ∧ e.happened false check_94d3dd12bdde_38.second = desired .mustNot) :=
  both_iff check_94d3dd12bdde_38 e
example : tests check_94d3dd12bdde_38 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第三十五条（节选）　有关机关应当在决议规定的期限内，将执行决议的情况向常务委员会报告。有关专门委员会和常务委员会工作机构应当跟踪了解有关机关研究处理审议意见、执行决议的情况。
两项义务分句核对
-/
def check_98e040e8498d_35 : Rule :=
  ⟨⟨"有关机关", .must, "在决议规定的期限内，将执行决议的情况向常务委员会报告"⟩, ⟨"有关专门委员会和常务委员会工作机构", .must, "跟踪了解有关机关研究处理审议意见、执行决议的情况"⟩⟩
theorem rule_98e040e8498d_35 (e : Evidence) :
    review check_98e040e8498d_35 e = (.satisfied, .satisfied) ↔
      (e.applies true check_98e040e8498d_35.first = .yes ∧ e.happened true check_98e040e8498d_35.first = desired .must) ∧
      (e.applies false check_98e040e8498d_35.second = .yes ∧ e.happened false check_98e040e8498d_35.second = desired .must) :=
  both_iff check_98e040e8498d_35 e
example : tests check_98e040e8498d_35 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第四条（节选）　中小企业应当依法经营、诚实守信，遵守法律法规、社会公德和行业规范，不得损害国家利益、社会公共利益和劳动者的合法权益。
先义务后禁止分句核对
-/
def check_8feb23118829_4 : Rule :=
  ⟨⟨"中小企业", .must, "依法经营、诚实守信，遵守法律法规、社会公德和行业规范"⟩, ⟨"中小企业", .mustNot, "损害国家利益、社会公共利益和劳动者的合法权益"⟩⟩
theorem rule_8feb23118829_4 (e : Evidence) :
    review check_8feb23118829_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_8feb23118829_4.first = .yes ∧ e.happened true check_8feb23118829_4.first = desired .must) ∧
      (e.applies false check_8feb23118829_4.second = .yes ∧ e.happened false check_8feb23118829_4.second = desired .mustNot) :=
  both_iff check_8feb23118829_4 e
example : tests check_8feb23118829_4 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第十九条（节选）　幼儿园、学校应当对用餐人员数量、结构和饮食喜好等进行监测、分析和评估，依法择优选择校内餐饮服务提供者或者校外供餐单位，建立健全引进和退出机制以及食堂餐饮节约监督检查、奖惩、考核和责任追究制度。校内餐饮服务提供者或者校外供餐单位应当加强采购、储存和制作加工流程中的科学规范管理，按需供餐、营养配餐，优化供餐方式，提高餐饮满意度。
两项义务分句核对
-/
def check_6576b4bf35c6_19 : Rule :=
  ⟨⟨"幼儿园、学校", .must, "对用餐人员数量、结构和饮食喜好等进行监测、分析和评估，依法择优选择校内餐饮服务提供者或者校外供餐单位，建立健全引进和退出机制以及食堂餐饮节约监督检查、奖惩、考核和责任追究制度"⟩, ⟨"校内餐饮服务提供者或者校外供餐单位", .must, "加强采购、储存和制作加工流程中的科学规范管理，按需供餐、营养配餐，优化供餐方式，提高餐饮满意度"⟩⟩
theorem rule_6576b4bf35c6_19 (e : Evidence) :
    review check_6576b4bf35c6_19 e = (.satisfied, .satisfied) ↔
      (e.applies true check_6576b4bf35c6_19.first = .yes ∧ e.happened true check_6576b4bf35c6_19.first = desired .must) ∧
      (e.applies false check_6576b4bf35c6_19.second = .yes ∧ e.happened false check_6576b4bf35c6_19.second = desired .must) :=
  both_iff check_6576b4bf35c6_19 e
example : tests check_6576b4bf35c6_19 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第十四条（节选）　县级以上人民政府应当依照法律法规和国家有关规定严格控制在沙化土地所在地区批准建设用地，对超过生态承载能力或者可能造成土地沙化、水土流失等破坏生态环境的开发建设项目，不得批准立项。
先义务后禁止分句核对
-/
def check_1355fee6d584_14 : Rule :=
  ⟨⟨"县级以上人民政府", .must, "依照法律法规和国家有关规定严格控制在沙化土地所在地区批准建设用地，对超过生态承载能力或者可能造成土地沙化、水土流失等破坏生态环境的开发建设项目"⟩, ⟨"县级以上人民政府", .mustNot, "批准立项"⟩⟩
theorem rule_1355fee6d584_14 (e : Evidence) :
    review check_1355fee6d584_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1355fee6d584_14.first = .yes ∧ e.happened true check_1355fee6d584_14.first = desired .must) ∧
      (e.applies false check_1355fee6d584_14.second = .yes ∧ e.happened false check_1355fee6d584_14.second = desired .mustNot) :=
  both_iff check_1355fee6d584_14 e
example : tests check_1355fee6d584_14 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第四十二条（节选）　县级以上人民政府住房和城乡建设、交通运输、水利等主管部门及其所属的建设工程质量安全监督机构应当建立完善建设工程质量和建设工程安全生产监督管理体系和管理制度，配备相应的监督人员和装备。省人民政府住房和城乡建设、交通运输、水利等主管部门应当对各自行业内的建设工程质量安全监督机构及其监督人员按照国家和本省有关规定进行考核、管理和业务指导。
两项义务分句核对
-/
def check_40eb5e28222a_42 : Rule :=
  ⟨⟨"县级以上人民政府住房和城乡建设、交通运输、水利等主管部门及其所属的建设工程质量安全监督机构", .must, "建立完善建设工程质量和建设工程安全生产监督管理体系和管理制度，配备相应的监督人员和装备"⟩, ⟨"省人民政府住房和城乡建设、交通运输、水利等主管部门", .must, "对各自行业内的建设工程质量安全监督机构及其监督人员按照国家和本省有关规定进行考核、管理和业务指导"⟩⟩
theorem rule_40eb5e28222a_42 (e : Evidence) :
    review check_40eb5e28222a_42 e = (.satisfied, .satisfied) ↔
      (e.applies true check_40eb5e28222a_42.first = .yes ∧ e.happened true check_40eb5e28222a_42.first = desired .must) ∧
      (e.applies false check_40eb5e28222a_42.second = .yes ∧ e.happened false check_40eb5e28222a_42.second = desired .must) :=
  both_iff check_40eb5e28222a_42 e
example : tests check_40eb5e28222a_42 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第八条（节选）　新闻媒体应当积极宣传文明行为，传播文明理念，监督不文明行为，营造全社会促进文明行为的良好氛围。公民应当支持和积极参与文明行为促进工作，对不文明行为进行劝阻、制止或者举报、投诉。
两项义务分句核对
-/
def check_7b990d1ddba2_8 : Rule :=
  ⟨⟨"新闻媒体", .must, "积极宣传文明行为，传播文明理念，监督不文明行为，营造全社会促进文明行为的良好氛围"⟩, ⟨"公民", .must, "支持和积极参与文明行为促进工作，对不文明行为进行劝阻、制止或者举报、投诉"⟩⟩
theorem rule_7b990d1ddba2_8 (e : Evidence) :
    review check_7b990d1ddba2_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_7b990d1ddba2_8.first = .yes ∧ e.happened true check_7b990d1ddba2_8.first = desired .must) ∧
      (e.applies false check_7b990d1ddba2_8.second = .yes ∧ e.happened false check_7b990d1ddba2_8.second = desired .must) :=
  both_iff check_7b990d1ddba2_8 e
example : tests check_7b990d1ddba2_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第二十九条（节选）　人民法院应当根据有关法律、法规，对受援人缓收、减收或者免收诉讼费用，对法律援助人员复制相关材料等费用予以免收或者减收。公证机构、司法鉴定机构应当根据有关法律、法规，对受援人减收或者免收公证费、鉴定费。
两项义务分句核对
-/
def check_a6b504e9dcdb_29 : Rule :=
  ⟨⟨"人民法院", .must, "根据有关法律、法规，对受援人缓收、减收或者免收诉讼费用，对法律援助人员复制相关材料等费用予以免收或者减收"⟩, ⟨"公证机构、司法鉴定机构", .must, "根据有关法律、法规，对受援人减收或者免收公证费、鉴定费"⟩⟩
theorem rule_a6b504e9dcdb_29 (e : Evidence) :
    review check_a6b504e9dcdb_29 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a6b504e9dcdb_29.first = .yes ∧ e.happened true check_a6b504e9dcdb_29.first = desired .must) ∧
      (e.applies false check_a6b504e9dcdb_29.second = .yes ∧ e.happened false check_a6b504e9dcdb_29.second = desired .must) :=
  both_iff check_a6b504e9dcdb_29 e
example : tests check_a6b504e9dcdb_29 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第三十八条（节选）　网络服务提供者应当加强网络活动中的知识产权保护，建立知识产权保护内部管理制度和侵权投诉快速处理机制，及时采取删除、屏蔽、断开链接、终止交易和服务等必要措施，制止网络用户利用网络服务实施侵权行为或者违法行为，配合有关部门处理知识产权纠纷和查处违法行为，不得对权利人依法维权设置不合理的条件或者障碍。
先义务后禁止分句核对
-/
def check_564b468649c5_38 : Rule :=
  ⟨⟨"网络服务提供者", .must, "加强网络活动中的知识产权保护，建立知识产权保护内部管理制度和侵权投诉快速处理机制，及时采取删除、屏蔽、断开链接、终止交易和服务等必要措施，制止网络用户利用网络服务实施侵权行为或者违法行为，配合有关部门处理知识产权纠纷和查处违法行为"⟩, ⟨"网络服务提供者", .mustNot, "对权利人依法维权设置不合理的条件或者障碍"⟩⟩
theorem rule_564b468649c5_38 (e : Evidence) :
    review check_564b468649c5_38 e = (.satisfied, .satisfied) ↔
      (e.applies true check_564b468649c5_38.first = .yes ∧ e.happened true check_564b468649c5_38.first = desired .must) ∧
      (e.applies false check_564b468649c5_38.second = .yes ∧ e.happened false check_564b468649c5_38.second = desired .mustNot) :=
  both_iff check_564b468649c5_38 e
example : tests check_564b468649c5_38 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第五条（节选）　县级以上人民政府应当将禁毒工作纳入国民经济和社会发展规划，所需经费列入本级财政预算，专款专用，不得截留或者挪用。
先义务后禁止分句核对
-/
def check_1856cfe5cbc9_5 : Rule :=
  ⟨⟨"县级以上人民政府", .must, "将禁毒工作纳入国民经济和社会发展规划，所需经费列入本级财政预算，专款专用"⟩, ⟨"县级以上人民政府", .mustNot, "截留或者挪用"⟩⟩
theorem rule_1856cfe5cbc9_5 (e : Evidence) :
    review check_1856cfe5cbc9_5 e = (.satisfied, .satisfied) ↔
      (e.applies true check_1856cfe5cbc9_5.first = .yes ∧ e.happened true check_1856cfe5cbc9_5.first = desired .must) ∧
      (e.applies false check_1856cfe5cbc9_5.second = .yes ∧ e.happened false check_1856cfe5cbc9_5.second = desired .mustNot) :=
  both_iff check_1856cfe5cbc9_5 e
example : tests check_1856cfe5cbc9_5 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第九条（节选）　行政执法机关和行政执法人员应当文明执法，严格按照有关法律、法规、规章赋予的权限履行职责，不得越权执法或者推诿、放弃法定职责。
先义务后禁止分句核对
-/
def check_36cd3de60d74_9 : Rule :=
  ⟨⟨"行政执法机关和行政执法人员", .must, "文明执法，严格按照有关法律、法规、规章赋予的权限履行职责"⟩, ⟨"行政执法机关和行政执法人员", .mustNot, "越权执法或者推诿、放弃法定职责"⟩⟩
theorem rule_36cd3de60d74_9 (e : Evidence) :
    review check_36cd3de60d74_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_36cd3de60d74_9.first = .yes ∧ e.happened true check_36cd3de60d74_9.first = desired .must) ∧
      (e.applies false check_36cd3de60d74_9.second = .yes ∧ e.happened false check_36cd3de60d74_9.second = desired .mustNot) :=
  both_iff check_36cd3de60d74_9 e
example : tests check_36cd3de60d74_9 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
