import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第四条（节选）　沿海经济带发展应当转变经济发展方式，遵循科学规划、合理布局，统筹兼顾、良性互动，发挥优势、集约发展，保护环境、可持续发展的原则。
应为事项正反记录核对
-/
def check_0021bdbda01c_4 : Rule :=
  ⟨"沿海经济带发展", .duty, "转变经济发展方式，遵循科学规划、合理布局，统筹兼顾、良性互动，发挥优势、集约发展，保护环境、可持续发展的原则"⟩
theorem rule_0021bdbda01c_4 (e : Evidence) :
    (review check_0021bdbda01c_4 e = present check_0021bdbda01c_4.mode ↔ eligible check_0021bdbda01c_4 e ∧
      e.confirms check_0021bdbda01c_4.conduct = .yes ∧ e.refutes check_0021bdbda01c_4.conduct = .no) ∧
    (review check_0021bdbda01c_4 e = absent check_0021bdbda01c_4.mode ↔ eligible check_0021bdbda01c_4 e ∧
      e.confirms check_0021bdbda01c_4.conduct = .no ∧ e.refutes check_0021bdbda01c_4.conduct = .yes) ∧
    (review check_0021bdbda01c_4 e = .conflict ↔ eligible check_0021bdbda01c_4 e ∧
      e.confirms check_0021bdbda01c_4.conduct = .yes ∧ e.refutes check_0021bdbda01c_4.conduct = .yes) :=
  outcomes check_0021bdbda01c_4 e
example : tests check_0021bdbda01c_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第十四条（节选）　省人民政府和沿海经济带的各市人民政府及其有关部门安排的交通、建设、科技、水利、农业、林业等建设资金应当重点支持沿海经济带或者重点区域。
应为事项正反记录核对
-/
def check_0021bdbda01c_14 : Rule :=
  ⟨"省人民政府和沿海经济带的各市人民政府及其有关部门安排的交通、建设、科技、水利、农业、林业等建设资金", .duty, "重点支持沿海经济带或者重点区域"⟩
theorem rule_0021bdbda01c_14 (e : Evidence) :
    (review check_0021bdbda01c_14 e = present check_0021bdbda01c_14.mode ↔ eligible check_0021bdbda01c_14 e ∧
      e.confirms check_0021bdbda01c_14.conduct = .yes ∧ e.refutes check_0021bdbda01c_14.conduct = .no) ∧
    (review check_0021bdbda01c_14 e = absent check_0021bdbda01c_14.mode ↔ eligible check_0021bdbda01c_14 e ∧
      e.confirms check_0021bdbda01c_14.conduct = .no ∧ e.refutes check_0021bdbda01c_14.conduct = .yes) ∧
    (review check_0021bdbda01c_14 e = .conflict ↔ eligible check_0021bdbda01c_14 e ∧
      e.confirms check_0021bdbda01c_14.conduct = .yes ∧ e.refutes check_0021bdbda01c_14.conduct = .yes) :=
  outcomes check_0021bdbda01c_14 e
example : tests check_0021bdbda01c_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
原文节选
第八条（节选）　省人民政府应当对获得中国专利奖和省专利奖的单位或者个人给予一次性奖励。
应为事项正反记录核对
-/
def check_c68baed0e66b_8 : Rule :=
  ⟨"省人民政府", .duty, "对获得中国专利奖和省专利奖的单位或者个人给予一次性奖励"⟩
theorem rule_c68baed0e66b_8 (e : Evidence) :
    (review check_c68baed0e66b_8 e = present check_c68baed0e66b_8.mode ↔ eligible check_c68baed0e66b_8 e ∧
      e.confirms check_c68baed0e66b_8.conduct = .yes ∧ e.refutes check_c68baed0e66b_8.conduct = .no) ∧
    (review check_c68baed0e66b_8 e = absent check_c68baed0e66b_8.mode ↔ eligible check_c68baed0e66b_8 e ∧
      e.confirms check_c68baed0e66b_8.conduct = .no ∧ e.refutes check_c68baed0e66b_8.conduct = .yes) ∧
    (review check_c68baed0e66b_8 e = .conflict ↔ eligible check_c68baed0e66b_8 e ∧
      e.confirms check_c68baed0e66b_8.conduct = .yes ∧ e.refutes check_c68baed0e66b_8.conduct = .yes) :=
  outcomes check_c68baed0e66b_8 e
example : tests check_c68baed0e66b_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第四条（节选）　立法应当坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化辽宁实践提供法治保障。
应为事项正反记录核对
-/
def check_98337048664b_4 : Rule :=
  ⟨"立法", .duty, "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化辽宁实践提供法治保障"⟩
theorem rule_98337048664b_4 (e : Evidence) :
    (review check_98337048664b_4 e = present check_98337048664b_4.mode ↔ eligible check_98337048664b_4 e ∧
      e.confirms check_98337048664b_4.conduct = .yes ∧ e.refutes check_98337048664b_4.conduct = .no) ∧
    (review check_98337048664b_4 e = absent check_98337048664b_4.mode ↔ eligible check_98337048664b_4 e ∧
      e.confirms check_98337048664b_4.conduct = .no ∧ e.refutes check_98337048664b_4.conduct = .yes) ∧
    (review check_98337048664b_4 e = .conflict ↔ eligible check_98337048664b_4 e ∧
      e.confirms check_98337048664b_4.conduct = .yes ∧ e.refutes check_98337048664b_4.conduct = .yes) :=
  outcomes check_98337048664b_4 e
example : tests check_98337048664b_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第七条（节选）　立法应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_98337048664b_7 : Rule :=
  ⟨"立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_98337048664b_7 (e : Evidence) :
    (review check_98337048664b_7 e = present check_98337048664b_7.mode ↔ eligible check_98337048664b_7 e ∧
      e.confirms check_98337048664b_7.conduct = .yes ∧ e.refutes check_98337048664b_7.conduct = .no) ∧
    (review check_98337048664b_7 e = absent check_98337048664b_7.mode ↔ eligible check_98337048664b_7 e ∧
      e.confirms check_98337048664b_7.conduct = .no ∧ e.refutes check_98337048664b_7.conduct = .yes) ∧
    (review check_98337048664b_7 e = .conflict ↔ eligible check_98337048664b_7 e ∧
      e.confirms check_98337048664b_7.conduct = .yes ∧ e.refutes check_98337048664b_7.conduct = .yes) :=
  outcomes check_98337048664b_7 e
example : tests check_98337048664b_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第九条（节选）　立法应当和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在治理体系和治理能力现代化中的重要作用。
应为事项正反记录核对
-/
def check_98337048664b_9 : Rule :=
  ⟨"立法", .duty, "和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在治理体系和治理能力现代化中的重要作用"⟩
theorem rule_98337048664b_9 (e : Evidence) :
    (review check_98337048664b_9 e = present check_98337048664b_9.mode ↔ eligible check_98337048664b_9 e ∧
      e.confirms check_98337048664b_9.conduct = .yes ∧ e.refutes check_98337048664b_9.conduct = .no) ∧
    (review check_98337048664b_9 e = absent check_98337048664b_9.mode ↔ eligible check_98337048664b_9 e ∧
      e.confirms check_98337048664b_9.conduct = .no ∧ e.refutes check_98337048664b_9.conduct = .yes) ∧
    (review check_98337048664b_9 e = .conflict ↔ eligible check_98337048664b_9 e ∧
      e.confirms check_98337048664b_9.conduct = .yes ∧ e.refutes check_98337048664b_9.conduct = .yes) :=
  outcomes check_98337048664b_9 e
example : tests check_98337048664b_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第九十三条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_98337048664b_93 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_98337048664b_93 (e : Evidence) :
    (review check_98337048664b_93 e = present check_98337048664b_93.mode ↔ eligible check_98337048664b_93 e ∧
      e.confirms check_98337048664b_93.conduct = .yes ∧ e.refutes check_98337048664b_93.conduct = .no) ∧
    (review check_98337048664b_93 e = absent check_98337048664b_93.mode ↔ eligible check_98337048664b_93 e ∧
      e.confirms check_98337048664b_93.conduct = .no ∧ e.refutes check_98337048664b_93.conduct = .yes) ∧
    (review check_98337048664b_93 e = .conflict ↔ eligible check_98337048664b_93 e ∧
      e.confirms check_98337048664b_93.conduct = .yes ∧ e.refutes check_98337048664b_93.conduct = .yes) :=
  outcomes check_98337048664b_93 e
example : tests check_98337048664b_93 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第十条（节选）　提请机关应当将任免案及其说明在会议举行十五个工作日前提交常务委员会。
应为事项正反记录核对
-/
def check_8b1f4985a375_10 : Rule :=
  ⟨"提请机关", .duty, "将任免案及其说明在会议举行十五个工作日前提交常务委员会"⟩
theorem rule_8b1f4985a375_10 (e : Evidence) :
    (review check_8b1f4985a375_10 e = present check_8b1f4985a375_10.mode ↔ eligible check_8b1f4985a375_10 e ∧
      e.confirms check_8b1f4985a375_10.conduct = .yes ∧ e.refutes check_8b1f4985a375_10.conduct = .no) ∧
    (review check_8b1f4985a375_10 e = absent check_8b1f4985a375_10.mode ↔ eligible check_8b1f4985a375_10 e ∧
      e.confirms check_8b1f4985a375_10.conduct = .no ∧ e.refutes check_8b1f4985a375_10.conduct = .yes) ∧
    (review check_8b1f4985a375_10 e = .conflict ↔ eligible check_8b1f4985a375_10 e ∧
      e.confirms check_8b1f4985a375_10.conduct = .yes ∧ e.refutes check_8b1f4985a375_10.conduct = .yes) :=
  outcomes check_8b1f4985a375_10 e
example : tests check_8b1f4985a375_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第五十四条（节选）　各代表团审议议案和有关报告的时候，有关部门应当派负责人员到会，听取意见，回答代表提出的询问。
应为事项正反记录核对
-/
def check_43e1d2b81e64_54 : Rule :=
  ⟨"各代表团审议议案和有关报告的时候，有关部门", .duty, "派负责人员到会，听取意见，回答代表提出的询问"⟩
theorem rule_43e1d2b81e64_54 (e : Evidence) :
    (review check_43e1d2b81e64_54 e = present check_43e1d2b81e64_54.mode ↔ eligible check_43e1d2b81e64_54 e ∧
      e.confirms check_43e1d2b81e64_54.conduct = .yes ∧ e.refutes check_43e1d2b81e64_54.conduct = .no) ∧
    (review check_43e1d2b81e64_54 e = absent check_43e1d2b81e64_54.mode ↔ eligible check_43e1d2b81e64_54 e ∧
      e.confirms check_43e1d2b81e64_54.conduct = .no ∧ e.refutes check_43e1d2b81e64_54.conduct = .yes) ∧
    (review check_43e1d2b81e64_54 e = .conflict ↔ eligible check_43e1d2b81e64_54 e ∧
      e.confirms check_43e1d2b81e64_54.conduct = .yes ∧ e.refutes check_43e1d2b81e64_54.conduct = .yes) :=
  outcomes check_43e1d2b81e64_54 e
example : tests check_43e1d2b81e64_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第四十三条（节选）　企业制定的各项规章制度不得与工资专项集体合同的约定相抵触。
禁止事项正反记录核对
-/
def check_872e9c994410_43 : Rule :=
  ⟨"企业制定的各项规章制度", .ban, "与工资专项集体合同的约定相抵触"⟩
theorem rule_872e9c994410_43 (e : Evidence) :
    (review check_872e9c994410_43 e = present check_872e9c994410_43.mode ↔ eligible check_872e9c994410_43 e ∧
      e.confirms check_872e9c994410_43.conduct = .yes ∧ e.refutes check_872e9c994410_43.conduct = .no) ∧
    (review check_872e9c994410_43 e = absent check_872e9c994410_43.mode ↔ eligible check_872e9c994410_43 e ∧
      e.confirms check_872e9c994410_43.conduct = .no ∧ e.refutes check_872e9c994410_43.conduct = .yes) ∧
    (review check_872e9c994410_43 e = .conflict ↔ eligible check_872e9c994410_43 e ∧
      e.confirms check_872e9c994410_43.conduct = .yes ∧ e.refutes check_872e9c994410_43.conduct = .yes) :=
  outcomes check_872e9c994410_43 e
example : tests check_872e9c994410_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第十三条（节选）　政府有关部门应当通过加强监管为市场主体提供满足许可条件的指导服务。
应为事项正反记录核对
-/
def check_40647c718fb4_13 : Rule :=
  ⟨"政府有关部门", .duty, "通过加强监管为市场主体提供满足许可条件的指导服务"⟩
