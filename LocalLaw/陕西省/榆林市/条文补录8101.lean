import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第六十三条（节选）　市人民代表大会常务委员会法制工作委员会可以对市地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_ddab9aed31ca_63 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作委员会", true, .regarding, "市地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_ddab9aed31ca_63 (e : Evidence) :
    review check_ddab9aed31ca_63 e = .matched ↔ confirmed check_ddab9aed31ca_63 e :=
  matched_iff check_ddab9aed31ca_63 e
example : tests check_ddab9aed31ca_63 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第三十四条（节选）　无定河流域石油开采单位应当对原油脱出的废水进行处理，
对字限定与同案行为核对
-/
def check_4454751c6179_34 : Rule :=
  ⟨"无定河流域石油开采单位", false, .regarding, "原油脱出的废水", "进行", "处理"⟩
theorem rule_4454751c6179_34 (e : Evidence) :
    review check_4454751c6179_34 e = .matched ↔ confirmed check_4454751c6179_34 e :=
  matched_iff check_4454751c6179_34 e
example : tests check_4454751c6179_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第十九条（节选）　市、县（市、区）气象主管机构和有关部门，应当对重点单位落实气象灾害防御责任情况进行监督检查，
对字限定与同案行为核对
-/
def check_bfac67d6177d_19 : Rule :=
  ⟨"市、县（市、区）气象主管机构和有关部门，", false, .regarding, "重点单位落实气象灾害防御责任情况", "进行", "监督检查"⟩
theorem rule_bfac67d6177d_19 (e : Evidence) :
    review check_bfac67d6177d_19 e = .matched ↔ confirmed check_bfac67d6177d_19 e :=
  matched_iff check_bfac67d6177d_19 e
example : tests check_bfac67d6177d_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第三十二条（节选）　园林、环卫和消防部门应当对绿化、环卫、消防用水设施加强管理，
对字限定与同案行为核对
-/
def check_749cf656eb43_32 : Rule :=
  ⟨"园林、环卫和消防部门", false, .regarding, "绿化、环卫、消防用水设施", "加强", "管理"⟩
theorem rule_749cf656eb43_32 (e : Evidence) :
    review check_749cf656eb43_32 e = .matched ↔ confirmed check_749cf656eb43_32 e :=
  matched_iff check_749cf656eb43_32 e
example : tests check_749cf656eb43_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
