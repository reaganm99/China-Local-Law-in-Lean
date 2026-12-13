import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第五十二条（节选）　违反本条例第三十一条、第三十二条、第三十三条规定，未经依法注册登记或者取得相关许可，擅自从事犬只诊疗与经营活动的，由市场监督管理、农业农村等主管部门依法予以查处。
明列经办方与办理记录
-/
def check_f16a70cecd1a_52 : Rule :=
  ⟨"违反本条例第三十一条、第三十二条、第三十三条规定，未经依法注册登记或者取得相关许可，擅自从事犬只诊疗与经营活动的，", "市场监督管理、农业农村等主管部门", .listed, "依法予以查处"⟩
theorem rule_f16a70cecd1a_52 (e : Evidence) :
    recorded check_f16a70cecd1a_52 e = true ↔ e.inScope check_f16a70cecd1a_52.context = true ∧
      e.sameMatter = true ∧ required check_f16a70cecd1a_52 e :=
  recorded_iff check_f16a70cecd1a_52 e
example : tests check_f16a70cecd1a_52 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第六十九条（节选）　城市停车、车辆清洗、户外广告及招牌设置、城市照明、生活垃圾、餐厨垃圾、建筑垃圾的具体管理办法由市、县（市、区）人民政府依照本条例制定。
明列经办方与办理记录
-/
def check_76429ab315e3_69 : Rule :=
  ⟨"城市停车、车辆清洗、户外广告及招牌设置、城市照明、生活垃圾、餐厨垃圾、建筑垃圾的具体管理办法", "市、县（市、区）人民政府", .listed, "依照本条例制定"⟩
theorem rule_76429ab315e3_69 (e : Evidence) :
    recorded check_76429ab315e3_69 e = true ↔ e.inScope check_76429ab315e3_69.context = true ∧
      e.sameMatter = true ∧ required check_76429ab315e3_69 e :=
  recorded_iff check_76429ab315e3_69 e
example : tests check_76429ab315e3_69 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
