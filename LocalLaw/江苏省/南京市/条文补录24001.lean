import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第二条（节选）　本条例所称城市治理，是指为了促进城市和谐和可持续发展，增进公众利益，实行政府主导、公众参与，依法对城市规划建设、市政设施、市容环卫、道路交通、生态环境、物业管理、应急处置等公共事务和秩序进行综合服务和管理的活动。
地方文件明列术语与完整释义
-/
def check_d8a6dd6de064_2 : Rule :=
  ⟨"城市治理", "为了促进城市和谐和可持续发展，增进公众利益，实行政府主导、公众参与，依法对城市规划建设、市政设施、市容环卫、道路交通、生态环境、物业管理、应急处置等公共事务和秩序进行综合服务和管理的活动"⟩
theorem rule_d8a6dd6de064_2 (e : Review) :
    assess check_d8a6dd6de064_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d8a6dd6de064_2.term = .yes ∧
      ((e.description check_d8a6dd6de064_2.meaning = .yes ∧ e.usage check_d8a6dd6de064_2.term = .no) ∨
       (e.description check_d8a6dd6de064_2.meaning = .no ∧ e.usage check_d8a6dd6de064_2.term = .yes)) :=
  conflict_iff check_d8a6dd6de064_2 e
example : tests check_d8a6dd6de064_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第五十八条（节选）　（一）管线，是指供水、排水、再生水、电力（含照明）、通信、广播电视、热力、燃气、公共安全（含公共安全视频监控、交通安全技术设施）、工业等管线及其附属设施；
地方文件明列术语与完整释义
-/
def check_6713cf1183f8_58 : Rule :=
  ⟨"管线", "供水、排水、再生水、电力（含照明）、通信、广播电视、热力、燃气、公共安全（含公共安全视频监控、交通安全技术设施）、工业等管线及其附属设施"⟩
theorem rule_6713cf1183f8_58 (e : Review) :
    assess check_6713cf1183f8_58 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6713cf1183f8_58.term = .yes ∧
      ((e.description check_6713cf1183f8_58.meaning = .yes ∧ e.usage check_6713cf1183f8_58.term = .no) ∨
       (e.description check_6713cf1183f8_58.meaning = .no ∧ e.usage check_6713cf1183f8_58.term = .yes)) :=
  conflict_iff check_6713cf1183f8_58 e
example : tests check_6713cf1183f8_58 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
