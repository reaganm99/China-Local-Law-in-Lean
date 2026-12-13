import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第十六条（节选）　立法项目应当在法规立项、起草、提出法规案以及审议、提请表决等环节开展论证评估，保证立法质量。
应为事项正反记录核对
-/
def check_e2c60e2ae236_16 : Rule :=
  ⟨"立法项目", .duty, "在法规立项、起草、提出法规案以及审议、提请表决等环节开展论证评估，保证立法质量"⟩
theorem rule_e2c60e2ae236_16 (e : Evidence) :
    (review check_e2c60e2ae236_16 e = present check_e2c60e2ae236_16.mode ↔ eligible check_e2c60e2ae236_16 e ∧
      e.confirms check_e2c60e2ae236_16.conduct = .yes ∧ e.refutes check_e2c60e2ae236_16.conduct = .no) ∧
    (review check_e2c60e2ae236_16 e = absent check_e2c60e2ae236_16.mode ↔ eligible check_e2c60e2ae236_16 e ∧
      e.confirms check_e2c60e2ae236_16.conduct = .no ∧ e.refutes check_e2c60e2ae236_16.conduct = .yes) ∧
    (review check_e2c60e2ae236_16 e = .conflict ↔ eligible check_e2c60e2ae236_16 e ∧
      e.confirms check_e2c60e2ae236_16.conduct = .yes ∧ e.refutes check_e2c60e2ae236_16.conduct = .yes) :=
  outcomes check_e2c60e2ae236_16 e
example : tests check_e2c60e2ae236_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第五十八条（节选）　法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_e2c60e2ae236_58 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_e2c60e2ae236_58 (e : Evidence) :
    (review check_e2c60e2ae236_58 e = present check_e2c60e2ae236_58.mode ↔ eligible check_e2c60e2ae236_58 e ∧
      e.confirms check_e2c60e2ae236_58.conduct = .yes ∧ e.refutes check_e2c60e2ae236_58.conduct = .no) ∧
    (review check_e2c60e2ae236_58 e = absent check_e2c60e2ae236_58.mode ↔ eligible check_e2c60e2ae236_58 e ∧
      e.confirms check_e2c60e2ae236_58.conduct = .no ∧ e.refutes check_e2c60e2ae236_58.conduct = .yes) ∧
    (review check_e2c60e2ae236_58 e = .conflict ↔ eligible check_e2c60e2ae236_58 e ∧
      e.confirms check_e2c60e2ae236_58.conduct = .yes ∧ e.refutes check_e2c60e2ae236_58.conduct = .yes) :=
  outcomes check_e2c60e2ae236_58 e
example : tests check_e2c60e2ae236_58 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第十九条（节选）　餐饮服务经营者应当开展反食品浪费宣传，在醒目位置张贴或者摆放反食品浪费标识，提供公筷公勺和打包服务，推行分餐制，提醒消费者按需适量点餐、取餐。
应为事项正反记录核对
-/
def check_fadb820f5d6d_19 : Rule :=
  ⟨"餐饮服务经营者", .duty, "开展反食品浪费宣传，在醒目位置张贴或者摆放反食品浪费标识，提供公筷公勺和打包服务，推行分餐制，提醒消费者按需适量点餐、取餐"⟩
theorem rule_fadb820f5d6d_19 (e : Evidence) :
    (review check_fadb820f5d6d_19 e = present check_fadb820f5d6d_19.mode ↔ eligible check_fadb820f5d6d_19 e ∧
      e.confirms check_fadb820f5d6d_19.conduct = .yes ∧ e.refutes check_fadb820f5d6d_19.conduct = .no) ∧
    (review check_fadb820f5d6d_19 e = absent check_fadb820f5d6d_19.mode ↔ eligible check_fadb820f5d6d_19 e ∧
      e.confirms check_fadb820f5d6d_19.conduct = .no ∧ e.refutes check_fadb820f5d6d_19.conduct = .yes) ∧
    (review check_fadb820f5d6d_19 e = .conflict ↔ eligible check_fadb820f5d6d_19 e ∧
      e.confirms check_fadb820f5d6d_19.conduct = .yes ∧ e.refutes check_fadb820f5d6d_19.conduct = .yes) :=
  outcomes check_fadb820f5d6d_19 e
example : tests check_fadb820f5d6d_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第四条（节选）　陆水流域保护应当坚持保护优先、绿色发展，统一规划、合理利用，系统治理、损害担责的原则。
应为事项正反记录核对
-/
def check_4f9ed77475b2_4 : Rule :=
  ⟨"陆水流域保护", .duty, "坚持保护优先、绿色发展，统一规划、合理利用，系统治理、损害担责的原则"⟩
theorem rule_4f9ed77475b2_4 (e : Evidence) :
    (review check_4f9ed77475b2_4 e = present check_4f9ed77475b2_4.mode ↔ eligible check_4f9ed77475b2_4 e ∧
      e.confirms check_4f9ed77475b2_4.conduct = .yes ∧ e.refutes check_4f9ed77475b2_4.conduct = .no) ∧
    (review check_4f9ed77475b2_4 e = absent check_4f9ed77475b2_4.mode ↔ eligible check_4f9ed77475b2_4 e ∧
      e.confirms check_4f9ed77475b2_4.conduct = .no ∧ e.refutes check_4f9ed77475b2_4.conduct = .yes) ∧
    (review check_4f9ed77475b2_4 e = .conflict ↔ eligible check_4f9ed77475b2_4 e ∧
      e.confirms check_4f9ed77475b2_4.conduct = .yes ∧ e.refutes check_4f9ed77475b2_4.conduct = .yes) :=
  outcomes check_4f9ed77475b2_4 e
example : tests check_4f9ed77475b2_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第三十条（节选）　任何单位和个人不得在陆水水域利用船舶或者浮动设施从事除成品快餐之外的餐饮服务。
禁止事项正反记录核对
-/
def check_4f9ed77475b2_30 : Rule :=
  ⟨"任何单位和个人", .ban, "在陆水水域利用船舶或者浮动设施从事除成品快餐之外的餐饮服务"⟩
theorem rule_4f9ed77475b2_30 (e : Evidence) :
    (review check_4f9ed77475b2_30 e = present check_4f9ed77475b2_30.mode ↔ eligible check_4f9ed77475b2_30 e ∧
      e.confirms check_4f9ed77475b2_30.conduct = .yes ∧ e.refutes check_4f9ed77475b2_30.conduct = .no) ∧
    (review check_4f9ed77475b2_30 e = absent check_4f9ed77475b2_30.mode ↔ eligible check_4f9ed77475b2_30 e ∧
      e.confirms check_4f9ed77475b2_30.conduct = .no ∧ e.refutes check_4f9ed77475b2_30.conduct = .yes) ∧
    (review check_4f9ed77475b2_30 e = .conflict ↔ eligible check_4f9ed77475b2_30 e ∧
      e.confirms check_4f9ed77475b2_30.conduct = .yes ∧ e.refutes check_4f9ed77475b2_30.conduct = .yes) :=
  outcomes check_4f9ed77475b2_30 e
example : tests check_4f9ed77475b2_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
