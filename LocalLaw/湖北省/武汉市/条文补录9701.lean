import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第五十二条（节选）　对风景区内的环境和设施造成破坏的单位和个人，应当在规定期限内恢复环境原貌、修复设施或者承担恢复环境原貌、修复设施的费用。
应为事项正反记录核对
-/
def check_423e666bec29_52 : Rule :=
  ⟨"对风景区内的环境和设施造成破坏的单位和个人，", .duty, "在规定期限内恢复环境原貌、修复设施或者承担恢复环境原貌、修复设施的费用"⟩
theorem rule_423e666bec29_52 (e : Evidence) :
    (review check_423e666bec29_52 e = present check_423e666bec29_52.mode ↔ eligible check_423e666bec29_52 e ∧
      e.confirms check_423e666bec29_52.conduct = .yes ∧ e.refutes check_423e666bec29_52.conduct = .no) ∧
    (review check_423e666bec29_52 e = absent check_423e666bec29_52.mode ↔ eligible check_423e666bec29_52 e ∧
      e.confirms check_423e666bec29_52.conduct = .no ∧ e.refutes check_423e666bec29_52.conduct = .yes) ∧
    (review check_423e666bec29_52 e = .conflict ↔ eligible check_423e666bec29_52 e ∧
      e.confirms check_423e666bec29_52.conduct = .yes ∧ e.refutes check_423e666bec29_52.conduct = .yes) :=
  outcomes check_423e666bec29_52 e
example : tests check_423e666bec29_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第十二条（节选）　被授予专利权的单位，应当自被授予专利权之日起三个月内，给予发明人或者设计人奖励。
应为事项正反记录核对
-/
def check_fdfd0380d46d_12 : Rule :=
  ⟨"被授予专利权的单位，", .duty, "自被授予专利权之日起三个月内，给予发明人或者设计人奖励"⟩
theorem rule_fdfd0380d46d_12 (e : Evidence) :
    (review check_fdfd0380d46d_12 e = present check_fdfd0380d46d_12.mode ↔ eligible check_fdfd0380d46d_12 e ∧
      e.confirms check_fdfd0380d46d_12.conduct = .yes ∧ e.refutes check_fdfd0380d46d_12.conduct = .no) ∧
    (review check_fdfd0380d46d_12 e = absent check_fdfd0380d46d_12.mode ↔ eligible check_fdfd0380d46d_12 e ∧
      e.confirms check_fdfd0380d46d_12.conduct = .no ∧ e.refutes check_fdfd0380d46d_12.conduct = .yes) ∧
    (review check_fdfd0380d46d_12 e = .conflict ↔ eligible check_fdfd0380d46d_12 e ∧
      e.confirms check_fdfd0380d46d_12.conduct = .yes ∧ e.refutes check_fdfd0380d46d_12.conduct = .yes) :=
  outcomes check_fdfd0380d46d_12 e
example : tests check_fdfd0380d46d_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第三十三条（节选）　常务委员会分组会议审议地方性法规案时，根据小组要求，有关机关、组织应当派人介绍情况。
应为事项正反记录核对
-/
def check_e5f148387d01_33 : Rule :=
  ⟨"常务委员会分组会议审议地方性法规案时，根据小组要求，有关机关、组织", .duty, "派人介绍情况"⟩
theorem rule_e5f148387d01_33 (e : Evidence) :
    (review check_e5f148387d01_33 e = present check_e5f148387d01_33.mode ↔ eligible check_e5f148387d01_33 e ∧
      e.confirms check_e5f148387d01_33.conduct = .yes ∧ e.refutes check_e5f148387d01_33.conduct = .no) ∧
    (review check_e5f148387d01_33 e = absent check_e5f148387d01_33.mode ↔ eligible check_e5f148387d01_33 e ∧
      e.confirms check_e5f148387d01_33.conduct = .no ∧ e.refutes check_e5f148387d01_33.conduct = .yes) ∧
    (review check_e5f148387d01_33 e = .conflict ↔ eligible check_e5f148387d01_33 e ∧
      e.confirms check_e5f148387d01_33.conduct = .yes ∧ e.refutes check_e5f148387d01_33.conduct = .yes) :=
  outcomes check_e5f148387d01_33 e
example : tests check_e5f148387d01_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第七条（节选）　市、区司法行政部门应当和市、区人民法院建立联系协调机制，研究民间纠纷和人民调解工作中的突出问题，协调、指导人民调解工作。
应为事项正反记录核对
-/
def check_48547aa4c076_7 : Rule :=
  ⟨"市、区司法行政部门", .duty, "和市、区人民法院建立联系协调机制，研究民间纠纷和人民调解工作中的突出问题，协调、指导人民调解工作"⟩
theorem rule_48547aa4c076_7 (e : Evidence) :
    (review check_48547aa4c076_7 e = present check_48547aa4c076_7.mode ↔ eligible check_48547aa4c076_7 e ∧
      e.confirms check_48547aa4c076_7.conduct = .yes ∧ e.refutes check_48547aa4c076_7.conduct = .no) ∧
    (review check_48547aa4c076_7 e = absent check_48547aa4c076_7.mode ↔ eligible check_48547aa4c076_7 e ∧
      e.confirms check_48547aa4c076_7.conduct = .no ∧ e.refutes check_48547aa4c076_7.conduct = .yes) ∧
    (review check_48547aa4c076_7 e = .conflict ↔ eligible check_48547aa4c076_7 e ∧
      e.confirms check_48547aa4c076_7.conduct = .yes ∧ e.refutes check_48547aa4c076_7.conduct = .yes) :=
  outcomes check_48547aa4c076_7 e
example : tests check_48547aa4c076_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第十六条（节选）　依法设立的科技成果评估机构，必须客观公正地对科技成果的水平和价值进行评估，为科技成果转化提供依据。
应为事项正反记录核对
-/
def check_ce65f8a77d3f_16 : Rule :=
  ⟨"依法设立的科技成果评估机构，", .duty, "客观公正地对科技成果的水平和价值进行评估，为科技成果转化提供依据"⟩