theorem rule_40647c718fb4_13 (e : Evidence) :
    (review check_40647c718fb4_13 e = present check_40647c718fb4_13.mode ↔ eligible check_40647c718fb4_13 e ∧
      e.confirms check_40647c718fb4_13.conduct = .yes ∧ e.refutes check_40647c718fb4_13.conduct = .no) ∧
    (review check_40647c718fb4_13 e = absent check_40647c718fb4_13.mode ↔ eligible check_40647c718fb4_13 e ∧
      e.confirms check_40647c718fb4_13.conduct = .no ∧ e.refutes check_40647c718fb4_13.conduct = .yes) ∧
    (review check_40647c718fb4_13 e = .conflict ↔ eligible check_40647c718fb4_13 e ∧
      e.confirms check_40647c718fb4_13.conduct = .yes ∧ e.refutes check_40647c718fb4_13.conduct = .yes) :=
  outcomes check_40647c718fb4_13 e
example : tests check_40647c718fb4_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第十条（节选）　国家机关、国家出资企业、事业单位任用会计人员，应当实行回避制度。
应为事项正反记录核对
-/
def check_b2252afcbf85_10 : Rule :=
  ⟨"国家机关、国家出资企业、事业单位任用会计人员，", .duty, "实行回避制度"⟩
theorem rule_b2252afcbf85_10 (e : Evidence) :
    (review check_b2252afcbf85_10 e = present check_b2252afcbf85_10.mode ↔ eligible check_b2252afcbf85_10 e ∧
      e.confirms check_b2252afcbf85_10.conduct = .yes ∧ e.refutes check_b2252afcbf85_10.conduct = .no) ∧
    (review check_b2252afcbf85_10 e = absent check_b2252afcbf85_10.mode ↔ eligible check_b2252afcbf85_10 e ∧
      e.confirms check_b2252afcbf85_10.conduct = .no ∧ e.refutes check_b2252afcbf85_10.conduct = .yes) ∧
    (review check_b2252afcbf85_10 e = .conflict ↔ eligible check_b2252afcbf85_10 e ∧
      e.confirms check_b2252afcbf85_10.conduct = .yes ∧ e.refutes check_b2252afcbf85_10.conduct = .yes) :=
  outcomes check_b2252afcbf85_10 e
example : tests check_b2252afcbf85_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第八条（节选）　省、市、县人民政府及其有关部门应当最大限度减少政府对市场资源的直接配置和对市场活动的直接干预，保护和培育市场主体，依靠市场集聚资源、推动增长、激励创新、优化分工、促进竞争。
应为事项正反记录核对
-/
def check_88c94f584724_8 : Rule :=
  ⟨"省、市、县人民政府及其有关部门", .duty, "最大限度减少政府对市场资源的直接配置和对市场活动的直接干预，保护和培育市场主体，依靠市场集聚资源、推动增长、激励创新、优化分工、促进竞争"⟩
theorem rule_88c94f584724_8 (e : Evidence) :
    (review check_88c94f584724_8 e = present check_88c94f584724_8.mode ↔ eligible check_88c94f584724_8 e ∧
      e.confirms check_88c94f584724_8.conduct = .yes ∧ e.refutes check_88c94f584724_8.conduct = .no) ∧
    (review check_88c94f584724_8 e = absent check_88c94f584724_8.mode ↔ eligible check_88c94f584724_8 e ∧
      e.confirms check_88c94f584724_8.conduct = .no ∧ e.refutes check_88c94f584724_8.conduct = .yes) ∧
    (review check_88c94f584724_8 e = .conflict ↔ eligible check_88c94f584724_8 e ∧
      e.confirms check_88c94f584724_8.conduct = .yes ∧ e.refutes check_88c94f584724_8.conduct = .yes) :=
  outcomes check_88c94f584724_8 e
example : tests check_88c94f584724_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第十三条（节选）　行政机关和法律、法规授权的具有管理公共事务职能的组织在制定涉及市场主体经济活动的政府规章、行政规范性文件以及一事一议形式的具体措施时，应当依法依规进行公平竞争审查。
应为事项正反记录核对
-/
def check_88c94f584724_13 : Rule :=
  ⟨"行政机关和法律、法规授权的具有管理公共事务职能的组织在制定涉及市场主体经济活动的政府规章、行政规范性文件以及一事一议形式的具体措施时，", .duty, "依法依规进行公平竞争审查"⟩
theorem rule_88c94f584724_13 (e : Evidence) :
    (review check_88c94f584724_13 e = present check_88c94f584724_13.mode ↔ eligible check_88c94f584724_13 e ∧
      e.confirms check_88c94f584724_13.conduct = .yes ∧ e.refutes check_88c94f584724_13.conduct = .no) ∧
    (review check_88c94f584724_13 e = absent check_88c94f584724_13.mode ↔ eligible check_88c94f584724_13 e ∧
      e.confirms check_88c94f584724_13.conduct = .no ∧ e.refutes check_88c94f584724_13.conduct = .yes) ∧
    (review check_88c94f584724_13 e = .conflict ↔ eligible check_88c94f584724_13 e ∧
      e.confirms check_88c94f584724_13.conduct = .yes ∧ e.refutes check_88c94f584724_13.conduct = .yes) :=
  outcomes check_88c94f584724_13 e
example : tests check_88c94f584724_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第二十条（节选）　在学校寒假、暑假和法定节假日期间，应当适当延长开放时间，并增设适合学生特点的健身项目。
应为事项正反记录核对
-/
def check_8524f5f043c9_20 : Rule :=
  ⟨"在学校寒假、暑假和法定节假日期间，", .duty, "适当延长开放时间，并增设适合学生特点的健身项目"⟩
theorem rule_8524f5f043c9_20 (e : Evidence) :
    (review check_8524f5f043c9_20 e = present check_8524f5f043c9_20.mode ↔ eligible check_8524f5f043c9_20 e ∧
      e.confirms check_8524f5f043c9_20.conduct = .yes ∧ e.refutes check_8524f5f043c9_20.conduct = .no) ∧
    (review check_8524f5f043c9_20 e = absent check_8524f5f043c9_20.mode ↔ eligible check_8524f5f043c9_20 e ∧
      e.confirms check_8524f5f043c9_20.conduct = .no ∧ e.refutes check_8524f5f043c9_20.conduct = .yes) ∧
    (review check_8524f5f043c9_20 e = .conflict ↔ eligible check_8524f5f043c9_20 e ∧
      e.confirms check_8524f5f043c9_20.conduct = .yes ∧ e.refutes check_8524f5f043c9_20.conduct = .yes) :=
  outcomes check_8524f5f043c9_20 e
example : tests check_8524f5f043c9_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第二十五条（节选）　对公路造成损坏的，应当依法按照损坏程度予以补偿。
应为事项正反记录核对
-/
def check_fd7c93069473_25 : Rule :=
  ⟨"对公路造成损坏的，", .duty, "依法按照损坏程度予以补偿"⟩
theorem rule_fd7c93069473_25 (e : Evidence) :
    (review check_fd7c93069473_25 e = present check_fd7c93069473_25.mode ↔ eligible check_fd7c93069473_25 e ∧
      e.confirms check_fd7c93069473_25.conduct = .yes ∧ e.refutes check_fd7c93069473_25.conduct = .no) ∧
    (review check_fd7c93069473_25 e = absent check_fd7c93069473_25.mode ↔ eligible check_fd7c93069473_25 e ∧
      e.confirms check_fd7c93069473_25.conduct = .no ∧ e.refutes check_fd7c93069473_25.conduct = .yes) ∧
    (review check_fd7c93069473_25 e = .conflict ↔ eligible check_fd7c93069473_25 e ∧
      e.confirms check_fd7c93069473_25.conduct = .yes ∧ e.refutes check_fd7c93069473_25.conduct = .yes) :=
  outcomes check_fd7c93069473_25 e
example : tests check_fd7c93069473_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第三十条（节选）　省、市、县人民政府应当扶持和规范社会力量举办普惠支持型养老机构，面向全体老年人开放，提供普惠性养老服务，基本服务收费实行政府指导价管理或者通过设置参考区间等方式加强引导。
应为事项正反记录核对
-/
def check_a83ad8cdf931_30 : Rule :=
  ⟨"省、市、县人民政府", .duty, "扶持和规范社会力量举办普惠支持型养老机构，面向全体老年人开放，提供普惠性养老服务，基本服务收费实行政府指导价管理或者通过设置参考区间等方式加强引导"⟩
theorem rule_a83ad8cdf931_30 (e : Evidence) :
    (review check_a83ad8cdf931_30 e = present check_a83ad8cdf931_30.mode ↔ eligible check_a83ad8cdf931_30 e ∧
      e.confirms check_a83ad8cdf931_30.conduct = .yes ∧ e.refutes check_a83ad8cdf931_30.conduct = .no) ∧
    (review check_a83ad8cdf931_30 e = absent check_a83ad8cdf931_30.mode ↔ eligible check_a83ad8cdf931_30 e ∧
      e.confirms check_a83ad8cdf931_30.conduct = .no ∧ e.refutes check_a83ad8cdf931_30.conduct = .yes) ∧
    (review check_a83ad8cdf931_30 e = .conflict ↔ eligible check_a83ad8cdf931_30 e ∧
      e.confirms check_a83ad8cdf931_30.conduct = .yes ∧ e.refutes check_a83ad8cdf931_30.conduct = .yes) :=
  outcomes check_a83ad8cdf931_30 e
example : tests check_a83ad8cdf931_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第二十一条（节选）　从事种子生产经营的，应当依法取得种子生产经营许可证。
应为事项正反记录核对
-/
def check_84f422e01734_21 : Rule :=
  ⟨"从事种子生产经营的，", .duty, "依法取得种子生产经营许可证"⟩
theorem rule_84f422e01734_21 (e : Evidence) :
    (review check_84f422e01734_21 e = present check_84f422e01734_21.mode ↔ eligible check_84f422e01734_21 e ∧
      e.confirms check_84f422e01734_21.conduct = .yes ∧ e.refutes check_84f422e01734_21.conduct = .no) ∧
    (review check_84f422e01734_21 e = absent check_84f422e01734_21.mode ↔ eligible check_84f422e01734_21 e ∧
      e.confirms check_84f422e01734_21.conduct = .no ∧ e.refutes check_84f422e01734_21.conduct = .yes) ∧
    (review check_84f422e01734_21 e = .conflict ↔ eligible check_84f422e01734_21 e ∧
      e.confirms check_84f422e01734_21.conduct = .yes ∧ e.refutes check_84f422e01734_21.conduct = .yes) :=
  outcomes check_84f422e01734_21 e
example : tests check_84f422e01734_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第二十三条（节选）　通过互联网等信息网络销售种子的，应当依照《中华人民共和国电子商务法》的规定在其首页显著位置持续公示营业执照信息、与其经营业务有关的行政许可信息、依法不需要办理市场主体登记情形等信息，或者上述信息的链接标识。
应为事项正反记录核对
-/
def check_84f422e01734_23 : Rule :=
  ⟨"通过互联网等信息网络销售种子的，", .duty, "依照《中华人民共和国电子商务法》的规定在其首页显著位置持续公示营业执照信息、与其经营业务有关的行政许可信息、依法不需要办理市场主体登记情形等信息，或者上述信息的链接标识"⟩
theorem rule_84f422e01734_23 (e : Evidence) :
    (review check_84f422e01734_23 e = present check_84f422e01734_23.mode ↔ eligible check_84f422e01734_23 e ∧
      e.confirms check_84f422e01734_23.conduct = .yes ∧ e.refutes check_84f422e01734_23.conduct = .no) ∧
    (review check_84f422e01734_23 e = absent check_84f422e01734_23.mode ↔ eligible check_84f422e01734_23 e ∧
      e.confirms check_84f422e01734_23.conduct = .no ∧ e.refutes check_84f422e01734_23.conduct = .yes) ∧
    (review check_84f422e01734_23 e = .conflict ↔ eligible check_84f422e01734_23 e ∧
      e.confirms check_84f422e01734_23.conduct = .yes ∧ e.refutes check_84f422e01734_23.conduct = .yes) :=
  outcomes check_84f422e01734_23 e
example : tests check_84f422e01734_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
原文节选
第七条（节选）　农村集体经济组织管理机构应当按照第五条规定的范围对本权属单位的集体资产进行清产核资、登记造册，报主管机关确认。
应为事项正反记录核对
-/
def check_5695f3c00412_7 : Rule :=
  ⟨"农村集体经济组织管理机构", .duty, "按照第五条规定的范围对本权属单位的集体资产进行清产核资、登记造册，报主管机关确认"⟩
