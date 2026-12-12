import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第十三条（节选）　责任区跨行政区域的，由共同的上一级市容和环境卫生行政主管部门确定。
决定审批主体
-/
def check_4ea739918036_13 : Rule := ⟨"责任区跨行政区域的，", "共同的上一级市容和环境卫生行政主管部门", .decide, "确定", false, false⟩
theorem rule_4ea739918036_13 (e : Evidence) :
    review check_4ea739918036_13 e = .missing ↔ gap check_4ea739918036_13 e :=
  gap_iff check_4ea739918036_13 e
example : tests check_4ea739918036_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《防城港市小广告发布管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e5605d80399
原文节选
第十三条（节选）　未实行物业管理的，由街道办事处负责设置。
办理管理主体
-/
def check_f2f61df2a5ee_13 : Rule := ⟨"未实行物业管理的，", "街道办事处", .administer, "负责设置", false, false⟩
theorem rule_f2f61df2a5ee_13 (e : Evidence) :
    review check_f2f61df2a5ee_13 e = .missing ↔ gap check_f2f61df2a5ee_13 e :=
  gap_iff check_f2f61df2a5ee_13 e
example : tests check_f2f61df2a5ee_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第十五条（节选）　有关的专门委员会提出的法规案，由有关的专门委员会负责组织起草。
办理管理主体
-/
def check_738e59bdae18_15 : Rule := ⟨"有关的专门委员会提出的法规案，", "有关的专门委员会", .administer, "负责组织起草", false, false⟩
theorem rule_738e59bdae18_15 (e : Evidence) :
    review check_738e59bdae18_15 e = .missing ↔ gap check_738e59bdae18_15 e :=
  gap_iff check_738e59bdae18_15 e
example : tests check_738e59bdae18_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第四十一条（节选）　继续审议的，由法制和监察司法委员会根据会议审议意见对法规草案进行修改，
决定审批主体
-/
def check_738e59bdae18_41 : Rule := ⟨"继续审议的，", "法制和监察司法委员会根据会议", .decide, "审议意见对法规草案进行修改", false, false⟩
theorem rule_738e59bdae18_41 (e : Evidence) :
    review check_738e59bdae18_41 e = .missing ↔ gap check_738e59bdae18_41 e :=
  gap_iff check_738e59bdae18_41 e
example : tests check_738e59bdae18_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第五十三条（节选）　公布法规、报送法规备案材料的具体工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_738e59bdae18_53 : Rule := ⟨"公布法规、报送法规备案材料的具体工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_738e59bdae18_53 (e : Evidence) :
    review check_738e59bdae18_53 e = .missing ↔ gap check_738e59bdae18_53 e :=
  gap_iff check_738e59bdae18_53 e
example : tests check_738e59bdae18_53 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第二条（节选）　具体范围由市人民政府确定，
决定审批主体
-/
def check_dd01acd33b9b_2 : Rule := ⟨"具体范围", "市人民政府", .decide, "确定", false, false⟩
theorem rule_dd01acd33b9b_2 (e : Evidence) :
    review check_dd01acd33b9b_2 e = .missing ↔ gap check_dd01acd33b9b_2 e :=
  gap_iff check_dd01acd33b9b_2 e
example : tests check_dd01acd33b9b_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第二十三条（节选）　重点保护区、一般保护区现有轮伐期不足十年的用材林由市、区人民政府制定规划和鼓励措施，
制定编制主体
-/
def check_dd01acd33b9b_23 : Rule := ⟨"重点保护区、一般保护区现有轮伐期不足十年的用材林", "市、区人民政府", .prepare, "制定规划和鼓励措施", false, false⟩
theorem rule_dd01acd33b9b_23 (e : Evidence) :
    review check_dd01acd33b9b_23 e = .missing ↔ gap check_dd01acd33b9b_23 e :=
  gap_iff check_dd01acd33b9b_23 e
example : tests check_dd01acd33b9b_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
