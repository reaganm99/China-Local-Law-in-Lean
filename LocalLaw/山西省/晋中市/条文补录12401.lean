import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第四条（节选）　重点管理区为本市行政区域内的城市建成区和县（市、区）人民政府确定实行城市化管理的区域，具体范围由市、县（市、区）人民政府划定、调整，并向社会公布。
明列经办方与办理记录
-/
def check_f11c667e11e8_4 : Rule :=
  ⟨"重点管理区为本市行政区域内的城市建成区和县（市、区）人民政府确定实行城市化管理的区域，具体范围", "市、县（市、区）人民政府", .listed, "划定、调整，并向社会公布"⟩
theorem rule_f11c667e11e8_4 (e : Evidence) :
    recorded check_f11c667e11e8_4 e = true ↔ e.inScope check_f11c667e11e8_4.context = true ∧
      e.sameMatter = true ∧ required check_f11c667e11e8_4 e :=
  recorded_iff check_f11c667e11e8_4 e
example : tests check_f11c667e11e8_4 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文节选
第十六条（节选）　政府投资建设的海绵城市设施由市、县（市、区）人民政府相关主管部门负责运行维护，或者通过政府购买服务等方式按照合同约定运行维护。
明列经办方与办理记录
-/
def check_f015a54d8ddb_16 : Rule :=
  ⟨"政府投资建设的海绵城市设施", "市、县（市、区）人民政府相关主管部门", .listed, "负责运行维护，或者通过政府购买服务等方式按照合同约定运行维护"⟩
theorem rule_f015a54d8ddb_16 (e : Evidence) :
    recorded check_f015a54d8ddb_16 e = true ↔ e.inScope check_f015a54d8ddb_16.context = true ∧
      e.sameMatter = true ∧ required check_f015a54d8ddb_16 e :=
  recorded_iff check_f015a54d8ddb_16 e
example : tests check_f015a54d8ddb_16 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
