import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第四条（节选）　市、县（市）、区供销合作社联合社是再生资源回收利用主管部门，市再生资源回收利用管理机构应当按照职责分工，做好本行政区域内再生资源回收利用的日常管理工作。
依明示要求办理
-/
def check_e06515dc428c_4 : Rule := ⟨"市、县（市）、区供销合作社联合社是再生资源回收利用主管部门，市再生资源回收利用管理机构", .instruction, "按照职责分工", "做好本行政区域内再生资源回收利用的日常管理工作"⟩
theorem rule_e06515dc428c_4 (e : Evidence) :
    review check_e06515dc428c_4 e = .missing ↔ gap check_e06515dc428c_4 e :=
  gap_iff check_e06515dc428c_4 e
example : tests check_e06515dc428c_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第二十六条（节选）　市、县（市）、镇人民政府应当根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_50564963874a_26 : Rule := ⟨"市、县（市）、镇人民政府", .instruction, "根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_50564963874a_26 (e : Evidence) :
    review check_50564963874a_26 e = .missing ↔ gap check_50564963874a_26 e :=
  gap_iff check_50564963874a_26 e
example : tests check_50564963874a_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第三十三条（节选）　市、县（市）、区人民政府应当按照国家、省、市有关标准、规范，设置焚烧发电、卫生填埋、厨余垃圾处理等分类处理场所。
依明示要求办理
-/
def check_6677b34f8a8a_33 : Rule := ⟨"市、县（市）、区人民政府", .instruction, "按照国家、省、市有关标准、规范", "设置焚烧发电、卫生填埋、厨余垃圾处理等分类处理场所"⟩
theorem rule_6677b34f8a8a_33 (e : Evidence) :
    review check_6677b34f8a8a_33 e = .missing ↔ gap check_6677b34f8a8a_33 e :=
  gap_iff check_6677b34f8a8a_33 e
example : tests check_6677b34f8a8a_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第八条（节选）　市、县（市）区人民政府应当结合本地实际，制定残疾预防制度和残疾人年度康复工作计划。
结合特定情况办理
-/
def check_c2108b97db0c_8 : Rule := ⟨"市、县（市）区人民政府", .consider, "结合本地实际", "制定残疾预防制度和残疾人年度康复工作计划"⟩
theorem rule_c2108b97db0c_8 (e : Evidence) :
    review check_c2108b97db0c_8 e = .missing ↔ gap check_c2108b97db0c_8 e :=
  gap_iff check_c2108b97db0c_8 e
example : tests check_c2108b97db0c_8 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
