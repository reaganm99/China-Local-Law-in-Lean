import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会通过的地方性法规，经自治区人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，其文本以及草案的说明、审议结果报告等，应当及时在《通辽市人民代表大会常务委员会公报》和《通辽日报》以及通辽人大网上以规范汉字、蒙古文两种文字刊载。
履行时间限定核对
-/
def check_a8ecf7dec67f_49 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规，经自治区人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告，其文本以及草案的说明、审议结果报告等，应当", "在《通辽市人民代表大会常务委员会公报》和《通辽日报》以及通辽人大网上以规范汉字、蒙古文两种文字刊载", .timely, none⟩
theorem rule_a8ecf7dec67f_49 (e : Evidence) :
    review check_a8ecf7dec67f_49 e = .met ↔ fulfilled check_a8ecf7dec67f_49 e :=
  met_iff check_a8ecf7dec67f_49 e
example : tests check_a8ecf7dec67f_49 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文节选
第九条（节选）　需要提供姓名、联系方式、具体地址、相应佐证材料等方可办理的事项，诉求人应当如实提供，
履行方式限定核对
-/
def check_fab52d7cb7af_9 : Rule :=
  ⟨"需要提供姓名、联系方式、具体地址、相应佐证材料等方可办理的事项，诉求人应当", "提供", .truthful, none⟩
theorem rule_fab52d7cb7af_9 (e : Evidence) :
    review check_fab52d7cb7af_9 e = .met ↔ fulfilled check_fab52d7cb7af_9 e :=
  met_iff check_fab52d7cb7af_9 e
example : tests check_fab52d7cb7af_9 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

end LocalLaw.Supplement
