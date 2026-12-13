import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第三十五条（节选）　注册地在其他省、市的建筑企业在本市从事建筑市场活动，应当向市城乡建设行政主管部门报送相关企业信息，
向字限定与同案行为核对
-/
def check_3cff60a6dfe5_35 : Rule :=
  ⟨"注册地在其他省、市的建筑企业在本市从事建筑市场活动，", false, .toward, "市城乡建设行政主管部门", "报送", "相关企业信息"⟩
theorem rule_3cff60a6dfe5_35 (e : Evidence) :
    review check_3cff60a6dfe5_35 e = .matched ↔ confirmed check_3cff60a6dfe5_35 e :=
  matched_iff check_3cff60a6dfe5_35 e
example : tests check_3cff60a6dfe5_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第十八条（节选）　户外广告设置人应当向市、县（市）、上街区城市管理行政主管部门提出申请，
向字限定与同案行为核对
-/
def check_f317c6cba3f7_18 : Rule :=
  ⟨"户外广告设置人", false, .toward, "市、县（市）、上街区城市管理行政主管部门", "提出", "申请"⟩
theorem rule_f317c6cba3f7_18 (e : Evidence) :
    review check_f317c6cba3f7_18 e = .matched ↔ confirmed check_f317c6cba3f7_18 e :=
  matched_iff check_f317c6cba3f7_18 e
example : tests check_f317c6cba3f7_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第十六条（节选）　市、县（市、区）燃气行政主管部门应当对燃气供应站（点）是否符合本条例第十五条规定的条件进行检查；
对字限定与同案行为核对
-/
def check_c436ee3d9097_16 : Rule :=
  ⟨"市、县（市、区）燃气行政主管部门", false, .regarding, "燃气供应站（点）是否符合本条例第十五条规定的条件", "进行", "检查"⟩
theorem rule_c436ee3d9097_16 (e : Evidence) :
    review check_c436ee3d9097_16 e = .matched ↔ confirmed check_c436ee3d9097_16 e :=
  matched_iff check_c436ee3d9097_16 e
example : tests check_c436ee3d9097_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第九条（节选）　市人民政府应当与开封市、许昌市、周口市人民政府加强区域协同，
与字限定与同案行为核对
-/
def check_630ed554cab9_9 : Rule :=
  ⟨"市人民政府", false, .withParty, "开封市、许昌市、周口市人民政府", "加强", "区域协同"⟩
theorem rule_630ed554cab9_9 (e : Evidence) :
    review check_630ed554cab9_9 e = .matched ↔ confirmed check_630ed554cab9_9 e :=
  matched_iff check_630ed554cab9_9 e
example : tests check_630ed554cab9_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
