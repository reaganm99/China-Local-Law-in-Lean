import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第七条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_10332f7df3b4_7 : Rule :=
  ⟨"立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_10332f7df3b4_7 (e : Evidence) :
    (review check_10332f7df3b4_7 e = present check_10332f7df3b4_7.mode ↔ eligible check_10332f7df3b4_7 e ∧
      e.confirms check_10332f7df3b4_7.conduct = .yes ∧ e.refutes check_10332f7df3b4_7.conduct = .no) ∧
    (review check_10332f7df3b4_7 e = absent check_10332f7df3b4_7.mode ↔ eligible check_10332f7df3b4_7 e ∧
      e.confirms check_10332f7df3b4_7.conduct = .no ∧ e.refutes check_10332f7df3b4_7.conduct = .yes) ∧
    (review check_10332f7df3b4_7 e = .conflict ↔ eligible check_10332f7df3b4_7 e ∧
      e.confirms check_10332f7df3b4_7.conduct = .yes ∧ e.refutes check_10332f7df3b4_7.conduct = .yes) :=
  outcomes check_10332f7df3b4_7 e
example : tests check_10332f7df3b4_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第十八条（节选）　在起草法规草案过程中，有关专门委员会，常务委员会工作机构、办事机构应当了解法规起草情况，参与或组织开展调查研究。
应为事项正反记录核对
-/
def check_10332f7df3b4_18 : Rule :=
  ⟨"在起草法规草案过程中，有关专门委员会，常务委员会工作机构、办事机构", .duty, "了解法规起草情况，参与或组织开展调查研究"⟩
theorem rule_10332f7df3b4_18 (e : Evidence) :
    (review check_10332f7df3b4_18 e = present check_10332f7df3b4_18.mode ↔ eligible check_10332f7df3b4_18 e ∧
      e.confirms check_10332f7df3b4_18.conduct = .yes ∧ e.refutes check_10332f7df3b4_18.conduct = .no) ∧
    (review check_10332f7df3b4_18 e = absent check_10332f7df3b4_18.mode ↔ eligible check_10332f7df3b4_18 e ∧
      e.confirms check_10332f7df3b4_18.conduct = .no ∧ e.refutes check_10332f7df3b4_18.conduct = .yes) ∧
    (review check_10332f7df3b4_18 e = .conflict ↔ eligible check_10332f7df3b4_18 e ∧
      e.confirms check_10332f7df3b4_18.conduct = .yes ∧ e.refutes check_10332f7df3b4_18.conduct = .yes) :=
  outcomes check_10332f7df3b4_18 e
example : tests check_10332f7df3b4_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第二十六条（节选）　常务委员会会议审议议案和有关报告，市人民政府或者有关部门、市监察委员会、市中级人民法院、市人民检察院应当派有关负责人员到会，听取意见，回答询问。
应为事项正反记录核对
-/
def check_1d64eb3027bf_26 : Rule :=
  ⟨"常务委员会会议审议议案和有关报告，市人民政府或者有关部门、市监察委员会、市中级人民法院、市人民检察院", .duty, "派有关负责人员到会，听取意见，回答询问"⟩
theorem rule_1d64eb3027bf_26 (e : Evidence) :
    (review check_1d64eb3027bf_26 e = present check_1d64eb3027bf_26.mode ↔ eligible check_1d64eb3027bf_26 e ∧
      e.confirms check_1d64eb3027bf_26.conduct = .yes ∧ e.refutes check_1d64eb3027bf_26.conduct = .no) ∧
    (review check_1d64eb3027bf_26 e = absent check_1d64eb3027bf_26.mode ↔ eligible check_1d64eb3027bf_26 e ∧
      e.confirms check_1d64eb3027bf_26.conduct = .no ∧ e.refutes check_1d64eb3027bf_26.conduct = .yes) ∧
    (review check_1d64eb3027bf_26 e = .conflict ↔ eligible check_1d64eb3027bf_26 e ∧
      e.confirms check_1d64eb3027bf_26.conduct = .yes ∧ e.refutes check_1d64eb3027bf_26.conduct = .yes) :=
  outcomes check_1d64eb3027bf_26 e