theorem rule_ce65f8a77d3f_16 (e : Evidence) :
    (review check_ce65f8a77d3f_16 e = present check_ce65f8a77d3f_16.mode ↔ eligible check_ce65f8a77d3f_16 e ∧
      e.confirms check_ce65f8a77d3f_16.conduct = .yes ∧ e.refutes check_ce65f8a77d3f_16.conduct = .no) ∧
    (review check_ce65f8a77d3f_16 e = absent check_ce65f8a77d3f_16.mode ↔ eligible check_ce65f8a77d3f_16 e ∧
      e.confirms check_ce65f8a77d3f_16.conduct = .no ∧ e.refutes check_ce65f8a77d3f_16.conduct = .yes) ∧
    (review check_ce65f8a77d3f_16 e = .conflict ↔ eligible check_ce65f8a77d3f_16 e ∧
      e.confirms check_ce65f8a77d3f_16.conduct = .yes ∧ e.refutes check_ce65f8a77d3f_16.conduct = .yes) :=
  outcomes check_ce65f8a77d3f_16 e
example : tests check_ce65f8a77d3f_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第二十八条（节选）　以职务科技成果折股投资的，该职务科技成果完成者以及在该项科技成果转化中做出突出贡献的人员，可以占有一定比例的股份。
可选事项正反记录核对
-/
def check_ce65f8a77d3f_28 : Rule :=
  ⟨"以职务科技成果折股投资的，该职务科技成果完成者以及在该项科技成果转化中做出突出贡献的人员，", .choice, "占有一定比例的股份"⟩
theorem rule_ce65f8a77d3f_28 (e : Evidence) :
    (review check_ce65f8a77d3f_28 e = present check_ce65f8a77d3f_28.mode ↔ eligible check_ce65f8a77d3f_28 e ∧
      e.confirms check_ce65f8a77d3f_28.conduct = .yes ∧ e.refutes check_ce65f8a77d3f_28.conduct = .no) ∧
    (review check_ce65f8a77d3f_28 e = absent check_ce65f8a77d3f_28.mode ↔ eligible check_ce65f8a77d3f_28 e ∧
      e.confirms check_ce65f8a77d3f_28.conduct = .no ∧ e.refutes check_ce65f8a77d3f_28.conduct = .yes) ∧
    (review check_ce65f8a77d3f_28 e = .conflict ↔ eligible check_ce65f8a77d3f_28 e ∧
      e.confirms check_ce65f8a77d3f_28.conduct = .yes ∧ e.refutes check_ce65f8a77d3f_28.conduct = .yes) :=
  outcomes check_ce65f8a77d3f_28 e
example : tests check_ce65f8a77d3f_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第三条（节选）　促进革命老区发展应当坚持政府主导、部门协同、社会参与、重点扶持、自我发展的原则，加快实现革命老区基本公共服务均等化，重点发展生态和红色旅游，促进产业融合发展。
应为事项正反记录核对
-/
def check_c3fad2fc045b_3 : Rule :=
  ⟨"促进革命老区发展", .duty, "坚持政府主导、部门协同、社会参与、重点扶持、自我发展的原则，加快实现革命老区基本公共服务均等化，重点发展生态和红色旅游，促进产业融合发展"⟩
theorem rule_c3fad2fc045b_3 (e : Evidence) :
    (review check_c3fad2fc045b_3 e = present check_c3fad2fc045b_3.mode ↔ eligible check_c3fad2fc045b_3 e ∧
      e.confirms check_c3fad2fc045b_3.conduct = .yes ∧ e.refutes check_c3fad2fc045b_3.conduct = .no) ∧
    (review check_c3fad2fc045b_3 e = absent check_c3fad2fc045b_3.mode ↔ eligible check_c3fad2fc045b_3 e ∧
      e.confirms check_c3fad2fc045b_3.conduct = .no ∧ e.refutes check_c3fad2fc045b_3.conduct = .yes) ∧
    (review check_c3fad2fc045b_3 e = .conflict ↔ eligible check_c3fad2fc045b_3 e ∧
      e.confirms check_c3fad2fc045b_3.conduct = .yes ∧ e.refutes check_c3fad2fc045b_3.conduct = .yes) :=
  outcomes check_c3fad2fc045b_3 e
example : tests check_c3fad2fc045b_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市促进革命老区发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281ea36aee
原文节选
第二十四条（节选）　对促进革命老区发展作出突出贡献的单位或者个人，市人民政府、革命老区所在地的区人民政府应当予以通报表扬。
应为事项正反记录核对
-/
def check_c3fad2fc045b_24 : Rule :=
  ⟨"对促进革命老区发展作出突出贡献的单位或者个人，市人民政府、革命老区所在地的区人民政府", .duty, "予以通报表扬"⟩
theorem rule_c3fad2fc045b_24 (e : Evidence) :
    (review check_c3fad2fc045b_24 e = present check_c3fad2fc045b_24.mode ↔ eligible check_c3fad2fc045b_24 e ∧
      e.confirms check_c3fad2fc045b_24.conduct = .yes ∧ e.refutes check_c3fad2fc045b_24.conduct = .no) ∧
    (review check_c3fad2fc045b_24 e = absent check_c3fad2fc045b_24.mode ↔ eligible check_c3fad2fc045b_24 e ∧
      e.confirms check_c3fad2fc045b_24.conduct = .no ∧ e.refutes check_c3fad2fc045b_24.conduct = .yes) ∧
    (review check_c3fad2fc045b_24 e = .conflict ↔ eligible check_c3fad2fc045b_24 e ∧
      e.confirms check_c3fad2fc045b_24.conduct = .yes ∧ e.refutes check_c3fad2fc045b_24.conduct = .yes) :=
  outcomes check_c3fad2fc045b_24 e
example : tests check_c3fad2fc045b_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第十九条（节选）　生产列入国家强制回收名录的产品或者包装物的企业，应当对废弃的产品或者包装物负责回收。
应为事项正反记录核对
-/
def check_365204189779_19 : Rule :=
  ⟨"生产列入国家强制回收名录的产品或者包装物的企业，", .duty, "对废弃的产品或者包装物负责回收"⟩
theorem rule_365204189779_19 (e : Evidence) :
    (review check_365204189779_19 e = present check_365204189779_19.mode ↔ eligible check_365204189779_19 e ∧
      e.confirms check_365204189779_19.conduct = .yes ∧ e.refutes check_365204189779_19.conduct = .no) ∧
    (review check_365204189779_19 e = absent check_365204189779_19.mode ↔ eligible check_365204189779_19 e ∧
      e.confirms check_365204189779_19.conduct = .no ∧ e.refutes check_365204189779_19.conduct = .yes) ∧
    (review check_365204189779_19 e = .conflict ↔ eligible check_365204189779_19 e ∧
      e.confirms check_365204189779_19.conduct = .yes ∧ e.refutes check_365204189779_19.conduct = .yes) :=
  outcomes check_365204189779_19 e
