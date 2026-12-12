import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第二十七条（节选）　三清山管委会应当逐步改善风景名胜区内的交通、服务设施和游览条件，
办理程度核对
-/
def check_ecad950d4b36_27 : Rule := ⟨"三清山管委会", .quality, "逐步", "改善风景名胜区内的交通、服务设施和游览条件"⟩
theorem rule_ecad950d4b36_27 (e : Evidence) :
    review check_ecad950d4b36_27 e = .met ↔ fulfilled check_ecad950d4b36_27 e :=
  met_iff check_ecad950d4b36_27 e
example : tests check_ecad950d4b36_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第五条（节选）　井冈山市人民政府及其所属部门和井冈山风景名胜区范围内的乡镇人民政府、街道办事处以及其他有关单位，应当依法配合、支持井冈山管理局对井冈山风景名胜区的保护、利用和管理工作。
行动合法性核对
-/
def check_764ab554921e_5 : Rule := ⟨"井冈山市人民政府及其所属部门和井冈山风景名胜区范围内的乡镇人民政府、街道办事处以及其他有关单位，", .lawful, "依法", "配合、支持井冈山管理局对井冈山风景名胜区的保护、利用和管理工作"⟩
theorem rule_764ab554921e_5 (e : Evidence) :
    review check_764ab554921e_5 e = .met ↔ fulfilled check_764ab554921e_5 e :=
  met_iff check_764ab554921e_5 e
example : tests check_764ab554921e_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第二十九条（节选）　井冈山市人民政府价格主管部门应当依法加强对井冈山风景名胜区内商品和服务价格的审核和监督管理，
行动合法性核对
-/
def check_764ab554921e_29 : Rule := ⟨"井冈山市人民政府价格主管部门", .lawful, "依法", "加强对井冈山风景名胜区内商品和服务价格的审核和监督管理"⟩
theorem rule_764ab554921e_29 (e : Evidence) :
    review check_764ab554921e_29 e = .met ↔ fulfilled check_764ab554921e_29 e :=
  met_iff check_764ab554921e_29 e
example : tests check_764ab554921e_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa60c153b76
原文节选
第五条（节选）　常委会组成人员应当切实履行宪法和法律赋予的职责，
办理程度核对
-/
def check_5ba45952ac7b_5 : Rule := ⟨"常委会组成人员", .quality, "切实", "履行宪法和法律赋予的职责"⟩
theorem rule_5ba45952ac7b_5 (e : Evidence) :
    review check_5ba45952ac7b_5 e = .met ↔ fulfilled check_5ba45952ac7b_5 e :=
  met_iff check_5ba45952ac7b_5 e
example : tests check_5ba45952ac7b_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa60c153b76
原文节选
第十五条（节选）　专门委员会的常委会组成人员，应当积极参加专门委员会的工作，
办理程度核对
-/
def check_5ba45952ac7b_15 : Rule := ⟨"专门委员会的常委会组成人员，", .quality, "积极", "参加专门委员会的工作"⟩
theorem rule_5ba45952ac7b_15 (e : Evidence) :
    review check_5ba45952ac7b_15 e = .met ↔ fulfilled check_5ba45952ac7b_15 e :=
  met_iff check_5ba45952ac7b_15 e
example : tests check_5ba45952ac7b_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第六条（节选）　本省行政区域内的社会团体、企业事业单位应当依法履行各自的军人抚恤优待责任和义务。
行动合法性核对
-/
def check_4fc0fa2ae057_6 : Rule := ⟨"本省行政区域内的社会团体、企业事业单位", .lawful, "依法", "履行各自的军人抚恤优待责任和义务"⟩
theorem rule_4fc0fa2ae057_6 (e : Evidence) :
    review check_4fc0fa2ae057_6 e = .met ↔ fulfilled check_4fc0fa2ae057_6 e :=
  met_iff check_4fc0fa2ae057_6 e
example : tests check_4fc0fa2ae057_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第三十四条（节选）　各地设立的农业机械化技术学校，应当按照规定纳入国家成人教育管理体系。
行动与明示依据核对
-/
def check_da1a1e9ed21e_34 : Rule := ⟨"各地设立的农业机械化技术学校，", .reference, "按照规定", "纳入国家成人教育管理体系"⟩
theorem rule_da1a1e9ed21e_34 (e : Evidence) :
    review check_da1a1e9ed21e_34 e = .met ↔ fulfilled check_da1a1e9ed21e_34 e :=
  met_iff check_da1a1e9ed21e_34 e
