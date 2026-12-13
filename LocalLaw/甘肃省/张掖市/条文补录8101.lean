import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第十三条（节选）　城市公共区域设置的雕塑、绿化景观、休闲设施、公益宣传等景观小品，应当与周边风貌相协调，
与字限定与同案行为核对
-/
def check_bdbdb847ecdf_13 : Rule :=
  ⟨"城市公共区域设置的雕塑、绿化景观、休闲设施、公益宣传等景观小品，", false, .withParty, "周边风貌", "相协调", ""⟩
theorem rule_bdbdb847ecdf_13 (e : Evidence) :
    review check_bdbdb847ecdf_13 e = .matched ↔ confirmed check_bdbdb847ecdf_13 e :=
  matched_iff check_bdbdb847ecdf_13 e
example : tests check_bdbdb847ecdf_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第二十五条（节选）　临时占用城市绿化用地或者砍伐树木的，施工单位应当在现场显著位置设立告示牌，
在字限定与同案行为核对
-/
def check_5a6c76bd6ca1_25 : Rule :=
  ⟨"临时占用城市绿化用地或者砍伐树木的，施工单位", false, .setting, "现场显著位置", "设立", "告示牌"⟩
theorem rule_5a6c76bd6ca1_25 (e : Evidence) :
    review check_5a6c76bd6ca1_25 e = .matched ↔ confirmed check_5a6c76bd6ca1_25 e :=
  matched_iff check_5a6c76bd6ca1_25 e
example : tests check_5a6c76bd6ca1_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第六条（节选）　市人民代表大会及其常务委员会对重大立法事项，应当与政协委员、民主党派、工商联、无党派人士、人民团体和社会组织进行立法协商。
与字限定与同案行为核对
-/
def check_0c81645cd16c_6 : Rule :=
  ⟨"市人民代表大会及其常务委员会对重大立法事项，", false, .withParty, "政协委员、民主党派、工商联、无党派人士、人民团体和社会组织", "进行", "立法协商"⟩
theorem rule_0c81645cd16c_6 (e : Evidence) :
    review check_0c81645cd16c_6 e = .matched ↔ confirmed check_0c81645cd16c_6 e :=
  matched_iff check_0c81645cd16c_6 e
example : tests check_0c81645cd16c_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
