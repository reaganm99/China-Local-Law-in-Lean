import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第二十四条（节选）　在室外温度不低于供热系统最低设计温度、建筑围护结构符合当时采暖设计规范标准和室内采暖系统正常运行条件下，供热企业应当保证采暖供热期内用户卧室、起居室的温度不低于十八摄氏度。
应为事项正反记录核对
-/
def check_4e48627bf47d_24 : Rule :=
  ⟨"在室外温度不低于供热系统最低设计温度、建筑围护结构符合当时采暖设计规范标准和室内采暖系统正常运行条件下，供热企业", .duty, "保证采暖供热期内用户卧室、起居室的温度不低于十八摄氏度"⟩
theorem rule_4e48627bf47d_24 (e : Evidence) :
    (review check_4e48627bf47d_24 e = present check_4e48627bf47d_24.mode ↔ eligible check_4e48627bf47d_24 e ∧
      e.confirms check_4e48627bf47d_24.conduct = .yes ∧ e.refutes check_4e48627bf47d_24.conduct = .no) ∧
    (review check_4e48627bf47d_24 e = absent check_4e48627bf47d_24.mode ↔ eligible check_4e48627bf47d_24 e ∧
      e.confirms check_4e48627bf47d_24.conduct = .no ∧ e.refutes check_4e48627bf47d_24.conduct = .yes) ∧
    (review check_4e48627bf47d_24 e = .conflict ↔ eligible check_4e48627bf47d_24 e ∧
      e.confirms check_4e48627bf47d_24.conduct = .yes ∧ e.refutes check_4e48627bf47d_24.conduct = .yes) :=
  outcomes check_4e48627bf47d_24 e
example : tests check_4e48627bf47d_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第七条（节选）　公民、法人和其他组织应当尊重依法文明养犬人，共建和谐社会。
应为事项正反记录核对
-/
def check_9ff6b7dfdd39_7 : Rule :=
  ⟨"公民、法人和其他组织", .duty, "尊重依法文明养犬人，共建和谐社会"⟩
theorem rule_9ff6b7dfdd39_7 (e : Evidence) :
    (review check_9ff6b7dfdd39_7 e = present check_9ff6b7dfdd39_7.mode ↔ eligible check_9ff6b7dfdd39_7 e ∧
      e.confirms check_9ff6b7dfdd39_7.conduct = .yes ∧ e.refutes check_9ff6b7dfdd39_7.conduct = .no) ∧
    (review check_9ff6b7dfdd39_7 e = absent check_9ff6b7dfdd39_7.mode ↔ eligible check_9ff6b7dfdd39_7 e ∧
      e.confirms check_9ff6b7dfdd39_7.conduct = .no ∧ e.refutes check_9ff6b7dfdd39_7.conduct = .yes) ∧
    (review check_9ff6b7dfdd39_7 e = .conflict ↔ eligible check_9ff6b7dfdd39_7 e ∧
      e.confirms check_9ff6b7dfdd39_7.conduct = .yes ∧ e.refutes check_9ff6b7dfdd39_7.conduct = .yes) :=
  outcomes check_9ff6b7dfdd39_7 e
example : tests check_9ff6b7dfdd39_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第九条（节选）　古树名木主管部门应当对古树名木以及古树后备资源状况实行动态管理，及时更新保护名录、图文档案和电子信息数据，定期向社会发布古树名木信息。
应为事项正反记录核对
-/
def check_2933b2590f2b_9 : Rule :=
  ⟨"古树名木主管部门", .duty, "对古树名木以及古树后备资源状况实行动态管理，及时更新保护名录、图文档案和电子信息数据，定期向社会发布古树名木信息"⟩
