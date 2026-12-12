import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第三条（节选）　制止餐饮浪费应当遵循政府主导、行业自律、社会共治和依法规范的原则。
并列原则核对
-/
def check_67362e82c276_3 : Rule := ⟨.principles, "制止餐饮浪费", "遵循", "政府主导", ["行业自律", "社会共治和依法规范"]⟩
theorem rule_67362e82c276_3 (e : Evidence) :
    review check_67362e82c276_3 e = .unmet ↔ gap check_67362e82c276_3 e :=
  gap_iff check_67362e82c276_3 e
example : tests check_67362e82c276_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第八条（节选）　机关、人民团体、国有企业事业单位，应当遵守有关公务活动用餐管理规定，
规定要求核对
-/
def check_67362e82c276_8 : Rule := ⟨.provisions, "机关、人民团体、国有企业事业单位，", "遵守", "有关公务活动用餐管理规定", []⟩
theorem rule_67362e82c276_8 (e : Evidence) :
    review check_67362e82c276_8 e = .unmet ↔ gap check_67362e82c276_8 e :=
  gap_iff check_67362e82c276_8 e
example : tests check_67362e82c276_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第十七条（节选）　临街建（构）筑物的外观应当符合规划要求，
规划方案核对
-/
def check_67478a49b90c_17 : Rule := ⟨.planning, "临街建（构）筑物的外观", "符合", "规划要求", []⟩
theorem rule_67478a49b90c_17 (e : Evidence) :
    review check_67478a49b90c_17 e = .unmet ↔ gap check_67478a49b90c_17 e :=
  gap_iff check_67478a49b90c_17 e
example : tests check_67478a49b90c_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第三十条（节选）　生活垃圾、餐厨垃圾、建筑垃圾的收集、运输和处理，应当遵循减量化、资源化、无害化的原则，
并列原则核对
-/
def check_67478a49b90c_30 : Rule := ⟨.principles, "生活垃圾、餐厨垃圾、建筑垃圾的收集、运输和处理，", "遵循", "减量化", ["资源化", "无害化"]⟩
theorem rule_67478a49b90c_30 (e : Evidence) :
    review check_67478a49b90c_30 e = .unmet ↔ gap check_67478a49b90c_30 e :=
  gap_iff check_67478a49b90c_30 e
example : tests check_67478a49b90c_30 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第十四条（节选）　城市建设工程附属绿化工程的设计、施工、监理等，应当符合国家、省、市有关技术标准、规范和信用信息管理规定。
规定要求核对
-/
def check_8abb29f24d27_14 : Rule := ⟨.provisions, "城市建设工程附属绿化工程的设计、施工、监理等，", "符合", "国家、省、市有关技术标准、规范和信用信息管理规定", []⟩
theorem rule_8abb29f24d27_14 (e : Evidence) :
    review check_8abb29f24d27_14 e = .unmet ↔ gap check_8abb29f24d27_14 e :=
  gap_iff check_8abb29f24d27_14 e
example : tests check_8abb29f24d27_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