example : tests check_da1a1e9ed21e_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第三十九条（节选）　自然资源主管部门对农民专业合作社兴办农产品加工企业用地，在符合土地利用总体规划前提下，应当优先安排用地计划，
行动优先性核对
-/
def check_b3e0c991adfe_39 : Rule := ⟨"自然资源主管部门对农民专业合作社兴办农产品加工企业用地，在符合土地利用总体规划前提下，", .priority, "优先", "安排用地计划"⟩
theorem rule_b3e0c991adfe_39 (e : Evidence) :
    review check_b3e0c991adfe_39 e = .met ↔ fulfilled check_b3e0c991adfe_39 e :=
  met_iff check_b3e0c991adfe_39 e
example : tests check_b3e0c991adfe_39 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第五条（节选）　各级妇联应当依法参与监督。
行动合法性核对
-/
def check_03cd4416a7de_5 : Rule := ⟨"各级妇联", .lawful, "依法", "参与监督"⟩
theorem rule_03cd4416a7de_5 (e : Evidence) :
    review check_03cd4416a7de_5 e = .met ↔ fulfilled check_03cd4416a7de_5 e :=
  met_iff check_03cd4416a7de_5 e
example : tests check_03cd4416a7de_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第四条（节选）　起草涉及经营者经济活动的地方性法规、政府规章、规范性文件以及具体政策措施，行政机关和法律、法规授权的具有管理公共事务职能的组织等起草单位应当依法开展公平竞争审查，
行动合法性核对
-/
def check_d7b7cc1a341d_4 : Rule := ⟨"起草涉及经营者经济活动的地方性法规、政府规章、规范性文件以及具体政策措施，行政机关和法律、法规授权的具有管理公共事务职能的组织等起草单位", .lawful, "依法", "开展公平竞争审查"⟩
theorem rule_d7b7cc1a341d_4 (e : Evidence) :
    review check_d7b7cc1a341d_4 e = .met ↔ fulfilled check_d7b7cc1a341d_4 e :=
  met_iff check_d7b7cc1a341d_4 e
example : tests check_d7b7cc1a341d_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第四十五条（节选）　建设工程勘测、设计单位应当按照城乡规划和规划条件进行勘测、设计。
行动与明示依据核对
-/
def check_e1b3cf9d3cad_45 : Rule := ⟨"建设工程勘测、设计单位", .reference, "按照城乡规划和规划条件", "进行勘测、设计"⟩
theorem rule_e1b3cf9d3cad_45 (e : Evidence) :
    review check_e1b3cf9d3cad_45 e = .met ↔ fulfilled check_e1b3cf9d3cad_45 e :=
  met_iff check_e1b3cf9d3cad_45 e
example : tests check_e1b3cf9d3cad_45 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第三条（节选）　房地产开发必须严格执行城市规划，
办理程度核对
-/
def check_8f8537c30b88_3 : Rule := ⟨"房地产开发", .quality, "严格", "执行城市规划"⟩
theorem rule_8f8537c30b88_3 (e : Evidence) :
    review check_8f8537c30b88_3 e = .met ↔ fulfilled check_8f8537c30b88_3 e :=
  met_iff check_8f8537c30b88_3 e
example : tests check_8f8537c30b88_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第六条（节选）　编制房地产开发中长期发展规划，应当合理确定居住小区和工业区的布局、规模、配套标准及建设进度。
办理程度核对
-/
def check_8f8537c30b88_6 : Rule := ⟨"编制房地产开发中长期发展规划，", .quality, "合理", "确定居住小区和工业区的布局、规模、配套标准及建设进度"⟩
theorem rule_8f8537c30b88_6 (e : Evidence) :
    review check_8f8537c30b88_6 e = .met ↔ fulfilled check_8f8537c30b88_6 e :=
  met_iff check_8f8537c30b88_6 e
example : tests check_8f8537c30b88_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第三十八条（节选）　已建成的港口、码头应当逐步实施岸基供电设施改造。
办理程度核对
-/
def check_22c0a992b1de_38 : Rule := ⟨"已建成的港口、码头", .quality, "逐步", "实施岸基供电设施改造"⟩
theorem rule_22c0a992b1de_38 (e : Evidence) :
    review check_22c0a992b1de_38 e = .met ↔ fulfilled check_22c0a992b1de_38 e :=
  met_iff check_22c0a992b1de_38 e
example : tests check_22c0a992b1de_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第五十七条（节选）　新建、改建、扩建向大气排放污染物的建设项目，应当依法进行环境影响评价。
行动合法性核对
-/
def check_22c0a992b1de_57 : Rule := ⟨"新建、改建、扩建向大气排放污染物的建设项目，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_22c0a992b1de_57 (e : Evidence) :
    review check_22c0a992b1de_57 e = .met ↔ fulfilled check_22c0a992b1de_57 e :=
  met_iff check_22c0a992b1de_57 e
