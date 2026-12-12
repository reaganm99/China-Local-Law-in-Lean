import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第二十九条（节选）　鼓励哈尔滨片区在制度联动创新、开放平台对接、产业联动互补、科技成果转化等方面，依法依规统筹推进与国家自主创新示范区、综合保税区、临空经济区等主要功能区协调联动、一体化发展。
政策表述与事项
-/
def check_113d7b3ae463_29 : Rule := ⟨"", [.encourage], .none, "哈尔滨片区在制度联动创新、开放平台对接、产业联动互补、科技成果转化等方面，依法依规统筹推进与国家自主创新示范区、综合保税区、临空经济区等主要功能区协调联动、一体化发展"⟩
theorem rule_113d7b3ae463_29 (e : Evidence) (cs : List Claim) :
    review check_113d7b3ae463_29 e cs = .matchesText ↔ applies check_113d7b3ae463_29 e cs :=
  matches_iff check_113d7b3ae463_29 e cs
example : tests check_113d7b3ae463_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第三十二条（节选）　支持自贸试验区内银行创新跨境结算业务模式，完善跨境结算服务体系，推动自贸试验区内企业对外贸易和投融资采用本币计价和结算。
政策表述与事项
-/
def check_113d7b3ae463_32 : Rule := ⟨"", [.support], .none, "自贸试验区内银行创新跨境结算业务模式，完善跨境结算服务体系，推动自贸试验区内企业对外贸易和投融资采用本币计价和结算"⟩
theorem rule_113d7b3ae463_32 (e : Evidence) (cs : List Claim) :
    review check_113d7b3ae463_32 e cs = .matchesText ↔ applies check_113d7b3ae463_32 e cs :=
  matches_iff check_113d7b3ae463_32 e cs
example : tests check_113d7b3ae463_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第三十三条（节选）　鼓励大型银行利用同业合作经验，与自贸试验区内中小银行开展合作，为其提供代理国际清算服务，提升中小银行清算能力。
政策表述与事项
-/
def check_113d7b3ae463_33 : Rule := ⟨"", [.encourage], .none, "大型银行利用同业合作经验，与自贸试验区内中小银行开展合作，为其提供代理国际清算服务，提升中小银行清算能力"⟩
theorem rule_113d7b3ae463_33 (e : Evidence) (cs : List Claim) :
    review check_113d7b3ae463_33 e cs = .matchesText ↔ applies check_113d7b3ae463_33 e cs :=
  matches_iff check_113d7b3ae463_33 e cs
example : tests check_113d7b3ae463_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第三十四条（节选）　支持自贸试验区内保险机构拓展跨境务工人员保险保障范围，创新海外投资保险业务模式和对外工程承包等保险产品，对跨境大宗保险标的提供承保、分保活动以及保单质押等衍生金融服务。
政策表述与事项
-/
def check_113d7b3ae463_34 : Rule := ⟨"", [.support], .none, "自贸试验区内保险机构拓展跨境务工人员保险保障范围，创新海外投资保险业务模式和对外工程承包等保险产品，对跨境大宗保险标的提供承保、分保活动以及保单质押等衍生金融服务"⟩
theorem rule_113d7b3ae463_34 (e : Evidence) (cs : List Claim) :
    review check_113d7b3ae463_34 e cs = .matchesText ↔ applies check_113d7b3ae463_34 e cs :=
  matches_iff check_113d7b3ae463_34 e cs
example : tests check_113d7b3ae463_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第三十五条（节选）　支持自贸试验区内企业积极参与沿线国家基础设施建设，共商共建重大合作项目，并推动毗邻国家先进制造业、战略性新兴产业、现代服务业等在自贸试验区集聚发展。
政策表述与事项
-/
def check_113d7b3ae463_35 : Rule := ⟨"", [.support], .none, "自贸试验区内企业积极参与沿线国家基础设施建设，共商共建重大合作项目，并推动毗邻国家先进制造业、战略性新兴产业、现代服务业等在自贸试验区集聚发展"⟩
theorem rule_113d7b3ae463_35 (e : Evidence) (cs : List Claim) :
    review check_113d7b3ae463_35 e cs = .matchesText ↔ applies check_113d7b3ae463_35 e cs :=
  matches_iff check_113d7b3ae463_35 e cs
example : tests check_113d7b3ae463_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第四十七条（节选）　支持国内外知识产权服务机构在自贸试验区依法设立办事机构，开展相关业务。
政策表述与事项
-/
def check_113d7b3ae463_47 : Rule := ⟨"", [.support], .none, "国内外知识产权服务机构在自贸试验区依法设立办事机构，开展相关业务"⟩
theorem rule_113d7b3ae463_47 (e : Evidence) (cs : List Claim) :
    review check_113d7b3ae463_47 e cs = .matchesText ↔ applies check_113d7b3ae463_47 e cs :=
  matches_iff check_113d7b3ae463_47 e cs
example : tests check_113d7b3ae463_47 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第六条（节选）　鼓励企业、事业单位和其他有关组织建立专利保护制度，做好专利保护工作。
政策表述与事项
-/
def check_5798946539f6_6 : Rule := ⟨"", [.encourage], .none, "企业、事业单位和其他有关组织建立专利保护制度，做好专利保护工作"⟩
theorem rule_5798946539f6_6 (e : Evidence) (cs : List Claim) :
    review check_5798946539f6_6 e cs = .matchesText ↔ applies check_5798946539f6_6 e cs :=
  matches_iff check_5798946539f6_6 e cs
example : tests check_5798946539f6_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第三十五条（节选）　鼓励、引导农民工、大学生、退役军人返乡创业、在乡创业；
政策表述与事项
-/
def check_2774f6746c99_35 : Rule := ⟨"", [.encourage, .guide], .none, "农民工、大学生、退役军人返乡创业、在乡创业"⟩
theorem rule_2774f6746c99_35 (e : Evidence) (cs : List Claim) :
    review check_2774f6746c99_35 e cs = .matchesText ↔ applies check_2774f6746c99_35 e cs :=
  matches_iff check_2774f6746c99_35 e cs
example : tests check_2774f6746c99_35 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省人民代表大会常务委员会会议公民旁听办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f01ed92fe6
原文节选
第九条（节选）　鼓励旁听会议的公民对省人大常委会会议审议的议题提出意见或者建议，省人大常委会办公厅在省人大常委会会议期间召开有关部门参加的座谈会，专门听取旁听公民的意见和建议，由有关部门研究处理。
政策表述与事项
-/
def check_1dfa7aa0849b_9 : Rule := ⟨"", [.encourage], .none, "旁听会议的公民对省人大常委会会议审议的议题提出意见或者建议，省人大常委会办公厅在省人大常委会会议期间召开有关部门参加的座谈会，专门听取旁听公民的意见和建议，由有关部门研究处理"⟩
theorem rule_1dfa7aa0849b_9 (e : Evidence) (cs : List Claim) :
    review check_1dfa7aa0849b_9 e cs = .matchesText ↔ applies check_1dfa7aa0849b_9 e cs :=
  matches_iff check_1dfa7aa0849b_9 e cs
example : tests check_1dfa7aa0849b_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第二十九条（节选）　鼓励、支持有条件的企业事业单位、社会团体组建运动队，开展体育训练，培养和输送体育后备人才。
政策表述与资格
-/
def check_bb38994544c2_29 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "企业事业单位、社会团体组建运动队，开展体育训练，培养和输送体育后备人才"⟩
theorem rule_bb38994544c2_29 (e : Evidence) (cs : List Claim) :
    review check_bb38994544c2_29 e cs = .matchesText ↔ applies check_bb38994544c2_29 e cs :=
  matches_iff check_bb38994544c2_29 e cs