example : tests check_365204189779_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第十一条（节选）　市古树名木行政主管部门应当会同市规划行政主管部门，按照树冠垂直投影外不小于五米的标准，划定古树、名木和古树后续资源的保护范围。
应为事项正反记录核对
-/
def check_c600f3dcce7b_11 : Rule :=
  ⟨"市古树名木行政主管部门", .duty, "会同市规划行政主管部门，按照树冠垂直投影外不小于五米的标准，划定古树、名木和古树后续资源的保护范围"⟩
theorem rule_c600f3dcce7b_11 (e : Evidence) :
    (review check_c600f3dcce7b_11 e = present check_c600f3dcce7b_11.mode ↔ eligible check_c600f3dcce7b_11 e ∧
      e.confirms check_c600f3dcce7b_11.conduct = .yes ∧ e.refutes check_c600f3dcce7b_11.conduct = .no) ∧
    (review check_c600f3dcce7b_11 e = absent check_c600f3dcce7b_11.mode ↔ eligible check_c600f3dcce7b_11 e ∧
      e.confirms check_c600f3dcce7b_11.conduct = .no ∧ e.refutes check_c600f3dcce7b_11.conduct = .yes) ∧
    (review check_c600f3dcce7b_11 e = .conflict ↔ eligible check_c600f3dcce7b_11 e ∧
      e.confirms check_c600f3dcce7b_11.conduct = .yes ∧ e.refutes check_c600f3dcce7b_11.conduct = .yes) :=
  outcomes check_c600f3dcce7b_11 e
example : tests check_c600f3dcce7b_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第十二条（节选）　市、区人民政府应当建立生态补偿机制，对因承担生态保护责任而导致合法利益受到损失的单位和个人给予补偿。
应为事项正反记录核对
-/
def check_052e8e0f0cf3_12 : Rule :=
  ⟨"市、区人民政府", .duty, "建立生态补偿机制，对因承担生态保护责任而导致合法利益受到损失的单位和个人给予补偿"⟩
theorem rule_052e8e0f0cf3_12 (e : Evidence) :
    (review check_052e8e0f0cf3_12 e = present check_052e8e0f0cf3_12.mode ↔ eligible check_052e8e0f0cf3_12 e ∧
      e.confirms check_052e8e0f0cf3_12.conduct = .yes ∧ e.refutes check_052e8e0f0cf3_12.conduct = .no) ∧
    (review check_052e8e0f0cf3_12 e = absent check_052e8e0f0cf3_12.mode ↔ eligible check_052e8e0f0cf3_12 e ∧
      e.confirms check_052e8e0f0cf3_12.conduct = .no ∧ e.refutes check_052e8e0f0cf3_12.conduct = .yes) ∧
    (review check_052e8e0f0cf3_12 e = .conflict ↔ eligible check_052e8e0f0cf3_12 e ∧
      e.confirms check_052e8e0f0cf3_12.conduct = .yes ∧ e.refutes check_052e8e0f0cf3_12.conduct = .yes) :=
  outcomes check_052e8e0f0cf3_12 e
example : tests check_052e8e0f0cf3_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第三十七条（节选）　城市更新项目应当按照城市更新项目实施方案确定运营管理模式，建立长效管理机制。
应为事项正反记录核对
-/
def check_88e8154fb0b1_37 : Rule :=
  ⟨"城市更新项目", .duty, "按照城市更新项目实施方案确定运营管理模式，建立长效管理机制"⟩
theorem rule_88e8154fb0b1_37 (e : Evidence) :
    (review check_88e8154fb0b1_37 e = present check_88e8154fb0b1_37.mode ↔ eligible check_88e8154fb0b1_37 e ∧
      e.confirms check_88e8154fb0b1_37.conduct = .yes ∧ e.refutes check_88e8154fb0b1_37.conduct = .no) ∧
    (review check_88e8154fb0b1_37 e = absent check_88e8154fb0b1_37.mode ↔ eligible check_88e8154fb0b1_37 e ∧
      e.confirms check_88e8154fb0b1_37.conduct = .no ∧ e.refutes check_88e8154fb0b1_37.conduct = .yes) ∧
    (review check_88e8154fb0b1_37 e = .conflict ↔ eligible check_88e8154fb0b1_37 e ∧
      e.confirms check_88e8154fb0b1_37.conduct = .yes ∧ e.refutes check_88e8154fb0b1_37.conduct = .yes) :=
  outcomes check_88e8154fb0b1_37 e
example : tests check_88e8154fb0b1_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第二十二条（节选）　作业单位或者个人进行本条例第二十一条第一款所列各项作业时，应当经养护人同意，并与其签订安全保护协议。
应为事项正反记录核对
-/
def check_3bfa5491c2b0_22 : Rule :=
  ⟨"作业单位或者个人进行本条例第二十一条第一款所列各项作业时，", .duty, "经养护人同意，并与其签订安全保护协议"⟩
theorem rule_3bfa5491c2b0_22 (e : Evidence) :
    (review check_3bfa5491c2b0_22 e = present check_3bfa5491c2b0_22.mode ↔ eligible check_3bfa5491c2b0_22 e ∧
      e.confirms check_3bfa5491c2b0_22.conduct = .yes ∧ e.refutes check_3bfa5491c2b0_22.conduct = .no) ∧
    (review check_3bfa5491c2b0_22 e = absent check_3bfa5491c2b0_22.mode ↔ eligible check_3bfa5491c2b0_22 e ∧
      e.confirms check_3bfa5491c2b0_22.conduct = .no ∧ e.refutes check_3bfa5491c2b0_22.conduct = .yes) ∧
    (review check_3bfa5491c2b0_22 e = .conflict ↔ eligible check_3bfa5491c2b0_22 e ∧
      e.confirms check_3bfa5491c2b0_22.conduct = .yes ∧ e.refutes check_3bfa5491c2b0_22.conduct = .yes) :=
  outcomes check_3bfa5491c2b0_22 e
example : tests check_3bfa5491c2b0_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第七十六条（节选）　城市综合管理各部门、单位及其工作人员应当严格履行法定职责。
应为事项正反记录核对
-/
def check_3af3303b7a9b_76 : Rule :=
  ⟨"城市综合管理各部门、单位及其工作人员", .duty, "严格履行法定职责"⟩
