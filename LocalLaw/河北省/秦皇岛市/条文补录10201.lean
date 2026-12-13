import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第五十四条（节选）　违反本条例第三十五条规定，责任人未履行相关义务的，按照《河北省大气污染防治条例》等有关法律、法规的规定处罚。
同版引条前件
-/
def check_8187ee855d7d_54 : Rule :=
  ⟨⟨"8187ee855d7d", 35, 0, 0⟩, "责任人未履行相关义务的，按照《河北省大气污染防治条例》等有关法律、法规的规定处罚"⟩
theorem rule_8187ee855d7d_54 (e : Evidence) :
    review check_8187ee855d7d_54 e = .triggerMatched ↔
      e.basis = check_8187ee855d7d_54.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8187ee855d7d_54.remainder = .yes :=
  trigger_iff check_8187ee855d7d_54 e
example : tests check_8187ee855d7d_54 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第五十一条（节选）　违反本条例第十六条第二款规定，在线旅游经营者擅自屏蔽、删除旅游者对其产品和服务的不利评价或者误导、引诱、替代、强制旅游者作出有利评价的，由市场监督管理部门依照《中华人民共和国电子商务法》的相关规定处罚。
同版引款前件
-/
def check_c815a808ddc9_51 : Rule :=
  ⟨⟨"c815a808ddc9", 16, 2, 0⟩, "在线旅游经营者擅自屏蔽、删除旅游者对其产品和服务的不利评价或者误导、引诱、替代、强制旅游者作出有利评价的，由市场监督管理部门依照《中华人民共和国电子商务法》的相关规定处罚"⟩
theorem rule_c815a808ddc9_51 (e : Evidence) :
    review check_c815a808ddc9_51 e = .triggerMatched ↔
      e.basis = check_c815a808ddc9_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c815a808ddc9_51.remainder = .yes :=
  trigger_iff check_c815a808ddc9_51 e
example : tests check_c815a808ddc9_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第六十一条（节选）　违反本条例第四十三条规定的，由有关部门依照客运管理相关法律、法规进行处罚。
同版引条前件
-/
def check_c815a808ddc9_61 : Rule :=
  ⟨⟨"c815a808ddc9", 43, 0, 0⟩, "由有关部门依照客运管理相关法律、法规进行处罚"⟩
theorem rule_c815a808ddc9_61 (e : Evidence) :
    review check_c815a808ddc9_61 e = .triggerMatched ↔
      e.basis = check_c815a808ddc9_61.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c815a808ddc9_61.remainder = .yes :=
  trigger_iff check_c815a808ddc9_61 e
example : tests check_c815a808ddc9_61 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第三十一条（节选）　违反本条例第十二条规定，未经批准擅自设立海水浴场，或者擅自封闭规划的通道阻碍公众进入海水浴场的，由县、区人民政府海水浴场主管部门会同自然资源和规划、城市管理综合行政执法、住房和城乡建设等部门依照《中华人民共和国城乡规划法》《中华人民共和国海域使用管理法》等法律、法规的有关规定处理。
同版引条前件
-/
def check_89e5066661fc_31 : Rule :=
  ⟨⟨"89e5066661fc", 12, 0, 0⟩, "未经批准擅自设立海水浴场，或者擅自封闭规划的通道阻碍公众进入海水浴场的，由县、区人民政府海水浴场主管部门会同自然资源和规划、城市管理综合行政执法、住房和城乡建设等部门依照《中华人民共和国城乡规划法》《中华人民共和国海域使用管理法》等法律、法规的有关规定处理"⟩
theorem rule_89e5066661fc_31 (e : Evidence) :
    review check_89e5066661fc_31 e = .triggerMatched ↔
      e.basis = check_89e5066661fc_31.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_89e5066661fc_31.remainder = .yes :=
  trigger_iff check_89e5066661fc_31 e
example : tests check_89e5066661fc_31 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第二十九条（节选）　违反本条例第二十一条规定，海绵城市设施运营维护责任单位未履行定期巡查、维修和养护责任，造成设施不能正常运行的，由有关行政主管部门依据有关法律、法规予以处罚。
同版引条前件
-/
def check_0b9e448314bf_29 : Rule :=
  ⟨⟨"0b9e448314bf", 21, 0, 0⟩, "海绵城市设施运营维护责任单位未履行定期巡查、维修和养护责任，造成设施不能正常运行的，由有关行政主管部门依据有关法律、法规予以处罚"⟩
theorem rule_0b9e448314bf_29 (e : Evidence) :
    review check_0b9e448314bf_29 e = .triggerMatched ↔
      e.basis = check_0b9e448314bf_29.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0b9e448314bf_29.remainder = .yes :=
  trigger_iff check_0b9e448314bf_29 e
example : tests check_0b9e448314bf_29 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第三十五条（节选）　违反本条例第二十四条规定，盗伐、滥伐饮用水水源保护区内的公益林的，由林业主管部门依据《中华人民共和国森林法》等法律、法规予以处罚。
同版引条前件
-/
def check_52659eff2075_35 : Rule :=
  ⟨⟨"52659eff2075", 24, 0, 0⟩, "盗伐、滥伐饮用水水源保护区内的公益林的，由林业主管部门依据《中华人民共和国森林法》等法律、法规予以处罚"⟩
theorem rule_52659eff2075_35 (e : Evidence) :
    review check_52659eff2075_35 e = .triggerMatched ↔
      e.basis = check_52659eff2075_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_52659eff2075_35.remainder = .yes :=
  trigger_iff check_52659eff2075_35 e
example : tests check_52659eff2075_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
