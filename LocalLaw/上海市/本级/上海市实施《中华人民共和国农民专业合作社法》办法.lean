import Std

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
上海市人民代表大会常务委员会 · 索引公布日 2020-03-19，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
-/

namespace LocalLaw.«上海市».«本级».«上海市实施《中华人民共和国农民专业合作社法》办法»

/- 原文
第一条　为了规范本市农民专业合作社的组织和行为，保护农民专业合作社及其成员的合法权益，鼓励、支持、引导农民专业合作社高质量发展，有效推进本市农村"美丽家园""绿色田园""幸福乐园"工程建设，促进乡村振兴战略实施，根据《中华人民共和国农民专业合作社法》等有关法律、行政法规，结合本市实际，制定本办法。
-/

/- 条文所列条件。制定目的包括保护合作社及成员权益并引导合作社高质量发展 -/
def cooperativeLegislativePurpose (protectsRights guidesDevelopment : Bool) : Bool :=
  protectsRights && guidesDevelopment

theorem cooperativeLegislativePurposeCriterion (protectsRights guidesDevelopment : Bool) :
    cooperativeLegislativePurpose protectsRights guidesDevelopment = true ↔ protectsRights = true ∧ guidesDevelopment = true := by
  cases protectsRights <;> cases guidesDevelopment <;> decide

example : cooperativeLegislativePurpose true true = true := by decide
example : cooperativeLegislativePurpose false true = false := by decide

/- 原文
第三十三条　农民专业合作社享受国家规定的对农业生产、加工、流通、服务和其他涉农经济活动的税收优惠。
-/

/- 条文所列条件。农民专业合作社享有国家对相关涉农经济活动规定的税收优惠 -/
def cooperativeTaxPreference (farmersCooperative nationalPreferenceApplies : Bool) : Bool :=
  farmersCooperative && nationalPreferenceApplies

theorem cooperativeTaxPreferenceCriterion (farmersCooperative nationalPreferenceApplies : Bool) :
    cooperativeTaxPreference farmersCooperative nationalPreferenceApplies = true ↔ farmersCooperative = true ∧ nationalPreferenceApplies = true := by
  cases farmersCooperative <;> cases nationalPreferenceApplies <;> decide

example : cooperativeTaxPreference true true = true := by decide
example : cooperativeTaxPreference true false = false := by decide

end LocalLaw.«上海市».«本级».«上海市实施《中华人民共和国农民专业合作社法》办法»