theorem rule_3af3303b7a9b_76 (e : Evidence) :
    (review check_3af3303b7a9b_76 e = present check_3af3303b7a9b_76.mode ↔ eligible check_3af3303b7a9b_76 e ∧
      e.confirms check_3af3303b7a9b_76.conduct = .yes ∧ e.refutes check_3af3303b7a9b_76.conduct = .no) ∧
    (review check_3af3303b7a9b_76 e = absent check_3af3303b7a9b_76.mode ↔ eligible check_3af3303b7a9b_76 e ∧
      e.confirms check_3af3303b7a9b_76.conduct = .no ∧ e.refutes check_3af3303b7a9b_76.conduct = .yes) ∧
    (review check_3af3303b7a9b_76 e = .conflict ↔ eligible check_3af3303b7a9b_76 e ∧
      e.confirms check_3af3303b7a9b_76.conduct = .yes ∧ e.refutes check_3af3303b7a9b_76.conduct = .yes) :=
  outcomes check_3af3303b7a9b_76 e
example : tests check_3af3303b7a9b_76 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第二十六条（节选）　公共服务设施和城市高架道路、轨道交通等市政公用设施适宜进行立体绿化的，应当实施立体绿化。
应为事项正反记录核对
-/
def check_141d63126827_26 : Rule :=
  ⟨"公共服务设施和城市高架道路、轨道交通等市政公用设施适宜进行立体绿化的，", .duty, "实施立体绿化"⟩
theorem rule_141d63126827_26 (e : Evidence) :
    (review check_141d63126827_26 e = present check_141d63126827_26.mode ↔ eligible check_141d63126827_26 e ∧
      e.confirms check_141d63126827_26.conduct = .yes ∧ e.refutes check_141d63126827_26.conduct = .no) ∧
    (review check_141d63126827_26 e = absent check_141d63126827_26.mode ↔ eligible check_141d63126827_26 e ∧
      e.confirms check_141d63126827_26.conduct = .no ∧ e.refutes check_141d63126827_26.conduct = .yes) ∧
    (review check_141d63126827_26 e = .conflict ↔ eligible check_141d63126827_26 e ∧
      e.confirms check_141d63126827_26.conduct = .yes ∧ e.refutes check_141d63126827_26.conduct = .yes) :=
  outcomes check_141d63126827_26 e
example : tests check_141d63126827_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第四十五条（节选）　确需更换行道树树种的，绿化主管部门应当组织听证并向社会公开征求意见。
应为事项正反记录核对
-/
def check_141d63126827_45 : Rule :=
  ⟨"确需更换行道树树种的，绿化主管部门", .duty, "组织听证并向社会公开征求意见"⟩
theorem rule_141d63126827_45 (e : Evidence) :
    (review check_141d63126827_45 e = present check_141d63126827_45.mode ↔ eligible check_141d63126827_45 e ∧
      e.confirms check_141d63126827_45.conduct = .yes ∧ e.refutes check_141d63126827_45.conduct = .no) ∧
    (review check_141d63126827_45 e = absent check_141d63126827_45.mode ↔ eligible check_141d63126827_45 e ∧
      e.confirms check_141d63126827_45.conduct = .no ∧ e.refutes check_141d63126827_45.conduct = .yes) ∧
    (review check_141d63126827_45 e = .conflict ↔ eligible check_141d63126827_45 e ∧
      e.confirms check_141d63126827_45.conduct = .yes ∧ e.refutes check_141d63126827_45.conduct = .yes) :=
  outcomes check_141d63126827_45 e
example : tests check_141d63126827_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第二十二条（节选）　对当事人不愿调解、不适合调解或者调解不成的纠纷，调解组织应当向当事人提供咨询意见，告知其选择其他纠纷化解途径。
应为事项正反记录核对
-/
def check_a15f76180be2_22 : Rule :=
  ⟨"对当事人不愿调解、不适合调解或者调解不成的纠纷，调解组织", .duty, "向当事人提供咨询意见，告知其选择其他纠纷化解途径"⟩
theorem rule_a15f76180be2_22 (e : Evidence) :
    (review check_a15f76180be2_22 e = present check_a15f76180be2_22.mode ↔ eligible check_a15f76180be2_22 e ∧
      e.confirms check_a15f76180be2_22.conduct = .yes ∧ e.refutes check_a15f76180be2_22.conduct = .no) ∧
    (review check_a15f76180be2_22 e = absent check_a15f76180be2_22.mode ↔ eligible check_a15f76180be2_22 e ∧
      e.confirms check_a15f76180be2_22.conduct = .no ∧ e.refutes check_a15f76180be2_22.conduct = .yes) ∧
    (review check_a15f76180be2_22 e = .conflict ↔ eligible check_a15f76180be2_22 e ∧
      e.confirms check_a15f76180be2_22.conduct = .yes ∧ e.refutes check_a15f76180be2_22.conduct = .yes) :=
  outcomes check_a15f76180be2_22 e
example : tests check_a15f76180be2_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第三十五条（节选）　经调解达成的调解协议，当事人可以依法向调解组织所在地的基层人民法院申请确认其效力。
可选事项正反记录核对
-/
def check_a15f76180be2_35 : Rule :=
  ⟨"经调解达成的调解协议，当事人", .choice, "依法向调解组织所在地的基层人民法院申请确认其效力"⟩
theorem rule_a15f76180be2_35 (e : Evidence) :
    (review check_a15f76180be2_35 e = present check_a15f76180be2_35.mode ↔ eligible check_a15f76180be2_35 e ∧
      e.confirms check_a15f76180be2_35.conduct = .yes ∧ e.refutes check_a15f76180be2_35.conduct = .no) ∧
    (review check_a15f76180be2_35 e = absent check_a15f76180be2_35.mode ↔ eligible check_a15f76180be2_35 e ∧
      e.confirms check_a15f76180be2_35.conduct = .no ∧ e.refutes check_a15f76180be2_35.conduct = .yes) ∧
    (review check_a15f76180be2_35 e = .conflict ↔ eligible check_a15f76180be2_35 e ∧
      e.confirms check_a15f76180be2_35.conduct = .yes ∧ e.refutes check_a15f76180be2_35.conduct = .yes) :=
  outcomes check_a15f76180be2_35 e
example : tests check_a15f76180be2_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第二十四条（节选）　符合参加本市社会保险基本条件的宗教教职人员和宗教团体专职工作人员，可以按照有关社会保险的规定自愿参加社会保险。
可选事项正反记录核对
-/
def check_95f689ff31a6_24 : Rule :=
  ⟨"符合参加本市社会保险基本条件的宗教教职人员和宗教团体专职工作人员，", .choice, "按照有关社会保险的规定自愿参加社会保险"⟩
