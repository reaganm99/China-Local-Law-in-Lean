import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第二十二条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
可选事项正反记录核对
-/
def check_465b776b4f52_22 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，", .choice, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_465b776b4f52_22 (e : Evidence) :
    (review check_465b776b4f52_22 e = present check_465b776b4f52_22.mode ↔ eligible check_465b776b4f52_22 e ∧
      e.confirms check_465b776b4f52_22.conduct = .yes ∧ e.refutes check_465b776b4f52_22.conduct = .no) ∧
    (review check_465b776b4f52_22 e = absent check_465b776b4f52_22.mode ↔ eligible check_465b776b4f52_22 e ∧
      e.confirms check_465b776b4f52_22.conduct = .no ∧ e.refutes check_465b776b4f52_22.conduct = .yes) ∧
    (review check_465b776b4f52_22 e = .conflict ↔ eligible check_465b776b4f52_22 e ∧
      e.confirms check_465b776b4f52_22.conduct = .yes ∧ e.refutes check_465b776b4f52_22.conduct = .yes) :=
  outcomes check_465b776b4f52_22 e
example : tests check_465b776b4f52_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湘潭市促进科技成果转化若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324bf3fb96bbc
原文节选
第六条（节选）　政府设立的高等院校、研究开发机构及其他组织应当建立健全尽职免责机制。
应为事项正反记录核对
-/
def check_a38f84906b29_6 : Rule :=
  ⟨"政府设立的高等院校、研究开发机构及其他组织", .duty, "建立健全尽职免责机制"⟩
theorem rule_a38f84906b29_6 (e : Evidence) :
    (review check_a38f84906b29_6 e = present check_a38f84906b29_6.mode ↔ eligible check_a38f84906b29_6 e ∧
      e.confirms check_a38f84906b29_6.conduct = .yes ∧ e.refutes check_a38f84906b29_6.conduct = .no) ∧
    (review check_a38f84906b29_6 e = absent check_a38f84906b29_6.mode ↔ eligible check_a38f84906b29_6 e ∧
      e.confirms check_a38f84906b29_6.conduct = .no ∧ e.refutes check_a38f84906b29_6.conduct = .yes) ∧
    (review check_a38f84906b29_6 e = .conflict ↔ eligible check_a38f84906b29_6 e ∧
      e.confirms check_a38f84906b29_6.conduct = .yes ∧ e.refutes check_a38f84906b29_6.conduct = .yes) :=
  outcomes check_a38f84906b29_6 e
example : tests check_a38f84906b29_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第十三条（节选）　住房和城乡建设行政主管部门应当定期组织开展历史建筑普查工作。
应为事项正反记录核对
-/
def check_082a4fa46c50_13 : Rule :=
  ⟨"住房和城乡建设行政主管部门", .duty, "定期组织开展历史建筑普查工作"⟩
theorem rule_082a4fa46c50_13 (e : Evidence) :
    (review check_082a4fa46c50_13 e = present check_082a4fa46c50_13.mode ↔ eligible check_082a4fa46c50_13 e ∧
      e.confirms check_082a4fa46c50_13.conduct = .yes ∧ e.refutes check_082a4fa46c50_13.conduct = .no) ∧
    (review check_082a4fa46c50_13 e = absent check_082a4fa46c50_13.mode ↔ eligible check_082a4fa46c50_13 e ∧
      e.confirms check_082a4fa46c50_13.conduct = .no ∧ e.refutes check_082a4fa46c50_13.conduct = .yes) ∧
    (review check_082a4fa46c50_13 e = .conflict ↔ eligible check_082a4fa46c50_13 e ∧
      e.confirms check_082a4fa46c50_13.conduct = .yes ∧ e.refutes check_082a4fa46c50_13.conduct = .yes) :=
  outcomes check_082a4fa46c50_13 e
example : tests check_082a4fa46c50_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第十八条（节选）　公共建筑及高架桥、人行天桥、大型市政设施等具备立体绿化条件的，应当按照相关标准和技术规范实施立体绿化。
应为事项正反记录核对
-/
def check_5ac078019551_18 : Rule :=
  ⟨"公共建筑及高架桥、人行天桥、大型市政设施等具备立体绿化条件的，", .duty, "按照相关标准和技术规范实施立体绿化"⟩