theorem rule_5695f3c00412_7 (e : Evidence) :
    (review check_5695f3c00412_7 e = present check_5695f3c00412_7.mode ↔ eligible check_5695f3c00412_7 e ∧
      e.confirms check_5695f3c00412_7.conduct = .yes ∧ e.refutes check_5695f3c00412_7.conduct = .no) ∧
    (review check_5695f3c00412_7 e = absent check_5695f3c00412_7.mode ↔ eligible check_5695f3c00412_7 e ∧
      e.confirms check_5695f3c00412_7.conduct = .no ∧ e.refutes check_5695f3c00412_7.conduct = .yes) ∧
    (review check_5695f3c00412_7 e = .conflict ↔ eligible check_5695f3c00412_7 e ∧
      e.confirms check_5695f3c00412_7.conduct = .yes ∧ e.refutes check_5695f3c00412_7.conduct = .yes) :=
  outcomes check_5695f3c00412_7 e
example : tests check_5695f3c00412_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第二十八条（节选）　选举委员会应当向选民介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_d2e74a1f21c2_28 : Rule :=
  ⟨"选举委员会", .duty, "向选民介绍代表候选人的情况"⟩
theorem rule_d2e74a1f21c2_28 (e : Evidence) :
    (review check_d2e74a1f21c2_28 e = present check_d2e74a1f21c2_28.mode ↔ eligible check_d2e74a1f21c2_28 e ∧
      e.confirms check_d2e74a1f21c2_28.conduct = .yes ∧ e.refutes check_d2e74a1f21c2_28.conduct = .no) ∧
    (review check_d2e74a1f21c2_28 e = absent check_d2e74a1f21c2_28.mode ↔ eligible check_d2e74a1f21c2_28 e ∧
      e.confirms check_d2e74a1f21c2_28.conduct = .no ∧ e.refutes check_d2e74a1f21c2_28.conduct = .yes) ∧
    (review check_d2e74a1f21c2_28 e = .conflict ↔ eligible check_d2e74a1f21c2_28 e ∧
      e.confirms check_d2e74a1f21c2_28.conduct = .yes ∧ e.refutes check_d2e74a1f21c2_28.conduct = .yes) :=
  outcomes check_d2e74a1f21c2_28 e
example : tests check_d2e74a1f21c2_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第三十八条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_d2e74a1f21c2_38 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_d2e74a1f21c2_38 (e : Evidence) :
    (review check_d2e74a1f21c2_38 e = present check_d2e74a1f21c2_38.mode ↔ eligible check_d2e74a1f21c2_38 e ∧
      e.confirms check_d2e74a1f21c2_38.conduct = .yes ∧ e.refutes check_d2e74a1f21c2_38.conduct = .no) ∧
    (review check_d2e74a1f21c2_38 e = absent check_d2e74a1f21c2_38.mode ↔ eligible check_d2e74a1f21c2_38 e ∧
      e.confirms check_d2e74a1f21c2_38.conduct = .no ∧ e.refutes check_d2e74a1f21c2_38.conduct = .yes) ∧
    (review check_d2e74a1f21c2_38 e = .conflict ↔ eligible check_d2e74a1f21c2_38 e ∧
      e.confirms check_d2e74a1f21c2_38.conduct = .yes ∧ e.refutes check_d2e74a1f21c2_38.conduct = .yes) :=
  outcomes check_d2e74a1f21c2_38 e
example : tests check_d2e74a1f21c2_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755
原文节选
第二十三条（节选）　对委托人提供的鉴定材料，鉴定机构应当核对，并记录其名称、种类、数量、性状、保存状况、接收时间等。
应为事项正反记录核对
-/
def check_bd4bf52e716e_23 : Rule :=
  ⟨"对委托人提供的鉴定材料，鉴定机构", .duty, "核对，并记录其名称、种类、数量、性状、保存状况、接收时间等"⟩
theorem rule_bd4bf52e716e_23 (e : Evidence) :
    (review check_bd4bf52e716e_23 e = present check_bd4bf52e716e_23.mode ↔ eligible check_bd4bf52e716e_23 e ∧
      e.confirms check_bd4bf52e716e_23.conduct = .yes ∧ e.refutes check_bd4bf52e716e_23.conduct = .no) ∧
    (review check_bd4bf52e716e_23 e = absent check_bd4bf52e716e_23.mode ↔ eligible check_bd4bf52e716e_23 e ∧
      e.confirms check_bd4bf52e716e_23.conduct = .no ∧ e.refutes check_bd4bf52e716e_23.conduct = .yes) ∧
    (review check_bd4bf52e716e_23 e = .conflict ↔ eligible check_bd4bf52e716e_23 e ∧
      e.confirms check_bd4bf52e716e_23.conduct = .yes ∧ e.refutes check_bd4bf52e716e_23.conduct = .yes) :=
  outcomes check_bd4bf52e716e_23 e
example : tests check_bd4bf52e716e_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第二十九条（节选）　供热单位应当于每年10月15日前完成共用供热设施年度检查、维护、更新改造和燃料储备等工作，确保具备供热条件。
应为事项正反记录核对
-/
def check_0020b69fd860_29 : Rule :=
  ⟨"供热单位", .duty, "于每年10月15日前完成共用供热设施年度检查、维护、更新改造和燃料储备等工作，确保具备供热条件"⟩
theorem rule_0020b69fd860_29 (e : Evidence) :
    (review check_0020b69fd860_29 e = present check_0020b69fd860_29.mode ↔ eligible check_0020b69fd860_29 e ∧
      e.confirms check_0020b69fd860_29.conduct = .yes ∧ e.refutes check_0020b69fd860_29.conduct = .no) ∧
    (review check_0020b69fd860_29 e = absent check_0020b69fd860_29.mode ↔ eligible check_0020b69fd860_29 e ∧
      e.confirms check_0020b69fd860_29.conduct = .no ∧ e.refutes check_0020b69fd860_29.conduct = .yes) ∧
    (review check_0020b69fd860_29 e = .conflict ↔ eligible check_0020b69fd860_29 e ∧
      e.confirms check_0020b69fd860_29.conduct = .yes ∧ e.refutes check_0020b69fd860_29.conduct = .yes) :=
  outcomes check_0020b69fd860_29 e
example : tests check_0020b69fd860_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第九条（节选）　创新基础设施建设应当围绕重点领域和关键环节，布局科技基础设施和产业创新平台，攻坚核心技术、前沿技术以及数字化转型技术，实现协同、先进、开放、高效建设。
应为事项正反记录核对
-/
def check_7cf02a14d973_9 : Rule :=
  ⟨"创新基础设施建设", .duty, "围绕重点领域和关键环节，布局科技基础设施和产业创新平台，攻坚核心技术、前沿技术以及数字化转型技术，实现协同、先进、开放、高效建设"⟩
theorem rule_7cf02a14d973_9 (e : Evidence) :
    (review check_7cf02a14d973_9 e = present check_7cf02a14d973_9.mode ↔ eligible check_7cf02a14d973_9 e ∧
      e.confirms check_7cf02a14d973_9.conduct = .yes ∧ e.refutes check_7cf02a14d973_9.conduct = .no) ∧
    (review check_7cf02a14d973_9 e = absent check_7cf02a14d973_9.mode ↔ eligible check_7cf02a14d973_9 e ∧
      e.confirms check_7cf02a14d973_9.conduct = .no ∧ e.refutes check_7cf02a14d973_9.conduct = .yes) ∧
    (review check_7cf02a14d973_9 e = .conflict ↔ eligible check_7cf02a14d973_9 e ∧
      e.confirms check_7cf02a14d973_9.conduct = .yes ∧ e.refutes check_7cf02a14d973_9.conduct = .yes) :=
  outcomes check_7cf02a14d973_9 e
example : tests check_7cf02a14d973_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第二十八条（节选）　省、市、县人民政府应当面向重点行业培育工业大数据解决方案供应商、数据服务提供商和数据服务龙头企业，鼓励第三方服务机构开展数据标准化、测试评估、研究咨询等，提升工业大数据科学管理和服务能力。
应为事项正反记录核对
-/
def check_7cf02a14d973_28 : Rule :=
  ⟨"省、市、县人民政府", .duty, "面向重点行业培育工业大数据解决方案供应商、数据服务提供商和数据服务龙头企业，鼓励第三方服务机构开展数据标准化、测试评估、研究咨询等，提升工业大数据科学管理和服务能力"⟩
theorem rule_7cf02a14d973_28 (e : Evidence) :
    (review check_7cf02a14d973_28 e = present check_7cf02a14d973_28.mode ↔ eligible check_7cf02a14d973_28 e ∧
      e.confirms check_7cf02a14d973_28.conduct = .yes ∧ e.refutes check_7cf02a14d973_28.conduct = .no) ∧
    (review check_7cf02a14d973_28 e = absent check_7cf02a14d973_28.mode ↔ eligible check_7cf02a14d973_28 e ∧
      e.confirms check_7cf02a14d973_28.conduct = .no ∧ e.refutes check_7cf02a14d973_28.conduct = .yes) ∧
    (review check_7cf02a14d973_28 e = .conflict ↔ eligible check_7cf02a14d973_28 e ∧
      e.confirms check_7cf02a14d973_28.conduct = .yes ∧ e.refutes check_7cf02a14d973_28.conduct = .yes) :=
  outcomes check_7cf02a14d973_28 e
example : tests check_7cf02a14d973_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第五条（节选）　失业保险工作应当与职业介绍、职业培训等就业服务工作紧密结合。
应为事项正反记录核对
-/
def check_3aadb7c6210c_5 : Rule :=
  ⟨"失业保险工作", .duty, "与职业介绍、职业培训等就业服务工作紧密结合"⟩
theorem rule_3aadb7c6210c_5 (e : Evidence) :
    (review check_3aadb7c6210c_5 e = present check_3aadb7c6210c_5.mode ↔ eligible check_3aadb7c6210c_5 e ∧
      e.confirms check_3aadb7c6210c_5.conduct = .yes ∧ e.refutes check_3aadb7c6210c_5.conduct = .no) ∧
    (review check_3aadb7c6210c_5 e = absent check_3aadb7c6210c_5.mode ↔ eligible check_3aadb7c6210c_5 e ∧
      e.confirms check_3aadb7c6210c_5.conduct = .no ∧ e.refutes check_3aadb7c6210c_5.conduct = .yes) ∧
    (review check_3aadb7c6210c_5 e = .conflict ↔ eligible check_3aadb7c6210c_5 e ∧
      e.confirms check_3aadb7c6210c_5.conduct = .yes ∧ e.refutes check_3aadb7c6210c_5.conduct = .yes) :=
  outcomes check_3aadb7c6210c_5 e
example : tests check_3aadb7c6210c_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第八条（节选）　学校应当根据不同受教育阶段、不同年龄学生的生理、心理特点和教育规律，建立健全安全管理制度。
应为事项正反记录核对
-/
def check_343cf70ce6f5_8 : Rule :=
  ⟨"学校", .duty, "根据不同受教育阶段、不同年龄学生的生理、心理特点和教育规律，建立健全安全管理制度"⟩
theorem rule_343cf70ce6f5_8 (e : Evidence) :
    (review check_343cf70ce6f5_8 e = present check_343cf70ce6f5_8.mode ↔ eligible check_343cf70ce6f5_8 e ∧
      e.confirms check_343cf70ce6f5_8.conduct = .yes ∧ e.refutes check_343cf70ce6f5_8.conduct = .no) ∧
    (review check_343cf70ce6f5_8 e = absent check_343cf70ce6f5_8.mode ↔ eligible check_343cf70ce6f5_8 e ∧
      e.confirms check_343cf70ce6f5_8.conduct = .no ∧ e.refutes check_343cf70ce6f5_8.conduct = .yes) ∧
    (review check_343cf70ce6f5_8 e = .conflict ↔ eligible check_343cf70ce6f5_8 e ∧
      e.confirms check_343cf70ce6f5_8.conduct = .yes ∧ e.refutes check_343cf70ce6f5_8.conduct = .yes) :=
  outcomes check_343cf70ce6f5_8 e
example : tests check_343cf70ce6f5_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第十八条（节选）　省、市人民政府以及高等院校、科研机构应当建立以科技创新质量、贡献、绩效为导向的分类评价体系。
应为事项正反记录核对
-/
def check_41c39ffe8a20_18 : Rule :=
  ⟨"省、市人民政府以及高等院校、科研机构", .duty, "建立以科技创新质量、贡献、绩效为导向的分类评价体系"⟩
