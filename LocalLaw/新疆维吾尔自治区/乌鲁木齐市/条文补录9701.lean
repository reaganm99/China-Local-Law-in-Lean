import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第六条（节选）　对属于上述情形的，向代表说明情况后，可以退回代表或者由代表修改完善后再次提出。
可选事项正反记录核对
-/
def check_03b132b1d4ce_6 : Rule :=
  ⟨"对属于上述情形的，向代表说明情况后，", .choice, "退回代表或者由代表修改完善后再次提出"⟩
theorem rule_03b132b1d4ce_6 (e : Evidence) :
    (review check_03b132b1d4ce_6 e = present check_03b132b1d4ce_6.mode ↔ eligible check_03b132b1d4ce_6 e ∧
      e.confirms check_03b132b1d4ce_6.conduct = .yes ∧ e.refutes check_03b132b1d4ce_6.conduct = .no) ∧
    (review check_03b132b1d4ce_6 e = absent check_03b132b1d4ce_6.mode ↔ eligible check_03b132b1d4ce_6 e ∧
      e.confirms check_03b132b1d4ce_6.conduct = .no ∧ e.refutes check_03b132b1d4ce_6.conduct = .yes) ∧
    (review check_03b132b1d4ce_6 e = .conflict ↔ eligible check_03b132b1d4ce_6 e ∧
      e.confirms check_03b132b1d4ce_6.conduct = .yes ∧ e.refutes check_03b132b1d4ce_6.conduct = .yes) :=
  outcomes check_03b132b1d4ce_6 e
example : tests check_03b132b1d4ce_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第十条（节选）　代表在闭会期间提出的建议，市人民代表大会常务委员会办事机构应当按照建议内容及时交市人民政府所属部门、市监察委员会、市中级人民法院、市人民检察院和有关部门、组织以及市人民代表大会有关专门委员会、常务委员会有关工作机构研究办理并答复。
应为事项正反记录核对
-/
def check_03b132b1d4ce_10 : Rule :=
  ⟨"代表在闭会期间提出的建议，市人民代表大会常务委员会办事机构", .duty, "按照建议内容及时交市人民政府所属部门、市监察委员会、市中级人民法院、市人民检察院和有关部门、组织以及市人民代表大会有关专门委员会、常务委员会有关工作机构研究办理并答复"⟩
theorem rule_03b132b1d4ce_10 (e : Evidence) :
    (review check_03b132b1d4ce_10 e = present check_03b132b1d4ce_10.mode ↔ eligible check_03b132b1d4ce_10 e ∧
      e.confirms check_03b132b1d4ce_10.conduct = .yes ∧ e.refutes check_03b132b1d4ce_10.conduct = .no) ∧
    (review check_03b132b1d4ce_10 e = absent check_03b132b1d4ce_10.mode ↔ eligible check_03b132b1d4ce_10 e ∧
      e.confirms check_03b132b1d4ce_10.conduct = .no ∧ e.refutes check_03b132b1d4ce_10.conduct = .yes) ∧
    (review check_03b132b1d4ce_10 e = .conflict ↔ eligible check_03b132b1d4ce_10 e ∧
      e.confirms check_03b132b1d4ce_10.conduct = .yes ∧ e.refutes check_03b132b1d4ce_10.conduct = .yes) :=
  outcomes check_03b132b1d4ce_10 e
example : tests check_03b132b1d4ce_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市人民代表大会代表建议、批评、意见办理规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd
原文节选
第二十四条（节选）　市人民代表大会常务委员会办事机构对办理代表建议工作成绩显著的单位和个人应当予以通报表扬。
应为事项正反记录核对
-/
def check_03b132b1d4ce_24 : Rule :=
  ⟨"市人民代表大会常务委员会办事机构对办理代表建议工作成绩显著的单位和个人", .duty, "予以通报表扬"⟩
theorem rule_03b132b1d4ce_24 (e : Evidence) :
    (review check_03b132b1d4ce_24 e = present check_03b132b1d4ce_24.mode ↔ eligible check_03b132b1d4ce_24 e ∧
      e.confirms check_03b132b1d4ce_24.conduct = .yes ∧ e.refutes check_03b132b1d4ce_24.conduct = .no) ∧
    (review check_03b132b1d4ce_24 e = absent check_03b132b1d4ce_24.mode ↔ eligible check_03b132b1d4ce_24 e ∧
      e.confirms check_03b132b1d4ce_24.conduct = .no ∧ e.refutes check_03b132b1d4ce_24.conduct = .yes) ∧
    (review check_03b132b1d4ce_24 e = .conflict ↔ eligible check_03b132b1d4ce_24 e ∧
      e.confirms check_03b132b1d4ce_24.conduct = .yes ∧ e.refutes check_03b132b1d4ce_24.conduct = .yes) :=
  outcomes check_03b132b1d4ce_24 e
