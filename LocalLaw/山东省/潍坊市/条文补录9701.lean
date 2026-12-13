import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第十五条（节选）　在室外温度不低于供热系统最低设计温度、建筑围护结构符合当时采暖设计规范标准和室内采暖系统正常运行条件下，供热企业应当保证采暖供热期内用户卧室、起居室的温度不低于十八摄氏度。
应为事项正反记录核对
-/
def check_b895a1a5951d_15 : Rule :=
  ⟨"在室外温度不低于供热系统最低设计温度、建筑围护结构符合当时采暖设计规范标准和室内采暖系统正常运行条件下，供热企业", .duty, "保证采暖供热期内用户卧室、起居室的温度不低于十八摄氏度"⟩
theorem rule_b895a1a5951d_15 (e : Evidence) :
    (review check_b895a1a5951d_15 e = present check_b895a1a5951d_15.mode ↔ eligible check_b895a1a5951d_15 e ∧
      e.confirms check_b895a1a5951d_15.conduct = .yes ∧ e.refutes check_b895a1a5951d_15.conduct = .no) ∧
    (review check_b895a1a5951d_15 e = absent check_b895a1a5951d_15.mode ↔ eligible check_b895a1a5951d_15 e ∧
      e.confirms check_b895a1a5951d_15.conduct = .no ∧ e.refutes check_b895a1a5951d_15.conduct = .yes) ∧
    (review check_b895a1a5951d_15 e = .conflict ↔ eligible check_b895a1a5951d_15 e ∧
      e.confirms check_b895a1a5951d_15.conduct = .yes ∧ e.refutes check_b895a1a5951d_15.conduct = .yes) :=
  outcomes check_b895a1a5951d_15 e
example : tests check_b895a1a5951d_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
原文节选
第四十五条（节选）　地方性法规被修改的，经省人民代表大会常务委员会批准后，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_644c50a64345_45 : Rule :=
  ⟨"地方性法规被修改的，经省人民代表大会常务委员会批准后，", .duty, "公布新的地方性法规文本"⟩
theorem rule_644c50a64345_45 (e : Evidence) :
    (review check_644c50a64345_45 e = present check_644c50a64345_45.mode ↔ eligible check_644c50a64345_45 e ∧
      e.confirms check_644c50a64345_45.conduct = .yes ∧ e.refutes check_644c50a64345_45.conduct = .no) ∧
    (review check_644c50a64345_45 e = absent check_644c50a64345_45.mode ↔ eligible check_644c50a64345_45 e ∧
      e.confirms check_644c50a64345_45.conduct = .no ∧ e.refutes check_644c50a64345_45.conduct = .yes) ∧
    (review check_644c50a64345_45 e = .conflict ↔ eligible check_644c50a64345_45 e ∧
      e.confirms check_644c50a64345_45.conduct = .yes ∧ e.refutes check_644c50a64345_45.conduct = .yes) :=
  outcomes check_644c50a64345_45 e
example : tests check_644c50a64345_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第八条（节选）　机关、学校和企事业单位的办公场所，以及商业区、住宅区、工业区等封闭管理场所的物业服务人，应当根据实际情况为快递从业人员提供通行、临时停车、派送等必要便利。
应为事项正反记录核对
-/
def check_3b5399f23622_8 : Rule :=
  ⟨"机关、学校和企事业单位的办公场所，以及商业区、住宅区、工业区等封闭管理场所的物业服务人，", .duty, "根据实际情况为快递从业人员提供通行、临时停车、派送等必要便利"⟩
theorem rule_3b5399f23622_8 (e : Evidence) :
    (review check_3b5399f23622_8 e = present check_3b5399f23622_8.mode ↔ eligible check_3b5399f23622_8 e ∧
      e.confirms check_3b5399f23622_8.conduct = .yes ∧ e.refutes check_3b5399f23622_8.conduct = .no) ∧
    (review check_3b5399f23622_8 e = absent check_3b5399f23622_8.mode ↔ eligible check_3b5399f23622_8 e ∧
      e.confirms check_3b5399f23622_8.conduct = .no ∧ e.refutes check_3b5399f23622_8.conduct = .yes) ∧
    (review check_3b5399f23622_8 e = .conflict ↔ eligible check_3b5399f23622_8 e ∧
      e.confirms check_3b5399f23622_8.conduct = .yes ∧ e.refutes check_3b5399f23622_8.conduct = .yes) :=
  outcomes check_3b5399f23622_8 e
example : tests check_3b5399f23622_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421
原文节选
第十五条（节选）　经营快递业务的企业应当将快件投递到约定的收件地址、收件人或者收件人指定的代收人，并告知收件人或者代收人当面验收。
应为事项正反记录核对
-/
def check_3b5399f23622_15 : Rule :=
  ⟨"经营快递业务的企业", .duty, "将快件投递到约定的收件地址、收件人或者收件人指定的代收人，并告知收件人或者代收人当面验收"⟩
