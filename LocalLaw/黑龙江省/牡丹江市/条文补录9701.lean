import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第七条（节选）　地方立法应当从本市实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_6a4070e826e5_7 : Rule :=
  ⟨"地方立法", .duty, "从本市实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_6a4070e826e5_7 (e : Evidence) :
    (review check_6a4070e826e5_7 e = present check_6a4070e826e5_7.mode ↔ eligible check_6a4070e826e5_7 e ∧
      e.confirms check_6a4070e826e5_7.conduct = .yes ∧ e.refutes check_6a4070e826e5_7.conduct = .no) ∧
    (review check_6a4070e826e5_7 e = absent check_6a4070e826e5_7.mode ↔ eligible check_6a4070e826e5_7 e ∧
      e.confirms check_6a4070e826e5_7.conduct = .no ∧ e.refutes check_6a4070e826e5_7.conduct = .yes) ∧
    (review check_6a4070e826e5_7 e = .conflict ↔ eligible check_6a4070e826e5_7 e ∧
      e.confirms check_6a4070e826e5_7.conduct = .yes ∧ e.refutes check_6a4070e826e5_7.conduct = .yes) :=
  outcomes check_6a4070e826e5_7 e
example : tests check_6a4070e826e5_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_6a4070e826e5_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_6a4070e826e5_8 (e : Evidence) :
    (review check_6a4070e826e5_8 e = present check_6a4070e826e5_8.mode ↔ eligible check_6a4070e826e5_8 e ∧
      e.confirms check_6a4070e826e5_8.conduct = .yes ∧ e.refutes check_6a4070e826e5_8.conduct = .no) ∧
    (review check_6a4070e826e5_8 e = absent check_6a4070e826e5_8.mode ↔ eligible check_6a4070e826e5_8 e ∧
      e.confirms check_6a4070e826e5_8.conduct = .no ∧ e.refutes check_6a4070e826e5_8.conduct = .yes) ∧
    (review check_6a4070e826e5_8 e = .conflict ↔ eligible check_6a4070e826e5_8 e ∧
      e.confirms check_6a4070e826e5_8.conduct = .yes ∧ e.refutes check_6a4070e826e5_8.conduct = .yes) :=
  outcomes check_6a4070e826e5_8 e
example : tests check_6a4070e826e5_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第六十七条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_6a4070e826e5_67 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_6a4070e826e5_67 (e : Evidence) :
    (review check_6a4070e826e5_67 e = present check_6a4070e826e5_67.mode ↔ eligible check_6a4070e826e5_67 e ∧
      e.confirms check_6a4070e826e5_67.conduct = .yes ∧ e.refutes check_6a4070e826e5_67.conduct = .no) ∧
    (review check_6a4070e826e5_67 e = absent check_6a4070e826e5_67.mode ↔ eligible check_6a4070e826e5_67 e ∧
      e.confirms check_6a4070e826e5_67.conduct = .no ∧ e.refutes check_6a4070e826e5_67.conduct = .yes) ∧
    (review check_6a4070e826e5_67 e = .conflict ↔ eligible check_6a4070e826e5_67 e ∧
      e.confirms check_6a4070e826e5_67.conduct = .yes ∧ e.refutes check_6a4070e826e5_67.conduct = .yes) :=
  outcomes check_6a4070e826e5_67 e
example : tests check_6a4070e826e5_67 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第九条（节选）　市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院在市人民代表大会会议举行前，应当征求代表对准备提请会议审议的工作报告稿的意见。
应为事项正反记录核对
-/
def check_4644d65bf309_9 : Rule :=
  ⟨"市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院在市人民代表大会会议举行前，", .duty, "征求代表对准备提请会议审议的工作报告稿的意见"⟩
theorem rule_4644d65bf309_9 (e : Evidence) :
    (review check_4644d65bf309_9 e = present check_4644d65bf309_9.mode ↔ eligible check_4644d65bf309_9 e ∧
      e.confirms check_4644d65bf309_9.conduct = .yes ∧ e.refutes check_4644d65bf309_9.conduct = .no) ∧
    (review check_4644d65bf309_9 e = absent check_4644d65bf309_9.mode ↔ eligible check_4644d65bf309_9 e ∧
      e.confirms check_4644d65bf309_9.conduct = .no ∧ e.refutes check_4644d65bf309_9.conduct = .yes) ∧
    (review check_4644d65bf309_9 e = .conflict ↔ eligible check_4644d65bf309_9 e ∧
      e.confirms check_4644d65bf309_9.conduct = .yes ∧ e.refutes check_4644d65bf309_9.conduct = .yes) :=
  outcomes check_4644d65bf309_9 e
