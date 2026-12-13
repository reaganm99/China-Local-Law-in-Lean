import Std

/- 《惠州市养犬管理条例》
惠州市人民代表大会常务委员会 · 索引公布日 2024-04-25，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
-/

namespace LocalLaw.«广东省».«惠州市».«惠州市养犬管理条例»

/- 原文
第八条　任何单位和个人有权劝阻或者通过12345政务服务便民热线、网络政务服务平台和养犬管理服务系统等途径报告或者投诉违反本条例的行为。
城乡管理和综合执法、公安、农业农村等部门应当依法处理报告或者投诉，并将处理情况及时告知报告人、投诉人。
-/

/- 第二款，报告投诉的办理与反馈。报告或投诉触发依法处理和及时告知义务。 -/
def ComplaintResponse (report complaint lawfulHandling timelyNotice : Prop) : Prop :=
  (report ∨ complaint) → lawfulHandling ∧ timelyNotice

theorem complaint_requires_handling_and_notice {r c h n : Prop}
    (rule : ComplaintResponse r c h n) (hc : c) : h ∧ n :=
  rule (Or.inr hc)

example : ComplaintResponse False True True True := by
  unfold ComplaintResponse
  decide

example : ¬ ComplaintResponse True False True False := by
  unfold ComplaintResponse
  decide

/- 原文
第九条　市城乡管理和综合执法部门建设具备养犬登记、信息公开、报告投诉、普法宣传、知识普及、信息记录等功能的养犬管理服务系统，提升养犬管理服务的智能化水平。
城乡管理和综合执法、公安、农业农村、市场监督管理等部门和乡镇人民政府、街道办事处应当通过养犬管理服务系统共享养犬登记、免疫、监管、行政处罚等信息。
-/

/- 第一款，养犬管理服务系统功能。系统应具备登记、公开、报告投诉、普法宣传、知识普及和信息记录功能。 -/
def ServiceSystemFunctions (registration disclosure complaints legalOutreach
    education records : Prop) : Prop :=
  registration ∧ disclosure ∧ complaints ∧ legalOutreach ∧ education ∧ records

theorem service_system_has_channel_and_disclosure {r d c l e i : Prop}
    (h : ServiceSystemFunctions r d c l e i) : c ∧ d :=
  ⟨h.2.2.1, h.2.1⟩

example : ServiceSystemFunctions True True True True True True := by
  unfold ServiceSystemFunctions
  decide

example : ¬ ServiceSystemFunctions True False True True True True := by
  unfold ServiceSystemFunctions
  decide

/- 原文
第二十二条　违反本条例第十条第二款规定，饲养犬只产生噪声，经劝阻、调解和处理未能制止，持续干扰他人正常生活、工作和学习的，由公安部门按照《中华人民共和国治安管理处罚法》的规定处理。
违反本条例第十条第三款规定，遗弃犬只的，由城乡管理和综合执法部门责令改正，处五百元以上一千元以下罚款。
违反本条例第十条第四款规定，虐待犬只的，由城乡管理和综合执法部门责令改正，处五百元以上一千元以下罚款。
-/

/- 第二、三款，遗弃或虐待犬只的处理。对应违法触发改正命令和五百元至一千元的罚款，含两端。 -/
def DogTreatmentPenalty (abandoned abused correctionOrdered : Prop) (fine : Nat) : Prop :=
  (abandoned ∨ abused) → correctionOrdered ∧ 500 ≤ fine ∧ fine ≤ 1000

theorem abandonment_fine_within_bounds {a b c : Prop} {fine : Nat}
    (rule : DogTreatmentPenalty a b c fine) (ha : a) : 500 ≤ fine ∧ fine ≤ 1000 :=
  (rule (Or.inl ha)).2

example : DogTreatmentPenalty True False True 500 := by
  unfold DogTreatmentPenalty
  decide

example : ¬ DogTreatmentPenalty False True True 1001 := by
  unfold DogTreatmentPenalty
  decide

end LocalLaw.«广东省».«惠州市».«惠州市养犬管理条例»