theorem rule_5ac078019551_18 (e : Evidence) :
    (review check_5ac078019551_18 e = present check_5ac078019551_18.mode ↔ eligible check_5ac078019551_18 e ∧
      e.confirms check_5ac078019551_18.conduct = .yes ∧ e.refutes check_5ac078019551_18.conduct = .no) ∧
    (review check_5ac078019551_18 e = absent check_5ac078019551_18.mode ↔ eligible check_5ac078019551_18 e ∧
      e.confirms check_5ac078019551_18.conduct = .no ∧ e.refutes check_5ac078019551_18.conduct = .yes) ∧
    (review check_5ac078019551_18 e = .conflict ↔ eligible check_5ac078019551_18 e ∧
      e.confirms check_5ac078019551_18.conduct = .yes ∧ e.refutes check_5ac078019551_18.conduct = .yes) :=
  outcomes check_5ac078019551_18 e
example : tests check_5ac078019551_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文节选
第七条（节选）　韶山市人民政府应当通过资金扶持、居住条件改善等措施，引导韶山风景名胜区内的居民外迁。
应为事项正反记录核对
-/
def check_56c02e8356cb_7 : Rule :=
  ⟨"韶山市人民政府", .duty, "通过资金扶持、居住条件改善等措施，引导韶山风景名胜区内的居民外迁"⟩
theorem rule_56c02e8356cb_7 (e : Evidence) :
    (review check_56c02e8356cb_7 e = present check_56c02e8356cb_7.mode ↔ eligible check_56c02e8356cb_7 e ∧
      e.confirms check_56c02e8356cb_7.conduct = .yes ∧ e.refutes check_56c02e8356cb_7.conduct = .no) ∧
    (review check_56c02e8356cb_7 e = absent check_56c02e8356cb_7.mode ↔ eligible check_56c02e8356cb_7 e ∧
      e.confirms check_56c02e8356cb_7.conduct = .no ∧ e.refutes check_56c02e8356cb_7.conduct = .yes) ∧
    (review check_56c02e8356cb_7 e = .conflict ↔ eligible check_56c02e8356cb_7 e ∧
      e.confirms check_56c02e8356cb_7.conduct = .yes ∧ e.refutes check_56c02e8356cb_7.conduct = .yes) :=
  outcomes check_56c02e8356cb_7 e
example : tests check_56c02e8356cb_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导，党政齐抓、社会共治，全民参与、奖惩结合的原则，形成共建、共治、共享的长效机制。
应为事项正反记录核对
-/
def check_d06fbeb054ee_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "坚持党委领导，党政齐抓、社会共治，全民参与、奖惩结合的原则，形成共建、共治、共享的长效机制"⟩
theorem rule_d06fbeb054ee_3 (e : Evidence) :
    (review check_d06fbeb054ee_3 e = present check_d06fbeb054ee_3.mode ↔ eligible check_d06fbeb054ee_3 e ∧
      e.confirms check_d06fbeb054ee_3.conduct = .yes ∧ e.refutes check_d06fbeb054ee_3.conduct = .no) ∧
    (review check_d06fbeb054ee_3 e = absent check_d06fbeb054ee_3.mode ↔ eligible check_d06fbeb054ee_3 e ∧
      e.confirms check_d06fbeb054ee_3.conduct = .no ∧ e.refutes check_d06fbeb054ee_3.conduct = .yes) ∧
    (review check_d06fbeb054ee_3 e = .conflict ↔ eligible check_d06fbeb054ee_3 e ∧
      e.confirms check_d06fbeb054ee_3.conduct = .yes ∧ e.refutes check_d06fbeb054ee_3.conduct = .yes) :=
  outcomes check_d06fbeb054ee_3 e
example : tests check_d06fbeb054ee_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文节选
第四条（节选）　主体工程配建的停车设施应当与主体工程同步设计、同步施工、同步验收交付使用。
应为事项正反记录核对
-/
def check_64764830dd78_4 : Rule :=
  ⟨"主体工程配建的停车设施", .duty, "与主体工程同步设计、同步施工、同步验收交付使用"⟩
theorem rule_64764830dd78_4 (e : Evidence) :
    (review check_64764830dd78_4 e = present check_64764830dd78_4.mode ↔ eligible check_64764830dd78_4 e ∧
      e.confirms check_64764830dd78_4.conduct = .yes ∧ e.refutes check_64764830dd78_4.conduct = .no) ∧
    (review check_64764830dd78_4 e = absent check_64764830dd78_4.mode ↔ eligible check_64764830dd78_4 e ∧
      e.confirms check_64764830dd78_4.conduct = .no ∧ e.refutes check_64764830dd78_4.conduct = .yes) ∧
    (review check_64764830dd78_4 e = .conflict ↔ eligible check_64764830dd78_4 e ∧
      e.confirms check_64764830dd78_4.conduct = .yes ∧ e.refutes check_64764830dd78_4.conduct = .yes) :=
  outcomes check_64764830dd78_4 e
example : tests check_64764830dd78_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
