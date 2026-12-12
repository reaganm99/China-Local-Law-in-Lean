import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第四条（节选）　管廊管理应当遵循政府主导、科学规划、统筹建设、市场运作、有偿使用的原则。
并列原则核对
-/
def check_f63c41f8068a_4 : Rule := ⟨.principles, "管廊管理", "遵循", "政府主导", ["科学规划", "统筹建设", "市场运作", "有偿使用"]⟩
theorem rule_f63c41f8068a_4 (e : Evidence) :
    review check_f63c41f8068a_4 e = .unmet ↔ gap check_f63c41f8068a_4 e :=
  gap_iff check_f63c41f8068a_4 e
example : tests check_f63c41f8068a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第十四条（节选）　再生水水质应当符合国家规定的相应用途水质标准。
标准规范核对
-/
def check_fb37517ae2c8_14 : Rule := ⟨.technical, "再生水水质", "符合", "国家规定的相应用途水质标准", []⟩
theorem rule_fb37517ae2c8_14 (e : Evidence) :
    review check_fb37517ae2c8_14 e = .unmet ↔ gap check_fb37517ae2c8_14 e :=
  gap_iff check_fb37517ae2c8_14 e
example : tests check_fb37517ae2c8_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第四条（节选）　永泰城址的保护、管理和利用应当遵守省人民政府公布的永泰城址文物保护规划。
规划方案核对
-/
def check_375f46d7720c_4 : Rule := ⟨.planning, "永泰城址的保护、管理和利用", "遵守", "省人民政府公布的永泰城址文物保护规划", []⟩
theorem rule_375f46d7720c_4 (e : Evidence) :
    review check_375f46d7720c_4 e = .unmet ↔ gap check_375f46d7720c_4 e :=
  gap_iff check_375f46d7720c_4 e
example : tests check_375f46d7720c_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第十八条（节选）　永泰城址建设控制地带内进行工程建设，其建筑物的外观、色调、体量、高度等应当符合城址文物保护规划的要求，
规划方案核对
-/
def check_375f46d7720c_18 : Rule := ⟨.planning, "永泰城址建设控制地带内进行工程建设，其建筑物的外观、色调、体量、高度等", "符合", "城址文物保护规划的要求", []⟩
theorem rule_375f46d7720c_18 (e : Evidence) :
    review check_375f46d7720c_18 e = .unmet ↔ gap check_375f46d7720c_18 e :=
  gap_iff check_375f46d7720c_18 e
example : tests check_375f46d7720c_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第二十九条（节选）　利用城址资源作为旅游景点景区进行经营的单位和个人，应当遵守相关法律法规和城址文物保护规划。
规划方案核对
-/
def check_375f46d7720c_29 : Rule := ⟨.planning, "利用城址资源作为旅游景点景区进行经营的单位和个人，", "遵守", "相关法律法规和城址文物保护规划", []⟩
theorem rule_375f46d7720c_29 (e : Evidence) :
    review check_375f46d7720c_29 e = .unmet ↔ gap check_375f46d7720c_29 e :=
  gap_iff check_375f46d7720c_29 e
example : tests check_375f46d7720c_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第二十二条（节选）　征集、收购、交换应当遵循公平、自愿的原则。
并列原则核对
-/
def check_4f6fbe856662_22 : Rule := ⟨.principles, "征集、收购、交换", "遵循", "公平", ["自愿"]⟩
theorem rule_4f6fbe856662_22 (e : Evidence) :
    review check_4f6fbe856662_22 e = .unmet ↔ gap check_4f6fbe856662_22 e :=
  gap_iff check_4f6fbe856662_22 e
example : tests check_4f6fbe856662_22 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第三十一条（节选）　开发建设黄河文化旅游项目应当符合黄河防洪和河道管理要求，
规定要求核对
-/
def check_4f6fbe856662_31 : Rule := ⟨.provisions, "开发建设黄河文化旅游项目", "符合", "黄河防洪和河道管理要求", []⟩
theorem rule_4f6fbe856662_31 (e : Evidence) :
    review check_4f6fbe856662_31 e = .unmet ↔ gap check_4f6fbe856662_31 e :=
  gap_iff check_4f6fbe856662_31 e
example : tests check_4f6fbe856662_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