theorem rule_95f689ff31a6_24 (e : Evidence) :
    (review check_95f689ff31a6_24 e = present check_95f689ff31a6_24.mode ↔ eligible check_95f689ff31a6_24 e ∧
      e.confirms check_95f689ff31a6_24.conduct = .yes ∧ e.refutes check_95f689ff31a6_24.conduct = .no) ∧
    (review check_95f689ff31a6_24 e = absent check_95f689ff31a6_24.mode ↔ eligible check_95f689ff31a6_24 e ∧
      e.confirms check_95f689ff31a6_24.conduct = .no ∧ e.refutes check_95f689ff31a6_24.conduct = .yes) ∧
    (review check_95f689ff31a6_24 e = .conflict ↔ eligible check_95f689ff31a6_24 e ∧
      e.confirms check_95f689ff31a6_24.conduct = .yes ∧ e.refutes check_95f689ff31a6_24.conduct = .yes) :=
  outcomes check_95f689ff31a6_24 e
example : tests check_95f689ff31a6_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第十八条（节选）　年综合能源消耗量、车辆拥有量、货物吞吐量、营业面积或者在校生人数等达到市发展改革主管部门规定标准的单位，应当建立能源信息化管理系统。
应为事项正反记录核对
-/
def check_f13be06f7fe1_18 : Rule :=
  ⟨"年综合能源消耗量、车辆拥有量、货物吞吐量、营业面积或者在校生人数等达到市发展改革主管部门规定标准的单位，", .duty, "建立能源信息化管理系统"⟩
theorem rule_f13be06f7fe1_18 (e : Evidence) :
    (review check_f13be06f7fe1_18 e = present check_f13be06f7fe1_18.mode ↔ eligible check_f13be06f7fe1_18 e ∧
      e.confirms check_f13be06f7fe1_18.conduct = .yes ∧ e.refutes check_f13be06f7fe1_18.conduct = .no) ∧
    (review check_f13be06f7fe1_18 e = absent check_f13be06f7fe1_18.mode ↔ eligible check_f13be06f7fe1_18 e ∧
      e.confirms check_f13be06f7fe1_18.conduct = .no ∧ e.refutes check_f13be06f7fe1_18.conduct = .yes) ∧
    (review check_f13be06f7fe1_18 e = .conflict ↔ eligible check_f13be06f7fe1_18 e ∧
      e.confirms check_f13be06f7fe1_18.conduct = .yes ∧ e.refutes check_f13be06f7fe1_18.conduct = .yes) :=
  outcomes check_f13be06f7fe1_18 e
example : tests check_f13be06f7fe1_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第二十二条（节选）　建设工程设计、建设、施工等单位应当按照有关规定，采用节能、节水、节地、节材的技术工艺、设备、材料和产品。
应为事项正反记录核对
-/
def check_f13be06f7fe1_22 : Rule :=
  ⟨"建设工程设计、建设、施工等单位", .duty, "按照有关规定，采用节能、节水、节地、节材的技术工艺、设备、材料和产品"⟩
theorem rule_f13be06f7fe1_22 (e : Evidence) :
    (review check_f13be06f7fe1_22 e = present check_f13be06f7fe1_22.mode ↔ eligible check_f13be06f7fe1_22 e ∧
      e.confirms check_f13be06f7fe1_22.conduct = .yes ∧ e.refutes check_f13be06f7fe1_22.conduct = .no) ∧
    (review check_f13be06f7fe1_22 e = absent check_f13be06f7fe1_22.mode ↔ eligible check_f13be06f7fe1_22 e ∧
      e.confirms check_f13be06f7fe1_22.conduct = .no ∧ e.refutes check_f13be06f7fe1_22.conduct = .yes) ∧
    (review check_f13be06f7fe1_22 e = .conflict ↔ eligible check_f13be06f7fe1_22 e ∧
      e.confirms check_f13be06f7fe1_22.conduct = .yes ∧ e.refutes check_f13be06f7fe1_22.conduct = .yes) :=
  outcomes check_f13be06f7fe1_22 e
example : tests check_f13be06f7fe1_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第二十八条（节选）　餐饮、娱乐、宾馆、洗浴、洗车等服务性企业，应当采用节能、节水、节材和有利于保护环境的技术、设备和设施。
应为事项正反记录核对
-/
def check_f13be06f7fe1_28 : Rule :=
  ⟨"餐饮、娱乐、宾馆、洗浴、洗车等服务性企业，", .duty, "采用节能、节水、节材和有利于保护环境的技术、设备和设施"⟩
theorem rule_f13be06f7fe1_28 (e : Evidence) :
    (review check_f13be06f7fe1_28 e = present check_f13be06f7fe1_28.mode ↔ eligible check_f13be06f7fe1_28 e ∧
      e.confirms check_f13be06f7fe1_28.conduct = .yes ∧ e.refutes check_f13be06f7fe1_28.conduct = .no) ∧
    (review check_f13be06f7fe1_28 e = absent check_f13be06f7fe1_28.mode ↔ eligible check_f13be06f7fe1_28 e ∧
      e.confirms check_f13be06f7fe1_28.conduct = .no ∧ e.refutes check_f13be06f7fe1_28.conduct = .yes) ∧
    (review check_f13be06f7fe1_28 e = .conflict ↔ eligible check_f13be06f7fe1_28 e ∧
      e.confirms check_f13be06f7fe1_28.conduct = .yes ∧ e.refutes check_f13be06f7fe1_28.conduct = .yes) :=
  outcomes check_f13be06f7fe1_28 e
example : tests check_f13be06f7fe1_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第十二条（节选）　对参加本市城乡居民基本养老保险的重度残疾人，区人民政府应当为其代缴全部最低标准的养老保险费。
应为事项正反记录核对
-/
def check_088f7da97324_12 : Rule :=
  ⟨"对参加本市城乡居民基本养老保险的重度残疾人，区人民政府", .duty, "为其代缴全部最低标准的养老保险费"⟩
