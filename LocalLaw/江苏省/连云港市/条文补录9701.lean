import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第七条（节选）　水晶生产经营者应当依法从事生产经营活动，遵守社会公德、商业道德，坚持公平竞争、诚信经营，保障消费者的合法权益。
应为事项正反记录核对
-/
def check_8bf48785989b_7 : Rule :=
  ⟨"水晶生产经营者", .duty, "依法从事生产经营活动，遵守社会公德、商业道德，坚持公平竞争、诚信经营，保障消费者的合法权益"⟩
theorem rule_8bf48785989b_7 (e : Evidence) :
    (review check_8bf48785989b_7 e = present check_8bf48785989b_7.mode ↔ eligible check_8bf48785989b_7 e ∧
      e.confirms check_8bf48785989b_7.conduct = .yes ∧ e.refutes check_8bf48785989b_7.conduct = .no) ∧
    (review check_8bf48785989b_7 e = absent check_8bf48785989b_7.mode ↔ eligible check_8bf48785989b_7 e ∧
      e.confirms check_8bf48785989b_7.conduct = .no ∧ e.refutes check_8bf48785989b_7.conduct = .yes) ∧
    (review check_8bf48785989b_7 e = .conflict ↔ eligible check_8bf48785989b_7 e ∧
      e.confirms check_8bf48785989b_7.conduct = .yes ∧ e.refutes check_8bf48785989b_7.conduct = .yes) :=
  outcomes check_8bf48785989b_7 e
example : tests check_8bf48785989b_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第三十五条（节选）　市、东海县人民政府应当创新监管理念和方式，建立健全水晶产业创新创业容错机制，对水晶领域的新技术、新产业、新业态、新模式，依法实行包容审慎监管。
应为事项正反记录核对
-/
def check_8bf48785989b_35 : Rule :=
  ⟨"市、东海县人民政府", .duty, "创新监管理念和方式，建立健全水晶产业创新创业容错机制，对水晶领域的新技术、新产业、新业态、新模式，依法实行包容审慎监管"⟩
theorem rule_8bf48785989b_35 (e : Evidence) :
    (review check_8bf48785989b_35 e = present check_8bf48785989b_35.mode ↔ eligible check_8bf48785989b_35 e ∧
      e.confirms check_8bf48785989b_35.conduct = .yes ∧ e.refutes check_8bf48785989b_35.conduct = .no) ∧
    (review check_8bf48785989b_35 e = absent check_8bf48785989b_35.mode ↔ eligible check_8bf48785989b_35 e ∧
      e.confirms check_8bf48785989b_35.conduct = .no ∧ e.refutes check_8bf48785989b_35.conduct = .yes) ∧
    (review check_8bf48785989b_35 e = .conflict ↔ eligible check_8bf48785989b_35 e ∧
      e.confirms check_8bf48785989b_35.conduct = .yes ∧ e.refutes check_8bf48785989b_35.conduct = .yes) :=
  outcomes check_8bf48785989b_35 e
example : tests check_8bf48785989b_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第十五条（节选）　建立健全人才培养、选拔评价、激励保障机制，在人才引进支持政策方面，对各类市场主体应当一视同仁。
应为事项正反记录核对
-/
def check_ee3cb8939a94_15 : Rule :=
  ⟨"建立健全人才培养、选拔评价、激励保障机制，在人才引进支持政策方面，对各类市场主体", .duty, "一视同仁"⟩
theorem rule_ee3cb8939a94_15 (e : Evidence) :
    (review check_ee3cb8939a94_15 e = present check_ee3cb8939a94_15.mode ↔ eligible check_ee3cb8939a94_15 e ∧
      e.confirms check_ee3cb8939a94_15.conduct = .yes ∧ e.refutes check_ee3cb8939a94_15.conduct = .no) ∧
    (review check_ee3cb8939a94_15 e = absent check_ee3cb8939a94_15.mode ↔ eligible check_ee3cb8939a94_15 e ∧
      e.confirms check_ee3cb8939a94_15.conduct = .no ∧ e.refutes check_ee3cb8939a94_15.conduct = .yes) ∧
    (review check_ee3cb8939a94_15 e = .conflict ↔ eligible check_ee3cb8939a94_15 e ∧
      e.confirms check_ee3cb8939a94_15.conduct = .yes ∧ e.refutes check_ee3cb8939a94_15.conduct = .yes) :=
  outcomes check_ee3cb8939a94_15 e
example : tests check_ee3cb8939a94_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第二十三条（节选）　政务服务管理部门应当对本地区政务服务便利化情况进行定期评估，评估结果作为营商环境评价的重要内容。
应为事项正反记录核对
-/
def check_ee3cb8939a94_23 : Rule :=
  ⟨"政务服务管理部门", .duty, "对本地区政务服务便利化情况进行定期评估，评估结果作为营商环境评价的重要内容"⟩