example : tests check_bb38994544c2_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第二十七条（节选）　支持具有一定创新能力的中小企业开展行业关键技术攻关和关键产品研发，参与承担重点领域关键技术和重大项目攻关等科技计划项目的实施。
政策表述与事项
-/
def check_579466a734db_27 : Rule := ⟨"", [.support], .none, "具有一定创新能力的中小企业开展行业关键技术攻关和关键产品研发，参与承担重点领域关键技术和重大项目攻关等科技计划项目的实施"⟩
theorem rule_579466a734db_27 (e : Evidence) (cs : List Claim) :
    review check_579466a734db_27 e cs = .matchesText ↔ applies check_579466a734db_27 e cs :=
  matches_iff check_579466a734db_27 e cs
example : tests check_579466a734db_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第二十九条（节选）　鼓励中小企业研究开发拥有自主知识产权的技术和产品，规范内部知识产权管理，提升保护和运用知识产权的能力。
政策表述与事项
-/
def check_579466a734db_29 : Rule := ⟨"", [.encourage], .none, "中小企业研究开发拥有自主知识产权的技术和产品，规范内部知识产权管理，提升保护和运用知识产权的能力"⟩
theorem rule_579466a734db_29 (e : Evidence) (cs : List Claim) :
    review check_579466a734db_29 e cs = .matchesText ↔ applies check_579466a734db_29 e cs :=
  matches_iff check_579466a734db_29 e cs
example : tests check_579466a734db_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第三十条（节选）　鼓励中小企业进驻中国（黑龙江）自由贸易试验区、哈尔滨新区，对接国内外创新资源，参与创新合作，提升创新能力。
政策表述与事项
-/
def check_579466a734db_30 : Rule := ⟨"", [.encourage], .none, "中小企业进驻中国（黑龙江）自由贸易试验区、哈尔滨新区，对接国内外创新资源，参与创新合作，提升创新能力"⟩
theorem rule_579466a734db_30 (e : Evidence) (cs : List Claim) :
    review check_579466a734db_30 e cs = .matchesText ↔ applies check_579466a734db_30 e cs :=
  matches_iff check_579466a734db_30 e cs
example : tests check_579466a734db_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第三十五条（节选）　鼓励大型企业通过生产协作、开放平台、共享资源、建设创新产业化基地等方式，为创新创业提供大数据支撑，扶持中小企业发展。
政策表述与事项
-/
def check_579466a734db_35 : Rule := ⟨"", [.encourage], .none, "大型企业通过生产协作、开放平台、共享资源、建设创新产业化基地等方式，为创新创业提供大数据支撑，扶持中小企业发展"⟩
theorem rule_579466a734db_35 (e : Evidence) (cs : List Claim) :
    review check_579466a734db_35 e cs = .matchesText ↔ applies check_579466a734db_35 e cs :=
  matches_iff check_579466a734db_35 e cs
example : tests check_579466a734db_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第三十八条（节选）　支持职业院校教师和中小企业技术人才双向交流，创新中小企业人才培养模式。
政策表述与事项
-/
def check_579466a734db_38 : Rule := ⟨"", [.support], .none, "职业院校教师和中小企业技术人才双向交流，创新中小企业人才培养模式"⟩
theorem rule_579466a734db_38 (e : Evidence) (cs : List Claim) :
    review check_579466a734db_38 e cs = .matchesText ↔ applies check_579466a734db_38 e cs :=
  matches_iff check_579466a734db_38 e cs
example : tests check_579466a734db_38 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第四十一条（节选）　鼓励指导中小企业采用股权激励、期权激励、技术入股、成果奖励等方式，吸引、留住高层次管理人才和各类专业技术人员。
政策表述与事项
-/
def check_579466a734db_41 : Rule := ⟨"", [.encourage], .none, "指导中小企业采用股权激励、期权激励、技术入股、成果奖励等方式，吸引、留住高层次管理人才和各类专业技术人员"⟩
theorem rule_579466a734db_41 (e : Evidence) (cs : List Claim) :
    review check_579466a734db_41 e cs = .matchesText ↔ applies check_579466a734db_41 e cs :=
  matches_iff check_579466a734db_41 e cs
example : tests check_579466a734db_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第四十七条（节选）　鼓励保险机构开展信用保险和贷款保证保险等业务，开发适应中小企业特点的保险产品，提高小型、微型企业信用保险和贷款保证保险的风险保障能力。
政策表述与事项
-/
def check_579466a734db_47 : Rule := ⟨"", [.encourage], .none, "保险机构开展信用保险和贷款保证保险等业务，开发适应中小企业特点的保险产品，提高小型、微型企业信用保险和贷款保证保险的风险保障能力"⟩
theorem rule_579466a734db_47 (e : Evidence) (cs : List Claim) :
    review check_579466a734db_47 e cs = .matchesText ↔ applies check_579466a734db_47 e cs :=
  matches_iff check_579466a734db_47 e cs
example : tests check_579466a734db_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第九条（节选）　鼓励探索建立数据权属登记制度，依法保护自然人、法人和非法人组织合法处理数据享有的财产权益，推动数据交易活动的开展。
政策表述与事项
-/
def check_c60da1b0126d_9 : Rule := ⟨"", [.encourage], .none, "探索建立数据权属登记制度，依法保护自然人、法人和非法人组织合法处理数据享有的财产权益，推动数据交易活动的开展"⟩
theorem rule_c60da1b0126d_9 (e : Evidence) (cs : List Claim) :
    review check_c60da1b0126d_9 e cs = .matchesText ↔ applies check_c60da1b0126d_9 e cs :=
  matches_iff check_c60da1b0126d_9 e cs
example : tests check_c60da1b0126d_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第二十六条（节选）　支持汇聚非公共数据的平台接入全省一体化公共数据平台，推动公共数据与非公共数据的融合应用。
政策表述与事项
-/
def check_c60da1b0126d_26 : Rule := ⟨"", [.support], .none, "汇聚非公共数据的平台接入全省一体化公共数据平台，推动公共数据与非公共数据的融合应用"⟩
theorem rule_c60da1b0126d_26 (e : Evidence) (cs : List Claim) :
    review check_c60da1b0126d_26 e cs = .matchesText ↔ applies check_c60da1b0126d_26 e cs :=
  matches_iff check_c60da1b0126d_26 e cs
example : tests check_c60da1b0126d_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第五十八条（节选）　鼓励数据中心建设分布式可再生能源发电及储能设施，参与绿色电力交易，认购可再生能源绿色电力证书。
政策表述与事项
-/
def check_c60da1b0126d_58 : Rule := ⟨"", [.encourage], .none, "数据中心建设分布式可再生能源发电及储能设施，参与绿色电力交易，认购可再生能源绿色电力证书"⟩
theorem rule_c60da1b0126d_58 (e : Evidence) (cs : List Claim) :
    review check_c60da1b0126d_58 e cs = .matchesText ↔ applies check_c60da1b0126d_58 e cs :=
  matches_iff check_c60da1b0126d_58 e cs
