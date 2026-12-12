import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《沧州市公共停车场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5
原文节选
第四条（节选）　公共停车场规划、建设、使用和管理应当遵循政府主导、统筹规划、社会共治、智能便民的原则。
并列原则核对
-/
def check_86ce3c6480e9_4 : Rule := ⟨.principles, "公共停车场规划、建设、使用和管理", "遵循", "政府主导", ["统筹规划", "社会共治", "智能便民"]⟩
theorem rule_86ce3c6480e9_4 (e : Evidence) :
    review check_86ce3c6480e9_4 e = .unmet ↔ gap check_86ce3c6480e9_4 e :=
  gap_iff check_86ce3c6480e9_4 e
example : tests check_86ce3c6480e9_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第三条（节选）　地下水管理应当遵循统筹规划、全面保护、总量控制、节水优先、科学利用、系统治理的原则。
并列原则核对
-/
def check_f5e44d2c5062_3 : Rule := ⟨.principles, "地下水管理", "遵循", "统筹规划", ["全面保护", "总量控制", "节水优先", "科学利用", "系统治理"]⟩
theorem rule_f5e44d2c5062_3 (e : Evidence) :
    review check_f5e44d2c5062_3 e = .unmet ↔ gap check_f5e44d2c5062_3 e :=
  gap_iff check_f5e44d2c5062_3 e
example : tests check_f5e44d2c5062_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第十三条（节选）　地下水源热泵系统的建设和管理应当符合国家和省相关技术标准、规范，
规定要求核对
-/
def check_f5e44d2c5062_13 : Rule := ⟨.provisions, "地下水源热泵系统的建设和管理", "符合", "国家和省相关技术标准、规范", []⟩
theorem rule_f5e44d2c5062_13 (e : Evidence) :
    review check_f5e44d2c5062_13 e = .unmet ↔ gap check_f5e44d2c5062_13 e :=
  gap_iff check_f5e44d2c5062_13 e
example : tests check_f5e44d2c5062_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文节选
第三条（节选）　建筑垃圾处置应当遵循减量化、资源化、无害化和谁产生、谁承担处置责任的原则。
并列原则核对
-/
def check_449bf207f876_3 : Rule := ⟨.principles, "建筑垃圾处置", "遵循", "减量化", ["资源化", "无害化和谁产生", "谁承担处置责任"]⟩
theorem rule_449bf207f876_3 (e : Evidence) :
    review check_449bf207f876_3 e = .unmet ↔ gap check_449bf207f876_3 e :=
  gap_iff check_449bf207f876_3 e
example : tests check_449bf207f876_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第十二条（节选）　市大运河文化遗产保护规划应当符合国家和省级大运河相关规划，
规划方案核对
-/
def check_123e0dc55969_12 : Rule := ⟨.planning, "市大运河文化遗产保护规划", "符合", "国家和省级大运河相关规划", []⟩
theorem rule_123e0dc55969_12 (e : Evidence) :
    review check_123e0dc55969_12 e = .unmet ↔ gap check_123e0dc55969_12 e :=
  gap_iff check_123e0dc55969_12 e
example : tests check_123e0dc55969_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第十七条（节选）　在大运河文化遗产保护区划内进行建设活动，应当符合市大运河文化遗产保护规划要求。
规划方案核对
-/
def check_123e0dc55969_17 : Rule := ⟨.planning, "在大运河文化遗产保护区划内进行建设活动，", "符合", "市大运河文化遗产保护规划要求", []⟩
theorem rule_123e0dc55969_17 (e : Evidence) :
    review check_123e0dc55969_17 e = .unmet ↔ gap check_123e0dc55969_17 e :=
  gap_iff check_123e0dc55969_17 e
example : tests check_123e0dc55969_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第四条（节选）　文明行为促进工作应当坚持个人自律、社会共治、奖惩结合、统筹推进的原则，
并列原则核对
-/
def check_70fe7d2fcdf7_4 : Rule := ⟨.principles, "文明行为促进工作", "坚持", "个人自律", ["社会共治", "奖惩结合", "统筹推进"]⟩
theorem rule_70fe7d2fcdf7_4 (e : Evidence) :
    review check_70fe7d2fcdf7_4 e = .unmet ↔ gap check_70fe7d2fcdf7_4 e :=
  gap_iff check_70fe7d2fcdf7_4 e
example : tests check_70fe7d2fcdf7_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
