import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第十三条（节选）　常务委员会根据区域协调发展的需要，可以与其他设区的市建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_51f6c3c38542_13 : Rule :=
  ⟨"常务委员会根据区域协调发展的需要，", true, .withParty, "其他设区的市", "建立", "区域协同立法工作机制"⟩
theorem rule_51f6c3c38542_13 (e : Evidence) :
    review check_51f6c3c38542_13 e = .matched ↔ confirmed check_51f6c3c38542_13 e :=
  matched_iff check_51f6c3c38542_13 e
example : tests check_51f6c3c38542_13 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第六十三条（节选）　常务委员会法制工作机构可以对地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_51f6c3c38542_63 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_51f6c3c38542_63 (e : Evidence) :
    review check_51f6c3c38542_63 e = .matched ↔ confirmed check_51f6c3c38542_63 e :=
  matched_iff check_51f6c3c38542_63 e
example : tests check_51f6c3c38542_63 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第三十五条（节选）　建设单位不履行保修义务的，业主、业主委员会或者其委托的物业服务人可以向住房和城乡建设主管部门提出申请，
向字限定与同案行为核对
-/
def check_a18a1f7e6601_35 : Rule :=
  ⟨"建设单位不履行保修义务的，业主、业主委员会或者其委托的物业服务人", true, .toward, "住房和城乡建设主管部门", "提出", "申请"⟩
theorem rule_a18a1f7e6601_35 (e : Evidence) :
    review check_a18a1f7e6601_35 e = .matched ↔ confirmed check_a18a1f7e6601_35 e :=
  matched_iff check_a18a1f7e6601_35 e
example : tests check_a18a1f7e6601_35 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