example : tests check_22c0a992b1de_57 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第四十三条（节选）　发生学生人身伤害事故，当事人应当依法承担责任和给予损害赔偿。
行动合法性核对
-/
def check_16bc05201aec_43 : Rule := ⟨"发生学生人身伤害事故，当事人", .lawful, "依法", "承担责任和给予损害赔偿"⟩
theorem rule_16bc05201aec_43 (e : Evidence) :
    review check_16bc05201aec_43 e = .met ↔ fulfilled check_16bc05201aec_43 e :=
  met_iff check_16bc05201aec_43 e
example : tests check_16bc05201aec_43 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第二十条（节选）　大型宗教活动举办地的乡、镇人民政府和县级以上人民政府有关部门应当依据各自职责实施必要的管理，
行动与明示依据核对
-/
def check_6d7e5fd787dc_20 : Rule := ⟨"大型宗教活动举办地的乡、镇人民政府和县级以上人民政府有关部门", .reference, "依据各自职责", "实施必要的管理"⟩
theorem rule_6d7e5fd787dc_20 (e : Evidence) :
    review check_6d7e5fd787dc_20 e = .met ↔ fulfilled check_6d7e5fd787dc_20 e :=
  met_iff check_6d7e5fd787dc_20 e
example : tests check_6d7e5fd787dc_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a506900884
原文节选
第四条（节选）　居民委员会的设立、撤销、规模调整，应当充分尊重当地居民的意愿，
办理程度核对
-/
def check_cd1eb8dfc463_4 : Rule := ⟨"居民委员会的设立、撤销、规模调整，", .quality, "充分", "尊重当地居民的意愿"⟩
theorem rule_cd1eb8dfc463_4 (e : Evidence) :
    review check_cd1eb8dfc463_4 e = .met ↔ fulfilled check_cd1eb8dfc463_4 e :=
  met_iff check_cd1eb8dfc463_4 e
example : tests check_cd1eb8dfc463_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第十五条（节选）　国家机关、群团组织、企业事业单位、基层群众性自治组织和其他组织应当依法保障妇女享有与男子平等的人身和人格权益。
行动合法性核对
-/
def check_59500a935225_15 : Rule := ⟨"国家机关、群团组织、企业事业单位、基层群众性自治组织和其他组织", .lawful, "依法", "保障妇女享有与男子平等的人身和人格权益"⟩
theorem rule_59500a935225_15 (e : Evidence) :
    review check_59500a935225_15 e = .met ↔ fulfilled check_59500a935225_15 e :=
  met_iff check_59500a935225_15 e
example : tests check_59500a935225_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第三十四条（节选）　由政府财政拨给工会使用的基本建设费、离退休费和财政专项补贴等费用的使用情况，应当依法接受监督。
行动合法性核对
-/
def check_3d0fd4af6e80_34 : Rule := ⟨"由政府财政拨给工会使用的基本建设费、离退休费和财政专项补贴等费用的使用情况，", .lawful, "依法", "接受监督"⟩
theorem rule_3d0fd4af6e80_34 (e : Evidence) :
    review check_3d0fd4af6e80_34 e = .met ↔ fulfilled check_3d0fd4af6e80_34 e :=
  met_iff check_3d0fd4af6e80_34 e
example : tests check_3d0fd4af6e80_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第十一条（节选）　用人单位及归侨、侨眷职工应当依法参加当地社会保险，
行动合法性核对
-/
def check_4fac66943432_11 : Rule := ⟨"用人单位及归侨、侨眷职工", .lawful, "依法", "参加当地社会保险"⟩
theorem rule_4fac66943432_11 (e : Evidence) :
    review check_4fac66943432_11 e = .met ↔ fulfilled check_4fac66943432_11 e :=
  met_iff check_4fac66943432_11 e
example : tests check_4fac66943432_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第二十五条（节选）　受托人应当按照委托协议的要求履行义务，
行动与明示依据核对
-/
def check_db8c38cd5f79_25 : Rule := ⟨"受托人", .reference, "按照委托协议的要求", "履行义务"⟩
theorem rule_db8c38cd5f79_25 (e : Evidence) :
    review check_db8c38cd5f79_25 e = .met ↔ fulfilled check_db8c38cd5f79_25 e :=
  met_iff check_db8c38cd5f79_25 e
example : tests check_db8c38cd5f79_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第五条（节选）　医疗、保健机构应当依法开展婚前卫生指导、婚前卫生咨询和婚前医学检查。
行动合法性核对
-/
def check_930992925cd6_5 : Rule := ⟨"医疗、保健机构", .lawful, "依法", "开展婚前卫生指导、婚前卫生咨询和婚前医学检查"⟩
theorem rule_930992925cd6_5 (e : Evidence) :
    review check_930992925cd6_5 e = .met ↔ fulfilled check_930992925cd6_5 e :=
  met_iff check_930992925cd6_5 e
