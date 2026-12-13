import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第四十五条（节选）　街道办事处、镇人民政府应当发挥居民的主体作用，调动社区社会组织、社会工作服务机构、社区志愿者、驻区单位的积极性，共同参与居住社区治理，构建共治共享的基层社会治理体系。
应为事项正反记录核对
-/
def check_6e1c84881818_45 : Rule :=
  ⟨"街道办事处、镇人民政府", .duty, "发挥居民的主体作用，调动社区社会组织、社会工作服务机构、社区志愿者、驻区单位的积极性，共同参与居住社区治理，构建共治共享的基层社会治理体系"⟩
theorem rule_6e1c84881818_45 (e : Evidence) :
    (review check_6e1c84881818_45 e = present check_6e1c84881818_45.mode ↔ eligible check_6e1c84881818_45 e ∧
      e.confirms check_6e1c84881818_45.conduct = .yes ∧ e.refutes check_6e1c84881818_45.conduct = .no) ∧
    (review check_6e1c84881818_45 e = absent check_6e1c84881818_45.mode ↔ eligible check_6e1c84881818_45 e ∧
      e.confirms check_6e1c84881818_45.conduct = .no ∧ e.refutes check_6e1c84881818_45.conduct = .yes) ∧
    (review check_6e1c84881818_45 e = .conflict ↔ eligible check_6e1c84881818_45 e ∧
      e.confirms check_6e1c84881818_45.conduct = .yes ∧ e.refutes check_6e1c84881818_45.conduct = .yes) :=
  outcomes check_6e1c84881818_45 e
example : tests check_6e1c84881818_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第五条（节选）　地方立法应当坚持党委领导、人大主导、政府依托、各方参与的立法工作格局。
应为事项正反记录核对
-/
def check_38e1a8e9af7a_5 : Rule :=
  ⟨"地方立法", .duty, "坚持党委领导、人大主导、政府依托、各方参与的立法工作格局"⟩
theorem rule_38e1a8e9af7a_5 (e : Evidence) :
    (review check_38e1a8e9af7a_5 e = present check_38e1a8e9af7a_5.mode ↔ eligible check_38e1a8e9af7a_5 e ∧
      e.confirms check_38e1a8e9af7a_5.conduct = .yes ∧ e.refutes check_38e1a8e9af7a_5.conduct = .no) ∧
    (review check_38e1a8e9af7a_5 e = absent check_38e1a8e9af7a_5.mode ↔ eligible check_38e1a8e9af7a_5 e ∧
      e.confirms check_38e1a8e9af7a_5.conduct = .no ∧ e.refutes check_38e1a8e9af7a_5.conduct = .yes) ∧
    (review check_38e1a8e9af7a_5 e = .conflict ↔ eligible check_38e1a8e9af7a_5 e ∧
      e.confirms check_38e1a8e9af7a_5.conduct = .yes ∧ e.refutes check_38e1a8e9af7a_5.conduct = .yes) :=
  outcomes check_38e1a8e9af7a_5 e
example : tests check_38e1a8e9af7a_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第三十六条（节选）　提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_38e1a8e9af7a_36 : Rule :=
  ⟨"提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会", .choice, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_38e1a8e9af7a_36 (e : Evidence) :
    (review check_38e1a8e9af7a_36 e = present check_38e1a8e9af7a_36.mode ↔ eligible check_38e1a8e9af7a_36 e ∧
      e.confirms check_38e1a8e9af7a_36.conduct = .yes ∧ e.refutes check_38e1a8e9af7a_36.conduct = .no) ∧
    (review check_38e1a8e9af7a_36 e = absent check_38e1a8e9af7a_36.mode ↔ eligible check_38e1a8e9af7a_36 e ∧
      e.confirms check_38e1a8e9af7a_36.conduct = .no ∧ e.refutes check_38e1a8e9af7a_36.conduct = .yes) ∧
    (review check_38e1a8e9af7a_36 e = .conflict ↔ eligible check_38e1a8e9af7a_36 e ∧
      e.confirms check_38e1a8e9af7a_36.conduct = .yes ∧ e.refutes check_38e1a8e9af7a_36.conduct = .yes) :=
  outcomes check_38e1a8e9af7a_36 e
example : tests check_38e1a8e9af7a_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第五十七条（节选）　市地方性法规修改后，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_38e1a8e9af7a_57 : Rule :=
  ⟨"市地方性法规修改后，", .duty, "公布新的法规文本"⟩
