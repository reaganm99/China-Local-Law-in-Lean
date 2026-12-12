import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第十三条（节选）　其他六堡茶文化资源丰富、空间分布集中的区域，可以由市人民政府确定为六堡茶文化保护区。
可选承办与办理环节
-/
def check_679791455ea8_13 : Rule :=
  ⟨"其他六堡茶文化资源丰富、空间分布集中的区域，可以", true, .government, "市人民政府", .decision, "确定为六堡茶文化保护区"⟩
theorem rule_679791455ea8_13 (e : Evidence) :
    review check_679791455ea8_13 e = .matched ↔ confirmed check_679791455ea8_13 e :=
  matched_iff check_679791455ea8_13 e
example : tests check_679791455ea8_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .unused, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第二十条（节选）　重点管理区内养犬应当缴纳养犬管理服务费，具体办法由市人民政府另行制定并公布实施。
明示承办与办理环节
-/
def check_de6a1a24cc7b_20 : Rule :=
  ⟨"重点管理区内养犬应当缴纳养犬管理服务费，具体办法", false, .government, "市人民政府", .drafting, "另行制定并公布实施"⟩
theorem rule_de6a1a24cc7b_20 (e : Evidence) :
    review check_de6a1a24cc7b_20 e = .matched ↔ confirmed check_de6a1a24cc7b_20 e :=
  matched_iff check_de6a1a24cc7b_20 e
example : tests check_de6a1a24cc7b_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第五十四条（节选）　违反本条例第三十条规定，饲养人未立即清理宠物在城市道路或者其他公共场所排泄的粪便的，由市容和环境卫生行政主管部门责令清理；
明示承办与办理环节
-/
def check_51a243f639ad_54 : Rule :=
  ⟨"违反本条例第三十条规定，饲养人未立即清理宠物在城市道路或者其他公共场所排泄的粪便的，", false, .department, "市容和环境卫生行政主管部门", .order, "责令清理"⟩
theorem rule_51a243f639ad_54 (e : Evidence) :
    review check_51a243f639ad_54 e = .matched ↔ confirmed check_51a243f639ad_54 e :=
  matched_iff check_51a243f639ad_54 e
example : tests check_51a243f639ad_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
