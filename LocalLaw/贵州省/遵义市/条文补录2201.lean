import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第六条（节选）　历史文化名城保护委员会的日常工作由市住房城乡建设主管部门负责。
办理管理主体
-/
def check_44cd8f29d895_6 : Rule := ⟨"历史文化名城保护委员会的日常工作", "市住房城乡建设主管部门", .administer, "负责", false, false⟩
theorem rule_44cd8f29d895_6 (e : Evidence) :
    review check_44cd8f29d895_6 e = .missing ↔ gap check_44cd8f29d895_6 e :=
  gap_iff check_44cd8f29d895_6 e
example : tests check_44cd8f29d895_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第二十六条（节选）　县道养护由县级人民政府交通运输主管部门组织实施。
组织实施主体
-/
def check_be816bd445be_26 : Rule := ⟨"县道养护", "县级人民政府交通运输主管部门", .organize, "组织实施", false, false⟩
theorem rule_be816bd445be_26 (e : Evidence) :
    review check_be816bd445be_26 e = .missing ↔ gap check_be816bd445be_26 e :=
  gap_iff check_be816bd445be_26 e
example : tests check_be816bd445be_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第十条（节选）　重要的行政管理类法规草案，由市人民政府法制工作机构组织起草；
组织实施主体
-/
def check_125278d274f5_10 : Rule := ⟨"重要的行政管理类法规草案，", "市人民政府法制工作机构", .organize, "组织起草", false, false⟩
theorem rule_125278d274f5_10 (e : Evidence) :
    review check_125278d274f5_10 e = .missing ↔ gap check_125278d274f5_10 e :=
  gap_iff check_125278d274f5_10 e
example : tests check_125278d274f5_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第四十六条（节选）　法制工作机构会同有关专门委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_125278d274f5_46 : Rule := ⟨"法制工作机构会同有关专门委员会研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_125278d274f5_46 (e : Evidence) :
    review check_125278d274f5_46 e = .missing ↔ gap check_125278d274f5_46 e :=
  gap_iff check_125278d274f5_46 e
example : tests check_125278d274f5_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第十二条（节选）　跨县级行政区域的违法建设和市新区管理机构管理区域内的违法建设，由市自然资源主管部门负责查处。
办理管理主体
-/
def check_a47651b214d0_12 : Rule := ⟨"跨县级行政区域的违法建设和市新区管理机构管理区域内的违法建设，", "市自然资源主管部门", .administer, "负责查处", false, false⟩
theorem rule_a47651b214d0_12 (e : Evidence) :
    review check_a47651b214d0_12 e = .missing ↔ gap check_a47651b214d0_12 e :=
  gap_iff check_a47651b214d0_12 e
example : tests check_a47651b214d0_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