example : tests check_c60da1b0126d_58 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第二十二条（节选）　支持大型企业联合研究开发机构、高等学校、中小企业组建重大创新团队、产业技术创新联盟，承担重大创新项目、建设重大创新平台。
政策表述与事项
-/
def check_e2406d99cb28_22 : Rule := ⟨"", [.support], .none, "大型企业联合研究开发机构、高等学校、中小企业组建重大创新团队、产业技术创新联盟，承担重大创新项目、建设重大创新平台"⟩
theorem rule_e2406d99cb28_22 (e : Evidence) (cs : List Claim) :
    review check_e2406d99cb28_22 e cs = .matchesText ↔ applies check_e2406d99cb28_22 e cs :=
  matches_iff check_e2406d99cb28_22 e cs
example : tests check_e2406d99cb28_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第二十七条（节选）　支持民营经济组织加强新技术应用，开展新技术、新产品、新服务、新模式应用试验，发挥技术市场、科技服务机构作用，通过多种方式推动科技成果应用推广。
政策表述与事项
-/
def check_e2406d99cb28_27 : Rule := ⟨"", [.support], .none, "民营经济组织加强新技术应用，开展新技术、新产品、新服务、新模式应用试验，发挥技术市场、科技服务机构作用，通过多种方式推动科技成果应用推广"⟩
theorem rule_e2406d99cb28_27 (e : Evidence) (cs : List Claim) :
    review check_e2406d99cb28_27 e cs = .matchesText ↔ applies check_e2406d99cb28_27 e cs :=
  matches_iff check_e2406d99cb28_27 e cs
example : tests check_e2406d99cb28_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第三十二条（节选）　县级以上人民政府支持根据产业和区域发展需要建设公共研究开发平台，为科技成果转化提供概念验证、技术集成、共性技术研究开发、中试验证和工业性试验、科技成果系统化和工程化开发、技术推广与示范、商业化开发、检验检测、标准认证、计量检定校准等服务。
政策表述与事项
-/
def check_e2406d99cb28_32 : Rule := ⟨"县级以上人民政府", [.support], .none, "根据产业和区域发展需要建设公共研究开发平台，为科技成果转化提供概念验证、技术集成、共性技术研究开发、中试验证和工业性试验、科技成果系统化和工程化开发、技术推广与示范、商业化开发、检验检测、标准认证、计量检定校准等服务"⟩
theorem rule_e2406d99cb28_32 (e : Evidence) (cs : List Claim) :
    review check_e2406d99cb28_32 e cs = .matchesText ↔ applies check_e2406d99cb28_32 e cs :=
  matches_iff check_e2406d99cb28_32 e cs
example : tests check_e2406d99cb28_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第四十四条（节选）　鼓励保险机构开发符合科技成果转化特点的保险品种，为科技成果转化提供保险服务。
政策表述与事项
-/
def check_e2406d99cb28_44 : Rule := ⟨"", [.encourage], .none, "保险机构开发符合科技成果转化特点的保险品种，为科技成果转化提供保险服务"⟩
theorem rule_e2406d99cb28_44 (e : Evidence) (cs : List Claim) :
    review check_e2406d99cb28_44 e cs = .matchesText ↔ applies check_e2406d99cb28_44 e cs :=
  matches_iff check_e2406d99cb28_44 e cs
example : tests check_e2406d99cb28_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第二十二条（节选）　鼓励面向社会公开招标，择优选定具备资质条件的养护单位，推进农村公路养护市场化。
政策表述与事项
-/
def check_9f51e910a6a9_22 : Rule := ⟨"", [.encourage], .none, "面向社会公开招标，择优选定具备资质条件的养护单位，推进农村公路养护市场化"⟩
theorem rule_9f51e910a6a9_22 (e : Evidence) (cs : List Claim) :
    review check_9f51e910a6a9_22 e cs = .matchesText ↔ applies check_9f51e910a6a9_22 e cs :=
  matches_iff check_9f51e910a6a9_22 e cs
example : tests check_9f51e910a6a9_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第十三条（节选）　引导和支持新建的畜禽养殖场、畜禽养殖小区建设沼气工程等利用和处理废弃物的环保工程。
政策表述与事项
-/
def check_fbffbd5cd8bd_13 : Rule := ⟨"", [.guide, .support], .none, "新建的畜禽养殖场、畜禽养殖小区建设沼气工程等利用和处理废弃物的环保工程"⟩
theorem rule_fbffbd5cd8bd_13 (e : Evidence) (cs : List Claim) :
    review check_fbffbd5cd8bd_13 e cs = .matchesText ↔ applies check_fbffbd5cd8bd_13 e cs :=
  matches_iff check_fbffbd5cd8bd_13 e cs
example : tests check_fbffbd5cd8bd_13 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第十七条（节选）　鼓励农产品加工企业依法加入或者领办农民专业合作社，扶持农民专业合作社兴办农产品加工企业，促进农民专业合作社实现生产、加工、销售一体化。
政策表述与事项
-/
def check_6d6745983cbc_17 : Rule := ⟨"", [.encourage], .none, "农产品加工企业依法加入或者领办农民专业合作社，扶持农民专业合作社兴办农产品加工企业，促进农民专业合作社实现生产、加工、销售一体化"⟩
theorem rule_6d6745983cbc_17 (e : Evidence) (cs : List Claim) :
    review check_6d6745983cbc_17 e cs = .matchesText ↔ applies check_6d6745983cbc_17 e cs :=
  matches_iff check_6d6745983cbc_17 e cs
example : tests check_6d6745983cbc_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第二十五条（节选）　鼓励企业在新区设立对俄事务工作机构，建立整合贸易、物流、结算等功能的营运中心。
政策表述与事项
-/
def check_f25e31399f35_25 : Rule := ⟨"", [.encourage], .none, "企业在新区设立对俄事务工作机构，建立整合贸易、物流、结算等功能的营运中心"⟩
theorem rule_f25e31399f35_25 (e : Evidence) (cs : List Claim) :
    review check_f25e31399f35_25 e cs = .matchesText ↔ applies check_f25e31399f35_25 e cs :=
  matches_iff check_f25e31399f35_25 e cs
example : tests check_f25e31399f35_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第六条（节选）　鼓励和支持企事业单位、社会组织、哲学社会科学工作者以及其他社会力量依法自主开展哲学社会科学普及活动，兴办哲学社会科学普及事业。
政策表述与事项
-/
def check_0f36afe8b8b3_6 : Rule := ⟨"", [.encourage, .support], .none, "企事业单位、社会组织、哲学社会科学工作者以及其他社会力量依法自主开展哲学社会科学普及活动，兴办哲学社会科学普及事业"⟩
theorem rule_0f36afe8b8b3_6 (e : Evidence) (cs : List Claim) :
    review check_0f36afe8b8b3_6 e cs = .matchesText ↔ applies check_0f36afe8b8b3_6 e cs :=
  matches_iff check_0f36afe8b8b3_6 e cs
example : tests check_0f36afe8b8b3_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第三十条（节选）　鼓励和支持哲学社会科学研究项目承担者推动研究成果的应用与转化，结合研究成果普及哲学社会科学知识。
政策表述与事项
-/
def check_0f36afe8b8b3_30 : Rule := ⟨"", [.encourage, .support], .none, "哲学社会科学研究项目承担者推动研究成果的应用与转化，结合研究成果普及哲学社会科学知识"⟩
theorem rule_0f36afe8b8b3_30 (e : Evidence) (cs : List Claim) :
    review check_0f36afe8b8b3_30 e cs = .matchesText ↔ applies check_0f36afe8b8b3_30 e cs :=
  matches_iff check_0f36afe8b8b3_30 e cs
