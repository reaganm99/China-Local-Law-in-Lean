import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《吉林省中医药发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738c2ca3258b1
原文节选
第三十二条（节选）　鼓励有条件的高等学校开展西医学习中医的学历教育和继续教育，培养高层次中西医结合人才。
政策表述与资格
-/
def check_e13ee705a9d1_32 : Rule := ⟨"", [.encourage], .qualification "有条件的", "高等学校开展西医学习中医的学历教育和继续教育，培养高层次中西医结合人才"⟩
theorem rule_e13ee705a9d1_32 (e : Evidence) (cs : List Claim) :
    review check_e13ee705a9d1_32 e cs = .matchesText ↔ applies check_e13ee705a9d1_32 e cs :=
  matches_iff check_e13ee705a9d1_32 e cs
example : tests check_e13ee705a9d1_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7536aac77706
原文节选
第四十四条（节选）　鼓励乡村企业、新型农业经营主体吸纳高等学校、职业学校毕业生到管理型、技术型岗位就业，并给予政策扶持。
政策表述与事项
-/
def check_445e192f3103_44 : Rule := ⟨"", [.encourage], .none, "乡村企业、新型农业经营主体吸纳高等学校、职业学校毕业生到管理型、技术型岗位就业，并给予政策扶持"⟩
theorem rule_445e192f3103_44 (e : Evidence) (cs : List Claim) :
    review check_445e192f3103_44 e cs = .matchesText ↔ applies check_445e192f3103_44 e cs :=
  matches_iff check_445e192f3103_44 e cs
example : tests check_445e192f3103_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第十八条（节选）　鼓励和支持人力资源服务机构与用人单位培训、招录残疾人，促进残疾人就业。
政策表述与事项
-/
def check_e3d8dc5376ba_18 : Rule := ⟨"", [.encourage, .support], .none, "人力资源服务机构与用人单位培训、招录残疾人，促进残疾人就业"⟩
theorem rule_e3d8dc5376ba_18 (e : Evidence) (cs : List Claim) :
    review check_e3d8dc5376ba_18 e cs = .matchesText ↔ applies check_e3d8dc5376ba_18 e cs :=
  matches_iff check_e3d8dc5376ba_18 e cs
example : tests check_e3d8dc5376ba_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第四十一条（节选）　鼓励、支持单位和个人开发人参文创产品，开展与长白山人参文化有关的文艺创作、举办长白山人参文化交流合作等活动。
政策表述与事项
-/
def check_2e4d9cf7473b_41 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人开发人参文创产品，开展与长白山人参文化有关的文艺创作、举办长白山人参文化交流合作等活动"⟩
theorem rule_2e4d9cf7473b_41 (e : Evidence) (cs : List Claim) :
    review check_2e4d9cf7473b_41 e cs = .matchesText ↔ applies check_2e4d9cf7473b_41 e cs :=
  matches_iff check_2e4d9cf7473b_41 e cs
example : tests check_2e4d9cf7473b_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第八条（节选）　鼓励和支持国家自主创新示范区、国家农业高新技术产业示范区等开展人才发展工作改革先行先试，创造可复制、可推广的经验。
政策表述与事项
-/
def check_50c38a60dc92_8 : Rule := ⟨"", [.encourage, .support], .none, "国家自主创新示范区、国家农业高新技术产业示范区等开展人才发展工作改革先行先试，创造可复制、可推广的经验"⟩
theorem rule_50c38a60dc92_8 (e : Evidence) (cs : List Claim) :
    review check_50c38a60dc92_8 e cs = .matchesText ↔ applies check_50c38a60dc92_8 e cs :=
  matches_iff check_50c38a60dc92_8 e cs
example : tests check_50c38a60dc92_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省人才发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a27048e0663
原文节选
第三十七条（节选）　省人民政府鼓励和引导高等学校、科研机构、企业与各级人民政府签订教育、科技和人才发展合作协议，促进人才合作交流。
政策表述与事项
-/
def check_50c38a60dc92_37 : Rule := ⟨"省人民政府", [.encourage, .guide], .none, "高等学校、科研机构、企业与各级人民政府签订教育、科技和人才发展合作协议，促进人才合作交流"⟩
theorem rule_50c38a60dc92_37 (e : Evidence) (cs : List Claim) :
    review check_50c38a60dc92_37 e cs = .matchesText ↔ applies check_50c38a60dc92_37 e cs :=
  matches_iff check_50c38a60dc92_37 e cs
example : tests check_50c38a60dc92_37 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第十六条（节选）　鼓励各类金融机构根据国家信贷政策，开发适合中小企业特点的信贷产品，增加信贷投入，提高对中小企业的金融服务质量。
政策表述与事项
-/
def check_29f2b5dcb97a_16 : Rule := ⟨"", [.encourage], .none, "各类金融机构根据国家信贷政策，开发适合中小企业特点的信贷产品，增加信贷投入，提高对中小企业的金融服务质量"⟩
theorem rule_29f2b5dcb97a_16 (e : Evidence) (cs : List Claim) :
    review check_29f2b5dcb97a_16 e cs = .matchesText ↔ applies check_29f2b5dcb97a_16 e cs :=
  matches_iff check_29f2b5dcb97a_16 e cs
example : tests check_29f2b5dcb97a_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第二十六条（节选）　鼓励各类创业服务机构为创办小型微型企业提供创业培训与辅导、中介咨询、市场信息、技术转让和项目开发等社会化服务，加强资源共享与合作，为小型微型企业创业提供服务。
政策表述与事项
-/
def check_29f2b5dcb97a_26 : Rule := ⟨"", [.encourage], .none, "各类创业服务机构为创办小型微型企业提供创业培训与辅导、中介咨询、市场信息、技术转让和项目开发等社会化服务，加强资源共享与合作，为小型微型企业创业提供服务"⟩
theorem rule_29f2b5dcb97a_26 (e : Evidence) (cs : List Claim) :
    review check_29f2b5dcb97a_26 e cs = .matchesText ↔ applies check_29f2b5dcb97a_26 e cs :=
  matches_iff check_29f2b5dcb97a_26 e cs
example : tests check_29f2b5dcb97a_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第二十七条（节选）　鼓励中小企业按照市场需求，开展供应链创新，推进技术、产品、管理模式、商业模式等协同创新。
政策表述与事项
-/
def check_29f2b5dcb97a_27 : Rule := ⟨"", [.encourage], .none, "中小企业按照市场需求，开展供应链创新，推进技术、产品、管理模式、商业模式等协同创新"⟩
theorem rule_29f2b5dcb97a_27 (e : Evidence) (cs : List Claim) :
    review check_29f2b5dcb97a_27 e cs = .matchesText ↔ applies check_29f2b5dcb97a_27 e cs :=
  matches_iff check_29f2b5dcb97a_27 e cs
example : tests check_29f2b5dcb97a_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第三十三条（节选）　支持各类创新服务机构为中小企业提供技术信息、研发设计与应用、质量标准、实验试验、检验检测、技术转让、技术培训、知识产权咨询辅导等服务，促进科技成果转化，推动企业技术、产品升级。
政策表述与事项
-/
def check_29f2b5dcb97a_33 : Rule := ⟨"", [.support], .none, "各类创新服务机构为中小企业提供技术信息、研发设计与应用、质量标准、实验试验、检验检测、技术转让、技术培训、知识产权咨询辅导等服务，促进科技成果转化，推动企业技术、产品升级"⟩
theorem rule_29f2b5dcb97a_33 (e : Evidence) (cs : List Claim) :
    review check_29f2b5dcb97a_33 e cs = .matchesText ↔ applies check_29f2b5dcb97a_33 e cs :=
  matches_iff check_29f2b5dcb97a_33 e cs
example : tests check_29f2b5dcb97a_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第三十四条（节选）　引导科研机构、高等学校和大型企业等转化科研成果，创造条件向中小企业开放试验设施，开展技术合作，帮助中小企业研究和开发新产品，培养专业人才。
政策表述与事项
-/
def check_29f2b5dcb97a_34 : Rule := ⟨"", [.guide], .none, "科研机构、高等学校和大型企业等转化科研成果，创造条件向中小企业开放试验设施，开展技术合作，帮助中小企业研究和开发新产品，培养专业人才"⟩
theorem rule_29f2b5dcb97a_34 (e : Evidence) (cs : List Claim) :
    review check_29f2b5dcb97a_34 e cs = .matchesText ↔ applies check_29f2b5dcb97a_34 e cs :=
  matches_iff check_29f2b5dcb97a_34 e cs
example : tests check_29f2b5dcb97a_34 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第三十五条（节选）　鼓励和引导中小企业管理创新，完善法人治理结构，建立现代企业制度。
政策表述与事项
-/
def check_29f2b5dcb97a_35 : Rule := ⟨"", [.encourage, .guide], .none, "中小企业管理创新，完善法人治理结构，建立现代企业制度"⟩
theorem rule_29f2b5dcb97a_35 (e : Evidence) (cs : List Claim) :
    review check_29f2b5dcb97a_35 e cs = .matchesText ↔ applies check_29f2b5dcb97a_35 e cs :=
  matches_iff check_29f2b5dcb97a_35 e cs
example : tests check_29f2b5dcb97a_35 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第十条（节选）　鼓励科技企业实施知识产权战略，对在省内首次生产的发明专利产品，由企业所在地人民政府有关部门择优给予资金扶持。
政策表述与事项
-/
def check_8abb7fa66e9d_10 : Rule := ⟨"", [.encourage], .none, "科技企业实施知识产权战略，对在省内首次生产的发明专利产品，由企业所在地人民政府有关部门择优给予资金扶持"⟩
theorem rule_8abb7fa66e9d_10 (e : Evidence) (cs : List Claim) :
    review check_8abb7fa66e9d_10 e cs = .matchesText ↔ applies check_8abb7fa66e9d_10 e cs :=
  matches_iff check_8abb7fa66e9d_10 e cs
