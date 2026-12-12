import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第七条（节选）　政府管理的公园广场由市、县（区）人民政府确定管理机构。
决定审批主体
-/
def check_fdcc39418e9d_7 : Rule := ⟨"政府管理的公园广场", "市、县（区）人民政府", .decide, "确定管理机构", false, false⟩
theorem rule_fdcc39418e9d_7 (e : Evidence) :
    review check_fdcc39418e9d_7 e = .missing ↔ gap check_fdcc39418e9d_7 e :=
  gap_iff check_fdcc39418e9d_7 e
example : tests check_fdcc39418e9d_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《柳州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784358689c5e69
原文节选
第二十条（节选）　历史文化名城保护规划由市人民政府组织编制，
组织实施主体
-/
def check_9134ee6f3886_20 : Rule := ⟨"历史文化名城保护规划", "市人民政府", .organize, "组织编制", false, false⟩
theorem rule_9134ee6f3886_20 (e : Evidence) :
    review check_9134ee6f3886_20 e = .missing ↔ gap check_9134ee6f3886_20 e :=
  gap_iff check_9134ee6f3886_20 e
example : tests check_9134ee6f3886_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第二十四条（节选）　新设管道、线路、交通等公共设施影响安全需要修剪树木的，由建设单位负责修剪。
办理管理主体
-/
def check_ee089d6b8452_24 : Rule := ⟨"新设管道、线路、交通等公共设施影响安全需要修剪树木的，", "建设单位", .administer, "负责修剪", false, false⟩
theorem rule_ee089d6b8452_24 (e : Evidence) :
    review check_ee089d6b8452_24 e = .missing ↔ gap check_ee089d6b8452_24 e :=
  gap_iff check_ee089d6b8452_24 e
example : tests check_ee089d6b8452_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第二十九条（节选）　临时占用城市绿地、城市树木砍伐手续的审批事项，由城市绿化行政主管部门实施；
组织实施主体
-/
def check_ee089d6b8452_29 : Rule := ⟨"临时占用城市绿地、城市树木砍伐手续的审批事项，", "城市绿化行政主管部门", .organize, "实施", false, false⟩
theorem rule_ee089d6b8452_29 (e : Evidence) :
    review check_ee089d6b8452_29 e = .missing ↔ gap check_ee089d6b8452_29 e :=
  gap_iff check_ee089d6b8452_29 e
example : tests check_ee089d6b8452_29 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第二十九条（节选）　柳江流域生态环境保护范围内的水利枢纽坝址前的漂浮物和水葫芦等污染水环境的水生植物，由水利枢纽经营管理单位负责清理。
办理管理主体
-/
def check_ced97e37df00_29 : Rule := ⟨"柳江流域生态环境保护范围内的水利枢纽坝址前的漂浮物和水葫芦等污染水环境的水生植物，", "水利枢纽经营管理单位", .administer, "负责清理", false, false⟩
theorem rule_ced97e37df00_29 (e : Evidence) :
    review check_ced97e37df00_29 e = .missing ↔ gap check_ced97e37df00_29 e :=
  gap_iff check_ced97e37df00_29 e
example : tests check_ced97e37df00_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第四十四条（节选）　开发建设单位逾期不治理的，由本级人民政府决定停止开发建设。
决定审批主体
-/
def check_ced97e37df00_44 : Rule := ⟨"开发建设单位逾期不治理的，", "本级人民政府", .decide, "决定停止开发建设", false, false⟩
theorem rule_ced97e37df00_44 (e : Evidence) :
    review check_ced97e37df00_44 e = .missing ↔ gap check_ced97e37df00_44 e :=
  gap_iff check_ced97e37df00_44 e
example : tests check_ced97e37df00_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《柳州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e2323a9586c
原文节选
第十条（节选）　规划和配套建设电动车停放充电场所及设施的具体规定由市人民政府制定。
制定编制主体
-/
def check_75b5ee52b50e_10 : Rule := ⟨"规划和配套建设电动车停放充电场所及设施的具体规定", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_75b5ee52b50e_10 (e : Evidence) :
    review check_75b5ee52b50e_10 e = .missing ↔ gap check_75b5ee52b50e_10 e :=
  gap_iff check_75b5ee52b50e_10 e
example : tests check_75b5ee52b50e_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第九条（节选）　莲花山控制性详细规划由市人民政府城乡规划主管部门组织编制。
组织实施主体
-/
def check_eea38aadb2d2_9 : Rule := ⟨"莲花山控制性详细规划", "市人民政府城乡规划主管部门", .organize, "组织编制", false, false⟩
theorem rule_eea38aadb2d2_9 (e : Evidence) :
    review check_eea38aadb2d2_9 e = .missing ↔ gap check_eea38aadb2d2_9 e :=
  gap_iff check_eea38aadb2d2_9 e
example : tests check_eea38aadb2d2_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
