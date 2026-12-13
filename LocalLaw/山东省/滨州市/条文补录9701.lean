import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第二十一条（节选）　在室外温度不低于供热系统最低设计温度、建筑围护结构符合当时采暖设计规范标准和室内采暖系统正常运行条件下，供热企业应当保证采暖供热期内热用户卧室、起居室的温度不低于十八摄氏度。
应为事项正反记录核对
-/
def check_5d7cb166ef77_21 : Rule :=
  ⟨"在室外温度不低于供热系统最低设计温度、建筑围护结构符合当时采暖设计规范标准和室内采暖系统正常运行条件下，供热企业", .duty, "保证采暖供热期内热用户卧室、起居室的温度不低于十八摄氏度"⟩
theorem rule_5d7cb166ef77_21 (e : Evidence) :
    (review check_5d7cb166ef77_21 e = present check_5d7cb166ef77_21.mode ↔ eligible check_5d7cb166ef77_21 e ∧
      e.confirms check_5d7cb166ef77_21.conduct = .yes ∧ e.refutes check_5d7cb166ef77_21.conduct = .no) ∧
    (review check_5d7cb166ef77_21 e = absent check_5d7cb166ef77_21.mode ↔ eligible check_5d7cb166ef77_21 e ∧
      e.confirms check_5d7cb166ef77_21.conduct = .no ∧ e.refutes check_5d7cb166ef77_21.conduct = .yes) ∧
    (review check_5d7cb166ef77_21 e = .conflict ↔ eligible check_5d7cb166ef77_21 e ∧
      e.confirms check_5d7cb166ef77_21.conduct = .yes ∧ e.refutes check_5d7cb166ef77_21.conduct = .yes) :=
  outcomes check_5d7cb166ef77_21 e
example : tests check_5d7cb166ef77_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第六十条（节选）　地方性法规被修改的，报经省人民代表大会常务委员会批准后，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_de3dc0281809_60 : Rule :=
  ⟨"地方性法规被修改的，报经省人民代表大会常务委员会批准后，", .duty, "公布新的地方性法规文本"⟩
theorem rule_de3dc0281809_60 (e : Evidence) :
    (review check_de3dc0281809_60 e = present check_de3dc0281809_60.mode ↔ eligible check_de3dc0281809_60 e ∧
      e.confirms check_de3dc0281809_60.conduct = .yes ∧ e.refutes check_de3dc0281809_60.conduct = .no) ∧
    (review check_de3dc0281809_60 e = absent check_de3dc0281809_60.mode ↔ eligible check_de3dc0281809_60 e ∧
      e.confirms check_de3dc0281809_60.conduct = .no ∧ e.refutes check_de3dc0281809_60.conduct = .yes) ∧
    (review check_de3dc0281809_60 e = .conflict ↔ eligible check_de3dc0281809_60 e ∧
      e.confirms check_de3dc0281809_60.conduct = .yes ∧ e.refutes check_de3dc0281809_60.conduct = .yes) :=
  outcomes check_de3dc0281809_60 e
example : tests check_de3dc0281809_60 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第十五条（节选）　城市绿道建设应当依托城市绿地原有的地形、地貌、水体和植被等自然资源，打造通廊串联、结构合理、功能完善的城市绿道网络。
应为事项正反记录核对
-/
def check_2047fc9d98bc_15 : Rule :=
  ⟨"城市绿道建设", .duty, "依托城市绿地原有的地形、地貌、水体和植被等自然资源，打造通廊串联、结构合理、功能完善的城市绿道网络"⟩
theorem rule_2047fc9d98bc_15 (e : Evidence) :
    (review check_2047fc9d98bc_15 e = present check_2047fc9d98bc_15.mode ↔ eligible check_2047fc9d98bc_15 e ∧
      e.confirms check_2047fc9d98bc_15.conduct = .yes ∧ e.refutes check_2047fc9d98bc_15.conduct = .no) ∧
    (review check_2047fc9d98bc_15 e = absent check_2047fc9d98bc_15.mode ↔ eligible check_2047fc9d98bc_15 e ∧
      e.confirms check_2047fc9d98bc_15.conduct = .no ∧ e.refutes check_2047fc9d98bc_15.conduct = .yes) ∧
    (review check_2047fc9d98bc_15 e = .conflict ↔ eligible check_2047fc9d98bc_15 e ∧
      e.confirms check_2047fc9d98bc_15.conduct = .yes ∧ e.refutes check_2047fc9d98bc_15.conduct = .yes) :=
  outcomes check_2047fc9d98bc_15 e
example : tests check_2047fc9d98bc_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第四十二条（节选）　装饰、装修产生的建筑垃圾，业主、施工单位应当按照物业服务人或者社区居委会指定的地点堆放。
应为事项正反记录核对
-/
def check_2db1b8a357d7_42 : Rule :=
  ⟨"装饰、装修产生的建筑垃圾，业主、施工单位", .duty, "按照物业服务人或者社区居委会指定的地点堆放"⟩
theorem rule_2db1b8a357d7_42 (e : Evidence) :
    (review check_2db1b8a357d7_42 e = present check_2db1b8a357d7_42.mode ↔ eligible check_2db1b8a357d7_42 e ∧
      e.confirms check_2db1b8a357d7_42.conduct = .yes ∧ e.refutes check_2db1b8a357d7_42.conduct = .no) ∧
    (review check_2db1b8a357d7_42 e = absent check_2db1b8a357d7_42.mode ↔ eligible check_2db1b8a357d7_42 e ∧
      e.confirms check_2db1b8a357d7_42.conduct = .no ∧ e.refutes check_2db1b8a357d7_42.conduct = .yes) ∧
    (review check_2db1b8a357d7_42 e = .conflict ↔ eligible check_2db1b8a357d7_42 e ∧
      e.confirms check_2db1b8a357d7_42.conduct = .yes ∧ e.refutes check_2db1b8a357d7_42.conduct = .yes) :=
  outcomes check_2db1b8a357d7_42 e