example : tests check_0f36afe8b8b3_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第八条（节选）　鼓励有条件的地区建设工业资源综合利用基地、静脉产业园、大宗固体废物综合利用基地等，按照有关规定促进各类处理设施、工艺设备共用。
政策表述与资格
-/
def check_9e85cf7fb87a_8 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区建设工业资源综合利用基地、静脉产业园、大宗固体废物综合利用基地等，按照有关规定促进各类处理设施、工艺设备共用"⟩
theorem rule_9e85cf7fb87a_8 (e : Evidence) (cs : List Claim) :
    review check_9e85cf7fb87a_8 e cs = .matchesText ↔ applies check_9e85cf7fb87a_8 e cs :=
  matches_iff check_9e85cf7fb87a_8 e cs
example : tests check_9e85cf7fb87a_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第十六条（节选）　鼓励工业园区引入工业固体废物综合利用项目，推动园区内企业工业固体废物资源化利用，促进园区绿色低碳循环发展。
政策表述与事项
-/
def check_9e85cf7fb87a_16 : Rule := ⟨"", [.encourage], .none, "工业园区引入工业固体废物综合利用项目，推动园区内企业工业固体废物资源化利用，促进园区绿色低碳循环发展"⟩
theorem rule_9e85cf7fb87a_16 (e : Evidence) (cs : List Claim) :
    review check_9e85cf7fb87a_16 e cs = .matchesText ↔ applies check_9e85cf7fb87a_16 e cs :=
  matches_iff check_9e85cf7fb87a_16 e cs
example : tests check_9e85cf7fb87a_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第四十三条（节选）　鼓励农村集体经济组织及其成员盘活利用闲置宅基地和闲置住宅，通过自主经营、合作经营、委托经营等方式，发展农家乐、民宿、乡村旅游等新产业、新业态，增加经济收入，壮大农村集体经济组织实力。
政策表述与事项
-/
def check_c35184502caf_43 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织及其成员盘活利用闲置宅基地和闲置住宅，通过自主经营、合作经营、委托经营等方式，发展农家乐、民宿、乡村旅游等新产业、新业态，增加经济收入，壮大农村集体经济组织实力"⟩
theorem rule_c35184502caf_43 (e : Evidence) (cs : List Claim) :
    review check_c35184502caf_43 e cs = .matchesText ↔ applies check_c35184502caf_43 e cs :=
  matches_iff check_c35184502caf_43 e cs
example : tests check_c35184502caf_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第二十三条（节选）　鼓励煤矿采用煤与煤层气共采技术，提高煤层气抽采利用率。
政策表述与事项
-/
def check_97badc8bd6e7_23 : Rule := ⟨"", [.encourage], .none, "煤矿采用煤与煤层气共采技术，提高煤层气抽采利用率"⟩
theorem rule_97badc8bd6e7_23 (e : Evidence) (cs : List Claim) :
    review check_97badc8bd6e7_23 e cs = .matchesText ↔ applies check_97badc8bd6e7_23 e cs :=
  matches_iff check_97badc8bd6e7_23 e cs
example : tests check_97badc8bd6e7_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第十三条（节选）　鼓励企业、社会组织和个人通过整合或者改造存量企业厂房、办公和服务用房、商业设施和其他社会资源，建设或者改造为符合标准的居家和社区养老服务设施。
政策表述与事项
-/
def check_fce799a30c2e_13 : Rule := ⟨"", [.encourage], .none, "企业、社会组织和个人通过整合或者改造存量企业厂房、办公和服务用房、商业设施和其他社会资源，建设或者改造为符合标准的居家和社区养老服务设施"⟩
theorem rule_fce799a30c2e_13 (e : Evidence) (cs : List Claim) :
    review check_fce799a30c2e_13 e cs = .matchesText ↔ applies check_fce799a30c2e_13 e cs :=
  matches_iff check_fce799a30c2e_13 e cs
example : tests check_fce799a30c2e_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第十九条（节选）　鼓励和支持企业事业单位、社会组织采用推荐性标准，制定或者执行优于国家标准、行业标准、地方标准的养老服务团体标准或者企业标准。
政策表述与事项
-/
def check_fce799a30c2e_19 : Rule := ⟨"", [.encourage, .support], .none, "企业事业单位、社会组织采用推荐性标准，制定或者执行优于国家标准、行业标准、地方标准的养老服务团体标准或者企业标准"⟩
theorem rule_fce799a30c2e_19 (e : Evidence) (cs : List Claim) :
    review check_fce799a30c2e_19 e cs = .matchesText ↔ applies check_fce799a30c2e_19 e cs :=
  matches_iff check_fce799a30c2e_19 e cs
example : tests check_fce799a30c2e_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第二十一条（节选）　支持和鼓励餐饮企业、物业服务企业、单位食堂等社会力量为有需求的老年人开展集中用餐或者上门送餐服务，提供营养配餐。
政策表述与事项
-/
def check_fce799a30c2e_21 : Rule := ⟨"", [.support, .encourage], .none, "餐饮企业、物业服务企业、单位食堂等社会力量为有需求的老年人开展集中用餐或者上门送餐服务，提供营养配餐"⟩
theorem rule_fce799a30c2e_21 (e : Evidence) (cs : List Claim) :
    review check_fce799a30c2e_21 e cs = .matchesText ↔ applies check_fce799a30c2e_21 e cs :=
  matches_iff check_fce799a30c2e_21 e cs
example : tests check_fce799a30c2e_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第二十四条（节选）　鼓励基层医疗卫生机构以及具备服务能力的居家和社区养老服务组织，开展老年人能力评估，为老年人提供健康管理服务。
政策表述与事项
-/
def check_fce799a30c2e_24 : Rule := ⟨"", [.encourage], .none, "基层医疗卫生机构以及具备服务能力的居家和社区养老服务组织，开展老年人能力评估，为老年人提供健康管理服务"⟩
theorem rule_fce799a30c2e_24 (e : Evidence) (cs : List Claim) :
    review check_fce799a30c2e_24 e cs = .matchesText ↔ applies check_fce799a30c2e_24 e cs :=
  matches_iff check_fce799a30c2e_24 e cs
example : tests check_fce799a30c2e_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第三十条（节选）　鼓励和支持高等学校、职业学校和培训机构开设养老服务相关专业（课程）和设置培训项目，在居家和社区养老服务组织设立实习实训基地，培养培训专业人才。
政策表述与事项
-/
def check_fce799a30c2e_30 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、职业学校和培训机构开设养老服务相关专业（课程）和设置培训项目，在居家和社区养老服务组织设立实习实训基地，培养培训专业人才"⟩
theorem rule_fce799a30c2e_30 (e : Evidence) (cs : List Claim) :
    review check_fce799a30c2e_30 e cs = .matchesText ↔ applies check_fce799a30c2e_30 e cs :=
  matches_iff check_fce799a30c2e_30 e cs
example : tests check_fce799a30c2e_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第七条（节选）　鼓励国家机关、企业事业单位、人民团体、群众团体、基层群众性自治组织和其他组织参与志愿服务活动，建立健全多元化志愿服务激励机制，为开展志愿服务提供便利条件。
政策表述与事项
-/
def check_73d48fc7b4ed_7 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、人民团体、群众团体、基层群众性自治组织和其他组织参与志愿服务活动，建立健全多元化志愿服务激励机制，为开展志愿服务提供便利条件"⟩
theorem rule_73d48fc7b4ed_7 (e : Evidence) (cs : List Claim) :
    review check_73d48fc7b4ed_7 e cs = .matchesText ↔ applies check_73d48fc7b4ed_7 e cs :=
  matches_iff check_73d48fc7b4ed_7 e cs