example : tests check_4644d65bf309_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第五十五条（节选）　市人民代表大会认为必要时，可以组织关于特定问题的调查委员会。
可选事项正反记录核对
-/
def check_4644d65bf309_55 : Rule :=
  ⟨"市人民代表大会认为必要时，", .choice, "组织关于特定问题的调查委员会"⟩
theorem rule_4644d65bf309_55 (e : Evidence) :
    (review check_4644d65bf309_55 e = present check_4644d65bf309_55.mode ↔ eligible check_4644d65bf309_55 e ∧
      e.confirms check_4644d65bf309_55.conduct = .yes ∧ e.refutes check_4644d65bf309_55.conduct = .no) ∧
    (review check_4644d65bf309_55 e = absent check_4644d65bf309_55.mode ↔ eligible check_4644d65bf309_55 e ∧
      e.confirms check_4644d65bf309_55.conduct = .no ∧ e.refutes check_4644d65bf309_55.conduct = .yes) ∧
    (review check_4644d65bf309_55 e = .conflict ↔ eligible check_4644d65bf309_55 e ∧
      e.confirms check_4644d65bf309_55.conduct = .yes ∧ e.refutes check_4644d65bf309_55.conduct = .yes) :=
  outcomes check_4644d65bf309_55 e
example : tests check_4644d65bf309_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第十七条（节选）　城市公共设施和公用设施具备立体绿化条件的，应当在符合建筑规范和安全要求的前提下实施立体绿化。
应为事项正反记录核对
-/
def check_cbc12a4c2d66_17 : Rule :=
  ⟨"城市公共设施和公用设施具备立体绿化条件的，", .duty, "在符合建筑规范和安全要求的前提下实施立体绿化"⟩
theorem rule_cbc12a4c2d66_17 (e : Evidence) :
    (review check_cbc12a4c2d66_17 e = present check_cbc12a4c2d66_17.mode ↔ eligible check_cbc12a4c2d66_17 e ∧
      e.confirms check_cbc12a4c2d66_17.conduct = .yes ∧ e.refutes check_cbc12a4c2d66_17.conduct = .no) ∧
    (review check_cbc12a4c2d66_17 e = absent check_cbc12a4c2d66_17.mode ↔ eligible check_cbc12a4c2d66_17 e ∧
      e.confirms check_cbc12a4c2d66_17.conduct = .no ∧ e.refutes check_cbc12a4c2d66_17.conduct = .yes) ∧
    (review check_cbc12a4c2d66_17 e = .conflict ↔ eligible check_cbc12a4c2d66_17 e ∧
      e.confirms check_cbc12a4c2d66_17.conduct = .yes ∧ e.refutes check_cbc12a4c2d66_17.conduct = .yes) :=
  outcomes check_cbc12a4c2d66_17 e
example : tests check_cbc12a4c2d66_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第二十六条（节选）　行道树形成的城市林荫道路，由市人民政府确认为绿色廊道的，应当向社会公布。
应为事项正反记录核对
-/
def check_cbc12a4c2d66_26 : Rule :=
  ⟨"行道树形成的城市林荫道路，由市人民政府确认为绿色廊道的，", .duty, "向社会公布"⟩
theorem rule_cbc12a4c2d66_26 (e : Evidence) :
    (review check_cbc12a4c2d66_26 e = present check_cbc12a4c2d66_26.mode ↔ eligible check_cbc12a4c2d66_26 e ∧
      e.confirms check_cbc12a4c2d66_26.conduct = .yes ∧ e.refutes check_cbc12a4c2d66_26.conduct = .no) ∧
    (review check_cbc12a4c2d66_26 e = absent check_cbc12a4c2d66_26.mode ↔ eligible check_cbc12a4c2d66_26 e ∧
      e.confirms check_cbc12a4c2d66_26.conduct = .no ∧ e.refutes check_cbc12a4c2d66_26.conduct = .yes) ∧
    (review check_cbc12a4c2d66_26 e = .conflict ↔ eligible check_cbc12a4c2d66_26 e ∧
      e.confirms check_cbc12a4c2d66_26.conduct = .yes ∧ e.refutes check_cbc12a4c2d66_26.conduct = .yes) :=
  outcomes check_cbc12a4c2d66_26 e