example : tests check_2db1b8a357d7_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第三条（节选）　文明行为促进工作应当构建党委统一领导、政府组织实施、各方分工负责、全社会积极参与的工作机制，以培育和践行社会主义核心价值观为根本，加强社会公德、职业道德、家庭美德、个人品德教育。
应为事项正反记录核对
-/
def check_381d90849260_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "构建党委统一领导、政府组织实施、各方分工负责、全社会积极参与的工作机制，以培育和践行社会主义核心价值观为根本，加强社会公德、职业道德、家庭美德、个人品德教育"⟩
theorem rule_381d90849260_3 (e : Evidence) :
    (review check_381d90849260_3 e = present check_381d90849260_3.mode ↔ eligible check_381d90849260_3 e ∧
      e.confirms check_381d90849260_3.conduct = .yes ∧ e.refutes check_381d90849260_3.conduct = .no) ∧
    (review check_381d90849260_3 e = absent check_381d90849260_3.mode ↔ eligible check_381d90849260_3 e ∧
      e.confirms check_381d90849260_3.conduct = .no ∧ e.refutes check_381d90849260_3.conduct = .yes) ∧
    (review check_381d90849260_3 e = .conflict ↔ eligible check_381d90849260_3 e ∧
      e.confirms check_381d90849260_3.conduct = .yes ∧ e.refutes check_381d90849260_3.conduct = .yes) :=
  outcomes check_381d90849260_3 e
example : tests check_381d90849260_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文节选
第四十条（节选）　对社会反响强烈、群众反映集中的不文明行为，精神文明建设工作机构和有关部门可以在报纸、电视、网站等新闻媒体进行公开曝光。
可选事项正反记录核对
-/
def check_381d90849260_40 : Rule :=
  ⟨"对社会反响强烈、群众反映集中的不文明行为，精神文明建设工作机构和有关部门", .choice, "在报纸、电视、网站等新闻媒体进行公开曝光"⟩
theorem rule_381d90849260_40 (e : Evidence) :
    (review check_381d90849260_40 e = present check_381d90849260_40.mode ↔ eligible check_381d90849260_40 e ∧
      e.confirms check_381d90849260_40.conduct = .yes ∧ e.refutes check_381d90849260_40.conduct = .no) ∧
    (review check_381d90849260_40 e = absent check_381d90849260_40.mode ↔ eligible check_381d90849260_40 e ∧
      e.confirms check_381d90849260_40.conduct = .no ∧ e.refutes check_381d90849260_40.conduct = .yes) ∧
    (review check_381d90849260_40 e = .conflict ↔ eligible check_381d90849260_40 e ∧
      e.confirms check_381d90849260_40.conduct = .yes ∧ e.refutes check_381d90849260_40.conduct = .yes) :=
  outcomes check_381d90849260_40 e
example : tests check_381d90849260_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第十八条（节选）　围填海活动应当执行法律法规和国家有关规定。
应为事项正反记录核对
-/
def check_f21cdff5701b_18 : Rule :=
  ⟨"围填海活动", .duty, "执行法律法规和国家有关规定"⟩
theorem rule_f21cdff5701b_18 (e : Evidence) :
    (review check_f21cdff5701b_18 e = present check_f21cdff5701b_18.mode ↔ eligible check_f21cdff5701b_18 e ∧
      e.confirms check_f21cdff5701b_18.conduct = .yes ∧ e.refutes check_f21cdff5701b_18.conduct = .no) ∧
    (review check_f21cdff5701b_18 e = absent check_f21cdff5701b_18.mode ↔ eligible check_f21cdff5701b_18 e ∧
      e.confirms check_f21cdff5701b_18.conduct = .no ∧ e.refutes check_f21cdff5701b_18.conduct = .yes) ∧
    (review check_f21cdff5701b_18 e = .conflict ↔ eligible check_f21cdff5701b_18 e ∧
      e.confirms check_f21cdff5701b_18.conduct = .yes ∧ e.refutes check_f21cdff5701b_18.conduct = .yes) :=
  outcomes check_f21cdff5701b_18 e
example : tests check_f21cdff5701b_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第十五条（节选）　分类收集、运输单位应当对可回收物、有害垃圾实行预约或者定期收集、运输，对厨余垃圾和其他垃圾实行定时、定点、及时收运，日产日清。
应为事项正反记录核对
-/
def check_d22a4a909097_15 : Rule :=
  ⟨"分类收集、运输单位", .duty, "对可回收物、有害垃圾实行预约或者定期收集、运输，对厨余垃圾和其他垃圾实行定时、定点、及时收运，日产日清"⟩
theorem rule_d22a4a909097_15 (e : Evidence) :
    (review check_d22a4a909097_15 e = present check_d22a4a909097_15.mode ↔ eligible check_d22a4a909097_15 e ∧
      e.confirms check_d22a4a909097_15.conduct = .yes ∧ e.refutes check_d22a4a909097_15.conduct = .no) ∧
    (review check_d22a4a909097_15 e = absent check_d22a4a909097_15.mode ↔ eligible check_d22a4a909097_15 e ∧
      e.confirms check_d22a4a909097_15.conduct = .no ∧ e.refutes check_d22a4a909097_15.conduct = .yes) ∧
    (review check_d22a4a909097_15 e = .conflict ↔ eligible check_d22a4a909097_15 e ∧
      e.confirms check_d22a4a909097_15.conduct = .yes ∧ e.refutes check_d22a4a909097_15.conduct = .yes) :=
  outcomes check_d22a4a909097_15 e
example : tests check_d22a4a909097_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