example : tests check_73d48fc7b4ed_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第十六条（节选）　鼓励和支持定期或者在举行重大志愿服务活动时，组织志愿者进行宣誓，推广志愿者誓词。
政策表述与事项
-/
def check_73d48fc7b4ed_16 : Rule := ⟨"", [.encourage, .support], .none, "定期或者在举行重大志愿服务活动时，组织志愿者进行宣誓，推广志愿者誓词"⟩
theorem rule_73d48fc7b4ed_16 (e : Evidence) (cs : List Claim) :
    review check_73d48fc7b4ed_16 e cs = .matchesText ↔ applies check_73d48fc7b4ed_16 e cs :=
  matches_iff check_73d48fc7b4ed_16 e cs
example : tests check_73d48fc7b4ed_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第三十四条（节选）　鼓励志愿服务组织与相关组织、机构合作打造志愿服务项目，开展适宜的志愿服务活动。
政策表述与事项
-/
def check_73d48fc7b4ed_34 : Rule := ⟨"", [.encourage], .none, "志愿服务组织与相关组织、机构合作打造志愿服务项目，开展适宜的志愿服务活动"⟩
theorem rule_73d48fc7b4ed_34 (e : Evidence) (cs : List Claim) :
    review check_73d48fc7b4ed_34 e cs = .matchesText ↔ applies check_73d48fc7b4ed_34 e cs :=
  matches_iff check_73d48fc7b4ed_34 e cs
example : tests check_73d48fc7b4ed_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第三十八条（节选）　鼓励依法设立志愿服务基金会，依法发展志愿服务发展基金。
政策表述与事项
-/
def check_73d48fc7b4ed_38 : Rule := ⟨"", [.encourage], .none, "依法设立志愿服务基金会，依法发展志愿服务发展基金"⟩
theorem rule_73d48fc7b4ed_38 (e : Evidence) (cs : List Claim) :
    review check_73d48fc7b4ed_38 e cs = .matchesText ↔ applies check_73d48fc7b4ed_38 e cs :=
  matches_iff check_73d48fc7b4ed_38 e cs
example : tests check_73d48fc7b4ed_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第四十四条（节选）　鼓励和支持将志愿精神融入社会规范，体现到市民公约、居民公约、村规民约、行业规章、团体章程之中，推动形成崇尚志愿服务的社会氛围。
政策表述与事项
-/
def check_73d48fc7b4ed_44 : Rule := ⟨"", [.encourage, .support], .none, "将志愿精神融入社会规范，体现到市民公约、居民公约、村规民约、行业规章、团体章程之中，推动形成崇尚志愿服务的社会氛围"⟩
theorem rule_73d48fc7b4ed_44 (e : Evidence) (cs : List Claim) :
    review check_73d48fc7b4ed_44 e cs = .matchesText ↔ applies check_73d48fc7b4ed_44 e cs :=
  matches_iff check_73d48fc7b4ed_44 e cs
example : tests check_73d48fc7b4ed_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第四十五条（节选）　鼓励和支持高等学校、科研院所等建立志愿服务培训基地，培养志愿者骨干、志愿服务管理人才。
政策表述与事项
-/
def check_73d48fc7b4ed_45 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研院所等建立志愿服务培训基地，培养志愿者骨干、志愿服务管理人才"⟩
theorem rule_73d48fc7b4ed_45 (e : Evidence) (cs : List Claim) :
    review check_73d48fc7b4ed_45 e cs = .matchesText ↔ applies check_73d48fc7b4ed_45 e cs :=
  matches_iff check_73d48fc7b4ed_45 e cs
example : tests check_73d48fc7b4ed_45 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第九条（节选）　引导行业协会、商会、中介机构等社会力量共同吸引投资，推动投资促进主体多元化。
政策表述与事项
-/
def check_bd7007b3b854_9 : Rule := ⟨"", [.guide], .none, "行业协会、商会、中介机构等社会力量共同吸引投资，推动投资促进主体多元化"⟩
theorem rule_bd7007b3b854_9 (e : Evidence) (cs : List Claim) :
    review check_bd7007b3b854_9 e cs = .matchesText ↔ applies check_bd7007b3b854_9 e cs :=
  matches_iff check_bd7007b3b854_9 e cs
example : tests check_bd7007b3b854_9 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第二十八条（节选）　鼓励金融机构创新信用融资服务和产品，扩大信用贷款规模，提升投资项目信贷便利度；
政策表述与事项
-/
def check_bd7007b3b854_28 : Rule := ⟨"", [.encourage], .none, "金融机构创新信用融资服务和产品，扩大信用贷款规模，提升投资项目信贷便利度"⟩
theorem rule_bd7007b3b854_28 (e : Evidence) (cs : List Claim) :
    review check_bd7007b3b854_28 e cs = .matchesText ↔ applies check_bd7007b3b854_28 e cs :=
  matches_iff check_bd7007b3b854_28 e cs
example : tests check_bd7007b3b854_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第四十四条（节选）　鼓励有条件的机关、团体、企业事业单位和其他组织开展数字档案室建设，提升本单位的档案信息化水平。
政策表述与资格
-/
def check_ed81c7c294a7_44 : Rule := ⟨"", [.encourage], .qualification "有条件的", "机关、团体、企业事业单位和其他组织开展数字档案室建设，提升本单位的档案信息化水平"⟩
theorem rule_ed81c7c294a7_44 (e : Evidence) (cs : List Claim) :
    review check_ed81c7c294a7_44 e cs = .matchesText ↔ applies check_ed81c7c294a7_44 e cs :=
  matches_iff check_ed81c7c294a7_44 e cs
example : tests check_ed81c7c294a7_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《黑龙江省森林植物园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce
原文节选
第七条（节选）　鼓励国内外有关单位和个人采取合资、合作、捐赠、认养等形式，参与植物园的保护以及与植物园发展规划相一致的建设。
政策表述与事项
-/
def check_8ee4c4ac4371_7 : Rule := ⟨"", [.encourage], .none, "国内外有关单位和个人采取合资、合作、捐赠、认养等形式，参与植物园的保护以及与植物园发展规划相一致的建设"⟩
theorem rule_8ee4c4ac4371_7 (e : Evidence) (cs : List Claim) :
    review check_8ee4c4ac4371_7 e cs = .matchesText ↔ applies check_8ee4c4ac4371_7 e cs :=
  matches_iff check_8ee4c4ac4371_7 e cs
example : tests check_8ee4c4ac4371_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第四十七条（节选）　鼓励保险机构开发适应民营经济组织分散风险、补偿损失的保险产品，开展贷款保证保险和信用保险业务，提高民营经济组织贷款保证保险和信用保险覆盖率。
政策表述与事项
-/
def check_ed5cd00fb3b2_47 : Rule := ⟨"", [.encourage], .none, "保险机构开发适应民营经济组织分散风险、补偿损失的保险产品，开展贷款保证保险和信用保险业务，提高民营经济组织贷款保证保险和信用保险覆盖率"⟩
theorem rule_ed5cd00fb3b2_47 (e : Evidence) (cs : List Claim) :
    review check_ed5cd00fb3b2_47 e cs = .matchesText ↔ applies check_ed5cd00fb3b2_47 e cs :=
  matches_iff check_ed5cd00fb3b2_47 e cs