example : tests check_930992925cd6_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第二十五条（节选）　文化、广播、电视、新闻等部门应当积极宣传《红十字会法》和本办法，
办理程度核对
-/
def check_161d08e058a3_25 : Rule := ⟨"文化、广播、电视、新闻等部门", .quality, "积极", "宣传《红十字会法》和本办法"⟩
theorem rule_161d08e058a3_25 (e : Evidence) :
    review check_161d08e058a3_25 e = .met ↔ fulfilled check_161d08e058a3_25 e :=
  met_iff check_161d08e058a3_25 e
example : tests check_161d08e058a3_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第二十六条（节选）　在农村进行危旧房屋改造时，对符合条件的老年人，应当优先安排改造。
行动优先性核对
-/
def check_a0a3e8b3a550_26 : Rule := ⟨"在农村进行危旧房屋改造时，对符合条件的老年人，", .priority, "优先", "安排改造"⟩
theorem rule_a0a3e8b3a550_26 (e : Evidence) :
    review check_a0a3e8b3a550_26 e = .met ↔ fulfilled check_a0a3e8b3a550_26 e :=
  met_iff check_a0a3e8b3a550_26 e
example : tests check_a0a3e8b3a550_26 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第二十八条（节选）　县级以上人民政府应当优先发展公共交通、轨道交通，
行动优先性核对
-/
def check_c18e0e5a40f5_28 : Rule := ⟨"县级以上人民政府", .priority, "优先", "发展公共交通、轨道交通"⟩
theorem rule_c18e0e5a40f5_28 (e : Evidence) :
    review check_c18e0e5a40f5_28 e = .met ↔ fulfilled check_c18e0e5a40f5_28 e :=
  met_iff check_c18e0e5a40f5_28 e
example : tests check_c18e0e5a40f5_28 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第二十七条（节选）　城市主要道路的人行道、行人过街设施应当按照国家有关无障碍设施工程建设标准设置盲道。
行动与明示依据核对
-/
def check_618dfc6ecd17_27 : Rule := ⟨"城市主要道路的人行道、行人过街设施", .reference, "按照国家有关无障碍设施工程建设标准", "设置盲道"⟩
theorem rule_618dfc6ecd17_27 (e : Evidence) :
    review check_618dfc6ecd17_27 e = .met ↔ fulfilled check_618dfc6ecd17_27 e :=
  met_iff check_618dfc6ecd17_27 e
example : tests check_618dfc6ecd17_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第三十三条（节选）　公共停车场应当优先设置残疾人专用停车泊位。
行动优先性核对
-/
def check_618dfc6ecd17_33 : Rule := ⟨"公共停车场", .priority, "优先", "设置残疾人专用停车泊位"⟩
theorem rule_618dfc6ecd17_33 (e : Evidence) :
    review check_618dfc6ecd17_33 e = .met ↔ fulfilled check_618dfc6ecd17_33 e :=
  met_iff check_618dfc6ecd17_33 e
example : tests check_618dfc6ecd17_33 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第二十一条（节选）　按照防洪规划进行河道整治、培修加固堤防需要永久占用的土地、工程管理用地，应当依法办理土地划拨手续，
行动合法性核对
-/
def check_b5d1a5ca8b9e_21 : Rule := ⟨"按照防洪规划进行河道整治、培修加固堤防需要永久占用的土地、工程管理用地，", .lawful, "依法", "办理土地划拨手续"⟩
theorem rule_b5d1a5ca8b9e_21 (e : Evidence) :
    review check_b5d1a5ca8b9e_21 e = .met ↔ fulfilled check_b5d1a5ca8b9e_21 e :=
  met_iff check_b5d1a5ca8b9e_21 e
example : tests check_b5d1a5ca8b9e_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第十五条（节选）　父母应当依法履行监护责任；
行动合法性核对
-/
def check_54b4d3be4eb1_15 : Rule := ⟨"父母", .lawful, "依法", "履行监护责任"⟩
theorem rule_54b4d3be4eb1_15 (e : Evidence) :
    review check_54b4d3be4eb1_15 e = .met ↔ fulfilled check_54b4d3be4eb1_15 e :=
  met_iff check_54b4d3be4eb1_15 e
example : tests check_54b4d3be4eb1_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第十七条（节选）　担任未成年人监护人的其他组织，应当依法履行监护责任，
行动合法性核对
-/
def check_54b4d3be4eb1_17 : Rule := ⟨"担任未成年人监护人的其他组织，", .lawful, "依法", "履行监护责任"⟩
theorem rule_54b4d3be4eb1_17 (e : Evidence) :
    review check_54b4d3be4eb1_17 e = .met ↔ fulfilled check_54b4d3be4eb1_17 e :=
  met_iff check_54b4d3be4eb1_17 e