example : tests check_8abb7fa66e9d_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第三十二条（节选）　鼓励政府设立的研究开发机构和高等院校设立本单位技术转移机构，赋予其管理和转化科技成果的权利，并建立高水平、专业化的人员队伍。
政策表述与事项
-/
def check_4624ad00a18e_32 : Rule := ⟨"", [.encourage], .none, "政府设立的研究开发机构和高等院校设立本单位技术转移机构，赋予其管理和转化科技成果的权利，并建立高水平、专业化的人员队伍"⟩
theorem rule_4624ad00a18e_32 (e : Evidence) (cs : List Claim) :
    review check_4624ad00a18e_32 e cs = .matchesText ↔ applies check_4624ad00a18e_32 e cs :=
  matches_iff check_4624ad00a18e_32 e cs
example : tests check_4624ad00a18e_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第三十六条（节选）　支持企业通过股权交易、依法发行股票和债券等直接融资方式，为科技成果转化项目进行融资。
政策表述与事项
-/
def check_4624ad00a18e_36 : Rule := ⟨"", [.support], .none, "企业通过股权交易、依法发行股票和债券等直接融资方式，为科技成果转化项目进行融资"⟩
theorem rule_4624ad00a18e_36 (e : Evidence) (cs : List Claim) :
    review check_4624ad00a18e_36 e cs = .matchesText ↔ applies check_4624ad00a18e_36 e cs :=
  matches_iff check_4624ad00a18e_36 e cs
example : tests check_4624ad00a18e_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第三十七条（节选）　县级以上人民政府鼓励和引导企业、事业单位以及其他组织或者个人参与风险投资，通过设立科技成果转化基金或者风险基金等方式促进科技成果转化。
政策表述与事项
-/
def check_4624ad00a18e_37 : Rule := ⟨"县级以上人民政府", [.encourage, .guide], .none, "企业、事业单位以及其他组织或者个人参与风险投资，通过设立科技成果转化基金或者风险基金等方式促进科技成果转化"⟩
theorem rule_4624ad00a18e_37 (e : Evidence) (cs : List Claim) :
    review check_4624ad00a18e_37 e cs = .matchesText ↔ applies check_4624ad00a18e_37 e cs :=
  matches_iff check_4624ad00a18e_37 e cs
example : tests check_4624ad00a18e_37 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第四十二条（节选）　鼓励企业建立健全科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化。
政策表述与事项
-/
def check_4624ad00a18e_42 : Rule := ⟨"", [.encourage], .none, "企业建立健全科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化"⟩
theorem rule_4624ad00a18e_42 (e : Evidence) (cs : List Claim) :
    review check_4624ad00a18e_42 e cs = .matchesText ↔ applies check_4624ad00a18e_42 e cs :=
  matches_iff check_4624ad00a18e_42 e cs
example : tests check_4624ad00a18e_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第十五条（节选）　鼓励和支持有条件的学校图书馆在法定节假日和寒暑假向社会开放，并与公共图书馆联合开展阅读资源共享服务。
政策表述与资格
-/
def check_e2c4a707c4fe_15 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "学校图书馆在法定节假日和寒暑假向社会开放，并与公共图书馆联合开展阅读资源共享服务"⟩
theorem rule_e2c4a707c4fe_15 (e : Evidence) (cs : List Claim) :
    review check_e2c4a707c4fe_15 e cs = .matchesText ↔ applies check_e2c4a707c4fe_15 e cs :=
  matches_iff check_e2c4a707c4fe_15 e cs
example : tests check_e2c4a707c4fe_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第二十九条（节选）　鼓励和支持少数民族语言文字与汉语言文字出版物互译，出版双语出版物和少数民族语言文字出版物。
政策表述与事项
-/
def check_e2c4a707c4fe_29 : Rule := ⟨"", [.encourage, .support], .none, "少数民族语言文字与汉语言文字出版物互译，出版双语出版物和少数民族语言文字出版物"⟩
theorem rule_e2c4a707c4fe_29 (e : Evidence) (cs : List Claim) :
    review check_e2c4a707c4fe_29 e cs = .matchesText ↔ applies check_e2c4a707c4fe_29 e cs :=
  matches_iff check_e2c4a707c4fe_29 e cs
example : tests check_e2c4a707c4fe_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第六条（节选）　鼓励公路水运工程使用符合质量、安全、环保、节能要求的新材料、新工艺、新设备、新技术，提升公路水运工程质量和安全生产水平。
政策表述与事项
-/
def check_67bb7440d11e_6 : Rule := ⟨"", [.encourage], .none, "公路水运工程使用符合质量、安全、环保、节能要求的新材料、新工艺、新设备、新技术，提升公路水运工程质量和安全生产水平"⟩
theorem rule_67bb7440d11e_6 (e : Evidence) (cs : List Claim) :
    review check_67bb7440d11e_6 e cs = .matchesText ↔ applies check_67bb7440d11e_6 e cs :=
  matches_iff check_67bb7440d11e_6 e cs
example : tests check_67bb7440d11e_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第十条（节选）　鼓励老年人组织、慈善组织、志愿服务组织等社会组织，发挥各自优势积极参与养老服务工作。
政策表述与事项
-/
def check_7b8e5a0b6768_10 : Rule := ⟨"", [.encourage], .none, "老年人组织、慈善组织、志愿服务组织等社会组织，发挥各自优势积极参与养老服务工作"⟩
theorem rule_7b8e5a0b6768_10 (e : Evidence) (cs : List Claim) :
    review check_7b8e5a0b6768_10 e cs = .matchesText ↔ applies check_7b8e5a0b6768_10 e cs :=
  matches_iff check_7b8e5a0b6768_10 e cs
example : tests check_7b8e5a0b6768_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第四十八条（节选）　支持商业保险机构发展与长期护理保险相衔接的商业护理保险，参与长期护理保险经办服务。
政策表述与事项
-/
def check_7b8e5a0b6768_48 : Rule := ⟨"", [.support], .none, "商业保险机构发展与长期护理保险相衔接的商业护理保险，参与长期护理保险经办服务"⟩
theorem rule_7b8e5a0b6768_48 (e : Evidence) (cs : List Claim) :
    review check_7b8e5a0b6768_48 e cs = .matchesText ↔ applies check_7b8e5a0b6768_48 e cs :=
  matches_iff check_7b8e5a0b6768_48 e cs
example : tests check_7b8e5a0b6768_48 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第六十条（节选）　鼓励和支持开展养老志愿服务活动，发展社会普通志愿者和专业志愿者相结合的志愿者队伍；
政策表述与事项
-/
def check_7b8e5a0b6768_60 : Rule := ⟨"", [.encourage, .support], .none, "开展养老志愿服务活动，发展社会普通志愿者和专业志愿者相结合的志愿者队伍"⟩
theorem rule_7b8e5a0b6768_60 (e : Evidence) (cs : List Claim) :
    review check_7b8e5a0b6768_60 e cs = .matchesText ↔ applies check_7b8e5a0b6768_60 e cs :=
  matches_iff check_7b8e5a0b6768_60 e cs
example : tests check_7b8e5a0b6768_60 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第二十六条（节选）　鼓励不同类型的高等院校和职业学校以及科研单位为贫困地区定向培养人才，组建扶贫志愿者队伍，组织科教人员到贫困地区开展服务。
政策表述与事项
-/
def check_60469e0e59da_26 : Rule := ⟨"", [.encourage], .none, "不同类型的高等院校和职业学校以及科研单位为贫困地区定向培养人才，组建扶贫志愿者队伍，组织科教人员到贫困地区开展服务"⟩
theorem rule_60469e0e59da_26 (e : Evidence) (cs : List Claim) :
    review check_60469e0e59da_26 e cs = .matchesText ↔ applies check_60469e0e59da_26 e cs :=
  matches_iff check_60469e0e59da_26 e cs
example : tests check_60469e0e59da_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第二十七条（节选）　鼓励和支持企业和个人通过投资兴业、招工就业、捐资助贫、捐资助学、技能培训等形式，参与村企共建、结对帮扶等扶贫活动，在资金、项目、人才、技术等方面对贫困地区给予帮扶。
政策表述与事项
-/
def check_60469e0e59da_27 : Rule := ⟨"", [.encourage, .support], .none, "企业和个人通过投资兴业、招工就业、捐资助贫、捐资助学、技能培训等形式，参与村企共建、结对帮扶等扶贫活动，在资金、项目、人才、技术等方面对贫困地区给予帮扶"⟩
theorem rule_60469e0e59da_27 (e : Evidence) (cs : List Claim) :
    review check_60469e0e59da_27 e cs = .matchesText ↔ applies check_60469e0e59da_27 e cs :=
  matches_iff check_60469e0e59da_27 e cs
example : tests check_60469e0e59da_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第四条（节选）　鼓励单位和个人多层次、多渠道、多种形式兴办农村水利事业，实行谁投资、谁受益的原则，国家保护其合法权益。
政策表述与事项
-/
def check_0499cfb75e65_4 : Rule := ⟨"", [.encourage], .none, "单位和个人多层次、多渠道、多种形式兴办农村水利事业，实行谁投资、谁受益的原则，国家保护其合法权益"⟩
theorem rule_0499cfb75e65_4 (e : Evidence) (cs : List Claim) :
    review check_0499cfb75e65_4 e cs = .matchesText ↔ applies check_0499cfb75e65_4 e cs :=
  matches_iff check_0499cfb75e65_4 e cs
example : tests check_0499cfb75e65_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第四十条（节选）　鼓励和支持保险机构开发农业保险产品，在农产品生产、加工、储藏、运输、销售和农业机械作业等环节，为农民专业合作社提供保险服务。
政策表述与事项
-/
def check_9b3e29d2d188_40 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发农业保险产品，在农产品生产、加工、储藏、运输、销售和农业机械作业等环节，为农民专业合作社提供保险服务"⟩
theorem rule_9b3e29d2d188_40 (e : Evidence) (cs : List Claim) :
    review check_9b3e29d2d188_40 e cs = .matchesText ↔ applies check_9b3e29d2d188_40 e cs :=
  matches_iff check_9b3e29d2d188_40 e cs
