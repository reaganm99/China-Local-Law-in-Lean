import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第二十条（节选）　专利违法行为由市专利管理部门依法查处,市专利管理部门可以根据实际需要委托区（市）专利管理部门查处。
明列经办方与办理记录
-/
def check_46af0c27b3cf_20 : Rule :=
  ⟨"专利违法行为", "市专利管理部门", .listed, "依法查处,市专利管理部门可以根据实际需要委托区（市）专利管理部门查处"⟩
theorem rule_46af0c27b3cf_20 (e : Evidence) :
    recorded check_46af0c27b3cf_20 e = true ↔ e.inScope check_46af0c27b3cf_20.context = true ∧
      e.sameMatter = true ∧ required check_46af0c27b3cf_20 e :=
  recorded_iff check_46af0c27b3cf_20 e
example : tests check_46af0c27b3cf_20 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第十八条（节选）　在农村集体资产经营中,需要对资产进行评估的,由农村集体经济组织委托具有评估资格的资产评估机构进行评估,将评估结果向本组织全体成员公布,并报市、区(市)农业行政管理部门和乡级人民政府备案。
明列经办方与办理记录
-/
def check_1673aa77b109_18 : Rule :=
  ⟨"在农村集体资产经营中,需要对资产进行评估的,", "农村集体经济组织", .listed, "委托具有评估资格的资产评估机构进行评估,将评估结果向本组织全体成员公布,并报市、区(市)农业行政管理部门和乡级人民政府备案"⟩
theorem rule_1673aa77b109_18 (e : Evidence) :
    recorded check_1673aa77b109_18 e = true ↔ e.inScope check_1673aa77b109_18.context = true ∧
      e.sameMatter = true ∧ required check_1673aa77b109_18 e :=
  recorded_iff check_1673aa77b109_18 e
example : tests check_1673aa77b109_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第三十一条（节选）　档案馆以及其他单位和个人对档案归属、档案移交存有异议时,由市、区(市)档案行政管理部门按照各自的管理权限做出决定。
明列经办方与办理记录
-/
def check_51c366a4ef51_31 : Rule :=
  ⟨"档案馆以及其他单位和个人对档案归属、档案移交存有异议时,", "市、区(市)档案行政管理部门", .listed, "按照各自的管理权限做出决定"⟩
theorem rule_51c366a4ef51_31 (e : Evidence) :
    recorded check_51c366a4ef51_31 e = true ↔ e.inScope check_51c366a4ef51_31.context = true ∧
      e.sameMatter = true ∧ required check_51c366a4ef51_31 e :=
  recorded_iff check_51c366a4ef51_31 e
example : tests check_51c366a4ef51_31 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第十条（节选）　市、区（市）红十字会可以设名誉会长和名誉副会长，由理事会依照中国红十字会章程和有关规定聘请。
明列经办方与办理记录
-/
def check_f178e0000861_10 : Rule :=
  ⟨"市、区（市）红十字会可以设名誉会长和名誉副会长，", "理事会", .listed, "依照中国红十字会章程和有关规定聘请"⟩
theorem rule_f178e0000861_10 (e : Evidence) :
    recorded check_f178e0000861_10 e = true ↔ e.inScope check_f178e0000861_10.context = true ∧
      e.sameMatter = true ∧ required check_f178e0000861_10 e :=
  recorded_iff check_f178e0000861_10 e
example : tests check_f178e0000861_10 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第四十二条（节选）　违反本条例规定，在饮用水水源保护区内从事农家乐、宾馆、酒店等经营性餐饮活动的，由有关部门依照无证无照经营相关规定依法查处。
明列经办方与办理记录
-/
def check_018cd44129b4_42 : Rule :=
  ⟨"违反本条例规定，在饮用水水源保护区内从事农家乐、宾馆、酒店等经营性餐饮活动的，", "有关部门", .listed, "依照无证无照经营相关规定依法查处"⟩
theorem rule_018cd44129b4_42 (e : Evidence) :
    recorded check_018cd44129b4_42 e = true ↔ e.inScope check_018cd44129b4_42.context = true ∧
      e.sameMatter = true ∧ required check_018cd44129b4_42 e :=
  recorded_iff check_018cd44129b4_42 e
example : tests check_018cd44129b4_42 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