theorem rule_ee3cb8939a94_23 (e : Evidence) :
    (review check_ee3cb8939a94_23 e = present check_ee3cb8939a94_23.mode ↔ eligible check_ee3cb8939a94_23 e ∧
      e.confirms check_ee3cb8939a94_23.conduct = .yes ∧ e.refutes check_ee3cb8939a94_23.conduct = .no) ∧
    (review check_ee3cb8939a94_23 e = absent check_ee3cb8939a94_23.mode ↔ eligible check_ee3cb8939a94_23 e ∧
      e.confirms check_ee3cb8939a94_23.conduct = .no ∧ e.refutes check_ee3cb8939a94_23.conduct = .yes) ∧
    (review check_ee3cb8939a94_23 e = .conflict ↔ eligible check_ee3cb8939a94_23 e ∧
      e.confirms check_ee3cb8939a94_23.conduct = .yes ∧ e.refutes check_ee3cb8939a94_23.conduct = .yes) :=
  outcomes check_ee3cb8939a94_23 e
example : tests check_ee3cb8939a94_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第三十一条（节选）　工程建设项目竣工实施限时联合验收的，应当统一验收图纸和验收标准，统一出具验收意见。
应为事项正反记录核对
-/
def check_ee3cb8939a94_31 : Rule :=
  ⟨"工程建设项目竣工实施限时联合验收的，", .duty, "统一验收图纸和验收标准，统一出具验收意见"⟩
theorem rule_ee3cb8939a94_31 (e : Evidence) :
    (review check_ee3cb8939a94_31 e = present check_ee3cb8939a94_31.mode ↔ eligible check_ee3cb8939a94_31 e ∧
      e.confirms check_ee3cb8939a94_31.conduct = .yes ∧ e.refutes check_ee3cb8939a94_31.conduct = .no) ∧
    (review check_ee3cb8939a94_31 e = absent check_ee3cb8939a94_31.mode ↔ eligible check_ee3cb8939a94_31 e ∧
      e.confirms check_ee3cb8939a94_31.conduct = .no ∧ e.refutes check_ee3cb8939a94_31.conduct = .yes) ∧
    (review check_ee3cb8939a94_31 e = .conflict ↔ eligible check_ee3cb8939a94_31 e ∧
      e.confirms check_ee3cb8939a94_31.conduct = .yes ∧ e.refutes check_ee3cb8939a94_31.conduct = .yes) :=
  outcomes check_ee3cb8939a94_31 e
example : tests check_ee3cb8939a94_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第六条（节选）　立法应当从本市实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_f3d48d5c2350_6 : Rule :=
  ⟨"立法", .duty, "从本市实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_f3d48d5c2350_6 (e : Evidence) :
    (review check_f3d48d5c2350_6 e = present check_f3d48d5c2350_6.mode ↔ eligible check_f3d48d5c2350_6 e ∧
      e.confirms check_f3d48d5c2350_6.conduct = .yes ∧ e.refutes check_f3d48d5c2350_6.conduct = .no) ∧
    (review check_f3d48d5c2350_6 e = absent check_f3d48d5c2350_6.mode ↔ eligible check_f3d48d5c2350_6 e ∧
      e.confirms check_f3d48d5c2350_6.conduct = .no ∧ e.refutes check_f3d48d5c2350_6.conduct = .yes) ∧
    (review check_f3d48d5c2350_6 e = .conflict ↔ eligible check_f3d48d5c2350_6 e ∧
      e.confirms check_f3d48d5c2350_6.conduct = .yes ∧ e.refutes check_f3d48d5c2350_6.conduct = .yes) :=
  outcomes check_f3d48d5c2350_6 e
example : tests check_f3d48d5c2350_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第七条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，发展中华民族现代文明，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_f3d48d5c2350_7 : Rule :=
  ⟨"立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，发展中华民族现代文明，推动社会主义精神文明建设"⟩
theorem rule_f3d48d5c2350_7 (e : Evidence) :
    (review check_f3d48d5c2350_7 e = present check_f3d48d5c2350_7.mode ↔ eligible check_f3d48d5c2350_7 e ∧
      e.confirms check_f3d48d5c2350_7.conduct = .yes ∧ e.refutes check_f3d48d5c2350_7.conduct = .no) ∧
    (review check_f3d48d5c2350_7 e = absent check_f3d48d5c2350_7.mode ↔ eligible check_f3d48d5c2350_7 e ∧
      e.confirms check_f3d48d5c2350_7.conduct = .no ∧ e.refutes check_f3d48d5c2350_7.conduct = .yes) ∧
    (review check_f3d48d5c2350_7 e = .conflict ↔ eligible check_f3d48d5c2350_7 e ∧
      e.confirms check_f3d48d5c2350_7.conduct = .yes ∧ e.refutes check_f3d48d5c2350_7.conduct = .yes) :=
  outcomes check_f3d48d5c2350_7 e