example : tests check_9b3e29d2d188_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第十五条（节选）　鼓励和支持社会力量发挥资源优势，依法设立主题突出、特色鲜明的博物馆。
政策表述与事项
-/
def check_c585ace03d55_15 : Rule := ⟨"", [.encourage, .support], .none, "社会力量发挥资源优势，依法设立主题突出、特色鲜明的博物馆"⟩
theorem rule_c585ace03d55_15 (e : Evidence) (cs : List Claim) :
    review check_c585ace03d55_15 e cs = .matchesText ↔ applies check_c585ace03d55_15 e cs :=
  matches_iff check_c585ace03d55_15 e cs
example : tests check_c585ace03d55_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第三十五条（节选）　鼓励支持组建博物馆联盟，以博物馆联盟为平台，开展学术研讨、人才培训、展览交流、研学合作、信息资源共享共建等活动，促进博物馆共同发展。
政策表述与事项
-/
def check_c585ace03d55_35 : Rule := ⟨"", [.encourage, .support], .none, "组建博物馆联盟，以博物馆联盟为平台，开展学术研讨、人才培训、展览交流、研学合作、信息资源共享共建等活动，促进博物馆共同发展"⟩
theorem rule_c585ace03d55_35 (e : Evidence) (cs : List Claim) :
    review check_c585ace03d55_35 e cs = .matchesText ↔ applies check_c585ace03d55_35 e cs :=
  matches_iff check_c585ace03d55_35 e cs
example : tests check_c585ace03d55_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第四十条（节选）　鼓励博物馆通过多媒体导览、电子讲解、互动展示、设立数字博物馆等方式，丰富藏品展示手段，提高智能化服务水平，推出沉浸式文旅新产品新场景，增强观众参观体验。
政策表述与事项
-/
def check_c585ace03d55_40 : Rule := ⟨"", [.encourage], .none, "博物馆通过多媒体导览、电子讲解、互动展示、设立数字博物馆等方式，丰富藏品展示手段，提高智能化服务水平，推出沉浸式文旅新产品新场景，增强观众参观体验"⟩
theorem rule_c585ace03d55_40 (e : Evidence) (cs : List Claim) :
    review check_c585ace03d55_40 e cs = .matchesText ↔ applies check_c585ace03d55_40 e cs :=
  matches_iff check_c585ace03d55_40 e cs
example : tests check_c585ace03d55_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第四十三条（节选）　鼓励博物馆之间开展馆际交流活动，通过联合办展、交流展览、巡回展览等方式，加强馆际资源整合，提升服务质量和陈列展览水平。
政策表述与事项
-/
def check_c585ace03d55_43 : Rule := ⟨"", [.encourage], .none, "博物馆之间开展馆际交流活动，通过联合办展、交流展览、巡回展览等方式，加强馆际资源整合，提升服务质量和陈列展览水平"⟩
theorem rule_c585ace03d55_43 (e : Evidence) (cs : List Claim) :
    review check_c585ace03d55_43 e cs = .matchesText ↔ applies check_c585ace03d55_43 e cs :=
  matches_iff check_c585ace03d55_43 e cs
example : tests check_c585ace03d55_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第四十七条（节选）　鼓励和引导社会资本投入博物馆文化创意产品开发，形成多渠道投入机制。
政策表述与事项
-/
def check_c585ace03d55_47 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本投入博物馆文化创意产品开发，形成多渠道投入机制"⟩
theorem rule_c585ace03d55_47 (e : Evidence) (cs : List Claim) :
    review check_c585ace03d55_47 e cs = .matchesText ↔ applies check_c585ace03d55_47 e cs :=
  matches_iff check_c585ace03d55_47 e cs
example : tests check_c585ace03d55_47 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第四十九条（节选）　鼓励博物馆运用云计算、大数据、人工智能等现代信息技术，开展藏品管理、社会教育和服务活动。
政策表述与事项
-/
def check_c585ace03d55_49 : Rule := ⟨"", [.encourage], .none, "博物馆运用云计算、大数据、人工智能等现代信息技术，开展藏品管理、社会教育和服务活动"⟩
theorem rule_c585ace03d55_49 (e : Evidence) (cs : List Claim) :
    review check_c585ace03d55_49 e cs = .matchesText ↔ applies check_c585ace03d55_49 e cs :=
  matches_iff check_c585ace03d55_49 e cs
example : tests check_c585ace03d55_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc71cb38b018f
原文节选
第二十七条（节选）　鼓励和支持产生、收集、贮存、运输、利用、处置危险废物的单位，按照国家和省有关规定投保环境污染责任保险。
政策表述与事项
-/
def check_d09ea93f6dae_27 : Rule := ⟨"", [.encourage, .support], .none, "产生、收集、贮存、运输、利用、处置危险废物的单位，按照国家和省有关规定投保环境污染责任保险"⟩
theorem rule_d09ea93f6dae_27 (e : Evidence) (cs : List Claim) :
    review check_d09ea93f6dae_27 e cs = .matchesText ↔ applies check_d09ea93f6dae_27 e cs :=
  matches_iff check_d09ea93f6dae_27 e cs
example : tests check_d09ea93f6dae_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第四十条（节选）　支持开展历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑的科学研究，利用现代化数字技术和数据资源，丰富历史文化资源展示传播方式。
政策表述与事项
-/
def check_cb72b751a051_40 : Rule := ⟨"", [.support], .none, "开展历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑的科学研究，利用现代化数字技术和数据资源，丰富历史文化资源展示传播方式"⟩
theorem rule_cb72b751a051_40 (e : Evidence) (cs : List Claim) :
    review check_cb72b751a051_40 e cs = .matchesText ↔ applies check_cb72b751a051_40 e cs :=
  matches_iff check_cb72b751a051_40 e cs
example : tests check_cb72b751a051_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第四十三条（节选）　鼓励历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑的原住居民在原址居住，从事与当地特色产业相关的生产经营活动，促进其原有形态和相关生活方式的延续传承。
政策表述与事项
-/
def check_cb72b751a051_43 : Rule := ⟨"", [.encourage], .none, "历史文化名城、名镇、名村以及历史文化街区、历史地段、历史建筑的原住居民在原址居住，从事与当地特色产业相关的生产经营活动，促进其原有形态和相关生活方式的延续传承"⟩
theorem rule_cb72b751a051_43 (e : Evidence) (cs : List Claim) :
    review check_cb72b751a051_43 e cs = .matchesText ↔ applies check_cb72b751a051_43 e cs :=
  matches_iff check_cb72b751a051_43 e cs
example : tests check_cb72b751a051_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第四十四条（节选）　鼓励和支持有条件的高等学校、职业学校开设本土历史文化特色和建筑建造技艺相关课程，推进相关学科专业建设。
政策表述与资格
-/
def check_cb72b751a051_44 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "高等学校、职业学校开设本土历史文化特色和建筑建造技艺相关课程，推进相关学科专业建设"⟩
theorem rule_cb72b751a051_44 (e : Evidence) (cs : List Claim) :
    review check_cb72b751a051_44 e cs = .matchesText ↔ applies check_cb72b751a051_44 e cs :=
  matches_iff check_cb72b751a051_44 e cs
example : tests check_cb72b751a051_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第二十五条（节选）　鼓励结合古村落、古民居、古建筑等历史文化遗产保护以及传统节庆、民族风俗，按照有关规定开展古树名木的科普、宣教、研学、文艺创作等活动。
政策表述与事项
-/
def check_0a1b5ce57a17_25 : Rule := ⟨"", [.encourage], .none, "结合古村落、古民居、古建筑等历史文化遗产保护以及传统节庆、民族风俗，按照有关规定开展古树名木的科普、宣教、研学、文艺创作等活动"⟩
theorem rule_0a1b5ce57a17_25 (e : Evidence) (cs : List Claim) :
    review check_0a1b5ce57a17_25 e cs = .matchesText ↔ applies check_0a1b5ce57a17_25 e cs :=
  matches_iff check_0a1b5ce57a17_25 e cs
example : tests check_0a1b5ce57a17_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eab1f4c04078
原文节选
第二十六条（节选）　鼓励合理利用古树名木的景观价值和观赏特性，结合长白山、松花江等自然景观以及乡村旅游、红色旅游资源，提供特色旅游线路和产品，促进古树名木资源与生态旅游融合发展。
政策表述与事项
-/
def check_0a1b5ce57a17_26 : Rule := ⟨"", [.encourage], .none, "合理利用古树名木的景观价值和观赏特性，结合长白山、松花江等自然景观以及乡村旅游、红色旅游资源，提供特色旅游线路和产品，促进古树名木资源与生态旅游融合发展"⟩
theorem rule_0a1b5ce57a17_26 (e : Evidence) (cs : List Claim) :
    review check_0a1b5ce57a17_26 e cs = .matchesText ↔ applies check_0a1b5ce57a17_26 e cs :=
  matches_iff check_0a1b5ce57a17_26 e cs
example : tests check_0a1b5ce57a17_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第二十二条（节选）　鼓励和支持哲学社会科学工作者通过咨询、解读宣讲、编撰普及读物等方式，积极参与哲学社会科学普及和有关志愿服务活动。
政策表述与事项
-/
def check_1496b6826732_22 : Rule := ⟨"", [.encourage, .support], .none, "哲学社会科学工作者通过咨询、解读宣讲、编撰普及读物等方式，积极参与哲学社会科学普及和有关志愿服务活动"⟩
theorem rule_1496b6826732_22 (e : Evidence) (cs : List Claim) :
    review check_1496b6826732_22 e cs = .matchesText ↔ applies check_1496b6826732_22 e cs :=
  matches_iff check_1496b6826732_22 e cs
example : tests check_1496b6826732_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第七条（节选）　鼓励国内外经济组织或者个人投资建设供热设施，兴办热经营企业，推广先进的供热技术和科学方法，提高供热服务质量。
政策表述与事项
-/
def check_1e8b5130c80e_7 : Rule := ⟨"", [.encourage], .none, "国内外经济组织或者个人投资建设供热设施，兴办热经营企业，推广先进的供热技术和科学方法，提高供热服务质量"⟩
theorem rule_1e8b5130c80e_7 (e : Evidence) (cs : List Claim) :
    review check_1e8b5130c80e_7 e cs = .matchesText ↔ applies check_1e8b5130c80e_7 e cs :=
  matches_iff check_1e8b5130c80e_7 e cs
