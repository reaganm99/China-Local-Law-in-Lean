import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第八条（节选）　全面落实国家市场准入负面清单制度，保障各类市场主体可以依法平等进入负面清单以外的领域。
可选事项正反记录核对
-/
def check_e58a39aaac9d_8 : Rule :=
  ⟨"全面落实国家市场准入负面清单制度，保障各类市场主体", .choice, "依法平等进入负面清单以外的领域"⟩
theorem rule_e58a39aaac9d_8 (e : Evidence) :
    (review check_e58a39aaac9d_8 e = present check_e58a39aaac9d_8.mode ↔ eligible check_e58a39aaac9d_8 e ∧
      e.confirms check_e58a39aaac9d_8.conduct = .yes ∧ e.refutes check_e58a39aaac9d_8.conduct = .no) ∧
    (review check_e58a39aaac9d_8 e = absent check_e58a39aaac9d_8.mode ↔ eligible check_e58a39aaac9d_8 e ∧
      e.confirms check_e58a39aaac9d_8.conduct = .no ∧ e.refutes check_e58a39aaac9d_8.conduct = .yes) ∧
    (review check_e58a39aaac9d_8 e = .conflict ↔ eligible check_e58a39aaac9d_8 e ∧
      e.confirms check_e58a39aaac9d_8.conduct = .yes ∧ e.refutes check_e58a39aaac9d_8.conduct = .yes) :=
  outcomes check_e58a39aaac9d_8 e
example : tests check_e58a39aaac9d_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第七条（节选）　立法应当从本市实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_3416fc61315e_7 : Rule :=
  ⟨"立法", .duty, "从本市实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_3416fc61315e_7 (e : Evidence) :
    (review check_3416fc61315e_7 e = present check_3416fc61315e_7.mode ↔ eligible check_3416fc61315e_7 e ∧
      e.confirms check_3416fc61315e_7.conduct = .yes ∧ e.refutes check_3416fc61315e_7.conduct = .no) ∧
    (review check_3416fc61315e_7 e = absent check_3416fc61315e_7.mode ↔ eligible check_3416fc61315e_7 e ∧
      e.confirms check_3416fc61315e_7.conduct = .no ∧ e.refutes check_3416fc61315e_7.conduct = .yes) ∧
    (review check_3416fc61315e_7 e = .conflict ↔ eligible check_3416fc61315e_7 e ∧
      e.confirms check_3416fc61315e_7.conduct = .yes ∧ e.refutes check_3416fc61315e_7.conduct = .yes) :=
  outcomes check_3416fc61315e_7 e
example : tests check_3416fc61315e_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第八条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，发展中华民族现代文明，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_3416fc61315e_8 : Rule :=
  ⟨"立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，发展中华民族现代文明，推动社会主义精神文明建设"⟩
theorem rule_3416fc61315e_8 (e : Evidence) :
    (review check_3416fc61315e_8 e = present check_3416fc61315e_8.mode ↔ eligible check_3416fc61315e_8 e ∧
      e.confirms check_3416fc61315e_8.conduct = .yes ∧ e.refutes check_3416fc61315e_8.conduct = .no) ∧
    (review check_3416fc61315e_8 e = absent check_3416fc61315e_8.mode ↔ eligible check_3416fc61315e_8 e ∧
      e.confirms check_3416fc61315e_8.conduct = .no ∧ e.refutes check_3416fc61315e_8.conduct = .yes) ∧
    (review check_3416fc61315e_8 e = .conflict ↔ eligible check_3416fc61315e_8 e ∧
      e.confirms check_3416fc61315e_8.conduct = .yes ∧ e.refutes check_3416fc61315e_8.conduct = .yes) :=
  outcomes check_3416fc61315e_8 e
example : tests check_3416fc61315e_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第五十九条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_3416fc61315e_59 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_3416fc61315e_59 (e : Evidence) :
    (review check_3416fc61315e_59 e = present check_3416fc61315e_59.mode ↔ eligible check_3416fc61315e_59 e ∧
      e.confirms check_3416fc61315e_59.conduct = .yes ∧ e.refutes check_3416fc61315e_59.conduct = .no) ∧
    (review check_3416fc61315e_59 e = absent check_3416fc61315e_59.mode ↔ eligible check_3416fc61315e_59 e ∧
      e.confirms check_3416fc61315e_59.conduct = .no ∧ e.refutes check_3416fc61315e_59.conduct = .yes) ∧
    (review check_3416fc61315e_59 e = .conflict ↔ eligible check_3416fc61315e_59 e ∧
      e.confirms check_3416fc61315e_59.conduct = .yes ∧ e.refutes check_3416fc61315e_59.conduct = .yes) :=
  outcomes check_3416fc61315e_59 e