theorem rule_41c39ffe8a20_18 (e : Evidence) :
    (review check_41c39ffe8a20_18 e = present check_41c39ffe8a20_18.mode ↔ eligible check_41c39ffe8a20_18 e ∧
      e.confirms check_41c39ffe8a20_18.conduct = .yes ∧ e.refutes check_41c39ffe8a20_18.conduct = .no) ∧
    (review check_41c39ffe8a20_18 e = absent check_41c39ffe8a20_18.mode ↔ eligible check_41c39ffe8a20_18 e ∧
      e.confirms check_41c39ffe8a20_18.conduct = .no ∧ e.refutes check_41c39ffe8a20_18.conduct = .yes) ∧
    (review check_41c39ffe8a20_18 e = .conflict ↔ eligible check_41c39ffe8a20_18 e ∧
      e.confirms check_41c39ffe8a20_18.conduct = .yes ∧ e.refutes check_41c39ffe8a20_18.conduct = .yes) :=
  outcomes check_41c39ffe8a20_18 e
example : tests check_41c39ffe8a20_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第十八条（节选）　县级以上的地方各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团统一组织的代表视察及代表持证就地视察结束后，各视察组或者代表应当向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提交视察报告。
应为事项正反记录核对
-/
def check_fb49ccef8641_18 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团统一组织的代表视察及代表持证就地视察结束后，各视察组或者代表", .duty, "向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提交视察报告"⟩
theorem rule_fb49ccef8641_18 (e : Evidence) :
    (review check_fb49ccef8641_18 e = present check_fb49ccef8641_18.mode ↔ eligible check_fb49ccef8641_18 e ∧
      e.confirms check_fb49ccef8641_18.conduct = .yes ∧ e.refutes check_fb49ccef8641_18.conduct = .no) ∧
    (review check_fb49ccef8641_18 e = absent check_fb49ccef8641_18.mode ↔ eligible check_fb49ccef8641_18 e ∧
      e.confirms check_fb49ccef8641_18.conduct = .no ∧ e.refutes check_fb49ccef8641_18.conduct = .yes) ∧
    (review check_fb49ccef8641_18 e = .conflict ↔ eligible check_fb49ccef8641_18 e ∧
      e.confirms check_fb49ccef8641_18.conduct = .yes ∧ e.refutes check_fb49ccef8641_18.conduct = .yes) :=
  outcomes check_fb49ccef8641_18 e
example : tests check_fb49ccef8641_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第二十六条（节选）　县级以上的地方各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团应当采取多种方式同本级人民代表大会代表保持联系，建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系代表的工作机制，扩大代表对立法、监督等各项工作的参与。
应为事项正反记录核对
-/
def check_fb49ccef8641_26 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", .duty, "采取多种方式同本级人民代表大会代表保持联系，建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系代表的工作机制，扩大代表对立法、监督等各项工作的参与"⟩
theorem rule_fb49ccef8641_26 (e : Evidence) :
    (review check_fb49ccef8641_26 e = present check_fb49ccef8641_26.mode ↔ eligible check_fb49ccef8641_26 e ∧
      e.confirms check_fb49ccef8641_26.conduct = .yes ∧ e.refutes check_fb49ccef8641_26.conduct = .no) ∧
    (review check_fb49ccef8641_26 e = absent check_fb49ccef8641_26.mode ↔ eligible check_fb49ccef8641_26 e ∧
      e.confirms check_fb49ccef8641_26.conduct = .no ∧ e.refutes check_fb49ccef8641_26.conduct = .yes) ∧
    (review check_fb49ccef8641_26 e = .conflict ↔ eligible check_fb49ccef8641_26 e ∧
      e.confirms check_fb49ccef8641_26.conduct = .yes ∧ e.refutes check_fb49ccef8641_26.conduct = .yes) :=
  outcomes check_fb49ccef8641_26 e
example : tests check_fb49ccef8641_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第二十条（节选）　各级人民政府用于农业技术推广的资金应当高于财政经常性收入增长幅度逐年增长。
应为事项正反记录核对
-/
def check_32defba479e6_20 : Rule :=
  ⟨"各级人民政府用于农业技术推广的资金", .duty, "高于财政经常性收入增长幅度逐年增长"⟩
theorem rule_32defba479e6_20 (e : Evidence) :
    (review check_32defba479e6_20 e = present check_32defba479e6_20.mode ↔ eligible check_32defba479e6_20 e ∧
      e.confirms check_32defba479e6_20.conduct = .yes ∧ e.refutes check_32defba479e6_20.conduct = .no) ∧
    (review check_32defba479e6_20 e = absent check_32defba479e6_20.mode ↔ eligible check_32defba479e6_20 e ∧
      e.confirms check_32defba479e6_20.conduct = .no ∧ e.refutes check_32defba479e6_20.conduct = .yes) ∧
    (review check_32defba479e6_20 e = .conflict ↔ eligible check_32defba479e6_20 e ∧
      e.confirms check_32defba479e6_20.conduct = .yes ∧ e.refutes check_32defba479e6_20.conduct = .yes) :=
  outcomes check_32defba479e6_20 e
example : tests check_32defba479e6_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第十七条（节选）　土地承包经营权证或者林权证损毁、遗失的，县人民政府应当根据承包方的申请和发包方出具的证明及时换发或者补发。
应为事项正反记录核对
-/
def check_06a8b8388e5b_17 : Rule :=
  ⟨"土地承包经营权证或者林权证损毁、遗失的，县人民政府", .duty, "根据承包方的申请和发包方出具的证明及时换发或者补发"⟩
theorem rule_06a8b8388e5b_17 (e : Evidence) :
    (review check_06a8b8388e5b_17 e = present check_06a8b8388e5b_17.mode ↔ eligible check_06a8b8388e5b_17 e ∧
      e.confirms check_06a8b8388e5b_17.conduct = .yes ∧ e.refutes check_06a8b8388e5b_17.conduct = .no) ∧
    (review check_06a8b8388e5b_17 e = absent check_06a8b8388e5b_17.mode ↔ eligible check_06a8b8388e5b_17 e ∧
      e.confirms check_06a8b8388e5b_17.conduct = .no ∧ e.refutes check_06a8b8388e5b_17.conduct = .yes) ∧
    (review check_06a8b8388e5b_17 e = .conflict ↔ eligible check_06a8b8388e5b_17 e ∧
      e.confirms check_06a8b8388e5b_17.conduct = .yes ∧ e.refutes check_06a8b8388e5b_17.conduct = .yes) :=
  outcomes check_06a8b8388e5b_17 e
example : tests check_06a8b8388e5b_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第十五条（节选）　由国务院授权省人民政府批准的建设项目，确需占用国土空间规划确定的城市和村庄、集镇建设用地规模范围外土地的，自然资源主管部门应当依法核发建设项目用地预审与选址意见书。
应为事项正反记录核对
-/
def check_95eea9813571_15 : Rule :=
  ⟨"由国务院授权省人民政府批准的建设项目，确需占用国土空间规划确定的城市和村庄、集镇建设用地规模范围外土地的，自然资源主管部门", .duty, "依法核发建设项目用地预审与选址意见书"⟩
theorem rule_95eea9813571_15 (e : Evidence) :
    (review check_95eea9813571_15 e = present check_95eea9813571_15.mode ↔ eligible check_95eea9813571_15 e ∧
      e.confirms check_95eea9813571_15.conduct = .yes ∧ e.refutes check_95eea9813571_15.conduct = .no) ∧
    (review check_95eea9813571_15 e = absent check_95eea9813571_15.mode ↔ eligible check_95eea9813571_15 e ∧
      e.confirms check_95eea9813571_15.conduct = .no ∧ e.refutes check_95eea9813571_15.conduct = .yes) ∧
    (review check_95eea9813571_15 e = .conflict ↔ eligible check_95eea9813571_15 e ∧
      e.confirms check_95eea9813571_15.conduct = .yes ∧ e.refutes check_95eea9813571_15.conduct = .yes) :=
  outcomes check_95eea9813571_15 e
example : tests check_95eea9813571_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第十四条（节选）　居民委员会兴办的生活服务事业和生产企业，由居民委员会进行管理，任何部门和单位不得上收、平调、挪用或侵占。
禁止事项正反记录核对
-/
def check_db8fea1af39f_14 : Rule :=
  ⟨"居民委员会兴办的生活服务事业和生产企业，由居民委员会进行管理，任何部门和单位", .ban, "上收、平调、挪用或侵占"⟩
theorem rule_db8fea1af39f_14 (e : Evidence) :
    (review check_db8fea1af39f_14 e = present check_db8fea1af39f_14.mode ↔ eligible check_db8fea1af39f_14 e ∧
      e.confirms check_db8fea1af39f_14.conduct = .yes ∧ e.refutes check_db8fea1af39f_14.conduct = .no) ∧
    (review check_db8fea1af39f_14 e = absent check_db8fea1af39f_14.mode ↔ eligible check_db8fea1af39f_14 e ∧
      e.confirms check_db8fea1af39f_14.conduct = .no ∧ e.refutes check_db8fea1af39f_14.conduct = .yes) ∧
    (review check_db8fea1af39f_14 e = .conflict ↔ eligible check_db8fea1af39f_14 e ∧
      e.confirms check_db8fea1af39f_14.conduct = .yes ∧ e.refutes check_db8fea1af39f_14.conduct = .yes) :=
  outcomes check_db8fea1af39f_14 e
example : tests check_db8fea1af39f_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第二十一条（节选）　对履行合同中出现的问题，工会应当及时与企业进行协调处理。
应为事项正反记录核对
-/
def check_d70e081f13f4_21 : Rule :=
  ⟨"对履行合同中出现的问题，工会", .duty, "及时与企业进行协调处理"⟩
theorem rule_d70e081f13f4_21 (e : Evidence) :
    (review check_d70e081f13f4_21 e = present check_d70e081f13f4_21.mode ↔ eligible check_d70e081f13f4_21 e ∧
      e.confirms check_d70e081f13f4_21.conduct = .yes ∧ e.refutes check_d70e081f13f4_21.conduct = .no) ∧
    (review check_d70e081f13f4_21 e = absent check_d70e081f13f4_21.mode ↔ eligible check_d70e081f13f4_21 e ∧
      e.confirms check_d70e081f13f4_21.conduct = .no ∧ e.refutes check_d70e081f13f4_21.conduct = .yes) ∧
    (review check_d70e081f13f4_21 e = .conflict ↔ eligible check_d70e081f13f4_21 e ∧
      e.confirms check_d70e081f13f4_21.conduct = .yes ∧ e.refutes check_d70e081f13f4_21.conduct = .yes) :=
  outcomes check_d70e081f13f4_21 e
example : tests check_d70e081f13f4_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第三十七条（节选）　建立工会组织的机关、事业单位和其他组织，属于财政负担的工会经费，财政部门应当将其列入部门年度财政预算，实行国库集中支付。
应为事项正反记录核对
-/
def check_d70e081f13f4_37 : Rule :=
  ⟨"建立工会组织的机关、事业单位和其他组织，属于财政负担的工会经费，财政部门", .duty, "将其列入部门年度财政预算，实行国库集中支付"⟩
theorem rule_d70e081f13f4_37 (e : Evidence) :
    (review check_d70e081f13f4_37 e = present check_d70e081f13f4_37.mode ↔ eligible check_d70e081f13f4_37 e ∧
      e.confirms check_d70e081f13f4_37.conduct = .yes ∧ e.refutes check_d70e081f13f4_37.conduct = .no) ∧
    (review check_d70e081f13f4_37 e = absent check_d70e081f13f4_37.mode ↔ eligible check_d70e081f13f4_37 e ∧
      e.confirms check_d70e081f13f4_37.conduct = .no ∧ e.refutes check_d70e081f13f4_37.conduct = .yes) ∧
    (review check_d70e081f13f4_37 e = .conflict ↔ eligible check_d70e081f13f4_37 e ∧
      e.confirms check_d70e081f13f4_37.conduct = .yes ∧ e.refutes check_d70e081f13f4_37.conduct = .yes) :=
  outcomes check_d70e081f13f4_37 e
example : tests check_d70e081f13f4_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第六条（节选）　有关部门和归侨、侨眷所在单位应当根据实际情况和归侨、侨眷的特点，在工作和生活上给予适当照顾。
应为事项正反记录核对
-/
def check_81124c499603_6 : Rule :=
  ⟨"有关部门和归侨、侨眷所在单位", .duty, "根据实际情况和归侨、侨眷的特点，在工作和生活上给予适当照顾"⟩
