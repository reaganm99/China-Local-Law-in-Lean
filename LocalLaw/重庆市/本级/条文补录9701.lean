import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第十七条（节选）　专业技术人员及其所在单位应当信守协议，按照约定及时、全面履行各自的义务。
应为事项正反记录核对
-/
def check_a0da3fb73045_17 : Rule :=
  ⟨"专业技术人员及其所在单位", .duty, "信守协议，按照约定及时、全面履行各自的义务"⟩
theorem rule_a0da3fb73045_17 (e : Evidence) :
    (review check_a0da3fb73045_17 e = present check_a0da3fb73045_17.mode ↔ eligible check_a0da3fb73045_17 e ∧
      e.confirms check_a0da3fb73045_17.conduct = .yes ∧ e.refutes check_a0da3fb73045_17.conduct = .no) ∧
    (review check_a0da3fb73045_17 e = absent check_a0da3fb73045_17.mode ↔ eligible check_a0da3fb73045_17 e ∧
      e.confirms check_a0da3fb73045_17.conduct = .no ∧ e.refutes check_a0da3fb73045_17.conduct = .yes) ∧
    (review check_a0da3fb73045_17 e = .conflict ↔ eligible check_a0da3fb73045_17 e ∧
      e.confirms check_a0da3fb73045_17.conduct = .yes ∧ e.refutes check_a0da3fb73045_17.conduct = .yes) :=
  outcomes check_a0da3fb73045_17 e
example : tests check_a0da3fb73045_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第六十一条（节选）　财政出资设立的农业信贷担保机构应当主要为从事农业生产和与农业生产直接相关的经营主体服务。
应为事项正反记录核对
-/
def check_50f12768379e_61 : Rule :=
  ⟨"财政出资设立的农业信贷担保机构", .duty, "主要为从事农业生产和与农业生产直接相关的经营主体服务"⟩
theorem rule_50f12768379e_61 (e : Evidence) :
    (review check_50f12768379e_61 e = present check_50f12768379e_61.mode ↔ eligible check_50f12768379e_61 e ∧
      e.confirms check_50f12768379e_61.conduct = .yes ∧ e.refutes check_50f12768379e_61.conduct = .no) ∧
    (review check_50f12768379e_61 e = absent check_50f12768379e_61.mode ↔ eligible check_50f12768379e_61 e ∧
      e.confirms check_50f12768379e_61.conduct = .no ∧ e.refutes check_50f12768379e_61.conduct = .yes) ∧
    (review check_50f12768379e_61 e = .conflict ↔ eligible check_50f12768379e_61 e ∧
      e.confirms check_50f12768379e_61.conduct = .yes ∧ e.refutes check_50f12768379e_61.conduct = .yes) :=
  outcomes check_50f12768379e_61 e
example : tests check_50f12768379e_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第四十一条（节选）　乡、民族乡、镇人民代表大会代表应当同选民保持密切联系，定期走访选民，听取和反映选民的意见和要求，向选民报告履行代表职务的情况。
应为事项正反记录核对
-/
def check_2469a33f4d6e_41 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表", .duty, "同选民保持密切联系，定期走访选民，听取和反映选民的意见和要求，向选民报告履行代表职务的情况"⟩
theorem rule_2469a33f4d6e_41 (e : Evidence) :
    (review check_2469a33f4d6e_41 e = present check_2469a33f4d6e_41.mode ↔ eligible check_2469a33f4d6e_41 e ∧
      e.confirms check_2469a33f4d6e_41.conduct = .yes ∧ e.refutes check_2469a33f4d6e_41.conduct = .no) ∧
    (review check_2469a33f4d6e_41 e = absent check_2469a33f4d6e_41.mode ↔ eligible check_2469a33f4d6e_41 e ∧
      e.confirms check_2469a33f4d6e_41.conduct = .no ∧ e.refutes check_2469a33f4d6e_41.conduct = .yes) ∧
    (review check_2469a33f4d6e_41 e = .conflict ↔ eligible check_2469a33f4d6e_41 e ∧
      e.confirms check_2469a33f4d6e_41.conduct = .yes ∧ e.refutes check_2469a33f4d6e_41.conduct = .yes) :=
  outcomes check_2469a33f4d6e_41 e
example : tests check_2469a33f4d6e_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第二十五条（节选）　质量技术监督部门、工商行政管理部门开展监督抽查工作应当密切配合，相互协调，避免重复。
应为事项正反记录核对
-/
def check_0dd2d8b7571c_25 : Rule :=
  ⟨"质量技术监督部门、工商行政管理部门开展监督抽查工作", .duty, "密切配合，相互协调，避免重复"⟩
theorem rule_0dd2d8b7571c_25 (e : Evidence) :
    (review check_0dd2d8b7571c_25 e = present check_0dd2d8b7571c_25.mode ↔ eligible check_0dd2d8b7571c_25 e ∧
      e.confirms check_0dd2d8b7571c_25.conduct = .yes ∧ e.refutes check_0dd2d8b7571c_25.conduct = .no) ∧
    (review check_0dd2d8b7571c_25 e = absent check_0dd2d8b7571c_25.mode ↔ eligible check_0dd2d8b7571c_25 e ∧
      e.confirms check_0dd2d8b7571c_25.conduct = .no ∧ e.refutes check_0dd2d8b7571c_25.conduct = .yes) ∧
    (review check_0dd2d8b7571c_25 e = .conflict ↔ eligible check_0dd2d8b7571c_25 e ∧
      e.confirms check_0dd2d8b7571c_25.conduct = .yes ∧ e.refutes check_0dd2d8b7571c_25.conduct = .yes) :=
  outcomes check_0dd2d8b7571c_25 e
example : tests check_0dd2d8b7571c_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第三十四条（节选）　代表建议、批评和意见办理情况的报告应当包括当年市人民代表大会会议期间和闭会期间代表所提建议、批评和意见的办理情况，当年和上一年答复函中承诺事项的落实情况。
应为事项正反记录核对
-/
def check_4dde4c1cf394_34 : Rule :=
  ⟨"代表建议、批评和意见办理情况的报告", .duty, "包括当年市人民代表大会会议期间和闭会期间代表所提建议、批评和意见的办理情况，当年和上一年答复函中承诺事项的落实情况"⟩
theorem rule_4dde4c1cf394_34 (e : Evidence) :
    (review check_4dde4c1cf394_34 e = present check_4dde4c1cf394_34.mode ↔ eligible check_4dde4c1cf394_34 e ∧
      e.confirms check_4dde4c1cf394_34.conduct = .yes ∧ e.refutes check_4dde4c1cf394_34.conduct = .no) ∧
    (review check_4dde4c1cf394_34 e = absent check_4dde4c1cf394_34.mode ↔ eligible check_4dde4c1cf394_34 e ∧
      e.confirms check_4dde4c1cf394_34.conduct = .no ∧ e.refutes check_4dde4c1cf394_34.conduct = .yes) ∧
    (review check_4dde4c1cf394_34 e = .conflict ↔ eligible check_4dde4c1cf394_34 e ∧
      e.confirms check_4dde4c1cf394_34.conduct = .yes ∧ e.refutes check_4dde4c1cf394_34.conduct = .yes) :=
  outcomes check_4dde4c1cf394_34 e
example : tests check_4dde4c1cf394_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第三十六条（节选）　市人民代表大会常务委员会主任会议、市人民政府、市高级人民法院、市人民检察院关于代表建议、批评和意见办理工作情况的报告应当在市人民代表大会常务委员会公报上刊载。
应为事项正反记录核对
-/
def check_4dde4c1cf394_36 : Rule :=
  ⟨"市人民代表大会常务委员会主任会议、市人民政府、市高级人民法院、市人民检察院关于代表建议、批评和意见办理工作情况的报告", .duty, "在市人民代表大会常务委员会公报上刊载"⟩
theorem rule_4dde4c1cf394_36 (e : Evidence) :
    (review check_4dde4c1cf394_36 e = present check_4dde4c1cf394_36.mode ↔ eligible check_4dde4c1cf394_36 e ∧
      e.confirms check_4dde4c1cf394_36.conduct = .yes ∧ e.refutes check_4dde4c1cf394_36.conduct = .no) ∧
    (review check_4dde4c1cf394_36 e = absent check_4dde4c1cf394_36.mode ↔ eligible check_4dde4c1cf394_36 e ∧
      e.confirms check_4dde4c1cf394_36.conduct = .no ∧ e.refutes check_4dde4c1cf394_36.conduct = .yes) ∧
    (review check_4dde4c1cf394_36 e = .conflict ↔ eligible check_4dde4c1cf394_36 e ∧
      e.confirms check_4dde4c1cf394_36.conduct = .yes ∧ e.refutes check_4dde4c1cf394_36.conduct = .yes) :=
  outcomes check_4dde4c1cf394_36 e
example : tests check_4dde4c1cf394_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第二十三条（节选）　审议结果的报告应当包括议案的主要内容，听取和采纳提出议案的代表和有关机关、组织意见的情况，专门委员会或者主任会议的审议意见等内容。
应为事项正反记录核对
-/
def check_60e5784da9e6_23 : Rule :=
  ⟨"审议结果的报告", .duty, "包括议案的主要内容，听取和采纳提出议案的代表和有关机关、组织意见的情况，专门委员会或者主任会议的审议意见等内容"⟩
theorem rule_60e5784da9e6_23 (e : Evidence) :
    (review check_60e5784da9e6_23 e = present check_60e5784da9e6_23.mode ↔ eligible check_60e5784da9e6_23 e ∧
      e.confirms check_60e5784da9e6_23.conduct = .yes ∧ e.refutes check_60e5784da9e6_23.conduct = .no) ∧
    (review check_60e5784da9e6_23 e = absent check_60e5784da9e6_23.mode ↔ eligible check_60e5784da9e6_23 e ∧
      e.confirms check_60e5784da9e6_23.conduct = .no ∧ e.refutes check_60e5784da9e6_23.conduct = .yes) ∧
    (review check_60e5784da9e6_23 e = .conflict ↔ eligible check_60e5784da9e6_23 e ∧
      e.confirms check_60e5784da9e6_23.conduct = .yes ∧ e.refutes check_60e5784da9e6_23.conduct = .yes) :=
  outcomes check_60e5784da9e6_23 e
example : tests check_60e5784da9e6_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第二十七条（节选）　被提出罢免的代表，可以到会申诉或者书面提出申诉意见。
可选事项正反记录核对
-/
def check_e4757f3902c2_27 : Rule :=
  ⟨"被提出罢免的代表，", .choice, "到会申诉或者书面提出申诉意见"⟩
theorem rule_e4757f3902c2_27 (e : Evidence) :
    (review check_e4757f3902c2_27 e = present check_e4757f3902c2_27.mode ↔ eligible check_e4757f3902c2_27 e ∧
      e.confirms check_e4757f3902c2_27.conduct = .yes ∧ e.refutes check_e4757f3902c2_27.conduct = .no) ∧
    (review check_e4757f3902c2_27 e = absent check_e4757f3902c2_27.mode ↔ eligible check_e4757f3902c2_27 e ∧
      e.confirms check_e4757f3902c2_27.conduct = .no ∧ e.refutes check_e4757f3902c2_27.conduct = .yes) ∧
    (review check_e4757f3902c2_27 e = .conflict ↔ eligible check_e4757f3902c2_27 e ∧
      e.confirms check_e4757f3902c2_27.conduct = .yes ∧ e.refutes check_e4757f3902c2_27.conduct = .yes) :=
  outcomes check_e4757f3902c2_27 e
example : tests check_e4757f3902c2_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第三十五条（节选）　常委会分组会议、联组会议对议案或者有关报告进行审议的时候，有关部门应当派人到会，听取意见，回答询问。
应为事项正反记录核对
-/
def check_e4757f3902c2_35 : Rule :=
  ⟨"常委会分组会议、联组会议对议案或者有关报告进行审议的时候，有关部门", .duty, "派人到会，听取意见，回答询问"⟩
theorem rule_e4757f3902c2_35 (e : Evidence) :
    (review check_e4757f3902c2_35 e = present check_e4757f3902c2_35.mode ↔ eligible check_e4757f3902c2_35 e ∧
      e.confirms check_e4757f3902c2_35.conduct = .yes ∧ e.refutes check_e4757f3902c2_35.conduct = .no) ∧
    (review check_e4757f3902c2_35 e = absent check_e4757f3902c2_35.mode ↔ eligible check_e4757f3902c2_35 e ∧
      e.confirms check_e4757f3902c2_35.conduct = .no ∧ e.refutes check_e4757f3902c2_35.conduct = .yes) ∧
    (review check_e4757f3902c2_35 e = .conflict ↔ eligible check_e4757f3902c2_35 e ∧
      e.confirms check_e4757f3902c2_35.conduct = .yes ∧ e.refutes check_e4757f3902c2_35.conduct = .yes) :=
  outcomes check_e4757f3902c2_35 e
example : tests check_e4757f3902c2_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第二十二条（节选）　由市人民代表大会及其常务委员会选举的全国人民代表大会代表，可以列席市人民代表大会会议。
可选事项正反记录核对
-/
def check_d51fe30272d4_22 : Rule :=
  ⟨"由市人民代表大会及其常务委员会选举的全国人民代表大会代表，", .choice, "列席市人民代表大会会议"⟩
theorem rule_d51fe30272d4_22 (e : Evidence) :
    (review check_d51fe30272d4_22 e = present check_d51fe30272d4_22.mode ↔ eligible check_d51fe30272d4_22 e ∧
      e.confirms check_d51fe30272d4_22.conduct = .yes ∧ e.refutes check_d51fe30272d4_22.conduct = .no) ∧
    (review check_d51fe30272d4_22 e = absent check_d51fe30272d4_22.mode ↔ eligible check_d51fe30272d4_22 e ∧
      e.confirms check_d51fe30272d4_22.conduct = .no ∧ e.refutes check_d51fe30272d4_22.conduct = .yes) ∧
    (review check_d51fe30272d4_22 e = .conflict ↔ eligible check_d51fe30272d4_22 e ∧
      e.confirms check_d51fe30272d4_22.conduct = .yes ∧ e.refutes check_d51fe30272d4_22.conduct = .yes) :=
  outcomes check_d51fe30272d4_22 e
example : tests check_d51fe30272d4_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第六十三条（节选）　市人民代表大会认为必要时，可以组织关于特定问题的调查委员会。
可选事项正反记录核对
-/
def check_d51fe30272d4_63 : Rule :=
  ⟨"市人民代表大会认为必要时，", .choice, "组织关于特定问题的调查委员会"⟩
theorem rule_d51fe30272d4_63 (e : Evidence) :
    (review check_d51fe30272d4_63 e = present check_d51fe30272d4_63.mode ↔ eligible check_d51fe30272d4_63 e ∧
      e.confirms check_d51fe30272d4_63.conduct = .yes ∧ e.refutes check_d51fe30272d4_63.conduct = .no) ∧
    (review check_d51fe30272d4_63 e = absent check_d51fe30272d4_63.mode ↔ eligible check_d51fe30272d4_63 e ∧
      e.confirms check_d51fe30272d4_63.conduct = .no ∧ e.refutes check_d51fe30272d4_63.conduct = .yes) ∧
    (review check_d51fe30272d4_63 e = .conflict ↔ eligible check_d51fe30272d4_63 e ∧
      e.confirms check_d51fe30272d4_63.conduct = .yes ∧ e.refutes check_d51fe30272d4_63.conduct = .yes) :=
  outcomes check_d51fe30272d4_63 e
example : tests check_d51fe30272d4_63 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第六十七条（节选）　市人民代表大会或者市人大常委会认为必要时，可以决定向社会公布调查结果。
可选事项正反记录核对
-/
def check_d51fe30272d4_67 : Rule :=
  ⟨"市人民代表大会或者市人大常委会认为必要时，", .choice, "决定向社会公布调查结果"⟩
