import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第四十七条（节选）　市人民代表大会及其常务委员会表决通过的地方性法规，由市人民代表大会常务委员会报请自治区人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_d40e41838301_47 : Rule :=
  ⟨"市人民代表大会及其常务委员会表决通过的地方性法规，", false, .standing, "市人民代表大会常务委员会", .submission, "报请自治区人民代表大会常务委员会批准"⟩
theorem rule_d40e41838301_47 (e : Evidence) :
    review check_d40e41838301_47 e = .matched ↔ confirmed check_d40e41838301_47 e :=
  matched_iff check_d40e41838301_47 e
example : tests check_d40e41838301_47 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第五十二条（节选）　地方性法规规定需要进一步明确具体含义或者制定后出现新情况需要明确适用依据的，有关的专门委员会或者常务委员会有关工作机构研究拟订地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
明示承办与办理环节
-/
def check_d40e41838301_52 : Rule :=
  ⟨"地方性法规规定需要进一步明确具体含义或者制定后出现新情况需要明确适用依据的，有关的专门委员会或者常务委员会有关工作机构研究拟订地方性法规解释草案，", false, .meeting, "常务委员会主任会议", .decision, "决定列入常务委员会会议议程"⟩
theorem rule_d40e41838301_52 (e : Evidence) :
    review check_d40e41838301_52 e = .matched ↔ confirmed check_d40e41838301_52 e :=
  matched_iff check_d40e41838301_52 e
example : tests check_d40e41838301_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第二条（节选）　实行城市化管理的区域范围由旗县区以上人民政府划定并公布。
明示承办与办理环节
-/
def check_08783636acd4_2 : Rule :=
  ⟨"实行城市化管理的区域范围", false, .government, "旗县区以上人民政府", .decision, "划定并公布"⟩
theorem rule_08783636acd4_2 (e : Evidence) :
    review check_08783636acd4_2 e = .matched ↔ confirmed check_08783636acd4_2 e :=
  matched_iff check_08783636acd4_2 e
example : tests check_08783636acd4_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第三十四条（节选）　实行综合行政执法的区域，由综合行政执法部门实施。
明示承办与办理环节
-/
def check_08783636acd4_34 : Rule :=
  ⟨"实行综合行政执法的区域，", false, .department, "综合行政执法部门", .operation, "实施"⟩
theorem rule_08783636acd4_34 (e : Evidence) :
    review check_08783636acd4_34 e = .matched ↔ confirmed check_08783636acd4_34 e :=
  matched_iff check_08783636acd4_34 e
example : tests check_08783636acd4_34 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