theorem rule_81124c499603_6 (e : Evidence) :
    (review check_81124c499603_6 e = present check_81124c499603_6.mode ↔ eligible check_81124c499603_6 e ∧
      e.confirms check_81124c499603_6.conduct = .yes ∧ e.refutes check_81124c499603_6.conduct = .no) ∧
    (review check_81124c499603_6 e = absent check_81124c499603_6.mode ↔ eligible check_81124c499603_6 e ∧
      e.confirms check_81124c499603_6.conduct = .no ∧ e.refutes check_81124c499603_6.conduct = .yes) ∧
    (review check_81124c499603_6 e = .conflict ↔ eligible check_81124c499603_6 e ∧
      e.confirms check_81124c499603_6.conduct = .yes ∧ e.refutes check_81124c499603_6.conduct = .yes) :=
  outcomes check_81124c499603_6 e
example : tests check_81124c499603_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第二十一条（节选）　归侨、侨眷用侨汇兴建或者购买自用住宅，侨务部门应做好协调、服务工作，土地、城建等部门应当按国家有关规定给予照顾。
应为事项正反记录核对
-/
def check_81124c499603_21 : Rule :=
  ⟨"归侨、侨眷用侨汇兴建或者购买自用住宅，侨务部门应做好协调、服务工作，土地、城建等部门", .duty, "按国家有关规定给予照顾"⟩
theorem rule_81124c499603_21 (e : Evidence) :
    (review check_81124c499603_21 e = present check_81124c499603_21.mode ↔ eligible check_81124c499603_21 e ∧
      e.confirms check_81124c499603_21.conduct = .yes ∧ e.refutes check_81124c499603_21.conduct = .no) ∧
    (review check_81124c499603_21 e = absent check_81124c499603_21.mode ↔ eligible check_81124c499603_21 e ∧
      e.confirms check_81124c499603_21.conduct = .no ∧ e.refutes check_81124c499603_21.conduct = .yes) ∧
    (review check_81124c499603_21 e = .conflict ↔ eligible check_81124c499603_21 e ∧
      e.confirms check_81124c499603_21.conduct = .yes ∧ e.refutes check_81124c499603_21.conduct = .yes) :=
  outcomes check_81124c499603_21 e
example : tests check_81124c499603_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7
原文节选
第二十三条（节选）　凡在偏远农村工作的教师，应当享受补贴。
应为事项正反记录核对
-/
def check_1f943f699e04_23 : Rule :=
  ⟨"凡在偏远农村工作的教师，", .duty, "享受补贴"⟩
theorem rule_1f943f699e04_23 (e : Evidence) :
    (review check_1f943f699e04_23 e = present check_1f943f699e04_23.mode ↔ eligible check_1f943f699e04_23 e ∧
      e.confirms check_1f943f699e04_23.conduct = .yes ∧ e.refutes check_1f943f699e04_23.conduct = .no) ∧
    (review check_1f943f699e04_23 e = absent check_1f943f699e04_23.mode ↔ eligible check_1f943f699e04_23 e ∧
      e.confirms check_1f943f699e04_23.conduct = .no ∧ e.refutes check_1f943f699e04_23.conduct = .yes) ∧
    (review check_1f943f699e04_23 e = .conflict ↔ eligible check_1f943f699e04_23 e ∧
      e.confirms check_1f943f699e04_23.conduct = .yes ∧ e.refutes check_1f943f699e04_23.conduct = .yes) :=
  outcomes check_1f943f699e04_23 e
example : tests check_1f943f699e04_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第十五条（节选）　省、市、县人民政府应当对残疾人劳动就业统筹规划，制定扶持就业的各项优惠政策，建立就业服务体系，拓宽就业渠道，保障就业权利。
应为事项正反记录核对
-/
def check_2bc7a145b9b5_15 : Rule :=
  ⟨"省、市、县人民政府", .duty, "对残疾人劳动就业统筹规划，制定扶持就业的各项优惠政策，建立就业服务体系，拓宽就业渠道，保障就业权利"⟩
theorem rule_2bc7a145b9b5_15 (e : Evidence) :
    (review check_2bc7a145b9b5_15 e = present check_2bc7a145b9b5_15.mode ↔ eligible check_2bc7a145b9b5_15 e ∧
      e.confirms check_2bc7a145b9b5_15.conduct = .yes ∧ e.refutes check_2bc7a145b9b5_15.conduct = .no) ∧
    (review check_2bc7a145b9b5_15 e = absent check_2bc7a145b9b5_15.mode ↔ eligible check_2bc7a145b9b5_15 e ∧
      e.confirms check_2bc7a145b9b5_15.conduct = .no ∧ e.refutes check_2bc7a145b9b5_15.conduct = .yes) ∧
    (review check_2bc7a145b9b5_15 e = .conflict ↔ eligible check_2bc7a145b9b5_15 e ∧
      e.confirms check_2bc7a145b9b5_15.conduct = .yes ∧ e.refutes check_2bc7a145b9b5_15.conduct = .yes) :=
  outcomes check_2bc7a145b9b5_15 e
example : tests check_2bc7a145b9b5_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第十条（节选）　气象仪器、设备、标志和气象通信的线路、信道等气象设施受法律保护，任何组织或者个人不得侵占、损毁、破坏或者擅自移动。
禁止事项正反记录核对
-/
def check_65e28550e7d9_10 : Rule :=
  ⟨"气象仪器、设备、标志和气象通信的线路、信道等气象设施受法律保护，任何组织或者个人", .ban, "侵占、损毁、破坏或者擅自移动"⟩
theorem rule_65e28550e7d9_10 (e : Evidence) :
    (review check_65e28550e7d9_10 e = present check_65e28550e7d9_10.mode ↔ eligible check_65e28550e7d9_10 e ∧
      e.confirms check_65e28550e7d9_10.conduct = .yes ∧ e.refutes check_65e28550e7d9_10.conduct = .no) ∧
    (review check_65e28550e7d9_10 e = absent check_65e28550e7d9_10.mode ↔ eligible check_65e28550e7d9_10 e ∧
      e.confirms check_65e28550e7d9_10.conduct = .no ∧ e.refutes check_65e28550e7d9_10.conduct = .yes) ∧
    (review check_65e28550e7d9_10 e = .conflict ↔ eligible check_65e28550e7d9_10 e ∧
      e.confirms check_65e28550e7d9_10.conduct = .yes ∧ e.refutes check_65e28550e7d9_10.conduct = .yes) :=
  outcomes check_65e28550e7d9_10 e
example : tests check_65e28550e7d9_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第十二条（节选）　组织审查的单位或者建设单位应当在审查前一个月为劳动行政主管部门和工会组织提供设计说明书或其摘要及主要附图、安全专篇、劳动安全卫生预评价报告等资料。
应为事项正反记录核对
-/
def check_8b7aaf407bf8_12 : Rule :=
  ⟨"组织审查的单位或者建设单位", .duty, "在审查前一个月为劳动行政主管部门和工会组织提供设计说明书或其摘要及主要附图、安全专篇、劳动安全卫生预评价报告等资料"⟩
theorem rule_8b7aaf407bf8_12 (e : Evidence) :
    (review check_8b7aaf407bf8_12 e = present check_8b7aaf407bf8_12.mode ↔ eligible check_8b7aaf407bf8_12 e ∧
      e.confirms check_8b7aaf407bf8_12.conduct = .yes ∧ e.refutes check_8b7aaf407bf8_12.conduct = .no) ∧
    (review check_8b7aaf407bf8_12 e = absent check_8b7aaf407bf8_12.mode ↔ eligible check_8b7aaf407bf8_12 e ∧
      e.confirms check_8b7aaf407bf8_12.conduct = .no ∧ e.refutes check_8b7aaf407bf8_12.conduct = .yes) ∧
    (review check_8b7aaf407bf8_12 e = .conflict ↔ eligible check_8b7aaf407bf8_12 e ∧
      e.confirms check_8b7aaf407bf8_12.conduct = .yes ∧ e.refutes check_8b7aaf407bf8_12.conduct = .yes) :=
  outcomes check_8b7aaf407bf8_12 e
example : tests check_8b7aaf407bf8_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第十七条（节选）　矿山设计规定期限内保留的矿柱、岩柱，任何单位和个人不得开采和毁坏。
禁止事项正反记录核对
-/
def check_8b7aaf407bf8_17 : Rule :=
  ⟨"矿山设计规定期限内保留的矿柱、岩柱，任何单位和个人", .ban, "开采和毁坏"⟩
theorem rule_8b7aaf407bf8_17 (e : Evidence) :
    (review check_8b7aaf407bf8_17 e = present check_8b7aaf407bf8_17.mode ↔ eligible check_8b7aaf407bf8_17 e ∧
      e.confirms check_8b7aaf407bf8_17.conduct = .yes ∧ e.refutes check_8b7aaf407bf8_17.conduct = .no) ∧
    (review check_8b7aaf407bf8_17 e = absent check_8b7aaf407bf8_17.mode ↔ eligible check_8b7aaf407bf8_17 e ∧
      e.confirms check_8b7aaf407bf8_17.conduct = .no ∧ e.refutes check_8b7aaf407bf8_17.conduct = .yes) ∧
    (review check_8b7aaf407bf8_17 e = .conflict ↔ eligible check_8b7aaf407bf8_17 e ∧
      e.confirms check_8b7aaf407bf8_17.conduct = .yes ∧ e.refutes check_8b7aaf407bf8_17.conduct = .yes) :=
  outcomes check_8b7aaf407bf8_17 e
example : tests check_8b7aaf407bf8_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第二十五条（节选）　省人民政府批准的高新技术产业开发区，省人民政府和所在市人民政府可以比照国务院批准的高新技术产业开发区制定有关的优惠政策。
可选事项正反记录核对
-/
def check_6624395082bc_25 : Rule :=
  ⟨"省人民政府批准的高新技术产业开发区，省人民政府和所在市人民政府", .choice, "比照国务院批准的高新技术产业开发区制定有关的优惠政策"⟩
theorem rule_6624395082bc_25 (e : Evidence) :
    (review check_6624395082bc_25 e = present check_6624395082bc_25.mode ↔ eligible check_6624395082bc_25 e ∧
      e.confirms check_6624395082bc_25.conduct = .yes ∧ e.refutes check_6624395082bc_25.conduct = .no) ∧
    (review check_6624395082bc_25 e = absent check_6624395082bc_25.mode ↔ eligible check_6624395082bc_25 e ∧
      e.confirms check_6624395082bc_25.conduct = .no ∧ e.refutes check_6624395082bc_25.conduct = .yes) ∧
    (review check_6624395082bc_25 e = .conflict ↔ eligible check_6624395082bc_25 e ∧
      e.confirms check_6624395082bc_25.conduct = .yes ∧ e.refutes check_6624395082bc_25.conduct = .yes) :=
  outcomes check_6624395082bc_25 e
example : tests check_6624395082bc_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第四十二条（节选）　使用本单位技术资料、仪器设备的，必须经本单位同意，并按规定交纳费用。
应为事项正反记录核对
-/
def check_6624395082bc_42 : Rule :=
  ⟨"使用本单位技术资料、仪器设备的，", .duty, "经本单位同意，并按规定交纳费用"⟩
theorem rule_6624395082bc_42 (e : Evidence) :
    (review check_6624395082bc_42 e = present check_6624395082bc_42.mode ↔ eligible check_6624395082bc_42 e ∧
      e.confirms check_6624395082bc_42.conduct = .yes ∧ e.refutes check_6624395082bc_42.conduct = .no) ∧
    (review check_6624395082bc_42 e = absent check_6624395082bc_42.mode ↔ eligible check_6624395082bc_42 e ∧
      e.confirms check_6624395082bc_42.conduct = .no ∧ e.refutes check_6624395082bc_42.conduct = .yes) ∧
    (review check_6624395082bc_42 e = .conflict ↔ eligible check_6624395082bc_42 e ∧
      e.confirms check_6624395082bc_42.conduct = .yes ∧ e.refutes check_6624395082bc_42.conduct = .yes) :=
  outcomes check_6624395082bc_42 e
example : tests check_6624395082bc_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839
原文节选
第五十八条（节选）　有本条第五项、第六项、第七项、第八项、第九项所列行为，情节严重的，可以暂扣从业资格证一至六个月。
可选事项正反记录核对
-/
def check_88b55be550a7_58 : Rule :=
  ⟨"有本条第五项、第六项、第七项、第八项、第九项所列行为，情节严重的，", .choice, "暂扣从业资格证一至六个月"⟩