theorem rule_d51fe30272d4_67 (e : Evidence) :
    (review check_d51fe30272d4_67 e = present check_d51fe30272d4_67.mode ↔ eligible check_d51fe30272d4_67 e ∧
      e.confirms check_d51fe30272d4_67.conduct = .yes ∧ e.refutes check_d51fe30272d4_67.conduct = .no) ∧
    (review check_d51fe30272d4_67 e = absent check_d51fe30272d4_67.mode ↔ eligible check_d51fe30272d4_67 e ∧
      e.confirms check_d51fe30272d4_67.conduct = .no ∧ e.refutes check_d51fe30272d4_67.conduct = .yes) ∧
    (review check_d51fe30272d4_67 e = .conflict ↔ eligible check_d51fe30272d4_67 e ∧
      e.confirms check_d51fe30272d4_67.conduct = .yes ∧ e.refutes check_d51fe30272d4_67.conduct = .yes) :=
  outcomes check_d51fe30272d4_67 e
example : tests check_d51fe30272d4_67 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第二十七条（节选）　调解跨地区的纠纷，相关人民调解委员会应当相互配合，共同做好调解工作。
应为事项正反记录核对
-/
def check_d7c2c61d3d90_27 : Rule :=
  ⟨"调解跨地区的纠纷，相关人民调解委员会", .duty, "相互配合，共同做好调解工作"⟩
theorem rule_d7c2c61d3d90_27 (e : Evidence) :
    (review check_d7c2c61d3d90_27 e = present check_d7c2c61d3d90_27.mode ↔ eligible check_d7c2c61d3d90_27 e ∧
      e.confirms check_d7c2c61d3d90_27.conduct = .yes ∧ e.refutes check_d7c2c61d3d90_27.conduct = .no) ∧
    (review check_d7c2c61d3d90_27 e = absent check_d7c2c61d3d90_27.mode ↔ eligible check_d7c2c61d3d90_27 e ∧
      e.confirms check_d7c2c61d3d90_27.conduct = .no ∧ e.refutes check_d7c2c61d3d90_27.conduct = .yes) ∧
    (review check_d7c2c61d3d90_27 e = .conflict ↔ eligible check_d7c2c61d3d90_27 e ∧
      e.confirms check_d7c2c61d3d90_27.conduct = .yes ∧ e.refutes check_d7c2c61d3d90_27.conduct = .yes) :=
  outcomes check_d7c2c61d3d90_27 e
example : tests check_d7c2c61d3d90_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第四条（节选）　市场主体和企业经营者应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、纳税、环境保护、劳动者权益保护、消费者权益保护等方面的法定义务，在国际经贸活动中遵循国际通行规则。
应为事项正反记录核对
-/
def check_f5a18c8da102_4 : Rule :=
  ⟨"市场主体和企业经营者", .duty, "遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、纳税、环境保护、劳动者权益保护、消费者权益保护等方面的法定义务，在国际经贸活动中遵循国际通行规则"⟩
theorem rule_f5a18c8da102_4 (e : Evidence) :
    (review check_f5a18c8da102_4 e = present check_f5a18c8da102_4.mode ↔ eligible check_f5a18c8da102_4 e ∧
      e.confirms check_f5a18c8da102_4.conduct = .yes ∧ e.refutes check_f5a18c8da102_4.conduct = .no) ∧
    (review check_f5a18c8da102_4 e = absent check_f5a18c8da102_4.mode ↔ eligible check_f5a18c8da102_4 e ∧
      e.confirms check_f5a18c8da102_4.conduct = .no ∧ e.refutes check_f5a18c8da102_4.conduct = .yes) ∧
    (review check_f5a18c8da102_4 e = .conflict ↔ eligible check_f5a18c8da102_4 e ∧
      e.confirms check_f5a18c8da102_4.conduct = .yes ∧ e.refutes check_f5a18c8da102_4.conduct = .yes) :=
  outcomes check_f5a18c8da102_4 e
example : tests check_f5a18c8da102_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第十七条（节选）　法律、行政法规规定特定经营许可事项作为企业登记前置条件的，企业申请登记时，市场监管部门应当明确告知企业先办理相关许可，再申请办理企业登记。
应为事项正反记录核对
-/
def check_f5a18c8da102_17 : Rule :=
  ⟨"法律、行政法规规定特定经营许可事项作为企业登记前置条件的，企业申请登记时，市场监管部门", .duty, "明确告知企业先办理相关许可，再申请办理企业登记"⟩
theorem rule_f5a18c8da102_17 (e : Evidence) :
    (review check_f5a18c8da102_17 e = present check_f5a18c8da102_17.mode ↔ eligible check_f5a18c8da102_17 e ∧
      e.confirms check_f5a18c8da102_17.conduct = .yes ∧ e.refutes check_f5a18c8da102_17.conduct = .no) ∧
    (review check_f5a18c8da102_17 e = absent check_f5a18c8da102_17.mode ↔ eligible check_f5a18c8da102_17 e ∧
      e.confirms check_f5a18c8da102_17.conduct = .no ∧ e.refutes check_f5a18c8da102_17.conduct = .yes) ∧
    (review check_f5a18c8da102_17 e = .conflict ↔ eligible check_f5a18c8da102_17 e ∧
      e.confirms check_f5a18c8da102_17.conduct = .yes ∧ e.refutes check_f5a18c8da102_17.conduct = .yes) :=
  outcomes check_f5a18c8da102_17 e
example : tests check_f5a18c8da102_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第四十八条（节选）　区域评估的费用不得由市场主体承担。
禁止事项正反记录核对
-/
def check_f5a18c8da102_48 : Rule :=
  ⟨"区域评估的费用", .ban, "由市场主体承担"⟩
theorem rule_f5a18c8da102_48 (e : Evidence) :
    (review check_f5a18c8da102_48 e = present check_f5a18c8da102_48.mode ↔ eligible check_f5a18c8da102_48 e ∧
      e.confirms check_f5a18c8da102_48.conduct = .yes ∧ e.refutes check_f5a18c8da102_48.conduct = .no) ∧
    (review check_f5a18c8da102_48 e = absent check_f5a18c8da102_48.mode ↔ eligible check_f5a18c8da102_48 e ∧
      e.confirms check_f5a18c8da102_48.conduct = .no ∧ e.refutes check_f5a18c8da102_48.conduct = .yes) ∧
    (review check_f5a18c8da102_48 e = .conflict ↔ eligible check_f5a18c8da102_48 e ∧
      e.confirms check_f5a18c8da102_48.conduct = .yes ∧ e.refutes check_f5a18c8da102_48.conduct = .yes) :=
  outcomes check_f5a18c8da102_48 e
example : tests check_f5a18c8da102_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第三十二条（节选）　行政事业性收费单位以及执行政府定价和政策指导价的经营单位应当在单位网站和收费场所公布收费项目、标准、范围、依据等内容。
应为事项正反记录核对
-/
def check_6021afe05ab6_32 : Rule :=
  ⟨"行政事业性收费单位以及执行政府定价和政策指导价的经营单位", .duty, "在单位网站和收费场所公布收费项目、标准、范围、依据等内容"⟩
theorem rule_6021afe05ab6_32 (e : Evidence) :
    (review check_6021afe05ab6_32 e = present check_6021afe05ab6_32.mode ↔ eligible check_6021afe05ab6_32 e ∧
      e.confirms check_6021afe05ab6_32.conduct = .yes ∧ e.refutes check_6021afe05ab6_32.conduct = .no) ∧
    (review check_6021afe05ab6_32 e = absent check_6021afe05ab6_32.mode ↔ eligible check_6021afe05ab6_32 e ∧
      e.confirms check_6021afe05ab6_32.conduct = .no ∧ e.refutes check_6021afe05ab6_32.conduct = .yes) ∧
    (review check_6021afe05ab6_32 e = .conflict ↔ eligible check_6021afe05ab6_32 e ∧
      e.confirms check_6021afe05ab6_32.conduct = .yes ∧ e.refutes check_6021afe05ab6_32.conduct = .yes) :=
  outcomes check_6021afe05ab6_32 e
example : tests check_6021afe05ab6_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第四十一条（节选）　在坚持国家法制统一原则的前提下，市人民政府可以就行政管理、公共服务、市场监管、土地流转、财政金融和社会管理等事项进行改革试验。
可选事项正反记录核对
-/
def check_6021afe05ab6_41 : Rule :=
  ⟨"在坚持国家法制统一原则的前提下，市人民政府", .choice, "就行政管理、公共服务、市场监管、土地流转、财政金融和社会管理等事项进行改革试验"⟩
theorem rule_6021afe05ab6_41 (e : Evidence) :
    (review check_6021afe05ab6_41 e = present check_6021afe05ab6_41.mode ↔ eligible check_6021afe05ab6_41 e ∧
      e.confirms check_6021afe05ab6_41.conduct = .yes ∧ e.refutes check_6021afe05ab6_41.conduct = .no) ∧
    (review check_6021afe05ab6_41 e = absent check_6021afe05ab6_41.mode ↔ eligible check_6021afe05ab6_41 e ∧
      e.confirms check_6021afe05ab6_41.conduct = .no ∧ e.refutes check_6021afe05ab6_41.conduct = .yes) ∧
    (review check_6021afe05ab6_41 e = .conflict ↔ eligible check_6021afe05ab6_41 e ∧
      e.confirms check_6021afe05ab6_41.conduct = .yes ∧ e.refutes check_6021afe05ab6_41.conduct = .yes) :=
  outcomes check_6021afe05ab6_41 e
example : tests check_6021afe05ab6_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第十五条（节选）　现有农村公路不符合最低技术等级要求的，应当升级改造为符合技术等级要求的公路。
应为事项正反记录核对
-/
def check_ad3359e67892_15 : Rule :=
  ⟨"现有农村公路不符合最低技术等级要求的，", .duty, "升级改造为符合技术等级要求的公路"⟩
theorem rule_ad3359e67892_15 (e : Evidence) :
    (review check_ad3359e67892_15 e = present check_ad3359e67892_15.mode ↔ eligible check_ad3359e67892_15 e ∧
      e.confirms check_ad3359e67892_15.conduct = .yes ∧ e.refutes check_ad3359e67892_15.conduct = .no) ∧
    (review check_ad3359e67892_15 e = absent check_ad3359e67892_15.mode ↔ eligible check_ad3359e67892_15 e ∧
      e.confirms check_ad3359e67892_15.conduct = .no ∧ e.refutes check_ad3359e67892_15.conduct = .yes) ∧
    (review check_ad3359e67892_15 e = .conflict ↔ eligible check_ad3359e67892_15 e ∧
      e.confirms check_ad3359e67892_15.conduct = .yes ∧ e.refutes check_ad3359e67892_15.conduct = .yes) :=
  outcomes check_ad3359e67892_15 e
example : tests check_ad3359e67892_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第三十七条（节选）　达成调解协议或者终止调解后，仍需调查处理的，应当依法及时调查处理。
应为事项正反记录核对
-/
def check_4a656ddb1a62_37 : Rule :=
  ⟨"达成调解协议或者终止调解后，仍需调查处理的，", .duty, "依法及时调查处理"⟩
theorem rule_4a656ddb1a62_37 (e : Evidence) :
    (review check_4a656ddb1a62_37 e = present check_4a656ddb1a62_37.mode ↔ eligible check_4a656ddb1a62_37 e ∧
      e.confirms check_4a656ddb1a62_37.conduct = .yes ∧ e.refutes check_4a656ddb1a62_37.conduct = .no) ∧
    (review check_4a656ddb1a62_37 e = absent check_4a656ddb1a62_37.mode ↔ eligible check_4a656ddb1a62_37 e ∧
      e.confirms check_4a656ddb1a62_37.conduct = .no ∧ e.refutes check_4a656ddb1a62_37.conduct = .yes) ∧
    (review check_4a656ddb1a62_37 e = .conflict ↔ eligible check_4a656ddb1a62_37 e ∧
      e.confirms check_4a656ddb1a62_37.conduct = .yes ∧ e.refutes check_4a656ddb1a62_37.conduct = .yes) :=
  outcomes check_4a656ddb1a62_37 e
example : tests check_4a656ddb1a62_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第四条（节选）　人大常委会决定任免、任免、批准任免国家机关工作人员，应当坚持德才兼备的原则，充分发扬民主，严格依法办事。
应为事项正反记录核对
-/
def check_d247b3f1c772_4 : Rule :=
  ⟨"人大常委会决定任免、任免、批准任免国家机关工作人员，", .duty, "坚持德才兼备的原则，充分发扬民主，严格依法办事"⟩
theorem rule_d247b3f1c772_4 (e : Evidence) :
    (review check_d247b3f1c772_4 e = present check_d247b3f1c772_4.mode ↔ eligible check_d247b3f1c772_4 e ∧
      e.confirms check_d247b3f1c772_4.conduct = .yes ∧ e.refutes check_d247b3f1c772_4.conduct = .no) ∧
    (review check_d247b3f1c772_4 e = absent check_d247b3f1c772_4.mode ↔ eligible check_d247b3f1c772_4 e ∧
      e.confirms check_d247b3f1c772_4.conduct = .no ∧ e.refutes check_d247b3f1c772_4.conduct = .yes) ∧
    (review check_d247b3f1c772_4 e = .conflict ↔ eligible check_d247b3f1c772_4 e ∧
      e.confirms check_d247b3f1c772_4.conduct = .yes ∧ e.refutes check_d247b3f1c772_4.conduct = .yes) :=
  outcomes check_d247b3f1c772_4 e
example : tests check_d247b3f1c772_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第十九条（节选）　人大常委会及其备案审查工作机构应当畅通审查要求和审查建议的申请提出渠道，完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高人民群众普遍关注、有重大社会影响的审查建议的办理成效。
应为事项正反记录核对
-/
def check_db50c4654fe3_19 : Rule :=
  ⟨"人大常委会及其备案审查工作机构", .duty, "畅通审查要求和审查建议的申请提出渠道，完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高人民群众普遍关注、有重大社会影响的审查建议的办理成效"⟩
theorem rule_db50c4654fe3_19 (e : Evidence) :
    (review check_db50c4654fe3_19 e = present check_db50c4654fe3_19.mode ↔ eligible check_db50c4654fe3_19 e ∧
      e.confirms check_db50c4654fe3_19.conduct = .yes ∧ e.refutes check_db50c4654fe3_19.conduct = .no) ∧
    (review check_db50c4654fe3_19 e = absent check_db50c4654fe3_19.mode ↔ eligible check_db50c4654fe3_19 e ∧
      e.confirms check_db50c4654fe3_19.conduct = .no ∧ e.refutes check_db50c4654fe3_19.conduct = .yes) ∧
    (review check_db50c4654fe3_19 e = .conflict ↔ eligible check_db50c4654fe3_19 e ∧
      e.confirms check_db50c4654fe3_19.conduct = .yes ∧ e.refutes check_db50c4654fe3_19.conduct = .yes) :=
  outcomes check_db50c4654fe3_19 e
example : tests check_db50c4654fe3_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第三十五条（节选）　评估费用应当根据房屋征收项目规模、服务内容分档次确定，一般不超过被征收房屋评估价值的千分之五。
应为事项正反记录核对
-/
def check_5ece454ddfa6_35 : Rule :=
  ⟨"评估费用", .duty, "根据房屋征收项目规模、服务内容分档次确定，一般不超过被征收房屋评估价值的千分之五"⟩
