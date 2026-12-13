import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第十条（节选）　公共文化设施的选址，应当征求公众意见，遵循人口集中、交通便利、方便参与、易于疏散的原则，符合公共文化设施的功能和特点，远离易燃易爆等存在安全隐患的场所。
明确要求的主语或事项与履行记录
-/
def check_295adec6670b_10 : Rule :=
  ⟨"公共文化设施的选址，", .subject, "应当征求公众意见，遵循人口集中、交通便利、方便参与、易于疏散的原则，符合公共文化设施的功能和特点，远离易燃易爆等存在安全隐患的场所"⟩
theorem rule_295adec6670b_10 (e : Evidence) :
    review check_295adec6670b_10 e = .supports ↔ e.scope check_295adec6670b_10.lead = .yes ∧
      e.subject check_295adec6670b_10.lead = .yes ∧ frameMatches check_295adec6670b_10 e = .yes ∧ e.excepted = .no ∧
      found check_295adec6670b_10 e true = true ∧ found check_295adec6670b_10 e false = false :=
  support_iff check_295adec6670b_10 e
example : tests check_295adec6670b_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27e5d76e03fa
原文节选
第十一条（节选）　携带犬只出户的，应当按照规定佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疫病传播。
明确要求的前件与履行记录
-/
def check_5c36008aaeb7_11 : Rule :=
  ⟨"携带犬只出户的，", .condition, "应当按照规定佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疫病传播"⟩
theorem rule_5c36008aaeb7_11 (e : Evidence) :
    review check_5c36008aaeb7_11 e = .supports ↔ e.scope check_5c36008aaeb7_11.lead = .yes ∧
      e.subject check_5c36008aaeb7_11.lead = .yes ∧ frameMatches check_5c36008aaeb7_11 e = .yes ∧ e.excepted = .no ∧
      found check_5c36008aaeb7_11 e true = true ∧ found check_5c36008aaeb7_11 e false = false :=
  support_iff check_5c36008aaeb7_11 e
example : tests check_5c36008aaeb7_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第二十七条（节选）　高速公路交通安全设施、服务区以及公安机关交通管理部门高速公路安全管理机构的办公用房应当与高速公路同时规划、设计、施工、验收与投入使用。
明确要求的主语或事项与履行记录
-/
def check_aef7a980b8d3_27 : Rule :=
  ⟨"高速公路交通安全设施、服务区以及公安机关交通管理部门高速公路安全管理机构的办公用房", .subject, "应当与高速公路同时规划、设计、施工、验收与投入使用"⟩
theorem rule_aef7a980b8d3_27 (e : Evidence) :
    review check_aef7a980b8d3_27 e = .supports ↔ e.scope check_aef7a980b8d3_27.lead = .yes ∧
      e.subject check_aef7a980b8d3_27.lead = .yes ∧ frameMatches check_aef7a980b8d3_27 e = .yes ∧ e.excepted = .no ∧
      found check_aef7a980b8d3_27 e true = true ∧ found check_aef7a980b8d3_27 e false = false :=
  support_iff check_aef7a980b8d3_27 e
example : tests check_aef7a980b8d3_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文节选
第二十六条（节选）　灾害性天气预报、警报和气象灾害预警信号发布后，对可能造成人员伤亡或者重大财产损失的区域，当地县级以上人民政府应当根据需要及时划定气象灾害危险区，并予以公告。
明确要求的办理场合与履行记录
-/
def check_bbd810c42320_26 : Rule :=
  ⟨"灾害性天气预报、警报和气象灾害预警信号发布后，对可能造成人员伤亡或者重大财产损失的区域，当地县级以上人民政府", .event, "应当根据需要及时划定气象灾害危险区，并予以公告"⟩
theorem rule_bbd810c42320_26 (e : Evidence) :
    review check_bbd810c42320_26 e = .supports ↔ e.scope check_bbd810c42320_26.lead = .yes ∧
      e.subject check_bbd810c42320_26.lead = .yes ∧ frameMatches check_bbd810c42320_26 e = .yes ∧ e.excepted = .no ∧
      found check_bbd810c42320_26 e true = true ∧ found check_bbd810c42320_26 e false = false :=
  support_iff check_bbd810c42320_26 e
example : tests check_bbd810c42320_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第十六条（节选）　传播媒体发表可能造成重大影响的气象预报或者灾害性天气警报的新闻报道，应当征得气象主管机构的同意。
明确要求的主语或事项与履行记录
-/
def check_76b96af48ee4_16 : Rule :=
  ⟨"传播媒体发表可能造成重大影响的气象预报或者灾害性天气警报的新闻报道，", .subject, "应当征得气象主管机构的同意"⟩
theorem rule_76b96af48ee4_16 (e : Evidence) :
    review check_76b96af48ee4_16 e = .supports ↔ e.scope check_76b96af48ee4_16.lead = .yes ∧
      e.subject check_76b96af48ee4_16.lead = .yes ∧ frameMatches check_76b96af48ee4_16 e = .yes ∧ e.excepted = .no ∧
      found check_76b96af48ee4_16 e true = true ∧ found check_76b96af48ee4_16 e false = false :=
  support_iff check_76b96af48ee4_16 e