theorem rule_088f7da97324_12 (e : Evidence) :
    (review check_088f7da97324_12 e = present check_088f7da97324_12.mode ↔ eligible check_088f7da97324_12 e ∧
      e.confirms check_088f7da97324_12.conduct = .yes ∧ e.refutes check_088f7da97324_12.conduct = .no) ∧
    (review check_088f7da97324_12 e = absent check_088f7da97324_12.mode ↔ eligible check_088f7da97324_12 e ∧
      e.confirms check_088f7da97324_12.conduct = .no ∧ e.refutes check_088f7da97324_12.conduct = .yes) ∧
    (review check_088f7da97324_12 e = .conflict ↔ eligible check_088f7da97324_12 e ∧
      e.confirms check_088f7da97324_12.conduct = .yes ∧ e.refutes check_088f7da97324_12.conduct = .yes) :=
  outcomes check_088f7da97324_12 e
example : tests check_088f7da97324_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第二十八条（节选）　用人单位应当缴纳的残疾人就业保障金由所在地税务部门负责征收。
应为事项正反记录核对
-/
def check_088f7da97324_28 : Rule :=
  ⟨"用人单位", .duty, "缴纳的残疾人就业保障金由所在地税务部门负责征收"⟩
theorem rule_088f7da97324_28 (e : Evidence) :
    (review check_088f7da97324_28 e = present check_088f7da97324_28.mode ↔ eligible check_088f7da97324_28 e ∧
      e.confirms check_088f7da97324_28.conduct = .yes ∧ e.refutes check_088f7da97324_28.conduct = .no) ∧
    (review check_088f7da97324_28 e = absent check_088f7da97324_28.mode ↔ eligible check_088f7da97324_28 e ∧
      e.confirms check_088f7da97324_28.conduct = .no ∧ e.refutes check_088f7da97324_28.conduct = .yes) ∧
    (review check_088f7da97324_28 e = .conflict ↔ eligible check_088f7da97324_28 e ∧
      e.confirms check_088f7da97324_28.conduct = .yes ∧ e.refutes check_088f7da97324_28.conduct = .yes) :=
  outcomes check_088f7da97324_28 e
example : tests check_088f7da97324_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第四十条（节选）　有关主管部门应当对直接责任人员和直接负责的主管人员提出批评、警告。
应为事项正反记录核对
-/
def check_088f7da97324_40 : Rule :=
  ⟨"有关主管部门", .duty, "对直接责任人员和直接负责的主管人员提出批评、警告"⟩
theorem rule_088f7da97324_40 (e : Evidence) :
    (review check_088f7da97324_40 e = present check_088f7da97324_40.mode ↔ eligible check_088f7da97324_40 e ∧
      e.confirms check_088f7da97324_40.conduct = .yes ∧ e.refutes check_088f7da97324_40.conduct = .no) ∧
    (review check_088f7da97324_40 e = absent check_088f7da97324_40.mode ↔ eligible check_088f7da97324_40 e ∧
      e.confirms check_088f7da97324_40.conduct = .no ∧ e.refutes check_088f7da97324_40.conduct = .yes) ∧
    (review check_088f7da97324_40 e = .conflict ↔ eligible check_088f7da97324_40 e ∧
      e.confirms check_088f7da97324_40.conduct = .yes ∧ e.refutes check_088f7da97324_40.conduct = .yes) :=
  outcomes check_088f7da97324_40 e
example : tests check_088f7da97324_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第四十一条（节选）　对确需法律援助或者司法救助的残疾人，本市法律援助机构或者人民法院应当给予帮助，依法为其提供法律援助或者司法救助。
应为事项正反记录核对
-/
def check_088f7da97324_41 : Rule :=
  ⟨"对确需法律援助或者司法救助的残疾人，本市法律援助机构或者人民法院", .duty, "给予帮助，依法为其提供法律援助或者司法救助"⟩
theorem rule_088f7da97324_41 (e : Evidence) :
    (review check_088f7da97324_41 e = present check_088f7da97324_41.mode ↔ eligible check_088f7da97324_41 e ∧
      e.confirms check_088f7da97324_41.conduct = .yes ∧ e.refutes check_088f7da97324_41.conduct = .no) ∧
    (review check_088f7da97324_41 e = absent check_088f7da97324_41.mode ↔ eligible check_088f7da97324_41 e ∧
      e.confirms check_088f7da97324_41.conduct = .no ∧ e.refutes check_088f7da97324_41.conduct = .yes) ∧
    (review check_088f7da97324_41 e = .conflict ↔ eligible check_088f7da97324_41 e ∧
      e.confirms check_088f7da97324_41.conduct = .yes ∧ e.refutes check_088f7da97324_41.conduct = .yes) :=
  outcomes check_088f7da97324_41 e
example : tests check_088f7da97324_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第四条（节选）　企业、事业单位及有关团体通过申请可以成为红十字会的团体会员。
可选事项正反记录核对
-/
def check_40b5b63a820c_4 : Rule :=
  ⟨"企业、事业单位及有关团体通过申请", .choice, "成为红十字会的团体会员"⟩
theorem rule_40b5b63a820c_4 (e : Evidence) :
    (review check_40b5b63a820c_4 e = present check_40b5b63a820c_4.mode ↔ eligible check_40b5b63a820c_4 e ∧
      e.confirms check_40b5b63a820c_4.conduct = .yes ∧ e.refutes check_40b5b63a820c_4.conduct = .no) ∧
    (review check_40b5b63a820c_4 e = absent check_40b5b63a820c_4.mode ↔ eligible check_40b5b63a820c_4 e ∧
      e.confirms check_40b5b63a820c_4.conduct = .no ∧ e.refutes check_40b5b63a820c_4.conduct = .yes) ∧
    (review check_40b5b63a820c_4 e = .conflict ↔ eligible check_40b5b63a820c_4 e ∧
      e.confirms check_40b5b63a820c_4.conduct = .yes ∧ e.refutes check_40b5b63a820c_4.conduct = .yes) :=
  outcomes check_40b5b63a820c_4 e
example : tests check_40b5b63a820c_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第三条（节选）　工会应当密切联系职工，听取和反映职工的意见和要求，关心职工的生活，帮助职工解决困难，全心全意为职工服务。
应为事项正反记录核对
-/
def check_045fd4103b9f_3 : Rule :=
  ⟨"工会", .duty, "密切联系职工，听取和反映职工的意见和要求，关心职工的生活，帮助职工解决困难，全心全意为职工服务"⟩
