import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第五十七条（节选）　市中级人民法院、市人民检察院和各区县人民代表大会常务委员会认为市人民政府发布的规章同宪法、法律、法规的规定相抵触的，可以向市人民代表大会常务委员会书面提出进行审查的要求，由常务委员会工作机构分送有关的专门委员会进行审查、提出意见。
明列经办方与办理记录
-/
def check_6fd0924362eb_57 : Rule :=
  ⟨"市中级人民法院、市人民检察院和各区县人民代表大会常务委员会认为市人民政府发布的规章同宪法、法律、法规的规定相抵触的，可以向市人民代表大会常务委员会书面提出进行审查的要求，", "常务委员会工作机构分送有关的专门委员会", .listed, "进行审查、提出意见"⟩
theorem rule_6fd0924362eb_57 (e : Evidence) :
    recorded check_6fd0924362eb_57 e = true ↔ e.inScope check_6fd0924362eb_57.context = true ∧
      e.sameMatter = true ∧ required check_6fd0924362eb_57 e :=
  recorded_iff check_6fd0924362eb_57 e
example : tests check_6fd0924362eb_57 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第七十七条（节选）　业主、物业使用人违反本条例第五十三条禁止性规定的，由有关行政主管部门按照职责分工依法查处。
明列经办方与办理记录
-/
def check_f8d46ccd85fa_77 : Rule :=
  ⟨"业主、物业使用人违反本条例第五十三条禁止性规定的，", "有关行政主管部门", .listed, "按照职责分工依法查处"⟩
theorem rule_f8d46ccd85fa_77 (e : Evidence) :
    recorded check_f8d46ccd85fa_77 e = true ↔ e.inScope check_f8d46ccd85fa_77.context = true ∧
      e.sameMatter = true ∧ required check_f8d46ccd85fa_77 e :=
  recorded_iff check_f8d46ccd85fa_77 e
example : tests check_f8d46ccd85fa_77 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第四十八条（节选）　（二）违反第一款第四项规定，在消落区从事农作物种植的，由市、区县人民政府农业和畜牧主管部门责令改正，限期清除。
明列经办方与办理记录
-/
def check_004236776583_48 : Rule :=
  ⟨"（二）违反第一款第四项规定，在消落区从事农作物种植的，", "市、区县人民政府农业和畜牧主管部门", .listed, "责令改正，限期清除"⟩
theorem rule_004236776583_48 (e : Evidence) :
    recorded check_004236776583_48 e = true ↔ e.inScope check_004236776583_48.context = true ∧
      e.sameMatter = true ∧ required check_004236776583_48 e :=
  recorded_iff check_004236776583_48 e
example : tests check_004236776583_48 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