theorem rule_5ece454ddfa6_35 (e : Evidence) :
    (review check_5ece454ddfa6_35 e = present check_5ece454ddfa6_35.mode ↔ eligible check_5ece454ddfa6_35 e ∧
      e.confirms check_5ece454ddfa6_35.conduct = .yes ∧ e.refutes check_5ece454ddfa6_35.conduct = .no) ∧
    (review check_5ece454ddfa6_35 e = absent check_5ece454ddfa6_35.mode ↔ eligible check_5ece454ddfa6_35 e ∧
      e.confirms check_5ece454ddfa6_35.conduct = .no ∧ e.refutes check_5ece454ddfa6_35.conduct = .yes) ∧
    (review check_5ece454ddfa6_35 e = .conflict ↔ eligible check_5ece454ddfa6_35 e ∧
      e.confirms check_5ece454ddfa6_35.conduct = .yes ∧ e.refutes check_5ece454ddfa6_35.conduct = .yes) :=
  outcomes check_5ece454ddfa6_35 e
example : tests check_5ece454ddfa6_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第十二条（节选）　土地房屋登记应当由权利人或者利害关系人提出申请。
应为事项正反记录核对
-/
def check_093e81c0475a_12 : Rule :=
  ⟨"土地房屋登记", .duty, "由权利人或者利害关系人提出申请"⟩
theorem rule_093e81c0475a_12 (e : Evidence) :
    (review check_093e81c0475a_12 e = present check_093e81c0475a_12.mode ↔ eligible check_093e81c0475a_12 e ∧
      e.confirms check_093e81c0475a_12.conduct = .yes ∧ e.refutes check_093e81c0475a_12.conduct = .no) ∧
    (review check_093e81c0475a_12 e = absent check_093e81c0475a_12.mode ↔ eligible check_093e81c0475a_12 e ∧
      e.confirms check_093e81c0475a_12.conduct = .no ∧ e.refutes check_093e81c0475a_12.conduct = .yes) ∧
    (review check_093e81c0475a_12 e = .conflict ↔ eligible check_093e81c0475a_12 e ∧
      e.confirms check_093e81c0475a_12.conduct = .yes ∧ e.refutes check_093e81c0475a_12.conduct = .yes) :=
  outcomes check_093e81c0475a_12 e
example : tests check_093e81c0475a_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第十三条（节选）　申请人应当以真实姓名或者名称申请土地房屋登记。
应为事项正反记录核对
-/
def check_093e81c0475a_13 : Rule :=
  ⟨"申请人", .duty, "以真实姓名或者名称申请土地房屋登记"⟩
theorem rule_093e81c0475a_13 (e : Evidence) :
    (review check_093e81c0475a_13 e = present check_093e81c0475a_13.mode ↔ eligible check_093e81c0475a_13 e ∧
      e.confirms check_093e81c0475a_13.conduct = .yes ∧ e.refutes check_093e81c0475a_13.conduct = .no) ∧
    (review check_093e81c0475a_13 e = absent check_093e81c0475a_13.mode ↔ eligible check_093e81c0475a_13 e ∧
      e.confirms check_093e81c0475a_13.conduct = .no ∧ e.refutes check_093e81c0475a_13.conduct = .yes) ∧
    (review check_093e81c0475a_13 e = .conflict ↔ eligible check_093e81c0475a_13 e ∧
      e.confirms check_093e81c0475a_13.conduct = .yes ∧ e.refutes check_093e81c0475a_13.conduct = .yes) :=
  outcomes check_093e81c0475a_13 e
example : tests check_093e81c0475a_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第四十二条（节选）　经登报公告满三十日无异议或者异议不成立，登记机构应当核准登记。
应为事项正反记录核对
-/
def check_093e81c0475a_42 : Rule :=
  ⟨"经登报公告满三十日无异议或者异议不成立，登记机构", .duty, "核准登记"⟩
theorem rule_093e81c0475a_42 (e : Evidence) :
    (review check_093e81c0475a_42 e = present check_093e81c0475a_42.mode ↔ eligible check_093e81c0475a_42 e ∧
      e.confirms check_093e81c0475a_42.conduct = .yes ∧ e.refutes check_093e81c0475a_42.conduct = .no) ∧
    (review check_093e81c0475a_42 e = absent check_093e81c0475a_42.mode ↔ eligible check_093e81c0475a_42 e ∧
      e.confirms check_093e81c0475a_42.conduct = .no ∧ e.refutes check_093e81c0475a_42.conduct = .yes) ∧
    (review check_093e81c0475a_42 e = .conflict ↔ eligible check_093e81c0475a_42 e ∧
      e.confirms check_093e81c0475a_42.conduct = .yes ∧ e.refutes check_093e81c0475a_42.conduct = .yes) :=
  outcomes check_093e81c0475a_42 e
example : tests check_093e81c0475a_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第四十五条（节选）　工业、商业、旅游、娱乐和商品住宅等经营性用地以及同一宗地有两个以上意向用地者的，应当采取招标、拍卖、挂牌等公开竞价方式出让。
应为事项正反记录核对
-/
def check_22e4e7aa1373_45 : Rule :=
  ⟨"工业、商业、旅游、娱乐和商品住宅等经营性用地以及同一宗地有两个以上意向用地者的，", .duty, "采取招标、拍卖、挂牌等公开竞价方式出让"⟩
theorem rule_22e4e7aa1373_45 (e : Evidence) :
    (review check_22e4e7aa1373_45 e = present check_22e4e7aa1373_45.mode ↔ eligible check_22e4e7aa1373_45 e ∧
      e.confirms check_22e4e7aa1373_45.conduct = .yes ∧ e.refutes check_22e4e7aa1373_45.conduct = .no) ∧
    (review check_22e4e7aa1373_45 e = absent check_22e4e7aa1373_45.mode ↔ eligible check_22e4e7aa1373_45 e ∧
      e.confirms check_22e4e7aa1373_45.conduct = .no ∧ e.refutes check_22e4e7aa1373_45.conduct = .yes) ∧
    (review check_22e4e7aa1373_45 e = .conflict ↔ eligible check_22e4e7aa1373_45 e ∧
      e.confirms check_22e4e7aa1373_45.conduct = .yes ∧ e.refutes check_22e4e7aa1373_45.conduct = .yes) :=
  outcomes check_22e4e7aa1373_45 e
example : tests check_22e4e7aa1373_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第五十一条（节选）　规划自然资源主管部门依法审批建设项目四至范围和用途时，应当将地下部分与地上部分保持一致。
应为事项正反记录核对
-/
def check_22e4e7aa1373_51 : Rule :=
  ⟨"规划自然资源主管部门依法审批建设项目四至范围和用途时，", .duty, "将地下部分与地上部分保持一致"⟩
theorem rule_22e4e7aa1373_51 (e : Evidence) :
    (review check_22e4e7aa1373_51 e = present check_22e4e7aa1373_51.mode ↔ eligible check_22e4e7aa1373_51 e ∧
      e.confirms check_22e4e7aa1373_51.conduct = .yes ∧ e.refutes check_22e4e7aa1373_51.conduct = .no) ∧
    (review check_22e4e7aa1373_51 e = absent check_22e4e7aa1373_51.mode ↔ eligible check_22e4e7aa1373_51 e ∧
      e.confirms check_22e4e7aa1373_51.conduct = .no ∧ e.refutes check_22e4e7aa1373_51.conduct = .yes) ∧
    (review check_22e4e7aa1373_51 e = .conflict ↔ eligible check_22e4e7aa1373_51 e ∧
      e.confirms check_22e4e7aa1373_51.conduct = .yes ∧ e.refutes check_22e4e7aa1373_51.conduct = .yes) :=
  outcomes check_22e4e7aa1373_51 e
example : tests check_22e4e7aa1373_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第六十五条（节选）　农村集体经济组织对退出宅基地的进城落户村民应当给予公平、合理的补偿。
应为事项正反记录核对
-/
def check_22e4e7aa1373_65 : Rule :=
  ⟨"农村集体经济组织对退出宅基地的进城落户村民", .duty, "给予公平、合理的补偿"⟩
theorem rule_22e4e7aa1373_65 (e : Evidence) :
    (review check_22e4e7aa1373_65 e = present check_22e4e7aa1373_65.mode ↔ eligible check_22e4e7aa1373_65 e ∧
      e.confirms check_22e4e7aa1373_65.conduct = .yes ∧ e.refutes check_22e4e7aa1373_65.conduct = .no) ∧
    (review check_22e4e7aa1373_65 e = absent check_22e4e7aa1373_65.mode ↔ eligible check_22e4e7aa1373_65 e ∧
      e.confirms check_22e4e7aa1373_65.conduct = .no ∧ e.refutes check_22e4e7aa1373_65.conduct = .yes) ∧
    (review check_22e4e7aa1373_65 e = .conflict ↔ eligible check_22e4e7aa1373_65 e ∧
      e.confirms check_22e4e7aa1373_65.conduct = .yes ∧ e.refutes check_22e4e7aa1373_65.conduct = .yes) :=
  outcomes check_22e4e7aa1373_65 e
example : tests check_22e4e7aa1373_65 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第四条（节选）　地名管理必须坚持中国共产党的领导，有利于弘扬社会主义核心价值观，有利于推进治理体系和治理能力现代化，有利于传承发展中华优秀文化，有利于维护民族团结。
应为事项正反记录核对
-/
def check_57ba35863e8a_4 : Rule :=
  ⟨"地名管理", .duty, "坚持中国共产党的领导，有利于弘扬社会主义核心价值观，有利于推进治理体系和治理能力现代化，有利于传承发展中华优秀文化，有利于维护民族团结"⟩
theorem rule_57ba35863e8a_4 (e : Evidence) :
    (review check_57ba35863e8a_4 e = present check_57ba35863e8a_4.mode ↔ eligible check_57ba35863e8a_4 e ∧
      e.confirms check_57ba35863e8a_4.conduct = .yes ∧ e.refutes check_57ba35863e8a_4.conduct = .no) ∧
    (review check_57ba35863e8a_4 e = absent check_57ba35863e8a_4.mode ↔ eligible check_57ba35863e8a_4 e ∧
      e.confirms check_57ba35863e8a_4.conduct = .no ∧ e.refutes check_57ba35863e8a_4.conduct = .yes) ∧
    (review check_57ba35863e8a_4 e = .conflict ↔ eligible check_57ba35863e8a_4 e ∧
      e.confirms check_57ba35863e8a_4.conduct = .yes ∧ e.refutes check_57ba35863e8a_4.conduct = .yes) :=
  outcomes check_57ba35863e8a_4 e
example : tests check_57ba35863e8a_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_6e1533977beb_7 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_6e1533977beb_7 (e : Evidence) :
    (review check_6e1533977beb_7 e = present check_6e1533977beb_7.mode ↔ eligible check_6e1533977beb_7 e ∧
      e.confirms check_6e1533977beb_7.conduct = .yes ∧ e.refutes check_6e1533977beb_7.conduct = .no) ∧
    (review check_6e1533977beb_7 e = absent check_6e1533977beb_7.mode ↔ eligible check_6e1533977beb_7 e ∧
      e.confirms check_6e1533977beb_7.conduct = .no ∧ e.refutes check_6e1533977beb_7.conduct = .yes) ∧
    (review check_6e1533977beb_7 e = .conflict ↔ eligible check_6e1533977beb_7 e ∧
      e.confirms check_6e1533977beb_7.conduct = .yes ∧ e.refutes check_6e1533977beb_7.conduct = .yes) :=
  outcomes check_6e1533977beb_7 e
example : tests check_6e1533977beb_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第九条（节选）　规划自然资源主管部门应当建立地质资料数据库，实现信息共享。
应为事项正反记录核对
-/
def check_f7dc296989df_9 : Rule :=
  ⟨"规划自然资源主管部门", .duty, "建立地质资料数据库，实现信息共享"⟩
theorem rule_f7dc296989df_9 (e : Evidence) :
    (review check_f7dc296989df_9 e = present check_f7dc296989df_9.mode ↔ eligible check_f7dc296989df_9 e ∧
      e.confirms check_f7dc296989df_9.conduct = .yes ∧ e.refutes check_f7dc296989df_9.conduct = .no) ∧
    (review check_f7dc296989df_9 e = absent check_f7dc296989df_9.mode ↔ eligible check_f7dc296989df_9 e ∧
      e.confirms check_f7dc296989df_9.conduct = .no ∧ e.refutes check_f7dc296989df_9.conduct = .yes) ∧
    (review check_f7dc296989df_9 e = .conflict ↔ eligible check_f7dc296989df_9 e ∧
      e.confirms check_f7dc296989df_9.conduct = .yes ∧ e.refutes check_f7dc296989df_9.conduct = .yes) :=
  outcomes check_f7dc296989df_9 e
example : tests check_f7dc296989df_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第十八条（节选）　群众评议争议较大的，应当重新调查核实。
应为事项正反记录核对
-/
def check_5d91112b9b8a_18 : Rule :=
  ⟨"群众评议争议较大的，", .duty, "重新调查核实"⟩
theorem rule_5d91112b9b8a_18 (e : Evidence) :
    (review check_5d91112b9b8a_18 e = present check_5d91112b9b8a_18.mode ↔ eligible check_5d91112b9b8a_18 e ∧
      e.confirms check_5d91112b9b8a_18.conduct = .yes ∧ e.refutes check_5d91112b9b8a_18.conduct = .no) ∧
    (review check_5d91112b9b8a_18 e = absent check_5d91112b9b8a_18.mode ↔ eligible check_5d91112b9b8a_18 e ∧
      e.confirms check_5d91112b9b8a_18.conduct = .no ∧ e.refutes check_5d91112b9b8a_18.conduct = .yes) ∧
    (review check_5d91112b9b8a_18 e = .conflict ↔ eligible check_5d91112b9b8a_18 e ∧
      e.confirms check_5d91112b9b8a_18.conduct = .yes ∧ e.refutes check_5d91112b9b8a_18.conduct = .yes) :=
  outcomes check_5d91112b9b8a_18 e
example : tests check_5d91112b9b8a_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第十四条（节选）　主城区城市总体规划应当对主城区的镇的空间布局、性质和规模作出规定。
应为事项正反记录核对
-/
def check_be7bfb6ca5d0_14 : Rule :=
  ⟨"主城区城市总体规划", .duty, "对主城区的镇的空间布局、性质和规模作出规定"⟩
theorem rule_be7bfb6ca5d0_14 (e : Evidence) :
    (review check_be7bfb6ca5d0_14 e = present check_be7bfb6ca5d0_14.mode ↔ eligible check_be7bfb6ca5d0_14 e ∧
      e.confirms check_be7bfb6ca5d0_14.conduct = .yes ∧ e.refutes check_be7bfb6ca5d0_14.conduct = .no) ∧
    (review check_be7bfb6ca5d0_14 e = absent check_be7bfb6ca5d0_14.mode ↔ eligible check_be7bfb6ca5d0_14 e ∧
      e.confirms check_be7bfb6ca5d0_14.conduct = .no ∧ e.refutes check_be7bfb6ca5d0_14.conduct = .yes) ∧
    (review check_be7bfb6ca5d0_14 e = .conflict ↔ eligible check_be7bfb6ca5d0_14 e ∧
      e.confirms check_be7bfb6ca5d0_14.conduct = .yes ∧ e.refutes check_be7bfb6ca5d0_14.conduct = .yes) :=
  outcomes check_be7bfb6ca5d0_14 e
example : tests check_be7bfb6ca5d0_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第五十三条（节选）　主城区、人口密集地区的污水处理设施应当加盖，或者采用地埋式建设方案，防止臭气泄漏。
应为事项正反记录核对
-/
def check_be7bfb6ca5d0_53 : Rule :=
  ⟨"主城区、人口密集地区的污水处理设施", .duty, "加盖，或者采用地埋式建设方案，防止臭气泄漏"⟩