example : tests check_54b4d3be4eb1_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第六条（节选）　各级人民政府及其有关部门在流动人口管理中，处理涉及少数民族的问题时，应当严格执行有关法律、法规和民族政策规定，
办理程度核对
-/
def check_6cb481994a2c_6 : Rule := ⟨"各级人民政府及其有关部门在流动人口管理中，处理涉及少数民族的问题时，", .quality, "严格", "执行有关法律、法规和民族政策规定"⟩
theorem rule_6cb481994a2c_6 (e : Evidence) :
    review check_6cb481994a2c_6 e = .met ↔ fulfilled check_6cb481994a2c_6 e :=
  met_iff check_6cb481994a2c_6 e
example : tests check_6cb481994a2c_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第二十四条（节选）　县级以上人民政府及其卫生行政主管部门在安排卫生事业费等专项经费时，应当优先考虑民族乡、民族村，
行动优先性核对
-/
def check_6cb481994a2c_24 : Rule := ⟨"县级以上人民政府及其卫生行政主管部门在安排卫生事业费等专项经费时，", .priority, "优先", "考虑民族乡、民族村"⟩
theorem rule_6cb481994a2c_24 (e : Evidence) :
    review check_6cb481994a2c_24 e = .met ↔ fulfilled check_6cb481994a2c_24 e :=
  met_iff check_6cb481994a2c_24 e
example : tests check_6cb481994a2c_24 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第二十六条（节选）　清真食品(含清真饮食、副食)经营者应当严格执行国务院《城市民族工作条例》的有关规定。
办理程度核对
-/
def check_6cb481994a2c_26 : Rule := ⟨"清真食品(含清真饮食、副食)经营者", .quality, "严格", "执行国务院《城市民族工作条例》的有关规定"⟩
theorem rule_6cb481994a2c_26 (e : Evidence) :
    review check_6cb481994a2c_26 e = .met ↔ fulfilled check_6cb481994a2c_26 e :=
  met_iff check_6cb481994a2c_26 e
example : tests check_6cb481994a2c_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第六条（节选）　在风景区内开发旅游项目的，应当依法保护历史文化和自然环境，
行动合法性核对
-/
def check_7ccb75805a56_6 : Rule := ⟨"在风景区内开发旅游项目的，", .lawful, "依法", "保护历史文化和自然环境"⟩
theorem rule_7ccb75805a56_6 (e : Evidence) :
    review check_7ccb75805a56_6 e = .met ↔ fulfilled check_7ccb75805a56_6 e :=
  met_iff check_7ccb75805a56_6 e
example : tests check_7ccb75805a56_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第二十四条（节选）　牯岭地区应当严格控制人口迁入；
办理程度核对
-/
def check_7ccb75805a56_24 : Rule := ⟨"牯岭地区", .quality, "严格", "控制人口迁入"⟩
theorem rule_7ccb75805a56_24 (e : Evidence) :
    review check_7ccb75805a56_24 e = .met ↔ fulfilled check_7ccb75805a56_24 e :=
  met_iff check_7ccb75805a56_24 e
example : tests check_7ccb75805a56_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第十九条（节选）　应征公民体格检查、政治考核工作实行岗位责任制，参加体格检查和政治考核工作人员必须严格执行国家和本省有关规定和标准，
办理程度核对
-/
def check_b1f4b07838ae_19 : Rule := ⟨"应征公民体格检查、政治考核工作实行岗位责任制，参加体格检查和政治考核工作人员", .quality, "严格", "执行国家和本省有关规定和标准"⟩
theorem rule_b1f4b07838ae_19 (e : Evidence) :
    review check_b1f4b07838ae_19 e = .met ↔ fulfilled check_b1f4b07838ae_19 e :=
  met_iff check_b1f4b07838ae_19 e
example : tests check_b1f4b07838ae_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第三十四条（节选）　志愿服务发展基金使用和管理应当依法接受有关部门和社会监督。
行动合法性核对
-/
def check_d543a621503f_34 : Rule := ⟨"志愿服务发展基金使用和管理", .lawful, "依法", "接受有关部门和社会监督"⟩
theorem rule_d543a621503f_34 (e : Evidence) :
    review check_d543a621503f_34 e = .met ↔ fulfilled check_d543a621503f_34 e :=
  met_iff check_d543a621503f_34 e
example : tests check_d543a621503f_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第三十九条（节选）　志愿服务信息系统管理者和运营者应当按照规定管理志愿者、志愿服务组织和志愿服务对象的信息，
行动与明示依据核对
-/
def check_d543a621503f_39 : Rule := ⟨"志愿服务信息系统管理者和运营者", .reference, "按照规定", "管理志愿者、志愿服务组织和志愿服务对象的信息"⟩
theorem rule_d543a621503f_39 (e : Evidence) :
    review check_d543a621503f_39 e = .met ↔ fulfilled check_d543a621503f_39 e :=
  met_iff check_d543a621503f_39 e