theorem rule_88b55be550a7_58 (e : Evidence) :
    (review check_88b55be550a7_58 e = present check_88b55be550a7_58.mode ↔ eligible check_88b55be550a7_58 e ∧
      e.confirms check_88b55be550a7_58.conduct = .yes ∧ e.refutes check_88b55be550a7_58.conduct = .no) ∧
    (review check_88b55be550a7_58 e = absent check_88b55be550a7_58.mode ↔ eligible check_88b55be550a7_58 e ∧
      e.confirms check_88b55be550a7_58.conduct = .no ∧ e.refutes check_88b55be550a7_58.conduct = .yes) ∧
    (review check_88b55be550a7_58 e = .conflict ↔ eligible check_88b55be550a7_58 e ∧
      e.confirms check_88b55be550a7_58.conduct = .yes ∧ e.refutes check_88b55be550a7_58.conduct = .yes) :=
  outcomes check_88b55be550a7_58 e
example : tests check_88b55be550a7_58 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第二十二条（节选）　开发区管理机构应当根据工作需要，按照精简、统一、效能和事权、财权、人权相匹配的原则设置内设机构。
应为事项正反记录核对
-/
def check_520b224087ac_22 : Rule :=
  ⟨"开发区管理机构", .duty, "根据工作需要，按照精简、统一、效能和事权、财权、人权相匹配的原则设置内设机构"⟩
theorem rule_520b224087ac_22 (e : Evidence) :
    (review check_520b224087ac_22 e = present check_520b224087ac_22.mode ↔ eligible check_520b224087ac_22 e ∧
      e.confirms check_520b224087ac_22.conduct = .yes ∧ e.refutes check_520b224087ac_22.conduct = .no) ∧
    (review check_520b224087ac_22 e = absent check_520b224087ac_22.mode ↔ eligible check_520b224087ac_22 e ∧
      e.confirms check_520b224087ac_22.conduct = .no ∧ e.refutes check_520b224087ac_22.conduct = .yes) ∧
    (review check_520b224087ac_22 e = .conflict ↔ eligible check_520b224087ac_22 e ∧
      e.confirms check_520b224087ac_22.conduct = .yes ∧ e.refutes check_520b224087ac_22.conduct = .yes) :=
  outcomes check_520b224087ac_22 e
example : tests check_520b224087ac_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第二十八条（节选）　开发区所在地市、县人民政府及其有关部门应当在规划编制、要素供给、项目安排、招商引资、科技创新、基础设施建设、体制创新、政策实施等方面支持开发区的发展。
应为事项正反记录核对
-/
def check_520b224087ac_28 : Rule :=
  ⟨"开发区所在地市、县人民政府及其有关部门", .duty, "在规划编制、要素供给、项目安排、招商引资、科技创新、基础设施建设、体制创新、政策实施等方面支持开发区的发展"⟩
theorem rule_520b224087ac_28 (e : Evidence) :
    (review check_520b224087ac_28 e = present check_520b224087ac_28.mode ↔ eligible check_520b224087ac_28 e ∧
      e.confirms check_520b224087ac_28.conduct = .yes ∧ e.refutes check_520b224087ac_28.conduct = .no) ∧
    (review check_520b224087ac_28 e = absent check_520b224087ac_28.mode ↔ eligible check_520b224087ac_28 e ∧
      e.confirms check_520b224087ac_28.conduct = .no ∧ e.refutes check_520b224087ac_28.conduct = .yes) ∧
    (review check_520b224087ac_28 e = .conflict ↔ eligible check_520b224087ac_28 e ∧
      e.confirms check_520b224087ac_28.conduct = .yes ∧ e.refutes check_520b224087ac_28.conduct = .yes) :=
  outcomes check_520b224087ac_28 e
example : tests check_520b224087ac_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第十九条（节选）　民族教育专项资金必须专款专用。
应为事项正反记录核对
-/
def check_9c78eff26d9c_19 : Rule :=
  ⟨"民族教育专项资金", .duty, "专款专用"⟩
theorem rule_9c78eff26d9c_19 (e : Evidence) :
    (review check_9c78eff26d9c_19 e = present check_9c78eff26d9c_19.mode ↔ eligible check_9c78eff26d9c_19 e ∧
      e.confirms check_9c78eff26d9c_19.conduct = .yes ∧ e.refutes check_9c78eff26d9c_19.conduct = .no) ∧
    (review check_9c78eff26d9c_19 e = absent check_9c78eff26d9c_19.mode ↔ eligible check_9c78eff26d9c_19 e ∧
      e.confirms check_9c78eff26d9c_19.conduct = .no ∧ e.refutes check_9c78eff26d9c_19.conduct = .yes) ∧
    (review check_9c78eff26d9c_19 e = .conflict ↔ eligible check_9c78eff26d9c_19 e ∧
      e.confirms check_9c78eff26d9c_19.conduct = .yes ∧ e.refutes check_9c78eff26d9c_19.conduct = .yes) :=
  outcomes check_9c78eff26d9c_19 e
example : tests check_9c78eff26d9c_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935
原文节选
第三十二条（节选）　鼓励旅游经营者建立和完善旅游电子商务平台，开展旅游信息发布、查询、预订等服务，旅游经营者应当保证其信息真实、准确。
应为事项正反记录核对
-/
def check_590508e1bd80_32 : Rule :=
  ⟨"鼓励旅游经营者建立和完善旅游电子商务平台，开展旅游信息发布、查询、预订等服务，旅游经营者", .duty, "保证其信息真实、准确"⟩
theorem rule_590508e1bd80_32 (e : Evidence) :
    (review check_590508e1bd80_32 e = present check_590508e1bd80_32.mode ↔ eligible check_590508e1bd80_32 e ∧
      e.confirms check_590508e1bd80_32.conduct = .yes ∧ e.refutes check_590508e1bd80_32.conduct = .no) ∧
    (review check_590508e1bd80_32 e = absent check_590508e1bd80_32.mode ↔ eligible check_590508e1bd80_32 e ∧
      e.confirms check_590508e1bd80_32.conduct = .no ∧ e.refutes check_590508e1bd80_32.conduct = .yes) ∧
    (review check_590508e1bd80_32 e = .conflict ↔ eligible check_590508e1bd80_32 e ∧
      e.confirms check_590508e1bd80_32.conduct = .yes ∧ e.refutes check_590508e1bd80_32.conduct = .yes) :=
  outcomes check_590508e1bd80_32 e
example : tests check_590508e1bd80_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第三条（节选）　档案工作应当坚持和加强党的领导，全面贯彻党的路线方针政策和决策部署，健全党领导档案工作的制度机制，把党的领导贯彻到档案工作各方面和各环节。
应为事项正反记录核对
-/
def check_d721387f8041_3 : Rule :=
  ⟨"档案工作", .duty, "坚持和加强党的领导，全面贯彻党的路线方针政策和决策部署，健全党领导档案工作的制度机制，把党的领导贯彻到档案工作各方面和各环节"⟩
theorem rule_d721387f8041_3 (e : Evidence) :
    (review check_d721387f8041_3 e = present check_d721387f8041_3.mode ↔ eligible check_d721387f8041_3 e ∧
      e.confirms check_d721387f8041_3.conduct = .yes ∧ e.refutes check_d721387f8041_3.conduct = .no) ∧
    (review check_d721387f8041_3 e = absent check_d721387f8041_3.mode ↔ eligible check_d721387f8041_3 e ∧
      e.confirms check_d721387f8041_3.conduct = .no ∧ e.refutes check_d721387f8041_3.conduct = .yes) ∧
    (review check_d721387f8041_3 e = .conflict ↔ eligible check_d721387f8041_3 e ∧
      e.confirms check_d721387f8041_3.conduct = .yes ∧ e.refutes check_d721387f8041_3.conduct = .yes) :=
  outcomes check_d721387f8041_3 e
example : tests check_d721387f8041_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第二十六条（节选）　测绘地理信息项目出资人或者承担国家投资的测绘地理信息项目的单位，应当在项目验收完成后三个月内，按照规定向省自然资源主管部门汇交非基础测绘成果目录或者基础测绘成果副本。
应为事项正反记录核对
-/
def check_fa85c2912a87_26 : Rule :=
  ⟨"测绘地理信息项目出资人或者承担国家投资的测绘地理信息项目的单位，", .duty, "在项目验收完成后三个月内，按照规定向省自然资源主管部门汇交非基础测绘成果目录或者基础测绘成果副本"⟩
theorem rule_fa85c2912a87_26 (e : Evidence) :
    (review check_fa85c2912a87_26 e = present check_fa85c2912a87_26.mode ↔ eligible check_fa85c2912a87_26 e ∧
      e.confirms check_fa85c2912a87_26.conduct = .yes ∧ e.refutes check_fa85c2912a87_26.conduct = .no) ∧
    (review check_fa85c2912a87_26 e = absent check_fa85c2912a87_26.mode ↔ eligible check_fa85c2912a87_26 e ∧
      e.confirms check_fa85c2912a87_26.conduct = .no ∧ e.refutes check_fa85c2912a87_26.conduct = .yes) ∧
    (review check_fa85c2912a87_26 e = .conflict ↔ eligible check_fa85c2912a87_26 e ∧
      e.confirms check_fa85c2912a87_26.conduct = .yes ∧ e.refutes check_fa85c2912a87_26.conduct = .yes) :=
  outcomes check_fa85c2912a87_26 e
example : tests check_fa85c2912a87_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第五十五条（节选）　构成严重失信的，应当依法予以联合惩戒。
应为事项正反记录核对
-/
def check_7a9adcfda7c8_55 : Rule :=
  ⟨"构成严重失信的，", .duty, "依法予以联合惩戒"⟩
theorem rule_7a9adcfda7c8_55 (e : Evidence) :
    (review check_7a9adcfda7c8_55 e = present check_7a9adcfda7c8_55.mode ↔ eligible check_7a9adcfda7c8_55 e ∧
      e.confirms check_7a9adcfda7c8_55.conduct = .yes ∧ e.refutes check_7a9adcfda7c8_55.conduct = .no) ∧
    (review check_7a9adcfda7c8_55 e = absent check_7a9adcfda7c8_55.mode ↔ eligible check_7a9adcfda7c8_55 e ∧
      e.confirms check_7a9adcfda7c8_55.conduct = .no ∧ e.refutes check_7a9adcfda7c8_55.conduct = .yes) ∧
    (review check_7a9adcfda7c8_55 e = .conflict ↔ eligible check_7a9adcfda7c8_55 e ∧
      e.confirms check_7a9adcfda7c8_55.conduct = .yes ∧ e.refutes check_7a9adcfda7c8_55.conduct = .yes) :=
  outcomes check_7a9adcfda7c8_55 e
example : tests check_7a9adcfda7c8_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第十一条（节选）　从事渔业船舶设计、制造、改造的单位和个人，应当符合国家规定的条件，并遵守国家渔业船舶技术规则。
应为事项正反记录核对
-/
def check_4b4d8eff6f11_11 : Rule :=
  ⟨"从事渔业船舶设计、制造、改造的单位和个人，", .duty, "符合国家规定的条件，并遵守国家渔业船舶技术规则"⟩
theorem rule_4b4d8eff6f11_11 (e : Evidence) :
    (review check_4b4d8eff6f11_11 e = present check_4b4d8eff6f11_11.mode ↔ eligible check_4b4d8eff6f11_11 e ∧
      e.confirms check_4b4d8eff6f11_11.conduct = .yes ∧ e.refutes check_4b4d8eff6f11_11.conduct = .no) ∧
    (review check_4b4d8eff6f11_11 e = absent check_4b4d8eff6f11_11.mode ↔ eligible check_4b4d8eff6f11_11 e ∧
      e.confirms check_4b4d8eff6f11_11.conduct = .no ∧ e.refutes check_4b4d8eff6f11_11.conduct = .yes) ∧
    (review check_4b4d8eff6f11_11 e = .conflict ↔ eligible check_4b4d8eff6f11_11 e ∧
      e.confirms check_4b4d8eff6f11_11.conduct = .yes ∧ e.refutes check_4b4d8eff6f11_11.conduct = .yes) :=
  outcomes check_4b4d8eff6f11_11 e
example : tests check_4b4d8eff6f11_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第二十二条（节选）　省和滨海湿地所在地市、县、乡人民政府和自然资源、海洋主管部门应当严格管控围填滨海湿地。
应为事项正反记录核对
-/
def check_bf7631348d3d_22 : Rule :=
  ⟨"省和滨海湿地所在地市、县、乡人民政府和自然资源、海洋主管部门", .duty, "严格管控围填滨海湿地"⟩