theorem rule_be7bfb6ca5d0_53 (e : Evidence) :
    (review check_be7bfb6ca5d0_53 e = present check_be7bfb6ca5d0_53.mode ↔ eligible check_be7bfb6ca5d0_53 e ∧
      e.confirms check_be7bfb6ca5d0_53.conduct = .yes ∧ e.refutes check_be7bfb6ca5d0_53.conduct = .no) ∧
    (review check_be7bfb6ca5d0_53 e = absent check_be7bfb6ca5d0_53.mode ↔ eligible check_be7bfb6ca5d0_53 e ∧
      e.confirms check_be7bfb6ca5d0_53.conduct = .no ∧ e.refutes check_be7bfb6ca5d0_53.conduct = .yes) ∧
    (review check_be7bfb6ca5d0_53 e = .conflict ↔ eligible check_be7bfb6ca5d0_53 e ∧
      e.confirms check_be7bfb6ca5d0_53.conduct = .yes ∧ e.refutes check_be7bfb6ca5d0_53.conduct = .yes) :=
  outcomes check_be7bfb6ca5d0_53 e
example : tests check_be7bfb6ca5d0_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第六十条（节选）　建设项目的配套设施应当优先或者同步实施。
应为事项正反记录核对
-/
def check_be7bfb6ca5d0_60 : Rule :=
  ⟨"建设项目的配套设施", .duty, "优先或者同步实施"⟩
theorem rule_be7bfb6ca5d0_60 (e : Evidence) :
    (review check_be7bfb6ca5d0_60 e = present check_be7bfb6ca5d0_60.mode ↔ eligible check_be7bfb6ca5d0_60 e ∧
      e.confirms check_be7bfb6ca5d0_60.conduct = .yes ∧ e.refutes check_be7bfb6ca5d0_60.conduct = .no) ∧
    (review check_be7bfb6ca5d0_60 e = absent check_be7bfb6ca5d0_60.mode ↔ eligible check_be7bfb6ca5d0_60 e ∧
      e.confirms check_be7bfb6ca5d0_60.conduct = .no ∧ e.refutes check_be7bfb6ca5d0_60.conduct = .yes) ∧
    (review check_be7bfb6ca5d0_60 e = .conflict ↔ eligible check_be7bfb6ca5d0_60 e ∧
      e.confirms check_be7bfb6ca5d0_60.conduct = .yes ∧ e.refutes check_be7bfb6ca5d0_60.conduct = .yes) :=
  outcomes check_be7bfb6ca5d0_60 e
example : tests check_be7bfb6ca5d0_60 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第六十二条（节选）　城市、镇规划区依照本条例第四十八条批准的建设项目基础竣工和工程竣工后，城乡规划主管部门应当对放线单位提供的基础竣工测量报告、工程竣工测量报告等材料进行核实。
应为事项正反记录核对
-/
def check_be7bfb6ca5d0_62 : Rule :=
  ⟨"城市、镇规划区依照本条例第四十八条批准的建设项目基础竣工和工程竣工后，城乡规划主管部门", .duty, "对放线单位提供的基础竣工测量报告、工程竣工测量报告等材料进行核实"⟩
theorem rule_be7bfb6ca5d0_62 (e : Evidence) :
    (review check_be7bfb6ca5d0_62 e = present check_be7bfb6ca5d0_62.mode ↔ eligible check_be7bfb6ca5d0_62 e ∧
      e.confirms check_be7bfb6ca5d0_62.conduct = .yes ∧ e.refutes check_be7bfb6ca5d0_62.conduct = .no) ∧
    (review check_be7bfb6ca5d0_62 e = absent check_be7bfb6ca5d0_62.mode ↔ eligible check_be7bfb6ca5d0_62 e ∧
      e.confirms check_be7bfb6ca5d0_62.conduct = .no ∧ e.refutes check_be7bfb6ca5d0_62.conduct = .yes) ∧
    (review check_be7bfb6ca5d0_62 e = .conflict ↔ eligible check_be7bfb6ca5d0_62 e ∧
      e.confirms check_be7bfb6ca5d0_62.conduct = .yes ∧ e.refutes check_be7bfb6ca5d0_62.conduct = .yes) :=
  outcomes check_be7bfb6ca5d0_62 e
example : tests check_be7bfb6ca5d0_62 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第三条（节选）　房地产开发经营应当兼顾经济效益、社会效益、环境效益，实行统一规划、合理布局、综合开发、配套建设。
应为事项正反记录核对
-/
def check_3f74a22250d8_3 : Rule :=
  ⟨"房地产开发经营", .duty, "兼顾经济效益、社会效益、环境效益，实行统一规划、合理布局、综合开发、配套建设"⟩
theorem rule_3f74a22250d8_3 (e : Evidence) :
    (review check_3f74a22250d8_3 e = present check_3f74a22250d8_3.mode ↔ eligible check_3f74a22250d8_3 e ∧
      e.confirms check_3f74a22250d8_3.conduct = .yes ∧ e.refutes check_3f74a22250d8_3.conduct = .no) ∧
    (review check_3f74a22250d8_3 e = absent check_3f74a22250d8_3.mode ↔ eligible check_3f74a22250d8_3 e ∧
      e.confirms check_3f74a22250d8_3.conduct = .no ∧ e.refutes check_3f74a22250d8_3.conduct = .yes) ∧
    (review check_3f74a22250d8_3 e = .conflict ↔ eligible check_3f74a22250d8_3 e ∧
      e.confirms check_3f74a22250d8_3.conduct = .yes ∧ e.refutes check_3f74a22250d8_3.conduct = .yes) :=
  outcomes check_3f74a22250d8_3 e
example : tests check_3f74a22250d8_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第四条（节选）　基层法律服务工作者应当通过开展法律服务工作，宣传法律、法规，维护当事人的合法权益，促进基层社会主义民主法治建设。
应为事项正反记录核对
-/
def check_6ddbca4bca15_4 : Rule :=
  ⟨"基层法律服务工作者", .duty, "通过开展法律服务工作，宣传法律、法规，维护当事人的合法权益，促进基层社会主义民主法治建设"⟩
theorem rule_6ddbca4bca15_4 (e : Evidence) :
    (review check_6ddbca4bca15_4 e = present check_6ddbca4bca15_4.mode ↔ eligible check_6ddbca4bca15_4 e ∧
      e.confirms check_6ddbca4bca15_4.conduct = .yes ∧ e.refutes check_6ddbca4bca15_4.conduct = .no) ∧
    (review check_6ddbca4bca15_4 e = absent check_6ddbca4bca15_4.mode ↔ eligible check_6ddbca4bca15_4 e ∧
      e.confirms check_6ddbca4bca15_4.conduct = .no ∧ e.refutes check_6ddbca4bca15_4.conduct = .yes) ∧
    (review check_6ddbca4bca15_4 e = .conflict ↔ eligible check_6ddbca4bca15_4 e ∧
      e.confirms check_6ddbca4bca15_4.conduct = .yes ∧ e.refutes check_6ddbca4bca15_4.conduct = .yes) :=
  outcomes check_6ddbca4bca15_4 e
example : tests check_6ddbca4bca15_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第十一条（节选）　天然气设施建设工程竣工后，建设单位应当依法组织竣工验收。
应为事项正反记录核对
-/
def check_bb459f0b56b4_11 : Rule :=
  ⟨"天然气设施建设工程竣工后，建设单位", .duty, "依法组织竣工验收"⟩
theorem rule_bb459f0b56b4_11 (e : Evidence) :
    (review check_bb459f0b56b4_11 e = present check_bb459f0b56b4_11.mode ↔ eligible check_bb459f0b56b4_11 e ∧
      e.confirms check_bb459f0b56b4_11.conduct = .yes ∧ e.refutes check_bb459f0b56b4_11.conduct = .no) ∧
    (review check_bb459f0b56b4_11 e = absent check_bb459f0b56b4_11.mode ↔ eligible check_bb459f0b56b4_11 e ∧
      e.confirms check_bb459f0b56b4_11.conduct = .no ∧ e.refutes check_bb459f0b56b4_11.conduct = .yes) ∧
    (review check_bb459f0b56b4_11 e = .conflict ↔ eligible check_bb459f0b56b4_11 e ∧
      e.confirms check_bb459f0b56b4_11.conduct = .yes ∧ e.refutes check_bb459f0b56b4_11.conduct = .yes) :=
  outcomes check_bb459f0b56b4_11 e
example : tests check_bb459f0b56b4_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第十七条（节选）　对有关用人单位未按规定办理失业保险登记、申报缴纳失业保险费基数，没有按时足额缴纳和代扣、代缴失业保险费的情况，任何单位和个人有权向失业保险基金管理、监督部门和机构进行检举。
权利行使正反记录核对
-/
def check_e06597f54209_17 : Rule :=
  ⟨"对有关用人单位未按规定办理失业保险登记、申报缴纳失业保险费基数，没有按时足额缴纳和代扣、代缴失业保险费的情况，任何单位和个人", .right, "向失业保险基金管理、监督部门和机构进行检举"⟩
theorem rule_e06597f54209_17 (e : Evidence) :
    (review check_e06597f54209_17 e = present check_e06597f54209_17.mode ↔ eligible check_e06597f54209_17 e ∧
      e.confirms check_e06597f54209_17.conduct = .yes ∧ e.refutes check_e06597f54209_17.conduct = .no) ∧
    (review check_e06597f54209_17 e = absent check_e06597f54209_17.mode ↔ eligible check_e06597f54209_17 e ∧
      e.confirms check_e06597f54209_17.conduct = .no ∧ e.refutes check_e06597f54209_17.conduct = .yes) ∧
    (review check_e06597f54209_17 e = .conflict ↔ eligible check_e06597f54209_17 e ∧
      e.confirms check_e06597f54209_17.conduct = .yes ∧ e.refutes check_e06597f54209_17.conduct = .yes) :=
  outcomes check_e06597f54209_17 e
example : tests check_e06597f54209_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第三十二条（节选）　被约见的有关国家机关负责人或者由其委托的负责人员应当听取代表的建议、批评和意见。
应为事项正反记录核对
-/
def check_a75e051f3c19_32 : Rule :=
  ⟨"被约见的有关国家机关负责人或者由其委托的负责人员", .duty, "听取代表的建议、批评和意见"⟩
theorem rule_a75e051f3c19_32 (e : Evidence) :
    (review check_a75e051f3c19_32 e = present check_a75e051f3c19_32.mode ↔ eligible check_a75e051f3c19_32 e ∧
      e.confirms check_a75e051f3c19_32.conduct = .yes ∧ e.refutes check_a75e051f3c19_32.conduct = .no) ∧
    (review check_a75e051f3c19_32 e = absent check_a75e051f3c19_32.mode ↔ eligible check_a75e051f3c19_32 e ∧
      e.confirms check_a75e051f3c19_32.conduct = .no ∧ e.refutes check_a75e051f3c19_32.conduct = .yes) ∧
    (review check_a75e051f3c19_32 e = .conflict ↔ eligible check_a75e051f3c19_32 e ∧
      e.confirms check_a75e051f3c19_32.conduct = .yes ∧ e.refutes check_a75e051f3c19_32.conduct = .yes) :=
  outcomes check_a75e051f3c19_32 e
example : tests check_a75e051f3c19_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第三十七条（节选）　选举委员会或者人民代表大会主席团应当向选民或者代表介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_2a1150c521ab_37 : Rule :=
  ⟨"选举委员会或者人民代表大会主席团", .duty, "向选民或者代表介绍代表候选人的情况"⟩
theorem rule_2a1150c521ab_37 (e : Evidence) :
    (review check_2a1150c521ab_37 e = present check_2a1150c521ab_37.mode ↔ eligible check_2a1150c521ab_37 e ∧
      e.confirms check_2a1150c521ab_37.conduct = .yes ∧ e.refutes check_2a1150c521ab_37.conduct = .no) ∧
    (review check_2a1150c521ab_37 e = absent check_2a1150c521ab_37.mode ↔ eligible check_2a1150c521ab_37 e ∧
      e.confirms check_2a1150c521ab_37.conduct = .no ∧ e.refutes check_2a1150c521ab_37.conduct = .yes) ∧
    (review check_2a1150c521ab_37 e = .conflict ↔ eligible check_2a1150c521ab_37 e ∧
      e.confirms check_2a1150c521ab_37.conduct = .yes ∧ e.refutes check_2a1150c521ab_37.conduct = .yes) :=
  outcomes check_2a1150c521ab_37 e
example : tests check_2a1150c521ab_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第五十条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_2a1150c521ab_50 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_2a1150c521ab_50 (e : Evidence) :
    (review check_2a1150c521ab_50 e = present check_2a1150c521ab_50.mode ↔ eligible check_2a1150c521ab_50 e ∧
      e.confirms check_2a1150c521ab_50.conduct = .yes ∧ e.refutes check_2a1150c521ab_50.conduct = .no) ∧
    (review check_2a1150c521ab_50 e = absent check_2a1150c521ab_50.mode ↔ eligible check_2a1150c521ab_50 e ∧
      e.confirms check_2a1150c521ab_50.conduct = .no ∧ e.refutes check_2a1150c521ab_50.conduct = .yes) ∧
    (review check_2a1150c521ab_50 e = .conflict ↔ eligible check_2a1150c521ab_50 e ∧
      e.confirms check_2a1150c521ab_50.conduct = .yes ∧ e.refutes check_2a1150c521ab_50.conduct = .yes) :=
  outcomes check_2a1150c521ab_50 e
example : tests check_2a1150c521ab_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第十一条（节选）　财务制度应当明确规定财务人员权限和职责。
应为事项正反记录核对
-/
def check_e7d876fb22de_11 : Rule :=
  ⟨"财务制度", .duty, "明确规定财务人员权限和职责"⟩
theorem rule_e7d876fb22de_11 (e : Evidence) :
    (review check_e7d876fb22de_11 e = present check_e7d876fb22de_11.mode ↔ eligible check_e7d876fb22de_11 e ∧
      e.confirms check_e7d876fb22de_11.conduct = .yes ∧ e.refutes check_e7d876fb22de_11.conduct = .no) ∧
    (review check_e7d876fb22de_11 e = absent check_e7d876fb22de_11.mode ↔ eligible check_e7d876fb22de_11 e ∧
      e.confirms check_e7d876fb22de_11.conduct = .no ∧ e.refutes check_e7d876fb22de_11.conduct = .yes) ∧
    (review check_e7d876fb22de_11 e = .conflict ↔ eligible check_e7d876fb22de_11 e ∧
      e.confirms check_e7d876fb22de_11.conduct = .yes ∧ e.refutes check_e7d876fb22de_11.conduct = .yes) :=
  outcomes check_e7d876fb22de_11 e
example : tests check_e7d876fb22de_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第二条（节选）　学校中的教育教学辅助人员，可以根据实际情况参照本办法的有关规定执行。
可选事项正反记录核对
-/
def check_24fccb016346_2 : Rule :=
  ⟨"学校中的教育教学辅助人员，", .choice, "根据实际情况参照本办法的有关规定执行"⟩
theorem rule_24fccb016346_2 (e : Evidence) :
    (review check_24fccb016346_2 e = present check_24fccb016346_2.mode ↔ eligible check_24fccb016346_2 e ∧
      e.confirms check_24fccb016346_2.conduct = .yes ∧ e.refutes check_24fccb016346_2.conduct = .no) ∧
    (review check_24fccb016346_2 e = absent check_24fccb016346_2.mode ↔ eligible check_24fccb016346_2 e ∧
      e.confirms check_24fccb016346_2.conduct = .no ∧ e.refutes check_24fccb016346_2.conduct = .yes) ∧
    (review check_24fccb016346_2 e = .conflict ↔ eligible check_24fccb016346_2 e ∧
      e.confirms check_24fccb016346_2.conduct = .yes ∧ e.refutes check_24fccb016346_2.conduct = .yes) :=
  outcomes check_24fccb016346_2 e
example : tests check_24fccb016346_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第三条（节选）　承认中国红十字会章程并缴纳会费的中华人民共和国公民，可以自愿参加红十字会成为个人会员。
可选事项正反记录核对
-/
def check_19c49ad7ff09_3 : Rule :=
  ⟨"承认中国红十字会章程并缴纳会费的中华人民共和国公民，", .choice, "自愿参加红十字会成为个人会员"⟩