example : tests check_f3d48d5c2350_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第三条（节选）　文明行为促进工作应当构建党委统一领导、政府组织实施、各方分工负责、全社会积极参与的工作机制，以培育和践行社会主义核心价值观为根本，加强社会公德、职业道德、家庭美德、个人品德教育。
应为事项正反记录核对
-/
def check_f27d0c44ca15_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "构建党委统一领导、政府组织实施、各方分工负责、全社会积极参与的工作机制，以培育和践行社会主义核心价值观为根本，加强社会公德、职业道德、家庭美德、个人品德教育"⟩
theorem rule_f27d0c44ca15_3 (e : Evidence) :
    (review check_f27d0c44ca15_3 e = present check_f27d0c44ca15_3.mode ↔ eligible check_f27d0c44ca15_3 e ∧
      e.confirms check_f27d0c44ca15_3.conduct = .yes ∧ e.refutes check_f27d0c44ca15_3.conduct = .no) ∧
    (review check_f27d0c44ca15_3 e = absent check_f27d0c44ca15_3.mode ↔ eligible check_f27d0c44ca15_3 e ∧
      e.confirms check_f27d0c44ca15_3.conduct = .no ∧ e.refutes check_f27d0c44ca15_3.conduct = .yes) ∧
    (review check_f27d0c44ca15_3 e = .conflict ↔ eligible check_f27d0c44ca15_3 e ∧
      e.confirms check_f27d0c44ca15_3.conduct = .yes ∧ e.refutes check_f27d0c44ca15_3.conduct = .yes) :=
  outcomes check_f27d0c44ca15_3 e
example : tests check_f27d0c44ca15_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第十二条（节选）　必要时，可以在二级保护区外围划定一定的区域作为准保护区。
可选事项正反记录核对
-/
def check_52b7c05a78a8_12 : Rule :=
  ⟨"必要时，", .choice, "在二级保护区外围划定一定的区域作为准保护区"⟩
theorem rule_52b7c05a78a8_12 (e : Evidence) :
    (review check_52b7c05a78a8_12 e = present check_52b7c05a78a8_12.mode ↔ eligible check_52b7c05a78a8_12 e ∧
      e.confirms check_52b7c05a78a8_12.conduct = .yes ∧ e.refutes check_52b7c05a78a8_12.conduct = .no) ∧
    (review check_52b7c05a78a8_12 e = absent check_52b7c05a78a8_12.mode ↔ eligible check_52b7c05a78a8_12 e ∧
      e.confirms check_52b7c05a78a8_12.conduct = .no ∧ e.refutes check_52b7c05a78a8_12.conduct = .yes) ∧
    (review check_52b7c05a78a8_12 e = .conflict ↔ eligible check_52b7c05a78a8_12 e ∧
      e.confirms check_52b7c05a78a8_12.conduct = .yes ∧ e.refutes check_52b7c05a78a8_12.conduct = .yes) :=
  outcomes check_52b7c05a78a8_12 e
example : tests check_52b7c05a78a8_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第二十七条（节选）　徐圩新区管理机构各职能部门应当积极履职，结合实际定期开展监督指导工作，从源头上防范化解重大安全风险。
应为事项正反记录核对
-/
def check_b1fcfe8310a3_27 : Rule :=
  ⟨"徐圩新区管理机构各职能部门", .duty, "积极履职，结合实际定期开展监督指导工作，从源头上防范化解重大安全风险"⟩
theorem rule_b1fcfe8310a3_27 (e : Evidence) :
    (review check_b1fcfe8310a3_27 e = present check_b1fcfe8310a3_27.mode ↔ eligible check_b1fcfe8310a3_27 e ∧
      e.confirms check_b1fcfe8310a3_27.conduct = .yes ∧ e.refutes check_b1fcfe8310a3_27.conduct = .no) ∧
    (review check_b1fcfe8310a3_27 e = absent check_b1fcfe8310a3_27.mode ↔ eligible check_b1fcfe8310a3_27 e ∧
      e.confirms check_b1fcfe8310a3_27.conduct = .no ∧ e.refutes check_b1fcfe8310a3_27.conduct = .yes) ∧
    (review check_b1fcfe8310a3_27 e = .conflict ↔ eligible check_b1fcfe8310a3_27 e ∧
      e.confirms check_b1fcfe8310a3_27.conduct = .yes ∧ e.refutes check_b1fcfe8310a3_27.conduct = .yes) :=
  outcomes check_b1fcfe8310a3_27 e
example : tests check_b1fcfe8310a3_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
