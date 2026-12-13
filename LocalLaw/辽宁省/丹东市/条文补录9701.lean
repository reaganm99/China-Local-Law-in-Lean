import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第四条（节选）　立法应当坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化丹东实践提供法治保障。
应为事项正反记录核对
-/
def check_ceb1fe453721_4 : Rule :=
  ⟨"立法", .duty, "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化丹东实践提供法治保障"⟩
theorem rule_ceb1fe453721_4 (e : Evidence) :
    (review check_ceb1fe453721_4 e = present check_ceb1fe453721_4.mode ↔ eligible check_ceb1fe453721_4 e ∧
      e.confirms check_ceb1fe453721_4.conduct = .yes ∧ e.refutes check_ceb1fe453721_4.conduct = .no) ∧
    (review check_ceb1fe453721_4 e = absent check_ceb1fe453721_4.mode ↔ eligible check_ceb1fe453721_4 e ∧
      e.confirms check_ceb1fe453721_4.conduct = .no ∧ e.refutes check_ceb1fe453721_4.conduct = .yes) ∧
    (review check_ceb1fe453721_4 e = .conflict ↔ eligible check_ceb1fe453721_4 e ∧
      e.confirms check_ceb1fe453721_4.conduct = .yes ∧ e.refutes check_ceb1fe453721_4.conduct = .yes) :=
  outcomes check_ceb1fe453721_4 e
example : tests check_ceb1fe453721_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第七条（节选）　立法应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_ceb1fe453721_7 : Rule :=
  ⟨"立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_ceb1fe453721_7 (e : Evidence) :
    (review check_ceb1fe453721_7 e = present check_ceb1fe453721_7.mode ↔ eligible check_ceb1fe453721_7 e ∧
      e.confirms check_ceb1fe453721_7.conduct = .yes ∧ e.refutes check_ceb1fe453721_7.conduct = .no) ∧
    (review check_ceb1fe453721_7 e = absent check_ceb1fe453721_7.mode ↔ eligible check_ceb1fe453721_7 e ∧
      e.confirms check_ceb1fe453721_7.conduct = .no ∧ e.refutes check_ceb1fe453721_7.conduct = .yes) ∧
    (review check_ceb1fe453721_7 e = .conflict ↔ eligible check_ceb1fe453721_7 e ∧
      e.confirms check_ceb1fe453721_7.conduct = .yes ∧ e.refutes check_ceb1fe453721_7.conduct = .yes) :=
  outcomes check_ceb1fe453721_7 e
example : tests check_ceb1fe453721_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第九条（节选）　立法应当和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在治理体系和治理能力现代化中的重要作用。
应为事项正反记录核对
-/
def check_ceb1fe453721_9 : Rule :=
  ⟨"立法", .duty, "和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在治理体系和治理能力现代化中的重要作用"⟩
theorem rule_ceb1fe453721_9 (e : Evidence) :
    (review check_ceb1fe453721_9 e = present check_ceb1fe453721_9.mode ↔ eligible check_ceb1fe453721_9 e ∧
      e.confirms check_ceb1fe453721_9.conduct = .yes ∧ e.refutes check_ceb1fe453721_9.conduct = .no) ∧
    (review check_ceb1fe453721_9 e = absent check_ceb1fe453721_9.mode ↔ eligible check_ceb1fe453721_9 e ∧
      e.confirms check_ceb1fe453721_9.conduct = .no ∧ e.refutes check_ceb1fe453721_9.conduct = .yes) ∧
    (review check_ceb1fe453721_9 e = .conflict ↔ eligible check_ceb1fe453721_9 e ∧
      e.confirms check_ceb1fe453721_9.conduct = .yes ∧ e.refutes check_ceb1fe453721_9.conduct = .yes) :=
  outcomes check_ceb1fe453721_9 e
