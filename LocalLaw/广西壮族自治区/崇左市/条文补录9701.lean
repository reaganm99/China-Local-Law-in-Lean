import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第四条（节选）　市、县级人民政府及其有关部门应当及时汇集涉及市场主体的法律、法规、政策等信息，加强直接面向市场主体的推送、发布和解读，及时为市场主体提供高效、便捷的服务。
应为事项正反记录核对
-/
def check_cca7a7a95ac1_4 : Rule :=
  ⟨"市、县级人民政府及其有关部门", .duty, "及时汇集涉及市场主体的法律、法规、政策等信息，加强直接面向市场主体的推送、发布和解读，及时为市场主体提供高效、便捷的服务"⟩
theorem rule_cca7a7a95ac1_4 (e : Evidence) :
    (review check_cca7a7a95ac1_4 e = present check_cca7a7a95ac1_4.mode ↔ eligible check_cca7a7a95ac1_4 e ∧
      e.confirms check_cca7a7a95ac1_4.conduct = .yes ∧ e.refutes check_cca7a7a95ac1_4.conduct = .no) ∧
    (review check_cca7a7a95ac1_4 e = absent check_cca7a7a95ac1_4.mode ↔ eligible check_cca7a7a95ac1_4 e ∧
      e.confirms check_cca7a7a95ac1_4.conduct = .no ∧ e.refutes check_cca7a7a95ac1_4.conduct = .yes) ∧
    (review check_cca7a7a95ac1_4 e = .conflict ↔ eligible check_cca7a7a95ac1_4 e ∧
      e.confirms check_cca7a7a95ac1_4.conduct = .yes ∧ e.refutes check_cca7a7a95ac1_4.conduct = .yes) :=
  outcomes check_cca7a7a95ac1_4 e
example : tests check_cca7a7a95ac1_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第十二条（节选）　市、县级人民政府应当与海关、边检等单位建立联席会议制度，统筹口岸管理工作，协调解决口岸通关相关问题。
应为事项正反记录核对
-/
def check_cca7a7a95ac1_12 : Rule :=
  ⟨"市、县级人民政府", .duty, "与海关、边检等单位建立联席会议制度，统筹口岸管理工作，协调解决口岸通关相关问题"⟩
theorem rule_cca7a7a95ac1_12 (e : Evidence) :
    (review check_cca7a7a95ac1_12 e = present check_cca7a7a95ac1_12.mode ↔ eligible check_cca7a7a95ac1_12 e ∧
      e.confirms check_cca7a7a95ac1_12.conduct = .yes ∧ e.refutes check_cca7a7a95ac1_12.conduct = .no) ∧
    (review check_cca7a7a95ac1_12 e = absent check_cca7a7a95ac1_12.mode ↔ eligible check_cca7a7a95ac1_12 e ∧
      e.confirms check_cca7a7a95ac1_12.conduct = .no ∧ e.refutes check_cca7a7a95ac1_12.conduct = .yes) ∧
    (review check_cca7a7a95ac1_12 e = .conflict ↔ eligible check_cca7a7a95ac1_12 e ∧
      e.confirms check_cca7a7a95ac1_12.conduct = .yes ∧ e.refutes check_cca7a7a95ac1_12.conduct = .yes) :=
  outcomes check_cca7a7a95ac1_12 e
example : tests check_cca7a7a95ac1_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《崇左市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4
原文节选
第二十三条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会以及其他人民团体、有关社会组织应当发挥自身优势，依托各类农村留守儿童关爱服务平台，利用课后、周末、节假日、寒暑假等重点时段，积极为农村留守儿童提供假期日间照料、送教上门、自护教育、品德教育、心理疏导等关爱服务。
应为事项正反记录核对
-/
def check_7e40c4a6a930_23 : Rule :=
  ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会以及其他人民团体、有关社会组织", .duty, "发挥自身优势，依托各类农村留守儿童关爱服务平台，利用课后、周末、节假日、寒暑假等重点时段，积极为农村留守儿童提供假期日间照料、送教上门、自护教育、品德教育、心理疏导等关爱服务"⟩
theorem rule_7e40c4a6a930_23 (e : Evidence) :
    (review check_7e40c4a6a930_23 e = present check_7e40c4a6a930_23.mode ↔ eligible check_7e40c4a6a930_23 e ∧
      e.confirms check_7e40c4a6a930_23.conduct = .yes ∧ e.refutes check_7e40c4a6a930_23.conduct = .no) ∧
    (review check_7e40c4a6a930_23 e = absent check_7e40c4a6a930_23.mode ↔ eligible check_7e40c4a6a930_23 e ∧
      e.confirms check_7e40c4a6a930_23.conduct = .no ∧ e.refutes check_7e40c4a6a930_23.conduct = .yes) ∧
    (review check_7e40c4a6a930_23 e = .conflict ↔ eligible check_7e40c4a6a930_23 e ∧
      e.confirms check_7e40c4a6a930_23.conduct = .yes ∧ e.refutes check_7e40c4a6a930_23.conduct = .yes) :=
  outcomes check_7e40c4a6a930_23 e
