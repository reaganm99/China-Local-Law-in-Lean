import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文节选
第七条（节选）　电梯选型配置应当符合法律、法规、国家安全技术规范要求，
规定要求核对
-/
def check_7de882cb0b8e_7 : Rule := ⟨.provisions, "电梯选型配置", "符合", "法律、法规、国家安全技术规范要求", []⟩
theorem rule_7de882cb0b8e_7 (e : Evidence) :
    review check_7de882cb0b8e_7 e = .unmet ↔ gap check_7de882cb0b8e_7 e :=
  gap_iff check_7de882cb0b8e_7 e
example : tests check_7de882cb0b8e_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文节选
第十一条（节选）　加装电梯应当遵循政府引导、业主自愿、保障安全的原则，
并列原则核对
-/
def check_7de882cb0b8e_11 : Rule := ⟨.principles, "加装电梯", "遵循", "政府引导", ["业主自愿", "保障安全"]⟩
theorem rule_7de882cb0b8e_11 (e : Evidence) :
    review check_7de882cb0b8e_11 e = .unmet ↔ gap check_7de882cb0b8e_11 e :=
  gap_iff check_7de882cb0b8e_11 e
example : tests check_7de882cb0b8e_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第三条（节选）　地下管线管理应当遵循统一规划、统筹建设、分工负责、信息共享、保障安全的原则。
并列原则核对
-/
def check_d8dcdb765c55_3 : Rule := ⟨.principles, "地下管线管理", "遵循", "统一规划", ["统筹建设", "分工负责", "信息共享", "保障安全"]⟩
theorem rule_d8dcdb765c55_3 (e : Evidence) :
    review check_d8dcdb765c55_3 e = .unmet ↔ gap check_d8dcdb765c55_3 e :=
  gap_iff check_d8dcdb765c55_3 e
example : tests check_d8dcdb765c55_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第三十六条（节选）　地下管线档案信息资料的存储、处理、传递、使用、销毁，以及公民、法人和非法人组织查阅、利用地下管线档案信息资料，应当遵守国家有关保密规定。
规定要求核对
-/
def check_d8dcdb765c55_36 : Rule := ⟨.provisions, "地下管线档案信息资料的存储、处理、传递、使用、销毁，以及公民、法人和非法人组织查阅、利用地下管线档案信息资料，", "遵守", "国家有关保密规定", []⟩
theorem rule_d8dcdb765c55_36 (e : Evidence) :
    review check_d8dcdb765c55_36 e = .unmet ↔ gap check_d8dcdb765c55_36 e :=
  gap_iff check_d8dcdb765c55_36 e
example : tests check_d8dcdb765c55_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