example : tests check_ed5cd00fb3b2_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第五十三条（节选）　支持引导民营经济组织加强风险防范管理，建立覆盖战略、规划、投资融资、市场运营等各领域的全面风险管理体系。
政策表述与事项
-/
def check_ed5cd00fb3b2_53 : Rule := ⟨"", [.support, .guide], .none, "民营经济组织加强风险防范管理，建立覆盖战略、规划、投资融资、市场运营等各领域的全面风险管理体系"⟩
theorem rule_ed5cd00fb3b2_53 (e : Evidence) (cs : List Claim) :
    review check_ed5cd00fb3b2_53 e cs = .matchesText ↔ applies check_ed5cd00fb3b2_53 e cs :=
  matches_iff check_ed5cd00fb3b2_53 e cs
example : tests check_ed5cd00fb3b2_53 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第十七条（节选）　鼓励互联网信息服务提供者通过网站和移动互联网应用程序等渠道，从事公众气象预报传播服务。
政策表述与事项
-/
def check_c50aadf5543a_17 : Rule := ⟨"", [.encourage], .none, "互联网信息服务提供者通过网站和移动互联网应用程序等渠道，从事公众气象预报传播服务"⟩
theorem rule_c50aadf5543a_17 (e : Evidence) (cs : List Claim) :
    review check_c50aadf5543a_17 e cs = .matchesText ↔ applies check_c50aadf5543a_17 e cs :=
  matches_iff check_c50aadf5543a_17 e cs
example : tests check_c50aadf5543a_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第十九条（节选）　鼓励非公众气象信息服务单位观测、收集气象信息，并按照国家有关规定汇交给气象主管机构所属的气象台站使用。
政策表述与事项
-/
def check_c50aadf5543a_19 : Rule := ⟨"", [.encourage], .none, "非公众气象信息服务单位观测、收集气象信息，并按照国家有关规定汇交给气象主管机构所属的气象台站使用"⟩
theorem rule_c50aadf5543a_19 (e : Evidence) (cs : List Claim) :
    review check_c50aadf5543a_19 e cs = .matchesText ↔ applies check_c50aadf5543a_19 e cs :=
  matches_iff check_c50aadf5543a_19 e cs
example : tests check_c50aadf5543a_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第二十七条（节选）　鼓励气象信息服务单位建立气象信息服务行业组织，制定行业自律制度和执业准则，实行行业自律管理，并接受气象主管机构的监督和指导。
政策表述与事项
-/
def check_c50aadf5543a_27 : Rule := ⟨"", [.encourage], .none, "气象信息服务单位建立气象信息服务行业组织，制定行业自律制度和执业准则，实行行业自律管理，并接受气象主管机构的监督和指导"⟩
theorem rule_c50aadf5543a_27 (e : Evidence) (cs : List Claim) :
    review check_c50aadf5543a_27 e cs = .matchesText ↔ applies check_c50aadf5543a_27 e cs :=
  matches_iff check_c50aadf5543a_27 e cs
example : tests check_c50aadf5543a_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第八条（节选）　鼓励和支持群团组织、事业单位、社会组织在司法行政部门指导下，依法提供法律援助。
政策表述与事项
-/
def check_f3f7af0b30d0_8 : Rule := ⟨"", [.encourage, .support], .none, "群团组织、事业单位、社会组织在司法行政部门指导下，依法提供法律援助"⟩
theorem rule_f3f7af0b30d0_8 (e : Evidence) (cs : List Claim) :
    review check_f3f7af0b30d0_8 e cs = .matchesText ↔ applies check_f3f7af0b30d0_8 e cs :=
  matches_iff check_f3f7af0b30d0_8 e cs
example : tests check_f3f7af0b30d0_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第五十六条（节选）　鼓励经营者建立方便快捷的消费投诉处理机制，采用和解的方式与消费者协商解决争议。
政策表述与事项
-/
def check_5f56872ff003_56 : Rule := ⟨"", [.encourage], .none, "经营者建立方便快捷的消费投诉处理机制，采用和解的方式与消费者协商解决争议"⟩
theorem rule_5f56872ff003_56 (e : Evidence) (cs : List Claim) :
    review check_5f56872ff003_56 e cs = .matchesText ↔ applies check_5f56872ff003_56 e cs :=
  matches_iff check_5f56872ff003_56 e cs
example : tests check_5f56872ff003_56 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第五十八条（节选）　鼓励经营者在经营场所张贴、悬挂标识或者在服务单据、信誉卡等消费凭证上承诺，一旦消费者与经营者发生纠纷，双方和解不成的，经营者同意纠纷由双方选定的仲裁委员会解决。
政策表述与事项
-/
def check_5f56872ff003_58 : Rule := ⟨"", [.encourage], .none, "经营者在经营场所张贴、悬挂标识或者在服务单据、信誉卡等消费凭证上承诺，一旦消费者与经营者发生纠纷，双方和解不成的，经营者同意纠纷由双方选定的仲裁委员会解决"⟩
theorem rule_5f56872ff003_58 (e : Evidence) (cs : List Claim) :
    review check_5f56872ff003_58 e cs = .matchesText ↔ applies check_5f56872ff003_58 e cs :=
  matches_iff check_5f56872ff003_58 e cs
example : tests check_5f56872ff003_58 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第五十九条（节选）　鼓励仲裁机构对小额消费争议，减免仲裁费用。
政策表述与事项
-/
def check_5f56872ff003_59 : Rule := ⟨"", [.encourage], .none, "仲裁机构对小额消费争议，减免仲裁费用"⟩
theorem rule_5f56872ff003_59 (e : Evidence) (cs : List Claim) :
    review check_5f56872ff003_59 e cs = .matchesText ↔ applies check_5f56872ff003_59 e cs :=
  matches_iff check_5f56872ff003_59 e cs
example : tests check_5f56872ff003_59 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第九条（节选）　倡导全社会尊重和优待消防救援人员，保障消防救援人员享有与其职业特点、担负职责使命和所做贡献相称的荣誉和权益。
政策表述与事项
-/
def check_b3b514684164_9 : Rule := ⟨"", [.advocate], .none, "全社会尊重和优待消防救援人员，保障消防救援人员享有与其职业特点、担负职责使命和所做贡献相称的荣誉和权益"⟩
theorem rule_b3b514684164_9 (e : Evidence) (cs : List Claim) :
    review check_b3b514684164_9 e cs = .matchesText ↔ applies check_b3b514684164_9 e cs :=
  matches_iff check_b3b514684164_9 e cs
example : tests check_b3b514684164_9 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第八条（节选）　鼓励电梯生产、使用、维护保养等单位采用物联网、大数据等先进技术和信息化手段，提高电梯安全性能和管理水平。
政策表述与事项
-/
def check_d706d33accc0_8 : Rule := ⟨"", [.encourage], .none, "电梯生产、使用、维护保养等单位采用物联网、大数据等先进技术和信息化手段，提高电梯安全性能和管理水平"⟩
theorem rule_d706d33accc0_8 (e : Evidence) (cs : List Claim) :
    review check_d706d33accc0_8 e cs = .matchesText ↔ applies check_d706d33accc0_8 e cs :=
  matches_iff check_d706d33accc0_8 e cs
