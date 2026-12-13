import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第十六条（节选）　农贸市场开办者应当与场内经营者订立合同，
与字限定与同案行为核对
-/
def check_066b49700ce5_16 : Rule :=
  ⟨"农贸市场开办者", false, .withParty, "场内经营者", "订立", "合同"⟩
theorem rule_066b49700ce5_16 (e : Evidence) :
    review check_066b49700ce5_16 e = .matched ↔ confirmed check_066b49700ce5_16 e :=
  matched_iff check_066b49700ce5_16 e
example : tests check_066b49700ce5_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第二十八条（节选）　高层公共建筑、大型商业综合体的所有人、管理人应当在建筑显著位置公示消防安全责任人、消防安全管理人及其职责，
在字限定与同案行为核对
-/
def check_e341f0e8bb79_28 : Rule :=
  ⟨"高层公共建筑、大型商业综合体的所有人、管理人", false, .setting, "建筑显著位置", "公示", "消防安全责任人、消防安全管理人及其职责"⟩
theorem rule_e341f0e8bb79_28 (e : Evidence) :
    review check_e341f0e8bb79_28 e = .matched ↔ confirmed check_e341f0e8bb79_28 e :=
  matched_iff check_e341f0e8bb79_28 e
example : tests check_e341f0e8bb79_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第十四条（节选）　新建住宅建设项目，开发建设单位应当在销售场所公示配套生活垃圾分类设施的位置、功能等内容。
在字限定与同案行为核对
-/
def check_27144837d422_14 : Rule :=
  ⟨"新建住宅建设项目，开发建设单位", false, .setting, "销售场所", "公示", "配套生活垃圾分类设施的位置、功能等内容"⟩
theorem rule_27144837d422_14 (e : Evidence) :
    review check_27144837d422_14 e = .matched ↔ confirmed check_27144837d422_14 e :=
  matched_iff check_27144837d422_14 e
example : tests check_27144837d422_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第三十三条（节选）　因意外停电导致电梯停用的，电梯使用单位应当对电梯运行状况进行检查，
对字限定与同案行为核对
-/
def check_27f5de6fba15_33 : Rule :=
  ⟨"因意外停电导致电梯停用的，电梯使用单位", false, .regarding, "电梯运行状况", "进行", "检查"⟩
theorem rule_27f5de6fba15_33 (e : Evidence) :
    review check_27f5de6fba15_33 e = .matched ↔ confirmed check_27f5de6fba15_33 e :=
  matched_iff check_27f5de6fba15_33 e
example : tests check_27f5de6fba15_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第二十四条（节选）　沿线乡（镇）人民政府和相关管理单位，应当对其管辖的引水管渠及其附属设施进行定期检查和日常巡查管护，
对字限定与同案行为核对
-/
def check_52b7c05a78a8_24 : Rule :=
  ⟨"沿线乡（镇）人民政府和相关管理单位，", false, .regarding, "其管辖的引水管渠及其附属设施", "进行", "定期检查和日常巡查管护"⟩
theorem rule_52b7c05a78a8_24 (e : Evidence) :
    review check_52b7c05a78a8_24 e = .matched ↔ confirmed check_52b7c05a78a8_24 e :=
  matched_iff check_52b7c05a78a8_24 e
example : tests check_52b7c05a78a8_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
