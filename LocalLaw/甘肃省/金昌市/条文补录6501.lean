import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规实施后需要进一步明确具体含义，或者出现新的情况，需要明确适用依据的，由市人民代表大会常务委员会解释。
明示承办与办理环节
-/
def check_a7ab5fc4ae73_48 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规实施后需要进一步明确具体含义，或者出现新的情况，需要明确适用依据的，", false, .standing, "市人民代表大会常务委员会", .response, "解释"⟩
theorem rule_a7ab5fc4ae73_48 (e : Evidence) :
    review check_a7ab5fc4ae73_48 e = .matched ↔ confirmed check_a7ab5fc4ae73_48 e :=
  matched_iff check_a7ab5fc4ae73_48 e
example : tests check_a7ab5fc4ae73_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第二十一条（节选）　因工程建设需要迁移、拆卸、改动市政道路照明设施或在设施上拉线接电的，应当在征得市政公用设施行政主管部门审核同意后，由设施管理单位负责组织施工，
明示承办与办理环节
-/
def check_cf855e6c3864_21 : Rule :=
  ⟨"因工程建设需要迁移、拆卸、改动市政道路照明设施或在设施上拉线接电的，应当在征得市政公用设施行政主管部门审核同意后，", false, .unit, "设施管理单位", .operation, "负责组织施工"⟩
theorem rule_cf855e6c3864_21 (e : Evidence) :
    review check_cf855e6c3864_21 e = .matched ↔ confirmed check_cf855e6c3864_21 e :=
  matched_iff check_cf855e6c3864_21 e
example : tests check_cf855e6c3864_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