theorem rule_2933b2590f2b_9 (e : Evidence) :
    (review check_2933b2590f2b_9 e = present check_2933b2590f2b_9.mode ↔ eligible check_2933b2590f2b_9 e ∧
      e.confirms check_2933b2590f2b_9.conduct = .yes ∧ e.refutes check_2933b2590f2b_9.conduct = .no) ∧
    (review check_2933b2590f2b_9 e = absent check_2933b2590f2b_9.mode ↔ eligible check_2933b2590f2b_9 e ∧
      e.confirms check_2933b2590f2b_9.conduct = .no ∧ e.refutes check_2933b2590f2b_9.conduct = .yes) ∧
    (review check_2933b2590f2b_9 e = .conflict ↔ eligible check_2933b2590f2b_9 e ∧
      e.confirms check_2933b2590f2b_9.conduct = .yes ∧ e.refutes check_2933b2590f2b_9.conduct = .yes) :=
  outcomes check_2933b2590f2b_9 e
example : tests check_2933b2590f2b_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第十四条（节选）　市人民政府工业和信息化主管部门应当会同有关部门，制定重点行业转型升级方案，引导企业向高端化、绿色化、智能化发展。
应为事项正反记录核对
-/
def check_f51297b3b9c9_14 : Rule :=
  ⟨"市人民政府工业和信息化主管部门", .duty, "会同有关部门，制定重点行业转型升级方案，引导企业向高端化、绿色化、智能化发展"⟩
theorem rule_f51297b3b9c9_14 (e : Evidence) :
    (review check_f51297b3b9c9_14 e = present check_f51297b3b9c9_14.mode ↔ eligible check_f51297b3b9c9_14 e ∧
      e.confirms check_f51297b3b9c9_14.conduct = .yes ∧ e.refutes check_f51297b3b9c9_14.conduct = .no) ∧
    (review check_f51297b3b9c9_14 e = absent check_f51297b3b9c9_14.mode ↔ eligible check_f51297b3b9c9_14 e ∧
      e.confirms check_f51297b3b9c9_14.conduct = .no ∧ e.refutes check_f51297b3b9c9_14.conduct = .yes) ∧
    (review check_f51297b3b9c9_14 e = .conflict ↔ eligible check_f51297b3b9c9_14 e ∧
      e.confirms check_f51297b3b9c9_14.conduct = .yes ∧ e.refutes check_f51297b3b9c9_14.conduct = .yes) :=
  outcomes check_f51297b3b9c9_14 e
example : tests check_f51297b3b9c9_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等群团组织，以及养老服务行业组织、慈善组织、志愿服务组织等社会组织，应当根据职责或者章程，发挥各自优势，协同做好失能老年人照护服务工作。
应为事项正反记录核对
-/
def check_ce119d5a9910_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等群团组织，以及养老服务行业组织、慈善组织、志愿服务组织等社会组织，", .duty, "根据职责或者章程，发挥各自优势，协同做好失能老年人照护服务工作"⟩
theorem rule_ce119d5a9910_6 (e : Evidence) :
    (review check_ce119d5a9910_6 e = present check_ce119d5a9910_6.mode ↔ eligible check_ce119d5a9910_6 e ∧
      e.confirms check_ce119d5a9910_6.conduct = .yes ∧ e.refutes check_ce119d5a9910_6.conduct = .no) ∧
    (review check_ce119d5a9910_6 e = absent check_ce119d5a9910_6.mode ↔ eligible check_ce119d5a9910_6 e ∧
      e.confirms check_ce119d5a9910_6.conduct = .no ∧ e.refutes check_ce119d5a9910_6.conduct = .yes) ∧
    (review check_ce119d5a9910_6 e = .conflict ↔ eligible check_ce119d5a9910_6 e ∧
      e.confirms check_ce119d5a9910_6.conduct = .yes ∧ e.refutes check_ce119d5a9910_6.conduct = .yes) :=
  outcomes check_ce119d5a9910_6 e
example : tests check_ce119d5a9910_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第二十七条（节选）　招牌设置应当一店一牌。
应为事项正反记录核对
-/
def check_6686af0e959d_27 : Rule :=
  ⟨"招牌设置", .duty, "一店一牌"⟩