example : tests check_3416fc61315e_59 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第三条（节选）　居家养老服务应当以居家老年人的服务需求为导向，在家庭成员承担赡养、扶养义务的基础上，遵循政府主导、保障基本、适度普惠、社会参与、市场运作的原则。
应为事项正反记录核对
-/
def check_4c8ef561e37f_3 : Rule :=
  ⟨"居家养老服务", .duty, "以居家老年人的服务需求为导向，在家庭成员承担赡养、扶养义务的基础上，遵循政府主导、保障基本、适度普惠、社会参与、市场运作的原则"⟩
theorem rule_4c8ef561e37f_3 (e : Evidence) :
    (review check_4c8ef561e37f_3 e = present check_4c8ef561e37f_3.mode ↔ eligible check_4c8ef561e37f_3 e ∧
      e.confirms check_4c8ef561e37f_3.conduct = .yes ∧ e.refutes check_4c8ef561e37f_3.conduct = .no) ∧
    (review check_4c8ef561e37f_3 e = absent check_4c8ef561e37f_3.mode ↔ eligible check_4c8ef561e37f_3 e ∧
      e.confirms check_4c8ef561e37f_3.conduct = .no ∧ e.refutes check_4c8ef561e37f_3.conduct = .yes) ∧
    (review check_4c8ef561e37f_3 e = .conflict ↔ eligible check_4c8ef561e37f_3 e ∧
      e.confirms check_4c8ef561e37f_3.conduct = .yes ∧ e.refutes check_4c8ef561e37f_3.conduct = .yes) :=
  outcomes check_4c8ef561e37f_3 e
example : tests check_4c8ef561e37f_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第二十三条（节选）　业主和其他产生生活垃圾的单位、个人应当接受物业服务企业或者其他管理责任人对生活垃圾分类投放的管理。
应为事项正反记录核对
-/
def check_de53272b50a8_23 : Rule :=
  ⟨"业主和其他产生生活垃圾的单位、个人", .duty, "接受物业服务企业或者其他管理责任人对生活垃圾分类投放的管理"⟩
theorem rule_de53272b50a8_23 (e : Evidence) :
    (review check_de53272b50a8_23 e = present check_de53272b50a8_23.mode ↔ eligible check_de53272b50a8_23 e ∧
      e.confirms check_de53272b50a8_23.conduct = .yes ∧ e.refutes check_de53272b50a8_23.conduct = .no) ∧
    (review check_de53272b50a8_23 e = absent check_de53272b50a8_23.mode ↔ eligible check_de53272b50a8_23 e ∧
      e.confirms check_de53272b50a8_23.conduct = .no ∧ e.refutes check_de53272b50a8_23.conduct = .yes) ∧
    (review check_de53272b50a8_23 e = .conflict ↔ eligible check_de53272b50a8_23 e ∧
      e.confirms check_de53272b50a8_23.conduct = .yes ∧ e.refutes check_de53272b50a8_23.conduct = .yes) :=
  outcomes check_de53272b50a8_23 e
example : tests check_de53272b50a8_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第三十九条（节选）　市人民政府、风景名胜区管委会和相关部门应当坚持生态与历史文化遗产保护优先、绿色低碳高质量发展，合理发掘、利用和展示风景名胜区资源，鼓励发展以文旅休闲为特色，智慧科创、人工智能、现代金融为主导，总部经济、平台经济、数字经济为引领的现代产业。
应为事项正反记录核对
-/
def check_d20a6d265fb1_39 : Rule :=
  ⟨"市人民政府、风景名胜区管委会和相关部门", .duty, "坚持生态与历史文化遗产保护优先、绿色低碳高质量发展，合理发掘、利用和展示风景名胜区资源，鼓励发展以文旅休闲为特色，智慧科创、人工智能、现代金融为主导，总部经济、平台经济、数字经济为引领的现代产业"⟩
theorem rule_d20a6d265fb1_39 (e : Evidence) :
    (review check_d20a6d265fb1_39 e = present check_d20a6d265fb1_39.mode ↔ eligible check_d20a6d265fb1_39 e ∧
      e.confirms check_d20a6d265fb1_39.conduct = .yes ∧ e.refutes check_d20a6d265fb1_39.conduct = .no) ∧
    (review check_d20a6d265fb1_39 e = absent check_d20a6d265fb1_39.mode ↔ eligible check_d20a6d265fb1_39 e ∧
      e.confirms check_d20a6d265fb1_39.conduct = .no ∧ e.refutes check_d20a6d265fb1_39.conduct = .yes) ∧
    (review check_d20a6d265fb1_39 e = .conflict ↔ eligible check_d20a6d265fb1_39 e ∧
      e.confirms check_d20a6d265fb1_39.conduct = .yes ∧ e.refutes check_d20a6d265fb1_39.conduct = .yes) :=
  outcomes check_d20a6d265fb1_39 e
example : tests check_d20a6d265fb1_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