theorem rule_19c49ad7ff09_3 (e : Evidence) :
    (review check_19c49ad7ff09_3 e = present check_19c49ad7ff09_3.mode ↔ eligible check_19c49ad7ff09_3 e ∧
      e.confirms check_19c49ad7ff09_3.conduct = .yes ∧ e.refutes check_19c49ad7ff09_3.conduct = .no) ∧
    (review check_19c49ad7ff09_3 e = absent check_19c49ad7ff09_3.mode ↔ eligible check_19c49ad7ff09_3 e ∧
      e.confirms check_19c49ad7ff09_3.conduct = .no ∧ e.refutes check_19c49ad7ff09_3.conduct = .yes) ∧
    (review check_19c49ad7ff09_3 e = .conflict ↔ eligible check_19c49ad7ff09_3 e ∧
      e.confirms check_19c49ad7ff09_3.conduct = .yes ∧ e.refutes check_19c49ad7ff09_3.conduct = .yes) :=
  outcomes check_19c49ad7ff09_3 e
example : tests check_19c49ad7ff09_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第六条（节选）　在举行集会、游行、示威五日前，必须由其负责人持本人居民身份证和其他有关证件，向本条例第四条规定的主管机关递交申请书。
应为事项正反记录核对
-/
def check_bdcd4dad9c90_6 : Rule :=
  ⟨"在举行集会、游行、示威五日前，", .duty, "由其负责人持本人居民身份证和其他有关证件，向本条例第四条规定的主管机关递交申请书"⟩
theorem rule_bdcd4dad9c90_6 (e : Evidence) :
    (review check_bdcd4dad9c90_6 e = present check_bdcd4dad9c90_6.mode ↔ eligible check_bdcd4dad9c90_6 e ∧
      e.confirms check_bdcd4dad9c90_6.conduct = .yes ∧ e.refutes check_bdcd4dad9c90_6.conduct = .no) ∧
    (review check_bdcd4dad9c90_6 e = absent check_bdcd4dad9c90_6.mode ↔ eligible check_bdcd4dad9c90_6 e ∧
      e.confirms check_bdcd4dad9c90_6.conduct = .no ∧ e.refutes check_bdcd4dad9c90_6.conduct = .yes) ∧
    (review check_bdcd4dad9c90_6 e = .conflict ↔ eligible check_bdcd4dad9c90_6 e ∧
      e.confirms check_bdcd4dad9c90_6.conduct = .yes ∧ e.refutes check_bdcd4dad9c90_6.conduct = .yes) :=
  outcomes check_bdcd4dad9c90_6 e
example : tests check_bdcd4dad9c90_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第二条（节选）　审计工作应当坚持中国共产党的领导，构建集中统一、全面覆盖、权威高效的审计监督体系，把党的领导落实到审计工作的全过程。
应为事项正反记录核对
-/
def check_81c1be8200d1_2 : Rule :=
  ⟨"审计工作", .duty, "坚持中国共产党的领导，构建集中统一、全面覆盖、权威高效的审计监督体系，把党的领导落实到审计工作的全过程"⟩
theorem rule_81c1be8200d1_2 (e : Evidence) :
    (review check_81c1be8200d1_2 e = present check_81c1be8200d1_2.mode ↔ eligible check_81c1be8200d1_2 e ∧
      e.confirms check_81c1be8200d1_2.conduct = .yes ∧ e.refutes check_81c1be8200d1_2.conduct = .no) ∧
    (review check_81c1be8200d1_2 e = absent check_81c1be8200d1_2.mode ↔ eligible check_81c1be8200d1_2 e ∧
      e.confirms check_81c1be8200d1_2.conduct = .no ∧ e.refutes check_81c1be8200d1_2.conduct = .yes) ∧
    (review check_81c1be8200d1_2 e = .conflict ↔ eligible check_81c1be8200d1_2 e ∧
      e.confirms check_81c1be8200d1_2.conduct = .yes ∧ e.refutes check_81c1be8200d1_2.conduct = .yes) :=
  outcomes check_81c1be8200d1_2 e
example : tests check_81c1be8200d1_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第三十九条（节选）　被审计单位应当按照规定时间整改审计查出的问题，落实审计建议，将审计整改情况报告审计机关，同时向本级人民政府或者有关主管机关、单位报告，并按照规定向社会公布。
应为事项正反记录核对
-/
def check_81c1be8200d1_39 : Rule :=
  ⟨"被审计单位", .duty, "按照规定时间整改审计查出的问题，落实审计建议，将审计整改情况报告审计机关，同时向本级人民政府或者有关主管机关、单位报告，并按照规定向社会公布"⟩
theorem rule_81c1be8200d1_39 (e : Evidence) :
    (review check_81c1be8200d1_39 e = present check_81c1be8200d1_39.mode ↔ eligible check_81c1be8200d1_39 e ∧
      e.confirms check_81c1be8200d1_39.conduct = .yes ∧ e.refutes check_81c1be8200d1_39.conduct = .no) ∧
    (review check_81c1be8200d1_39 e = absent check_81c1be8200d1_39.mode ↔ eligible check_81c1be8200d1_39 e ∧
      e.confirms check_81c1be8200d1_39.conduct = .no ∧ e.refutes check_81c1be8200d1_39.conduct = .yes) ∧
    (review check_81c1be8200d1_39 e = .conflict ↔ eligible check_81c1be8200d1_39 e ∧
      e.confirms check_81c1be8200d1_39.conduct = .yes ∧ e.refutes check_81c1be8200d1_39.conduct = .yes) :=
  outcomes check_81c1be8200d1_39 e
example : tests check_81c1be8200d1_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市宪法宣誓实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e
原文节选
第十一条（节选）　宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。
应为事项正反记录核对
-/
def check_72b4d846507d_11 : Rule :=
  ⟨"宣誓场所", .duty, "庄重、严肃，悬挂中华人民共和国国旗或者国徽"⟩
theorem rule_72b4d846507d_11 (e : Evidence) :
    (review check_72b4d846507d_11 e = present check_72b4d846507d_11.mode ↔ eligible check_72b4d846507d_11 e ∧
      e.confirms check_72b4d846507d_11.conduct = .yes ∧ e.refutes check_72b4d846507d_11.conduct = .no) ∧
    (review check_72b4d846507d_11 e = absent check_72b4d846507d_11.mode ↔ eligible check_72b4d846507d_11 e ∧
      e.confirms check_72b4d846507d_11.conduct = .no ∧ e.refutes check_72b4d846507d_11.conduct = .yes) ∧
    (review check_72b4d846507d_11 e = .conflict ↔ eligible check_72b4d846507d_11 e ∧
      e.confirms check_72b4d846507d_11.conduct = .yes ∧ e.refutes check_72b4d846507d_11.conduct = .yes) :=
  outcomes check_72b4d846507d_11 e
example : tests check_72b4d846507d_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第十一条（节选）　父母或者其他监护人应当学习家庭教育知识，树立正确的家庭教育观念，掌握科学的家庭教育方法，提高家庭教育的能力。
应为事项正反记录核对
-/
def check_c88e19429304_11 : Rule :=
  ⟨"父母或者其他监护人", .duty, "学习家庭教育知识，树立正确的家庭教育观念，掌握科学的家庭教育方法，提高家庭教育的能力"⟩
theorem rule_c88e19429304_11 (e : Evidence) :
    (review check_c88e19429304_11 e = present check_c88e19429304_11.mode ↔ eligible check_c88e19429304_11 e ∧
      e.confirms check_c88e19429304_11.conduct = .yes ∧ e.refutes check_c88e19429304_11.conduct = .no) ∧
    (review check_c88e19429304_11 e = absent check_c88e19429304_11.mode ↔ eligible check_c88e19429304_11 e ∧
      e.confirms check_c88e19429304_11.conduct = .no ∧ e.refutes check_c88e19429304_11.conduct = .yes) ∧
    (review check_c88e19429304_11 e = .conflict ↔ eligible check_c88e19429304_11 e ∧
      e.confirms check_c88e19429304_11.conduct = .yes ∧ e.refutes check_c88e19429304_11.conduct = .yes) :=
  outcomes check_c88e19429304_11 e
example : tests check_c88e19429304_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第二十八条（节选）　选举时，应当设立秘密写票处。
应为事项正反记录核对
-/
def check_5dc78122069b_28 : Rule :=
  ⟨"选举时，", .duty, "设立秘密写票处"⟩
theorem rule_5dc78122069b_28 (e : Evidence) :
    (review check_5dc78122069b_28 e = present check_5dc78122069b_28.mode ↔ eligible check_5dc78122069b_28 e ∧
      e.confirms check_5dc78122069b_28.conduct = .yes ∧ e.refutes check_5dc78122069b_28.conduct = .no) ∧
    (review check_5dc78122069b_28 e = absent check_5dc78122069b_28.mode ↔ eligible check_5dc78122069b_28 e ∧
      e.confirms check_5dc78122069b_28.conduct = .no ∧ e.refutes check_5dc78122069b_28.conduct = .yes) ∧
    (review check_5dc78122069b_28 e = .conflict ↔ eligible check_5dc78122069b_28 e ∧
      e.confirms check_5dc78122069b_28.conduct = .yes ∧ e.refutes check_5dc78122069b_28.conduct = .yes) :=
  outcomes check_5dc78122069b_28 e
example : tests check_5dc78122069b_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第三十五条（节选）　工会应当关心职工的生活，协助所在单位做好劳动保险和离休、退休人员的管理工作，办好集体福利，开展职工之间的互助互济活动，做好职工的生活困难补助工作。
应为事项正反记录核对
-/
def check_bbaa37f8d789_35 : Rule :=
  ⟨"工会", .duty, "关心职工的生活，协助所在单位做好劳动保险和离休、退休人员的管理工作，办好集体福利，开展职工之间的互助互济活动，做好职工的生活困难补助工作"⟩
theorem rule_bbaa37f8d789_35 (e : Evidence) :
    (review check_bbaa37f8d789_35 e = present check_bbaa37f8d789_35.mode ↔ eligible check_bbaa37f8d789_35 e ∧
      e.confirms check_bbaa37f8d789_35.conduct = .yes ∧ e.refutes check_bbaa37f8d789_35.conduct = .no) ∧
    (review check_bbaa37f8d789_35 e = absent check_bbaa37f8d789_35.mode ↔ eligible check_bbaa37f8d789_35 e ∧
      e.confirms check_bbaa37f8d789_35.conduct = .no ∧ e.refutes check_bbaa37f8d789_35.conduct = .yes) ∧
    (review check_bbaa37f8d789_35 e = .conflict ↔ eligible check_bbaa37f8d789_35 e ∧
      e.confirms check_bbaa37f8d789_35.conduct = .yes ∧ e.refutes check_bbaa37f8d789_35.conduct = .yes) :=
  outcomes check_bbaa37f8d789_35 e
example : tests check_bbaa37f8d789_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第三十九条（节选）　各级人民政府和单位，应当为工会开展工作提供办公和活动场所，工会对其享有占有、使用的权利。
应为事项正反记录核对
-/
def check_bbaa37f8d789_39 : Rule :=
  ⟨"各级人民政府和单位，", .duty, "为工会开展工作提供办公和活动场所，工会对其享有占有、使用的权利"⟩
theorem rule_bbaa37f8d789_39 (e : Evidence) :
    (review check_bbaa37f8d789_39 e = present check_bbaa37f8d789_39.mode ↔ eligible check_bbaa37f8d789_39 e ∧
      e.confirms check_bbaa37f8d789_39.conduct = .yes ∧ e.refutes check_bbaa37f8d789_39.conduct = .no) ∧
    (review check_bbaa37f8d789_39 e = absent check_bbaa37f8d789_39.mode ↔ eligible check_bbaa37f8d789_39 e ∧
      e.confirms check_bbaa37f8d789_39.conduct = .no ∧ e.refutes check_bbaa37f8d789_39.conduct = .yes) ∧
    (review check_bbaa37f8d789_39 e = .conflict ↔ eligible check_bbaa37f8d789_39 e ∧
      e.confirms check_bbaa37f8d789_39.conduct = .yes ∧ e.refutes check_bbaa37f8d789_39.conduct = .yes) :=
  outcomes check_bbaa37f8d789_39 e
example : tests check_bbaa37f8d789_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第四十四条（节选）　受委托单位应当向委托方开具《船舶垃圾粪便污水接收证明》。
应为事项正反记录核对
-/
def check_2d3be3925d68_44 : Rule :=
  ⟨"受委托单位", .duty, "向委托方开具《船舶垃圾粪便污水接收证明》"⟩
theorem rule_2d3be3925d68_44 (e : Evidence) :
    (review check_2d3be3925d68_44 e = present check_2d3be3925d68_44.mode ↔ eligible check_2d3be3925d68_44 e ∧
      e.confirms check_2d3be3925d68_44.conduct = .yes ∧ e.refutes check_2d3be3925d68_44.conduct = .no) ∧
    (review check_2d3be3925d68_44 e = absent check_2d3be3925d68_44.mode ↔ eligible check_2d3be3925d68_44 e ∧
      e.confirms check_2d3be3925d68_44.conduct = .no ∧ e.refutes check_2d3be3925d68_44.conduct = .yes) ∧
    (review check_2d3be3925d68_44 e = .conflict ↔ eligible check_2d3be3925d68_44 e ∧
      e.confirms check_2d3be3925d68_44.conduct = .yes ∧ e.refutes check_2d3be3925d68_44.conduct = .yes) :=
  outcomes check_2d3be3925d68_44 e
example : tests check_2d3be3925d68_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第四十九条（节选）　对城市照明设施应当推广采用新光源、新材料、新技术，实现城市照明设施的完好、高效、节能、环保。
应为事项正反记录核对
-/
def check_c13323a40263_49 : Rule :=
  ⟨"对城市照明设施", .duty, "推广采用新光源、新材料、新技术，实现城市照明设施的完好、高效、节能、环保"⟩
theorem rule_c13323a40263_49 (e : Evidence) :
    (review check_c13323a40263_49 e = present check_c13323a40263_49.mode ↔ eligible check_c13323a40263_49 e ∧
      e.confirms check_c13323a40263_49.conduct = .yes ∧ e.refutes check_c13323a40263_49.conduct = .no) ∧
    (review check_c13323a40263_49 e = absent check_c13323a40263_49.mode ↔ eligible check_c13323a40263_49 e ∧
      e.confirms check_c13323a40263_49.conduct = .no ∧ e.refutes check_c13323a40263_49.conduct = .yes) ∧
    (review check_c13323a40263_49 e = .conflict ↔ eligible check_c13323a40263_49 e ∧
      e.confirms check_c13323a40263_49.conduct = .yes ∧ e.refutes check_c13323a40263_49.conduct = .yes) :=
  outcomes check_c13323a40263_49 e
example : tests check_c13323a40263_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第二十五条（节选）　对志愿者在从事志愿服务活动中由本人所支出的必要的交通、食宿、通信等费用，志愿服务组织可以给予补贴。
可选事项正反记录核对
-/
def check_b0e86174e2ee_25 : Rule :=
  ⟨"对志愿者在从事志愿服务活动中由本人所支出的必要的交通、食宿、通信等费用，志愿服务组织", .choice, "给予补贴"⟩
theorem rule_b0e86174e2ee_25 (e : Evidence) :
    (review check_b0e86174e2ee_25 e = present check_b0e86174e2ee_25.mode ↔ eligible check_b0e86174e2ee_25 e ∧
      e.confirms check_b0e86174e2ee_25.conduct = .yes ∧ e.refutes check_b0e86174e2ee_25.conduct = .no) ∧
    (review check_b0e86174e2ee_25 e = absent check_b0e86174e2ee_25.mode ↔ eligible check_b0e86174e2ee_25 e ∧
      e.confirms check_b0e86174e2ee_25.conduct = .no ∧ e.refutes check_b0e86174e2ee_25.conduct = .yes) ∧
    (review check_b0e86174e2ee_25 e = .conflict ↔ eligible check_b0e86174e2ee_25 e ∧
      e.confirms check_b0e86174e2ee_25.conduct = .yes ∧ e.refutes check_b0e86174e2ee_25.conduct = .yes) :=
  outcomes check_b0e86174e2ee_25 e