example : tests check_ceb1fe453721_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第二十一条（节选）　起草地方性法规草案应当广泛听取有关的国家机关、组织、市人民代表大会代表和社会公众的意见。
应为事项正反记录核对
-/
def check_ceb1fe453721_21 : Rule :=
  ⟨"起草地方性法规草案", .duty, "广泛听取有关的国家机关、组织、市人民代表大会代表和社会公众的意见"⟩
theorem rule_ceb1fe453721_21 (e : Evidence) :
    (review check_ceb1fe453721_21 e = present check_ceb1fe453721_21.mode ↔ eligible check_ceb1fe453721_21 e ∧
      e.confirms check_ceb1fe453721_21.conduct = .yes ∧ e.refutes check_ceb1fe453721_21.conduct = .no) ∧
    (review check_ceb1fe453721_21 e = absent check_ceb1fe453721_21.mode ↔ eligible check_ceb1fe453721_21 e ∧
      e.confirms check_ceb1fe453721_21.conduct = .no ∧ e.refutes check_ceb1fe453721_21.conduct = .yes) ∧
    (review check_ceb1fe453721_21 e = .conflict ↔ eligible check_ceb1fe453721_21 e ∧
      e.confirms check_ceb1fe453721_21.conduct = .yes ∧ e.refutes check_ceb1fe453721_21.conduct = .yes) :=
  outcomes check_ceb1fe453721_21 e
example : tests check_ceb1fe453721_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第六十七条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_ceb1fe453721_67 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_ceb1fe453721_67 (e : Evidence) :
    (review check_ceb1fe453721_67 e = present check_ceb1fe453721_67.mode ↔ eligible check_ceb1fe453721_67 e ∧
      e.confirms check_ceb1fe453721_67.conduct = .yes ∧ e.refutes check_ceb1fe453721_67.conduct = .no) ∧
    (review check_ceb1fe453721_67 e = absent check_ceb1fe453721_67.mode ↔ eligible check_ceb1fe453721_67 e ∧
      e.confirms check_ceb1fe453721_67.conduct = .no ∧ e.refutes check_ceb1fe453721_67.conduct = .yes) ∧
    (review check_ceb1fe453721_67 e = .conflict ↔ eligible check_ceb1fe453721_67 e ∧
      e.confirms check_ceb1fe453721_67.conduct = .yes ∧ e.refutes check_ceb1fe453721_67.conduct = .yes) :=
  outcomes check_ceb1fe453721_67 e
example : tests check_ceb1fe453721_67 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第五十四条（节选）　各代表团审议议案和有关报告的时候，有关机关应当派负责人员到会，听取意见，回答代表提出的询问。
应为事项正反记录核对
-/
def check_62d3c5eccecc_54 : Rule :=
  ⟨"各代表团审议议案和有关报告的时候，有关机关", .duty, "派负责人员到会，听取意见，回答代表提出的询问"⟩
theorem rule_62d3c5eccecc_54 (e : Evidence) :
    (review check_62d3c5eccecc_54 e = present check_62d3c5eccecc_54.mode ↔ eligible check_62d3c5eccecc_54 e ∧
      e.confirms check_62d3c5eccecc_54.conduct = .yes ∧ e.refutes check_62d3c5eccecc_54.conduct = .no) ∧
    (review check_62d3c5eccecc_54 e = absent check_62d3c5eccecc_54.mode ↔ eligible check_62d3c5eccecc_54 e ∧
      e.confirms check_62d3c5eccecc_54.conduct = .no ∧ e.refutes check_62d3c5eccecc_54.conduct = .yes) ∧
    (review check_62d3c5eccecc_54 e = .conflict ↔ eligible check_62d3c5eccecc_54 e ∧
      e.confirms check_62d3c5eccecc_54.conduct = .yes ∧ e.refutes check_62d3c5eccecc_54.conduct = .yes) :=
  outcomes check_62d3c5eccecc_54 e
example : tests check_62d3c5eccecc_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第二十二条（节选）　以出让方式取得国有土地使用权的住宅、商业、办公等控制容积率上限的建设项目，建设单位应当按照规划条件进行建设。
应为事项正反记录核对
-/
def check_afed4ad3c930_22 : Rule :=
  ⟨"以出让方式取得国有土地使用权的住宅、商业、办公等控制容积率上限的建设项目，建设单位", .duty, "按照规划条件进行建设"⟩