example : tests check_03b132b1d4ce_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第三十五条（节选）　五年规划经市人民代表大会批准后，在实施的中期阶段，市人民政府应当将规划实施情况的中期评估报告提请市人大常委会审议。
应为事项正反记录核对
-/
def check_55f0e797b17b_35 : Rule :=
  ⟨"五年规划经市人民代表大会批准后，在实施的中期阶段，市人民政府", .duty, "将规划实施情况的中期评估报告提请市人大常委会审议"⟩
theorem rule_55f0e797b17b_35 (e : Evidence) :
    (review check_55f0e797b17b_35 e = present check_55f0e797b17b_35.mode ↔ eligible check_55f0e797b17b_35 e ∧
      e.confirms check_55f0e797b17b_35.conduct = .yes ∧ e.refutes check_55f0e797b17b_35.conduct = .no) ∧
    (review check_55f0e797b17b_35 e = absent check_55f0e797b17b_35.mode ↔ eligible check_55f0e797b17b_35 e ∧
      e.confirms check_55f0e797b17b_35.conduct = .no ∧ e.refutes check_55f0e797b17b_35.conduct = .yes) ∧
    (review check_55f0e797b17b_35 e = .conflict ↔ eligible check_55f0e797b17b_35 e ∧
      e.confirms check_55f0e797b17b_35.conduct = .yes ∧ e.refutes check_55f0e797b17b_35.conduct = .yes) :=
  outcomes check_55f0e797b17b_35 e
example : tests check_55f0e797b17b_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第二十三条（节选）　管廊建设、运营单位应当在管廊安全保护范围、安全控制区的显著位置设置边界标识或者安全警示标识。
应为事项正反记录核对
-/
def check_34e5a026d9a4_23 : Rule :=
  ⟨"管廊建设、运营单位", .duty, "在管廊安全保护范围、安全控制区的显著位置设置边界标识或者安全警示标识"⟩
theorem rule_34e5a026d9a4_23 (e : Evidence) :
    (review check_34e5a026d9a4_23 e = present check_34e5a026d9a4_23.mode ↔ eligible check_34e5a026d9a4_23 e ∧
      e.confirms check_34e5a026d9a4_23.conduct = .yes ∧ e.refutes check_34e5a026d9a4_23.conduct = .no) ∧
    (review check_34e5a026d9a4_23 e = absent check_34e5a026d9a4_23.mode ↔ eligible check_34e5a026d9a4_23 e ∧
      e.confirms check_34e5a026d9a4_23.conduct = .no ∧ e.refutes check_34e5a026d9a4_23.conduct = .yes) ∧
    (review check_34e5a026d9a4_23 e = .conflict ↔ eligible check_34e5a026d9a4_23 e ∧
      e.confirms check_34e5a026d9a4_23.conduct = .yes ∧ e.refutes check_34e5a026d9a4_23.conduct = .yes) :=
  outcomes check_34e5a026d9a4_23 e
example : tests check_34e5a026d9a4_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第二十一条（节选）　仍需建设的，应当重新办理选址意见书。
应为事项正反记录核对
-/
def check_4c38efe96492_21 : Rule :=
  ⟨"仍需建设的，", .duty, "重新办理选址意见书"⟩
theorem rule_4c38efe96492_21 (e : Evidence) :
    (review check_4c38efe96492_21 e = present check_4c38efe96492_21.mode ↔ eligible check_4c38efe96492_21 e ∧
      e.confirms check_4c38efe96492_21.conduct = .yes ∧ e.refutes check_4c38efe96492_21.conduct = .no) ∧
    (review check_4c38efe96492_21 e = absent check_4c38efe96492_21.mode ↔ eligible check_4c38efe96492_21 e ∧
      e.confirms check_4c38efe96492_21.conduct = .no ∧ e.refutes check_4c38efe96492_21.conduct = .yes) ∧
    (review check_4c38efe96492_21 e = .conflict ↔ eligible check_4c38efe96492_21 e ∧
      e.confirms check_4c38efe96492_21.conduct = .yes ∧ e.refutes check_4c38efe96492_21.conduct = .yes) :=
  outcomes check_4c38efe96492_21 e