theorem rule_045fd4103b9f_3 (e : Evidence) :
    (review check_045fd4103b9f_3 e = present check_045fd4103b9f_3.mode ↔ eligible check_045fd4103b9f_3 e ∧
      e.confirms check_045fd4103b9f_3.conduct = .yes ∧ e.refutes check_045fd4103b9f_3.conduct = .no) ∧
    (review check_045fd4103b9f_3 e = absent check_045fd4103b9f_3.mode ↔ eligible check_045fd4103b9f_3 e ∧
      e.confirms check_045fd4103b9f_3.conduct = .no ∧ e.refutes check_045fd4103b9f_3.conduct = .yes) ∧
    (review check_045fd4103b9f_3 e = .conflict ↔ eligible check_045fd4103b9f_3 e ∧
      e.confirms check_045fd4103b9f_3.conduct = .yes ∧ e.refutes check_045fd4103b9f_3.conduct = .yes) :=
  outcomes check_045fd4103b9f_3 e
example : tests check_045fd4103b9f_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第二十六条（节选）　单位应当将改正情况向工会作出书面答复。
应为事项正反记录核对
-/
def check_045fd4103b9f_26 : Rule :=
  ⟨"单位", .duty, "将改正情况向工会作出书面答复"⟩
theorem rule_045fd4103b9f_26 (e : Evidence) :
    (review check_045fd4103b9f_26 e = present check_045fd4103b9f_26.mode ↔ eligible check_045fd4103b9f_26 e ∧
      e.confirms check_045fd4103b9f_26.conduct = .yes ∧ e.refutes check_045fd4103b9f_26.conduct = .no) ∧
    (review check_045fd4103b9f_26 e = absent check_045fd4103b9f_26.mode ↔ eligible check_045fd4103b9f_26 e ∧
      e.confirms check_045fd4103b9f_26.conduct = .no ∧ e.refutes check_045fd4103b9f_26.conduct = .yes) ∧
    (review check_045fd4103b9f_26 e = .conflict ↔ eligible check_045fd4103b9f_26 e ∧
      e.confirms check_045fd4103b9f_26.conduct = .yes ∧ e.refutes check_045fd4103b9f_26.conduct = .yes) :=
  outcomes check_045fd4103b9f_26 e
example : tests check_045fd4103b9f_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第二十条（节选）　申请、委托或需要提供志愿服务的单位和个人，应当将与志愿服务有关的信息和潜在风险真实、准确、完整地告知志愿服务组织和志愿者。
应为事项正反记录核对
-/
def check_365b5dc7a592_20 : Rule :=
  ⟨"申请、委托或需要提供志愿服务的单位和个人，", .duty, "将与志愿服务有关的信息和潜在风险真实、准确、完整地告知志愿服务组织和志愿者"⟩
theorem rule_365b5dc7a592_20 (e : Evidence) :
    (review check_365b5dc7a592_20 e = present check_365b5dc7a592_20.mode ↔ eligible check_365b5dc7a592_20 e ∧
      e.confirms check_365b5dc7a592_20.conduct = .yes ∧ e.refutes check_365b5dc7a592_20.conduct = .no) ∧
    (review check_365b5dc7a592_20 e = absent check_365b5dc7a592_20.mode ↔ eligible check_365b5dc7a592_20 e ∧
      e.confirms check_365b5dc7a592_20.conduct = .no ∧ e.refutes check_365b5dc7a592_20.conduct = .yes) ∧
    (review check_365b5dc7a592_20 e = .conflict ↔ eligible check_365b5dc7a592_20 e ∧
      e.confirms check_365b5dc7a592_20.conduct = .yes ∧ e.refutes check_365b5dc7a592_20.conduct = .yes) :=
  outcomes check_365b5dc7a592_20 e
example : tests check_365b5dc7a592_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第四十五条（节选）　房屋主管部门开展房屋安全管理工作应当忠于职守，依法履行管理职责，在开展现场查勘、劝阻、处置违法行为等工作时实行挂牌服务、亮证执法。
应为事项正反记录核对
-/
def check_de65460be91e_45 : Rule :=
  ⟨"房屋主管部门开展房屋安全管理工作", .duty, "忠于职守，依法履行管理职责，在开展现场查勘、劝阻、处置违法行为等工作时实行挂牌服务、亮证执法"⟩
theorem rule_de65460be91e_45 (e : Evidence) :
    (review check_de65460be91e_45 e = present check_de65460be91e_45.mode ↔ eligible check_de65460be91e_45 e ∧
      e.confirms check_de65460be91e_45.conduct = .yes ∧ e.refutes check_de65460be91e_45.conduct = .no) ∧
    (review check_de65460be91e_45 e = absent check_de65460be91e_45.mode ↔ eligible check_de65460be91e_45 e ∧
      e.confirms check_de65460be91e_45.conduct = .no ∧ e.refutes check_de65460be91e_45.conduct = .yes) ∧
    (review check_de65460be91e_45 e = .conflict ↔ eligible check_de65460be91e_45 e ∧
      e.confirms check_de65460be91e_45.conduct = .yes ∧ e.refutes check_de65460be91e_45.conduct = .yes) :=
  outcomes check_de65460be91e_45 e
example : tests check_de65460be91e_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第九条（节选）　受委托的社会审计机构应当对其受委托事项的审计结果负责。
应为事项正反记录核对
-/
def check_d6ecd238b10b_9 : Rule :=
  ⟨"受委托的社会审计机构", .duty, "对其受委托事项的审计结果负责"⟩
theorem rule_d6ecd238b10b_9 (e : Evidence) :
    (review check_d6ecd238b10b_9 e = present check_d6ecd238b10b_9.mode ↔ eligible check_d6ecd238b10b_9 e ∧
      e.confirms check_d6ecd238b10b_9.conduct = .yes ∧ e.refutes check_d6ecd238b10b_9.conduct = .no) ∧
    (review check_d6ecd238b10b_9 e = absent check_d6ecd238b10b_9.mode ↔ eligible check_d6ecd238b10b_9 e ∧
      e.confirms check_d6ecd238b10b_9.conduct = .no ∧ e.refutes check_d6ecd238b10b_9.conduct = .yes) ∧
    (review check_d6ecd238b10b_9 e = .conflict ↔ eligible check_d6ecd238b10b_9 e ∧
      e.confirms check_d6ecd238b10b_9.conduct = .yes ∧ e.refutes check_d6ecd238b10b_9.conduct = .yes) :=
  outcomes check_d6ecd238b10b_9 e
example : tests check_d6ecd238b10b_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第十六条（节选）　从事文化经营活动的单位和个人，必须在批准的地点，按核准的经营范围和价格从事经营。
应为事项正反记录核对
-/
def check_1ec5836c191b_16 : Rule :=
  ⟨"从事文化经营活动的单位和个人，", .duty, "在批准的地点，按核准的经营范围和价格从事经营"⟩
