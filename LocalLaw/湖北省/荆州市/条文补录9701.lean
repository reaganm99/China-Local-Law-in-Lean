import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第十四条（节选）　立法项目应当在法规立项、起草、提出法规案以及审议、提请表决等环节开展论证评估，健全论证评估体系，保证立法质量。
应为事项正反记录核对
-/
def check_76a43f957cc2_14 : Rule :=
  ⟨"立法项目", .duty, "在法规立项、起草、提出法规案以及审议、提请表决等环节开展论证评估，健全论证评估体系，保证立法质量"⟩
theorem rule_76a43f957cc2_14 (e : Evidence) :
    (review check_76a43f957cc2_14 e = present check_76a43f957cc2_14.mode ↔ eligible check_76a43f957cc2_14 e ∧
      e.confirms check_76a43f957cc2_14.conduct = .yes ∧ e.refutes check_76a43f957cc2_14.conduct = .no) ∧
    (review check_76a43f957cc2_14 e = absent check_76a43f957cc2_14.mode ↔ eligible check_76a43f957cc2_14 e ∧
      e.confirms check_76a43f957cc2_14.conduct = .no ∧ e.refutes check_76a43f957cc2_14.conduct = .yes) ∧
    (review check_76a43f957cc2_14 e = .conflict ↔ eligible check_76a43f957cc2_14 e ∧
      e.confirms check_76a43f957cc2_14.conduct = .yes ∧ e.refutes check_76a43f957cc2_14.conduct = .yes) :=
  outcomes check_76a43f957cc2_14 e
example : tests check_76a43f957cc2_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第四十五条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构应当将法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见。
应为事项正反记录核对
-/
def check_76a43f957cc2_45 : Rule :=
  ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", .duty, "将法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见"⟩
theorem rule_76a43f957cc2_45 (e : Evidence) :
    (review check_76a43f957cc2_45 e = present check_76a43f957cc2_45.mode ↔ eligible check_76a43f957cc2_45 e ∧
      e.confirms check_76a43f957cc2_45.conduct = .yes ∧ e.refutes check_76a43f957cc2_45.conduct = .no) ∧
    (review check_76a43f957cc2_45 e = absent check_76a43f957cc2_45.mode ↔ eligible check_76a43f957cc2_45 e ∧
      e.confirms check_76a43f957cc2_45.conduct = .no ∧ e.refutes check_76a43f957cc2_45.conduct = .yes) ∧
    (review check_76a43f957cc2_45 e = .conflict ↔ eligible check_76a43f957cc2_45 e ∧
      e.confirms check_76a43f957cc2_45.conduct = .yes ∧ e.refutes check_76a43f957cc2_45.conduct = .yes) :=
  outcomes check_76a43f957cc2_45 e
example : tests check_76a43f957cc2_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第五十七条（节选）　法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_76a43f957cc2_57 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_76a43f957cc2_57 (e : Evidence) :
    (review check_76a43f957cc2_57 e = present check_76a43f957cc2_57.mode ↔ eligible check_76a43f957cc2_57 e ∧
      e.confirms check_76a43f957cc2_57.conduct = .yes ∧ e.refutes check_76a43f957cc2_57.conduct = .no) ∧
    (review check_76a43f957cc2_57 e = absent check_76a43f957cc2_57.mode ↔ eligible check_76a43f957cc2_57 e ∧
      e.confirms check_76a43f957cc2_57.conduct = .no ∧ e.refutes check_76a43f957cc2_57.conduct = .yes) ∧
    (review check_76a43f957cc2_57 e = .conflict ↔ eligible check_76a43f957cc2_57 e ∧
      e.confirms check_76a43f957cc2_57.conduct = .yes ∧ e.refutes check_76a43f957cc2_57.conduct = .yes) :=
  outcomes check_76a43f957cc2_57 e
example : tests check_76a43f957cc2_57 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第八条（节选）　从事快递、外卖、租赁等经营活动的企业，应当对用于本单位业务经营的电动自行车加强管理，对驾驶人开展安全知识教育。
应为事项正反记录核对
-/
def check_158a42322335_8 : Rule :=
  ⟨"从事快递、外卖、租赁等经营活动的企业，", .duty, "对用于本单位业务经营的电动自行车加强管理，对驾驶人开展安全知识教育"⟩
theorem rule_158a42322335_8 (e : Evidence) :
    (review check_158a42322335_8 e = present check_158a42322335_8.mode ↔ eligible check_158a42322335_8 e ∧
      e.confirms check_158a42322335_8.conduct = .yes ∧ e.refutes check_158a42322335_8.conduct = .no) ∧
    (review check_158a42322335_8 e = absent check_158a42322335_8.mode ↔ eligible check_158a42322335_8 e ∧
      e.confirms check_158a42322335_8.conduct = .no ∧ e.refutes check_158a42322335_8.conduct = .yes) ∧
    (review check_158a42322335_8 e = .conflict ↔ eligible check_158a42322335_8 e ∧
      e.confirms check_158a42322335_8.conduct = .yes ∧ e.refutes check_158a42322335_8.conduct = .yes) :=
  outcomes check_158a42322335_8 e
example : tests check_158a42322335_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《荆州市长湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557
原文节选
第四十条（节选）　市、区两级人民代表大会常务委员会应当与长湖流域相邻地区同级人民代表大会常务委员会，建立协同监督机制，联合开展执法检查、专题调研等活动，保障有关法律、法规在长湖流域的实施。
应为事项正反记录核对
-/
def check_da85bf6c716e_40 : Rule :=
  ⟨"市、区两级人民代表大会常务委员会", .duty, "与长湖流域相邻地区同级人民代表大会常务委员会，建立协同监督机制，联合开展执法检查、专题调研等活动，保障有关法律、法规在长湖流域的实施"⟩
theorem rule_da85bf6c716e_40 (e : Evidence) :
    (review check_da85bf6c716e_40 e = present check_da85bf6c716e_40.mode ↔ eligible check_da85bf6c716e_40 e ∧
      e.confirms check_da85bf6c716e_40.conduct = .yes ∧ e.refutes check_da85bf6c716e_40.conduct = .no) ∧
    (review check_da85bf6c716e_40 e = absent check_da85bf6c716e_40.mode ↔ eligible check_da85bf6c716e_40 e ∧
      e.confirms check_da85bf6c716e_40.conduct = .no ∧ e.refutes check_da85bf6c716e_40.conduct = .yes) ∧
    (review check_da85bf6c716e_40 e = .conflict ↔ eligible check_da85bf6c716e_40 e ∧
      e.confirms check_da85bf6c716e_40.conduct = .yes ∧ e.refutes check_da85bf6c716e_40.conduct = .yes) :=
  outcomes check_da85bf6c716e_40 e
example : tests check_da85bf6c716e_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