example : tests check_4c38efe96492_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第三十五条（节选）　建设单位或者个人在建设工程放线前，应当在施工现场醒目位置设置建设工程规划告示牌，公示建设工程规划许可证的主要内容，并在工程建设期间保持设置完好，接受社会监督。
应为事项正反记录核对
-/
def check_4c38efe96492_35 : Rule :=
  ⟨"建设单位或者个人在建设工程放线前，", .duty, "在施工现场醒目位置设置建设工程规划告示牌，公示建设工程规划许可证的主要内容，并在工程建设期间保持设置完好，接受社会监督"⟩
theorem rule_4c38efe96492_35 (e : Evidence) :
    (review check_4c38efe96492_35 e = present check_4c38efe96492_35.mode ↔ eligible check_4c38efe96492_35 e ∧
      e.confirms check_4c38efe96492_35.conduct = .yes ∧ e.refutes check_4c38efe96492_35.conduct = .no) ∧
    (review check_4c38efe96492_35 e = absent check_4c38efe96492_35.mode ↔ eligible check_4c38efe96492_35 e ∧
      e.confirms check_4c38efe96492_35.conduct = .no ∧ e.refutes check_4c38efe96492_35.conduct = .yes) ∧
    (review check_4c38efe96492_35 e = .conflict ↔ eligible check_4c38efe96492_35 e ∧
      e.confirms check_4c38efe96492_35.conduct = .yes ∧ e.refutes check_4c38efe96492_35.conduct = .yes) :=
  outcomes check_4c38efe96492_35 e
example : tests check_4c38efe96492_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第二十九条（节选）　城市排水工程施工或抢修故障，水务行政主管部门应及时向沿线排水单位和社会通报，沿线排水单位和个人应当予以配合。
应为事项正反记录核对
-/
def check_50a753d7c8bd_29 : Rule :=
  ⟨"城市排水工程施工或抢修故障，水务行政主管部门应及时向沿线排水单位和社会通报，沿线排水单位和个人", .duty, "予以配合"⟩
theorem rule_50a753d7c8bd_29 (e : Evidence) :
    (review check_50a753d7c8bd_29 e = present check_50a753d7c8bd_29.mode ↔ eligible check_50a753d7c8bd_29 e ∧
      e.confirms check_50a753d7c8bd_29.conduct = .yes ∧ e.refutes check_50a753d7c8bd_29.conduct = .no) ∧
    (review check_50a753d7c8bd_29 e = absent check_50a753d7c8bd_29.mode ↔ eligible check_50a753d7c8bd_29 e ∧
      e.confirms check_50a753d7c8bd_29.conduct = .no ∧ e.refutes check_50a753d7c8bd_29.conduct = .yes) ∧
    (review check_50a753d7c8bd_29 e = .conflict ↔ eligible check_50a753d7c8bd_29 e ∧
      e.confirms check_50a753d7c8bd_29.conduct = .yes ∧ e.refutes check_50a753d7c8bd_29.conduct = .yes) :=
  outcomes check_50a753d7c8bd_29 e
example : tests check_50a753d7c8bd_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第二十条（节选）　向社会公众提供有偿服务的公共停车场，其管理者应当在公共停车场显著位置标示收费标准和监督电话，按价格行政主管部门核定的标准收费，并使用统一的税务票据。
应为事项正反记录核对
-/
def check_3d742c8d7643_20 : Rule :=
  ⟨"向社会公众提供有偿服务的公共停车场，其管理者", .duty, "在公共停车场显著位置标示收费标准和监督电话，按价格行政主管部门核定的标准收费，并使用统一的税务票据"⟩
theorem rule_3d742c8d7643_20 (e : Evidence) :
    (review check_3d742c8d7643_20 e = present check_3d742c8d7643_20.mode ↔ eligible check_3d742c8d7643_20 e ∧
      e.confirms check_3d742c8d7643_20.conduct = .yes ∧ e.refutes check_3d742c8d7643_20.conduct = .no) ∧
    (review check_3d742c8d7643_20 e = absent check_3d742c8d7643_20.mode ↔ eligible check_3d742c8d7643_20 e ∧
      e.confirms check_3d742c8d7643_20.conduct = .no ∧ e.refutes check_3d742c8d7643_20.conduct = .yes) ∧
    (review check_3d742c8d7643_20 e = .conflict ↔ eligible check_3d742c8d7643_20 e ∧
      e.confirms check_3d742c8d7643_20.conduct = .yes ∧ e.refutes check_3d742c8d7643_20.conduct = .yes) :=
  outcomes check_3d742c8d7643_20 e