theorem rule_bf7631348d3d_22 (e : Evidence) :
    (review check_bf7631348d3d_22 e = present check_bf7631348d3d_22.mode ↔ eligible check_bf7631348d3d_22 e ∧
      e.confirms check_bf7631348d3d_22.conduct = .yes ∧ e.refutes check_bf7631348d3d_22.conduct = .no) ∧
    (review check_bf7631348d3d_22 e = absent check_bf7631348d3d_22.mode ↔ eligible check_bf7631348d3d_22 e ∧
      e.confirms check_bf7631348d3d_22.conduct = .no ∧ e.refutes check_bf7631348d3d_22.conduct = .yes) ∧
    (review check_bf7631348d3d_22 e = .conflict ↔ eligible check_bf7631348d3d_22 e ∧
      e.confirms check_bf7631348d3d_22.conduct = .yes ∧ e.refutes check_bf7631348d3d_22.conduct = .yes) :=
  outcomes check_bf7631348d3d_22 e
example : tests check_bf7631348d3d_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第十二条（节选）　市人民政府应当依照行政许可法规定的审批期限，组织畜牧兽医、环保、建设等部门，依照本条例和畜禽定点屠宰厂设置方案进行审查，并征求省畜牧兽医行政主管部门的意见。
应为事项正反记录核对
-/
def check_c7178334f4ab_12 : Rule :=
  ⟨"市人民政府", .duty, "依照行政许可法规定的审批期限，组织畜牧兽医、环保、建设等部门，依照本条例和畜禽定点屠宰厂设置方案进行审查，并征求省畜牧兽医行政主管部门的意见"⟩
theorem rule_c7178334f4ab_12 (e : Evidence) :
    (review check_c7178334f4ab_12 e = present check_c7178334f4ab_12.mode ↔ eligible check_c7178334f4ab_12 e ∧
      e.confirms check_c7178334f4ab_12.conduct = .yes ∧ e.refutes check_c7178334f4ab_12.conduct = .no) ∧
    (review check_c7178334f4ab_12 e = absent check_c7178334f4ab_12.mode ↔ eligible check_c7178334f4ab_12 e ∧
      e.confirms check_c7178334f4ab_12.conduct = .no ∧ e.refutes check_c7178334f4ab_12.conduct = .yes) ∧
    (review check_c7178334f4ab_12 e = .conflict ↔ eligible check_c7178334f4ab_12 e ∧
      e.confirms check_c7178334f4ab_12.conduct = .yes ∧ e.refutes check_c7178334f4ab_12.conduct = .yes) :=
  outcomes check_c7178334f4ab_12 e
example : tests check_c7178334f4ab_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第九条（节选）　省、市、县人民政府及其部门、人民法院、人民检察院应当坚持源头治理，将预防矛盾纠纷贯穿于重大决策、行政执法、司法诉讼等全过程，减少矛盾纠纷的产生。
应为事项正反记录核对
-/
def check_6eb7027b236e_9 : Rule :=
  ⟨"省、市、县人民政府及其部门、人民法院、人民检察院", .duty, "坚持源头治理，将预防矛盾纠纷贯穿于重大决策、行政执法、司法诉讼等全过程，减少矛盾纠纷的产生"⟩
theorem rule_6eb7027b236e_9 (e : Evidence) :
    (review check_6eb7027b236e_9 e = present check_6eb7027b236e_9.mode ↔ eligible check_6eb7027b236e_9 e ∧
      e.confirms check_6eb7027b236e_9.conduct = .yes ∧ e.refutes check_6eb7027b236e_9.conduct = .no) ∧
    (review check_6eb7027b236e_9 e = absent check_6eb7027b236e_9.mode ↔ eligible check_6eb7027b236e_9 e ∧
      e.confirms check_6eb7027b236e_9.conduct = .no ∧ e.refutes check_6eb7027b236e_9.conduct = .yes) ∧
    (review check_6eb7027b236e_9 e = .conflict ↔ eligible check_6eb7027b236e_9 e ∧
      e.confirms check_6eb7027b236e_9.conduct = .yes ∧ e.refutes check_6eb7027b236e_9.conduct = .yes) :=
  outcomes check_6eb7027b236e_9 e
example : tests check_6eb7027b236e_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第五十三条（节选）　各类调解组织应当实行调解员回避制度。
应为事项正反记录核对
-/
def check_6eb7027b236e_53 : Rule :=
  ⟨"各类调解组织", .duty, "实行调解员回避制度"⟩
theorem rule_6eb7027b236e_53 (e : Evidence) :
    (review check_6eb7027b236e_53 e = present check_6eb7027b236e_53.mode ↔ eligible check_6eb7027b236e_53 e ∧
      e.confirms check_6eb7027b236e_53.conduct = .yes ∧ e.refutes check_6eb7027b236e_53.conduct = .no) ∧
    (review check_6eb7027b236e_53 e = absent check_6eb7027b236e_53.mode ↔ eligible check_6eb7027b236e_53 e ∧
      e.confirms check_6eb7027b236e_53.conduct = .no ∧ e.refutes check_6eb7027b236e_53.conduct = .yes) ∧
    (review check_6eb7027b236e_53 e = .conflict ↔ eligible check_6eb7027b236e_53 e ∧
      e.confirms check_6eb7027b236e_53.conduct = .yes ∧ e.refutes check_6eb7027b236e_53.conduct = .yes) :=
  outcomes check_6eb7027b236e_53 e
example : tests check_6eb7027b236e_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第二十六条（节选）　界桩和地面标志受法律保护，任何单位和个人不得移动或者损毁。
禁止事项正反记录核对
-/
def check_4d35f96b8c0c_26 : Rule :=
  ⟨"界桩和地面标志受法律保护，任何单位和个人", .ban, "移动或者损毁"⟩
theorem rule_4d35f96b8c0c_26 (e : Evidence) :
    (review check_4d35f96b8c0c_26 e = present check_4d35f96b8c0c_26.mode ↔ eligible check_4d35f96b8c0c_26 e ∧
      e.confirms check_4d35f96b8c0c_26.conduct = .yes ∧ e.refutes check_4d35f96b8c0c_26.conduct = .no) ∧
    (review check_4d35f96b8c0c_26 e = absent check_4d35f96b8c0c_26.mode ↔ eligible check_4d35f96b8c0c_26 e ∧
      e.confirms check_4d35f96b8c0c_26.conduct = .no ∧ e.refutes check_4d35f96b8c0c_26.conduct = .yes) ∧
    (review check_4d35f96b8c0c_26 e = .conflict ↔ eligible check_4d35f96b8c0c_26 e ∧
      e.confirms check_4d35f96b8c0c_26.conduct = .yes ∧ e.refutes check_4d35f96b8c0c_26.conduct = .yes) :=
  outcomes check_4d35f96b8c0c_26 e
example : tests check_4d35f96b8c0c_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第二十五条（节选）　学会、协会、研究会和基层组织所在单位应当为其开展工作提供必要的工作条件，保持专兼职人员队伍的相对稳定。
应为事项正反记录核对
-/
def check_a273af02f0cb_25 : Rule :=
  ⟨"学会、协会、研究会和基层组织所在单位", .duty, "为其开展工作提供必要的工作条件，保持专兼职人员队伍的相对稳定"⟩
theorem rule_a273af02f0cb_25 (e : Evidence) :
    (review check_a273af02f0cb_25 e = present check_a273af02f0cb_25.mode ↔ eligible check_a273af02f0cb_25 e ∧
      e.confirms check_a273af02f0cb_25.conduct = .yes ∧ e.refutes check_a273af02f0cb_25.conduct = .no) ∧
    (review check_a273af02f0cb_25 e = absent check_a273af02f0cb_25.mode ↔ eligible check_a273af02f0cb_25 e ∧
      e.confirms check_a273af02f0cb_25.conduct = .no ∧ e.refutes check_a273af02f0cb_25.conduct = .yes) ∧
    (review check_a273af02f0cb_25 e = .conflict ↔ eligible check_a273af02f0cb_25 e ∧
      e.confirms check_a273af02f0cb_25.conduct = .yes ∧ e.refutes check_a273af02f0cb_25.conduct = .yes) :=
  outcomes check_a273af02f0cb_25 e
example : tests check_a273af02f0cb_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第四十六条（节选）　职业学校、科研机构、企业应当通过协议明确职业教育产教融合中产生的科技成果归属，对完成、转化该项科技成果做出重要贡献的人员依法给予奖励和报酬。
应为事项正反记录核对
-/
def check_b0b24fbeb586_46 : Rule :=
  ⟨"职业学校、科研机构、企业", .duty, "通过协议明确职业教育产教融合中产生的科技成果归属，对完成、转化该项科技成果做出重要贡献的人员依法给予奖励和报酬"⟩
theorem rule_b0b24fbeb586_46 (e : Evidence) :
    (review check_b0b24fbeb586_46 e = present check_b0b24fbeb586_46.mode ↔ eligible check_b0b24fbeb586_46 e ∧
      e.confirms check_b0b24fbeb586_46.conduct = .yes ∧ e.refutes check_b0b24fbeb586_46.conduct = .no) ∧
    (review check_b0b24fbeb586_46 e = absent check_b0b24fbeb586_46.mode ↔ eligible check_b0b24fbeb586_46 e ∧
      e.confirms check_b0b24fbeb586_46.conduct = .no ∧ e.refutes check_b0b24fbeb586_46.conduct = .yes) ∧
    (review check_b0b24fbeb586_46 e = .conflict ↔ eligible check_b0b24fbeb586_46 e ∧
      e.confirms check_b0b24fbeb586_46.conduct = .yes ∧ e.refutes check_b0b24fbeb586_46.conduct = .yes) :=
  outcomes check_b0b24fbeb586_46 e
example : tests check_b0b24fbeb586_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第六条（节选）　县级以上人民政府人力资源社会保障行政部门，应当会同同级工会和企业方面代表，建立健全协调劳动关系三方机制。
应为事项正反记录核对
-/
def check_8c9a21e0286c_6 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门，", .duty, "会同同级工会和企业方面代表，建立健全协调劳动关系三方机制"⟩
theorem rule_8c9a21e0286c_6 (e : Evidence) :
    (review check_8c9a21e0286c_6 e = present check_8c9a21e0286c_6.mode ↔ eligible check_8c9a21e0286c_6 e ∧
      e.confirms check_8c9a21e0286c_6.conduct = .yes ∧ e.refutes check_8c9a21e0286c_6.conduct = .no) ∧
    (review check_8c9a21e0286c_6 e = absent check_8c9a21e0286c_6.mode ↔ eligible check_8c9a21e0286c_6 e ∧
      e.confirms check_8c9a21e0286c_6.conduct = .no ∧ e.refutes check_8c9a21e0286c_6.conduct = .yes) ∧
    (review check_8c9a21e0286c_6 e = .conflict ↔ eligible check_8c9a21e0286c_6 e ∧
      e.confirms check_8c9a21e0286c_6.conduct = .yes ∧ e.refutes check_8c9a21e0286c_6.conduct = .yes) :=
  outcomes check_8c9a21e0286c_6 e
example : tests check_8c9a21e0286c_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第二十条（节选）　用人单位制定、修改或者决定直接涉及职工切身利益的规章制度或者重大事项时，应当依法经职工代表大会或者全体职工讨论，提出方案和意见，与工会或者职工代表平等协商确定，并公示或者告知职工。
应为事项正反记录核对
-/
def check_8c9a21e0286c_20 : Rule :=
  ⟨"用人单位制定、修改或者决定直接涉及职工切身利益的规章制度或者重大事项时，", .duty, "依法经职工代表大会或者全体职工讨论，提出方案和意见，与工会或者职工代表平等协商确定，并公示或者告知职工"⟩
theorem rule_8c9a21e0286c_20 (e : Evidence) :
    (review check_8c9a21e0286c_20 e = present check_8c9a21e0286c_20.mode ↔ eligible check_8c9a21e0286c_20 e ∧
      e.confirms check_8c9a21e0286c_20.conduct = .yes ∧ e.refutes check_8c9a21e0286c_20.conduct = .no) ∧
    (review check_8c9a21e0286c_20 e = absent check_8c9a21e0286c_20.mode ↔ eligible check_8c9a21e0286c_20 e ∧
      e.confirms check_8c9a21e0286c_20.conduct = .no ∧ e.refutes check_8c9a21e0286c_20.conduct = .yes) ∧
    (review check_8c9a21e0286c_20 e = .conflict ↔ eligible check_8c9a21e0286c_20 e ∧
      e.confirms check_8c9a21e0286c_20.conduct = .yes ∧ e.refutes check_8c9a21e0286c_20.conduct = .yes) :=
  outcomes check_8c9a21e0286c_20 e