theorem rule_6686af0e959d_27 (e : Evidence) :
    (review check_6686af0e959d_27 e = present check_6686af0e959d_27.mode ↔ eligible check_6686af0e959d_27 e ∧
      e.confirms check_6686af0e959d_27.conduct = .yes ∧ e.refutes check_6686af0e959d_27.conduct = .no) ∧
    (review check_6686af0e959d_27 e = absent check_6686af0e959d_27.mode ↔ eligible check_6686af0e959d_27 e ∧
      e.confirms check_6686af0e959d_27.conduct = .no ∧ e.refutes check_6686af0e959d_27.conduct = .yes) ∧
    (review check_6686af0e959d_27 e = .conflict ↔ eligible check_6686af0e959d_27 e ∧
      e.confirms check_6686af0e959d_27.conduct = .yes ∧ e.refutes check_6686af0e959d_27.conduct = .yes) :=
  outcomes check_6686af0e959d_27 e
example : tests check_6686af0e959d_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第三十九条（节选）　业主应当按照物业服务合同的约定支付物业服务费。
应为事项正反记录核对
-/
def check_1d5ed61d42c6_39 : Rule :=
  ⟨"业主", .duty, "按照物业服务合同的约定支付物业服务费"⟩
theorem rule_1d5ed61d42c6_39 (e : Evidence) :
    (review check_1d5ed61d42c6_39 e = present check_1d5ed61d42c6_39.mode ↔ eligible check_1d5ed61d42c6_39 e ∧
      e.confirms check_1d5ed61d42c6_39.conduct = .yes ∧ e.refutes check_1d5ed61d42c6_39.conduct = .no) ∧
    (review check_1d5ed61d42c6_39 e = absent check_1d5ed61d42c6_39.mode ↔ eligible check_1d5ed61d42c6_39 e ∧
      e.confirms check_1d5ed61d42c6_39.conduct = .no ∧ e.refutes check_1d5ed61d42c6_39.conduct = .yes) ∧
    (review check_1d5ed61d42c6_39 e = .conflict ↔ eligible check_1d5ed61d42c6_39 e ∧
      e.confirms check_1d5ed61d42c6_39.conduct = .yes ∧ e.refutes check_1d5ed61d42c6_39.conduct = .yes) :=
  outcomes check_1d5ed61d42c6_39 e
example : tests check_1d5ed61d42c6_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第四十七条（节选）　申请不动产转移登记的，应当及时办理专项维修资金户名变更手续。
应为事项正反记录核对
-/
def check_1d5ed61d42c6_47 : Rule :=
  ⟨"申请不动产转移登记的，", .duty, "及时办理专项维修资金户名变更手续"⟩
theorem rule_1d5ed61d42c6_47 (e : Evidence) :
    (review check_1d5ed61d42c6_47 e = present check_1d5ed61d42c6_47.mode ↔ eligible check_1d5ed61d42c6_47 e ∧
      e.confirms check_1d5ed61d42c6_47.conduct = .yes ∧ e.refutes check_1d5ed61d42c6_47.conduct = .no) ∧
    (review check_1d5ed61d42c6_47 e = absent check_1d5ed61d42c6_47.mode ↔ eligible check_1d5ed61d42c6_47 e ∧
      e.confirms check_1d5ed61d42c6_47.conduct = .no ∧ e.refutes check_1d5ed61d42c6_47.conduct = .yes) ∧
    (review check_1d5ed61d42c6_47 e = .conflict ↔ eligible check_1d5ed61d42c6_47 e ∧
      e.confirms check_1d5ed61d42c6_47.conduct = .yes ∧ e.refutes check_1d5ed61d42c6_47.conduct = .yes) :=
  outcomes check_1d5ed61d42c6_47 e
example : tests check_1d5ed61d42c6_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
