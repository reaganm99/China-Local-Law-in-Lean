import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第八条（节选）　市人民代表大会常务委员会可以制定除本条例第七条规定范围外的地方性法规。
可选事项正反记录核对
-/
def check_35f278c2ae71_8 : Rule :=
  ⟨"市人民代表大会常务委员会", .choice, "制定除本条例第七条规定范围外的地方性法规"⟩
theorem rule_35f278c2ae71_8 (e : Evidence) :
    (review check_35f278c2ae71_8 e = present check_35f278c2ae71_8.mode ↔ eligible check_35f278c2ae71_8 e ∧
      e.confirms check_35f278c2ae71_8.conduct = .yes ∧ e.refutes check_35f278c2ae71_8.conduct = .no) ∧
    (review check_35f278c2ae71_8 e = absent check_35f278c2ae71_8.mode ↔ eligible check_35f278c2ae71_8 e ∧
      e.confirms check_35f278c2ae71_8.conduct = .no ∧ e.refutes check_35f278c2ae71_8.conduct = .yes) ∧
    (review check_35f278c2ae71_8 e = .conflict ↔ eligible check_35f278c2ae71_8 e ∧
      e.confirms check_35f278c2ae71_8.conduct = .yes ∧ e.refutes check_35f278c2ae71_8.conduct = .yes) :=
  outcomes check_35f278c2ae71_8 e
example : tests check_35f278c2ae71_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第十九条（节选）　地方性法规草案的起草工作应当吸收相关领域的专家参与。
应为事项正反记录核对
-/
def check_35f278c2ae71_19 : Rule :=
  ⟨"地方性法规草案的起草工作", .duty, "吸收相关领域的专家参与"⟩
theorem rule_35f278c2ae71_19 (e : Evidence) :
    (review check_35f278c2ae71_19 e = present check_35f278c2ae71_19.mode ↔ eligible check_35f278c2ae71_19 e ∧
      e.confirms check_35f278c2ae71_19.conduct = .yes ∧ e.refutes check_35f278c2ae71_19.conduct = .no) ∧
    (review check_35f278c2ae71_19 e = absent check_35f278c2ae71_19.mode ↔ eligible check_35f278c2ae71_19 e ∧
      e.confirms check_35f278c2ae71_19.conduct = .no ∧ e.refutes check_35f278c2ae71_19.conduct = .yes) ∧
    (review check_35f278c2ae71_19 e = .conflict ↔ eligible check_35f278c2ae71_19 e ∧
      e.confirms check_35f278c2ae71_19.conduct = .yes ∧ e.refutes check_35f278c2ae71_19.conduct = .yes) :=
  outcomes check_35f278c2ae71_19 e
example : tests check_35f278c2ae71_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第六十五条（节选）　地方性法规修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_35f278c2ae71_65 : Rule :=
  ⟨"地方性法规修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_35f278c2ae71_65 (e : Evidence) :
    (review check_35f278c2ae71_65 e = present check_35f278c2ae71_65.mode ↔ eligible check_35f278c2ae71_65 e ∧
      e.confirms check_35f278c2ae71_65.conduct = .yes ∧ e.refutes check_35f278c2ae71_65.conduct = .no) ∧
    (review check_35f278c2ae71_65 e = absent check_35f278c2ae71_65.mode ↔ eligible check_35f278c2ae71_65 e ∧
      e.confirms check_35f278c2ae71_65.conduct = .no ∧ e.refutes check_35f278c2ae71_65.conduct = .yes) ∧
    (review check_35f278c2ae71_65 e = .conflict ↔ eligible check_35f278c2ae71_65 e ∧
      e.confirms check_35f278c2ae71_65.conduct = .yes ∧ e.refutes check_35f278c2ae71_65.conduct = .yes) :=
  outcomes check_35f278c2ae71_65 e
example : tests check_35f278c2ae71_65 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第十二条（节选）　父母或者其他监护人应当与学校密切协作，积极参加学校组织的劳动教育指导服务和实践活动，配合、督促未成年人完成学校布置的家务劳动任务，共同提高未成年人劳动素养。
应为事项正反记录核对
-/
def check_7164a3c0e01f_12 : Rule :=
  ⟨"父母或者其他监护人", .duty, "与学校密切协作，积极参加学校组织的劳动教育指导服务和实践活动，配合、督促未成年人完成学校布置的家务劳动任务，共同提高未成年人劳动素养"⟩
theorem rule_7164a3c0e01f_12 (e : Evidence) :
    (review check_7164a3c0e01f_12 e = present check_7164a3c0e01f_12.mode ↔ eligible check_7164a3c0e01f_12 e ∧
      e.confirms check_7164a3c0e01f_12.conduct = .yes ∧ e.refutes check_7164a3c0e01f_12.conduct = .no) ∧
    (review check_7164a3c0e01f_12 e = absent check_7164a3c0e01f_12.mode ↔ eligible check_7164a3c0e01f_12 e ∧
      e.confirms check_7164a3c0e01f_12.conduct = .no ∧ e.refutes check_7164a3c0e01f_12.conduct = .yes) ∧
    (review check_7164a3c0e01f_12 e = .conflict ↔ eligible check_7164a3c0e01f_12 e ∧
      e.confirms check_7164a3c0e01f_12.conduct = .yes ∧ e.refutes check_7164a3c0e01f_12.conduct = .yes) :=
  outcomes check_7164a3c0e01f_12 e
