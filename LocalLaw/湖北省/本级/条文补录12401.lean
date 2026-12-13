import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第十四条（节选）　自贸试验区各片区可以借鉴国内外先进经验，结合片区实际，采用市场化运营管理模式，由专业运营公司负责片区的规划、建设、管理和服务等工作。
明列经办方与办理记录
-/
def check_42a3bf1a96dd_14 : Rule :=
  ⟨"自贸试验区各片区可以借鉴国内外先进经验，结合片区实际，采用市场化运营管理模式，", "专业运营公司", .listed, "负责片区的规划、建设、管理和服务等工作"⟩
theorem rule_42a3bf1a96dd_14 (e : Evidence) :
    recorded check_42a3bf1a96dd_14 e = true ↔ e.inScope check_42a3bf1a96dd_14.context = true ∧
      e.sameMatter = true ∧ required check_42a3bf1a96dd_14 e :=
  recorded_iff check_42a3bf1a96dd_14 e
example : tests check_42a3bf1a96dd_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第十五条（节选）　易涝地区县乡两级水利工程农业排涝水费，按照实际受益面积和省人民政府批准的范围和标准分解到户，由财政部门征收，纳入财政专户储存，专项用于易涝地区的公益性排涝，严格实行收支两条线管理。
明列经办方与办理记录
-/
def check_b9f8042eab38_15 : Rule :=
  ⟨"易涝地区县乡两级水利工程农业排涝水费，按照实际受益面积和省人民政府批准的范围和标准分解到户，", "财政部门", .listed, "征收，纳入财政专户储存，专项用于易涝地区的公益性排涝，严格实行收支两条线管理"⟩
theorem rule_b9f8042eab38_15 (e : Evidence) :
    recorded check_b9f8042eab38_15 e = true ↔ e.inScope check_b9f8042eab38_15.context = true ∧
      e.sameMatter = true ∧ required check_b9f8042eab38_15 e :=
  recorded_iff check_b9f8042eab38_15 e
example : tests check_b9f8042eab38_15 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第五十条（节选）　其土地使用权由县以上土地行政主管部门重新确认。
明列经办方与办理记录
-/
def check_4631bcea6ac5_50 : Rule :=
  ⟨"其土地使用权", "县以上土地行政主管部门", .listed, "重新确认"⟩
theorem rule_4631bcea6ac5_50 (e : Evidence) :
    recorded check_4631bcea6ac5_50 e = true ↔ e.inScope check_4631bcea6ac5_50.context = true ∧
      e.sameMatter = true ∧ required check_4631bcea6ac5_50 e :=
  recorded_iff check_4631bcea6ac5_50 e
example : tests check_4631bcea6ac5_50 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第十条（节选）　县级以上红十字会可以设名誉会长和名誉副会长，由理事会依照章程和有关规定聘请。
明列经办方与办理记录
-/
def check_0bf31ff8f023_10 : Rule :=
  ⟨"县级以上红十字会可以设名誉会长和名誉副会长，", "理事会", .listed, "依照章程和有关规定聘请"⟩
theorem rule_0bf31ff8f023_10 (e : Evidence) :
    recorded check_0bf31ff8f023_10 e = true ↔ e.inScope check_0bf31ff8f023_10.context = true ∧
      e.sameMatter = true ∧ required check_0bf31ff8f023_10 e :=
  recorded_iff check_0bf31ff8f023_10 e
example : tests check_0bf31ff8f023_10 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第五条（节选）　乡镇统计站执行综合统计职能，其行政工作由乡镇人民政府领导，统计业务接受县统计主管部门指导。
明列经办方与办理记录
-/
def check_a92d71086f35_5 : Rule :=
  ⟨"乡镇统计站执行综合统计职能，其行政工作", "乡镇人民政府", .listed, "领导，统计业务接受县统计主管部门指导"⟩
theorem rule_a92d71086f35_5 (e : Evidence) :
    recorded check_a92d71086f35_5 e = true ↔ e.inScope check_a92d71086f35_5.context = true ∧
      e.sameMatter = true ∧ required check_a92d71086f35_5 e :=
  recorded_iff check_a92d71086f35_5 e
example : tests check_a92d71086f35_5 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