example : tests check_d706d33accc0_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第九条（节选）　鼓励和支持中国（黑龙江）自由贸易试验区、哈大齐国家自主创新示范区等在知识产权转化、质押融资、综合执法、涉外维权，高价值知识产权培育，重点领域知识产权保护等方面先行先试，发挥示范引领作用。
政策表述与事项
-/
def check_7035628d2f11_9 : Rule := ⟨"", [.encourage, .support], .none, "中国（黑龙江）自由贸易试验区、哈大齐国家自主创新示范区等在知识产权转化、质押融资、综合执法、涉外维权，高价值知识产权培育，重点领域知识产权保护等方面先行先试，发挥示范引领作用"⟩
theorem rule_7035628d2f11_9 (e : Evidence) (cs : List Claim) :
    review check_7035628d2f11_9 e cs = .matchesText ↔ applies check_7035628d2f11_9 e cs :=
  matches_iff check_7035628d2f11_9 e cs
example : tests check_7035628d2f11_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第四十八条（节选）　鼓励公证机构、法律服务机构、知识产权服务机构创新服务方式，优化业务流程，依托电子签名、数据加密、时间戳等技术，提供原创作品保护、数据知识产权存证取证、维权援助、诉讼代理等专业化服务。
政策表述与事项
-/
def check_7035628d2f11_48 : Rule := ⟨"", [.encourage], .none, "公证机构、法律服务机构、知识产权服务机构创新服务方式，优化业务流程，依托电子签名、数据加密、时间戳等技术，提供原创作品保护、数据知识产权存证取证、维权援助、诉讼代理等专业化服务"⟩
theorem rule_7035628d2f11_48 (e : Evidence) (cs : List Claim) :
    review check_7035628d2f11_48 e cs = .matchesText ↔ applies check_7035628d2f11_48 e cs :=
  matches_iff check_7035628d2f11_48 e cs
example : tests check_7035628d2f11_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第三十四条（节选）　鼓励行业协会、商会依据章程对守信会员采取重点推荐、提升会员级别等措施，对失信会员采取降低会员级别、取消会员资格等措施。
政策表述与事项
-/
def check_2d20dc786b57_34 : Rule := ⟨"", [.encourage], .none, "行业协会、商会依据章程对守信会员采取重点推荐、提升会员级别等措施，对失信会员采取降低会员级别、取消会员资格等措施"⟩
theorem rule_2d20dc786b57_34 (e : Evidence) (cs : List Claim) :
    review check_2d20dc786b57_34 e cs = .matchesText ↔ applies check_2d20dc786b57_34 e cs :=
  matches_iff check_2d20dc786b57_34 e cs
example : tests check_2d20dc786b57_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第五十九条（节选）　鼓励高等院校或者中等、初等职业教育学校开设社会矛盾纠纷多元化解专业或者培训课程，培养专业化的调解人才。
政策表述与事项
-/
def check_982cf178c284_59 : Rule := ⟨"", [.encourage], .none, "高等院校或者中等、初等职业教育学校开设社会矛盾纠纷多元化解专业或者培训课程，培养专业化的调解人才"⟩
theorem rule_982cf178c284_59 (e : Evidence) (cs : List Claim) :
    review check_982cf178c284_59 e cs = .matchesText ↔ applies check_982cf178c284_59 e cs :=
  matches_iff check_982cf178c284_59 e cs
example : tests check_982cf178c284_59 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第十五条（节选）　鼓励和支持企业、高等学校、科学技术研究开发机构等引进、消化国外先进技术，与境外企业、机构联合建立技术创新平台、科学技术研究开发机构、科学技术产业园区。
政策表述与事项
-/
def check_93e5f2919bfa_15 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等学校、科学技术研究开发机构等引进、消化国外先进技术，与境外企业、机构联合建立技术创新平台、科学技术研究开发机构、科学技术产业园区"⟩
theorem rule_93e5f2919bfa_15 (e : Evidence) (cs : List Claim) :
    review check_93e5f2919bfa_15 e cs = .matchesText ↔ applies check_93e5f2919bfa_15 e cs :=
  matches_iff check_93e5f2919bfa_15 e cs
example : tests check_93e5f2919bfa_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第四十九条（节选）　鼓励科学技术人员自由探索、勇于承担风险，培育宽容失败的社会氛围。
政策表述与事项
-/
def check_93e5f2919bfa_49 : Rule := ⟨"", [.encourage], .none, "科学技术人员自由探索、勇于承担风险，培育宽容失败的社会氛围"⟩
theorem rule_93e5f2919bfa_49 (e : Evidence) (cs : List Claim) :
    review check_93e5f2919bfa_49 e cs = .matchesText ↔ applies check_93e5f2919bfa_49 e cs :=
  matches_iff check_93e5f2919bfa_49 e cs
example : tests check_93e5f2919bfa_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第十一条（节选）　倡导赡养人为有走失风险的老年人配备信息卡、定位手环等防走失物品。
政策表述与事项
-/
def check_73a0691bbe17_11 : Rule := ⟨"", [.advocate], .none, "赡养人为有走失风险的老年人配备信息卡、定位手环等防走失物品"⟩
theorem rule_73a0691bbe17_11 (e : Evidence) (cs : List Claim) :
    review check_73a0691bbe17_11 e cs = .matchesText ↔ applies check_73a0691bbe17_11 e cs :=
  matches_iff check_73a0691bbe17_11 e cs
example : tests check_73a0691bbe17_11 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第二十三条（节选）　鼓励、支持重点用能单位对低效中、小燃煤工业锅炉（窑炉）、电机系统、能量系统进行节能改造，采用热电联产，余热、余压利用、洁净煤以及先进的用能监测和控制技术。
政策表述与事项
-/
def check_bfb2189f743e_23 : Rule := ⟨"", [.encourage, .support], .none, "重点用能单位对低效中、小燃煤工业锅炉（窑炉）、电机系统、能量系统进行节能改造，采用热电联产，余热、余压利用、洁净煤以及先进的用能监测和控制技术"⟩
theorem rule_bfb2189f743e_23 (e : Evidence) (cs : List Claim) :
    review check_bfb2189f743e_23 e cs = .matchesText ↔ applies check_bfb2189f743e_23 e cs :=
  matches_iff check_bfb2189f743e_23 e cs
example : tests check_bfb2189f743e_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第二十四条（节选）　鼓励重点用能单位制定严于国家标准、行业标准或者地方标准的单位产品能耗限额企业标准，并分别报送所在地的标准化行政主管部门、同级管理节能工作的部门和有关部门备案、存档。
政策表述与事项
-/
def check_bfb2189f743e_24 : Rule := ⟨"", [.encourage], .none, "重点用能单位制定严于国家标准、行业标准或者地方标准的单位产品能耗限额企业标准，并分别报送所在地的标准化行政主管部门、同级管理节能工作的部门和有关部门备案、存档"⟩
theorem rule_bfb2189f743e_24 (e : Evidence) (cs : List Claim) :
    review check_bfb2189f743e_24 e cs = .matchesText ↔ applies check_bfb2189f743e_24 e cs :=
  matches_iff check_bfb2189f743e_24 e cs
example : tests check_bfb2189f743e_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第三十八条（节选）　鼓励在新建建筑和既有建筑节能改造中使用新型墙体材料等节能建筑材料和节能设备，安装和使用太阳能等可再生能源利用系统。
政策表述与事项
-/
def check_bfb2189f743e_38 : Rule := ⟨"", [.encourage], .none, "在新建建筑和既有建筑节能改造中使用新型墙体材料等节能建筑材料和节能设备，安装和使用太阳能等可再生能源利用系统"⟩
theorem rule_bfb2189f743e_38 (e : Evidence) (cs : List Claim) :
    review check_bfb2189f743e_38 e cs = .matchesText ↔ applies check_bfb2189f743e_38 e cs :=
  matches_iff check_bfb2189f743e_38 e cs