theorem rule_1ec5836c191b_16 (e : Evidence) :
    (review check_1ec5836c191b_16 e = present check_1ec5836c191b_16.mode ↔ eligible check_1ec5836c191b_16 e ∧
      e.confirms check_1ec5836c191b_16.conduct = .yes ∧ e.refutes check_1ec5836c191b_16.conduct = .no) ∧
    (review check_1ec5836c191b_16 e = absent check_1ec5836c191b_16.mode ↔ eligible check_1ec5836c191b_16 e ∧
      e.confirms check_1ec5836c191b_16.conduct = .no ∧ e.refutes check_1ec5836c191b_16.conduct = .yes) ∧
    (review check_1ec5836c191b_16 e = .conflict ↔ eligible check_1ec5836c191b_16 e ∧
      e.confirms check_1ec5836c191b_16.conduct = .yes ∧ e.refutes check_1ec5836c191b_16.conduct = .yes) :=
  outcomes check_1ec5836c191b_16 e
example : tests check_1ec5836c191b_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第二十九条（节选）　法律援助人员依法进行调查取证，有关单位和个人应当提供便利。
应为事项正反记录核对
-/
def check_f08b8d734dc0_29 : Rule :=
  ⟨"法律援助人员依法进行调查取证，有关单位和个人", .duty, "提供便利"⟩
theorem rule_f08b8d734dc0_29 (e : Evidence) :
    (review check_f08b8d734dc0_29 e = present check_f08b8d734dc0_29.mode ↔ eligible check_f08b8d734dc0_29 e ∧
      e.confirms check_f08b8d734dc0_29.conduct = .yes ∧ e.refutes check_f08b8d734dc0_29.conduct = .no) ∧
    (review check_f08b8d734dc0_29 e = absent check_f08b8d734dc0_29.mode ↔ eligible check_f08b8d734dc0_29 e ∧
      e.confirms check_f08b8d734dc0_29.conduct = .no ∧ e.refutes check_f08b8d734dc0_29.conduct = .yes) ∧
    (review check_f08b8d734dc0_29 e = .conflict ↔ eligible check_f08b8d734dc0_29 e ∧
      e.confirms check_f08b8d734dc0_29.conduct = .yes ∧ e.refutes check_f08b8d734dc0_29.conduct = .yes) :=
  outcomes check_f08b8d734dc0_29 e
example : tests check_f08b8d734dc0_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第四十一条（节选）　物业服务企业应当按照规定聘请专业人员从事相关服务工作。
应为事项正反记录核对
-/
def check_e20e554c4e88_41 : Rule :=
  ⟨"物业服务企业", .duty, "按照规定聘请专业人员从事相关服务工作"⟩
theorem rule_e20e554c4e88_41 (e : Evidence) :
    (review check_e20e554c4e88_41 e = present check_e20e554c4e88_41.mode ↔ eligible check_e20e554c4e88_41 e ∧
      e.confirms check_e20e554c4e88_41.conduct = .yes ∧ e.refutes check_e20e554c4e88_41.conduct = .no) ∧
    (review check_e20e554c4e88_41 e = absent check_e20e554c4e88_41.mode ↔ eligible check_e20e554c4e88_41 e ∧
      e.confirms check_e20e554c4e88_41.conduct = .no ∧ e.refutes check_e20e554c4e88_41.conduct = .yes) ∧
    (review check_e20e554c4e88_41 e = .conflict ↔ eligible check_e20e554c4e88_41 e ∧
      e.confirms check_e20e554c4e88_41.conduct = .yes ∧ e.refutes check_e20e554c4e88_41.conduct = .yes) :=
  outcomes check_e20e554c4e88_41 e
example : tests check_e20e554c4e88_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第十二条（节选）　依法取得采砂许可证的，应当按照规定的开采范围和作业方式进行采砂活动。
应为事项正反记录核对
-/
def check_2c2158b685c1_12 : Rule :=
  ⟨"依法取得采砂许可证的，", .duty, "按照规定的开采范围和作业方式进行采砂活动"⟩
theorem rule_2c2158b685c1_12 (e : Evidence) :
    (review check_2c2158b685c1_12 e = present check_2c2158b685c1_12.mode ↔ eligible check_2c2158b685c1_12 e ∧
      e.confirms check_2c2158b685c1_12.conduct = .yes ∧ e.refutes check_2c2158b685c1_12.conduct = .no) ∧
    (review check_2c2158b685c1_12 e = absent check_2c2158b685c1_12.mode ↔ eligible check_2c2158b685c1_12 e ∧
      e.confirms check_2c2158b685c1_12.conduct = .no ∧ e.refutes check_2c2158b685c1_12.conduct = .yes) ∧
    (review check_2c2158b685c1_12 e = .conflict ↔ eligible check_2c2158b685c1_12 e ∧
      e.confirms check_2c2158b685c1_12.conduct = .yes ∧ e.refutes check_2c2158b685c1_12.conduct = .yes) :=
  outcomes check_2c2158b685c1_12 e
example : tests check_2c2158b685c1_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第二十二条（节选）　为本市经济和社会发展作出重大贡献的台湾同胞投资者或者台湾同胞投资企业，可以获得本市授予的荣誉称号。
可选事项正反记录核对
-/
def check_22888001b60e_22 : Rule :=
  ⟨"为本市经济和社会发展作出重大贡献的台湾同胞投资者或者台湾同胞投资企业，", .choice, "获得本市授予的荣誉称号"⟩
theorem rule_22888001b60e_22 (e : Evidence) :
    (review check_22888001b60e_22 e = present check_22888001b60e_22.mode ↔ eligible check_22888001b60e_22 e ∧
      e.confirms check_22888001b60e_22.conduct = .yes ∧ e.refutes check_22888001b60e_22.conduct = .no) ∧
    (review check_22888001b60e_22 e = absent check_22888001b60e_22.mode ↔ eligible check_22888001b60e_22 e ∧
      e.confirms check_22888001b60e_22.conduct = .no ∧ e.refutes check_22888001b60e_22.conduct = .yes) ∧
    (review check_22888001b60e_22 e = .conflict ↔ eligible check_22888001b60e_22 e ∧
      e.confirms check_22888001b60e_22.conduct = .yes ∧ e.refutes check_22888001b60e_22.conduct = .yes) :=
  outcomes check_22888001b60e_22 e
example : tests check_22888001b60e_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
