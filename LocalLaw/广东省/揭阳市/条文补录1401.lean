import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第四十一条（节选）　揭阳古城的利用应当符合揭阳古城保护规划的要求，
规划方案核对
-/
def check_be9b879c95b4_41 : Rule := ⟨.planning, "揭阳古城的利用", "符合", "揭阳古城保护规划的要求", []⟩
theorem rule_be9b879c95b4_41 (e : Evidence) :
    review check_be9b879c95b4_41 e = .unmet ↔ gap check_be9b879c95b4_41 e :=
  gap_iff check_be9b879c95b4_41 e
example : tests check_be9b879c95b4_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第五十七条（节选）　业主专用停车位（库）加装电动汽车充电设施的，应当符合相关规范和技术要求，
标准规范核对
-/
def check_a0526a89e243_57 : Rule := ⟨.technical, "业主专用停车位（库）加装电动汽车充电设施的，", "符合", "相关规范和技术要求", []⟩
theorem rule_a0526a89e243_57 (e : Evidence) :
    review check_a0526a89e243_57 e = .unmet ↔ gap check_a0526a89e243_57 e :=
  gap_iff check_a0526a89e243_57 e
example : tests check_a0526a89e243_57 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第十五条（节选）　设置机械式立体停车设备应当遵守特种设备安全有关法律、法规的规定，
规定要求核对
-/
def check_218ae6f58736_15 : Rule := ⟨.provisions, "设置机械式立体停车设备", "遵守", "特种设备安全有关法律、法规的规定", []⟩
theorem rule_218ae6f58736_15 (e : Evidence) :
    review check_218ae6f58736_15 e = .unmet ↔ gap check_218ae6f58736_15 e :=
  gap_iff check_218ae6f58736_15 e
example : tests check_218ae6f58736_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第二十六条（节选）　施划道路临时停车泊位应当遵循严格控制、严格管理的原则。
并列原则核对
-/
def check_218ae6f58736_26 : Rule := ⟨.principles, "施划道路临时停车泊位", "遵循", "严格控制", ["严格管理"]⟩
theorem rule_218ae6f58736_26 (e : Evidence) :
    review check_218ae6f58736_26 e = .unmet ↔ gap check_218ae6f58736_26 e :=
  gap_iff check_218ae6f58736_26 e
example : tests check_218ae6f58736_26 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《揭阳市练江流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ab63d43c343b
原文节选
第三条（节选）　练江流域的协同保护应当坚持统筹协调、跨域联动、综合施策、防治结合的原则，
并列原则核对
-/
def check_7b6eb2075263_3 : Rule := ⟨.principles, "练江流域的协同保护", "坚持", "统筹协调", ["跨域联动", "综合施策", "防治结合"]⟩
theorem rule_7b6eb2075263_3 (e : Evidence) :
    review check_7b6eb2075263_3 e = .unmet ↔ gap check_7b6eb2075263_3 e :=
  gap_iff check_7b6eb2075263_3 e
example : tests check_7b6eb2075263_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