example : tests check_8c9a21e0286c_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第二十六条（节选）　国家机关节能工作应当作为政府节能绩效评估和考核制度的重要内容。
应为事项正反记录核对
-/
def check_4aae65160395_26 : Rule :=
  ⟨"国家机关节能工作", .duty, "作为政府节能绩效评估和考核制度的重要内容"⟩
theorem rule_4aae65160395_26 (e : Evidence) :
    (review check_4aae65160395_26 e = present check_4aae65160395_26.mode ↔ eligible check_4aae65160395_26 e ∧
      e.confirms check_4aae65160395_26.conduct = .yes ∧ e.refutes check_4aae65160395_26.conduct = .no) ∧
    (review check_4aae65160395_26 e = absent check_4aae65160395_26.mode ↔ eligible check_4aae65160395_26 e ∧
      e.confirms check_4aae65160395_26.conduct = .no ∧ e.refutes check_4aae65160395_26.conduct = .yes) ∧
    (review check_4aae65160395_26 e = .conflict ↔ eligible check_4aae65160395_26 e ∧
      e.confirms check_4aae65160395_26.conduct = .yes ∧ e.refutes check_4aae65160395_26.conduct = .yes) :=
  outcomes check_4aae65160395_26 e
example : tests check_4aae65160395_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第二十二条（节选）　中介服务机构应当依法具备相应资质、技术水平和执业人员。
应为事项正反记录核对
-/
def check_01a393f85d34_22 : Rule :=
  ⟨"中介服务机构", .duty, "依法具备相应资质、技术水平和执业人员"⟩
theorem rule_01a393f85d34_22 (e : Evidence) :
    (review check_01a393f85d34_22 e = present check_01a393f85d34_22.mode ↔ eligible check_01a393f85d34_22 e ∧
      e.confirms check_01a393f85d34_22.conduct = .yes ∧ e.refutes check_01a393f85d34_22.conduct = .no) ∧
    (review check_01a393f85d34_22 e = absent check_01a393f85d34_22.mode ↔ eligible check_01a393f85d34_22 e ∧
      e.confirms check_01a393f85d34_22.conduct = .no ∧ e.refutes check_01a393f85d34_22.conduct = .yes) ∧
    (review check_01a393f85d34_22 e = .conflict ↔ eligible check_01a393f85d34_22 e ∧
      e.confirms check_01a393f85d34_22.conduct = .yes ∧ e.refutes check_01a393f85d34_22.conduct = .yes) :=
  outcomes check_01a393f85d34_22 e
example : tests check_01a393f85d34_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第十一条（节选）　实行行政执法人员资格制度，没有取得执法资格的人员不得从事行政执法工作。
禁止事项正反记录核对
-/
def check_3c0159d4cd24_11 : Rule :=
  ⟨"实行行政执法人员资格制度，没有取得执法资格的人员", .ban, "从事行政执法工作"⟩
theorem rule_3c0159d4cd24_11 (e : Evidence) :
    (review check_3c0159d4cd24_11 e = present check_3c0159d4cd24_11.mode ↔ eligible check_3c0159d4cd24_11 e ∧
      e.confirms check_3c0159d4cd24_11.conduct = .yes ∧ e.refutes check_3c0159d4cd24_11.conduct = .no) ∧
    (review check_3c0159d4cd24_11 e = absent check_3c0159d4cd24_11.mode ↔ eligible check_3c0159d4cd24_11 e ∧
      e.confirms check_3c0159d4cd24_11.conduct = .no ∧ e.refutes check_3c0159d4cd24_11.conduct = .yes) ∧
    (review check_3c0159d4cd24_11 e = .conflict ↔ eligible check_3c0159d4cd24_11 e ∧
      e.confirms check_3c0159d4cd24_11.conduct = .yes ∧ e.refutes check_3c0159d4cd24_11.conduct = .yes) :=
  outcomes check_3c0159d4cd24_11 e
example : tests check_3c0159d4cd24_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第十四条（节选）　没有法律、法规、规章的规定，行政执法机关不得作出限制公民、法人和其他组织合法权利或者增加公民、法人和其他组织义务的决定。
禁止事项正反记录核对
-/
def check_3c0159d4cd24_14 : Rule :=
  ⟨"没有法律、法规、规章的规定，行政执法机关", .ban, "作出限制公民、法人和其他组织合法权利或者增加公民、法人和其他组织义务的决定"⟩
theorem rule_3c0159d4cd24_14 (e : Evidence) :
    (review check_3c0159d4cd24_14 e = present check_3c0159d4cd24_14.mode ↔ eligible check_3c0159d4cd24_14 e ∧
      e.confirms check_3c0159d4cd24_14.conduct = .yes ∧ e.refutes check_3c0159d4cd24_14.conduct = .no) ∧
    (review check_3c0159d4cd24_14 e = absent check_3c0159d4cd24_14.mode ↔ eligible check_3c0159d4cd24_14 e ∧
      e.confirms check_3c0159d4cd24_14.conduct = .no ∧ e.refutes check_3c0159d4cd24_14.conduct = .yes) ∧
    (review check_3c0159d4cd24_14 e = .conflict ↔ eligible check_3c0159d4cd24_14 e ∧
      e.confirms check_3c0159d4cd24_14.conduct = .yes ∧ e.refutes check_3c0159d4cd24_14.conduct = .yes) :=
  outcomes check_3c0159d4cd24_14 e
example : tests check_3c0159d4cd24_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第二十六条（节选）　商品经营活动中，商品量短缺的，必须给予补足缺量或者补偿损失。
应为事项正反记录核对
-/
def check_f7b27afeea21_26 : Rule :=
  ⟨"商品经营活动中，商品量短缺的，", .duty, "给予补足缺量或者补偿损失"⟩
theorem rule_f7b27afeea21_26 (e : Evidence) :
    (review check_f7b27afeea21_26 e = present check_f7b27afeea21_26.mode ↔ eligible check_f7b27afeea21_26 e ∧
      e.confirms check_f7b27afeea21_26.conduct = .yes ∧ e.refutes check_f7b27afeea21_26.conduct = .no) ∧
    (review check_f7b27afeea21_26 e = absent check_f7b27afeea21_26.mode ↔ eligible check_f7b27afeea21_26 e ∧
      e.confirms check_f7b27afeea21_26.conduct = .no ∧ e.refutes check_f7b27afeea21_26.conduct = .yes) ∧
    (review check_f7b27afeea21_26 e = .conflict ↔ eligible check_f7b27afeea21_26 e ∧
      e.confirms check_f7b27afeea21_26.conduct = .yes ∧ e.refutes check_f7b27afeea21_26.conduct = .yes) :=
  outcomes check_f7b27afeea21_26 e
example : tests check_f7b27afeea21_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第二十七条（节选）　各级计量行政部门应当对与国民经济及人民群众生活关系较大计量违法行为进行重点监督。
应为事项正反记录核对
-/
def check_f7b27afeea21_27 : Rule :=
  ⟨"各级计量行政部门", .duty, "对与国民经济及人民群众生活关系较大计量违法行为进行重点监督"⟩
theorem rule_f7b27afeea21_27 (e : Evidence) :
    (review check_f7b27afeea21_27 e = present check_f7b27afeea21_27.mode ↔ eligible check_f7b27afeea21_27 e ∧
      e.confirms check_f7b27afeea21_27.conduct = .yes ∧ e.refutes check_f7b27afeea21_27.conduct = .no) ∧
    (review check_f7b27afeea21_27 e = absent check_f7b27afeea21_27.mode ↔ eligible check_f7b27afeea21_27 e ∧
      e.confirms check_f7b27afeea21_27.conduct = .no ∧ e.refutes check_f7b27afeea21_27.conduct = .yes) ∧
    (review check_f7b27afeea21_27 e = .conflict ↔ eligible check_f7b27afeea21_27 e ∧
      e.confirms check_f7b27afeea21_27.conduct = .yes ∧ e.refutes check_f7b27afeea21_27.conduct = .yes) :=
  outcomes check_f7b27afeea21_27 e
example : tests check_f7b27afeea21_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第二十四条（节选）　任何单位和个人不得向通行车辆收费。
禁止事项正反记录核对
-/
def check_1d06e046d1dc_24 : Rule :=
  ⟨"任何单位和个人", .ban, "向通行车辆收费"⟩
theorem rule_1d06e046d1dc_24 (e : Evidence) :
    (review check_1d06e046d1dc_24 e = present check_1d06e046d1dc_24.mode ↔ eligible check_1d06e046d1dc_24 e ∧
      e.confirms check_1d06e046d1dc_24.conduct = .yes ∧ e.refutes check_1d06e046d1dc_24.conduct = .no) ∧
    (review check_1d06e046d1dc_24 e = absent check_1d06e046d1dc_24.mode ↔ eligible check_1d06e046d1dc_24 e ∧
      e.confirms check_1d06e046d1dc_24.conduct = .no ∧ e.refutes check_1d06e046d1dc_24.conduct = .yes) ∧
    (review check_1d06e046d1dc_24 e = .conflict ↔ eligible check_1d06e046d1dc_24 e ∧
      e.confirms check_1d06e046d1dc_24.conduct = .yes ∧ e.refutes check_1d06e046d1dc_24.conduct = .yes) :=
  outcomes check_1d06e046d1dc_24 e
example : tests check_1d06e046d1dc_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第十八条（节选）　铁路线路安全保护区划定并公告完成后，铁路建设单位或者铁路运输企业依法在安全保护区内设立标桩，铁路沿线市、县人民政府有关部门应当予以协助。
应为事项正反记录核对
-/
def check_6c13638bc8ac_18 : Rule :=
  ⟨"铁路线路安全保护区划定并公告完成后，铁路建设单位或者铁路运输企业依法在安全保护区内设立标桩，铁路沿线市、县人民政府有关部门", .duty, "予以协助"⟩
theorem rule_6c13638bc8ac_18 (e : Evidence) :
    (review check_6c13638bc8ac_18 e = present check_6c13638bc8ac_18.mode ↔ eligible check_6c13638bc8ac_18 e ∧
      e.confirms check_6c13638bc8ac_18.conduct = .yes ∧ e.refutes check_6c13638bc8ac_18.conduct = .no) ∧
    (review check_6c13638bc8ac_18 e = absent check_6c13638bc8ac_18.mode ↔ eligible check_6c13638bc8ac_18 e ∧
      e.confirms check_6c13638bc8ac_18.conduct = .no ∧ e.refutes check_6c13638bc8ac_18.conduct = .yes) ∧
    (review check_6c13638bc8ac_18 e = .conflict ↔ eligible check_6c13638bc8ac_18 e ∧
      e.confirms check_6c13638bc8ac_18.conduct = .yes ∧ e.refutes check_6c13638bc8ac_18.conduct = .yes) :=
  outcomes check_6c13638bc8ac_18 e
example : tests check_6c13638bc8ac_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第三十六条（节选）　任何单位和个人不得伪造、涂改、倒卖、出租、出借、转让许可证或者登记备案卡。
禁止事项正反记录核对
-/
def check_7eb974fe22eb_36 : Rule :=
  ⟨"任何单位和个人", .ban, "伪造、涂改、倒卖、出租、出借、转让许可证或者登记备案卡"⟩
theorem rule_7eb974fe22eb_36 (e : Evidence) :
    (review check_7eb974fe22eb_36 e = present check_7eb974fe22eb_36.mode ↔ eligible check_7eb974fe22eb_36 e ∧
      e.confirms check_7eb974fe22eb_36.conduct = .yes ∧ e.refutes check_7eb974fe22eb_36.conduct = .no) ∧
    (review check_7eb974fe22eb_36 e = absent check_7eb974fe22eb_36.mode ↔ eligible check_7eb974fe22eb_36 e ∧
      e.confirms check_7eb974fe22eb_36.conduct = .no ∧ e.refutes check_7eb974fe22eb_36.conduct = .yes) ∧
    (review check_7eb974fe22eb_36 e = .conflict ↔ eligible check_7eb974fe22eb_36 e ∧
      e.confirms check_7eb974fe22eb_36.conduct = .yes ∧ e.refutes check_7eb974fe22eb_36.conduct = .yes) :=
  outcomes check_7eb974fe22eb_36 e
example : tests check_7eb974fe22eb_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
