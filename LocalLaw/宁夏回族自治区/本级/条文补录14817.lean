import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第十九条（节选）　经营者应当制定并公布维护消费者合法权益的制度，对从业人员进行维护消费者合法权益的教育，建立处理消费纠纷的责任制，及时、妥善处理消费纠纷。
应为事项正反记录核对
-/
def check_3bcca7453f14_19 : Rule :=
  ⟨"经营者", .duty, "制定并公布维护消费者合法权益的制度，对从业人员进行维护消费者合法权益的教育，建立处理消费纠纷的责任制，及时、妥善处理消费纠纷"⟩
theorem rule_3bcca7453f14_19 (e : Evidence) :
    (review check_3bcca7453f14_19 e = present check_3bcca7453f14_19.mode ↔ eligible check_3bcca7453f14_19 e ∧
      e.confirms check_3bcca7453f14_19.conduct = .yes ∧ e.refutes check_3bcca7453f14_19.conduct = .no) ∧
    (review check_3bcca7453f14_19 e = absent check_3bcca7453f14_19.mode ↔ eligible check_3bcca7453f14_19 e ∧
      e.confirms check_3bcca7453f14_19.conduct = .no ∧ e.refutes check_3bcca7453f14_19.conduct = .yes) ∧
    (review check_3bcca7453f14_19 e = .conflict ↔ eligible check_3bcca7453f14_19 e ∧
      e.confirms check_3bcca7453f14_19.conduct = .yes ∧ e.refutes check_3bcca7453f14_19.conduct = .yes) :=
  outcomes check_3bcca7453f14_19 e
example : tests check_3bcca7453f14_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b
原文节选
第十一条（节选）　企业的厂务公开工作机构，应当定期召开会议，对本单位厂务公开工作进行研究和总结，及时解决工作中存在的问题。
应为事项正反记录核对
-/
def check_09f06efc14a4_11 : Rule :=
  ⟨"企业的厂务公开工作机构，", .duty, "定期召开会议，对本单位厂务公开工作进行研究和总结，及时解决工作中存在的问题"⟩
theorem rule_09f06efc14a4_11 (e : Evidence) :
    (review check_09f06efc14a4_11 e = present check_09f06efc14a4_11.mode ↔ eligible check_09f06efc14a4_11 e ∧
      e.confirms check_09f06efc14a4_11.conduct = .yes ∧ e.refutes check_09f06efc14a4_11.conduct = .no) ∧
    (review check_09f06efc14a4_11 e = absent check_09f06efc14a4_11.mode ↔ eligible check_09f06efc14a4_11 e ∧
      e.confirms check_09f06efc14a4_11.conduct = .no ∧ e.refutes check_09f06efc14a4_11.conduct = .yes) ∧
    (review check_09f06efc14a4_11 e = .conflict ↔ eligible check_09f06efc14a4_11 e ∧
      e.confirms check_09f06efc14a4_11.conduct = .yes ∧ e.refutes check_09f06efc14a4_11.conduct = .yes) :=
  outcomes check_09f06efc14a4_11 e
example : tests check_09f06efc14a4_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第四十六条（节选）　征收土地涉及农村村民住宅的，应当尊重农村村民意愿，按照先补偿后搬迁、居住条件有改善的原则，采取重新安排宅基地建房、提供安置房或者货币补偿等方式给予公平、合理的补偿，并对因征收造成的搬迁、临时安置等费用予以补偿，保障农村村民居住的权利和合法的住房财产权益。
应为事项正反记录核对
-/
def check_ff1f1d0a0ad6_46 : Rule :=
  ⟨"征收土地涉及农村村民住宅的，", .duty, "尊重农村村民意愿，按照先补偿后搬迁、居住条件有改善的原则，采取重新安排宅基地建房、提供安置房或者货币补偿等方式给予公平、合理的补偿，并对因征收造成的搬迁、临时安置等费用予以补偿，保障农村村民居住的权利和合法的住房财产权益"⟩
