import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第八条（节选）　市、县（市、区）人民政府对在传统地方戏剧保护工作中做出突出贡献的组织和个人，按照国家有关规定予以表彰、奖励。
单类引用要求核对
-/
def check_4b4f180cab7f_8 : Rule :=
  ⟨"市、县（市、区）人民政府对在传统地方戏剧保护工作中做出突出贡献的组织和个人，", "按照国家有关规定", .national, none, "予以表彰、奖励"⟩
theorem rule_4b4f180cab7f_8 (e : Evidence) :
    review check_4b4f180cab7f_8 e = .conforms ↔ aligned check_4b4f180cab7f_8 e :=
  aligned_iff check_4b4f180cab7f_8 e
example : tests check_4b4f180cab7f_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第二十四条（节选）　纳入城市景观风貌保护专项规划的山体，属于风景名胜区的，按照相关法律法规的规定，予以严格保护。
两类引用要求核对
-/
def check_cff42ec3936d_24 : Rule :=
  ⟨"纳入城市景观风貌保护专项规划的山体，属于风景名胜区的，", "按照相关法律法规的规定", .laws, (some .regulations), "予以严格保护"⟩
theorem rule_cff42ec3936d_24 (e : Evidence) :
    review check_cff42ec3936d_24 e = .conforms ↔ aligned check_cff42ec3936d_24 e :=
  aligned_iff check_cff42ec3936d_24 e
example : tests check_cff42ec3936d_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第三十七条（节选）　纳入城市景观风貌保护专项规划的绿地，属于风景名胜区的，按照相关法律法规的规定，予以严格保护。
两类引用要求核对
-/
def check_cff42ec3936d_37 : Rule :=
  ⟨"纳入城市景观风貌保护专项规划的绿地，属于风景名胜区的，", "按照相关法律法规的规定", .laws, (some .regulations), "予以严格保护"⟩
theorem rule_cff42ec3936d_37 (e : Evidence) :
    review check_cff42ec3936d_37 e = .conforms ↔ aligned check_cff42ec3936d_37 e :=
  aligned_iff check_cff42ec3936d_37 e
example : tests check_cff42ec3936d_37 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第五十四条（节选）　无量宝塔、张澜旧居、罗瑞卿故居、川北行署办公楼旧址、南充市解放纪念碑、奎阁等文物保护单位、历史文化街区、历史建筑的保护按照相关法律法规规定执行。
两类引用要求核对
-/
def check_cff42ec3936d_54 : Rule :=
  ⟨"无量宝塔、张澜旧居、罗瑞卿故居、川北行署办公楼旧址、南充市解放纪念碑、奎阁等文物保护单位、历史文化街区、历史建筑的保护", "按照相关法律法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_cff42ec3936d_54 (e : Evidence) :
    review check_cff42ec3936d_54 e = .conforms ↔ aligned check_cff42ec3936d_54 e :=
  aligned_iff check_cff42ec3936d_54 e
example : tests check_cff42ec3936d_54 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