example : tests check_7e40c4a6a930_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文节选
第十六条（节选）　县级人民政府、乡镇人民政府、街道办事处应当对农贸市场周边未经批准设置的临时摊点、流动摊贩进行综合治理，引导其进入农贸市场或者其他交易市场、店铺等固定场所经营。
应为事项正反记录核对
-/
def check_c26643a69b90_16 : Rule :=
  ⟨"县级人民政府、乡镇人民政府、街道办事处", .duty, "对农贸市场周边未经批准设置的临时摊点、流动摊贩进行综合治理，引导其进入农贸市场或者其他交易市场、店铺等固定场所经营"⟩
theorem rule_c26643a69b90_16 (e : Evidence) :
    (review check_c26643a69b90_16 e = present check_c26643a69b90_16.mode ↔ eligible check_c26643a69b90_16 e ∧
      e.confirms check_c26643a69b90_16.conduct = .yes ∧ e.refutes check_c26643a69b90_16.conduct = .no) ∧
    (review check_c26643a69b90_16 e = absent check_c26643a69b90_16.mode ↔ eligible check_c26643a69b90_16 e ∧
      e.confirms check_c26643a69b90_16.conduct = .no ∧ e.refutes check_c26643a69b90_16.conduct = .yes) ∧
    (review check_c26643a69b90_16 e = .conflict ↔ eligible check_c26643a69b90_16 e ∧
      e.confirms check_c26643a69b90_16.conduct = .yes ∧ e.refutes check_c26643a69b90_16.conduct = .yes) :=
  outcomes check_c26643a69b90_16 e
example : tests check_c26643a69b90_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第四条（节选）　壮族天琴艺术传承发展应当坚持保护为主、守正创新，突出特色、活态传承，政府主导、社会参与的原则。
应为事项正反记录核对
-/
def check_5f4d92354701_4 : Rule :=
  ⟨"壮族天琴艺术传承发展", .duty, "坚持保护为主、守正创新，突出特色、活态传承，政府主导、社会参与的原则"⟩
theorem rule_5f4d92354701_4 (e : Evidence) :
    (review check_5f4d92354701_4 e = present check_5f4d92354701_4.mode ↔ eligible check_5f4d92354701_4 e ∧
      e.confirms check_5f4d92354701_4.conduct = .yes ∧ e.refutes check_5f4d92354701_4.conduct = .no) ∧
    (review check_5f4d92354701_4 e = absent check_5f4d92354701_4.mode ↔ eligible check_5f4d92354701_4 e ∧
      e.confirms check_5f4d92354701_4.conduct = .no ∧ e.refutes check_5f4d92354701_4.conduct = .yes) ∧
    (review check_5f4d92354701_4 e = .conflict ↔ eligible check_5f4d92354701_4 e ∧
      e.confirms check_5f4d92354701_4.conduct = .yes ∧ e.refutes check_5f4d92354701_4.conduct = .yes) :=
  outcomes check_5f4d92354701_4 e
example : tests check_5f4d92354701_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第三十三条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议。
应为事项正反记录核对
-/
def check_95b01c94bf01_33 : Rule :=
  ⟨"常务委员会会议审议法规案时，", .duty, "邀请有关的市人民代表大会代表列席会议"⟩
theorem rule_95b01c94bf01_33 (e : Evidence) :
    (review check_95b01c94bf01_33 e = present check_95b01c94bf01_33.mode ↔ eligible check_95b01c94bf01_33 e ∧
      e.confirms check_95b01c94bf01_33.conduct = .yes ∧ e.refutes check_95b01c94bf01_33.conduct = .no) ∧
    (review check_95b01c94bf01_33 e = absent check_95b01c94bf01_33.mode ↔ eligible check_95b01c94bf01_33 e ∧
      e.confirms check_95b01c94bf01_33.conduct = .no ∧ e.refutes check_95b01c94bf01_33.conduct = .yes) ∧
    (review check_95b01c94bf01_33 e = .conflict ↔ eligible check_95b01c94bf01_33 e ∧
      e.confirms check_95b01c94bf01_33.conduct = .yes ∧ e.refutes check_95b01c94bf01_33.conduct = .yes) :=
  outcomes check_95b01c94bf01_33 e
example : tests check_95b01c94bf01_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