example : tests check_d543a621503f_39 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第十七条（节选）　编制旅游专项规划和建设旅游项目，应当依法进行环境影响评价。
行动合法性核对
-/
def check_d2e73a7c2a80_17 : Rule := ⟨"编制旅游专项规划和建设旅游项目，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_d2e73a7c2a80_17 (e : Evidence) :
    review check_d2e73a7c2a80_17 e = .met ↔ fulfilled check_d2e73a7c2a80_17 e :=
  met_iff check_d2e73a7c2a80_17 e
example : tests check_d2e73a7c2a80_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第十四条（节选）　城市主干路、主要商业区等无障碍需求比较集中的区域的人行道，应当按照标准设置盲道，
行动与明示依据核对
-/
def check_5a223fca4f85_14 : Rule := ⟨"城市主干路、主要商业区等无障碍需求比较集中的区域的人行道，", .reference, "按照标准", "设置盲道"⟩
theorem rule_5a223fca4f85_14 (e : Evidence) :
    review check_5a223fca4f85_14 e = .met ↔ fulfilled check_5a223fca4f85_14 e :=
  met_iff check_5a223fca4f85_14 e
example : tests check_5a223fca4f85_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第三十六条（节选）　残疾人联合会应当根据工作职责组织开展无障碍设施、产品使用培训活动，
行动与明示依据核对
-/
def check_5a223fca4f85_36 : Rule := ⟨"残疾人联合会", .reference, "根据工作职责", "组织开展无障碍设施、产品使用培训活动"⟩
theorem rule_5a223fca4f85_36 (e : Evidence) :
    review check_5a223fca4f85_36 e = .met ↔ fulfilled check_5a223fca4f85_36 e :=
  met_iff check_5a223fca4f85_36 e
example : tests check_5a223fca4f85_36 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第二十六条（节选）　企业应当按照标准组织生产经营活动，
行动与明示依据核对
-/
def check_21da0d8f9015_26 : Rule := ⟨"企业", .reference, "按照标准", "组织生产经营活动"⟩
theorem rule_21da0d8f9015_26 (e : Evidence) :
    review check_21da0d8f9015_26 e = .met ↔ fulfilled check_21da0d8f9015_26 e :=
  met_iff check_21da0d8f9015_26 e
example : tests check_21da0d8f9015_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第十九条（节选）　城市规划和建设应当合理利用大气自然扩散气象条件，
办理程度核对
-/
def check_0e237a72c83b_19 : Rule := ⟨"城市规划和建设", .quality, "合理", "利用大气自然扩散气象条件"⟩
theorem rule_0e237a72c83b_19 (e : Evidence) :
    review check_0e237a72c83b_19 e = .met ↔ fulfilled check_0e237a72c83b_19 e :=
  met_iff check_0e237a72c83b_19 e
example : tests check_0e237a72c83b_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省水利工程条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9ab32ba0965
原文节选
第八条（节选）　水利工程建设项目应当依法实行项目法人责任制、招标投标制、工程监理制和工程质量终身责任制。
行动合法性核对
-/
def check_1719c6a94816_8 : Rule := ⟨"水利工程建设项目", .lawful, "依法", "实行项目法人责任制、招标投标制、工程监理制和工程质量终身责任制"⟩
theorem rule_1719c6a94816_8 (e : Evidence) :
    review check_1719c6a94816_8 e = .met ↔ fulfilled check_1719c6a94816_8 e :=
  met_iff check_1719c6a94816_8 e
example : tests check_1719c6a94816_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第十七条（节选）　通航河流上具有发电功能枢纽的建设单位，应当按照规定维护保养通航建筑物，
行动与明示依据核对
-/
def check_44737141bb83_17 : Rule := ⟨"通航河流上具有发电功能枢纽的建设单位，", .reference, "按照规定", "维护保养通航建筑物"⟩
theorem rule_44737141bb83_17 (e : Evidence) :
    review check_44737141bb83_17 e = .met ↔ fulfilled check_44737141bb83_17 e :=
  met_iff check_44737141bb83_17 e
example : tests check_44737141bb83_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第十五条（节选）　工程建设项目涉及多项测绘服务的，县级以上人民政府及其自然资源、住房和城乡建设、人防等部门应当按照国家和省有关规定优化整合测绘事项，
行动与明示依据核对
-/
def check_7233263cad29_15 : Rule := ⟨"工程建设项目涉及多项测绘服务的，县级以上人民政府及其自然资源、住房和城乡建设、人防等部门", .reference, "按照国家和省有关规定", "优化整合测绘事项"⟩
theorem rule_7233263cad29_15 (e : Evidence) :
    review check_7233263cad29_15 e = .met ↔ fulfilled check_7233263cad29_15 e :=
  met_iff check_7233263cad29_15 e