example : tests check_7164a3c0e01f_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第十二条（节选）　新建室外停车场适宜建设林荫停车场的，应当按照相关规范进行建设。
应为事项正反记录核对
-/
def check_262b98132db9_12 : Rule :=
  ⟨"新建室外停车场适宜建设林荫停车场的，", .duty, "按照相关规范进行建设"⟩
theorem rule_262b98132db9_12 (e : Evidence) :
    (review check_262b98132db9_12 e = present check_262b98132db9_12.mode ↔ eligible check_262b98132db9_12 e ∧
      e.confirms check_262b98132db9_12.conduct = .yes ∧ e.refutes check_262b98132db9_12.conduct = .no) ∧
    (review check_262b98132db9_12 e = absent check_262b98132db9_12.mode ↔ eligible check_262b98132db9_12 e ∧
      e.confirms check_262b98132db9_12.conduct = .no ∧ e.refutes check_262b98132db9_12.conduct = .yes) ∧
    (review check_262b98132db9_12 e = .conflict ↔ eligible check_262b98132db9_12 e ∧
      e.confirms check_262b98132db9_12.conduct = .yes ∧ e.refutes check_262b98132db9_12.conduct = .yes) :=
  outcomes check_262b98132db9_12 e
example : tests check_262b98132db9_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第四条（节选）　居家养老服务应当以居家老年人的养老服务需求为导向，坚持党委领导、政府主导、家庭尽责、社会参与、市场运作，保障基本、适度普惠、就近便利、自愿选择的原则。
应为事项正反记录核对
-/
def check_6849e1409f67_4 : Rule :=
  ⟨"居家养老服务", .duty, "以居家老年人的养老服务需求为导向，坚持党委领导、政府主导、家庭尽责、社会参与、市场运作，保障基本、适度普惠、就近便利、自愿选择的原则"⟩
theorem rule_6849e1409f67_4 (e : Evidence) :
    (review check_6849e1409f67_4 e = present check_6849e1409f67_4.mode ↔ eligible check_6849e1409f67_4 e ∧
      e.confirms check_6849e1409f67_4.conduct = .yes ∧ e.refutes check_6849e1409f67_4.conduct = .no) ∧
    (review check_6849e1409f67_4 e = absent check_6849e1409f67_4.mode ↔ eligible check_6849e1409f67_4 e ∧
      e.confirms check_6849e1409f67_4.conduct = .no ∧ e.refutes check_6849e1409f67_4.conduct = .yes) ∧
    (review check_6849e1409f67_4 e = .conflict ↔ eligible check_6849e1409f67_4 e ∧
      e.confirms check_6849e1409f67_4.conduct = .yes ∧ e.refutes check_6849e1409f67_4.conduct = .yes) :=
  outcomes check_6849e1409f67_4 e
example : tests check_6849e1409f67_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第八条（节选）　编制旅游发展规划应当突出地方特色，以可持续开发利用自然生态和历史人文资源为原则，与国土空间规划、生态环境保护规划以及其他自然资源和文物等人文资源的保护和利用规划相衔接。
应为事项正反记录核对
-/
def check_e3a47bcb1548_8 : Rule :=
  ⟨"编制旅游发展规划", .duty, "突出地方特色，以可持续开发利用自然生态和历史人文资源为原则，与国土空间规划、生态环境保护规划以及其他自然资源和文物等人文资源的保护和利用规划相衔接"⟩
theorem rule_e3a47bcb1548_8 (e : Evidence) :
    (review check_e3a47bcb1548_8 e = present check_e3a47bcb1548_8.mode ↔ eligible check_e3a47bcb1548_8 e ∧
      e.confirms check_e3a47bcb1548_8.conduct = .yes ∧ e.refutes check_e3a47bcb1548_8.conduct = .no) ∧
    (review check_e3a47bcb1548_8 e = absent check_e3a47bcb1548_8.mode ↔ eligible check_e3a47bcb1548_8 e ∧
      e.confirms check_e3a47bcb1548_8.conduct = .no ∧ e.refutes check_e3a47bcb1548_8.conduct = .yes) ∧
    (review check_e3a47bcb1548_8 e = .conflict ↔ eligible check_e3a47bcb1548_8 e ∧
      e.confirms check_e3a47bcb1548_8.conduct = .yes ∧ e.refutes check_e3a47bcb1548_8.conduct = .yes) :=
  outcomes check_e3a47bcb1548_8 e
example : tests check_e3a47bcb1548_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
