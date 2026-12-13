import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第三十四条（节选）　有关机关辞退由市人大常委会任命的国家机关工作人员，应当在市人大常委会免去或者撤销其职务后再办理辞退手续。
应为事项正反记录核对
-/
def check_fd803b1c39d5_34 : Rule :=
  ⟨"有关机关辞退由市人大常委会任命的国家机关工作人员，", .duty, "在市人大常委会免去或者撤销其职务后再办理辞退手续"⟩
theorem rule_fd803b1c39d5_34 (e : Evidence) :
    (review check_fd803b1c39d5_34 e = present check_fd803b1c39d5_34.mode ↔ eligible check_fd803b1c39d5_34 e ∧
      e.confirms check_fd803b1c39d5_34.conduct = .yes ∧ e.refutes check_fd803b1c39d5_34.conduct = .no) ∧
    (review check_fd803b1c39d5_34 e = absent check_fd803b1c39d5_34.mode ↔ eligible check_fd803b1c39d5_34 e ∧
      e.confirms check_fd803b1c39d5_34.conduct = .no ∧ e.refutes check_fd803b1c39d5_34.conduct = .yes) ∧
    (review check_fd803b1c39d5_34 e = .conflict ↔ eligible check_fd803b1c39d5_34 e ∧
      e.confirms check_fd803b1c39d5_34.conduct = .yes ∧ e.refutes check_fd803b1c39d5_34.conduct = .yes) :=
  outcomes check_fd803b1c39d5_34 e
example : tests check_fd803b1c39d5_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第四条（节选）　市场主体应当遵守法律、法规，履行法定义务，恪守社会公德和商业道德，诚实守信、公平竞争，共创健康有序的营商环境。
应为事项正反记录核对
-/
def check_aafa900937ca_4 : Rule :=
  ⟨"市场主体", .duty, "遵守法律、法规，履行法定义务，恪守社会公德和商业道德，诚实守信、公平竞争，共创健康有序的营商环境"⟩
theorem rule_aafa900937ca_4 (e : Evidence) :
    (review check_aafa900937ca_4 e = present check_aafa900937ca_4.mode ↔ eligible check_aafa900937ca_4 e ∧
      e.confirms check_aafa900937ca_4.conduct = .yes ∧ e.refutes check_aafa900937ca_4.conduct = .no) ∧
    (review check_aafa900937ca_4 e = absent check_aafa900937ca_4.mode ↔ eligible check_aafa900937ca_4 e ∧
      e.confirms check_aafa900937ca_4.conduct = .no ∧ e.refutes check_aafa900937ca_4.conduct = .yes) ∧
    (review check_aafa900937ca_4 e = .conflict ↔ eligible check_aafa900937ca_4 e ∧
      e.confirms check_aafa900937ca_4.conduct = .yes ∧ e.refutes check_aafa900937ca_4.conduct = .yes) :=
  outcomes check_aafa900937ca_4 e
example : tests check_aafa900937ca_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第四十四条（节选）　区域评估的费用不得由市场主体承担。
禁止事项正反记录核对
-/
def check_aafa900937ca_44 : Rule :=
  ⟨"区域评估的费用", .ban, "由市场主体承担"⟩
theorem rule_aafa900937ca_44 (e : Evidence) :
    (review check_aafa900937ca_44 e = present check_aafa900937ca_44.mode ↔ eligible check_aafa900937ca_44 e ∧
      e.confirms check_aafa900937ca_44.conduct = .yes ∧ e.refutes check_aafa900937ca_44.conduct = .no) ∧
    (review check_aafa900937ca_44 e = absent check_aafa900937ca_44.mode ↔ eligible check_aafa900937ca_44 e ∧
      e.confirms check_aafa900937ca_44.conduct = .no ∧ e.refutes check_aafa900937ca_44.conduct = .yes) ∧
    (review check_aafa900937ca_44 e = .conflict ↔ eligible check_aafa900937ca_44 e ∧
      e.confirms check_aafa900937ca_44.conduct = .yes ∧ e.refutes check_aafa900937ca_44.conduct = .yes) :=
  outcomes check_aafa900937ca_44 e
example : tests check_aafa900937ca_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第三十一条（节选）　供水单位可以委托物业服务人代收水费。
可选事项正反记录核对
-/
def check_2b41c3236617_31 : Rule :=
  ⟨"供水单位", .choice, "委托物业服务人代收水费"⟩
theorem rule_2b41c3236617_31 (e : Evidence) :
    (review check_2b41c3236617_31 e = present check_2b41c3236617_31.mode ↔ eligible check_2b41c3236617_31 e ∧
      e.confirms check_2b41c3236617_31.conduct = .yes ∧ e.refutes check_2b41c3236617_31.conduct = .no) ∧
    (review check_2b41c3236617_31 e = absent check_2b41c3236617_31.mode ↔ eligible check_2b41c3236617_31 e ∧
      e.confirms check_2b41c3236617_31.conduct = .no ∧ e.refutes check_2b41c3236617_31.conduct = .yes) ∧
    (review check_2b41c3236617_31 e = .conflict ↔ eligible check_2b41c3236617_31 e ∧
      e.confirms check_2b41c3236617_31.conduct = .yes ∧ e.refutes check_2b41c3236617_31.conduct = .yes) :=
  outcomes check_2b41c3236617_31 e
example : tests check_2b41c3236617_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市促进旅游业融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db92eb5777d88
原文节选
第三条（节选）　本市旅游业融合发展应当坚持文化为魂、商业筑基、旅游引流、体育聚势，突出守正创新、科技赋能、多元共生、主客同享，拓展国内国际市场，推动构建文商旅体深度融合高质量发展体系。
应为事项正反记录核对
-/
def check_81eb5e09953f_3 : Rule :=
  ⟨"本市旅游业融合发展", .duty, "坚持文化为魂、商业筑基、旅游引流、体育聚势，突出守正创新、科技赋能、多元共生、主客同享，拓展国内国际市场，推动构建文商旅体深度融合高质量发展体系"⟩
