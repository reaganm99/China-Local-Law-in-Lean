import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第三十五条（节选）　具体实施办法由市人民政府制定。
制定编制主体
-/
def check_6b618fdf92f3_35 : Rule := ⟨"具体实施办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_6b618fdf92f3_35 (e : Evidence) :
    review check_6b618fdf92f3_35 e = .missing ↔ gap check_6b618fdf92f3_35 e :=
  gap_iff check_6b618fdf92f3_35 e
example : tests check_6b618fdf92f3_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第六条（节选）　专家咨询委员会的组成办法和工作规则由市、县（市）人民政府制定。
制定编制主体
-/
def check_08d775fd3901_6 : Rule := ⟨"专家咨询委员会的组成办法和工作规则", "市、县（市）人民政府", .prepare, "制定", false, false⟩
theorem rule_08d775fd3901_6 (e : Evidence) :
    review check_08d775fd3901_6 e = .missing ↔ gap check_08d775fd3901_6 e :=
  gap_iff check_08d775fd3901_6 e
example : tests check_08d775fd3901_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第六条（节选）　专家咨询委员会的组成办法和工作规则由市人民政府制定。
制定编制主体
-/
def check_c2bddb678f07_6 : Rule := ⟨"专家咨询委员会的组成办法和工作规则", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_c2bddb678f07_6 (e : Evidence) :
    review check_c2bddb678f07_6 e = .missing ↔ gap check_c2bddb678f07_6 e :=
  gap_iff check_c2bddb678f07_6 e
example : tests check_c2bddb678f07_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绵阳市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
原文节选
第十三条（节选）　停车设施补建的具体办法由市、县（市）人民政府制定。
制定编制主体
-/
def check_cf3157517ad5_13 : Rule := ⟨"停车设施补建的具体办法", "市、县（市）人民政府", .prepare, "制定", false, false⟩
theorem rule_cf3157517ad5_13 (e : Evidence) :
    review check_cf3157517ad5_13 e = .missing ↔ gap check_cf3157517ad5_13 e :=
  gap_iff check_cf3157517ad5_13 e
example : tests check_cf3157517ad5_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第十三条（节选）　未聘请物业服务企业的居住区由居（村）民委员会负责确定具体责任人；
办理管理主体
-/
def check_76429ab315e3_13 : Rule := ⟨"未聘请物业服务企业的居住区", "居（村）民委员会", .administer, "负责确定具体责任人", false, false⟩
theorem rule_76429ab315e3_13 (e : Evidence) :
    review check_76429ab315e3_13 e = .missing ↔ gap check_76429ab315e3_13 e :=
  gap_iff check_76429ab315e3_13 e
example : tests check_76429ab315e3_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第三十八条（节选）　非政府投资建设的城市功能照明设施由建设单位负责维护；
办理管理主体
-/
def check_76429ab315e3_38 : Rule := ⟨"非政府投资建设的城市功能照明设施", "建设单位", .administer, "负责维护", false, false⟩
theorem rule_76429ab315e3_38 (e : Evidence) :
    review check_76429ab315e3_38 e = .missing ↔ gap check_76429ab315e3_38 e :=
  gap_iff check_76429ab315e3_38 e
example : tests check_76429ab315e3_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第四十九条（节选）　生活垃圾分类的具体标准和方法由市容环卫行政主管部门制定并公布。
制定编制主体
-/
def check_76429ab315e3_49 : Rule := ⟨"生活垃圾分类的具体标准和方法", "市容环卫行政主管部门", .prepare, "制定并公布", false, false⟩
theorem rule_76429ab315e3_49 (e : Evidence) :
    review check_76429ab315e3_49 e = .missing ↔ gap check_76429ab315e3_49 e :=
  gap_iff check_76429ab315e3_49 e
example : tests check_76429ab315e3_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第二十条（节选）　重点河流和水库的名录由市人民政府水行政主管部门制定并且发布。
制定编制主体
-/
def check_958467b713fd_20 : Rule := ⟨"重点河流和水库的名录", "市人民政府水行政主管部门", .prepare, "制定并且发布", false, false⟩
theorem rule_958467b713fd_20 (e : Evidence) :
    review check_958467b713fd_20 e = .missing ↔ gap check_958467b713fd_20 e :=
  gap_iff check_958467b713fd_20 e
example : tests check_958467b713fd_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第四十一条（节选）　实施基本物业服务的条件、程序、收费标准等具体办法，由县（市、区）人民政府另行制定。
制定编制主体
-/
def check_f64256987074_41 : Rule := ⟨"实施基本物业服务的条件、程序、收费标准等具体办法，", "县（市、区）人民政府", .prepare, "制定", false, true⟩
theorem rule_f64256987074_41 (e : Evidence) :
    review check_f64256987074_41 e = .missing ↔ gap check_f64256987074_41 e :=
  gap_iff check_f64256987074_41 e
example : tests check_f64256987074_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