example : tests check_3d742c8d7643_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第十七条（节选）　实施取水许可应当坚持先地表水后地下水，开源与节流相结合、节流优先的原则，实行总量控制与定额管理相结合。
应为事项正反记录核对
-/
def check_d381e2ed950a_17 : Rule :=
  ⟨"实施取水许可", .duty, "坚持先地表水后地下水，开源与节流相结合、节流优先的原则，实行总量控制与定额管理相结合"⟩
theorem rule_d381e2ed950a_17 (e : Evidence) :
    (review check_d381e2ed950a_17 e = present check_d381e2ed950a_17.mode ↔ eligible check_d381e2ed950a_17 e ∧
      e.confirms check_d381e2ed950a_17.conduct = .yes ∧ e.refutes check_d381e2ed950a_17.conduct = .no) ∧
    (review check_d381e2ed950a_17 e = absent check_d381e2ed950a_17.mode ↔ eligible check_d381e2ed950a_17 e ∧
      e.confirms check_d381e2ed950a_17.conduct = .no ∧ e.refutes check_d381e2ed950a_17.conduct = .yes) ∧
    (review check_d381e2ed950a_17 e = .conflict ↔ eligible check_d381e2ed950a_17 e ∧
      e.confirms check_d381e2ed950a_17.conduct = .yes ∧ e.refutes check_d381e2ed950a_17.conduct = .yes) :=
  outcomes check_d381e2ed950a_17 e
example : tests check_d381e2ed950a_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第五十三条（节选）　物业管理区域内，供水、供电、供气、供热、通信、有线电视等专业经营单位应当向最终用户收取有关费用。
应为事项正反记录核对
-/
def check_5a700e25ed78_53 : Rule :=
  ⟨"物业管理区域内，供水、供电、供气、供热、通信、有线电视等专业经营单位", .duty, "向最终用户收取有关费用"⟩
theorem rule_5a700e25ed78_53 (e : Evidence) :
    (review check_5a700e25ed78_53 e = present check_5a700e25ed78_53.mode ↔ eligible check_5a700e25ed78_53 e ∧
      e.confirms check_5a700e25ed78_53.conduct = .yes ∧ e.refutes check_5a700e25ed78_53.conduct = .no) ∧
    (review check_5a700e25ed78_53 e = absent check_5a700e25ed78_53.mode ↔ eligible check_5a700e25ed78_53 e ∧
      e.confirms check_5a700e25ed78_53.conduct = .no ∧ e.refutes check_5a700e25ed78_53.conduct = .yes) ∧
    (review check_5a700e25ed78_53 e = .conflict ↔ eligible check_5a700e25ed78_53 e ∧
      e.confirms check_5a700e25ed78_53.conduct = .yes ∧ e.refutes check_5a700e25ed78_53.conduct = .yes) :=
  outcomes check_5a700e25ed78_53 e
example : tests check_5a700e25ed78_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第七条（节选）　城市轨道交通规划应当依据国土空间总体规划、综合交通体系规划等进行编制，集约节约做好沿线土地、空间等统筹利用，并与民航、铁路、公路、城市道路和城市其他专项规划相衔接。
应为事项正反记录核对
-/
def check_5c8ff840c3c6_7 : Rule :=
  ⟨"城市轨道交通规划", .duty, "依据国土空间总体规划、综合交通体系规划等进行编制，集约节约做好沿线土地、空间等统筹利用，并与民航、铁路、公路、城市道路和城市其他专项规划相衔接"⟩
theorem rule_5c8ff840c3c6_7 (e : Evidence) :
    (review check_5c8ff840c3c6_7 e = present check_5c8ff840c3c6_7.mode ↔ eligible check_5c8ff840c3c6_7 e ∧
      e.confirms check_5c8ff840c3c6_7.conduct = .yes ∧ e.refutes check_5c8ff840c3c6_7.conduct = .no) ∧
    (review check_5c8ff840c3c6_7 e = absent check_5c8ff840c3c6_7.mode ↔ eligible check_5c8ff840c3c6_7 e ∧
      e.confirms check_5c8ff840c3c6_7.conduct = .no ∧ e.refutes check_5c8ff840c3c6_7.conduct = .yes) ∧
    (review check_5c8ff840c3c6_7 e = .conflict ↔ eligible check_5c8ff840c3c6_7 e ∧
      e.confirms check_5c8ff840c3c6_7.conduct = .yes ∧ e.refutes check_5c8ff840c3c6_7.conduct = .yes) :=
  outcomes check_5c8ff840c3c6_7 e
example : tests check_5c8ff840c3c6_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