example : tests check_7233263cad29_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第十二条（节选）　城市管理、市场监督管理等部门应当依法协助、支持献血公益宣传活动和献血公益广告设置。
行动合法性核对
-/
def check_4cf6228e3d8f_12 : Rule := ⟨"城市管理、市场监督管理等部门", .lawful, "依法", "协助、支持献血公益宣传活动和献血公益广告设置"⟩
theorem rule_4cf6228e3d8f_12 (e : Evidence) :
    review check_4cf6228e3d8f_12 e = .met ↔ fulfilled check_4cf6228e3d8f_12 e :=
  met_iff check_4cf6228e3d8f_12 e
example : tests check_4cf6228e3d8f_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第二十五条（节选）　移动通信基站应当依法履行环境影响登记表备案手续，
行动合法性核对
-/
def check_e12f1ac97a7b_25 : Rule := ⟨"移动通信基站", .lawful, "依法", "履行环境影响登记表备案手续"⟩
theorem rule_e12f1ac97a7b_25 (e : Evidence) :
    review check_e12f1ac97a7b_25 e = .met ↔ fulfilled check_e12f1ac97a7b_25 e :=
  met_iff check_e12f1ac97a7b_25 e
example : tests check_e12f1ac97a7b_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第六条（节选）　机关、团体、企业事业单位、新闻媒体等应当按照各自职责加强法治宣传教育，
行动与明示依据核对
-/
def check_0c592052d1b8_6 : Rule := ⟨"机关、团体、企业事业单位、新闻媒体等", .reference, "按照各自职责", "加强法治宣传教育"⟩
theorem rule_0c592052d1b8_6 (e : Evidence) :
    review check_0c592052d1b8_6 e = .met ↔ fulfilled check_0c592052d1b8_6 e :=
  met_iff check_0c592052d1b8_6 e
example : tests check_0c592052d1b8_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8a1eb249c
原文节选
第二十二条（节选）　科普场馆应当充分发挥科普教育功能，
办理程度核对
-/
def check_3e9b7ef3c1a1_22 : Rule := ⟨"科普场馆", .quality, "充分", "发挥科普教育功能"⟩
theorem rule_3e9b7ef3c1a1_22 (e : Evidence) :
    review check_3e9b7ef3c1a1_22 e = .met ↔ fulfilled check_3e9b7ef3c1a1_22 e :=
  met_iff check_3e9b7ef3c1a1_22 e
example : tests check_3e9b7ef3c1a1_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第二十九条（节选）　有关银行和其他金融机构应当依法协助税务机关查询纳税人的金融账户、存款信息和涉嫌税收违法案件人员的存款信息，
行动合法性核对
-/
def check_10edd4804f41_29 : Rule := ⟨"有关银行和其他金融机构", .lawful, "依法", "协助税务机关查询纳税人的金融账户、存款信息和涉嫌税收违法案件人员的存款信息"⟩
theorem rule_10edd4804f41_29 (e : Evidence) :
    review check_10edd4804f41_29 e = .met ↔ fulfilled check_10edd4804f41_29 e :=
  met_iff check_10edd4804f41_29 e
example : tests check_10edd4804f41_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第四十六条（节选）　税务机关和有关部门、单位应当主动接受企业事业单位、社会组织、个人和新闻媒体对税费保障工作的监督。
办理程度核对
-/
def check_10edd4804f41_46 : Rule := ⟨"税务机关和有关部门、单位", .quality, "主动", "接受企业事业单位、社会组织、个人和新闻媒体对税费保障工作的监督"⟩
theorem rule_10edd4804f41_46 (e : Evidence) :
    review check_10edd4804f41_46 e = .met ↔ fulfilled check_10edd4804f41_46 e :=
  met_iff check_10edd4804f41_46 e
example : tests check_10edd4804f41_46 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第二十条（节选）　省人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_797d3d25c0f4_20 : Rule := ⟨"省人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_797d3d25c0f4_20 (e : Evidence) :
    review check_797d3d25c0f4_20 e = .met ↔ fulfilled check_797d3d25c0f4_20 e :=
  met_iff check_797d3d25c0f4_20 e
example : tests check_797d3d25c0f4_20 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第三十六条（节选）　股份合作企业所获得的利润应当依法交纳所得税。
行动合法性核对
-/
def check_05dc7d1961b0_36 : Rule := ⟨"股份合作企业所获得的利润", .lawful, "依法", "交纳所得税"⟩
theorem rule_05dc7d1961b0_36 (e : Evidence) :
    review check_05dc7d1961b0_36 e = .met ↔ fulfilled check_05dc7d1961b0_36 e :=
  met_iff check_05dc7d1961b0_36 e
