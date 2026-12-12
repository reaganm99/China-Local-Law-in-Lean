import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第十条（节选）　主任会议组织起草的法规草案，由主任会议决定交有关的专门委员会或者常务委员会工作机构起草。
明示承办与办理环节
-/
def check_3315e9bdf69c_10 : Rule :=
  ⟨"主任会议组织起草的法规草案，", false, .meeting, "主任会议", .decision, "决定交有关的专门委员会或者常务委员会工作机构起草"⟩
theorem rule_3315e9bdf69c_10 (e : Evidence) :
    review check_3315e9bdf69c_10 e = .matched ↔ confirmed check_3315e9bdf69c_10 e :=
  matched_iff check_3315e9bdf69c_10 e
example : tests check_3315e9bdf69c_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第二十四条（节选）　违反第二款规定，养犬超出限养数量的，由城市管理行政执法部门责令限期处理；
明示承办与办理环节
-/
def check_039b165116c3_24 : Rule :=
  ⟨"违反第二款规定，养犬超出限养数量的，", false, .department, "城市管理行政执法部门", .order, "责令限期处理"⟩
theorem rule_039b165116c3_24 (e : Evidence) :
    review check_039b165116c3_24 e = .matched ↔ confirmed check_039b165116c3_24 e :=
  matched_iff check_039b165116c3_24 e
example : tests check_039b165116c3_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第二十四条（节选）　违反本条例第十四条第一款规定，附属绿化工程逾期未完成的，由城市绿化行政主管部门责令限期完成；
明示承办与办理环节
-/
def check_3161adc50523_24 : Rule :=
  ⟨"违反本条例第十四条第一款规定，附属绿化工程逾期未完成的，", false, .department, "城市绿化行政主管部门", .order, "责令限期完成"⟩
theorem rule_3161adc50523_24 (e : Evidence) :
    review check_3161adc50523_24 e = .matched ↔ confirmed check_3161adc50523_24 e :=
  matched_iff check_3161adc50523_24 e
example : tests check_3161adc50523_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