example : tests check_76b96af48ee4_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第三十八条（节选）　生产、储存、运输、销售、使用、销毁易燃易爆危险品，应当执行消防技术标准和管理规定。
明确要求的主语或事项与履行记录
-/
def check_797aea3f5e44_38 : Rule :=
  ⟨"生产、储存、运输、销售、使用、销毁易燃易爆危险品，", .subject, "应当执行消防技术标准和管理规定"⟩
theorem rule_797aea3f5e44_38 (e : Evidence) :
    review check_797aea3f5e44_38 e = .supports ↔ e.scope check_797aea3f5e44_38.lead = .yes ∧
      e.subject check_797aea3f5e44_38.lead = .yes ∧ frameMatches check_797aea3f5e44_38 e = .yes ∧ e.excepted = .no ∧
      found check_797aea3f5e44_38 e true = true ∧ found check_797aea3f5e44_38 e false = false :=
  support_iff check_797aea3f5e44_38 e
example : tests check_797aea3f5e44_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第三十二条（节选）　戒毒工作应当坚持以人为本、科学戒毒、综合矫治、关怀救助的原则，采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等多种措施帮助吸毒人员戒除毒瘾，教育挽救吸毒人员。
明确要求的主语或事项与履行记录
-/
def check_5438c35b5889_32 : Rule :=
  ⟨"戒毒工作", .subject, "应当坚持以人为本、科学戒毒、综合矫治、关怀救助的原则，采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等多种措施帮助吸毒人员戒除毒瘾，教育挽救吸毒人员"⟩
theorem rule_5438c35b5889_32 (e : Evidence) :
    review check_5438c35b5889_32 e = .supports ↔ e.scope check_5438c35b5889_32.lead = .yes ∧
      e.subject check_5438c35b5889_32.lead = .yes ∧ frameMatches check_5438c35b5889_32 e = .yes ∧ e.excepted = .no ∧
      found check_5438c35b5889_32 e true = true ∧ found check_5438c35b5889_32 e false = false :=
  support_iff check_5438c35b5889_32 e
example : tests check_5438c35b5889_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第三十三条（节选）　公安机关负责对涉嫌吸毒的人员进行检测，被检测人员应当予以配合。
明确要求的主语或事项与履行记录
-/
def check_5438c35b5889_33 : Rule :=
  ⟨"公安机关负责对涉嫌吸毒的人员进行检测，被检测人员", .subject, "应当予以配合"⟩
theorem rule_5438c35b5889_33 (e : Evidence) :
    review check_5438c35b5889_33 e = .supports ↔ e.scope check_5438c35b5889_33.lead = .yes ∧
      e.subject check_5438c35b5889_33.lead = .yes ∧ frameMatches check_5438c35b5889_33 e = .yes ∧ e.excepted = .no ∧
      found check_5438c35b5889_33 e true = true ∧ found check_5438c35b5889_33 e false = false :=
  support_iff check_5438c35b5889_33 e
example : tests check_5438c35b5889_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门在突发事件发生后应当简化财政资金的审批和划拨程序，保障应急处置所需资金。
明确要求的主语或事项与履行记录
-/
def check_afac3910cb48_31 : Rule :=
  ⟨"县级以上人民政府及其有关部门在突发事件发生后", .subject, "应当简化财政资金的审批和划拨程序，保障应急处置所需资金"⟩
theorem rule_afac3910cb48_31 (e : Evidence) :
    review check_afac3910cb48_31 e = .supports ↔ e.scope check_afac3910cb48_31.lead = .yes ∧
      e.subject check_afac3910cb48_31.lead = .yes ∧ frameMatches check_afac3910cb48_31 e = .yes ∧ e.excepted = .no ∧
      found check_afac3910cb48_31 e true = true ∧ found check_afac3910cb48_31 e false = false :=
  support_iff check_afac3910cb48_31 e
example : tests check_afac3910cb48_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第三十四条（节选）　食品小作坊、小餐饮、食品摊贩的生产经营应当符合与其生产经营规模、条件相适应的食品安全要求，保证所生产经营的食品卫生、无毒、无害。
明确要求的主语或事项与履行记录
-/
def check_fc44524b33ec_34 : Rule :=
  ⟨"食品小作坊、小餐饮、食品摊贩的生产经营", .subject, "应当符合与其生产经营规模、条件相适应的食品安全要求，保证所生产经营的食品卫生、无毒、无害"⟩
theorem rule_fc44524b33ec_34 (e : Evidence) :
    review check_fc44524b33ec_34 e = .supports ↔ e.scope check_fc44524b33ec_34.lead = .yes ∧
      e.subject check_fc44524b33ec_34.lead = .yes ∧ frameMatches check_fc44524b33ec_34 e = .yes ∧ e.excepted = .no ∧
      found check_fc44524b33ec_34 e true = true ∧ found check_fc44524b33ec_34 e false = false :=
  support_iff check_fc44524b33ec_34 e
example : tests check_fc44524b33ec_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
