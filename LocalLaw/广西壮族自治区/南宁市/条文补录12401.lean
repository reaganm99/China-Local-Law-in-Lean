import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第五十七条（节选）　需要对地方性法规进行解释的，常务委员会法制工作机构应当会同有关的专门委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
明列经办方与办理记录
-/
def check_1cf7b48db569_57 : Rule :=
  ⟨"需要对地方性法规进行解释的，常务委员会法制工作机构应当会同有关的专门委员会研究拟订地方性法规解释草案，", "主任会议", .listed, "决定列入常务委员会会议议程"⟩
theorem rule_1cf7b48db569_57 (e : Evidence) :
    recorded check_1cf7b48db569_57 e = true ↔ e.inScope check_1cf7b48db569_57.context = true ∧
      e.sameMatter = true ∧ required check_1cf7b48db569_57 e :=
  recorded_iff check_1cf7b48db569_57 e
example : tests check_1cf7b48db569_57 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第五条（节选）　在本市行政区域内除交通不便的地区外，均属实行火葬的区域（以下简称火葬区），具体划分由南宁市人民政府提出并按规定程序报自治区人民政府批准。
明列经办方与办理记录
-/
def check_cb2c1575f409_5 : Rule :=
  ⟨"在本市行政区域内除交通不便的地区外，均属实行火葬的区域（以下简称火葬区），具体划分", "南宁市人民政府", .listed, "提出并按规定程序报自治区人民政府批准"⟩
theorem rule_cb2c1575f409_5 (e : Evidence) :
    recorded check_cb2c1575f409_5 e = true ↔ e.inScope check_cb2c1575f409_5.context = true ∧
      e.sameMatter = true ∧ required check_cb2c1575f409_5 e :=
  recorded_iff check_cb2c1575f409_5 e
example : tests check_cb2c1575f409_5 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第三十七条（节选）　违反本条例规定的行为，触犯其他法律、法规规定的，由有关部门依照其他法律、法规的规定处理。
明列经办方与办理记录
-/
def check_19822b9404c3_37 : Rule :=
  ⟨"违反本条例规定的行为，触犯其他法律、法规规定的，", "有关部门", .listed, "依照其他法律、法规的规定处理"⟩
theorem rule_19822b9404c3_37 (e : Evidence) :
    recorded check_19822b9404c3_37 e = true ↔ e.inScope check_19822b9404c3_37.context = true ∧
      e.sameMatter = true ∧ required check_19822b9404c3_37 e :=
  recorded_iff check_19822b9404c3_37 e
example : tests check_19822b9404c3_37 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第三十九条（节选）　违反本条例其他规定的，由有关行政主管部门依照有关法律、法规的规定处理。
明列经办方与办理记录
-/
def check_0c6ee43ad832_39 : Rule :=
  ⟨"违反本条例其他规定的，", "有关行政主管部门", .listed, "依照有关法律、法规的规定处理"⟩
theorem rule_0c6ee43ad832_39 (e : Evidence) :
    recorded check_0c6ee43ad832_39 e = true ↔ e.inScope check_0c6ee43ad832_39.context = true ∧
      e.sameMatter = true ∧ required check_0c6ee43ad832_39 e :=
  recorded_iff check_0c6ee43ad832_39 e
example : tests check_0c6ee43ad832_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