theorem rule_81eb5e09953f_3 (e : Evidence) :
    (review check_81eb5e09953f_3 e = present check_81eb5e09953f_3.mode ↔ eligible check_81eb5e09953f_3 e ∧
      e.confirms check_81eb5e09953f_3.conduct = .yes ∧ e.refutes check_81eb5e09953f_3.conduct = .no) ∧
    (review check_81eb5e09953f_3 e = absent check_81eb5e09953f_3.mode ↔ eligible check_81eb5e09953f_3 e ∧
      e.confirms check_81eb5e09953f_3.conduct = .no ∧ e.refutes check_81eb5e09953f_3.conduct = .yes) ∧
    (review check_81eb5e09953f_3 e = .conflict ↔ eligible check_81eb5e09953f_3 e ∧
      e.confirms check_81eb5e09953f_3.conduct = .yes ∧ e.refutes check_81eb5e09953f_3.conduct = .yes) :=
  outcomes check_81eb5e09953f_3 e
example : tests check_81eb5e09953f_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第十八条（节选）　居家养老服务应当以居家生活的老年人的服务需求为导向，坚持政府引导、保障基本、社会参与、市场运作、自愿选择、就近便利、安全优质的原则。
应为事项正反记录核对
-/
def check_f429f881d0e9_18 : Rule :=
  ⟨"居家养老服务", .duty, "以居家生活的老年人的服务需求为导向，坚持政府引导、保障基本、社会参与、市场运作、自愿选择、就近便利、安全优质的原则"⟩
theorem rule_f429f881d0e9_18 (e : Evidence) :
    (review check_f429f881d0e9_18 e = present check_f429f881d0e9_18.mode ↔ eligible check_f429f881d0e9_18 e ∧
      e.confirms check_f429f881d0e9_18.conduct = .yes ∧ e.refutes check_f429f881d0e9_18.conduct = .no) ∧
    (review check_f429f881d0e9_18 e = absent check_f429f881d0e9_18.mode ↔ eligible check_f429f881d0e9_18 e ∧
      e.confirms check_f429f881d0e9_18.conduct = .no ∧ e.refutes check_f429f881d0e9_18.conduct = .yes) ∧
    (review check_f429f881d0e9_18 e = .conflict ↔ eligible check_f429f881d0e9_18 e ∧
      e.confirms check_f429f881d0e9_18.conduct = .yes ∧ e.refutes check_f429f881d0e9_18.conduct = .yes) :=
  outcomes check_f429f881d0e9_18 e
example : tests check_f429f881d0e9_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第十一条（节选）　专家咨询委员会应当由历史、文化、建筑、规划、景观园林、自然资源、经济、法律等方面专家组成。
应为事项正反记录核对
-/
def check_9df9ff1376d5_11 : Rule :=
  ⟨"专家咨询委员会", .duty, "由历史、文化、建筑、规划、景观园林、自然资源、经济、法律等方面专家组成"⟩
theorem rule_9df9ff1376d5_11 (e : Evidence) :
    (review check_9df9ff1376d5_11 e = present check_9df9ff1376d5_11.mode ↔ eligible check_9df9ff1376d5_11 e ∧
      e.confirms check_9df9ff1376d5_11.conduct = .yes ∧ e.refutes check_9df9ff1376d5_11.conduct = .no) ∧
    (review check_9df9ff1376d5_11 e = absent check_9df9ff1376d5_11.mode ↔ eligible check_9df9ff1376d5_11 e ∧
      e.confirms check_9df9ff1376d5_11.conduct = .no ∧ e.refutes check_9df9ff1376d5_11.conduct = .yes) ∧
    (review check_9df9ff1376d5_11 e = .conflict ↔ eligible check_9df9ff1376d5_11 e ∧
      e.confirms check_9df9ff1376d5_11.conduct = .yes ∧ e.refutes check_9df9ff1376d5_11.conduct = .yes) :=
  outcomes check_9df9ff1376d5_11 e
example : tests check_9df9ff1376d5_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第六条（节选）　地方立法应当从实际出发，适应经济社会发展和全面深化改革要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_13842227fe27_6 : Rule :=
  ⟨"地方立法", .duty, "从实际出发，适应经济社会发展和全面深化改革要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_13842227fe27_6 (e : Evidence) :
    (review check_13842227fe27_6 e = present check_13842227fe27_6.mode ↔ eligible check_13842227fe27_6 e ∧
      e.confirms check_13842227fe27_6.conduct = .yes ∧ e.refutes check_13842227fe27_6.conduct = .no) ∧
    (review check_13842227fe27_6 e = absent check_13842227fe27_6.mode ↔ eligible check_13842227fe27_6 e ∧
      e.confirms check_13842227fe27_6.conduct = .no ∧ e.refutes check_13842227fe27_6.conduct = .yes) ∧
    (review check_13842227fe27_6 e = .conflict ↔ eligible check_13842227fe27_6 e ∧
      e.confirms check_13842227fe27_6.conduct = .yes ∧ e.refutes check_13842227fe27_6.conduct = .yes) :=
  outcomes check_13842227fe27_6 e
example : tests check_13842227fe27_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_13842227fe27_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_13842227fe27_8 (e : Evidence) :
    (review check_13842227fe27_8 e = present check_13842227fe27_8.mode ↔ eligible check_13842227fe27_8 e ∧
      e.confirms check_13842227fe27_8.conduct = .yes ∧ e.refutes check_13842227fe27_8.conduct = .no) ∧
    (review check_13842227fe27_8 e = absent check_13842227fe27_8.mode ↔ eligible check_13842227fe27_8 e ∧
      e.confirms check_13842227fe27_8.conduct = .no ∧ e.refutes check_13842227fe27_8.conduct = .yes) ∧
    (review check_13842227fe27_8 e = .conflict ↔ eligible check_13842227fe27_8 e ∧
      e.confirms check_13842227fe27_8.conduct = .yes ∧ e.refutes check_13842227fe27_8.conduct = .yes) :=
  outcomes check_13842227fe27_8 e