example : tests check_1d64eb3027bf_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第十四条（节选）　农业技术推广机构、科研单位、有关学校、涉农企业把农业生产中的技术难题列为科研课题，开展农业技术研发，科学技术部门应当作为重点给予立项支持。
应为事项正反记录核对
-/
def check_d819d76c342a_14 : Rule :=
  ⟨"农业技术推广机构、科研单位、有关学校、涉农企业把农业生产中的技术难题列为科研课题，开展农业技术研发，科学技术部门", .duty, "作为重点给予立项支持"⟩
theorem rule_d819d76c342a_14 (e : Evidence) :
    (review check_d819d76c342a_14 e = present check_d819d76c342a_14.mode ↔ eligible check_d819d76c342a_14 e ∧
      e.confirms check_d819d76c342a_14.conduct = .yes ∧ e.refutes check_d819d76c342a_14.conduct = .no) ∧
    (review check_d819d76c342a_14 e = absent check_d819d76c342a_14.mode ↔ eligible check_d819d76c342a_14 e ∧
      e.confirms check_d819d76c342a_14.conduct = .no ∧ e.refutes check_d819d76c342a_14.conduct = .yes) ∧
    (review check_d819d76c342a_14 e = .conflict ↔ eligible check_d819d76c342a_14 e ∧
      e.confirms check_d819d76c342a_14.conduct = .yes ∧ e.refutes check_d819d76c342a_14.conduct = .yes) :=
  outcomes check_d819d76c342a_14 e
example : tests check_d819d76c342a_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第十三条（节选）　修建性详细规划应当符合控制性详细规划。
应为事项正反记录核对
-/
def check_50564963874a_13 : Rule :=
  ⟨"修建性详细规划", .duty, "符合控制性详细规划"⟩
theorem rule_50564963874a_13 (e : Evidence) :
    (review check_50564963874a_13 e = present check_50564963874a_13.mode ↔ eligible check_50564963874a_13 e ∧
      e.confirms check_50564963874a_13.conduct = .yes ∧ e.refutes check_50564963874a_13.conduct = .no) ∧
    (review check_50564963874a_13 e = absent check_50564963874a_13.mode ↔ eligible check_50564963874a_13 e ∧
      e.confirms check_50564963874a_13.conduct = .no ∧ e.refutes check_50564963874a_13.conduct = .yes) ∧
    (review check_50564963874a_13 e = .conflict ↔ eligible check_50564963874a_13 e ∧
      e.confirms check_50564963874a_13.conduct = .yes ∧ e.refutes check_50564963874a_13.conduct = .yes) :=
  outcomes check_50564963874a_13 e
example : tests check_50564963874a_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第四十八条（节选）　建设单位或者个人应当在施工现场设立公示牌，公开建设工程规划许可证内容以及经审定的建设工程设计方案总平面图和立面效果图，并注明投诉举报受理单位和受理途径，接受社会监督。
应为事项正反记录核对
-/
def check_50564963874a_48 : Rule :=
  ⟨"建设单位或者个人", .duty, "在施工现场设立公示牌，公开建设工程规划许可证内容以及经审定的建设工程设计方案总平面图和立面效果图，并注明投诉举报受理单位和受理途径，接受社会监督"⟩
theorem rule_50564963874a_48 (e : Evidence) :
    (review check_50564963874a_48 e = present check_50564963874a_48.mode ↔ eligible check_50564963874a_48 e ∧
      e.confirms check_50564963874a_48.conduct = .yes ∧ e.refutes check_50564963874a_48.conduct = .no) ∧
    (review check_50564963874a_48 e = absent check_50564963874a_48.mode ↔ eligible check_50564963874a_48 e ∧
      e.confirms check_50564963874a_48.conduct = .no ∧ e.refutes check_50564963874a_48.conduct = .yes) ∧
    (review check_50564963874a_48 e = .conflict ↔ eligible check_50564963874a_48 e ∧
      e.confirms check_50564963874a_48.conduct = .yes ∧ e.refutes check_50564963874a_48.conduct = .yes) :=
  outcomes check_50564963874a_48 e
