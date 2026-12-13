import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第二十六条（节选）　县级以上人民政府自然资源主管部门会同气象主管机构根据地质灾害监测和气象监测预报资料，及时发布地质灾害预报，其他单位和个人不得擅自发布地质灾害预报。
擅自行为禁止核对
-/
def check_c9dd69faef50_26 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门会同气象主管机构根据地质灾害监测和气象监测预报资料，及时发布地质灾害预报，其他单位和个人不得擅自", "", none, true, "发布地质灾害预报"⟩
theorem rule_c9dd69faef50_26 (e : Evidence) :
    review check_c9dd69faef50_26 e = .triggered ↔ triggered check_c9dd69faef50_26 e :=
  triggered_iff check_c9dd69faef50_26 e
example : tests check_c9dd69faef50_26 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第三十六条（节选）　城镇污水处理设施维护运营单位不得擅自停运城镇污水处理设施，
擅自行为禁止核对
-/
def check_3cca5c803ff5_36 : Rule :=
  ⟨"城镇污水处理设施维护运营单位不得擅自", "", none, true, "停运城镇污水处理设施"⟩
theorem rule_3cca5c803ff5_36 (e : Evidence) :
    review check_3cca5c803ff5_36 e = .triggered ↔ triggered check_3cca5c803ff5_36 e :=
  triggered_iff check_3cca5c803ff5_36 e
example : tests check_3cca5c803ff5_36 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第四十九条（节选）　未经招标人同意，中标人不得在中标后调换投标文件中确定的项目负责人和主要技术人员。
明示同意或批准门槛核对
-/
def check_25a91bd07b24_49 : Rule :=
  ⟨"未经招标人同意，中标人不得", "招标人", (some .consent), false, "在中标后调换投标文件中确定的项目负责人和主要技术人员"⟩
theorem rule_25a91bd07b24_49 (e : Evidence) :
    review check_25a91bd07b24_49 e = .triggered ↔ triggered check_25a91bd07b24_49 e :=
  triggered_iff check_25a91bd07b24_49 e
example : tests check_25a91bd07b24_49 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