example : tests check_13842227fe27_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第六十二条（节选）　对报送备案的规章、审查要求、审查建议，有关专门委员会、常务委员会工作机构应当同步审查研究，提出书面审查意见送常务委员会法制工作机构。
应为事项正反记录核对
-/
def check_13842227fe27_62 : Rule :=
  ⟨"对报送备案的规章、审查要求、审查建议，有关专门委员会、常务委员会工作机构", .duty, "同步审查研究，提出书面审查意见送常务委员会法制工作机构"⟩
theorem rule_13842227fe27_62 (e : Evidence) :
    (review check_13842227fe27_62 e = present check_13842227fe27_62.mode ↔ eligible check_13842227fe27_62 e ∧
      e.confirms check_13842227fe27_62.conduct = .yes ∧ e.refutes check_13842227fe27_62.conduct = .no) ∧
    (review check_13842227fe27_62 e = absent check_13842227fe27_62.mode ↔ eligible check_13842227fe27_62 e ∧
      e.confirms check_13842227fe27_62.conduct = .no ∧ e.refutes check_13842227fe27_62.conduct = .yes) ∧
    (review check_13842227fe27_62 e = .conflict ↔ eligible check_13842227fe27_62 e ∧
      e.confirms check_13842227fe27_62.conduct = .yes ∧ e.refutes check_13842227fe27_62.conduct = .yes) :=
  outcomes check_13842227fe27_62 e
example : tests check_13842227fe27_62 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第六十九条（节选）　法规修改的，应当公布新的文本。
应为事项正反记录核对
-/
def check_13842227fe27_69 : Rule :=
  ⟨"法规修改的，", .duty, "公布新的文本"⟩
theorem rule_13842227fe27_69 (e : Evidence) :
    (review check_13842227fe27_69 e = present check_13842227fe27_69.mode ↔ eligible check_13842227fe27_69 e ∧
      e.confirms check_13842227fe27_69.conduct = .yes ∧ e.refutes check_13842227fe27_69.conduct = .no) ∧
    (review check_13842227fe27_69 e = absent check_13842227fe27_69.mode ↔ eligible check_13842227fe27_69 e ∧
      e.confirms check_13842227fe27_69.conduct = .no ∧ e.refutes check_13842227fe27_69.conduct = .yes) ∧
    (review check_13842227fe27_69 e = .conflict ↔ eligible check_13842227fe27_69 e ∧
      e.confirms check_13842227fe27_69.conduct = .yes ∧ e.refutes check_13842227fe27_69.conduct = .yes) :=
  outcomes check_13842227fe27_69 e
example : tests check_13842227fe27_69 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第四十三条（节选）　以划拨方式提供国有土地使用权的建设项目，建设单位应当在取得选址意见书二年内，向城乡规划主管部门申请并取得建设用地规划许可证。
应为事项正反记录核对
-/
def check_e8fa2328d344_43 : Rule :=
  ⟨"以划拨方式提供国有土地使用权的建设项目，建设单位", .duty, "在取得选址意见书二年内，向城乡规划主管部门申请并取得建设用地规划许可证"⟩
theorem rule_e8fa2328d344_43 (e : Evidence) :
    (review check_e8fa2328d344_43 e = present check_e8fa2328d344_43.mode ↔ eligible check_e8fa2328d344_43 e ∧
      e.confirms check_e8fa2328d344_43.conduct = .yes ∧ e.refutes check_e8fa2328d344_43.conduct = .no) ∧
    (review check_e8fa2328d344_43 e = absent check_e8fa2328d344_43.mode ↔ eligible check_e8fa2328d344_43 e ∧
      e.confirms check_e8fa2328d344_43.conduct = .no ∧ e.refutes check_e8fa2328d344_43.conduct = .yes) ∧
    (review check_e8fa2328d344_43 e = .conflict ↔ eligible check_e8fa2328d344_43 e ∧
      e.confirms check_e8fa2328d344_43.conduct = .yes ∧ e.refutes check_e8fa2328d344_43.conduct = .yes) :=
  outcomes check_e8fa2328d344_43 e
example : tests check_e8fa2328d344_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第三十二条（节选）　人文景观风貌保护应当展现成都地域特色、人文精神、时代特征和艺术品位。
应为事项正反记录核对
-/
def check_9bd4cf5abcf3_32 : Rule :=
  ⟨"人文景观风貌保护", .duty, "展现成都地域特色、人文精神、时代特征和艺术品位"⟩
theorem rule_9bd4cf5abcf3_32 (e : Evidence) :
    (review check_9bd4cf5abcf3_32 e = present check_9bd4cf5abcf3_32.mode ↔ eligible check_9bd4cf5abcf3_32 e ∧
      e.confirms check_9bd4cf5abcf3_32.conduct = .yes ∧ e.refutes check_9bd4cf5abcf3_32.conduct = .no) ∧
    (review check_9bd4cf5abcf3_32 e = absent check_9bd4cf5abcf3_32.mode ↔ eligible check_9bd4cf5abcf3_32 e ∧
      e.confirms check_9bd4cf5abcf3_32.conduct = .no ∧ e.refutes check_9bd4cf5abcf3_32.conduct = .yes) ∧
    (review check_9bd4cf5abcf3_32 e = .conflict ↔ eligible check_9bd4cf5abcf3_32 e ∧
      e.confirms check_9bd4cf5abcf3_32.conduct = .yes ∧ e.refutes check_9bd4cf5abcf3_32.conduct = .yes) :=
  outcomes check_9bd4cf5abcf3_32 e
example : tests check_9bd4cf5abcf3_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第二十四条（节选）　区域综合性城市更新项目应当坚持留改建相结合、片区统筹推进，采取保护利用、改造提升、拆除新建等方式实施，通过存量资源改造利用、配套设施完善提升、低效产业转型升级、历史文化保护传承、生态空间修复等城市更新活动，优化城市空间格局，提升城市整体功能。
应为事项正反记录核对
-/
def check_8b551e7085db_24 : Rule :=
  ⟨"区域综合性城市更新项目", .duty, "坚持留改建相结合、片区统筹推进，采取保护利用、改造提升、拆除新建等方式实施，通过存量资源改造利用、配套设施完善提升、低效产业转型升级、历史文化保护传承、生态空间修复等城市更新活动，优化城市空间格局，提升城市整体功能"⟩