theorem rule_3b5399f23622_15 (e : Evidence) :
    (review check_3b5399f23622_15 e = present check_3b5399f23622_15.mode ↔ eligible check_3b5399f23622_15 e ∧
      e.confirms check_3b5399f23622_15.conduct = .yes ∧ e.refutes check_3b5399f23622_15.conduct = .no) ∧
    (review check_3b5399f23622_15 e = absent check_3b5399f23622_15.mode ↔ eligible check_3b5399f23622_15 e ∧
      e.confirms check_3b5399f23622_15.conduct = .no ∧ e.refutes check_3b5399f23622_15.conduct = .yes) ∧
    (review check_3b5399f23622_15 e = .conflict ↔ eligible check_3b5399f23622_15 e ∧
      e.confirms check_3b5399f23622_15.conduct = .yes ∧ e.refutes check_3b5399f23622_15.conduct = .yes) :=
  outcomes check_3b5399f23622_15 e
example : tests check_3b5399f23622_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第二十三条（节选）　围填海活动应当执行法律、法规和国家有关规定。
应为事项正反记录核对
-/
def check_52b38420a9d9_23 : Rule :=
  ⟨"围填海活动", .duty, "执行法律、法规和国家有关规定"⟩
theorem rule_52b38420a9d9_23 (e : Evidence) :
    (review check_52b38420a9d9_23 e = present check_52b38420a9d9_23.mode ↔ eligible check_52b38420a9d9_23 e ∧
      e.confirms check_52b38420a9d9_23.conduct = .yes ∧ e.refutes check_52b38420a9d9_23.conduct = .no) ∧
    (review check_52b38420a9d9_23 e = absent check_52b38420a9d9_23.mode ↔ eligible check_52b38420a9d9_23 e ∧
      e.confirms check_52b38420a9d9_23.conduct = .no ∧ e.refutes check_52b38420a9d9_23.conduct = .yes) ∧
    (review check_52b38420a9d9_23 e = .conflict ↔ eligible check_52b38420a9d9_23 e ∧
      e.confirms check_52b38420a9d9_23.conduct = .yes ∧ e.refutes check_52b38420a9d9_23.conduct = .yes) :=
  outcomes check_52b38420a9d9_23 e
example : tests check_52b38420a9d9_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第二十五条（节选）　市、沿海县级市人民政府应当对海岸带内的珍稀物种、特有物种和重要经济物种等进行分类排查，建立严格保护与利用制度。
应为事项正反记录核对
-/
def check_52b38420a9d9_25 : Rule :=
  ⟨"市、沿海县级市人民政府", .duty, "对海岸带内的珍稀物种、特有物种和重要经济物种等进行分类排查，建立严格保护与利用制度"⟩
theorem rule_52b38420a9d9_25 (e : Evidence) :
    (review check_52b38420a9d9_25 e = present check_52b38420a9d9_25.mode ↔ eligible check_52b38420a9d9_25 e ∧
      e.confirms check_52b38420a9d9_25.conduct = .yes ∧ e.refutes check_52b38420a9d9_25.conduct = .no) ∧
    (review check_52b38420a9d9_25 e = absent check_52b38420a9d9_25.mode ↔ eligible check_52b38420a9d9_25 e ∧
      e.confirms check_52b38420a9d9_25.conduct = .no ∧ e.refutes check_52b38420a9d9_25.conduct = .yes) ∧
    (review check_52b38420a9d9_25 e = .conflict ↔ eligible check_52b38420a9d9_25 e ∧
      e.confirms check_52b38420a9d9_25.conduct = .yes ∧ e.refutes check_52b38420a9d9_25.conduct = .yes) :=
  outcomes check_52b38420a9d9_25 e
example : tests check_52b38420a9d9_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第三十四条（节选）　业主委员会成员、候补成员应当为本物业服务区域的自然人业主或者单位业主授权的自然人代表。
应为事项正反记录核对
-/
def check_979647aa11db_34 : Rule :=
  ⟨"业主委员会成员、候补成员", .duty, "为本物业服务区域的自然人业主或者单位业主授权的自然人代表"⟩
theorem rule_979647aa11db_34 (e : Evidence) :
    (review check_979647aa11db_34 e = present check_979647aa11db_34.mode ↔ eligible check_979647aa11db_34 e ∧
      e.confirms check_979647aa11db_34.conduct = .yes ∧ e.refutes check_979647aa11db_34.conduct = .no) ∧
    (review check_979647aa11db_34 e = absent check_979647aa11db_34.mode ↔ eligible check_979647aa11db_34 e ∧
      e.confirms check_979647aa11db_34.conduct = .no ∧ e.refutes check_979647aa11db_34.conduct = .yes) ∧
    (review check_979647aa11db_34 e = .conflict ↔ eligible check_979647aa11db_34 e ∧
      e.confirms check_979647aa11db_34.conduct = .yes ∧ e.refutes check_979647aa11db_34.conduct = .yes) :=
  outcomes check_979647aa11db_34 e
example : tests check_979647aa11db_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
