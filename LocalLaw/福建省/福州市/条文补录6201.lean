import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第二十四条（节选）　市人大常委会任命或者决定任命的国家机关工作人员，在就职时应当公开进行宪法宣誓。
履行方式限定核对
-/
def check_06b594e3f5ab_24 : Rule :=
  ⟨"市人大常委会任命或者决定任命的国家机关工作人员，在就职时应当", "进行宪法宣誓", .publicly, none⟩
theorem rule_06b594e3f5ab_24 (e : Evidence) :
    review check_06b594e3f5ab_24 e = .met ↔ fulfilled check_06b594e3f5ab_24 e :=
  met_iff check_06b594e3f5ab_24 e
example : tests check_06b594e3f5ab_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第二十四条（节选）　电力行政管理部门、供电企业对窃电行为认定错误的，应当及时纠正，
履行时间限定核对
-/
def check_3bb53ac0bd19_24 : Rule :=
  ⟨"电力行政管理部门、供电企业对窃电行为认定错误的，应当", "纠正", .timely, none⟩
theorem rule_3bb53ac0bd19_24 (e : Evidence) :
    review check_3bb53ac0bd19_24 e = .met ↔ fulfilled check_3bb53ac0bd19_24 e :=
  met_iff check_3bb53ac0bd19_24 e
example : tests check_3bb53ac0bd19_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