theorem rule_8b551e7085db_24 (e : Evidence) :
    (review check_8b551e7085db_24 e = present check_8b551e7085db_24.mode ↔ eligible check_8b551e7085db_24 e ∧
      e.confirms check_8b551e7085db_24.conduct = .yes ∧ e.refutes check_8b551e7085db_24.conduct = .no) ∧
    (review check_8b551e7085db_24 e = absent check_8b551e7085db_24.mode ↔ eligible check_8b551e7085db_24 e ∧
      e.confirms check_8b551e7085db_24.conduct = .no ∧ e.refutes check_8b551e7085db_24.conduct = .yes) ∧
    (review check_8b551e7085db_24 e = .conflict ↔ eligible check_8b551e7085db_24 e ∧
      e.confirms check_8b551e7085db_24.conduct = .yes ∧ e.refutes check_8b551e7085db_24.conduct = .yes) :=
  outcomes check_8b551e7085db_24 e
example : tests check_8b551e7085db_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第十四条（节选）　城市照明专项规划确定的暗夜保护区域应当严格限制设置景观照明设施。
应为事项正反记录核对
-/
def check_3c7f56a488ab_14 : Rule :=
  ⟨"城市照明专项规划确定的暗夜保护区域", .duty, "严格限制设置景观照明设施"⟩
theorem rule_3c7f56a488ab_14 (e : Evidence) :
    (review check_3c7f56a488ab_14 e = present check_3c7f56a488ab_14.mode ↔ eligible check_3c7f56a488ab_14 e ∧
      e.confirms check_3c7f56a488ab_14.conduct = .yes ∧ e.refutes check_3c7f56a488ab_14.conduct = .no) ∧
    (review check_3c7f56a488ab_14 e = absent check_3c7f56a488ab_14.mode ↔ eligible check_3c7f56a488ab_14 e ∧
      e.confirms check_3c7f56a488ab_14.conduct = .no ∧ e.refutes check_3c7f56a488ab_14.conduct = .yes) ∧
    (review check_3c7f56a488ab_14 e = .conflict ↔ eligible check_3c7f56a488ab_14 e ∧
      e.confirms check_3c7f56a488ab_14.conduct = .yes ∧ e.refutes check_3c7f56a488ab_14.conduct = .yes) :=
  outcomes check_3c7f56a488ab_14 e
example : tests check_3c7f56a488ab_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第二十二条（节选）　维护主体可以采取购买服务等方式确定具体实施维护的单位。
可选事项正反记录核对
-/
def check_3c7f56a488ab_22 : Rule :=
  ⟨"维护主体", .choice, "采取购买服务等方式确定具体实施维护的单位"⟩
theorem rule_3c7f56a488ab_22 (e : Evidence) :
    (review check_3c7f56a488ab_22 e = present check_3c7f56a488ab_22.mode ↔ eligible check_3c7f56a488ab_22 e ∧
      e.confirms check_3c7f56a488ab_22.conduct = .yes ∧ e.refutes check_3c7f56a488ab_22.conduct = .no) ∧
    (review check_3c7f56a488ab_22 e = absent check_3c7f56a488ab_22.mode ↔ eligible check_3c7f56a488ab_22 e ∧
      e.confirms check_3c7f56a488ab_22.conduct = .no ∧ e.refutes check_3c7f56a488ab_22.conduct = .yes) ∧
    (review check_3c7f56a488ab_22 e = .conflict ↔ eligible check_3c7f56a488ab_22 e ∧
      e.confirms check_3c7f56a488ab_22.conduct = .yes ∧ e.refutes check_3c7f56a488ab_22.conduct = .yes) :=
  outcomes check_3c7f56a488ab_22 e
example : tests check_3c7f56a488ab_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第五十七条（节选）　依法不需要办理许可手续的，建设、施工单位应当将安全保护方案书面征求城市轨道交通运营单位的意见。
应为事项正反记录核对
-/
def check_41d7b33bcc53_57 : Rule :=
  ⟨"依法不需要办理许可手续的，建设、施工单位", .duty, "将安全保护方案书面征求城市轨道交通运营单位的意见"⟩
theorem rule_41d7b33bcc53_57 (e : Evidence) :
    (review check_41d7b33bcc53_57 e = present check_41d7b33bcc53_57.mode ↔ eligible check_41d7b33bcc53_57 e ∧
      e.confirms check_41d7b33bcc53_57.conduct = .yes ∧ e.refutes check_41d7b33bcc53_57.conduct = .no) ∧
    (review check_41d7b33bcc53_57 e = absent check_41d7b33bcc53_57.mode ↔ eligible check_41d7b33bcc53_57 e ∧
      e.confirms check_41d7b33bcc53_57.conduct = .no ∧ e.refutes check_41d7b33bcc53_57.conduct = .yes) ∧
    (review check_41d7b33bcc53_57 e = .conflict ↔ eligible check_41d7b33bcc53_57 e ∧
      e.confirms check_41d7b33bcc53_57.conduct = .yes ∧ e.refutes check_41d7b33bcc53_57.conduct = .yes) :=
  outcomes check_41d7b33bcc53_57 e
example : tests check_41d7b33bcc53_57 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128838f063bfd
原文节选
第四条（节选）　举行集会、游行、示威的，应当依照本办法向主管机关提出申请并获得许可。
应为事项正反记录核对
-/
def check_d86a13c6cdcb_4 : Rule :=
  ⟨"举行集会、游行、示威的，", .duty, "依照本办法向主管机关提出申请并获得许可"⟩