example : tests check_1e8b5130c80e_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941f606ac60317
原文节选
第四十三条（节选）　鼓励出租汽车经营者采取预约服务、统一调度等方式提供出租汽车服务，减少车辆空驶，提高里程利用率。
政策表述与事项
-/
def check_4f7b9d5e80c3_43 : Rule := ⟨"", [.encourage], .none, "出租汽车经营者采取预约服务、统一调度等方式提供出租汽车服务，减少车辆空驶，提高里程利用率"⟩
theorem rule_4f7b9d5e80c3_43 (e : Evidence) (cs : List Claim) :
    review check_4f7b9d5e80c3_43 e cs = .matchesText ↔ applies check_4f7b9d5e80c3_43 e cs :=
  matches_iff check_4f7b9d5e80c3_43 e cs
example : tests check_4f7b9d5e80c3_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第二十九条（节选）　鼓励发展生态农业，控制农业面源污染，保障饮用水水源安全。
政策表述与事项
-/
def check_38d11e89674b_29 : Rule := ⟨"", [.encourage], .none, "发展生态农业，控制农业面源污染，保障饮用水水源安全"⟩
theorem rule_38d11e89674b_29 (e : Evidence) (cs : List Claim) :
    review check_38d11e89674b_29 e cs = .matchesText ↔ applies check_38d11e89674b_29 e cs :=
  matches_iff check_38d11e89674b_29 e cs
example : tests check_38d11e89674b_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第二十三条（节选）　鼓励和引导当事人选择成本较低、对抗性较弱、快捷高效的纠纷化解途径，实现其权利救济。
政策表述与事项
-/
def check_7e9aa5386f95_23 : Rule := ⟨"", [.encourage, .guide], .none, "当事人选择成本较低、对抗性较弱、快捷高效的纠纷化解途径，实现其权利救济"⟩
theorem rule_7e9aa5386f95_23 (e : Evidence) (cs : List Claim) :
    review check_7e9aa5386f95_23 e cs = .matchesText ↔ applies check_7e9aa5386f95_23 e cs :=
  matches_iff check_7e9aa5386f95_23 e cs
example : tests check_7e9aa5386f95_23 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第二十四条（节选）　鼓励和引导当事人就纠纷先行和解、调解，不宜进行和解、调解或者和解、调解不成的，依法通过仲裁、行政裁决、行政复议、诉讼等途径化解纠纷。
政策表述与事项
-/
def check_7e9aa5386f95_24 : Rule := ⟨"", [.encourage, .guide], .none, "当事人就纠纷先行和解、调解，不宜进行和解、调解或者和解、调解不成的，依法通过仲裁、行政裁决、行政复议、诉讼等途径化解纠纷"⟩
theorem rule_7e9aa5386f95_24 (e : Evidence) (cs : List Claim) :
    review check_7e9aa5386f95_24 e cs = .matchesText ↔ applies check_7e9aa5386f95_24 e cs :=
  matches_iff check_7e9aa5386f95_24 e cs
example : tests check_7e9aa5386f95_24 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第三十九条（节选）　鼓励有开发能力的企业进行企业数据开发，促进企业数据资源化利用。
政策表述与事项
-/
def check_d64efb7df639_39 : Rule := ⟨"", [.encourage], .none, "有开发能力的企业进行企业数据开发，促进企业数据资源化利用"⟩
theorem rule_d64efb7df639_39 (e : Evidence) (cs : List Claim) :
    review check_d64efb7df639_39 e cs = .matchesText ↔ applies check_d64efb7df639_39 e cs :=
  matches_iff check_d64efb7df639_39 e cs
example : tests check_d64efb7df639_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第四十七条（节选）　鼓励平台企业针对不同的产业特征，深入挖掘需求场景，充分利用大数据、云计算、人工智能等数字化技术并嵌入应用场景，连接供应链上下游企业，带动产业数字化转型。
政策表述与事项
-/
def check_d64efb7df639_47 : Rule := ⟨"", [.encourage], .none, "平台企业针对不同的产业特征，深入挖掘需求场景，充分利用大数据、云计算、人工智能等数字化技术并嵌入应用场景，连接供应链上下游企业，带动产业数字化转型"⟩
theorem rule_d64efb7df639_47 (e : Evidence) (cs : List Claim) :
    review check_d64efb7df639_47 e cs = .matchesText ↔ applies check_d64efb7df639_47 e cs :=
  matches_iff check_d64efb7df639_47 e cs
example : tests check_d64efb7df639_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第十一条（节选）　鼓励和支持档案科学研究和技术创新，促进科技成果和物联网、区块链、大数据、云计算、人工智能等信息技术在档案收集、整理、保护、利用、信息化建设等方面的转化或者应用，推动档案工作数字转型和数智技术赋能。
政策表述与事项
-/
def check_beb67fa0e75a_11 : Rule := ⟨"", [.encourage, .support], .none, "档案科学研究和技术创新，促进科技成果和物联网、区块链、大数据、云计算、人工智能等信息技术在档案收集、整理、保护、利用、信息化建设等方面的转化或者应用，推动档案工作数字转型和数智技术赋能"⟩
theorem rule_beb67fa0e75a_11 (e : Evidence) (cs : List Claim) :
    review check_beb67fa0e75a_11 e cs = .matchesText ↔ applies check_beb67fa0e75a_11 e cs :=
  matches_iff check_beb67fa0e75a_11 e cs
example : tests check_beb67fa0e75a_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第十五条（节选）　鼓励各地结合实际推行工程总承包、培育全过程工程咨询，完善工程建设组织模式。
政策表述与事项
-/
def check_251b2e9bf458_15 : Rule := ⟨"", [.encourage], .none, "各地结合实际推行工程总承包、培育全过程工程咨询，完善工程建设组织模式"⟩
theorem rule_251b2e9bf458_15 (e : Evidence) (cs : List Claim) :
    review check_251b2e9bf458_15 e cs = .matchesText ↔ applies check_251b2e9bf458_15 e cs :=
  matches_iff check_251b2e9bf458_15 e cs
example : tests check_251b2e9bf458_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第二十二条（节选）　鼓励具备条件的建设工程项目，采用绿色建筑设计标准。
政策表述与资格
-/
def check_35b941641280_22 : Rule := ⟨"", [.encourage], .qualification "具备条件的", "建设工程项目，采用绿色建筑设计标准"⟩
theorem rule_35b941641280_22 (e : Evidence) (cs : List Claim) :
    review check_35b941641280_22 e cs = .matchesText ↔ applies check_35b941641280_22 e cs :=
  matches_iff check_35b941641280_22 e cs
example : tests check_35b941641280_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第十六条（节选）　鼓励符合志愿服务组织章程规定条件的个人向志愿服务组织注册，从事有组织的志愿服务活动。
政策表述与事项
-/
def check_00447b73b3b8_16 : Rule := ⟨"", [.encourage], .none, "符合志愿服务组织章程规定条件的个人向志愿服务组织注册，从事有组织的志愿服务活动"⟩
theorem rule_00447b73b3b8_16 (e : Evidence) (cs : List Claim) :
    review check_00447b73b3b8_16 e cs = .matchesText ↔ applies check_00447b73b3b8_16 e cs :=
  matches_iff check_00447b73b3b8_16 e cs
example : tests check_00447b73b3b8_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第三十条（节选）　鼓励志愿服务组织或者志愿服务活动组织者根据实际情况，为志愿者办理相应的保险。
政策表述与事项
-/
def check_00447b73b3b8_30 : Rule := ⟨"", [.encourage], .none, "志愿服务组织或者志愿服务活动组织者根据实际情况，为志愿者办理相应的保险"⟩
theorem rule_00447b73b3b8_30 (e : Evidence) (cs : List Claim) :
    review check_00447b73b3b8_30 e cs = .matchesText ↔ applies check_00447b73b3b8_30 e cs :=
  matches_iff check_00447b73b3b8_30 e cs
example : tests check_00447b73b3b8_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第七条（节选）　鼓励和支持已经设立的基金会、社会团体、社会服务机构等非营利性组织，向办理其登记的民政部门申请认定为慈善组织。
政策表述与事项
-/
def check_5fa4f7e55716_7 : Rule := ⟨"", [.encourage, .support], .none, "已经设立的基金会、社会团体、社会服务机构等非营利性组织，向办理其登记的民政部门申请认定为慈善组织"⟩
theorem rule_5fa4f7e55716_7 (e : Evidence) (cs : List Claim) :
    review check_5fa4f7e55716_7 e cs = .matchesText ↔ applies check_5fa4f7e55716_7 e cs :=
  matches_iff check_5fa4f7e55716_7 e cs
example : tests check_5fa4f7e55716_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第四十一条（节选）　鼓励机关、社会团体、企业事业单位和其他社会组织按照有关规定对慈善志愿服务进行激励褒奖，增强慈善志愿者的成就感和荣誉感。
政策表述与事项
-/
def check_5fa4f7e55716_41 : Rule := ⟨"", [.encourage], .none, "机关、社会团体、企业事业单位和其他社会组织按照有关规定对慈善志愿服务进行激励褒奖，增强慈善志愿者的成就感和荣誉感"⟩
theorem rule_5fa4f7e55716_41 (e : Evidence) (cs : List Claim) :
    review check_5fa4f7e55716_41 e cs = .matchesText ↔ applies check_5fa4f7e55716_41 e cs :=
  matches_iff check_5fa4f7e55716_41 e cs
example : tests check_5fa4f7e55716_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019174183dae617c
原文节选
第四十七条（节选）　鼓励对在慈善事业发展中贡献突出、社会影响较大的自然人、法人、非法人组织、慈善项目和慈善信托等，开展多种形式的慈善奖励活动。
政策表述与事项
-/
def check_5fa4f7e55716_47 : Rule := ⟨"", [.encourage], .none, "对在慈善事业发展中贡献突出、社会影响较大的自然人、法人、非法人组织、慈善项目和慈善信托等，开展多种形式的慈善奖励活动"⟩
theorem rule_5fa4f7e55716_47 (e : Evidence) (cs : List Claim) :
    review check_5fa4f7e55716_47 e cs = .matchesText ↔ applies check_5fa4f7e55716_47 e cs :=
  matches_iff check_5fa4f7e55716_47 e cs