example : tests check_05dc7d1961b0_36 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第十二条（节选）　排放废物单位对其排放的废物应当积极进行综合利用，
办理程度核对
-/
def check_2df9c29578e6_12 : Rule := ⟨"排放废物单位对其排放的废物", .quality, "积极", "进行综合利用"⟩
theorem rule_2df9c29578e6_12 (e : Evidence) :
    review check_2df9c29578e6_12 e = .met ↔ fulfilled check_2df9c29578e6_12 e :=
  met_iff check_2df9c29578e6_12 e
example : tests check_2df9c29578e6_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第二十条（节选）　省红十字会应当严格执行救助基金的信息公开制度，
办理程度核对
-/
def check_81daaf1c6ef2_20 : Rule := ⟨"省红十字会", .quality, "严格", "执行救助基金的信息公开制度"⟩
theorem rule_81daaf1c6ef2_20 (e : Evidence) :
    review check_81daaf1c6ef2_20 e = .met ↔ fulfilled check_81daaf1c6ef2_20 e :=
  met_iff check_81daaf1c6ef2_20 e
example : tests check_81daaf1c6ef2_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第二十二条（节选）　各级人民政府制定城乡规划应当充分考虑地震地质构造环境。
办理程度核对
-/
def check_ee0c0e3e8790_22 : Rule := ⟨"各级人民政府制定城乡规划", .quality, "充分", "考虑地震地质构造环境"⟩
theorem rule_ee0c0e3e8790_22 (e : Evidence) :
    review check_ee0c0e3e8790_22 e = .met ↔ fulfilled check_ee0c0e3e8790_22 e :=
  met_iff check_ee0c0e3e8790_22 e
example : tests check_ee0c0e3e8790_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文节选
第十三条（节选）　非道路移动机械使用人应当按照规定执行应急措施。
行动与明示依据核对
-/
def check_272ee52d9bcb_13 : Rule := ⟨"非道路移动机械使用人", .reference, "按照规定", "执行应急措施"⟩
theorem rule_272ee52d9bcb_13 (e : Evidence) :
    review check_272ee52d9bcb_13 e = .met ↔ fulfilled check_272ee52d9bcb_13 e :=
  met_iff check_272ee52d9bcb_13 e
example : tests check_272ee52d9bcb_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第三十一条（节选）　龙虎山和龟峰风景名胜区内应当逐步使用环保型车船。
办理程度核对
-/
def check_f49e4e0b1b01_31 : Rule := ⟨"龙虎山和龟峰风景名胜区内", .quality, "逐步", "使用环保型车船"⟩
theorem rule_f49e4e0b1b01_31 (e : Evidence) :
    review check_f49e4e0b1b01_31 e = .met ↔ fulfilled check_f49e4e0b1b01_31 e :=
  met_iff check_f49e4e0b1b01_31 e
example : tests check_f49e4e0b1b01_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第三十三条（节选）　依托风景名胜资源在龙虎山和龟峰风景名胜区内从事经营活动的单位和个人，应当依法缴纳风景名胜资源有偿使用费。
行动合法性核对
-/
def check_f49e4e0b1b01_33 : Rule := ⟨"依托风景名胜资源在龙虎山和龟峰风景名胜区内从事经营活动的单位和个人，", .lawful, "依法", "缴纳风景名胜资源有偿使用费"⟩
theorem rule_f49e4e0b1b01_33 (e : Evidence) :
    review check_f49e4e0b1b01_33 e = .met ↔ fulfilled check_f49e4e0b1b01_33 e :=
  met_iff check_f49e4e0b1b01_33 e
example : tests check_f49e4e0b1b01_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第十五条（节选）　在鄱阳湖生态经济区内应当逐步建立绿色国民经济核算考评机制，
办理程度核对
-/
def check_ec50cc93b5b7_15 : Rule := ⟨"在鄱阳湖生态经济区内", .quality, "逐步", "建立绿色国民经济核算考评机制"⟩
theorem rule_ec50cc93b5b7_15 (e : Evidence) :
    review check_ec50cc93b5b7_15 e = .met ↔ fulfilled check_ec50cc93b5b7_15 e :=
  met_iff check_ec50cc93b5b7_15 e
example : tests check_ec50cc93b5b7_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第二十三条（节选）　在鄱阳湖从事港口、码头作业等活动的单位和个人，应当依法配备防治污染的设备、设施，
行动合法性核对
-/
def check_ec50cc93b5b7_23 : Rule := ⟨"在鄱阳湖从事港口、码头作业等活动的单位和个人，", .lawful, "依法", "配备防治污染的设备、设施"⟩
theorem rule_ec50cc93b5b7_23 (e : Evidence) :
    review check_ec50cc93b5b7_23 e = .met ↔ fulfilled check_ec50cc93b5b7_23 e :=
  met_iff check_ec50cc93b5b7_23 e
example : tests check_ec50cc93b5b7_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
