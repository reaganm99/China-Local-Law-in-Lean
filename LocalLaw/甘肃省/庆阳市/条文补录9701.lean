import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第三十条（节选）　常务委员会会议审议法规案时，应当邀请有关省和市人民代表大会代表、市人民代表大会常务委员会立法顾问、全过程人民民主立法实践基地负责人列席会议。
应为事项正反记录核对
-/
def check_ccda66aa0b63_30 : Rule :=
  ⟨"常务委员会会议审议法规案时，", .duty, "邀请有关省和市人民代表大会代表、市人民代表大会常务委员会立法顾问、全过程人民民主立法实践基地负责人列席会议"⟩
theorem rule_ccda66aa0b63_30 (e : Evidence) :
    (review check_ccda66aa0b63_30 e = present check_ccda66aa0b63_30.mode ↔ eligible check_ccda66aa0b63_30 e ∧
      e.confirms check_ccda66aa0b63_30.conduct = .yes ∧ e.refutes check_ccda66aa0b63_30.conduct = .no) ∧
    (review check_ccda66aa0b63_30 e = absent check_ccda66aa0b63_30.mode ↔ eligible check_ccda66aa0b63_30 e ∧
      e.confirms check_ccda66aa0b63_30.conduct = .no ∧ e.refutes check_ccda66aa0b63_30.conduct = .yes) ∧
    (review check_ccda66aa0b63_30 e = .conflict ↔ eligible check_ccda66aa0b63_30 e ∧
      e.confirms check_ccda66aa0b63_30.conduct = .yes ∧ e.refutes check_ccda66aa0b63_30.conduct = .yes) :=
  outcomes check_ccda66aa0b63_30 e
example : tests check_ccda66aa0b63_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第四十七条（节选）　经市人民代表大会或者常务委员会表决通过的地方性法规和法规修改、废止决定，市人民代表大会常务委员会法制工作机构应当在该地方性法规和法规修改、废止决定通过之日起一个月内，将常务委员会报请批准的报告连同该法规文本说明及其相关资料报省人民代表大会常务委员会。
应为事项正反记录核对
-/
def check_ccda66aa0b63_47 : Rule :=
  ⟨"经市人民代表大会或者常务委员会表决通过的地方性法规和法规修改、废止决定，市人民代表大会常务委员会法制工作机构", .duty, "在该地方性法规和法规修改、废止决定通过之日起一个月内，将常务委员会报请批准的报告连同该法规文本说明及其相关资料报省人民代表大会常务委员会"⟩
theorem rule_ccda66aa0b63_47 (e : Evidence) :
    (review check_ccda66aa0b63_47 e = present check_ccda66aa0b63_47.mode ↔ eligible check_ccda66aa0b63_47 e ∧
      e.confirms check_ccda66aa0b63_47.conduct = .yes ∧ e.refutes check_ccda66aa0b63_47.conduct = .no) ∧
    (review check_ccda66aa0b63_47 e = absent check_ccda66aa0b63_47.mode ↔ eligible check_ccda66aa0b63_47 e ∧
      e.confirms check_ccda66aa0b63_47.conduct = .no ∧ e.refutes check_ccda66aa0b63_47.conduct = .yes) ∧
    (review check_ccda66aa0b63_47 e = .conflict ↔ eligible check_ccda66aa0b63_47 e ∧
      e.confirms check_ccda66aa0b63_47.conduct = .yes ∧ e.refutes check_ccda66aa0b63_47.conduct = .yes) :=
  outcomes check_ccda66aa0b63_47 e
example : tests check_ccda66aa0b63_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第十九条（节选）　实行政府定价的收费停车设施，经营者或者管理者应当到发展改革部门进行价格核定及设置明码标价牌。
应为事项正反记录核对
-/
def check_75c11ec3df8f_19 : Rule :=
  ⟨"实行政府定价的收费停车设施，经营者或者管理者", .duty, "到发展改革部门进行价格核定及设置明码标价牌"⟩
theorem rule_75c11ec3df8f_19 (e : Evidence) :
    (review check_75c11ec3df8f_19 e = present check_75c11ec3df8f_19.mode ↔ eligible check_75c11ec3df8f_19 e ∧
      e.confirms check_75c11ec3df8f_19.conduct = .yes ∧ e.refutes check_75c11ec3df8f_19.conduct = .no) ∧
    (review check_75c11ec3df8f_19 e = absent check_75c11ec3df8f_19.mode ↔ eligible check_75c11ec3df8f_19 e ∧
      e.confirms check_75c11ec3df8f_19.conduct = .no ∧ e.refutes check_75c11ec3df8f_19.conduct = .yes) ∧
    (review check_75c11ec3df8f_19 e = .conflict ↔ eligible check_75c11ec3df8f_19 e ∧
      e.confirms check_75c11ec3df8f_19.conduct = .yes ∧ e.refutes check_75c11ec3df8f_19.conduct = .yes) :=
  outcomes check_75c11ec3df8f_19 e
example : tests check_75c11ec3df8f_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第二十条（节选）　业主委员会应当做好业主大会会议记录。
应为事项正反记录核对
-/
def check_e39cb1f0f207_20 : Rule :=
  ⟨"业主委员会", .duty, "做好业主大会会议记录"⟩