example : tests check_b0e86174e2ee_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第二十一条（节选）　办理拐卖妇女、儿童案件以及解救被拐卖的妇女、儿童所需经费，各级人民政府应当予以保障。
应为事项正反记录核对
-/
def check_bf225a005086_21 : Rule :=
  ⟨"办理拐卖妇女、儿童案件以及解救被拐卖的妇女、儿童所需经费，各级人民政府", .duty, "予以保障"⟩
theorem rule_bf225a005086_21 (e : Evidence) :
    (review check_bf225a005086_21 e = present check_bf225a005086_21.mode ↔ eligible check_bf225a005086_21 e ∧
      e.confirms check_bf225a005086_21.conduct = .yes ∧ e.refutes check_bf225a005086_21.conduct = .no) ∧
    (review check_bf225a005086_21 e = absent check_bf225a005086_21.mode ↔ eligible check_bf225a005086_21 e ∧
      e.confirms check_bf225a005086_21.conduct = .no ∧ e.refutes check_bf225a005086_21.conduct = .yes) ∧
    (review check_bf225a005086_21 e = .conflict ↔ eligible check_bf225a005086_21 e ∧
      e.confirms check_bf225a005086_21.conduct = .yes ∧ e.refutes check_bf225a005086_21.conduct = .yes) :=
  outcomes check_bf225a005086_21 e
example : tests check_bf225a005086_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第十九条（节选）　户外广告设施临时空置的，应当予以装饰或者发布公益广告。
应为事项正反记录核对
-/
def check_48c03fe9e630_19 : Rule :=
  ⟨"户外广告设施临时空置的，", .duty, "予以装饰或者发布公益广告"⟩
theorem rule_48c03fe9e630_19 (e : Evidence) :
    (review check_48c03fe9e630_19 e = present check_48c03fe9e630_19.mode ↔ eligible check_48c03fe9e630_19 e ∧
      e.confirms check_48c03fe9e630_19.conduct = .yes ∧ e.refutes check_48c03fe9e630_19.conduct = .no) ∧
    (review check_48c03fe9e630_19 e = absent check_48c03fe9e630_19.mode ↔ eligible check_48c03fe9e630_19 e ∧
      e.confirms check_48c03fe9e630_19.conduct = .no ∧ e.refutes check_48c03fe9e630_19.conduct = .yes) ∧
    (review check_48c03fe9e630_19 e = .conflict ↔ eligible check_48c03fe9e630_19 e ∧
      e.confirms check_48c03fe9e630_19.conduct = .yes ∧ e.refutes check_48c03fe9e630_19.conduct = .yes) :=
  outcomes check_48c03fe9e630_19 e
example : tests check_48c03fe9e630_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第二十七条（节选）　投标人少于三个的，应当依法重新招标。
应为事项正反记录核对
-/
def check_52e643524797_27 : Rule :=
  ⟨"投标人少于三个的，", .duty, "依法重新招标"⟩
theorem rule_52e643524797_27 (e : Evidence) :
    (review check_52e643524797_27 e = present check_52e643524797_27.mode ↔ eligible check_52e643524797_27 e ∧
      e.confirms check_52e643524797_27.conduct = .yes ∧ e.refutes check_52e643524797_27.conduct = .no) ∧
    (review check_52e643524797_27 e = absent check_52e643524797_27.mode ↔ eligible check_52e643524797_27 e ∧
      e.confirms check_52e643524797_27.conduct = .no ∧ e.refutes check_52e643524797_27.conduct = .yes) ∧
    (review check_52e643524797_27 e = .conflict ↔ eligible check_52e643524797_27 e ∧
      e.confirms check_52e643524797_27.conduct = .yes ∧ e.refutes check_52e643524797_27.conduct = .yes) :=
  outcomes check_52e643524797_27 e
example : tests check_52e643524797_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第四十二条（节选）　评标委员会应当在开标后及时开展评标工作。
应为事项正反记录核对
-/
def check_52e643524797_42 : Rule :=
  ⟨"评标委员会", .duty, "在开标后及时开展评标工作"⟩
theorem rule_52e643524797_42 (e : Evidence) :
    (review check_52e643524797_42 e = present check_52e643524797_42.mode ↔ eligible check_52e643524797_42 e ∧
      e.confirms check_52e643524797_42.conduct = .yes ∧ e.refutes check_52e643524797_42.conduct = .no) ∧
    (review check_52e643524797_42 e = absent check_52e643524797_42.mode ↔ eligible check_52e643524797_42 e ∧
      e.confirms check_52e643524797_42.conduct = .no ∧ e.refutes check_52e643524797_42.conduct = .yes) ∧
    (review check_52e643524797_42 e = .conflict ↔ eligible check_52e643524797_42 e ∧
      e.confirms check_52e643524797_42.conduct = .yes ∧ e.refutes check_52e643524797_42.conduct = .yes) :=
  outcomes check_52e643524797_42 e
example : tests check_52e643524797_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第三十七条（节选）　市大数据发展部门应当按照国家数据产权登记制度，推进数据产权登记工作。
应为事项正反记录核对
-/
def check_99ba332f51f2_37 : Rule :=
  ⟨"市大数据发展部门", .duty, "按照国家数据产权登记制度，推进数据产权登记工作"⟩
theorem rule_99ba332f51f2_37 (e : Evidence) :
    (review check_99ba332f51f2_37 e = present check_99ba332f51f2_37.mode ↔ eligible check_99ba332f51f2_37 e ∧
      e.confirms check_99ba332f51f2_37.conduct = .yes ∧ e.refutes check_99ba332f51f2_37.conduct = .no) ∧
    (review check_99ba332f51f2_37 e = absent check_99ba332f51f2_37.mode ↔ eligible check_99ba332f51f2_37 e ∧
      e.confirms check_99ba332f51f2_37.conduct = .no ∧ e.refutes check_99ba332f51f2_37.conduct = .yes) ∧
    (review check_99ba332f51f2_37 e = .conflict ↔ eligible check_99ba332f51f2_37 e ∧
      e.confirms check_99ba332f51f2_37.conduct = .yes ∧ e.refutes check_99ba332f51f2_37.conduct = .yes) :=
  outcomes check_99ba332f51f2_37 e
example : tests check_99ba332f51f2_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第九条（节选）　公民和组织应当忠于祖国，自觉维护国家安全、尊严和荣誉，积极参与爱国主义教育实践活动，遵守国旗升挂、国徽悬挂、国歌奏唱等规定。
应为事项正反记录核对
-/
def check_5d1e7e210deb_9 : Rule :=
  ⟨"公民和组织", .duty, "忠于祖国，自觉维护国家安全、尊严和荣誉，积极参与爱国主义教育实践活动，遵守国旗升挂、国徽悬挂、国歌奏唱等规定"⟩
theorem rule_5d1e7e210deb_9 (e : Evidence) :
    (review check_5d1e7e210deb_9 e = present check_5d1e7e210deb_9.mode ↔ eligible check_5d1e7e210deb_9 e ∧
      e.confirms check_5d1e7e210deb_9.conduct = .yes ∧ e.refutes check_5d1e7e210deb_9.conduct = .no) ∧
    (review check_5d1e7e210deb_9 e = absent check_5d1e7e210deb_9.mode ↔ eligible check_5d1e7e210deb_9 e ∧
      e.confirms check_5d1e7e210deb_9.conduct = .no ∧ e.refutes check_5d1e7e210deb_9.conduct = .yes) ∧
    (review check_5d1e7e210deb_9 e = .conflict ↔ eligible check_5d1e7e210deb_9 e ∧
      e.confirms check_5d1e7e210deb_9.conduct = .yes ∧ e.refutes check_5d1e7e210deb_9.conduct = .yes) :=
  outcomes check_5d1e7e210deb_9 e
example : tests check_5d1e7e210deb_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第三十一条（节选）　家庭成员应当言行文明，把文明行为规范融入日常生活，养成文明行为习惯，培育、传承优良家风。
应为事项正反记录核对
-/
def check_5d1e7e210deb_31 : Rule :=
  ⟨"家庭成员", .duty, "言行文明，把文明行为规范融入日常生活，养成文明行为习惯，培育、传承优良家风"⟩
theorem rule_5d1e7e210deb_31 (e : Evidence) :
    (review check_5d1e7e210deb_31 e = present check_5d1e7e210deb_31.mode ↔ eligible check_5d1e7e210deb_31 e ∧
      e.confirms check_5d1e7e210deb_31.conduct = .yes ∧ e.refutes check_5d1e7e210deb_31.conduct = .no) ∧
    (review check_5d1e7e210deb_31 e = absent check_5d1e7e210deb_31.mode ↔ eligible check_5d1e7e210deb_31 e ∧
      e.confirms check_5d1e7e210deb_31.conduct = .no ∧ e.refutes check_5d1e7e210deb_31.conduct = .yes) ∧
    (review check_5d1e7e210deb_31 e = .conflict ↔ eligible check_5d1e7e210deb_31 e ∧
      e.confirms check_5d1e7e210deb_31.conduct = .yes ∧ e.refutes check_5d1e7e210deb_31.conduct = .yes) :=
  outcomes check_5d1e7e210deb_31 e
example : tests check_5d1e7e210deb_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第六十三条（节选）　旅行社、住宿、旅游交通以及高风险项目等经营者应当依法投保责任保险。
应为事项正反记录核对
-/
def check_f9de6045d20c_63 : Rule :=
  ⟨"旅行社、住宿、旅游交通以及高风险项目等经营者", .duty, "依法投保责任保险"⟩
theorem rule_f9de6045d20c_63 (e : Evidence) :
    (review check_f9de6045d20c_63 e = present check_f9de6045d20c_63.mode ↔ eligible check_f9de6045d20c_63 e ∧
      e.confirms check_f9de6045d20c_63.conduct = .yes ∧ e.refutes check_f9de6045d20c_63.conduct = .no) ∧
    (review check_f9de6045d20c_63 e = absent check_f9de6045d20c_63.mode ↔ eligible check_f9de6045d20c_63 e ∧
      e.confirms check_f9de6045d20c_63.conduct = .no ∧ e.refutes check_f9de6045d20c_63.conduct = .yes) ∧
    (review check_f9de6045d20c_63 e = .conflict ↔ eligible check_f9de6045d20c_63 e ∧
      e.confirms check_f9de6045d20c_63.conduct = .yes ∧ e.refutes check_f9de6045d20c_63.conduct = .yes) :=
  outcomes check_f9de6045d20c_63 e
example : tests check_f9de6045d20c_63 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第九条（节选）　父母或者其他监护人应当学习家庭教育知识，接受有关单位和组织提供的家庭教育指导，为未成年人的健康成长创造良好的家庭环境，以健康思想、良好行为和科学方法教育、影响未成年人。
应为事项正反记录核对
-/
def check_3319b6f498f7_9 : Rule :=
  ⟨"父母或者其他监护人", .duty, "学习家庭教育知识，接受有关单位和组织提供的家庭教育指导，为未成年人的健康成长创造良好的家庭环境，以健康思想、良好行为和科学方法教育、影响未成年人"⟩
theorem rule_3319b6f498f7_9 (e : Evidence) :
    (review check_3319b6f498f7_9 e = present check_3319b6f498f7_9.mode ↔ eligible check_3319b6f498f7_9 e ∧
      e.confirms check_3319b6f498f7_9.conduct = .yes ∧ e.refutes check_3319b6f498f7_9.conduct = .no) ∧
    (review check_3319b6f498f7_9 e = absent check_3319b6f498f7_9.mode ↔ eligible check_3319b6f498f7_9 e ∧
      e.confirms check_3319b6f498f7_9.conduct = .no ∧ e.refutes check_3319b6f498f7_9.conduct = .yes) ∧
    (review check_3319b6f498f7_9 e = .conflict ↔ eligible check_3319b6f498f7_9 e ∧
      e.confirms check_3319b6f498f7_9.conduct = .yes ∧ e.refutes check_3319b6f498f7_9.conduct = .yes) :=
  outcomes check_3319b6f498f7_9 e
example : tests check_3319b6f498f7_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第二十二条（节选）　一人同时被提名为两种以上职务的候选人，其高职务得票不能确定为候选人时，可以把高职务得票加到低职务得票中计算。
可选事项正反记录核对
-/
def check_8932e57a0540_22 : Rule :=
  ⟨"一人同时被提名为两种以上职务的候选人，其高职务得票不能确定为候选人时，", .choice, "把高职务得票加到低职务得票中计算"⟩
theorem rule_8932e57a0540_22 (e : Evidence) :
    (review check_8932e57a0540_22 e = present check_8932e57a0540_22.mode ↔ eligible check_8932e57a0540_22 e ∧
      e.confirms check_8932e57a0540_22.conduct = .yes ∧ e.refutes check_8932e57a0540_22.conduct = .no) ∧
    (review check_8932e57a0540_22 e = absent check_8932e57a0540_22.mode ↔ eligible check_8932e57a0540_22 e ∧
      e.confirms check_8932e57a0540_22.conduct = .no ∧ e.refutes check_8932e57a0540_22.conduct = .yes) ∧
    (review check_8932e57a0540_22 e = .conflict ↔ eligible check_8932e57a0540_22 e ∧
      e.confirms check_8932e57a0540_22.conduct = .yes ∧ e.refutes check_8932e57a0540_22.conduct = .yes) :=
  outcomes check_8932e57a0540_22 e
example : tests check_8932e57a0540_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第二十八条（节选）　投票前，村民选举委员会应当介绍写票方法和其他选举注意事项。
应为事项正反记录核对
-/
def check_8932e57a0540_28 : Rule :=
  ⟨"投票前，村民选举委员会", .duty, "介绍写票方法和其他选举注意事项"⟩
theorem rule_8932e57a0540_28 (e : Evidence) :
    (review check_8932e57a0540_28 e = present check_8932e57a0540_28.mode ↔ eligible check_8932e57a0540_28 e ∧
      e.confirms check_8932e57a0540_28.conduct = .yes ∧ e.refutes check_8932e57a0540_28.conduct = .no) ∧
    (review check_8932e57a0540_28 e = absent check_8932e57a0540_28.mode ↔ eligible check_8932e57a0540_28 e ∧
      e.confirms check_8932e57a0540_28.conduct = .no ∧ e.refutes check_8932e57a0540_28.conduct = .yes) ∧
    (review check_8932e57a0540_28 e = .conflict ↔ eligible check_8932e57a0540_28 e ∧
      e.confirms check_8932e57a0540_28.conduct = .yes ∧ e.refutes check_8932e57a0540_28.conduct = .yes) :=
  outcomes check_8932e57a0540_28 e
example : tests check_8932e57a0540_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第二十五条（节选）　社会团体、企业应当向社会承诺其发布的标准符合法律、法规、规章和强制性标准的要求，符合国家和本市有关产业政策规定，并对其合法性、真实性负责。
应为事项正反记录核对
-/
def check_3439c55e06f6_25 : Rule :=
  ⟨"社会团体、企业", .duty, "向社会承诺其发布的标准符合法律、法规、规章和强制性标准的要求，符合国家和本市有关产业政策规定，并对其合法性、真实性负责"⟩
