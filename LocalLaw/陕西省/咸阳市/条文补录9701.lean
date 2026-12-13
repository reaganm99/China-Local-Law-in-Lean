import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第三条（节选）　备案审查工作应当通过多种方式践行全过程人民民主，保障人民群众对备案审查工作的知情权、参与权、表达权、监督权。
应为事项正反记录核对
-/
def check_3d27038124b3_3 : Rule :=
  ⟨"备案审查工作", .duty, "通过多种方式践行全过程人民民主，保障人民群众对备案审查工作的知情权、参与权、表达权、监督权"⟩
theorem rule_3d27038124b3_3 (e : Evidence) :
    (review check_3d27038124b3_3 e = present check_3d27038124b3_3.mode ↔ eligible check_3d27038124b3_3 e ∧
      e.confirms check_3d27038124b3_3.conduct = .yes ∧ e.refutes check_3d27038124b3_3.conduct = .no) ∧
    (review check_3d27038124b3_3 e = absent check_3d27038124b3_3.mode ↔ eligible check_3d27038124b3_3 e ∧
      e.confirms check_3d27038124b3_3.conduct = .no ∧ e.refutes check_3d27038124b3_3.conduct = .yes) ∧
    (review check_3d27038124b3_3 e = .conflict ↔ eligible check_3d27038124b3_3 e ∧
      e.confirms check_3d27038124b3_3.conduct = .yes ∧ e.refutes check_3d27038124b3_3.conduct = .yes) :=
  outcomes check_3d27038124b3_3 e
example : tests check_3d27038124b3_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第四十五条（节选）　同一行政执法机关同一时期对同一检查对象实施多项检查的，应当合并进行。
应为事项正反记录核对
-/
def check_5ba6611f49a4_45 : Rule :=
  ⟨"同一行政执法机关同一时期对同一检查对象实施多项检查的，", .duty, "合并进行"⟩
theorem rule_5ba6611f49a4_45 (e : Evidence) :
    (review check_5ba6611f49a4_45 e = present check_5ba6611f49a4_45.mode ↔ eligible check_5ba6611f49a4_45 e ∧
      e.confirms check_5ba6611f49a4_45.conduct = .yes ∧ e.refutes check_5ba6611f49a4_45.conduct = .no) ∧
    (review check_5ba6611f49a4_45 e = absent check_5ba6611f49a4_45.mode ↔ eligible check_5ba6611f49a4_45 e ∧
      e.confirms check_5ba6611f49a4_45.conduct = .no ∧ e.refutes check_5ba6611f49a4_45.conduct = .yes) ∧
    (review check_5ba6611f49a4_45 e = .conflict ↔ eligible check_5ba6611f49a4_45 e ∧
      e.confirms check_5ba6611f49a4_45.conduct = .yes ∧ e.refutes check_5ba6611f49a4_45.conduct = .yes) :=
  outcomes check_5ba6611f49a4_45 e
example : tests check_5ba6611f49a4_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第二十三条（节选）　受让方是职务科技成果完成人或者其利害关系人的，应当予以注明。
应为事项正反记录核对
-/
def check_736701d5a470_23 : Rule :=
  ⟨"受让方是职务科技成果完成人或者其利害关系人的，", .duty, "予以注明"⟩
theorem rule_736701d5a470_23 (e : Evidence) :
    (review check_736701d5a470_23 e = present check_736701d5a470_23.mode ↔ eligible check_736701d5a470_23 e ∧
      e.confirms check_736701d5a470_23.conduct = .yes ∧ e.refutes check_736701d5a470_23.conduct = .no) ∧
    (review check_736701d5a470_23 e = absent check_736701d5a470_23.mode ↔ eligible check_736701d5a470_23 e ∧
      e.confirms check_736701d5a470_23.conduct = .no ∧ e.refutes check_736701d5a470_23.conduct = .yes) ∧
    (review check_736701d5a470_23 e = .conflict ↔ eligible check_736701d5a470_23 e ∧
      e.confirms check_736701d5a470_23.conduct = .yes ∧ e.refutes check_736701d5a470_23.conduct = .yes) :=
  outcomes check_736701d5a470_23 e
example : tests check_736701d5a470_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第三十五条（节选）　提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_6cb0dcf265d9_35 : Rule :=
  ⟨"提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会", .choice, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_6cb0dcf265d9_35 (e : Evidence) :
    (review check_6cb0dcf265d9_35 e = present check_6cb0dcf265d9_35.mode ↔ eligible check_6cb0dcf265d9_35 e ∧
      e.confirms check_6cb0dcf265d9_35.conduct = .yes ∧ e.refutes check_6cb0dcf265d9_35.conduct = .no) ∧
    (review check_6cb0dcf265d9_35 e = absent check_6cb0dcf265d9_35.mode ↔ eligible check_6cb0dcf265d9_35 e ∧
      e.confirms check_6cb0dcf265d9_35.conduct = .no ∧ e.refutes check_6cb0dcf265d9_35.conduct = .yes) ∧
    (review check_6cb0dcf265d9_35 e = .conflict ↔ eligible check_6cb0dcf265d9_35 e ∧
      e.confirms check_6cb0dcf265d9_35.conduct = .yes ∧ e.refutes check_6cb0dcf265d9_35.conduct = .yes) :=
  outcomes check_6cb0dcf265d9_35 e
example : tests check_6cb0dcf265d9_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