theorem rule_ff1f1d0a0ad6_46 (e : Evidence) :
    (review check_ff1f1d0a0ad6_46 e = present check_ff1f1d0a0ad6_46.mode ↔ eligible check_ff1f1d0a0ad6_46 e ∧
      e.confirms check_ff1f1d0a0ad6_46.conduct = .yes ∧ e.refutes check_ff1f1d0a0ad6_46.conduct = .no) ∧
    (review check_ff1f1d0a0ad6_46 e = absent check_ff1f1d0a0ad6_46.mode ↔ eligible check_ff1f1d0a0ad6_46 e ∧
      e.confirms check_ff1f1d0a0ad6_46.conduct = .no ∧ e.refutes check_ff1f1d0a0ad6_46.conduct = .yes) ∧
    (review check_ff1f1d0a0ad6_46 e = .conflict ↔ eligible check_ff1f1d0a0ad6_46 e ∧
      e.confirms check_ff1f1d0a0ad6_46.conduct = .yes ∧ e.refutes check_ff1f1d0a0ad6_46.conduct = .yes) :=
  outcomes check_ff1f1d0a0ad6_46 e
example : tests check_ff1f1d0a0ad6_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第五十一条（节选）　对不符合前三款规定已建成的建筑物、构筑物或者设施、设备，当地人民政府应当制定整治方案，依法进行搬迁或者采取必要的安全保障措施。
应为事项正反记录核对
-/
def check_8f7023be3ad0_51 : Rule :=
  ⟨"对不符合前三款规定已建成的建筑物、构筑物或者设施、设备，当地人民政府", .duty, "制定整治方案，依法进行搬迁或者采取必要的安全保障措施"⟩
theorem rule_8f7023be3ad0_51 (e : Evidence) :
    (review check_8f7023be3ad0_51 e = present check_8f7023be3ad0_51.mode ↔ eligible check_8f7023be3ad0_51 e ∧
      e.confirms check_8f7023be3ad0_51.conduct = .yes ∧ e.refutes check_8f7023be3ad0_51.conduct = .no) ∧
    (review check_8f7023be3ad0_51 e = absent check_8f7023be3ad0_51.mode ↔ eligible check_8f7023be3ad0_51 e ∧
      e.confirms check_8f7023be3ad0_51.conduct = .no ∧ e.refutes check_8f7023be3ad0_51.conduct = .yes) ∧
    (review check_8f7023be3ad0_51 e = .conflict ↔ eligible check_8f7023be3ad0_51 e ∧
      e.confirms check_8f7023be3ad0_51.conduct = .yes ∧ e.refutes check_8f7023be3ad0_51.conduct = .yes) :=
  outcomes check_8f7023be3ad0_51 e
example : tests check_8f7023be3ad0_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第十八条（节选）　收费公路终止收费后，收费公路经营管理者应当自终止收费之日起十五日内拆除收费设施。
应为事项正反记录核对
-/
def check_7c328f5835db_18 : Rule :=
  ⟨"收费公路终止收费后，收费公路经营管理者", .duty, "自终止收费之日起十五日内拆除收费设施"⟩
theorem rule_7c328f5835db_18 (e : Evidence) :
    (review check_7c328f5835db_18 e = present check_7c328f5835db_18.mode ↔ eligible check_7c328f5835db_18 e ∧
      e.confirms check_7c328f5835db_18.conduct = .yes ∧ e.refutes check_7c328f5835db_18.conduct = .no) ∧
    (review check_7c328f5835db_18 e = absent check_7c328f5835db_18.mode ↔ eligible check_7c328f5835db_18 e ∧
      e.confirms check_7c328f5835db_18.conduct = .no ∧ e.refutes check_7c328f5835db_18.conduct = .yes) ∧
    (review check_7c328f5835db_18 e = .conflict ↔ eligible check_7c328f5835db_18 e ∧
      e.confirms check_7c328f5835db_18.conduct = .yes ∧ e.refutes check_7c328f5835db_18.conduct = .yes) :=
  outcomes check_7c328f5835db_18 e
example : tests check_7c328f5835db_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