theorem rule_38e1a8e9af7a_57 (e : Evidence) :
    (review check_38e1a8e9af7a_57 e = present check_38e1a8e9af7a_57.mode ↔ eligible check_38e1a8e9af7a_57 e ∧
      e.confirms check_38e1a8e9af7a_57.conduct = .yes ∧ e.refutes check_38e1a8e9af7a_57.conduct = .no) ∧
    (review check_38e1a8e9af7a_57 e = absent check_38e1a8e9af7a_57.mode ↔ eligible check_38e1a8e9af7a_57 e ∧
      e.confirms check_38e1a8e9af7a_57.conduct = .no ∧ e.refutes check_38e1a8e9af7a_57.conduct = .yes) ∧
    (review check_38e1a8e9af7a_57 e = .conflict ↔ eligible check_38e1a8e9af7a_57 e ∧
      e.confirms check_38e1a8e9af7a_57.conduct = .yes ∧ e.refutes check_38e1a8e9af7a_57.conduct = .yes) :=
  outcomes check_38e1a8e9af7a_57 e
example : tests check_38e1a8e9af7a_57 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文节选
第七条（节选）　保护范围和建设控制地带设置的保护标志，任何组织和个人不得擅自移动或者损毁。
禁止事项正反记录核对
-/
def check_cdf153830a86_7 : Rule :=
  ⟨"保护范围和建设控制地带设置的保护标志，任何组织和个人", .ban, "擅自移动或者损毁"⟩
theorem rule_cdf153830a86_7 (e : Evidence) :
    (review check_cdf153830a86_7 e = present check_cdf153830a86_7.mode ↔ eligible check_cdf153830a86_7 e ∧
      e.confirms check_cdf153830a86_7.conduct = .yes ∧ e.refutes check_cdf153830a86_7.conduct = .no) ∧
    (review check_cdf153830a86_7 e = absent check_cdf153830a86_7.mode ↔ eligible check_cdf153830a86_7 e ∧
      e.confirms check_cdf153830a86_7.conduct = .no ∧ e.refutes check_cdf153830a86_7.conduct = .yes) ∧
    (review check_cdf153830a86_7 e = .conflict ↔ eligible check_cdf153830a86_7 e ∧
      e.confirms check_cdf153830a86_7.conduct = .yes ∧ e.refutes check_cdf153830a86_7.conduct = .yes) :=
  outcomes check_cdf153830a86_7 e
example : tests check_cdf153830a86_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第四条（节选）　停车场管理应当坚持政府引导、统筹规划、建管并重、方便群众的原则，建立以建筑配套建设停车为主，道路路外公共停车为辅，道路路内停车为补充的停车保障体系。
应为事项正反记录核对
-/
def check_81c89f070323_4 : Rule :=
  ⟨"停车场管理", .duty, "坚持政府引导、统筹规划、建管并重、方便群众的原则，建立以建筑配套建设停车为主，道路路外公共停车为辅，道路路内停车为补充的停车保障体系"⟩
theorem rule_81c89f070323_4 (e : Evidence) :
    (review check_81c89f070323_4 e = present check_81c89f070323_4.mode ↔ eligible check_81c89f070323_4 e ∧
      e.confirms check_81c89f070323_4.conduct = .yes ∧ e.refutes check_81c89f070323_4.conduct = .no) ∧
    (review check_81c89f070323_4 e = absent check_81c89f070323_4.mode ↔ eligible check_81c89f070323_4 e ∧
      e.confirms check_81c89f070323_4.conduct = .no ∧ e.refutes check_81c89f070323_4.conduct = .yes) ∧
    (review check_81c89f070323_4 e = .conflict ↔ eligible check_81c89f070323_4 e ∧
      e.confirms check_81c89f070323_4.conduct = .yes ∧ e.refutes check_81c89f070323_4.conduct = .yes) :=
  outcomes check_81c89f070323_4 e
example : tests check_81c89f070323_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第二十五条（节选）　公共停车场、临时停车场、向社会提供经营服务的专用停车场的经营者，应当将停车信息接入本市智慧停车管理系统，实现数据共享、信息互通，向社会提供实时车位信息服务。
应为事项正反记录核对
-/
def check_81c89f070323_25 : Rule :=
  ⟨"公共停车场、临时停车场、向社会提供经营服务的专用停车场的经营者，", .duty, "将停车信息接入本市智慧停车管理系统，实现数据共享、信息互通，向社会提供实时车位信息服务"⟩
theorem rule_81c89f070323_25 (e : Evidence) :
    (review check_81c89f070323_25 e = present check_81c89f070323_25.mode ↔ eligible check_81c89f070323_25 e ∧
      e.confirms check_81c89f070323_25.conduct = .yes ∧ e.refutes check_81c89f070323_25.conduct = .no) ∧
    (review check_81c89f070323_25 e = absent check_81c89f070323_25.mode ↔ eligible check_81c89f070323_25 e ∧
      e.confirms check_81c89f070323_25.conduct = .no ∧ e.refutes check_81c89f070323_25.conduct = .yes) ∧
    (review check_81c89f070323_25 e = .conflict ↔ eligible check_81c89f070323_25 e ∧
      e.confirms check_81c89f070323_25.conduct = .yes ∧ e.refutes check_81c89f070323_25.conduct = .yes) :=
  outcomes check_81c89f070323_25 e
example : tests check_81c89f070323_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