theorem rule_d86a13c6cdcb_4 (e : Evidence) :
    (review check_d86a13c6cdcb_4 e = present check_d86a13c6cdcb_4.mode ↔ eligible check_d86a13c6cdcb_4 e ∧
      e.confirms check_d86a13c6cdcb_4.conduct = .yes ∧ e.refutes check_d86a13c6cdcb_4.conduct = .no) ∧
    (review check_d86a13c6cdcb_4 e = absent check_d86a13c6cdcb_4.mode ↔ eligible check_d86a13c6cdcb_4 e ∧
      e.confirms check_d86a13c6cdcb_4.conduct = .no ∧ e.refutes check_d86a13c6cdcb_4.conduct = .yes) ∧
    (review check_d86a13c6cdcb_4 e = .conflict ↔ eligible check_d86a13c6cdcb_4 e ∧
      e.confirms check_d86a13c6cdcb_4.conduct = .yes ∧ e.refutes check_d86a13c6cdcb_4.conduct = .yes) :=
  outcomes check_d86a13c6cdcb_4 e
example : tests check_d86a13c6cdcb_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第四十九条（节选）　城市管理部门应当通过招投标等公平竞争方式作出城市生活垃圾经营性清扫、收集、运输、处置许可的决定。
应为事项正反记录核对
-/
def check_20990d653258_49 : Rule :=
  ⟨"城市管理部门", .duty, "通过招投标等公平竞争方式作出城市生活垃圾经营性清扫、收集、运输、处置许可的决定"⟩
theorem rule_20990d653258_49 (e : Evidence) :
    (review check_20990d653258_49 e = present check_20990d653258_49.mode ↔ eligible check_20990d653258_49 e ∧
      e.confirms check_20990d653258_49.conduct = .yes ∧ e.refutes check_20990d653258_49.conduct = .no) ∧
    (review check_20990d653258_49 e = absent check_20990d653258_49.mode ↔ eligible check_20990d653258_49 e ∧
      e.confirms check_20990d653258_49.conduct = .no ∧ e.refutes check_20990d653258_49.conduct = .yes) ∧
    (review check_20990d653258_49 e = .conflict ↔ eligible check_20990d653258_49 e ∧
      e.confirms check_20990d653258_49.conduct = .yes ∧ e.refutes check_20990d653258_49.conduct = .yes) :=
  outcomes check_20990d653258_49 e
example : tests check_20990d653258_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第三十条（节选）　经批准附设于城市桥涵的各类管线、设施，其产权单位应当负责养护维修，保障桥涵结构稳定和安全使用。
应为事项正反记录核对
-/
def check_9d62371b0773_30 : Rule :=
  ⟨"经批准附设于城市桥涵的各类管线、设施，其产权单位", .duty, "负责养护维修，保障桥涵结构稳定和安全使用"⟩
theorem rule_9d62371b0773_30 (e : Evidence) :
    (review check_9d62371b0773_30 e = present check_9d62371b0773_30.mode ↔ eligible check_9d62371b0773_30 e ∧
      e.confirms check_9d62371b0773_30.conduct = .yes ∧ e.refutes check_9d62371b0773_30.conduct = .no) ∧
    (review check_9d62371b0773_30 e = absent check_9d62371b0773_30.mode ↔ eligible check_9d62371b0773_30 e ∧
      e.confirms check_9d62371b0773_30.conduct = .no ∧ e.refutes check_9d62371b0773_30.conduct = .yes) ∧
    (review check_9d62371b0773_30 e = .conflict ↔ eligible check_9d62371b0773_30 e ∧
      e.confirms check_9d62371b0773_30.conduct = .yes ∧ e.refutes check_9d62371b0773_30.conduct = .yes) :=
  outcomes check_9d62371b0773_30 e
example : tests check_9d62371b0773_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第二十三条（节选）　建设单位或者施工单位应当与本市建筑垃圾运输企业名录中的运输企业签订建筑垃圾运输合同。
应为事项正反记录核对
-/
def check_56daf865b7ca_23 : Rule :=
  ⟨"建设单位或者施工单位", .duty, "与本市建筑垃圾运输企业名录中的运输企业签订建筑垃圾运输合同"⟩
theorem rule_56daf865b7ca_23 (e : Evidence) :
    (review check_56daf865b7ca_23 e = present check_56daf865b7ca_23.mode ↔ eligible check_56daf865b7ca_23 e ∧
      e.confirms check_56daf865b7ca_23.conduct = .yes ∧ e.refutes check_56daf865b7ca_23.conduct = .no) ∧
    (review check_56daf865b7ca_23 e = absent check_56daf865b7ca_23.mode ↔ eligible check_56daf865b7ca_23 e ∧
      e.confirms check_56daf865b7ca_23.conduct = .no ∧ e.refutes check_56daf865b7ca_23.conduct = .yes) ∧
    (review check_56daf865b7ca_23 e = .conflict ↔ eligible check_56daf865b7ca_23 e ∧
      e.confirms check_56daf865b7ca_23.conduct = .yes ∧ e.refutes check_56daf865b7ca_23.conduct = .yes) :=
  outcomes check_56daf865b7ca_23 e
example : tests check_56daf865b7ca_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第十六条（节选）　本条前两款规定之外的其他任何行政机关、具有管理公共事务职能的组织不得许可设置户外广告。
禁止事项正反记录核对
-/
def check_1d3a7abe210d_16 : Rule :=
  ⟨"本条前两款规定之外的其他任何行政机关、具有管理公共事务职能的组织", .ban, "许可设置户外广告"⟩
theorem rule_1d3a7abe210d_16 (e : Evidence) :
    (review check_1d3a7abe210d_16 e = present check_1d3a7abe210d_16.mode ↔ eligible check_1d3a7abe210d_16 e ∧
      e.confirms check_1d3a7abe210d_16.conduct = .yes ∧ e.refutes check_1d3a7abe210d_16.conduct = .no) ∧
    (review check_1d3a7abe210d_16 e = absent check_1d3a7abe210d_16.mode ↔ eligible check_1d3a7abe210d_16 e ∧
      e.confirms check_1d3a7abe210d_16.conduct = .no ∧ e.refutes check_1d3a7abe210d_16.conduct = .yes) ∧
    (review check_1d3a7abe210d_16 e = .conflict ↔ eligible check_1d3a7abe210d_16 e ∧
      e.confirms check_1d3a7abe210d_16.conduct = .yes ∧ e.refutes check_1d3a7abe210d_16.conduct = .yes) :=
  outcomes check_1d3a7abe210d_16 e
