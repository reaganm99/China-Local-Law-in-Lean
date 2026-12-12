import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第二十条（节选）　侨捐工程项目的确定和选址，应当符合城市、村镇规划，
规划方案核对
-/
def check_0d49b7259674_20 : Rule := ⟨.planning, "侨捐工程项目的确定和选址，", "符合", "城市、村镇规划", []⟩
theorem rule_0d49b7259674_20 (e : Evidence) :
    review check_0d49b7259674_20 e = .unmet ↔ gap check_0d49b7259674_20 e :=
  gap_iff check_0d49b7259674_20 e
example : tests check_0d49b7259674_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第四十五条（节选）　特色风貌保护应当遵循科学规划、整体保护、严格保护的原则，
并列原则核对
-/
def check_480b70ef33e5_45 : Rule := ⟨.principles, "特色风貌保护", "遵循", "科学规划", ["整体保护", "严格保护"]⟩
theorem rule_480b70ef33e5_45 (e : Evidence) :
    review check_480b70ef33e5_45 e = .unmet ↔ gap check_480b70ef33e5_45 e :=
  gap_iff check_480b70ef33e5_45 e
example : tests check_480b70ef33e5_45 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第十五条（节选）　城镇地区建筑物、构筑物以及其他设施应当符合国家和本市规定的城市容貌标准，
标准规范核对
-/
def check_d60bbb56fa37_15 : Rule := ⟨.technical, "城镇地区建筑物、构筑物以及其他设施", "符合", "国家和本市规定的城市容貌标准", []⟩
theorem rule_d60bbb56fa37_15 (e : Evidence) :
    review check_d60bbb56fa37_15 e = .unmet ↔ gap check_d60bbb56fa37_15 e :=
  gap_iff check_d60bbb56fa37_15 e
example : tests check_d60bbb56fa37_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第二十九条（节选）　生活垃圾治理应当遵循减量化、资源化、无害化的原则，
并列原则核对
-/
def check_d60bbb56fa37_29 : Rule := ⟨.principles, "生活垃圾治理", "遵循", "减量化", ["资源化", "无害化"]⟩
theorem rule_d60bbb56fa37_29 (e : Evidence) :
    review check_d60bbb56fa37_29 e = .unmet ↔ gap check_d60bbb56fa37_29 e :=
  gap_iff check_d60bbb56fa37_29 e
example : tests check_d60bbb56fa37_29 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第十二条（节选）　市政工程设施建设必须符合市政工程设施建设规划。
规划方案核对
-/
def check_18b1a9e58074_12 : Rule := ⟨.planning, "市政工程设施建设", "符合", "市政工程设施建设规划", []⟩
theorem rule_18b1a9e58074_12 (e : Evidence) :
    review check_18b1a9e58074_12 e = .unmet ↔ gap check_18b1a9e58074_12 e :=
  gap_iff check_18b1a9e58074_12 e
example : tests check_18b1a9e58074_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第十三条（节选）　依附于城市道路的各类管线必须遵循先地下后地上、压力管让非压力管的施工原则和市政技术规范，
标准规范核对
-/
def check_18b1a9e58074_13 : Rule := ⟨.technical, "依附于城市道路的各类管线", "遵循", "先地下后地上、压力管让非压力管的施工原则和市政技术规范", []⟩
theorem rule_18b1a9e58074_13 (e : Evidence) :
    review check_18b1a9e58074_13 e = .unmet ↔ gap check_18b1a9e58074_13 e :=
  gap_iff check_18b1a9e58074_13 e
example : tests check_18b1a9e58074_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第五条（节选）　社会保障性住房管理应当遵循公开、公平、公正的原则，
并列原则核对
-/
def check_8714938a5e45_5 : Rule := ⟨.principles, "社会保障性住房管理", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_8714938a5e45_5 (e : Evidence) :
    review check_8714938a5e45_5 e = .unmet ↔ gap check_8714938a5e45_5 e :=
  gap_iff check_8714938a5e45_5 e
example : tests check_8714938a5e45_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第二十六条（节选）　公共建筑室内空调温度的设置应当符合国家相关规定。
规定要求核对
-/
def check_ea9fad361c4a_26 : Rule := ⟨.provisions, "公共建筑室内空调温度的设置", "符合", "国家相关规定", []⟩
theorem rule_ea9fad361c4a_26 (e : Evidence) :
    review check_ea9fad361c4a_26 e = .unmet ↔ gap check_ea9fad361c4a_26 e :=
  gap_iff check_ea9fad361c4a_26 e
example : tests check_ea9fad361c4a_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第四条（节选）　风景名胜资源保护管理工作应当遵循科学规划、严格保护、统一管理、永续利用的原则。
并列原则核对
-/
def check_7f80dd1bf002_4 : Rule := ⟨.principles, "风景名胜资源保护管理工作", "遵循", "科学规划", ["严格保护", "统一管理", "永续利用"]⟩
theorem rule_7f80dd1bf002_4 (e : Evidence) :
    review check_7f80dd1bf002_4 e = .unmet ↔ gap check_7f80dd1bf002_4 e :=
  gap_iff check_7f80dd1bf002_4 e
example : tests check_7f80dd1bf002_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第七条（节选）　厦门老字号的申报认定工作应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_43d34c56fa59_7 : Rule := ⟨.principles, "厦门老字号的申报认定工作", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_43d34c56fa59_7 (e : Evidence) :
    review check_43d34c56fa59_7 e = .unmet ↔ gap check_43d34c56fa59_7 e :=
  gap_iff check_43d34c56fa59_7 e
example : tests check_43d34c56fa59_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