example : tests check_50564963874a_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第十条（节选）　户外设施超过设置时限，设置单位和个人应当自行拆除，恢复其附着体原貌。
应为事项正反记录核对
-/
def check_6677b34f8a8a_10 : Rule :=
  ⟨"户外设施超过设置时限，设置单位和个人", .duty, "自行拆除，恢复其附着体原貌"⟩
theorem rule_6677b34f8a8a_10 (e : Evidence) :
    (review check_6677b34f8a8a_10 e = present check_6677b34f8a8a_10.mode ↔ eligible check_6677b34f8a8a_10 e ∧
      e.confirms check_6677b34f8a8a_10.conduct = .yes ∧ e.refutes check_6677b34f8a8a_10.conduct = .no) ∧
    (review check_6677b34f8a8a_10 e = absent check_6677b34f8a8a_10.mode ↔ eligible check_6677b34f8a8a_10 e ∧
      e.confirms check_6677b34f8a8a_10.conduct = .no ∧ e.refutes check_6677b34f8a8a_10.conduct = .yes) ∧
    (review check_6677b34f8a8a_10 e = .conflict ↔ eligible check_6677b34f8a8a_10 e ∧
      e.confirms check_6677b34f8a8a_10.conduct = .yes ∧ e.refutes check_6677b34f8a8a_10.conduct = .yes) :=
  outcomes check_6677b34f8a8a_10 e
example : tests check_6677b34f8a8a_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第九条（节选）　有条件的单位应当对民生档案进行数字化处理，提供网上在线查询服务，改进服务方式，增强服务效果，提高服务质量。
应为事项正反记录核对
-/
def check_a537dee8cf8f_9 : Rule :=
  ⟨"有条件的单位", .duty, "对民生档案进行数字化处理，提供网上在线查询服务，改进服务方式，增强服务效果，提高服务质量"⟩
theorem rule_a537dee8cf8f_9 (e : Evidence) :
    (review check_a537dee8cf8f_9 e = present check_a537dee8cf8f_9.mode ↔ eligible check_a537dee8cf8f_9 e ∧
      e.confirms check_a537dee8cf8f_9.conduct = .yes ∧ e.refutes check_a537dee8cf8f_9.conduct = .no) ∧
    (review check_a537dee8cf8f_9 e = absent check_a537dee8cf8f_9.mode ↔ eligible check_a537dee8cf8f_9 e ∧
      e.confirms check_a537dee8cf8f_9.conduct = .no ∧ e.refutes check_a537dee8cf8f_9.conduct = .yes) ∧
    (review check_a537dee8cf8f_9 e = .conflict ↔ eligible check_a537dee8cf8f_9 e ∧
      e.confirms check_a537dee8cf8f_9.conduct = .yes ∧ e.refutes check_a537dee8cf8f_9.conduct = .yes) :=
  outcomes check_a537dee8cf8f_9 e
example : tests check_a537dee8cf8f_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第四条（节选）　殡葬工作应当积极、有步骤地实行火葬，改革土葬，节约殡葬用地，革除丧葬陋习，提倡文明、节俭办丧事。
应为事项正反记录核对
-/
def check_4c6156388635_4 : Rule :=
  ⟨"殡葬工作", .duty, "积极、有步骤地实行火葬，改革土葬，节约殡葬用地，革除丧葬陋习，提倡文明、节俭办丧事"⟩
theorem rule_4c6156388635_4 (e : Evidence) :
    (review check_4c6156388635_4 e = present check_4c6156388635_4.mode ↔ eligible check_4c6156388635_4 e ∧
      e.confirms check_4c6156388635_4.conduct = .yes ∧ e.refutes check_4c6156388635_4.conduct = .no) ∧
    (review check_4c6156388635_4 e = absent check_4c6156388635_4.mode ↔ eligible check_4c6156388635_4 e ∧
      e.confirms check_4c6156388635_4.conduct = .no ∧ e.refutes check_4c6156388635_4.conduct = .yes) ∧
    (review check_4c6156388635_4 e = .conflict ↔ eligible check_4c6156388635_4 e ∧
      e.confirms check_4c6156388635_4.conduct = .yes ∧ e.refutes check_4c6156388635_4.conduct = .yes) :=
  outcomes check_4c6156388635_4 e
example : tests check_4c6156388635_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