example : tests check_1d3a7abe210d_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第二十五条（节选）　依法设置的户外广告及其设施，任何单位和个人不得非法占用、拆除、遮盖、涂改、损坏。
禁止事项正反记录核对
-/
def check_1d3a7abe210d_25 : Rule :=
  ⟨"依法设置的户外广告及其设施，任何单位和个人", .ban, "非法占用、拆除、遮盖、涂改、损坏"⟩
theorem rule_1d3a7abe210d_25 (e : Evidence) :
    (review check_1d3a7abe210d_25 e = present check_1d3a7abe210d_25.mode ↔ eligible check_1d3a7abe210d_25 e ∧
      e.confirms check_1d3a7abe210d_25.conduct = .yes ∧ e.refutes check_1d3a7abe210d_25.conduct = .no) ∧
    (review check_1d3a7abe210d_25 e = absent check_1d3a7abe210d_25.mode ↔ eligible check_1d3a7abe210d_25 e ∧
      e.confirms check_1d3a7abe210d_25.conduct = .no ∧ e.refutes check_1d3a7abe210d_25.conduct = .yes) ∧
    (review check_1d3a7abe210d_25 e = .conflict ↔ eligible check_1d3a7abe210d_25 e ∧
      e.confirms check_1d3a7abe210d_25.conduct = .yes ∧ e.refutes check_1d3a7abe210d_25.conduct = .yes) :=
  outcomes check_1d3a7abe210d_25 e
example : tests check_1d3a7abe210d_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第三十七条（节选）　房屋安全鉴定机构出具的鉴定报告应当加盖房屋安全鉴定专用章。
应为事项正反记录核对
-/
def check_fdf4e9e1e583_37 : Rule :=
  ⟨"房屋安全鉴定机构出具的鉴定报告", .duty, "加盖房屋安全鉴定专用章"⟩
theorem rule_fdf4e9e1e583_37 (e : Evidence) :
    (review check_fdf4e9e1e583_37 e = present check_fdf4e9e1e583_37.mode ↔ eligible check_fdf4e9e1e583_37 e ∧
      e.confirms check_fdf4e9e1e583_37.conduct = .yes ∧ e.refutes check_fdf4e9e1e583_37.conduct = .no) ∧
    (review check_fdf4e9e1e583_37 e = absent check_fdf4e9e1e583_37.mode ↔ eligible check_fdf4e9e1e583_37 e ∧
      e.confirms check_fdf4e9e1e583_37.conduct = .no ∧ e.refutes check_fdf4e9e1e583_37.conduct = .yes) ∧
    (review check_fdf4e9e1e583_37 e = .conflict ↔ eligible check_fdf4e9e1e583_37 e ∧
      e.confirms check_fdf4e9e1e583_37.conduct = .yes ∧ e.refutes check_fdf4e9e1e583_37.conduct = .yes) :=
  outcomes check_fdf4e9e1e583_37 e
example : tests check_fdf4e9e1e583_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第二十九条（节选）　鼓励公民、法人和其他组织将其收藏的文物捐赠或者出借给国有文物收藏单位展览和研究，国有文物收藏单位应当妥善收藏、保管和展示。
应为事项正反记录核对
-/
def check_188a14e6b874_29 : Rule :=
  ⟨"鼓励公民、法人和其他组织将其收藏的文物捐赠或者出借给国有文物收藏单位展览和研究，国有文物收藏单位", .duty, "妥善收藏、保管和展示"⟩
theorem rule_188a14e6b874_29 (e : Evidence) :
    (review check_188a14e6b874_29 e = present check_188a14e6b874_29.mode ↔ eligible check_188a14e6b874_29 e ∧
      e.confirms check_188a14e6b874_29.conduct = .yes ∧ e.refutes check_188a14e6b874_29.conduct = .no) ∧
    (review check_188a14e6b874_29 e = absent check_188a14e6b874_29.mode ↔ eligible check_188a14e6b874_29 e ∧
      e.confirms check_188a14e6b874_29.conduct = .no ∧ e.refutes check_188a14e6b874_29.conduct = .yes) ∧
    (review check_188a14e6b874_29 e = .conflict ↔ eligible check_188a14e6b874_29 e ∧
      e.confirms check_188a14e6b874_29.conduct = .yes ∧ e.refutes check_188a14e6b874_29.conduct = .yes) :=
  outcomes check_188a14e6b874_29 e
example : tests check_188a14e6b874_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第二十六条（节选）　农村地区从事农产品初加工、旅游、餐饮等经营活动的生产经营者，应当将其产生的污水就近接入城镇、农村生活污水集中处理设施，或者自行建设的污水处理设施。
应为事项正反记录核对
-/
def check_709a0cf85ff7_26 : Rule :=
  ⟨"农村地区从事农产品初加工、旅游、餐饮等经营活动的生产经营者，", .duty, "将其产生的污水就近接入城镇、农村生活污水集中处理设施，或者自行建设的污水处理设施"⟩
theorem rule_709a0cf85ff7_26 (e : Evidence) :
    (review check_709a0cf85ff7_26 e = present check_709a0cf85ff7_26.mode ↔ eligible check_709a0cf85ff7_26 e ∧
      e.confirms check_709a0cf85ff7_26.conduct = .yes ∧ e.refutes check_709a0cf85ff7_26.conduct = .no) ∧
    (review check_709a0cf85ff7_26 e = absent check_709a0cf85ff7_26.mode ↔ eligible check_709a0cf85ff7_26 e ∧
      e.confirms check_709a0cf85ff7_26.conduct = .no ∧ e.refutes check_709a0cf85ff7_26.conduct = .yes) ∧
    (review check_709a0cf85ff7_26 e = .conflict ↔ eligible check_709a0cf85ff7_26 e ∧
      e.confirms check_709a0cf85ff7_26.conduct = .yes ∧ e.refutes check_709a0cf85ff7_26.conduct = .yes) :=
  outcomes check_709a0cf85ff7_26 e
