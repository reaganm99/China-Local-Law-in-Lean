import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第三十六条（节选）　代表建议、批评和意见的内容、办理答复和代表反馈意见等相关信息应当通过省人大常委会门户网站向社会公开，法律规定不应公开和代表认为不宜公开的事项除外。
义务分支的明文例外
-/
def check_99fcf72dac5d_36 : Rule :=
  ⟨"代表建议、批评和意见的内容、办理答复和代表反馈意见等相关信息应当通过省人大常委会门户网站向社会公开，法律规定不应公开和代表认为不宜公开的事项除外。", "代表建议、批评和意见的内容、办理答复和代表反馈意见等相关信息应当通过省人大常委会门户网站向社会公开", "法律规定不应公开和代表认为不宜公开的事项", .duty⟩
theorem rule_99fcf72dac5d_36 (e : Evidence) :
    (review check_99fcf72dac5d_36 e = .setAside ↔ e.generalCase check_99fcf72dac5d_36.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_99fcf72dac5d_36.exception = .yes) ∧
    (e.generalCase check_99fcf72dac5d_36.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_99fcf72dac5d_36.exception = .no → review check_99fcf72dac5d_36 e = active check_99fcf72dac5d_36 e) :=
  ⟨exception_iff check_99fcf72dac5d_36 e, ordinary check_99fcf72dac5d_36 e⟩
example : tests check_99fcf72dac5d_36 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第四十二条（节选）　禁止批准个人在设区的市城市规划区和县（市、区）人民政府所在的城镇规划区内建单家独院住宅的用地申请，但设区的市、县（市、区）人民政府统一规划、集中建设住宅区的除外。
禁止分支的明文例外
-/
def check_a6764ba02342_42 : Rule :=
  ⟨"禁止批准个人在设区的市城市规划区和县（市、区）人民政府所在的城镇规划区内建单家独院住宅的用地申请，但设区的市、县（市、区）人民政府统一规划、集中建设住宅区的除外。", "禁止批准个人在设区的市城市规划区和县（市、区）人民政府所在的城镇规划区内建单家独院住宅的用地申请", "设区的市、县（市、区）人民政府统一规划、集中建设住宅区的", .ban⟩
theorem rule_a6764ba02342_42 (e : Evidence) :
    (review check_a6764ba02342_42 e = .setAside ↔ e.generalCase check_a6764ba02342_42.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_a6764ba02342_42.exception = .yes) ∧
    (e.generalCase check_a6764ba02342_42.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_a6764ba02342_42.exception = .no → review check_a6764ba02342_42 e = active check_a6764ba02342_42 e) :=
  ⟨exception_iff check_a6764ba02342_42 e, ordinary check_a6764ba02342_42 e⟩
example : tests check_a6764ba02342_42 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第二十六条（节选）　矿业权可以依法转让或者出资、抵押等，国家另有规定或者矿业权出让合同另有约定的除外。
选择分支的明文例外
-/
def check_db10386e0afb_26 : Rule :=
  ⟨"矿业权可以依法转让或者出资、抵押等，国家另有规定或者矿业权出让合同另有约定的除外。", "矿业权可以依法转让或者出资、抵押等", "国家另有规定或者矿业权出让合同另有约定的", .option⟩
theorem rule_db10386e0afb_26 (e : Evidence) :
    (review check_db10386e0afb_26 e = .setAside ↔ e.generalCase check_db10386e0afb_26.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_db10386e0afb_26.exception = .yes) ∧
    (e.generalCase check_db10386e0afb_26.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_db10386e0afb_26.exception = .no → review check_db10386e0afb_26 e = active check_db10386e0afb_26 e) :=
  ⟨exception_iff check_db10386e0afb_26 e, ordinary check_db10386e0afb_26 e⟩
example : tests check_db10386e0afb_26 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第二十三条（节选）　禁止向未取得主要农作物种子生产经营许可证者提供主要农作物亲本种子，教学、科研以及农民自繁自用的除外。
禁止分支的明文例外
-/
def check_8bdf4ba8a836_23 : Rule :=
  ⟨"禁止向未取得主要农作物种子生产经营许可证者提供主要农作物亲本种子，教学、科研以及农民自繁自用的除外。", "禁止向未取得主要农作物种子生产经营许可证者提供主要农作物亲本种子", "教学、科研以及农民自繁自用的", .ban⟩
theorem rule_8bdf4ba8a836_23 (e : Evidence) :
    (review check_8bdf4ba8a836_23 e = .setAside ↔ e.generalCase check_8bdf4ba8a836_23.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_8bdf4ba8a836_23.exception = .yes) ∧
    (e.generalCase check_8bdf4ba8a836_23.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_8bdf4ba8a836_23.exception = .no → review check_8bdf4ba8a836_23 e = active check_8bdf4ba8a836_23 e) :=
  ⟨exception_iff check_8bdf4ba8a836_23 e, ordinary check_8bdf4ba8a836_23 e⟩
example : tests check_8bdf4ba8a836_23 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第四十四条（节选）　行政执法机关应当将执法依据、执法权限、执法程序、执法结果、监督方式等有关行政执法信息及时向社会依法公开，但涉及国家秘密、商业秘密和个人隐私的除外。
义务分支的明文例外
-/
def check_10af3cef6da8_44 : Rule :=
  ⟨"行政执法机关应当将执法依据、执法权限、执法程序、执法结果、监督方式等有关行政执法信息及时向社会依法公开，但涉及国家秘密、商业秘密和个人隐私的除外。", "行政执法机关应当将执法依据、执法权限、执法程序、执法结果、监督方式等有关行政执法信息及时向社会依法公开", "涉及国家秘密、商业秘密和个人隐私的", .duty⟩
theorem rule_10af3cef6da8_44 (e : Evidence) :
    (review check_10af3cef6da8_44 e = .setAside ↔ e.generalCase check_10af3cef6da8_44.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_10af3cef6da8_44.exception = .yes) ∧
    (e.generalCase check_10af3cef6da8_44.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_10af3cef6da8_44.exception = .no → review check_10af3cef6da8_44 e = active check_10af3cef6da8_44 e) :=
  ⟨exception_iff check_10af3cef6da8_44 e, ordinary check_10af3cef6da8_44 e⟩
example : tests check_10af3cef6da8_44 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
