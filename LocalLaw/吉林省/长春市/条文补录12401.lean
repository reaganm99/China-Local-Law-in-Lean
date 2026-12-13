import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《长春市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
原文节选
第十四条（节选）　主任会议的会务工作由常务委员会办公厅具体承办，并指定专人作会议记录，起草会议纪要。
明列经办方与办理记录
-/
def check_9cd8f479527a_14 : Rule :=
  ⟨"主任会议的会务工作", "常务委员会办公厅", .listed, "具体承办，并指定专人作会议记录，起草会议纪要"⟩
theorem rule_9cd8f479527a_14 (e : Evidence) :
    recorded check_9cd8f479527a_14 e = true ↔ e.inScope check_9cd8f479527a_14.context = true ∧
      e.sameMatter = true ∧ required check_9cd8f479527a_14 e :=
  recorded_iff check_9cd8f479527a_14 e
example : tests check_9cd8f479527a_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第九条（节选）　伊通河城区段管理范围内已修建的涵闸、泵站、拦河坝和埋设的穿堤管道、缆线等建筑物、构筑物及设施，不符合规划和防洪工程安全要求的，由市水行政主管部门组织或者责令有关单位限期改造、迁移、关闭、拆除。
明列经办方与办理记录
-/
def check_e9fe6c53d35b_9 : Rule :=
  ⟨"伊通河城区段管理范围内已修建的涵闸、泵站、拦河坝和埋设的穿堤管道、缆线等建筑物、构筑物及设施，不符合规划和防洪工程安全要求的，", "市水行政主管部门", .listed, "组织或者责令有关单位限期改造、迁移、关闭、拆除"⟩
theorem rule_e9fe6c53d35b_9 (e : Evidence) :
    recorded check_e9fe6c53d35b_9 e = true ↔ e.inScope check_e9fe6c53d35b_9.context = true ∧
      e.sameMatter = true ∧ required check_e9fe6c53d35b_9 e :=
  recorded_iff check_e9fe6c53d35b_9 e
example : tests check_e9fe6c53d35b_9 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第四十五条（节选）　因城市建设需要必须迁移供热设施的，建设单位应当与供热经营企业签订迁移协议，由供热经营企业负责实施。
明列经办方与办理记录
-/
def check_50454684dd2d_45 : Rule :=
  ⟨"因城市建设需要必须迁移供热设施的，建设单位应当与供热经营企业签订迁移协议，", "供热经营企业", .listed, "负责实施"⟩
theorem rule_50454684dd2d_45 (e : Evidence) :
    recorded check_50454684dd2d_45 e = true ↔ e.inScope check_50454684dd2d_45.context = true ∧
      e.sameMatter = true ∧ required check_50454684dd2d_45 e :=
  recorded_iff check_50454684dd2d_45 e
example : tests check_50454684dd2d_45 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第十二条（节选）　度假区内集体土地的征收、征用及国有土地上房屋的征收由度假区管委会依照有关法律、法规组织实施。
明列经办方与办理记录
-/
def check_1be11c7ab170_12 : Rule :=
  ⟨"度假区内集体土地的征收、征用及国有土地上房屋的征收", "度假区管委会", .listed, "依照有关法律、法规组织实施"⟩
theorem rule_1be11c7ab170_12 (e : Evidence) :
    recorded check_1be11c7ab170_12 e = true ↔ e.inScope check_1be11c7ab170_12.context = true ∧
      e.sameMatter = true ∧ required check_1be11c7ab170_12 e :=
  recorded_iff check_1be11c7ab170_12 e
example : tests check_1be11c7ab170_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
