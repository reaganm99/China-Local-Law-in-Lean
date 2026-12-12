import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《“泉州：宋元中国的世界海洋商贸中心”世界遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67c8c1660f1b
原文节选
第十八条（节选）　保护标志、界碑（桩）及标识碑、指示牌的样式，由市遗产保护机构统一制定。
明示承办与办理环节
-/
def check_706626cb4662_18 : Rule :=
  ⟨"保护标志、界碑（桩）及标识碑、指示牌的样式，", false, .agency, "市遗产保护机构", .drafting, "统一制定"⟩
theorem rule_706626cb4662_18 (e : Evidence) :
    review check_706626cb4662_18 e = .matched ↔ confirmed check_706626cb4662_18 e :=
  matched_iff check_706626cb4662_18 e
example : tests check_706626cb4662_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《泉州市中山路骑楼建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c58145db3031
原文节选
第五条（节选）　保护资金筹集、使用和管理的具体办法由鲤城区人民政府制定，
明示承办与办理环节
-/
def check_b690f3e35f83_5 : Rule :=
  ⟨"保护资金筹集、使用和管理的具体办法", false, .government, "鲤城区人民政府", .drafting, "制定"⟩
theorem rule_b690f3e35f83_5 (e : Evidence) :
    review check_b690f3e35f83_5 e = .matched ↔ confirmed check_b690f3e35f83_5 e :=
  matched_iff check_b690f3e35f83_5 e
example : tests check_b690f3e35f83_5 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第四十五条（节选）　省人民代表大会常务委员会依法退回修改的法规，法制委员会进行修改，提出法规草案修改稿，由主任会议决定列入常务委员会会议议程，
明示承办与办理环节
-/
def check_b81f696610d8_45 : Rule :=
  ⟨"省人民代表大会常务委员会依法退回修改的法规，法制委员会进行修改，提出法规草案修改稿，", false, .meeting, "主任会议", .decision, "决定列入常务委员会会议议程"⟩
theorem rule_b81f696610d8_45 (e : Evidence) :
    review check_b81f696610d8_45 e = .matched ↔ confirmed check_b81f696610d8_45 e :=
  matched_iff check_b81f696610d8_45 e
example : tests check_b81f696610d8_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
