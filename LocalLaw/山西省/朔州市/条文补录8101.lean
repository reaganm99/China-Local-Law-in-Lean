import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第十一条（节选）　大会秘书处议案办公室应当对代表议案进行整理、分类和分析。
对字限定与同案行为核对
-/
def check_14f0b318237e_11 : Rule :=
  ⟨"大会秘书处议案办公室", false, .regarding, "代表议案", "进行", "整理、分类和分析"⟩
theorem rule_14f0b318237e_11 (e : Evidence) :
    review check_14f0b318237e_11 e = .matched ↔ confirmed check_14f0b318237e_11 e :=
  matched_iff check_14f0b318237e_11 e
example : tests check_14f0b318237e_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第七条（节选）　代表团应当对市人大代表出席市人民代表大会会议的情况进行监督。
对字限定与同案行为核对
-/
def check_6dfd6f3d15ff_7 : Rule :=
  ⟨"代表团", false, .regarding, "市人大代表出席市人民代表大会会议的情况", "进行", "监督"⟩
theorem rule_6dfd6f3d15ff_7 (e : Evidence) :
    review check_6dfd6f3d15ff_7 e = .matched ↔ confirmed check_6dfd6f3d15ff_7 e :=
  matched_iff check_6dfd6f3d15ff_7 e
example : tests check_6dfd6f3d15ff_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第二十二条（节选）　生态环境主管部门和认证认可监督管理部门应当对机动车排放检验机构的排放检验情况进行监督检查。
对字限定与同案行为核对
-/
def check_65fbfef5b1cd_22 : Rule :=
  ⟨"生态环境主管部门和认证认可监督管理部门", false, .regarding, "机动车排放检验机构的排放检验情况", "进行", "监督检查"⟩
theorem rule_65fbfef5b1cd_22 (e : Evidence) :
    review check_65fbfef5b1cd_22 e = .matched ↔ confirmed check_65fbfef5b1cd_22 e :=
  matched_iff check_65fbfef5b1cd_22 e
example : tests check_65fbfef5b1cd_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第八条（节选）　市、应县人民政府应当对保护佛宫寺释迦塔作出贡献的组织和个人，
对字限定与同案行为核对
-/
def check_f3dfb5f6dd55_8 : Rule :=
  ⟨"市、应县人民政府", false, .regarding, "保护佛宫寺释迦塔", "作出", "贡献的组织和个人"⟩
theorem rule_f3dfb5f6dd55_8 (e : Evidence) :
    review check_f3dfb5f6dd55_8 e = .matched ↔ confirmed check_f3dfb5f6dd55_8 e :=
  matched_iff check_f3dfb5f6dd55_8 e
example : tests check_f3dfb5f6dd55_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第三十二条（节选）　经批准开山采石的单位或者个人，开山采石后应当在规定的范围和期限内实施工程和植物综合治理，
在字限定与同案行为核对
-/
def check_06ea2ab4fc2d_32 : Rule :=
  ⟨"经批准开山采石的单位或者个人，开山采石后", false, .setting, "规定的范围和期限内", "实施", "工程和植物综合治理"⟩
theorem rule_06ea2ab4fc2d_32 (e : Evidence) :
    review check_06ea2ab4fc2d_32 e = .matched ↔ confirmed check_06ea2ab4fc2d_32 e :=
  matched_iff check_06ea2ab4fc2d_32 e
example : tests check_06ea2ab4fc2d_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第二十条（节选）　长城及古堡被辟为参观游览区的，长城及古堡管理部门应当与利用单位签订协议，
与字限定与同案行为核对
-/
def check_daef48505913_20 : Rule :=
  ⟨"长城及古堡被辟为参观游览区的，长城及古堡管理部门", false, .withParty, "利用单位", "签订", "协议"⟩
theorem rule_daef48505913_20 (e : Evidence) :
    review check_daef48505913_20 e = .matched ↔ confirmed check_daef48505913_20 e :=
  matched_iff check_daef48505913_20 e
example : tests check_daef48505913_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
