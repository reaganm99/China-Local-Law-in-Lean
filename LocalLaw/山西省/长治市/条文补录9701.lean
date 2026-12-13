import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第六条（节选）　工会、共青团、妇联、残联、红十字会、养老服务行业协会等人民团体、社会组织应当根据职责或者章程，发挥各自优势，协同做好养老服务工作。
应为事项正反记录核对
-/
def check_2a31c16b0e0b_6 : Rule :=
  ⟨"工会、共青团、妇联、残联、红十字会、养老服务行业协会等人民团体、社会组织", .duty, "根据职责或者章程，发挥各自优势，协同做好养老服务工作"⟩
theorem rule_2a31c16b0e0b_6 (e : Evidence) :
    (review check_2a31c16b0e0b_6 e = present check_2a31c16b0e0b_6.mode ↔ eligible check_2a31c16b0e0b_6 e ∧
      e.confirms check_2a31c16b0e0b_6.conduct = .yes ∧ e.refutes check_2a31c16b0e0b_6.conduct = .no) ∧
    (review check_2a31c16b0e0b_6 e = absent check_2a31c16b0e0b_6.mode ↔ eligible check_2a31c16b0e0b_6 e ∧
      e.confirms check_2a31c16b0e0b_6.conduct = .no ∧ e.refutes check_2a31c16b0e0b_6.conduct = .yes) ∧
    (review check_2a31c16b0e0b_6 e = .conflict ↔ eligible check_2a31c16b0e0b_6 e ∧
      e.confirms check_2a31c16b0e0b_6.conduct = .yes ∧ e.refutes check_2a31c16b0e0b_6.conduct = .yes) :=
  outcomes check_2a31c16b0e0b_6 e
example : tests check_2a31c16b0e0b_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第九条（节选）　地方立法应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。
应为事项正反记录核对
-/
def check_ff67299ea24b_9 : Rule :=
  ⟨"地方立法", .duty, "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性"⟩
theorem rule_ff67299ea24b_9 (e : Evidence) :
    (review check_ff67299ea24b_9 e = present check_ff67299ea24b_9.mode ↔ eligible check_ff67299ea24b_9 e ∧
      e.confirms check_ff67299ea24b_9.conduct = .yes ∧ e.refutes check_ff67299ea24b_9.conduct = .no) ∧
    (review check_ff67299ea24b_9 e = absent check_ff67299ea24b_9.mode ↔ eligible check_ff67299ea24b_9 e ∧
      e.confirms check_ff67299ea24b_9.conduct = .no ∧ e.refutes check_ff67299ea24b_9.conduct = .yes) ∧
    (review check_ff67299ea24b_9 e = .conflict ↔ eligible check_ff67299ea24b_9 e ∧
      e.confirms check_ff67299ea24b_9.conduct = .yes ∧ e.refutes check_ff67299ea24b_9.conduct = .yes) :=
  outcomes check_ff67299ea24b_9 e
example : tests check_ff67299ea24b_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第八条（节选）　报刊、杂志、广播、电视、网络、移动客户端等媒体和文艺团体应当积极宣传文明行为，倡导文明理念，褒扬文明行为先进事迹，依法监督不文明行为，营造全社会促进文明行为的氛围。
应为事项正反记录核对
-/
def check_44829883b391_8 : Rule :=
  ⟨"报刊、杂志、广播、电视、网络、移动客户端等媒体和文艺团体", .duty, "积极宣传文明行为，倡导文明理念，褒扬文明行为先进事迹，依法监督不文明行为，营造全社会促进文明行为的氛围"⟩
theorem rule_44829883b391_8 (e : Evidence) :
    (review check_44829883b391_8 e = present check_44829883b391_8.mode ↔ eligible check_44829883b391_8 e ∧
      e.confirms check_44829883b391_8.conduct = .yes ∧ e.refutes check_44829883b391_8.conduct = .no) ∧
    (review check_44829883b391_8 e = absent check_44829883b391_8.mode ↔ eligible check_44829883b391_8 e ∧
      e.confirms check_44829883b391_8.conduct = .no ∧ e.refutes check_44829883b391_8.conduct = .yes) ∧
    (review check_44829883b391_8 e = .conflict ↔ eligible check_44829883b391_8 e ∧
      e.confirms check_44829883b391_8.conduct = .yes ∧ e.refutes check_44829883b391_8.conduct = .yes) :=
  outcomes check_44829883b391_8 e
example : tests check_44829883b391_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第三条（节选）　漳河流域生态修复与保护应当坚持统一规划、区域协同，政府主导、社会参与，生态优先、绿色发展的原则。
应为事项正反记录核对
-/
def check_c4f8107887d8_3 : Rule :=
  ⟨"漳河流域生态修复与保护", .duty, "坚持统一规划、区域协同，政府主导、社会参与，生态优先、绿色发展的原则"⟩
theorem rule_c4f8107887d8_3 (e : Evidence) :
    (review check_c4f8107887d8_3 e = present check_c4f8107887d8_3.mode ↔ eligible check_c4f8107887d8_3 e ∧
      e.confirms check_c4f8107887d8_3.conduct = .yes ∧ e.refutes check_c4f8107887d8_3.conduct = .no) ∧
    (review check_c4f8107887d8_3 e = absent check_c4f8107887d8_3.mode ↔ eligible check_c4f8107887d8_3 e ∧
      e.confirms check_c4f8107887d8_3.conduct = .no ∧ e.refutes check_c4f8107887d8_3.conduct = .yes) ∧
    (review check_c4f8107887d8_3 e = .conflict ↔ eligible check_c4f8107887d8_3 e ∧
      e.confirms check_c4f8107887d8_3.conduct = .yes ∧ e.refutes check_c4f8107887d8_3.conduct = .yes) :=
  outcomes check_c4f8107887d8_3 e
example : tests check_c4f8107887d8_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第十五条（节选）　市、县级人民政府应当坚持自然修复与人工修复相结合，实行山水林田湖草一体化综合治理，建立健全生态保护与修复的长效机制，从湖区、库岸、陆域三个空间进行物种和生境修复，提高漳泽湖生态环境承载力。
应为事项正反记录核对
-/
def check_a782ba9ca328_15 : Rule :=
  ⟨"市、县级人民政府", .duty, "坚持自然修复与人工修复相结合，实行山水林田湖草一体化综合治理，建立健全生态保护与修复的长效机制，从湖区、库岸、陆域三个空间进行物种和生境修复，提高漳泽湖生态环境承载力"⟩
theorem rule_a782ba9ca328_15 (e : Evidence) :
    (review check_a782ba9ca328_15 e = present check_a782ba9ca328_15.mode ↔ eligible check_a782ba9ca328_15 e ∧
      e.confirms check_a782ba9ca328_15.conduct = .yes ∧ e.refutes check_a782ba9ca328_15.conduct = .no) ∧
    (review check_a782ba9ca328_15 e = absent check_a782ba9ca328_15.mode ↔ eligible check_a782ba9ca328_15 e ∧
      e.confirms check_a782ba9ca328_15.conduct = .no ∧ e.refutes check_a782ba9ca328_15.conduct = .yes) ∧
    (review check_a782ba9ca328_15 e = .conflict ↔ eligible check_a782ba9ca328_15 e ∧
      e.confirms check_a782ba9ca328_15.conduct = .yes ∧ e.refutes check_a782ba9ca328_15.conduct = .yes) :=
  outcomes check_a782ba9ca328_15 e
example : tests check_a782ba9ca328_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
