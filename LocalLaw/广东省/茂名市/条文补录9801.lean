import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第二十四条（节选）　古荔枝树群的保护范围由古荔枝树主管部门会同本级自然资源主管部门根据实际情况划定，并向社会公布。
会同办理事项与权限核对
-/
def check_d84363101a41_24 : Rule :=
  ⟨"古荔枝树群的保护范围", "古荔枝树主管部门", some "本级自然资源主管部门", "根据实际情况划定，并向社会公布", false⟩
theorem rule_d84363101a41_24 (e : Evidence) :
    review check_d84363101a41_24 e = seen check_d84363101a41_24 ↔
    e.scope check_d84363101a41_24.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d84363101a41_24.principal = .yes ∧ e.competent check_d84363101a41_24.principal check_d84363101a41_24.act = .yes ∧
    partnerStatus check_d84363101a41_24 e = .yes ∧ e.recorded check_d84363101a41_24.act = .yes :=
  seen_iff check_d84363101a41_24 e
example : tests check_d84363101a41_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第十四条（节选）　责任区跨行政区域的，由共同的上一级市容和环境卫生主管部门确定。
办理事项与权限核对
-/
def check_7b314c82ae9d_14 : Rule :=
  ⟨"责任区跨行政区域的，", "共同的上一级市容和环境卫生主管部门", none, "确定", false⟩
theorem rule_7b314c82ae9d_14 (e : Evidence) :
    review check_7b314c82ae9d_14 e = seen check_7b314c82ae9d_14 ↔
    e.scope check_7b314c82ae9d_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7b314c82ae9d_14.principal = .yes ∧ e.competent check_7b314c82ae9d_14.principal check_7b314c82ae9d_14.act = .yes ∧
    partnerStatus check_7b314c82ae9d_14 e = .yes ∧ e.recorded check_7b314c82ae9d_14.act = .yes :=
  seen_iff check_7b314c82ae9d_14 e
example : tests check_7b314c82ae9d_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第十一条（节选）　集雨区域保护区的具体范围由市人民政府向社会公布。
办理事项与权限核对
-/
def check_a7ad57ee3bcb_11 : Rule :=
  ⟨"集雨区域保护区的具体范围", "市人民政府", none, "向社会公布", false⟩
theorem rule_a7ad57ee3bcb_11 (e : Evidence) :
    review check_a7ad57ee3bcb_11 e = seen check_a7ad57ee3bcb_11 ↔
    e.scope check_a7ad57ee3bcb_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a7ad57ee3bcb_11.principal = .yes ∧ e.competent check_a7ad57ee3bcb_11.principal check_a7ad57ee3bcb_11.act = .yes ∧
    partnerStatus check_a7ad57ee3bcb_11 e = .yes ∧ e.recorded check_a7ad57ee3bcb_11.act = .yes :=
  seen_iff check_a7ad57ee3bcb_11 e
example : tests check_a7ad57ee3bcb_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