example : tests check_bfb2189f743e_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第四十二条（节选）　鼓励大宗、大吨位货物优先使用节能、低耗的运输方式，提高运输工具利用效率。
政策表述与事项
-/
def check_bfb2189f743e_42 : Rule := ⟨"", [.encourage], .none, "大宗、大吨位货物优先使用节能、低耗的运输方式，提高运输工具利用效率"⟩
theorem rule_bfb2189f743e_42 (e : Evidence) (cs : List Claim) :
    review check_bfb2189f743e_42 e cs = .matchesText ↔ applies check_bfb2189f743e_42 e cs :=
  matches_iff check_bfb2189f743e_42 e cs
example : tests check_bfb2189f743e_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第五十二条（节选）　鼓励、支持日光节能温室、太阳能保温畜禽舍和节能锅炉等技术的推广应用，降低农业生产能耗。
政策表述与事项
-/
def check_bfb2189f743e_52 : Rule := ⟨"", [.encourage, .support], .none, "日光节能温室、太阳能保温畜禽舍和节能锅炉等技术的推广应用，降低农业生产能耗"⟩
theorem rule_bfb2189f743e_52 (e : Evidence) (cs : List Claim) :
    review check_bfb2189f743e_52 e cs = .matchesText ↔ applies check_bfb2189f743e_52 e cs :=
  matches_iff check_bfb2189f743e_52 e cs
example : tests check_bfb2189f743e_52 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第六十条（节选）　鼓励、引导农民住宅、农村公共设施等应用节能替代建材和太阳能利用技术，建设节能房和太阳房，使用太阳能热水器和太阳能光伏发电产品，加快推广省柴灶、节能炕、燃池和节能炉等农村生活节能技术。
政策表述与事项
-/
def check_bfb2189f743e_60 : Rule := ⟨"", [.encourage, .guide], .none, "农民住宅、农村公共设施等应用节能替代建材和太阳能利用技术，建设节能房和太阳房，使用太阳能热水器和太阳能光伏发电产品，加快推广省柴灶、节能炕、燃池和节能炉等农村生活节能技术"⟩
theorem rule_bfb2189f743e_60 (e : Evidence) (cs : List Claim) :
    review check_bfb2189f743e_60 e cs = .matchesText ↔ applies check_bfb2189f743e_60 e cs :=
  matches_iff check_bfb2189f743e_60 e cs
example : tests check_bfb2189f743e_60 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第六条（节选）　鼓励和支持多种所有制形式的企业发展快递业务，满足社会各方面的需要。
政策表述与事项
-/
def check_1189bf0ba1b8_6 : Rule := ⟨"", [.encourage, .support], .none, "多种所有制形式的企业发展快递业务，满足社会各方面的需要"⟩
theorem rule_1189bf0ba1b8_6 (e : Evidence) (cs : List Claim) :
    review check_1189bf0ba1b8_6 e cs = .matchesText ↔ applies check_1189bf0ba1b8_6 e cs :=
  matches_iff check_1189bf0ba1b8_6 e cs
example : tests check_1189bf0ba1b8_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第四十条（节选）　鼓励结合农业、林业、畜牧业结构调整，以公司加农户等多种形式建设沙区灌木林、药材和牧草基地，实行集约经营。
政策表述与事项
-/
def check_f772b2d3d01d_40 : Rule := ⟨"", [.encourage], .none, "结合农业、林业、畜牧业结构调整，以公司加农户等多种形式建设沙区灌木林、药材和牧草基地，实行集约经营"⟩
theorem rule_f772b2d3d01d_40 (e : Evidence) (cs : List Claim) :
    review check_f772b2d3d01d_40 e cs = .matchesText ↔ applies check_f772b2d3d01d_40 e cs :=
  matches_iff check_f772b2d3d01d_40 e cs
example : tests check_f772b2d3d01d_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文节选
第六条（节选）　鼓励和支持社会力量通过投资开发、产业共建、人才培养、科技推广、资源保护、文化传承、旅游开发、捐资捐助等途径和方式，参与革命老区振兴发展。
政策表述与事项
-/
def check_1c689c164d0a_6 : Rule := ⟨"", [.encourage, .support], .none, "社会力量通过投资开发、产业共建、人才培养、科技推广、资源保护、文化传承、旅游开发、捐资捐助等途径和方式，参与革命老区振兴发展"⟩
theorem rule_1c689c164d0a_6 (e : Evidence) (cs : List Claim) :
    review check_1c689c164d0a_6 e cs = .matchesText ↔ applies check_1c689c164d0a_6 e cs :=
  matches_iff check_1c689c164d0a_6 e cs
example : tests check_1c689c164d0a_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第三十四条（节选）　鼓励食品生产企业将企业文化、产品详情、原料投入、监督检查等信息设置成二维码，在包装上进行标注，推动实现食品信息可追溯、可查询、可监督。
政策表述与事项
-/
def check_0060519ef94d_34 : Rule := ⟨"", [.encourage], .none, "食品生产企业将企业文化、产品详情、原料投入、监督检查等信息设置成二维码，在包装上进行标注，推动实现食品信息可追溯、可查询、可监督"⟩
theorem rule_0060519ef94d_34 (e : Evidence) (cs : List Claim) :
    review check_0060519ef94d_34 e cs = .matchesText ↔ applies check_0060519ef94d_34 e cs :=
  matches_iff check_0060519ef94d_34 e cs
example : tests check_0060519ef94d_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第三十八条（节选）　鼓励食品生产经营者按照技术规范要求安装智慧化视频监控设备，并接入食品安全监督管理服务平台。
政策表述与事项
-/
def check_0060519ef94d_38 : Rule := ⟨"", [.encourage], .none, "食品生产经营者按照技术规范要求安装智慧化视频监控设备，并接入食品安全监督管理服务平台"⟩
theorem rule_0060519ef94d_38 (e : Evidence) (cs : List Claim) :
    review check_0060519ef94d_38 e cs = .matchesText ↔ applies check_0060519ef94d_38 e cs :=
  matches_iff check_0060519ef94d_38 e cs
example : tests check_0060519ef94d_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第六十五条（节选）　鼓励和支持企业、科研院校、农民合作社进行绿色食品和有机食品研发、产业发展、产品精深加工等活动，建设省级和区域绿色食品、有机食品批发交易中心，设立绿色食品、有机食品专营店，开展绿色食品、有机食品电子商务，培育绿色食品、有机食品品牌。
政策表述与事项
-/
def check_0060519ef94d_65 : Rule := ⟨"", [.encourage, .support], .none, "企业、科研院校、农民合作社进行绿色食品和有机食品研发、产业发展、产品精深加工等活动，建设省级和区域绿色食品、有机食品批发交易中心，设立绿色食品、有机食品专营店，开展绿色食品、有机食品电子商务，培育绿色食品、有机食品品牌"⟩
theorem rule_0060519ef94d_65 (e : Evidence) (cs : List Claim) :
    review check_0060519ef94d_65 e cs = .matchesText ↔ applies check_0060519ef94d_65 e cs :=
  matches_iff check_0060519ef94d_65 e cs
example : tests check_0060519ef94d_65 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