example : tests check_5fa4f7e55716_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第十六条（节选）　鼓励、支持科研机构、高等院校、科技人员和社会力量通过多种形式，创办各类技术交易服务机构。
政策表述与事项
-/
def check_aa89eb196cb2_16 : Rule := ⟨"", [.encourage, .support], .none, "科研机构、高等院校、科技人员和社会力量通过多种形式，创办各类技术交易服务机构"⟩
theorem rule_aa89eb196cb2_16 (e : Evidence) (cs : List Claim) :
    review check_aa89eb196cb2_16 e cs = .matchesText ↔ applies check_aa89eb196cb2_16 e cs :=
  matches_iff check_aa89eb196cb2_16 e cs
example : tests check_aa89eb196cb2_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第十七条（节选）　鼓励技术经纪人依法开展业务活动，并保护技术经纪人的合法权益。
政策表述与事项
-/
def check_aa89eb196cb2_17 : Rule := ⟨"", [.encourage], .none, "技术经纪人依法开展业务活动，并保护技术经纪人的合法权益"⟩
theorem rule_aa89eb196cb2_17 (e : Evidence) (cs : List Claim) :
    review check_aa89eb196cb2_17 e cs = .matchesText ↔ applies check_aa89eb196cb2_17 e cs :=
  matches_iff check_aa89eb196cb2_17 e cs
example : tests check_aa89eb196cb2_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第三十六条（节选）　鼓励旅游经营者依托本省工业、农业、商业、体育、科技、文化、教育和卫生等社会资源开发旅游产品，促进旅游业与相关产业融合发展。
政策表述与事项
-/
def check_919056f00d1e_36 : Rule := ⟨"", [.encourage], .none, "旅游经营者依托本省工业、农业、商业、体育、科技、文化、教育和卫生等社会资源开发旅游产品，促进旅游业与相关产业融合发展"⟩
theorem rule_919056f00d1e_36 (e : Evidence) (cs : List Claim) :
    review check_919056f00d1e_36 e cs = .matchesText ↔ applies check_919056f00d1e_36 e cs :=
  matches_iff check_919056f00d1e_36 e cs
example : tests check_919056f00d1e_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第四十八条（节选）　支持旅行社参与政府采购和服务外包，接受国家机关、企事业单位和社会团体的委托，为有关公务活动提供交通、住宿、餐饮、会议、展览等服务。
政策表述与事项
-/
def check_919056f00d1e_48 : Rule := ⟨"", [.support], .none, "旅行社参与政府采购和服务外包，接受国家机关、企事业单位和社会团体的委托，为有关公务活动提供交通、住宿、餐饮、会议、展览等服务"⟩
theorem rule_919056f00d1e_48 (e : Evidence) (cs : List Claim) :
    review check_919056f00d1e_48 e cs = .matchesText ↔ applies check_919056f00d1e_48 e cs :=
  matches_iff check_919056f00d1e_48 e cs
example : tests check_919056f00d1e_48 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第四条（节选）　鼓励和支持无线电新技术的开发与应用，加强无线电产业发展服务体系建设，保障和促进全省经济社会发展。
政策表述与事项
-/
def check_f7d5f7ad694b_4 : Rule := ⟨"", [.encourage, .support], .none, "无线电新技术的开发与应用，加强无线电产业发展服务体系建设，保障和促进全省经济社会发展"⟩
theorem rule_f7d5f7ad694b_4 (e : Evidence) (cs : List Claim) :
    review check_f7d5f7ad694b_4 e cs = .matchesText ↔ applies check_f7d5f7ad694b_4 e cs :=
  matches_iff check_f7d5f7ad694b_4 e cs
example : tests check_f7d5f7ad694b_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第三十四条（节选）　鼓励通过网络销售商品或者提供服务的企业，在商品、服务信息页面的显著位置标示其执行的标准编号和名称；
政策表述与事项
-/
def check_ba6f621dd53e_34 : Rule := ⟨"", [.encourage], .none, "通过网络销售商品或者提供服务的企业，在商品、服务信息页面的显著位置标示其执行的标准编号和名称"⟩
theorem rule_ba6f621dd53e_34 (e : Evidence) (cs : List Claim) :
    review check_ba6f621dd53e_34 e cs = .matchesText ↔ applies check_ba6f621dd53e_34 e cs :=
  matches_iff check_ba6f621dd53e_34 e cs
example : tests check_ba6f621dd53e_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第三十六条（节选）　鼓励单位和个人在使用地方标准的过程中，向标准化主管部门或者有关部门提出意见和建议。
政策表述与事项
-/
def check_ba6f621dd53e_36 : Rule := ⟨"", [.encourage], .none, "单位和个人在使用地方标准的过程中，向标准化主管部门或者有关部门提出意见和建议"⟩
theorem rule_ba6f621dd53e_36 (e : Evidence) (cs : List Claim) :
    review check_ba6f621dd53e_36 e cs = .matchesText ↔ applies check_ba6f621dd53e_36 e cs :=
  matches_iff check_ba6f621dd53e_36 e cs
example : tests check_ba6f621dd53e_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第三十四条（节选）　鼓励和支持志愿者和志愿服务组织，在文化惠民、心理疏导、慰问救助等各类志愿服务活动中促进各族群众交流合作和友爱互助，增进各民族之间的感情友谊。
政策表述与事项
-/
def check_a981f432ac65_34 : Rule := ⟨"", [.encourage, .support], .none, "志愿者和志愿服务组织，在文化惠民、心理疏导、慰问救助等各类志愿服务活动中促进各族群众交流合作和友爱互助，增进各民族之间的感情友谊"⟩
theorem rule_a981f432ac65_34 (e : Evidence) (cs : List Claim) :
    review check_a981f432ac65_34 e cs = .matchesText ↔ applies check_a981f432ac65_34 e cs :=
  matches_iff check_a981f432ac65_34 e cs
example : tests check_a981f432ac65_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第二十三条（节选）　鼓励和支持保险机构开发适应不同行业、不同规模民营经济组织特点的保险产品，依法依规推广信用保险、贷款保证保险和科技保险等，优化融资性信保业务服务。
政策表述与事项
-/
def check_18a634f3a76b_23 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发适应不同行业、不同规模民营经济组织特点的保险产品，依法依规推广信用保险、贷款保证保险和科技保险等，优化融资性信保业务服务"⟩
theorem rule_18a634f3a76b_23 (e : Evidence) (cs : List Claim) :
    review check_18a634f3a76b_23 e cs = .matchesText ↔ applies check_18a634f3a76b_23 e cs :=
  matches_iff check_18a634f3a76b_23 e cs
example : tests check_18a634f3a76b_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第三十五条（节选）　鼓励民营经济组织积极培养使用知识型、技能型、创新型人才，在关键岗位、关键工序培养使用高技能人才，推动产业工人队伍建设。
政策表述与事项
-/
def check_18a634f3a76b_35 : Rule := ⟨"", [.encourage], .none, "民营经济组织积极培养使用知识型、技能型、创新型人才，在关键岗位、关键工序培养使用高技能人才，推动产业工人队伍建设"⟩
theorem rule_18a634f3a76b_35 (e : Evidence) (cs : List Claim) :
    review check_18a634f3a76b_35 e cs = .matchesText ↔ applies check_18a634f3a76b_35 e cs :=
  matches_iff check_18a634f3a76b_35 e cs
example : tests check_18a634f3a76b_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第十八条（节选）　鼓励建立气象信息服务行业组织，对气象信息服务活动实行行业自律管理，并接受省气象主管机构的业务指导和行业监管。
政策表述与事项
-/
def check_948b9a0cbd3d_18 : Rule := ⟨"", [.encourage], .none, "建立气象信息服务行业组织，对气象信息服务活动实行行业自律管理，并接受省气象主管机构的业务指导和行业监管"⟩
theorem rule_948b9a0cbd3d_18 (e : Evidence) (cs : List Claim) :
    review check_948b9a0cbd3d_18 e cs = .matchesText ↔ applies check_948b9a0cbd3d_18 e cs :=
  matches_iff check_948b9a0cbd3d_18 e cs
example : tests check_948b9a0cbd3d_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第二十三条（节选）　鼓励将气象信息服务深度融入生产、流通、消费等环节，在规划建设、能源开发利用、冰雪旅游、交通运输、电力保供、金融和生态保护等领域开展个性化、定制化气象信息服务。
政策表述与事项
-/
def check_948b9a0cbd3d_23 : Rule := ⟨"", [.encourage], .none, "将气象信息服务深度融入生产、流通、消费等环节，在规划建设、能源开发利用、冰雪旅游、交通运输、电力保供、金融和生态保护等领域开展个性化、定制化气象信息服务"⟩
theorem rule_948b9a0cbd3d_23 (e : Evidence) (cs : List Claim) :
    review check_948b9a0cbd3d_23 e cs = .matchesText ↔ applies check_948b9a0cbd3d_23 e cs :=
  matches_iff check_948b9a0cbd3d_23 e cs
example : tests check_948b9a0cbd3d_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第二十五条（节选）　倡导既有高层住宅使用人配备逃生、自救器材。
政策表述与事项
-/
def check_25a3e998ed82_25 : Rule := ⟨"", [.advocate], .none, "既有高层住宅使用人配备逃生、自救器材"⟩
theorem rule_25a3e998ed82_25 (e : Evidence) (cs : List Claim) :
    review check_25a3e998ed82_25 e cs = .matchesText ↔ applies check_25a3e998ed82_25 e cs :=
  matches_iff check_25a3e998ed82_25 e cs