example : tests check_709a0cf85ff7_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第十七条（节选）　社区居民委员会、村民委员会应当确定一名委员负责法制宣传教育工作，对所在地的居民、村民进行法制宣传教育。
应为事项正反记录核对
-/
def check_f7b7ac4345d5_17 : Rule :=
  ⟨"社区居民委员会、村民委员会", .duty, "确定一名委员负责法制宣传教育工作，对所在地的居民、村民进行法制宣传教育"⟩
theorem rule_f7b7ac4345d5_17 (e : Evidence) :
    (review check_f7b7ac4345d5_17 e = present check_f7b7ac4345d5_17.mode ↔ eligible check_f7b7ac4345d5_17 e ∧
      e.confirms check_f7b7ac4345d5_17.conduct = .yes ∧ e.refutes check_f7b7ac4345d5_17.conduct = .no) ∧
    (review check_f7b7ac4345d5_17 e = absent check_f7b7ac4345d5_17.mode ↔ eligible check_f7b7ac4345d5_17 e ∧
      e.confirms check_f7b7ac4345d5_17.conduct = .no ∧ e.refutes check_f7b7ac4345d5_17.conduct = .yes) ∧
    (review check_f7b7ac4345d5_17 e = .conflict ↔ eligible check_f7b7ac4345d5_17 e ∧
      e.confirms check_f7b7ac4345d5_17.conduct = .yes ∧ e.refutes check_f7b7ac4345d5_17.conduct = .yes) :=
  outcomes check_f7b7ac4345d5_17 e
example : tests check_f7b7ac4345d5_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第二十一条（节选）　凡涉及重大改革政策实施和规模征用土地、重点工程拆迁安置等重大事项，相关部门应当结合实际开展专项法制宣传教育活动。
应为事项正反记录核对
-/
def check_f7b7ac4345d5_21 : Rule :=
  ⟨"凡涉及重大改革政策实施和规模征用土地、重点工程拆迁安置等重大事项，相关部门", .duty, "结合实际开展专项法制宣传教育活动"⟩
theorem rule_f7b7ac4345d5_21 (e : Evidence) :
    (review check_f7b7ac4345d5_21 e = present check_f7b7ac4345d5_21.mode ↔ eligible check_f7b7ac4345d5_21 e ∧
      e.confirms check_f7b7ac4345d5_21.conduct = .yes ∧ e.refutes check_f7b7ac4345d5_21.conduct = .no) ∧
    (review check_f7b7ac4345d5_21 e = absent check_f7b7ac4345d5_21.mode ↔ eligible check_f7b7ac4345d5_21 e ∧
      e.confirms check_f7b7ac4345d5_21.conduct = .no ∧ e.refutes check_f7b7ac4345d5_21.conduct = .yes) ∧
    (review check_f7b7ac4345d5_21 e = .conflict ↔ eligible check_f7b7ac4345d5_21 e ∧
      e.confirms check_f7b7ac4345d5_21.conduct = .yes ∧ e.refutes check_f7b7ac4345d5_21.conduct = .yes) :=
  outcomes check_f7b7ac4345d5_21 e
example : tests check_f7b7ac4345d5_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文节选
第十一条（节选）　经营者应当在生产、经营场地醒目位置，悬挂或者放置清真食品登记证。
应为事项正反记录核对
-/
def check_9deddc531d50_11 : Rule :=
  ⟨"经营者", .duty, "在生产、经营场地醒目位置，悬挂或者放置清真食品登记证"⟩
theorem rule_9deddc531d50_11 (e : Evidence) :
    (review check_9deddc531d50_11 e = present check_9deddc531d50_11.mode ↔ eligible check_9deddc531d50_11 e ∧
      e.confirms check_9deddc531d50_11.conduct = .yes ∧ e.refutes check_9deddc531d50_11.conduct = .no) ∧
    (review check_9deddc531d50_11 e = absent check_9deddc531d50_11.mode ↔ eligible check_9deddc531d50_11 e ∧
      e.confirms check_9deddc531d50_11.conduct = .no ∧ e.refutes check_9deddc531d50_11.conduct = .yes) ∧
    (review check_9deddc531d50_11 e = .conflict ↔ eligible check_9deddc531d50_11 e ∧
      e.confirms check_9deddc531d50_11.conduct = .yes ∧ e.refutes check_9deddc531d50_11.conduct = .yes) :=
  outcomes check_9deddc531d50_11 e
example : tests check_9deddc531d50_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第十二条（节选）　取得烟草专卖零售许可证的企业和个人，应当在发证机关指定的烟草专卖批发企业购进烟草制品，并在烟草专卖零售许可证注明的地点亮证经营，明码标价。
应为事项正反记录核对
-/
def check_ccabcc784b16_12 : Rule :=
  ⟨"取得烟草专卖零售许可证的企业和个人，", .duty, "在发证机关指定的烟草专卖批发企业购进烟草制品，并在烟草专卖零售许可证注明的地点亮证经营，明码标价"⟩
theorem rule_ccabcc784b16_12 (e : Evidence) :
    (review check_ccabcc784b16_12 e = present check_ccabcc784b16_12.mode ↔ eligible check_ccabcc784b16_12 e ∧
      e.confirms check_ccabcc784b16_12.conduct = .yes ∧ e.refutes check_ccabcc784b16_12.conduct = .no) ∧
    (review check_ccabcc784b16_12 e = absent check_ccabcc784b16_12.mode ↔ eligible check_ccabcc784b16_12 e ∧
      e.confirms check_ccabcc784b16_12.conduct = .no ∧ e.refutes check_ccabcc784b16_12.conduct = .yes) ∧
    (review check_ccabcc784b16_12 e = .conflict ↔ eligible check_ccabcc784b16_12 e ∧
      e.confirms check_ccabcc784b16_12.conduct = .yes ∧ e.refutes check_ccabcc784b16_12.conduct = .yes) :=
  outcomes check_ccabcc784b16_12 e
