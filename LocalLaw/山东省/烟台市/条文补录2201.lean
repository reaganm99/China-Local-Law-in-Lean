import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第四条（节选）　市人民政府统一领导养马岛生态环境保护工作，建立生态保护体制机制，具体办法由市人民政府组织制定实施。
组织实施主体
-/
def check_9f80de44b6b3_4 : Rule := ⟨"市人民政府统一领导养马岛生态环境保护工作，建立生态保护体制机制，具体办法", "市人民政府", .organize, "组织制定实施", false, false⟩
theorem rule_9f80de44b6b3_4 (e : Evidence) :
    review check_9f80de44b6b3_4 e = .missing ↔ gap check_9f80de44b6b3_4 e :=
  gap_iff check_9f80de44b6b3_4 e
example : tests check_9f80de44b6b3_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第十四条（节选）　对没有列入年度计划的地方性法规项目建议，急需当年审议制定且条件成熟的，由主任会议决定补充列入年度地方性法规计划。
决定审批主体
-/
def check_77fa3048e858_14 : Rule := ⟨"对没有列入年度计划的地方性法规项目建议，急需当年审议制定且条件成熟的，", "主任会议", .decide, "决定补充列入年度地方性法规计划", false, false⟩
theorem rule_77fa3048e858_14 (e : Evidence) :
    review check_77fa3048e858_14 e = .missing ↔ gap check_77fa3048e858_14 e :=
  gap_iff check_77fa3048e858_14 e
example : tests check_77fa3048e858_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第五十六条（节选）　市人民代表大会及其常务委员会会议通过的地方性法规，由市人民代表大会常务委员会报省人民代表大会常务委员会批准。
决定审批主体
-/
def check_77fa3048e858_56 : Rule := ⟨"市人民代表大会及其常务委员会会议通过的地方性法规，", "市人民代表大会常务委员会报省人民代表大会常务委员会", .decide, "批准", false, false⟩
theorem rule_77fa3048e858_56 (e : Evidence) :
    review check_77fa3048e858_56 e = .missing ↔ gap check_77fa3048e858_56 e :=
  gap_iff check_77fa3048e858_56 e
example : tests check_77fa3048e858_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第五条（节选）　山长制的具体办法，由市人民政府制定。
制定编制主体
-/
def check_7fc810291c8b_5 : Rule := ⟨"山长制的具体办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_7fc810291c8b_5 (e : Evidence) :
    review check_7fc810291c8b_5 e = .missing ↔ gap check_7fc810291c8b_5 e :=
  gap_iff check_7fc810291c8b_5 e
example : tests check_7fc810291c8b_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第十条（节选）　协商未能解决的，由市人民政府协调解决。
组织实施主体
-/
def check_e4c982dcb40d_10 : Rule := ⟨"协商未能解决的，", "市人民政府", .organize, "协调解决", false, false⟩
theorem rule_e4c982dcb40d_10 (e : Evidence) :
    review check_e4c982dcb40d_10 e = .missing ↔ gap check_e4c982dcb40d_10 e :=
  gap_iff check_e4c982dcb40d_10 e
example : tests check_e4c982dcb40d_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第十九条（节选）　政府投资建设项目中的海绵城市设施，由相关职能部门负责运营维护；
办理管理主体
-/
def check_dc5d019adc77_19 : Rule := ⟨"政府投资建设项目中的海绵城市设施，", "相关职能部门", .administer, "负责运营维护", false, false⟩
theorem rule_dc5d019adc77_19 (e : Evidence) :
    review check_dc5d019adc77_19 e = .missing ↔ gap check_dc5d019adc77_19 e :=
  gap_iff check_dc5d019adc77_19 e
example : tests check_dc5d019adc77_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第九条（节选）　直接取用地下水、地表水的用水单位，用水计划由市、区（市）人民政府水行政主管部门制定下达。
制定编制主体
-/
def check_6401d47f0ce9_9 : Rule := ⟨"直接取用地下水、地表水的用水单位，用水计划", "市、区（市）人民政府水行政主管部门", .prepare, "制定下达", false, false⟩
theorem rule_6401d47f0ce9_9 (e : Evidence) :
    review check_6401d47f0ce9_9 e = .missing ↔ gap check_6401d47f0ce9_9 e :=
  gap_iff check_6401d47f0ce9_9 e
example : tests check_6401d47f0ce9_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第四条（节选）　市人民政府统一领导芝罘岛生态环境保护工作，建立生态保护体制机制，具体办法由市人民政府组织制定实施。
组织实施主体
-/
def check_80597f13aeed_4 : Rule := ⟨"市人民政府统一领导芝罘岛生态环境保护工作，建立生态保护体制机制，具体办法", "市人民政府", .organize, "组织制定实施", false, false⟩
theorem rule_80597f13aeed_4 (e : Evidence) :
    review check_80597f13aeed_4 e = .missing ↔ gap check_80597f13aeed_4 e :=
  gap_iff check_80597f13aeed_4 e
example : tests check_80597f13aeed_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