example : tests check_cbc12a4c2d66_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第十条（节选）　镜泊湖风景名胜区管理机构应当将同意进入的船舶相关情况及时通报有关机构和部门。
应为事项正反记录核对
-/
def check_e1e2cd7aaa95_10 : Rule :=
  ⟨"镜泊湖风景名胜区管理机构", .duty, "将同意进入的船舶相关情况及时通报有关机构和部门"⟩
theorem rule_e1e2cd7aaa95_10 (e : Evidence) :
    (review check_e1e2cd7aaa95_10 e = present check_e1e2cd7aaa95_10.mode ↔ eligible check_e1e2cd7aaa95_10 e ∧
      e.confirms check_e1e2cd7aaa95_10.conduct = .yes ∧ e.refutes check_e1e2cd7aaa95_10.conduct = .no) ∧
    (review check_e1e2cd7aaa95_10 e = absent check_e1e2cd7aaa95_10.mode ↔ eligible check_e1e2cd7aaa95_10 e ∧
      e.confirms check_e1e2cd7aaa95_10.conduct = .no ∧ e.refutes check_e1e2cd7aaa95_10.conduct = .yes) ∧
    (review check_e1e2cd7aaa95_10 e = .conflict ↔ eligible check_e1e2cd7aaa95_10 e ∧
      e.confirms check_e1e2cd7aaa95_10.conduct = .yes ∧ e.refutes check_e1e2cd7aaa95_10.conduct = .yes) :=
  outcomes check_e1e2cd7aaa95_10 e
example : tests check_e1e2cd7aaa95_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第二十条（节选）　船舶所有人或者经营人应当自船舶报废之日起三个月内，将报废船舶移出镜泊湖水域。
应为事项正反记录核对
-/
def check_e1e2cd7aaa95_20 : Rule :=
  ⟨"船舶所有人或者经营人", .duty, "自船舶报废之日起三个月内，将报废船舶移出镜泊湖水域"⟩
theorem rule_e1e2cd7aaa95_20 (e : Evidence) :
    (review check_e1e2cd7aaa95_20 e = present check_e1e2cd7aaa95_20.mode ↔ eligible check_e1e2cd7aaa95_20 e ∧
      e.confirms check_e1e2cd7aaa95_20.conduct = .yes ∧ e.refutes check_e1e2cd7aaa95_20.conduct = .no) ∧
    (review check_e1e2cd7aaa95_20 e = absent check_e1e2cd7aaa95_20.mode ↔ eligible check_e1e2cd7aaa95_20 e ∧
      e.confirms check_e1e2cd7aaa95_20.conduct = .no ∧ e.refutes check_e1e2cd7aaa95_20.conduct = .yes) ∧
    (review check_e1e2cd7aaa95_20 e = .conflict ↔ eligible check_e1e2cd7aaa95_20 e ∧
      e.confirms check_e1e2cd7aaa95_20.conduct = .yes ∧ e.refutes check_e1e2cd7aaa95_20.conduct = .yes) :=
  outcomes check_e1e2cd7aaa95_20 e
example : tests check_e1e2cd7aaa95_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第四条（节选）　镜泊湖水生态环境保护应当严守生态保护红线、环境质量底线、资源利用上线，落实生态环境准入清单，根据镜泊湖及其集水区域的生态功能定位和环境承载能力，实施分区域差异化精准管控。
应为事项正反记录核对
-/
def check_7621443fc67e_4 : Rule :=
  ⟨"镜泊湖水生态环境保护", .duty, "严守生态保护红线、环境质量底线、资源利用上线，落实生态环境准入清单，根据镜泊湖及其集水区域的生态功能定位和环境承载能力，实施分区域差异化精准管控"⟩
theorem rule_7621443fc67e_4 (e : Evidence) :
    (review check_7621443fc67e_4 e = present check_7621443fc67e_4.mode ↔ eligible check_7621443fc67e_4 e ∧
      e.confirms check_7621443fc67e_4.conduct = .yes ∧ e.refutes check_7621443fc67e_4.conduct = .no) ∧
    (review check_7621443fc67e_4 e = absent check_7621443fc67e_4.mode ↔ eligible check_7621443fc67e_4 e ∧
      e.confirms check_7621443fc67e_4.conduct = .no ∧ e.refutes check_7621443fc67e_4.conduct = .yes) ∧
    (review check_7621443fc67e_4 e = .conflict ↔ eligible check_7621443fc67e_4 e ∧
      e.confirms check_7621443fc67e_4.conduct = .yes ∧ e.refutes check_7621443fc67e_4.conduct = .yes) :=
  outcomes check_7621443fc67e_4 e
example : tests check_7621443fc67e_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
