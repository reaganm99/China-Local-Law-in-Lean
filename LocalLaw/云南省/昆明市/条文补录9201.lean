import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第二条（节选）　本规定所称代表议案，是指市人民代表大会会议期间10名以上的代表联名，向市人民代表大会提出的属于市人民代表大会职权范围内的议事原案。
术语与末尾属类同一对象核对
-/
def check_d6e0292b4402_2 : Rule :=
  ⟨"代表议案", "市人民代表大会会议期间10名以上的代表联名，向市人民代表大会提出的属于市人民代表大会职权范围内", "议事原案", none⟩
theorem rule_d6e0292b4402_2 (e : Evidence) :
    positive (review check_d6e0292b4402_2 e) ↔ confirmed check_d6e0292b4402_2 e :=
  positive_iff check_d6e0292b4402_2 e
example : tests check_d6e0292b4402_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第五十六条（节选）　（一）养老机构，是指依法设立并办理登记、备案的为老年人提供集中居住和照料服务的机构。
分项释义同一对象核对
-/
def check_314241a8136c_56 : Rule :=
  ⟨"养老机构", "依法设立并办理登记、备案的为老年人提供集中居住和照料服务", "机构", none⟩
theorem rule_314241a8136c_56 (e : Evidence) :
    positive (review check_314241a8136c_56 e) ↔ confirmed check_314241a8136c_56 e :=
  positive_iff check_314241a8136c_56 e
example : tests check_314241a8136c_56 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第二条（节选）　本条例所称再生资源，是指在社会生产和生活消费过程中产生的，已经失去原有全部或者部分使用价值，经过回收、加工处理，使其重新获得使用价值的废弃物；
术语与末尾属类同一对象核对
-/
def check_95439ec4bd5f_2 : Rule :=
  ⟨"再生资源", "在社会生产和生活消费过程中产生的，已经失去原有全部或者部分使用价值，经过回收、加工处理，使其重新获得使用价值", "废弃物", none⟩
theorem rule_95439ec4bd5f_2 (e : Evidence) :
    positive (review check_95439ec4bd5f_2 e) ↔ confirmed check_95439ec4bd5f_2 e :=
  positive_iff check_95439ec4bd5f_2 e
example : tests check_95439ec4bd5f_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第五十六条（节选）　（三）城镇排水与污水处理设施，是指排放、接纳、输送、处理雨水和污水的设施，包括排水管网（含具有排水功能的沟渠）、泵站、闸门、调蓄池、城镇污水处理设施等及其附属设施。
释义及其明列示例核对
-/
def check_b731d81dfe0d_56 : Rule :=
  ⟨"城镇排水与污水处理设施", "排放、接纳、输送、处理雨水和污水", "设施", some "排水管网（含具有排水功能的沟渠）、泵站、闸门、调蓄池、城镇污水处理设施等及其附属设施"⟩
theorem rule_b731d81dfe0d_56 (e : Evidence) :
    positive (review check_b731d81dfe0d_56 e) ↔ confirmed check_b731d81dfe0d_56 e :=
  positive_iff check_b731d81dfe0d_56 e
example : tests check_b731d81dfe0d_56 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第二条（节选）　本条例所称工会劳动法律监督，是指各级工会依法对劳动法律、法规执行情况进行的有组织的群众监督。
术语与末尾属类同一对象核对
-/
def check_34dc228e38ec_2 : Rule :=
  ⟨"工会劳动法律监督", "各级工会依法对劳动法律、法规执行情况进行的有组织", "群众监督", none⟩
theorem rule_34dc228e38ec_2 (e : Evidence) :
    positive (review check_34dc228e38ec_2 e) ↔ confirmed check_34dc228e38ec_2 e :=
  positive_iff check_34dc228e38ec_2 e
example : tests check_34dc228e38ec_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第三条（节选）　本条例所称工资，是指用人单位根据劳动关系，以货币形式支付给劳动者的劳动报酬。
术语与末尾属类同一对象核对
-/
def check_3aa9a383fe68_3 : Rule :=
  ⟨"工资", "用人单位根据劳动关系，以货币形式支付给劳动者", "劳动报酬", none⟩
theorem rule_3aa9a383fe68_3 (e : Evidence) :
    positive (review check_3aa9a383fe68_3 e) ↔ confirmed check_3aa9a383fe68_3 e :=
  positive_iff check_3aa9a383fe68_3 e
example : tests check_3aa9a383fe68_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第三条（节选）　本条例所称国家工作人员，是指国家机关、国有公司、企业、事业单位、人民团体中从事公务的人员和国家机关、国有公司、企业、事业单位委派到非国有公司、企业、事业单位、社会团体从事公务的人员以及其他依照法律从事公务的人员。
术语与末尾属类同一对象核对
-/
def check_42ecadf79dfa_3 : Rule :=
  ⟨"国家工作人员", "国家机关、国有公司、企业、事业单位、人民团体中从事公务的人员和国家机关、国有公司、企业、事业单位委派到非国有公司、企业、事业单位、社会团体从事公务的人员以及其他依照法律从事公务", "人员", none⟩
theorem rule_42ecadf79dfa_3 (e : Evidence) :
    positive (review check_42ecadf79dfa_3 e) ↔ confirmed check_42ecadf79dfa_3 e :=
  positive_iff check_42ecadf79dfa_3 e
example : tests check_42ecadf79dfa_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
