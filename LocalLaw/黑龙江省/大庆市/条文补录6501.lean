import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第六十八条（节选）　地方性法规案经三次常务委员会会议审议后仍有重大问题需要进一步研究的，由主任会议决定，
明示承办与办理环节
-/
def check_11d725c005da_68 : Rule :=
  ⟨"地方性法规案经三次常务委员会会议审议后仍有重大问题需要进一步研究的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_11d725c005da_68 (e : Evidence) :
    review check_11d725c005da_68 e = .matched ↔ confirmed check_11d725c005da_68 e :=
  matched_iff check_11d725c005da_68 e
example : tests check_11d725c005da_68 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《大庆市露天市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc
原文节选
第十九条（节选）　违反本条例第十三条第二款规定，实施禁止性行为的，由相关行政管理部门依法处理。
明示承办与办理环节
-/
def check_c74c73cc40bd_19 : Rule :=
  ⟨"违反本条例第十三条第二款规定，实施禁止性行为的，", false, .department, "相关行政管理部门", .response, "依法处理"⟩
theorem rule_c74c73cc40bd_19 (e : Evidence) :
    review check_c74c73cc40bd_19 e = .matched ↔ confirmed check_c74c73cc40bd_19 e :=
  matched_iff check_c74c73cc40bd_19 e
example : tests check_c74c73cc40bd_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