example : tests check_25a3e998ed82_25 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168505e01830cf0
原文节选
第六条（节选）　鼓励国内外经济组织或者个人投资兴建燃气设施，经营燃气企业；
政策表述与事项
-/
def check_9211ee88d043_6 : Rule := ⟨"", [.encourage], .none, "国内外经济组织或者个人投资兴建燃气设施，经营燃气企业"⟩
theorem rule_9211ee88d043_6 (e : Evidence) (cs : List Claim) :
    review check_9211ee88d043_6 e cs = .matchesText ↔ applies check_9211ee88d043_6 e cs :=
  matches_iff check_9211ee88d043_6 e cs
example : tests check_9211ee88d043_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184172cb17335c7
原文节选
第九条（节选）　鼓励公民加入献血志愿服务组织，参加献血志愿服务。
政策表述与事项
-/
def check_470db5baf8b0_9 : Rule := ⟨"", [.encourage], .none, "公民加入献血志愿服务组织，参加献血志愿服务"⟩
theorem rule_470db5baf8b0_9 (e : Evidence) (cs : List Claim) :
    review check_470db5baf8b0_9 e cs = .matchesText ↔ applies check_470db5baf8b0_9 e cs :=
  matches_iff check_470db5baf8b0_9 e cs
example : tests check_470db5baf8b0_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第八条（节选）　鼓励和支持有关科研单位、高等学校开展屠宰工艺、设施设备、质量管理等方面的科学研究，推广先进适用的屠宰技术，提高畜禽屠宰的科学技术水平。
政策表述与事项
-/
def check_4345d502c9a6_8 : Rule := ⟨"", [.encourage, .support], .none, "有关科研单位、高等学校开展屠宰工艺、设施设备、质量管理等方面的科学研究，推广先进适用的屠宰技术，提高畜禽屠宰的科学技术水平"⟩
theorem rule_4345d502c9a6_8 (e : Evidence) (cs : List Claim) :
    review check_4345d502c9a6_8 e cs = .matchesText ↔ applies check_4345d502c9a6_8 e cs :=
  matches_iff check_4345d502c9a6_8 e cs
example : tests check_4345d502c9a6_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第七条（节选）　鼓励和支持各类产业园区在知识产权保护工作机制、知识产权转移转化和运营模式等方面进行探索创新，先行先试，发挥示范引领作用。
政策表述与事项
-/
def check_ac3a896e93af_7 : Rule := ⟨"", [.encourage, .support], .none, "各类产业园区在知识产权保护工作机制、知识产权转移转化和运营模式等方面进行探索创新，先行先试，发挥示范引领作用"⟩
theorem rule_ac3a896e93af_7 (e : Evidence) (cs : List Claim) :
    review check_ac3a896e93af_7 e cs = .matchesText ↔ applies check_ac3a896e93af_7 e cs :=
  matches_iff check_ac3a896e93af_7 e cs
example : tests check_ac3a896e93af_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第十一条（节选）　鼓励企业、高等院校、科研机构在知识产权申请前对其技术价值、市场前景等进行评估，提升知识产权申请质量。
政策表述与事项
-/
def check_ac3a896e93af_11 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构在知识产权申请前对其技术价值、市场前景等进行评估，提升知识产权申请质量"⟩
theorem rule_ac3a896e93af_11 (e : Evidence) (cs : List Claim) :
    review check_ac3a896e93af_11 e cs = .matchesText ↔ applies check_ac3a896e93af_11 e cs :=
  matches_iff check_ac3a896e93af_11 e cs
example : tests check_ac3a896e93af_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第十二条（节选）　鼓励和支持企业、高等院校、科研机构健全知识产权转化工作机制，成立专业化的知识产权转移转化机构，开展知识产权转移转化合作，促进知识产权与科技创新、产业发展深度融合，推动知识产权高效益运用。
政策表述与事项
-/
def check_ac3a896e93af_12 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等院校、科研机构健全知识产权转化工作机制，成立专业化的知识产权转移转化机构，开展知识产权转移转化合作，促进知识产权与科技创新、产业发展深度融合，推动知识产权高效益运用"⟩
theorem rule_ac3a896e93af_12 (e : Evidence) (cs : List Claim) :
    review check_ac3a896e93af_12 e cs = .matchesText ↔ applies check_ac3a896e93af_12 e cs :=
  matches_iff check_ac3a896e93af_12 e cs
example : tests check_ac3a896e93af_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第十三条（节选）　鼓励和支持高等院校、科研机构、知识产权服务机构、行业组织和企业事业单位等建立知识产权联盟，开展知识产权研究、交流合作、联合维权和协作运用。
政策表述与事项
-/
def check_ac3a896e93af_13 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研机构、知识产权服务机构、行业组织和企业事业单位等建立知识产权联盟，开展知识产权研究、交流合作、联合维权和协作运用"⟩
theorem rule_ac3a896e93af_13 (e : Evidence) (cs : List Claim) :
    review check_ac3a896e93af_13 e cs = .matchesText ↔ applies check_ac3a896e93af_13 e cs :=
  matches_iff check_ac3a896e93af_13 e cs
example : tests check_ac3a896e93af_13 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第十四条（节选）　鼓励知识产权权利人将自主知识产权的创新成果转化为技术标准，推进知识产权与技术标准有效融合。
政策表述与事项
-/
def check_ac3a896e93af_14 : Rule := ⟨"", [.encourage], .none, "知识产权权利人将自主知识产权的创新成果转化为技术标准，推进知识产权与技术标准有效融合"⟩
theorem rule_ac3a896e93af_14 (e : Evidence) (cs : List Claim) :
    review check_ac3a896e93af_14 e cs = .matchesText ↔ applies check_ac3a896e93af_14 e cs :=
  matches_iff check_ac3a896e93af_14 e cs
example : tests check_ac3a896e93af_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第二十四条（节选）　鼓励和支持金融机构开展知识产权质押融资业务，提供符合知识产权特点的金融服务；
政策表述与事项
-/
def check_ac3a896e93af_24 : Rule := ⟨"", [.encourage, .support], .none, "金融机构开展知识产权质押融资业务，提供符合知识产权特点的金融服务"⟩
theorem rule_ac3a896e93af_24 (e : Evidence) (cs : List Claim) :
    review check_ac3a896e93af_24 e cs = .matchesText ↔ applies check_ac3a896e93af_24 e cs :=
  matches_iff check_ac3a896e93af_24 e cs
example : tests check_ac3a896e93af_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第四十一条（节选）　鼓励和支持企业、高等院校、科研机构建立健全知识产权内部管理和保护机制，加强知识产权源头保护。
政策表述与事项
-/
def check_ac3a896e93af_41 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等院校、科研机构建立健全知识产权内部管理和保护机制，加强知识产权源头保护"⟩
theorem rule_ac3a896e93af_41 (e : Evidence) (cs : List Claim) :
    review check_ac3a896e93af_41 e cs = .matchesText ↔ applies check_ac3a896e93af_41 e cs :=
  matches_iff check_ac3a896e93af_41 e cs
example : tests check_ac3a896e93af_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第四十三条（节选）　鼓励网络服务提供者完善知识产权保护机制，提供知识产权识别、投诉应对、快速维权等服务。
政策表述与事项
-/
def check_ac3a896e93af_43 : Rule := ⟨"", [.encourage], .none, "网络服务提供者完善知识产权保护机制，提供知识产权识别、投诉应对、快速维权等服务"⟩
theorem rule_ac3a896e93af_43 (e : Evidence) (cs : List Claim) :
    review check_ac3a896e93af_43 e cs = .matchesText ↔ applies check_ac3a896e93af_43 e cs :=
  matches_iff check_ac3a896e93af_43 e cs
example : tests check_ac3a896e93af_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第四十八条（节选）　鼓励和支持仲裁机构加强知识产权纠纷仲裁服务能力建设，为当事人提供专业、优质、高效的仲裁服务。
政策表述与事项
-/
def check_ac3a896e93af_48 : Rule := ⟨"", [.encourage, .support], .none, "仲裁机构加强知识产权纠纷仲裁服务能力建设，为当事人提供专业、优质、高效的仲裁服务"⟩
theorem rule_ac3a896e93af_48 (e : Evidence) (cs : List Claim) :
    review check_ac3a896e93af_48 e cs = .matchesText ↔ applies check_ac3a896e93af_48 e cs :=
  matches_iff check_ac3a896e93af_48 e cs
example : tests check_ac3a896e93af_48 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第五十六条（节选）　鼓励和支持公证机构创新公证服务方式，优化公证流程，在知识产权创造运用、权利救济、纠纷解决等方面提供公证服务。
政策表述与事项
-/
def check_ac3a896e93af_56 : Rule := ⟨"", [.encourage, .support], .none, "公证机构创新公证服务方式，优化公证流程，在知识产权创造运用、权利救济、纠纷解决等方面提供公证服务"⟩
theorem rule_ac3a896e93af_56 (e : Evidence) (cs : List Claim) :
    review check_ac3a896e93af_56 e cs = .matchesText ↔ applies check_ac3a896e93af_56 e cs :=
  matches_iff check_ac3a896e93af_56 e cs
example : tests check_ac3a896e93af_56 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c89f967842b0
原文节选
第五十七条（节选）　鼓励和支持高等院校将知识产权教育纳入课程体系，开设知识产权专业，成立知识产权研究机构，与企业、服务机构联合培养知识产权人才。
政策表述与事项
-/
def check_ac3a896e93af_57 : Rule := ⟨"", [.encourage, .support], .none, "高等院校将知识产权教育纳入课程体系，开设知识产权专业，成立知识产权研究机构，与企业、服务机构联合培养知识产权人才"⟩
theorem rule_ac3a896e93af_57 (e : Evidence) (cs : List Claim) :
    review check_ac3a896e93af_57 e cs = .matchesText ↔ applies check_ac3a896e93af_57 e cs :=
  matches_iff check_ac3a896e93af_57 e cs
example : tests check_ac3a896e93af_57 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第七条（节选）　鼓励国内外投资者在本省行政区域内依法投资勘查、开采矿产资源，投资者的合法权益受法律保护。
政策表述与事项
-/
def check_14d6367da2ce_7 : Rule := ⟨"", [.encourage], .none, "国内外投资者在本省行政区域内依法投资勘查、开采矿产资源，投资者的合法权益受法律保护"⟩
theorem rule_14d6367da2ce_7 (e : Evidence) (cs : List Claim) :
    review check_14d6367da2ce_7 e cs = .matchesText ↔ applies check_14d6367da2ce_7 e cs :=
  matches_iff check_14d6367da2ce_7 e cs