theorem rule_e39cb1f0f207_20 (e : Evidence) :
    (review check_e39cb1f0f207_20 e = present check_e39cb1f0f207_20.mode ↔ eligible check_e39cb1f0f207_20 e ∧
      e.confirms check_e39cb1f0f207_20.conduct = .yes ∧ e.refutes check_e39cb1f0f207_20.conduct = .no) ∧
    (review check_e39cb1f0f207_20 e = absent check_e39cb1f0f207_20.mode ↔ eligible check_e39cb1f0f207_20 e ∧
      e.confirms check_e39cb1f0f207_20.conduct = .no ∧ e.refutes check_e39cb1f0f207_20.conduct = .yes) ∧
    (review check_e39cb1f0f207_20 e = .conflict ↔ eligible check_e39cb1f0f207_20 e ∧
      e.confirms check_e39cb1f0f207_20.conduct = .yes ∧ e.refutes check_e39cb1f0f207_20.conduct = .yes) :=
  outcomes check_e39cb1f0f207_20 e
example : tests check_e39cb1f0f207_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第三十二条（节选）　在业主、业主大会选聘物业服务人之前，建设单位选聘物业服务人，应当签订书面的前期物业服务合同。
应为事项正反记录核对
-/
def check_e39cb1f0f207_32 : Rule :=
  ⟨"在业主、业主大会选聘物业服务人之前，建设单位选聘物业服务人，", .duty, "签订书面的前期物业服务合同"⟩
theorem rule_e39cb1f0f207_32 (e : Evidence) :
    (review check_e39cb1f0f207_32 e = present check_e39cb1f0f207_32.mode ↔ eligible check_e39cb1f0f207_32 e ∧
      e.confirms check_e39cb1f0f207_32.conduct = .yes ∧ e.refutes check_e39cb1f0f207_32.conduct = .no) ∧
    (review check_e39cb1f0f207_32 e = absent check_e39cb1f0f207_32.mode ↔ eligible check_e39cb1f0f207_32 e ∧
      e.confirms check_e39cb1f0f207_32.conduct = .no ∧ e.refutes check_e39cb1f0f207_32.conduct = .yes) ∧
    (review check_e39cb1f0f207_32 e = .conflict ↔ eligible check_e39cb1f0f207_32 e ∧
      e.confirms check_e39cb1f0f207_32.conduct = .yes ∧ e.refutes check_e39cb1f0f207_32.conduct = .yes) :=
  outcomes check_e39cb1f0f207_32 e
example : tests check_e39cb1f0f207_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第五十八条（节选）　物业管理区域内，供水、供电、供气、供暖、通信、有线电视等单位应当向最终用户收取有关费用。
应为事项正反记录核对
-/
def check_e39cb1f0f207_58 : Rule :=
  ⟨"物业管理区域内，供水、供电、供气、供暖、通信、有线电视等单位", .duty, "向最终用户收取有关费用"⟩
theorem rule_e39cb1f0f207_58 (e : Evidence) :
    (review check_e39cb1f0f207_58 e = present check_e39cb1f0f207_58.mode ↔ eligible check_e39cb1f0f207_58 e ∧
      e.confirms check_e39cb1f0f207_58.conduct = .yes ∧ e.refutes check_e39cb1f0f207_58.conduct = .no) ∧
    (review check_e39cb1f0f207_58 e = absent check_e39cb1f0f207_58.mode ↔ eligible check_e39cb1f0f207_58 e ∧
      e.confirms check_e39cb1f0f207_58.conduct = .no ∧ e.refutes check_e39cb1f0f207_58.conduct = .yes) ∧
    (review check_e39cb1f0f207_58 e = .conflict ↔ eligible check_e39cb1f0f207_58 e ∧
      e.confirms check_e39cb1f0f207_58.conduct = .yes ∧ e.refutes check_e39cb1f0f207_58.conduct = .yes) :=
  outcomes check_e39cb1f0f207_58 e
example : tests check_e39cb1f0f207_58 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第七十一条（节选）　使用住宅专项维修资金，涉及尚未售出的住宅物业、非住宅物业或者建设单位、公有住房售房单位保留自用、经营的，建设单位、公有住房售房单位应当按照该物业的建筑面积，分摊维修和更新、改造费用。
应为事项正反记录核对
-/
def check_e39cb1f0f207_71 : Rule :=
  ⟨"使用住宅专项维修资金，涉及尚未售出的住宅物业、非住宅物业或者建设单位、公有住房售房单位保留自用、经营的，建设单位、公有住房售房单位", .duty, "按照该物业的建筑面积，分摊维修和更新、改造费用"⟩
theorem rule_e39cb1f0f207_71 (e : Evidence) :
    (review check_e39cb1f0f207_71 e = present check_e39cb1f0f207_71.mode ↔ eligible check_e39cb1f0f207_71 e ∧
      e.confirms check_e39cb1f0f207_71.conduct = .yes ∧ e.refutes check_e39cb1f0f207_71.conduct = .no) ∧
    (review check_e39cb1f0f207_71 e = absent check_e39cb1f0f207_71.mode ↔ eligible check_e39cb1f0f207_71 e ∧
      e.confirms check_e39cb1f0f207_71.conduct = .no ∧ e.refutes check_e39cb1f0f207_71.conduct = .yes) ∧
    (review check_e39cb1f0f207_71 e = .conflict ↔ eligible check_e39cb1f0f207_71 e ∧
      e.confirms check_e39cb1f0f207_71.conduct = .yes ∧ e.refutes check_e39cb1f0f207_71.conduct = .yes) :=
  outcomes check_e39cb1f0f207_71 e
example : tests check_e39cb1f0f207_71 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