theorem rule_3439c55e06f6_25 (e : Evidence) :
    (review check_3439c55e06f6_25 e = present check_3439c55e06f6_25.mode ↔ eligible check_3439c55e06f6_25 e ∧
      e.confirms check_3439c55e06f6_25.conduct = .yes ∧ e.refutes check_3439c55e06f6_25.conduct = .no) ∧
    (review check_3439c55e06f6_25 e = absent check_3439c55e06f6_25.mode ↔ eligible check_3439c55e06f6_25 e ∧
      e.confirms check_3439c55e06f6_25.conduct = .no ∧ e.refutes check_3439c55e06f6_25.conduct = .yes) ∧
    (review check_3439c55e06f6_25 e = .conflict ↔ eligible check_3439c55e06f6_25 e ∧
      e.confirms check_3439c55e06f6_25.conduct = .yes ∧ e.refutes check_3439c55e06f6_25.conduct = .yes) :=
  outcomes check_3439c55e06f6_25 e
example : tests check_3439c55e06f6_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第十条（节选）　中央政府直接投资、资本金注入或者以资金补助方式投资的运输机场工程初步设计，运输机场建设项目法人应当根据项目管理权限向民用航空管理部门、市交通主管部门提出申请，按照国家规定程序审批。
应为事项正反记录核对
-/
def check_aeaff8dfa986_10 : Rule :=
  ⟨"中央政府直接投资、资本金注入或者以资金补助方式投资的运输机场工程初步设计，运输机场建设项目法人", .duty, "根据项目管理权限向民用航空管理部门、市交通主管部门提出申请，按照国家规定程序审批"⟩
theorem rule_aeaff8dfa986_10 (e : Evidence) :
    (review check_aeaff8dfa986_10 e = present check_aeaff8dfa986_10.mode ↔ eligible check_aeaff8dfa986_10 e ∧
      e.confirms check_aeaff8dfa986_10.conduct = .yes ∧ e.refutes check_aeaff8dfa986_10.conduct = .no) ∧
    (review check_aeaff8dfa986_10 e = absent check_aeaff8dfa986_10.mode ↔ eligible check_aeaff8dfa986_10 e ∧
      e.confirms check_aeaff8dfa986_10.conduct = .no ∧ e.refutes check_aeaff8dfa986_10.conduct = .yes) ∧
    (review check_aeaff8dfa986_10 e = .conflict ↔ eligible check_aeaff8dfa986_10 e ∧
      e.confirms check_aeaff8dfa986_10.conduct = .yes ∧ e.refutes check_aeaff8dfa986_10.conduct = .yes) :=
  outcomes check_aeaff8dfa986_10 e
example : tests check_aeaff8dfa986_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第四条（节选）　专用水文测站和从事水文活动的其他单位，应当接受市水文机构的行业管理。
应为事项正反记录核对
-/
def check_0a720ed8e961_4 : Rule :=
  ⟨"专用水文测站和从事水文活动的其他单位，", .duty, "接受市水文机构的行业管理"⟩
theorem rule_0a720ed8e961_4 (e : Evidence) :
    (review check_0a720ed8e961_4 e = present check_0a720ed8e961_4.mode ↔ eligible check_0a720ed8e961_4 e ∧
      e.confirms check_0a720ed8e961_4.conduct = .yes ∧ e.refutes check_0a720ed8e961_4.conduct = .no) ∧
    (review check_0a720ed8e961_4 e = absent check_0a720ed8e961_4.mode ↔ eligible check_0a720ed8e961_4 e ∧
      e.confirms check_0a720ed8e961_4.conduct = .no ∧ e.refutes check_0a720ed8e961_4.conduct = .yes) ∧
    (review check_0a720ed8e961_4 e = .conflict ↔ eligible check_0a720ed8e961_4 e ∧
      e.confirms check_0a720ed8e961_4.conduct = .yes ∧ e.refutes check_0a720ed8e961_4.conduct = .yes) :=
  outcomes check_0a720ed8e961_4 e
example : tests check_0a720ed8e961_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第十一条（节选）　经营者应当在经营场所的显著位置标明其真实名称和标记。
应为事项正反记录核对
-/
def check_04601ef9c3f2_11 : Rule :=
  ⟨"经营者", .duty, "在经营场所的显著位置标明其真实名称和标记"⟩
theorem rule_04601ef9c3f2_11 (e : Evidence) :
    (review check_04601ef9c3f2_11 e = present check_04601ef9c3f2_11.mode ↔ eligible check_04601ef9c3f2_11 e ∧
      e.confirms check_04601ef9c3f2_11.conduct = .yes ∧ e.refutes check_04601ef9c3f2_11.conduct = .no) ∧
    (review check_04601ef9c3f2_11 e = absent check_04601ef9c3f2_11.mode ↔ eligible check_04601ef9c3f2_11 e ∧
      e.confirms check_04601ef9c3f2_11.conduct = .no ∧ e.refutes check_04601ef9c3f2_11.conduct = .yes) ∧
    (review check_04601ef9c3f2_11 e = .conflict ↔ eligible check_04601ef9c3f2_11 e ∧
      e.confirms check_04601ef9c3f2_11.conduct = .yes ∧ e.refutes check_04601ef9c3f2_11.conduct = .yes) :=
  outcomes check_04601ef9c3f2_11 e
example : tests check_04601ef9c3f2_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第二十七条（节选）　从事餐饮、旅店业的经营者，应当按照其标明或者与消费者约定的服务项目、规格、费用提供服务和收费。
应为事项正反记录核对
-/
def check_04601ef9c3f2_27 : Rule :=
  ⟨"从事餐饮、旅店业的经营者，", .duty, "按照其标明或者与消费者约定的服务项目、规格、费用提供服务和收费"⟩
theorem rule_04601ef9c3f2_27 (e : Evidence) :
    (review check_04601ef9c3f2_27 e = present check_04601ef9c3f2_27.mode ↔ eligible check_04601ef9c3f2_27 e ∧
      e.confirms check_04601ef9c3f2_27.conduct = .yes ∧ e.refutes check_04601ef9c3f2_27.conduct = .no) ∧
    (review check_04601ef9c3f2_27 e = absent check_04601ef9c3f2_27.mode ↔ eligible check_04601ef9c3f2_27 e ∧
      e.confirms check_04601ef9c3f2_27.conduct = .no ∧ e.refutes check_04601ef9c3f2_27.conduct = .yes) ∧
    (review check_04601ef9c3f2_27 e = .conflict ↔ eligible check_04601ef9c3f2_27 e ∧
      e.confirms check_04601ef9c3f2_27.conduct = .yes ∧ e.refutes check_04601ef9c3f2_27.conduct = .yes) :=
  outcomes check_04601ef9c3f2_27 e
example : tests check_04601ef9c3f2_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第二十条（节选）　港口经营人应当服从指挥。
应为事项正反记录核对
-/
def check_cc0e1a55e400_20 : Rule :=
  ⟨"港口经营人", .duty, "服从指挥"⟩
theorem rule_cc0e1a55e400_20 (e : Evidence) :
    (review check_cc0e1a55e400_20 e = present check_cc0e1a55e400_20.mode ↔ eligible check_cc0e1a55e400_20 e ∧
      e.confirms check_cc0e1a55e400_20.conduct = .yes ∧ e.refutes check_cc0e1a55e400_20.conduct = .no) ∧
    (review check_cc0e1a55e400_20 e = absent check_cc0e1a55e400_20.mode ↔ eligible check_cc0e1a55e400_20 e ∧
      e.confirms check_cc0e1a55e400_20.conduct = .no ∧ e.refutes check_cc0e1a55e400_20.conduct = .yes) ∧
    (review check_cc0e1a55e400_20 e = .conflict ↔ eligible check_cc0e1a55e400_20 e ∧
      e.confirms check_cc0e1a55e400_20.conduct = .yes ∧ e.refutes check_cc0e1a55e400_20.conduct = .yes) :=
  outcomes check_cc0e1a55e400_20 e
example : tests check_cc0e1a55e400_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第二十八条（节选）　对检举、协助查处烟草专卖违法案件的有功单位或个人应当给予奖励。
应为事项正反记录核对
-/
def check_a833291cc530_28 : Rule :=
  ⟨"对检举、协助查处烟草专卖违法案件的有功单位或个人", .duty, "给予奖励"⟩
theorem rule_a833291cc530_28 (e : Evidence) :
    (review check_a833291cc530_28 e = present check_a833291cc530_28.mode ↔ eligible check_a833291cc530_28 e ∧
      e.confirms check_a833291cc530_28.conduct = .yes ∧ e.refutes check_a833291cc530_28.conduct = .no) ∧
    (review check_a833291cc530_28 e = absent check_a833291cc530_28.mode ↔ eligible check_a833291cc530_28 e ∧
      e.confirms check_a833291cc530_28.conduct = .no ∧ e.refutes check_a833291cc530_28.conduct = .yes) ∧
    (review check_a833291cc530_28 e = .conflict ↔ eligible check_a833291cc530_28 e ∧
      e.confirms check_a833291cc530_28.conduct = .yes ∧ e.refutes check_a833291cc530_28.conduct = .yes) :=
  outcomes check_a833291cc530_28 e
example : tests check_a833291cc530_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第六十二条（节选）　行政管理部门不得委托物业服务企业实施行政管理事项。
禁止事项正反记录核对
-/
def check_53b44a05d5c7_62 : Rule :=
  ⟨"行政管理部门", .ban, "委托物业服务企业实施行政管理事项"⟩
theorem rule_53b44a05d5c7_62 (e : Evidence) :
    (review check_53b44a05d5c7_62 e = present check_53b44a05d5c7_62.mode ↔ eligible check_53b44a05d5c7_62 e ∧
      e.confirms check_53b44a05d5c7_62.conduct = .yes ∧ e.refutes check_53b44a05d5c7_62.conduct = .no) ∧
    (review check_53b44a05d5c7_62 e = absent check_53b44a05d5c7_62.mode ↔ eligible check_53b44a05d5c7_62 e ∧
      e.confirms check_53b44a05d5c7_62.conduct = .no ∧ e.refutes check_53b44a05d5c7_62.conduct = .yes) ∧
    (review check_53b44a05d5c7_62 e = .conflict ↔ eligible check_53b44a05d5c7_62 e ∧
      e.confirms check_53b44a05d5c7_62.conduct = .yes ∧ e.refutes check_53b44a05d5c7_62.conduct = .yes) :=
  outcomes check_53b44a05d5c7_62 e
example : tests check_53b44a05d5c7_62 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第十三条（节选）　按照法律规定或者当事人约定，由特种设备承租单位承担使用管理和维护保养义务的，出租单位应当向承租单位提供相关技术资料。
应为事项正反记录核对
-/
def check_27101f8a98b3_13 : Rule :=
  ⟨"按照法律规定或者当事人约定，由特种设备承租单位承担使用管理和维护保养义务的，出租单位", .duty, "向承租单位提供相关技术资料"⟩
theorem rule_27101f8a98b3_13 (e : Evidence) :
    (review check_27101f8a98b3_13 e = present check_27101f8a98b3_13.mode ↔ eligible check_27101f8a98b3_13 e ∧
      e.confirms check_27101f8a98b3_13.conduct = .yes ∧ e.refutes check_27101f8a98b3_13.conduct = .no) ∧
    (review check_27101f8a98b3_13 e = absent check_27101f8a98b3_13.mode ↔ eligible check_27101f8a98b3_13 e ∧
      e.confirms check_27101f8a98b3_13.conduct = .no ∧ e.refutes check_27101f8a98b3_13.conduct = .yes) ∧
    (review check_27101f8a98b3_13 e = .conflict ↔ eligible check_27101f8a98b3_13 e ∧
      e.confirms check_27101f8a98b3_13.conduct = .yes ∧ e.refutes check_27101f8a98b3_13.conduct = .yes) :=
  outcomes check_27101f8a98b3_13 e
example : tests check_27101f8a98b3_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第三十七条（节选）　电梯使用单位应当根据评估结论确定电梯继续使用或者进行改造、修理、报废，保障电梯安全运行。
应为事项正反记录核对
-/
def check_27101f8a98b3_37 : Rule :=
  ⟨"电梯使用单位", .duty, "根据评估结论确定电梯继续使用或者进行改造、修理、报废，保障电梯安全运行"⟩
theorem rule_27101f8a98b3_37 (e : Evidence) :
    (review check_27101f8a98b3_37 e = present check_27101f8a98b3_37.mode ↔ eligible check_27101f8a98b3_37 e ∧
      e.confirms check_27101f8a98b3_37.conduct = .yes ∧ e.refutes check_27101f8a98b3_37.conduct = .no) ∧
    (review check_27101f8a98b3_37 e = absent check_27101f8a98b3_37.mode ↔ eligible check_27101f8a98b3_37 e ∧
      e.confirms check_27101f8a98b3_37.conduct = .no ∧ e.refutes check_27101f8a98b3_37.conduct = .yes) ∧
    (review check_27101f8a98b3_37 e = .conflict ↔ eligible check_27101f8a98b3_37 e ∧
      e.confirms check_27101f8a98b3_37.conduct = .yes ∧ e.refutes check_27101f8a98b3_37.conduct = .yes) :=
  outcomes check_27101f8a98b3_37 e
example : tests check_27101f8a98b3_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第十六条（节选）　人民法院、人民检察院、行政复议机关、行政执法监督机构应当运用司法建议书、检察建议书、行政复议意见书、行政执法监督文书等形式，对在平安建设、执法办案以及其他矛盾纠纷化解工作中发现的问题，向有关单位、组织提出建议，预防和减少矛盾纠纷的产生。
应为事项正反记录核对
-/
def check_1200e13e8daf_16 : Rule :=
  ⟨"人民法院、人民检察院、行政复议机关、行政执法监督机构", .duty, "运用司法建议书、检察建议书、行政复议意见书、行政执法监督文书等形式，对在平安建设、执法办案以及其他矛盾纠纷化解工作中发现的问题，向有关单位、组织提出建议，预防和减少矛盾纠纷的产生"⟩
theorem rule_1200e13e8daf_16 (e : Evidence) :
    (review check_1200e13e8daf_16 e = present check_1200e13e8daf_16.mode ↔ eligible check_1200e13e8daf_16 e ∧
      e.confirms check_1200e13e8daf_16.conduct = .yes ∧ e.refutes check_1200e13e8daf_16.conduct = .no) ∧
    (review check_1200e13e8daf_16 e = absent check_1200e13e8daf_16.mode ↔ eligible check_1200e13e8daf_16 e ∧
      e.confirms check_1200e13e8daf_16.conduct = .no ∧ e.refutes check_1200e13e8daf_16.conduct = .yes) ∧
    (review check_1200e13e8daf_16 e = .conflict ↔ eligible check_1200e13e8daf_16 e ∧
      e.confirms check_1200e13e8daf_16.conduct = .yes ∧ e.refutes check_1200e13e8daf_16.conduct = .yes) :=
  outcomes check_1200e13e8daf_16 e
example : tests check_1200e13e8daf_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第七条（节选）　向企业收取行政事业性费用应当以法律、行政法规、国务院有关规定、国务院财政部门与计划部门共同发布的规章或规定，以及地方性法规、政府规章或者市人民政府的规定为依据。
应为事项正反记录核对
-/
def check_e2af3ded93f5_7 : Rule :=
  ⟨"向企业收取行政事业性费用", .duty, "以法律、行政法规、国务院有关规定、国务院财政部门与计划部门共同发布的规章或规定，以及地方性法规、政府规章或者市人民政府的规定为依据"⟩
theorem rule_e2af3ded93f5_7 (e : Evidence) :
    (review check_e2af3ded93f5_7 e = present check_e2af3ded93f5_7.mode ↔ eligible check_e2af3ded93f5_7 e ∧
      e.confirms check_e2af3ded93f5_7.conduct = .yes ∧ e.refutes check_e2af3ded93f5_7.conduct = .no) ∧
    (review check_e2af3ded93f5_7 e = absent check_e2af3ded93f5_7.mode ↔ eligible check_e2af3ded93f5_7 e ∧
      e.confirms check_e2af3ded93f5_7.conduct = .no ∧ e.refutes check_e2af3ded93f5_7.conduct = .yes) ∧
    (review check_e2af3ded93f5_7 e = .conflict ↔ eligible check_e2af3ded93f5_7 e ∧
      e.confirms check_e2af3ded93f5_7.conduct = .yes ∧ e.refutes check_e2af3ded93f5_7.conduct = .yes) :=
  outcomes check_e2af3ded93f5_7 e