example : tests check_14d6367da2ce_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第四条（节选）　引导人工智能、数字经济等科学技术前沿领域的科技创新，推进产业转型升级和数字吉林建设。
政策表述与事项
-/
def check_513a1b55672b_4 : Rule := ⟨"", [.guide], .none, "人工智能、数字经济等科学技术前沿领域的科技创新，推进产业转型升级和数字吉林建设"⟩
theorem rule_513a1b55672b_4 (e : Evidence) (cs : List Claim) :
    review check_513a1b55672b_4 e cs = .matchesText ↔ applies check_513a1b55672b_4 e cs :=
  matches_iff check_513a1b55672b_4 e cs
example : tests check_513a1b55672b_4 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第十五条（节选）　引导科学技术研究开发机构、高等学校、企业以及其他社会力量通过设立联合基金等方式投入基础研究，构建基础研究多元化投入机制。
政策表述与事项
-/
def check_513a1b55672b_15 : Rule := ⟨"", [.guide], .none, "科学技术研究开发机构、高等学校、企业以及其他社会力量通过设立联合基金等方式投入基础研究，构建基础研究多元化投入机制"⟩
theorem rule_513a1b55672b_15 (e : Evidence) (cs : List Claim) :
    review check_513a1b55672b_15 e cs = .matchesText ↔ applies check_513a1b55672b_15 e cs :=
  matches_iff check_513a1b55672b_15 e cs
example : tests check_513a1b55672b_15 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第二十二条（节选）　鼓励科学技术研究开发机构、高等学校、企业和其他组织按照市场机制联合建立研究开发平台、技术转移机构、技术创新联盟、概念验证中心、中试中心等，集聚先进技术和优质资源，协同推进研究开发与科技成果转化，提高科技成果转移转化成效。
政策表述与事项
-/
def check_513a1b55672b_22 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发机构、高等学校、企业和其他组织按照市场机制联合建立研究开发平台、技术转移机构、技术创新联盟、概念验证中心、中试中心等，集聚先进技术和优质资源，协同推进研究开发与科技成果转化，提高科技成果转移转化成效"⟩
theorem rule_513a1b55672b_22 (e : Evidence) (cs : List Claim) :
    review check_513a1b55672b_22 e cs = .matchesText ↔ applies check_513a1b55672b_22 e cs :=
  matches_iff check_513a1b55672b_22 e cs
example : tests check_513a1b55672b_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第二十五条（节选）　引导和支持科学技术研究开发机构、高等学校、企业和社会组织共同推进重大技术创新产品、服务标准的研究、制定和依法采用，参与国际标准制定。
政策表述与事项
-/
def check_513a1b55672b_25 : Rule := ⟨"", [.guide, .support], .none, "科学技术研究开发机构、高等学校、企业和社会组织共同推进重大技术创新产品、服务标准的研究、制定和依法采用，参与国际标准制定"⟩
theorem rule_513a1b55672b_25 (e : Evidence) (cs : List Claim) :
    review check_513a1b55672b_25 e cs = .matchesText ↔ applies check_513a1b55672b_25 e cs :=
  matches_iff check_513a1b55672b_25 e cs
example : tests check_513a1b55672b_25 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第三十一条（节选）　鼓励、支持企业与科学技术研究开发机构、高等学校、职业学校开展多层次、多形式的产学研合作，构建长效合作机制。
政策表述与事项
-/
def check_513a1b55672b_31 : Rule := ⟨"", [.encourage, .support], .none, "企业与科学技术研究开发机构、高等学校、职业学校开展多层次、多形式的产学研合作，构建长效合作机制"⟩
theorem rule_513a1b55672b_31 (e : Evidence) (cs : List Claim) :
    review check_513a1b55672b_31 e cs = .matchesText ↔ applies check_513a1b55672b_31 e cs :=
  matches_iff check_513a1b55672b_31 e cs
example : tests check_513a1b55672b_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第三十三条（节选）　鼓励企业引进先进技术、专利，并进行消化、吸收和再创新，促进技术进步和产业升级。
政策表述与事项
-/
def check_513a1b55672b_33 : Rule := ⟨"", [.encourage], .none, "企业引进先进技术、专利，并进行消化、吸收和再创新，促进技术进步和产业升级"⟩
theorem rule_513a1b55672b_33 (e : Evidence) (cs : List Claim) :
    review check_513a1b55672b_33 e cs = .matchesText ↔ applies check_513a1b55672b_33 e cs :=
  matches_iff check_513a1b55672b_33 e cs
example : tests check_513a1b55672b_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第五十四条（节选）　省人民政府支持有条件的地区依托科学技术研究开发机构和高等学校建设综合性国家科学中心和区域科技创新中心，发挥辐射带动作用，深化创新改革并参与全球科技合作。
政策表述与资格
-/
def check_513a1b55672b_54 : Rule := ⟨"省人民政府", [.support], .qualification "有条件的", "地区依托科学技术研究开发机构和高等学校建设综合性国家科学中心和区域科技创新中心，发挥辐射带动作用，深化创新改革并参与全球科技合作"⟩
theorem rule_513a1b55672b_54 (e : Evidence) (cs : List Claim) :
    review check_513a1b55672b_54 e cs = .matchesText ↔ applies check_513a1b55672b_54 e cs :=
  matches_iff check_513a1b55672b_54 e cs
example : tests check_513a1b55672b_54 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第五十八条（节选）　鼓励国内外的组织或者个人依法捐赠财产、设立科学技术基金，资助自主科学技术研究开发和科学技术普及事业。
政策表述与事项
-/
def check_513a1b55672b_58 : Rule := ⟨"", [.encourage], .none, "国内外的组织或者个人依法捐赠财产、设立科学技术基金，资助自主科学技术研究开发和科学技术普及事业"⟩
theorem rule_513a1b55672b_58 (e : Evidence) (cs : List Claim) :
    review check_513a1b55672b_58 e cs = .matchesText ↔ applies check_513a1b55672b_58 e cs :=
  matches_iff check_513a1b55672b_58 e cs
example : tests check_513a1b55672b_58 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194107ffabc47a4
原文节选
第六十条（节选）　县级以上人民政府鼓励设立科学技术研究实验基地，并推动综合性科学技术实验服务单位建设，为科学技术研究开发机构、高等学校、企业和科学技术人员提供或者委托他人提供科学技术实验服务。
政策表述与事项
-/
def check_513a1b55672b_60 : Rule := ⟨"县级以上人民政府", [.encourage], .none, "设立科学技术研究实验基地，并推动综合性科学技术实验服务单位建设，为科学技术研究开发机构、高等学校、企业和科学技术人员提供或者委托他人提供科学技术实验服务"⟩
theorem rule_513a1b55672b_60 (e : Evidence) (cs : List Claim) :
    review check_513a1b55672b_60 e cs = .matchesText ↔ applies check_513a1b55672b_60 e cs :=
  matches_iff check_513a1b55672b_60 e cs
example : tests check_513a1b55672b_60 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第三十七条（节选）　鼓励和支持粮食收储企业推广应用现代信息技术、先进适用装备和生态储粮技术，实现粮库自动化、智能化管理和绿色仓储。
政策表述与事项
-/
def check_48e77c1b2f4f_37 : Rule := ⟨"", [.encourage, .support], .none, "粮食收储企业推广应用现代信息技术、先进适用装备和生态储粮技术，实现粮库自动化、智能化管理和绿色仓储"⟩
theorem rule_48e77c1b2f4f_37 (e : Evidence) (cs : List Claim) :
    review check_48e77c1b2f4f_37 e cs = .matchesText ↔ applies check_48e77c1b2f4f_37 e cs :=
  matches_iff check_48e77c1b2f4f_37 e cs
example : tests check_48e77c1b2f4f_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第三十八条（节选）　鼓励粮食经营企业利用仓储、烘干等设施，为粮食生产者提供代清理、代干燥、代储存、代加工、代销售等专业化服务，促进粮食提质减损。
政策表述与事项
-/
def check_48e77c1b2f4f_38 : Rule := ⟨"", [.encourage], .none, "粮食经营企业利用仓储、烘干等设施，为粮食生产者提供代清理、代干燥、代储存、代加工、代销售等专业化服务，促进粮食提质减损"⟩
theorem rule_48e77c1b2f4f_38 (e : Evidence) (cs : List Claim) :
    review check_48e77c1b2f4f_38 e cs = .matchesText ↔ applies check_48e77c1b2f4f_38 e cs :=
  matches_iff check_48e77c1b2f4f_38 e cs
example : tests check_48e77c1b2f4f_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第二十三条（节选）　鼓励机关、企业事业单位和其他组织为红十字会开展公益宣传等活动提供场所和其他便利条件，并按照规定减免相关费用。
政策表述与事项
-/
def check_bdbe34b4f9a2_23 : Rule := ⟨"", [.encourage], .none, "机关、企业事业单位和其他组织为红十字会开展公益宣传等活动提供场所和其他便利条件，并按照规定减免相关费用"⟩
theorem rule_bdbe34b4f9a2_23 (e : Evidence) (cs : List Claim) :
    review check_bdbe34b4f9a2_23 e cs = .matchesText ↔ applies check_bdbe34b4f9a2_23 e cs :=
  matches_iff check_bdbe34b4f9a2_23 e cs
example : tests check_bdbe34b4f9a2_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第三十八条（节选）　鼓励支持将红色资源传承弘扬纳入公共文化服务体系，融入我省市民文化节、农民文化节、书香吉林、长白山文艺奖等文化品牌，推动红色文化与公共文化设施、文化产品、文化活动相结合。
政策表述与事项
-/
def check_72d025b3457e_38 : Rule := ⟨"", [.encourage, .support], .none, "将红色资源传承弘扬纳入公共文化服务体系，融入我省市民文化节、农民文化节、书香吉林、长白山文艺奖等文化品牌，推动红色文化与公共文化设施、文化产品、文化活动相结合"⟩
theorem rule_72d025b3457e_38 (e : Evidence) (cs : List Claim) :
    review check_72d025b3457e_38 e cs = .matchesText ↔ applies check_72d025b3457e_38 e cs :=
  matches_iff check_72d025b3457e_38 e cs