theorem rule_afed4ad3c930_22 (e : Evidence) :
    (review check_afed4ad3c930_22 e = present check_afed4ad3c930_22.mode ↔ eligible check_afed4ad3c930_22 e ∧
      e.confirms check_afed4ad3c930_22.conduct = .yes ∧ e.refutes check_afed4ad3c930_22.conduct = .no) ∧
    (review check_afed4ad3c930_22 e = absent check_afed4ad3c930_22.mode ↔ eligible check_afed4ad3c930_22 e ∧
      e.confirms check_afed4ad3c930_22.conduct = .no ∧ e.refutes check_afed4ad3c930_22.conduct = .yes) ∧
    (review check_afed4ad3c930_22 e = .conflict ↔ eligible check_afed4ad3c930_22 e ∧
      e.confirms check_afed4ad3c930_22.conduct = .yes ∧ e.refutes check_afed4ad3c930_22.conduct = .yes) :=
  outcomes check_afed4ad3c930_22 e
example : tests check_afed4ad3c930_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第二十七条（节选）　建设项目经批准后，建设单位应当将施工方案报送水行政主管部门，并接受检查监督。
应为事项正反记录核对
-/
def check_094012389146_27 : Rule :=
  ⟨"建设项目经批准后，建设单位", .duty, "将施工方案报送水行政主管部门，并接受检查监督"⟩
theorem rule_094012389146_27 (e : Evidence) :
    (review check_094012389146_27 e = present check_094012389146_27.mode ↔ eligible check_094012389146_27 e ∧
      e.confirms check_094012389146_27.conduct = .yes ∧ e.refutes check_094012389146_27.conduct = .no) ∧
    (review check_094012389146_27 e = absent check_094012389146_27.mode ↔ eligible check_094012389146_27 e ∧
      e.confirms check_094012389146_27.conduct = .no ∧ e.refutes check_094012389146_27.conduct = .yes) ∧
    (review check_094012389146_27 e = .conflict ↔ eligible check_094012389146_27 e ∧
      e.confirms check_094012389146_27.conduct = .yes ∧ e.refutes check_094012389146_27.conduct = .yes) :=
  outcomes check_094012389146_27 e
example : tests check_094012389146_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第三条（节选）　草莓产业发展应当坚持市场主导、政府引导、绿色高效、科技创新、品牌引领、融合发展、公众参与的原则，实现经济效益、社会效益和生态效益相统一。
应为事项正反记录核对
-/
def check_b7136f5f1f43_3 : Rule :=
  ⟨"草莓产业发展", .duty, "坚持市场主导、政府引导、绿色高效、科技创新、品牌引领、融合发展、公众参与的原则，实现经济效益、社会效益和生态效益相统一"⟩
theorem rule_b7136f5f1f43_3 (e : Evidence) :
    (review check_b7136f5f1f43_3 e = present check_b7136f5f1f43_3.mode ↔ eligible check_b7136f5f1f43_3 e ∧
      e.confirms check_b7136f5f1f43_3.conduct = .yes ∧ e.refutes check_b7136f5f1f43_3.conduct = .no) ∧
    (review check_b7136f5f1f43_3 e = absent check_b7136f5f1f43_3.mode ↔ eligible check_b7136f5f1f43_3 e ∧
      e.confirms check_b7136f5f1f43_3.conduct = .no ∧ e.refutes check_b7136f5f1f43_3.conduct = .yes) ∧
    (review check_b7136f5f1f43_3 e = .conflict ↔ eligible check_b7136f5f1f43_3 e ∧
      e.confirms check_b7136f5f1f43_3.conduct = .yes ∧ e.refutes check_b7136f5f1f43_3.conduct = .yes) :=
  outcomes check_b7136f5f1f43_3 e
example : tests check_b7136f5f1f43_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