example : tests check_e2af3ded93f5_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第十四条（节选）　人力资源和社会保障行政部门应当会同有关部门和单位，加强对城镇劳动者科技知识培训的管理指导和统筹协调，组织开展多种形式的在职培训、就业培训、创业培训等。
应为事项正反记录核对
-/
def check_2d5068a3b091_14 : Rule :=
  ⟨"人力资源和社会保障行政部门", .duty, "会同有关部门和单位，加强对城镇劳动者科技知识培训的管理指导和统筹协调，组织开展多种形式的在职培训、就业培训、创业培训等"⟩
theorem rule_2d5068a3b091_14 (e : Evidence) :
    (review check_2d5068a3b091_14 e = present check_2d5068a3b091_14.mode ↔ eligible check_2d5068a3b091_14 e ∧
      e.confirms check_2d5068a3b091_14.conduct = .yes ∧ e.refutes check_2d5068a3b091_14.conduct = .no) ∧
    (review check_2d5068a3b091_14 e = absent check_2d5068a3b091_14.mode ↔ eligible check_2d5068a3b091_14 e ∧
      e.confirms check_2d5068a3b091_14.conduct = .no ∧ e.refutes check_2d5068a3b091_14.conduct = .yes) ∧
    (review check_2d5068a3b091_14 e = .conflict ↔ eligible check_2d5068a3b091_14 e ∧
      e.confirms check_2d5068a3b091_14.conduct = .yes ∧ e.refutes check_2d5068a3b091_14.conduct = .yes) :=
  outcomes check_2d5068a3b091_14 e
example : tests check_2d5068a3b091_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第六十三条（节选）　重大科技基础设施、重大科技工程等建设项目应当纳入国土空间规划和公共投资计划。
应为事项正反记录核对
-/
def check_5d8cb914bc4c_63 : Rule :=
  ⟨"重大科技基础设施、重大科技工程等建设项目", .duty, "纳入国土空间规划和公共投资计划"⟩
theorem rule_5d8cb914bc4c_63 (e : Evidence) :
    (review check_5d8cb914bc4c_63 e = present check_5d8cb914bc4c_63.mode ↔ eligible check_5d8cb914bc4c_63 e ∧
      e.confirms check_5d8cb914bc4c_63.conduct = .yes ∧ e.refutes check_5d8cb914bc4c_63.conduct = .no) ∧
    (review check_5d8cb914bc4c_63 e = absent check_5d8cb914bc4c_63.mode ↔ eligible check_5d8cb914bc4c_63 e ∧
      e.confirms check_5d8cb914bc4c_63.conduct = .no ∧ e.refutes check_5d8cb914bc4c_63.conduct = .yes) ∧
    (review check_5d8cb914bc4c_63 e = .conflict ↔ eligible check_5d8cb914bc4c_63 e ∧
      e.confirms check_5d8cb914bc4c_63.conduct = .yes ∧ e.refutes check_5d8cb914bc4c_63.conduct = .yes) :=
  outcomes check_5d8cb914bc4c_63 e
example : tests check_5d8cb914bc4c_63 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第十三条（节选）　有关部门应当依法及时受理和处理。
应为事项正反记录核对
-/
def check_460a103c8bc2_13 : Rule :=
  ⟨"有关部门", .duty, "依法及时受理和处理"⟩
theorem rule_460a103c8bc2_13 (e : Evidence) :
    (review check_460a103c8bc2_13 e = present check_460a103c8bc2_13.mode ↔ eligible check_460a103c8bc2_13 e ∧
      e.confirms check_460a103c8bc2_13.conduct = .yes ∧ e.refutes check_460a103c8bc2_13.conduct = .no) ∧
    (review check_460a103c8bc2_13 e = absent check_460a103c8bc2_13.mode ↔ eligible check_460a103c8bc2_13 e ∧
      e.confirms check_460a103c8bc2_13.conduct = .no ∧ e.refutes check_460a103c8bc2_13.conduct = .yes) ∧
    (review check_460a103c8bc2_13 e = .conflict ↔ eligible check_460a103c8bc2_13 e ∧
      e.confirms check_460a103c8bc2_13.conduct = .yes ∧ e.refutes check_460a103c8bc2_13.conduct = .yes) :=
  outcomes check_460a103c8bc2_13 e
example : tests check_460a103c8bc2_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第十七条（节选）　在通航水域上建设桥梁等建筑物，建设单位应当按照国家有关规定和技术要求设置航标等设施，采取必要的通航安全保障措施，承担相应建设费用。
应为事项正反记录核对
-/
def check_01b1d183b832_17 : Rule :=
  ⟨"在通航水域上建设桥梁等建筑物，建设单位", .duty, "按照国家有关规定和技术要求设置航标等设施，采取必要的通航安全保障措施，承担相应建设费用"⟩
theorem rule_01b1d183b832_17 (e : Evidence) :
    (review check_01b1d183b832_17 e = present check_01b1d183b832_17.mode ↔ eligible check_01b1d183b832_17 e ∧
      e.confirms check_01b1d183b832_17.conduct = .yes ∧ e.refutes check_01b1d183b832_17.conduct = .no) ∧
    (review check_01b1d183b832_17 e = absent check_01b1d183b832_17.mode ↔ eligible check_01b1d183b832_17 e ∧
      e.confirms check_01b1d183b832_17.conduct = .no ∧ e.refutes check_01b1d183b832_17.conduct = .yes) ∧
    (review check_01b1d183b832_17 e = .conflict ↔ eligible check_01b1d183b832_17 e ∧
      e.confirms check_01b1d183b832_17.conduct = .yes ∧ e.refutes check_01b1d183b832_17.conduct = .yes) :=
  outcomes check_01b1d183b832_17 e
example : tests check_01b1d183b832_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第二十五条（节选）　在通航河流上建设永久性拦河闸坝，建设单位应当按照航道发展规划技术等级建设通航建筑物，承担建设及运行维护费用。
应为事项正反记录核对
-/
def check_01b1d183b832_25 : Rule :=
  ⟨"在通航河流上建设永久性拦河闸坝，建设单位", .duty, "按照航道发展规划技术等级建设通航建筑物，承担建设及运行维护费用"⟩
theorem rule_01b1d183b832_25 (e : Evidence) :
    (review check_01b1d183b832_25 e = present check_01b1d183b832_25.mode ↔ eligible check_01b1d183b832_25 e ∧
      e.confirms check_01b1d183b832_25.conduct = .yes ∧ e.refutes check_01b1d183b832_25.conduct = .no) ∧
    (review check_01b1d183b832_25 e = absent check_01b1d183b832_25.mode ↔ eligible check_01b1d183b832_25 e ∧
      e.confirms check_01b1d183b832_25.conduct = .no ∧ e.refutes check_01b1d183b832_25.conduct = .yes) ∧
    (review check_01b1d183b832_25 e = .conflict ↔ eligible check_01b1d183b832_25 e ∧
      e.confirms check_01b1d183b832_25.conduct = .yes ∧ e.refutes check_01b1d183b832_25.conduct = .yes) :=
  outcomes check_01b1d183b832_25 e
example : tests check_01b1d183b832_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第二条（节选）　在本市行政区域内从事蚕种选育、生产、冷藏、供应、使用、管理等活动的单位和个人，必须遵守本条例。
应为事项正反记录核对
-/
def check_bc4b0a915e8e_2 : Rule :=
  ⟨"在本市行政区域内从事蚕种选育、生产、冷藏、供应、使用、管理等活动的单位和个人，", .duty, "遵守本条例"⟩
theorem rule_bc4b0a915e8e_2 (e : Evidence) :
    (review check_bc4b0a915e8e_2 e = present check_bc4b0a915e8e_2.mode ↔ eligible check_bc4b0a915e8e_2 e ∧
      e.confirms check_bc4b0a915e8e_2.conduct = .yes ∧ e.refutes check_bc4b0a915e8e_2.conduct = .no) ∧
    (review check_bc4b0a915e8e_2 e = absent check_bc4b0a915e8e_2.mode ↔ eligible check_bc4b0a915e8e_2 e ∧
      e.confirms check_bc4b0a915e8e_2.conduct = .no ∧ e.refutes check_bc4b0a915e8e_2.conduct = .yes) ∧
    (review check_bc4b0a915e8e_2 e = .conflict ↔ eligible check_bc4b0a915e8e_2 e ∧
      e.confirms check_bc4b0a915e8e_2.conduct = .yes ∧ e.refutes check_bc4b0a915e8e_2.conduct = .yes) :=
  outcomes check_bc4b0a915e8e_2 e
example : tests check_bc4b0a915e8e_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第十六条（节选）　制定机关应当对制定规范性文件的必要性、可行性等进行研究，对规范性文件拟明确的主要制度以及与其他有关规范性文件的协调性等进行论证。
应为事项正反记录核对
-/
def check_4b078fa4f571_16 : Rule :=
  ⟨"制定机关", .duty, "对制定规范性文件的必要性、可行性等进行研究，对规范性文件拟明确的主要制度以及与其他有关规范性文件的协调性等进行论证"⟩
theorem rule_4b078fa4f571_16 (e : Evidence) :
    (review check_4b078fa4f571_16 e = present check_4b078fa4f571_16.mode ↔ eligible check_4b078fa4f571_16 e ∧
      e.confirms check_4b078fa4f571_16.conduct = .yes ∧ e.refutes check_4b078fa4f571_16.conduct = .no) ∧
    (review check_4b078fa4f571_16 e = absent check_4b078fa4f571_16.mode ↔ eligible check_4b078fa4f571_16 e ∧
      e.confirms check_4b078fa4f571_16.conduct = .no ∧ e.refutes check_4b078fa4f571_16.conduct = .yes) ∧
    (review check_4b078fa4f571_16 e = .conflict ↔ eligible check_4b078fa4f571_16 e ∧
      e.confirms check_4b078fa4f571_16.conduct = .yes ∧ e.refutes check_4b078fa4f571_16.conduct = .yes) :=
  outcomes check_4b078fa4f571_16 e
example : tests check_4b078fa4f571_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第三十三条（节选）　承办计量器具新产品定型鉴定和样机试验以及进行检定和计量监督检查的单位及其人员，应当保守申请者和受检者的商业秘密。
应为事项正反记录核对
-/
def check_450c84cac489_33 : Rule :=
  ⟨"承办计量器具新产品定型鉴定和样机试验以及进行检定和计量监督检查的单位及其人员，", .duty, "保守申请者和受检者的商业秘密"⟩
theorem rule_450c84cac489_33 (e : Evidence) :
    (review check_450c84cac489_33 e = present check_450c84cac489_33.mode ↔ eligible check_450c84cac489_33 e ∧
      e.confirms check_450c84cac489_33.conduct = .yes ∧ e.refutes check_450c84cac489_33.conduct = .no) ∧
    (review check_450c84cac489_33 e = absent check_450c84cac489_33.mode ↔ eligible check_450c84cac489_33 e ∧
      e.confirms check_450c84cac489_33.conduct = .no ∧ e.refutes check_450c84cac489_33.conduct = .yes) ∧
    (review check_450c84cac489_33 e = .conflict ↔ eligible check_450c84cac489_33 e ∧
      e.confirms check_450c84cac489_33.conduct = .yes ∧ e.refutes check_450c84cac489_33.conduct = .yes) :=
  outcomes check_450c84cac489_33 e
example : tests check_450c84cac489_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第十四条（节选）　巡游出租汽车实行特许经营，车辆经营权无偿、有期限使用，经营者不得出租或者擅自转让。
禁止事项正反记录核对
-/
def check_054a00526d21_14 : Rule :=
  ⟨"巡游出租汽车实行特许经营，车辆经营权无偿、有期限使用，经营者", .ban, "出租或者擅自转让"⟩
theorem rule_054a00526d21_14 (e : Evidence) :
    (review check_054a00526d21_14 e = present check_054a00526d21_14.mode ↔ eligible check_054a00526d21_14 e ∧
      e.confirms check_054a00526d21_14.conduct = .yes ∧ e.refutes check_054a00526d21_14.conduct = .no) ∧
    (review check_054a00526d21_14 e = absent check_054a00526d21_14.mode ↔ eligible check_054a00526d21_14 e ∧
      e.confirms check_054a00526d21_14.conduct = .no ∧ e.refutes check_054a00526d21_14.conduct = .yes) ∧
    (review check_054a00526d21_14 e = .conflict ↔ eligible check_054a00526d21_14 e ∧
      e.confirms check_054a00526d21_14.conduct = .yes ∧ e.refutes check_054a00526d21_14.conduct = .yes) :=
  outcomes check_054a00526d21_14 e
example : tests check_054a00526d21_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市遗体和人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5741e5d5a
原文节选
第二十一条（节选）　遗体接受单位应当尊重并妥善保存捐献人的遗体，严格遵照捐献人生前的意愿使用遗体。
应为事项正反记录核对
-/
def check_68808a260b78_21 : Rule :=
  ⟨"遗体接受单位", .duty, "尊重并妥善保存捐献人的遗体，严格遵照捐献人生前的意愿使用遗体"⟩
theorem rule_68808a260b78_21 (e : Evidence) :
    (review check_68808a260b78_21 e = present check_68808a260b78_21.mode ↔ eligible check_68808a260b78_21 e ∧
      e.confirms check_68808a260b78_21.conduct = .yes ∧ e.refutes check_68808a260b78_21.conduct = .no) ∧
    (review check_68808a260b78_21 e = absent check_68808a260b78_21.mode ↔ eligible check_68808a260b78_21 e ∧
      e.confirms check_68808a260b78_21.conduct = .no ∧ e.refutes check_68808a260b78_21.conduct = .yes) ∧
    (review check_68808a260b78_21 e = .conflict ↔ eligible check_68808a260b78_21 e ∧
      e.confirms check_68808a260b78_21.conduct = .yes ∧ e.refutes check_68808a260b78_21.conduct = .yes) :=
  outcomes check_68808a260b78_21 e
example : tests check_68808a260b78_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第二十三条（节选）　政府应当在三个月内，将研究处理情况向本级人大常委会提出书面报告。
应为事项正反记录核对
-/
def check_cba3fcc5f6a4_23 : Rule :=
  ⟨"政府", .duty, "在三个月内，将研究处理情况向本级人大常委会提出书面报告"⟩
theorem rule_cba3fcc5f6a4_23 (e : Evidence) :
    (review check_cba3fcc5f6a4_23 e = present check_cba3fcc5f6a4_23.mode ↔ eligible check_cba3fcc5f6a4_23 e ∧
      e.confirms check_cba3fcc5f6a4_23.conduct = .yes ∧ e.refutes check_cba3fcc5f6a4_23.conduct = .no) ∧
    (review check_cba3fcc5f6a4_23 e = absent check_cba3fcc5f6a4_23.mode ↔ eligible check_cba3fcc5f6a4_23 e ∧
      e.confirms check_cba3fcc5f6a4_23.conduct = .no ∧ e.refutes check_cba3fcc5f6a4_23.conduct = .yes) ∧
    (review check_cba3fcc5f6a4_23 e = .conflict ↔ eligible check_cba3fcc5f6a4_23 e ∧
      e.confirms check_cba3fcc5f6a4_23.conduct = .yes ∧ e.refutes check_cba3fcc5f6a4_23.conduct = .yes) :=
  outcomes check_cba3fcc5f6a4_23 e
example : tests check_cba3fcc5f6a4_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
