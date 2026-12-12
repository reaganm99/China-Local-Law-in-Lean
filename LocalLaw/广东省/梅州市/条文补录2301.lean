import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第二十八条（节选）　行政检查主体应当在每年第一季度制定年度行政检查计划，并报上级行政检查主体备案。
并列行为核对
-/
def check_0d0b2a2cfba9_28 : Rule := ⟨"行政检查主体", "在每年第一季度制定年度行政检查计划", .none, "报上级行政检查主体备案"⟩
theorem rule_0d0b2a2cfba9_28 (e : Evidence) :
    review check_0d0b2a2cfba9_28 e = .met ↔ fulfilled check_0d0b2a2cfba9_28 e :=
  met_iff check_0d0b2a2cfba9_28 e
example : tests check_0d0b2a2cfba9_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第二十七条（节选）　向市人民代表大会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_91a94061c1d1_27 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_91a94061c1d1_27 (e : Evidence) :
    review check_91a94061c1d1_27 e = .met ↔ fulfilled check_91a94061c1d1_27 e :=
  met_iff check_91a94061c1d1_27 e
example : tests check_91a94061c1d1_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
原文节选
第三十九条（节选）　向常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_91a94061c1d1_39 : Rule := ⟨"向常务委员会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_91a94061c1d1_39 (e : Evidence) :
    review check_91a94061c1d1_39 e = .met ↔ fulfilled check_91a94061c1d1_39 e :=
  met_iff check_91a94061c1d1_39 e
example : tests check_91a94061c1d1_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第三十五条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，应当密闭运输，配备卫星定位装置，并按照规定的时间、路线行驶。
并列行为核对
-/
def check_e4f9fb83b21e_35 : Rule := ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，", "密闭运输，配备卫星定位装置", .none, "按照规定的时间、路线行驶"⟩
theorem rule_e4f9fb83b21e_35 (e : Evidence) :
    review check_e4f9fb83b21e_35 e = .met ↔ fulfilled check_e4f9fb83b21e_35 e :=
  met_iff check_e4f9fb83b21e_35 e
example : tests check_e4f9fb83b21e_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第四十七条（节选）　对粪便应当按照规定及时清运，并逐步做到粪便的无害化处理和综合运用。
并列行为核对
-/
def check_e4f9fb83b21e_47 : Rule := ⟨"对粪便", "按照规定及时清运", .none, "逐步做到粪便的无害化处理和综合运用"⟩
theorem rule_e4f9fb83b21e_47 (e : Evidence) :
    review check_e4f9fb83b21e_47 e = .met ↔ fulfilled check_e4f9fb83b21e_47 e :=
  met_iff check_e4f9fb83b21e_47 e
example : tests check_e4f9fb83b21e_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第二十五条（节选）　暴雨灾害发生地的单位应当服从人民政府发布的决定、命令，配合人民政府采取应急处置措施，做好本单位的应急救援工作，并组织本单位应急救援队伍参加所在地的应急救援和处置工作。
并列行为核对
-/
def check_4ea2c4fcaf04_25 : Rule := ⟨"暴雨灾害发生地的单位", "服从人民政府发布的决定、命令，配合人民政府采取应急处置措施，做好本单位的应急救援工作", .none, "组织本单位应急救援队伍参加所在地的应急救援和处置工作"⟩
theorem rule_4ea2c4fcaf04_25 (e : Evidence) :
    review check_4ea2c4fcaf04_25 e = .met ↔ fulfilled check_4ea2c4fcaf04_25 e :=
  met_iff check_4ea2c4fcaf04_25 e
example : tests check_4ea2c4fcaf04_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第十九条（节选）　预报有高温、干旱、大风等高火险天气的，市、县级人民政府应当划定森林高火险区，规定森林高火险期，并向社会公布。
并列公开核对
-/
def check_5a80f99b64eb_19 : Rule := ⟨"预报有高温、干旱、大风等高火险天气的，市、县级人民政府", "划定森林高火险区，规定森林高火险期", .audience "向社会", "公布"⟩
theorem rule_5a80f99b64eb_19 (e : Evidence) :
    review check_5a80f99b64eb_19 e = .met ↔ fulfilled check_5a80f99b64eb_19 e :=
  met_iff check_5a80f99b64eb_19 e
example : tests check_5a80f99b64eb_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第二十一条（节选）　采砂数量应当由现场驻点代表、采砂监理单位的监理人员、采砂人代表同时在采砂现场进行如实计量，并做好台账记录。
并列行为核对
-/
def check_bb723ed03acb_21 : Rule := ⟨"采砂数量", "由现场驻点代表、采砂监理单位的监理人员、采砂人代表同时在采砂现场进行如实计量", .none, "做好台账记录"⟩
theorem rule_bb723ed03acb_21 (e : Evidence) :
    review check_bb723ed03acb_21 e = .met ↔ fulfilled check_bb723ed03acb_21 e :=
  met_iff check_bb723ed03acb_21 e
example : tests check_bb723ed03acb_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第十二条（节选）　校园足球特色学校应当设置足球教练员岗位，选拔和接收青少年足球后备人才，并建立男、女校队，
并列行为核对
-/
def check_3a98f472df22_12 : Rule := ⟨"校园足球特色学校", "设置足球教练员岗位，选拔和接收青少年足球后备人才", .none, "建立男、女校队"⟩
theorem rule_3a98f472df22_12 (e : Evidence) :
    review check_3a98f472df22_12 e = .met ↔ fulfilled check_3a98f472df22_12 e :=
  met_iff check_3a98f472df22_12 e
example : tests check_3a98f472df22_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
