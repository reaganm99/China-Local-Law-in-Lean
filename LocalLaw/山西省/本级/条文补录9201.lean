import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第二条（节选）　本条例所称农民工，是指到城市务工或者在乡镇企业就业的户籍在农村的劳动者。
术语与末尾属类同一对象核对
-/
def check_18d161dd8ce5_2 : Rule :=
  ⟨"农民工", "到城市务工或者在乡镇企业就业的户籍在农村", "劳动者", none⟩
theorem rule_18d161dd8ce5_2 (e : Evidence) :
    positive (review check_18d161dd8ce5_2 e) ↔ confirmed check_18d161dd8ce5_2 e :=
  positive_iff check_18d161dd8ce5_2 e
example : tests check_18d161dd8ce5_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山西省政务数据管理与应用办法》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54
原文节选
第二十四条（节选）　（二）政务服务实施机构，是指各级人民政府、县级以上人民政府所属部门、列入党群工作机构序列但依法承担行政职能的部门以及法律、法规授权的具有公共管理和服务职能的组织。
分项释义同一对象核对
-/
def check_85f02f3fc469_24 : Rule :=
  ⟨"政务服务实施机构", "各级人民政府、县级以上人民政府所属部门、列入党群工作机构序列但依法承担行政职能的部门以及法律、法规授权的具有公共管理和服务职能", "组织", none⟩
theorem rule_85f02f3fc469_24 (e : Evidence) :
    positive (review check_85f02f3fc469_24 e) ↔ confirmed check_85f02f3fc469_24 e :=
  positive_iff check_85f02f3fc469_24 e
example : tests check_85f02f3fc469_24 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第三十三条（节选）　本条例所称气象灾害，是指由于干旱、冰雹、暴雨（雪）、雷电、大风、沙尘暴、大雾、高温、低温、霜冻、冰冻、倒春寒、干热风等所造成的灾害。
术语与末尾属类同一对象核对
-/
def check_19e7972f0834_33 : Rule :=
  ⟨"气象灾害", "由于干旱、冰雹、暴雨（雪）、雷电、大风、沙尘暴、大雾、高温、低温、霜冻、冰冻、倒春寒、干热风等所造成", "灾害", none⟩
theorem rule_19e7972f0834_33 (e : Evidence) :
    positive (review check_19e7972f0834_33 e) ↔ confirmed check_19e7972f0834_33 e :=
  positive_iff check_19e7972f0834_33 e
example : tests check_19e7972f0834_33 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0
原文节选
第二条（节选）　本条例所称燃气，是指供给城镇居民生活、商业、工业企业生产、采暖通风和空调等用户作燃料使用并且符合国家城镇燃气标准的气体燃料，包括天然气、液化石油气和人工煤气等。
释义及其明列示例核对
-/
def check_4af4c06e380b_2 : Rule :=
  ⟨"燃气", "供给城镇居民生活、商业、工业企业生产、采暖通风和空调等用户作燃料使用并且符合国家城镇燃气标准", "气体燃料", some "天然气、液化石油气和人工煤气等"⟩
theorem rule_4af4c06e380b_2 (e : Evidence) :
    positive (review check_4af4c06e380b_2 e) ↔ confirmed check_4af4c06e380b_2 e :=
  positive_iff check_4af4c06e380b_2 e
example : tests check_4af4c06e380b_2 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第十一条（节选）　（一）架空电力线路保护区是指导线边线向外侧水平延伸并垂直于地面所形成的两平行面内的区域。
分项释义同一对象核对
-/
def check_4992678c1e0e_11 : Rule :=
  ⟨"架空电力线路保护区", "导线边线向外侧水平延伸并垂直于地面所形成的两平行面内", "区域", none⟩
theorem rule_4992678c1e0e_11 (e : Evidence) :
    positive (review check_4992678c1e0e_11 e) ↔ confirmed check_4992678c1e0e_11 e :=
  positive_iff check_4992678c1e0e_11 e
example : tests check_4992678c1e0e_11 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第十四条（节选）　公共信用信息，是指有关部门和单位等公共信用信息提供单位，在履行法定职责和提供公共服务过程中产生或者获取的信用信息。
术语与末尾属类同一对象核对
-/
def check_6a9c7b1d79ed_14 : Rule :=
  ⟨"公共信用信息", "有关部门和单位等公共信用信息提供单位，在履行法定职责和提供公共服务过程中产生或者获取", "信用信息", none⟩
theorem rule_6a9c7b1d79ed_14 (e : Evidence) :
    positive (review check_6a9c7b1d79ed_14 e) ↔ confirmed check_6a9c7b1d79ed_14 e :=
  positive_iff check_6a9c7b1d79ed_14 e
example : tests check_6a9c7b1d79ed_14 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第二条（节选）　本条例所称计算机信息系统，是指由计算机及其相关的和配套的设备、设施、网络构成，按照一定的应用目标和规则对信息进行采集、加工、存储、传输、检索等处理的人机系统。
术语与末尾属类同一对象核对
-/
def check_8412fa87a1a9_2 : Rule :=
  ⟨"计算机信息系统", "由计算机及其相关的和配套的设备、设施、网络构成，按照一定的应用目标和规则对信息进行采集、加工、存储、传输、检索等处理", "人机系统", none⟩
theorem rule_8412fa87a1a9_2 (e : Evidence) :
    positive (review check_8412fa87a1a9_2 e) ↔ confirmed check_8412fa87a1a9_2 e :=
  positive_iff check_8412fa87a1a9_2 e
example : tests check_8412fa87a1a9_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第三条（节选）　本条例所称国家工作人员，是指国家机关中从事公务的人员，国有公司、企业、事业单位、人民团体中从事公务的人员，国家机关、国有公司、企业、事业单位委派到非国有公司、企业、事业单位、社会团体中从事公务的人员以及其他依照法律规定从事公务的人员。
术语与末尾属类同一对象核对
-/
def check_cbf45a24c78a_3 : Rule :=
  ⟨"国家工作人员", "国家机关中从事公务的人员，国有公司、企业、事业单位、人民团体中从事公务的人员，国家机关、国有公司、企业、事业单位委派到非国有公司、企业、事业单位、社会团体中从事公务的人员以及其他依照法律规定从事公务", "人员", none⟩
theorem rule_cbf45a24c78a_3 (e : Evidence) :
    positive (review check_cbf45a24c78a_3 e) ↔ confirmed check_cbf45a24c78a_3 e :=
  positive_iff check_cbf45a24c78a_3 e
example : tests check_cbf45a24c78a_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
