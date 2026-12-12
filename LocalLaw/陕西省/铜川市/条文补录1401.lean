import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第十七条（节选）　二次供水水质应当符合国家规定的生活饮用水卫生标准。
标准规范核对
-/
def check_08fe3243240e_17 : Rule := ⟨.technical, "二次供水水质", "符合", "国家规定的生活饮用水卫生标准", []⟩
theorem rule_08fe3243240e_17 (e : Evidence) :
    review check_08fe3243240e_17 e = .unmet ↔ gap check_08fe3243240e_17 e :=
  gap_iff check_08fe3243240e_17 e
example : tests check_08fe3243240e_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第十二条（节选）　驾驶非机动车时，应当遵守有关交通安全的规定，
规定要求核对
-/
def check_f20c5e627f87_12 : Rule := ⟨.provisions, "驾驶非机动车时，", "遵守", "有关交通安全的规定", []⟩
theorem rule_f20c5e627f87_12 (e : Evidence) :
    review check_f20c5e627f87_12 e = .unmet ↔ gap check_f20c5e627f87_12 e :=
  gap_iff check_f20c5e627f87_12 e
example : tests check_f20c5e627f87_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第十八条（节选）　生活垃圾分类收集、运输、处理设施和场所的建设应当符合相关规划和标准，
标准规范核对
-/
def check_b3e9e3a88205_18 : Rule := ⟨.technical, "生活垃圾分类收集、运输、处理设施和场所的建设", "符合", "相关规划和标准", []⟩
theorem rule_b3e9e3a88205_18 (e : Evidence) :
    review check_b3e9e3a88205_18 e = .unmet ↔ gap check_b3e9e3a88205_18 e :=
  gap_iff check_b3e9e3a88205_18 e
example : tests check_b3e9e3a88205_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第二十五条（节选）　产品包装应当遵守国家限制商品过度包装的强制性标准，
标准规范核对
-/
def check_b3e9e3a88205_25 : Rule := ⟨.technical, "产品包装", "遵守", "国家限制商品过度包装的强制性标准", []⟩
theorem rule_b3e9e3a88205_25 (e : Evidence) :
    review check_b3e9e3a88205_25 e = .unmet ↔ gap check_b3e9e3a88205_25 e :=
  gap_iff check_b3e9e3a88205_25 e
example : tests check_b3e9e3a88205_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