example : tests check_72d025b3457e_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第三十九条（节选）　鼓励文艺团体、演出经营单位和文艺工作者等采取群众喜闻乐见的形式，开展红色资源主题文艺作品创作、展演展映展播等活动。
政策表述与事项
-/
def check_72d025b3457e_39 : Rule := ⟨"", [.encourage], .none, "文艺团体、演出经营单位和文艺工作者等采取群众喜闻乐见的形式，开展红色资源主题文艺作品创作、展演展映展播等活动"⟩
theorem rule_72d025b3457e_39 (e : Evidence) (cs : List Claim) :
    review check_72d025b3457e_39 e cs = .matchesText ↔ applies check_72d025b3457e_39 e cs :=
  matches_iff check_72d025b3457e_39 e cs
example : tests check_72d025b3457e_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第三十六条（节选）　鼓励和支持新型建筑工业化基地建设，提升标准化设计、工厂化生产、装配化施工、一体化装修、信息化管理、智能化应用的水平。
政策表述与事项
-/
def check_f4c0d6af6ef0_36 : Rule := ⟨"", [.encourage, .support], .none, "新型建筑工业化基地建设，提升标准化设计、工厂化生产、装配化施工、一体化装修、信息化管理、智能化应用的水平"⟩
theorem rule_f4c0d6af6ef0_36 (e : Evidence) (cs : List Claim) :
    review check_f4c0d6af6ef0_36 e cs = .matchesText ↔ applies check_f4c0d6af6ef0_36 e cs :=
  matches_iff check_f4c0d6af6ef0_36 e cs
example : tests check_f4c0d6af6ef0_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第四十六条（节选）　鼓励金融机构在绿色建筑项目的全寿命期内，提供绿色建筑保险、绿色信贷、绿色债券、绿色发展基金、碳金融等服务，为绿色建筑产业拓宽风险可控的融资渠道。
政策表述与事项
-/
def check_f4c0d6af6ef0_46 : Rule := ⟨"", [.encourage], .none, "金融机构在绿色建筑项目的全寿命期内，提供绿色建筑保险、绿色信贷、绿色债券、绿色发展基金、碳金融等服务，为绿色建筑产业拓宽风险可控的融资渠道"⟩
theorem rule_f4c0d6af6ef0_46 (e : Evidence) (cs : List Claim) :
    review check_f4c0d6af6ef0_46 e cs = .matchesText ↔ applies check_f4c0d6af6ef0_46 e cs :=
  matches_iff check_f4c0d6af6ef0_46 e cs
example : tests check_f4c0d6af6ef0_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第九条（节选）　鼓励居民委员会、村民委员会、老年人组织以及其他社会组织，对敬老、养老、助老的好子女、好家庭和老年服务工作成绩显著的集体、个人等先进典型给予表彰。
政策表述与事项
-/
def check_d20e77ef9e0b_9 : Rule := ⟨"", [.encourage], .none, "居民委员会、村民委员会、老年人组织以及其他社会组织，对敬老、养老、助老的好子女、好家庭和老年服务工作成绩显著的集体、个人等先进典型给予表彰"⟩
theorem rule_d20e77ef9e0b_9 (e : Evidence) (cs : List Claim) :
    review check_d20e77ef9e0b_9 e cs = .matchesText ↔ applies check_d20e77ef9e0b_9 e cs :=
  matches_iff check_d20e77ef9e0b_9 e cs
example : tests check_d20e77ef9e0b_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第二十七条（节选）　鼓励有条件的地方逐步扩大发放范围，提高标准。
政策表述与资格
-/
def check_d20e77ef9e0b_27 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地方逐步扩大发放范围，提高标准"⟩
theorem rule_d20e77ef9e0b_27 (e : Evidence) (cs : List Claim) :
    review check_d20e77ef9e0b_27 e cs = .matchesText ↔ applies check_d20e77ef9e0b_27 e cs :=
  matches_iff check_d20e77ef9e0b_27 e cs
example : tests check_d20e77ef9e0b_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第三十五条（节选）　鼓励志愿服务组织招募为老服务志愿者，为老年人提供服务。
政策表述与事项
-/
def check_d20e77ef9e0b_35 : Rule := ⟨"", [.encourage], .none, "志愿服务组织招募为老服务志愿者，为老年人提供服务"⟩
theorem rule_d20e77ef9e0b_35 (e : Evidence) (cs : List Claim) :
    review check_d20e77ef9e0b_35 e cs = .matchesText ↔ applies check_d20e77ef9e0b_35 e cs :=
  matches_iff check_d20e77ef9e0b_35 e cs
example : tests check_d20e77ef9e0b_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第四十二条（节选）　鼓励、支持高等院校、中等职业学校和职业培训机构设置相关专业或者培训项目，开展养老服务专业人才教育和从业人员职业培训。
政策表述与事项
-/
def check_d20e77ef9e0b_42 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、中等职业学校和职业培训机构设置相关专业或者培训项目，开展养老服务专业人才教育和从业人员职业培训"⟩
theorem rule_d20e77ef9e0b_42 (e : Evidence) (cs : List Claim) :
    review check_d20e77ef9e0b_42 e cs = .matchesText ↔ applies check_d20e77ef9e0b_42 e cs :=
  matches_iff check_d20e77ef9e0b_42 e cs
example : tests check_d20e77ef9e0b_42 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第九条（节选）　鼓励企业利用人才、资本、知识、技术、设施、设备和管理等资源要素参与校企合作，参与国家产教融合型企业认证。
政策表述与事项
-/
def check_0cf2fb8e93ea_9 : Rule := ⟨"", [.encourage], .none, "企业利用人才、资本、知识、技术、设施、设备和管理等资源要素参与校企合作，参与国家产教融合型企业认证"⟩
theorem rule_0cf2fb8e93ea_9 (e : Evidence) (cs : List Claim) :
    review check_0cf2fb8e93ea_9 e cs = .matchesText ↔ applies check_0cf2fb8e93ea_9 e cs :=
  matches_iff check_0cf2fb8e93ea_9 e cs
example : tests check_0cf2fb8e93ea_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第六十八条（节选）　鼓励和引导城镇污水处理再生利用，提高污水再生利用率。
政策表述与事项
-/
def check_219ff7648ca9_68 : Rule := ⟨"", [.encourage, .guide], .none, "城镇污水处理再生利用，提高污水再生利用率"⟩
theorem rule_219ff7648ca9_68 (e : Evidence) (cs : List Claim) :
    review check_219ff7648ca9_68 e cs = .matchesText ↔ applies check_219ff7648ca9_68 e cs :=
  matches_iff check_219ff7648ca9_68 e cs
example : tests check_219ff7648ca9_68 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第十五条（节选）　鼓励交通运输、电力等公共基础设施及其附属设施，在符合规范标准、安全生产、平等协商、责任明晰的前提下，以合理公允的市场化方式向通信设施开放共享，合理利用既有资源。
政策表述与事项
-/
def check_f9868d94c22d_15 : Rule := ⟨"", [.encourage], .none, "交通运输、电力等公共基础设施及其附属设施，在符合规范标准、安全生产、平等协商、责任明晰的前提下，以合理公允的市场化方式向通信设施开放共享，合理利用既有资源"⟩
theorem rule_f9868d94c22d_15 (e : Evidence) (cs : List Claim) :
    review check_f9868d94c22d_15 e cs = .matchesText ↔ applies check_f9868d94c22d_15 e cs :=
  matches_iff check_f9868d94c22d_15 e cs
example : tests check_f9868d94c22d_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第十四条（节选）　鼓励经营快递业务的企业在住宅小区、商业中心、高等院校、医院、园区、交通枢纽以及人口密集区等区域设置智能快件箱，提供快递末端服务。
政策表述与事项
-/
def check_efd5e265efff_14 : Rule := ⟨"", [.encourage], .none, "经营快递业务的企业在住宅小区、商业中心、高等院校、医院、园区、交通枢纽以及人口密集区等区域设置智能快件箱，提供快递末端服务"⟩
theorem rule_efd5e265efff_14 (e : Evidence) (cs : List Claim) :
    review check_efd5e265efff_14 e cs = .matchesText ↔ applies check_efd5e265efff_14 e cs :=
  matches_iff check_efd5e265efff_14 e cs
example : tests check_efd5e265efff_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第三十七条（节选）　鼓励经营快递业务的企业创新合作模式，共用末端配送网络，推进农村寄递物流与农村电商融合发展，推动农产品出村进城。
政策表述与事项
-/
def check_efd5e265efff_37 : Rule := ⟨"", [.encourage], .none, "经营快递业务的企业创新合作模式，共用末端配送网络，推进农村寄递物流与农村电商融合发展，推动农产品出村进城"⟩
theorem rule_efd5e265efff_37 (e : Evidence) (cs : List Claim) :
    review check_efd5e265efff_37 e cs = .matchesText ↔ applies check_efd5e265efff_37 e cs :=
  matches_iff check_efd5e265efff_37 e cs
example : tests check_efd5e265efff_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第二十三条（节选）　鼓励和支持在有效保护的基础上，开发具有地方特色、民族特色和文化渊源的产品和服务，科学合理利用非物质文化遗产资源。
政策表述与事项
-/
def check_fbe185460fad_23 : Rule := ⟨"", [.encourage, .support], .none, "在有效保护的基础上，开发具有地方特色、民族特色和文化渊源的产品和服务，科学合理利用非物质文化遗产资源"⟩
theorem rule_fbe185460fad_23 (e : Evidence) (cs : List Claim) :
    review check_fbe185460fad_23 e cs = .matchesText ↔ applies check_fbe185460fad_23 e cs :=
  matches_iff check_fbe185460fad_23 e cs
example : tests check_fbe185460fad_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
