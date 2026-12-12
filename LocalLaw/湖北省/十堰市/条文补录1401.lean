import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第四条（节选）　山体保护应当遵循生态优先、科学规划、严格保护、依法管理、永续利用的原则，
并列原则核对
-/
def check_7adbee12c46d_4 : Rule := ⟨.principles, "山体保护", "遵循", "生态优先", ["科学规划", "严格保护", "依法管理", "永续利用"]⟩
theorem rule_7adbee12c46d_4 (e : Evidence) :
    review check_7adbee12c46d_4 e = .unmet ↔ gap check_7adbee12c46d_4 e :=
  gap_iff check_7adbee12c46d_4 e
example : tests check_7adbee12c46d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第四十四条（节选）　物业交付使用后，业主因特殊情况需要将住宅改变为经营性用房的，应当遵守法律法规以及管理规约的规定，
规定要求核对
-/
def check_2c1429b4073b_44 : Rule := ⟨.provisions, "物业交付使用后，业主因特殊情况需要将住宅改变为经营性用房的，", "遵守", "法律法规以及管理规约的规定", []⟩
theorem rule_2c1429b4073b_44 (e : Evidence) :
    review check_2c1429b4073b_44 e = .unmet ↔ gap check_2c1429b4073b_44 e :=
  gap_iff check_2c1429b4073b_44 e
example : tests check_2c1429b4073b_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文节选
第四条（节选）　社会保障卡一卡通的服务管理应当遵循政府主导、部门协同、资源共享、便民高效、保障安全的原则。
并列原则核对
-/
def check_60a17cdb9197_4 : Rule := ⟨.principles, "社会保障卡一卡通的服务管理", "遵循", "政府主导", ["部门协同", "资源共享", "便民高效", "保障安全"]⟩
theorem rule_60a17cdb9197_4 (e : Evidence) :
    review check_60a17cdb9197_4 e = .unmet ↔ gap check_60a17cdb9197_4 e :=
  gap_iff check_60a17cdb9197_4 e
example : tests check_60a17cdb9197_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文节选
第十条（节选）　受委托的社会保障卡一卡通服务机构和本市其他有关部门、合作金融机构及其工作人员应当遵守个人信息保护法律法规，
规定要求核对
-/
def check_60a17cdb9197_10 : Rule := ⟨.provisions, "受委托的社会保障卡一卡通服务机构和本市其他有关部门、合作金融机构及其工作人员", "遵守", "个人信息保护法律法规", []⟩
theorem rule_60a17cdb9197_10 (e : Evidence) :
    review check_60a17cdb9197_10 e = .unmet ↔ gap check_60a17cdb9197_10 e :=
  gap_iff check_60a17cdb9197_10 e
example : tests check_60a17cdb9197_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第三条（节选）　绿松石资源保护与利用应当遵循保护优先、科学规划、绿色发展、严格监管的原则。
并列原则核对
-/
def check_b0528f446874_3 : Rule := ⟨.principles, "绿松石资源保护与利用", "遵循", "保护优先", ["科学规划", "绿色发展", "严格监管"]⟩
theorem rule_b0528f446874_3 (e : Evidence) :
    review check_b0528f446874_3 e = .unmet ↔ gap check_b0528f446874_3 e :=
  gap_iff check_b0528f446874_3 e
example : tests check_b0528f446874_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
