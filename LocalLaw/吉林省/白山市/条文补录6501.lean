import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第二条（节选）　具体范围由所在区人民政府确定并公布。
明示承办与办理环节
-/
def check_966d6c2c0b57_2 : Rule :=
  ⟨"具体范围", false, .government, "所在区人民政府", .decision, "确定并公布"⟩
theorem rule_966d6c2c0b57_2 (e : Evidence) :
    review check_966d6c2c0b57_2 e = .matched ↔ confirmed check_966d6c2c0b57_2 e :=
  matched_iff check_966d6c2c0b57_2 e
example : tests check_966d6c2c0b57_2 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第九条（节选）　责任区或责任人不明确或者有争议的，由争议发生地的人民政府城市市容和环境卫生行政主管部门确定。
明示承办与办理环节
-/
def check_042c20f82110_9 : Rule :=
  ⟨"责任区或责任人不明确或者有争议的，", false, .department, "争议发生地的人民政府城市市容和环境卫生行政主管部门", .decision, "确定"⟩
theorem rule_042c20f82110_9 (e : Evidence) :
    review check_042c20f82110_9 e = .matched ↔ confirmed check_042c20f82110_9 e :=
  matched_iff check_042c20f82110_9 e
example : tests check_042c20f82110_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