example : tests check_ccabcc784b16_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第八十四条（节选）　建筑物及其附属设施的维修资金经业主共同决定可以用于购买物业共有部分维修保险。
可选事项正反记录核对
-/
def check_82d30cd49249_84 : Rule :=
  ⟨"建筑物及其附属设施的维修资金经业主共同决定", .choice, "用于购买物业共有部分维修保险"⟩
theorem rule_82d30cd49249_84 (e : Evidence) :
    (review check_82d30cd49249_84 e = present check_82d30cd49249_84.mode ↔ eligible check_82d30cd49249_84 e ∧
      e.confirms check_82d30cd49249_84.conduct = .yes ∧ e.refutes check_82d30cd49249_84.conduct = .no) ∧
    (review check_82d30cd49249_84 e = absent check_82d30cd49249_84.mode ↔ eligible check_82d30cd49249_84 e ∧
      e.confirms check_82d30cd49249_84.conduct = .no ∧ e.refutes check_82d30cd49249_84.conduct = .yes) ∧
    (review check_82d30cd49249_84 e = .conflict ↔ eligible check_82d30cd49249_84 e ∧
      e.confirms check_82d30cd49249_84.conduct = .yes ∧ e.refutes check_82d30cd49249_84.conduct = .yes) :=
  outcomes check_82d30cd49249_84 e
example : tests check_82d30cd49249_84 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第九十八条（节选）　物业管理区域的划分和调整、业主大会成立和运行、业主委员会的选举和换届、业主共有资金的管理等事项，市人民政府可以另行制定相关实施细则。
可选事项正反记录核对
-/
def check_82d30cd49249_98 : Rule :=
  ⟨"物业管理区域的划分和调整、业主大会成立和运行、业主委员会的选举和换届、业主共有资金的管理等事项，市人民政府", .choice, "另行制定相关实施细则"⟩
theorem rule_82d30cd49249_98 (e : Evidence) :
    (review check_82d30cd49249_98 e = present check_82d30cd49249_98.mode ↔ eligible check_82d30cd49249_98 e ∧
      e.confirms check_82d30cd49249_98.conduct = .yes ∧ e.refutes check_82d30cd49249_98.conduct = .no) ∧
    (review check_82d30cd49249_98 e = absent check_82d30cd49249_98.mode ↔ eligible check_82d30cd49249_98 e ∧
      e.confirms check_82d30cd49249_98.conduct = .no ∧ e.refutes check_82d30cd49249_98.conduct = .yes) ∧
    (review check_82d30cd49249_98 e = .conflict ↔ eligible check_82d30cd49249_98 e ∧
      e.confirms check_82d30cd49249_98.conduct = .yes ∧ e.refutes check_82d30cd49249_98.conduct = .yes) :=
  outcomes check_82d30cd49249_98 e
example : tests check_82d30cd49249_98 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第三十三条（节选）　排污口设置单位应当通过其网站、企事业单位环境信息公开平台或者当地报刊等方式向社会公开主要水污染物的名称、排放方式、排放浓度和总量情况，以及防治水污染设施的建设和运行情况，并接受社会监督。
应为事项正反记录核对
-/
def check_54ccddac04ca_33 : Rule :=
  ⟨"排污口设置单位", .duty, "通过其网站、企事业单位环境信息公开平台或者当地报刊等方式向社会公开主要水污染物的名称、排放方式、排放浓度和总量情况，以及防治水污染设施的建设和运行情况，并接受社会监督"⟩
theorem rule_54ccddac04ca_33 (e : Evidence) :
    (review check_54ccddac04ca_33 e = present check_54ccddac04ca_33.mode ↔ eligible check_54ccddac04ca_33 e ∧
      e.confirms check_54ccddac04ca_33.conduct = .yes ∧ e.refutes check_54ccddac04ca_33.conduct = .no) ∧
    (review check_54ccddac04ca_33 e = absent check_54ccddac04ca_33.mode ↔ eligible check_54ccddac04ca_33 e ∧
      e.confirms check_54ccddac04ca_33.conduct = .no ∧ e.refutes check_54ccddac04ca_33.conduct = .yes) ∧
    (review check_54ccddac04ca_33 e = .conflict ↔ eligible check_54ccddac04ca_33 e ∧
      e.confirms check_54ccddac04ca_33.conduct = .yes ∧ e.refutes check_54ccddac04ca_33.conduct = .yes) :=
  outcomes check_54ccddac04ca_33 e
example : tests check_54ccddac04ca_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第三十八条（节选）　灌区内的饮用水水源保护应当严格按照《中华人民共和国生态环境法典》、《四川省饮用水水源保护管理条例》、《成都市饮用水水源保护条例》等规定执行。
应为事项正反记录核对
-/
def check_54ccddac04ca_38 : Rule :=
  ⟨"灌区内的饮用水水源保护", .duty, "严格按照《中华人民共和国生态环境法典》、《四川省饮用水水源保护管理条例》、《成都市饮用水水源保护条例》等规定执行"⟩
theorem rule_54ccddac04ca_38 (e : Evidence) :
    (review check_54ccddac04ca_38 e = present check_54ccddac04ca_38.mode ↔ eligible check_54ccddac04ca_38 e ∧
      e.confirms check_54ccddac04ca_38.conduct = .yes ∧ e.refutes check_54ccddac04ca_38.conduct = .no) ∧
    (review check_54ccddac04ca_38 e = absent check_54ccddac04ca_38.mode ↔ eligible check_54ccddac04ca_38 e ∧
      e.confirms check_54ccddac04ca_38.conduct = .no ∧ e.refutes check_54ccddac04ca_38.conduct = .yes) ∧
    (review check_54ccddac04ca_38 e = .conflict ↔ eligible check_54ccddac04ca_38 e ∧
      e.confirms check_54ccddac04ca_38.conduct = .yes ∧ e.refutes check_54ccddac04ca_38.conduct = .yes) :=
  outcomes check_54ccddac04ca_38 e
example : tests check_54ccddac04ca_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
