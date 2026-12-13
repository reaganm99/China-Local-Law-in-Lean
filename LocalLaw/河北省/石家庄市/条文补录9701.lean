import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第三十一条（节选）　市人民政府应当依法优化工程建设项目行政审批流程,推行并联办理、多图联审、联合竣工验收等方式,简化审批手续，提高行政审批效能。
应为事项正反记录核对
-/
def check_cc0a9c3d7703_31 : Rule :=
  ⟨"市人民政府", .duty, "依法优化工程建设项目行政审批流程,推行并联办理、多图联审、联合竣工验收等方式,简化审批手续，提高行政审批效能"⟩
theorem rule_cc0a9c3d7703_31 (e : Evidence) :
    (review check_cc0a9c3d7703_31 e = present check_cc0a9c3d7703_31.mode ↔ eligible check_cc0a9c3d7703_31 e ∧
      e.confirms check_cc0a9c3d7703_31.conduct = .yes ∧ e.refutes check_cc0a9c3d7703_31.conduct = .no) ∧
    (review check_cc0a9c3d7703_31 e = absent check_cc0a9c3d7703_31.mode ↔ eligible check_cc0a9c3d7703_31 e ∧
      e.confirms check_cc0a9c3d7703_31.conduct = .no ∧ e.refutes check_cc0a9c3d7703_31.conduct = .yes) ∧
    (review check_cc0a9c3d7703_31 e = .conflict ↔ eligible check_cc0a9c3d7703_31 e ∧
      e.confirms check_cc0a9c3d7703_31.conduct = .yes ∧ e.refutes check_cc0a9c3d7703_31.conduct = .yes) :=
  outcomes check_cc0a9c3d7703_31 e
example : tests check_cc0a9c3d7703_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第三十二条（节选）　热用户变更用热面积、用热量以及其他用热事项的，应当到供热单位办理变更手续。
应为事项正反记录核对
-/
def check_9320edbd03ef_32 : Rule :=
  ⟨"热用户变更用热面积、用热量以及其他用热事项的，", .duty, "到供热单位办理变更手续"⟩
theorem rule_9320edbd03ef_32 (e : Evidence) :
    (review check_9320edbd03ef_32 e = present check_9320edbd03ef_32.mode ↔ eligible check_9320edbd03ef_32 e ∧
      e.confirms check_9320edbd03ef_32.conduct = .yes ∧ e.refutes check_9320edbd03ef_32.conduct = .no) ∧
    (review check_9320edbd03ef_32 e = absent check_9320edbd03ef_32.mode ↔ eligible check_9320edbd03ef_32 e ∧
      e.confirms check_9320edbd03ef_32.conduct = .no ∧ e.refutes check_9320edbd03ef_32.conduct = .yes) ∧
    (review check_9320edbd03ef_32 e = .conflict ↔ eligible check_9320edbd03ef_32 e ∧
      e.confirms check_9320edbd03ef_32.conduct = .yes ∧ e.refutes check_9320edbd03ef_32.conduct = .yes) :=
  outcomes check_9320edbd03ef_32 e
example : tests check_9320edbd03ef_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第十九条（节选）　鼓励社会资本参与公共停车场投资与建设，县级以上人民政府可以在政策方面给予支持。
可选事项正反记录核对
-/
def check_b966712276a8_19 : Rule :=
  ⟨"鼓励社会资本参与公共停车场投资与建设，县级以上人民政府", .choice, "在政策方面给予支持"⟩
theorem rule_b966712276a8_19 (e : Evidence) :
    (review check_b966712276a8_19 e = present check_b966712276a8_19.mode ↔ eligible check_b966712276a8_19 e ∧
      e.confirms check_b966712276a8_19.conduct = .yes ∧ e.refutes check_b966712276a8_19.conduct = .no) ∧
    (review check_b966712276a8_19 e = absent check_b966712276a8_19.mode ↔ eligible check_b966712276a8_19 e ∧
      e.confirms check_b966712276a8_19.conduct = .no ∧ e.refutes check_b966712276a8_19.conduct = .yes) ∧
    (review check_b966712276a8_19 e = .conflict ↔ eligible check_b966712276a8_19 e ∧
      e.confirms check_b966712276a8_19.conduct = .yes ∧ e.refutes check_b966712276a8_19.conduct = .yes) :=
  outcomes check_b966712276a8_19 e
example : tests check_b966712276a8_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第三十条（节选）　携带犬只乘坐小型出租车的，应当征得出租车驾驶人和同乘人同意。
应为事项正反记录核对
-/
def check_f99258281e6d_30 : Rule :=
  ⟨"携带犬只乘坐小型出租车的，", .duty, "征得出租车驾驶人和同乘人同意"⟩
theorem rule_f99258281e6d_30 (e : Evidence) :
    (review check_f99258281e6d_30 e = present check_f99258281e6d_30.mode ↔ eligible check_f99258281e6d_30 e ∧
      e.confirms check_f99258281e6d_30.conduct = .yes ∧ e.refutes check_f99258281e6d_30.conduct = .no) ∧
    (review check_f99258281e6d_30 e = absent check_f99258281e6d_30.mode ↔ eligible check_f99258281e6d_30 e ∧
      e.confirms check_f99258281e6d_30.conduct = .no ∧ e.refutes check_f99258281e6d_30.conduct = .yes) ∧
    (review check_f99258281e6d_30 e = .conflict ↔ eligible check_f99258281e6d_30 e ∧
      e.confirms check_f99258281e6d_30.conduct = .yes ∧ e.refutes check_f99258281e6d_30.conduct = .yes) :=
  outcomes check_f99258281e6d_30 e
example : tests check_f99258281e6d_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第二十二条（节选）　用于出租汽车租赁经营的车辆，经营者应当到所在地交通运输主管部门办理车辆备案手续，领取车辆备案证明文件。
应为事项正反记录核对
-/
def check_4f130a964b2d_22 : Rule :=
  ⟨"用于出租汽车租赁经营的车辆，经营者", .duty, "到所在地交通运输主管部门办理车辆备案手续，领取车辆备案证明文件"⟩
theorem rule_4f130a964b2d_22 (e : Evidence) :
    (review check_4f130a964b2d_22 e = present check_4f130a964b2d_22.mode ↔ eligible check_4f130a964b2d_22 e ∧
      e.confirms check_4f130a964b2d_22.conduct = .yes ∧ e.refutes check_4f130a964b2d_22.conduct = .no) ∧
    (review check_4f130a964b2d_22 e = absent check_4f130a964b2d_22.mode ↔ eligible check_4f130a964b2d_22 e ∧
      e.confirms check_4f130a964b2d_22.conduct = .no ∧ e.refutes check_4f130a964b2d_22.conduct = .yes) ∧
    (review check_4f130a964b2d_22 e = .conflict ↔ eligible check_4f130a964b2d_22 e ∧
      e.confirms check_4f130a964b2d_22.conduct = .yes ∧ e.refutes check_4f130a964b2d_22.conduct = .yes) :=
  outcomes check_4f130a964b2d_22 e
example : tests check_4f130a964b2d_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第十条（节选）　立法项目可以分为审议项目和调研项目。
可选事项正反记录核对
-/
def check_9c707c404940_10 : Rule :=
  ⟨"立法项目", .choice, "分为审议项目和调研项目"⟩
theorem rule_9c707c404940_10 (e : Evidence) :
    (review check_9c707c404940_10 e = present check_9c707c404940_10.mode ↔ eligible check_9c707c404940_10 e ∧
      e.confirms check_9c707c404940_10.conduct = .yes ∧ e.refutes check_9c707c404940_10.conduct = .no) ∧
    (review check_9c707c404940_10 e = absent check_9c707c404940_10.mode ↔ eligible check_9c707c404940_10 e ∧
      e.confirms check_9c707c404940_10.conduct = .no ∧ e.refutes check_9c707c404940_10.conduct = .yes) ∧
    (review check_9c707c404940_10 e = .conflict ↔ eligible check_9c707c404940_10 e ∧
      e.confirms check_9c707c404940_10.conduct = .yes ∧ e.refutes check_9c707c404940_10.conduct = .yes) :=
  outcomes check_9c707c404940_10 e
example : tests check_9c707c404940_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第六十三条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会和县级人民代表大会常务委员会，可以书面提出法规解释要求。
可选事项正反记录核对
-/
def check_9c707c404940_63 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会和县级人民代表大会常务委员会，", .choice, "书面提出法规解释要求"⟩
theorem rule_9c707c404940_63 (e : Evidence) :
    (review check_9c707c404940_63 e = present check_9c707c404940_63.mode ↔ eligible check_9c707c404940_63 e ∧
      e.confirms check_9c707c404940_63.conduct = .yes ∧ e.refutes check_9c707c404940_63.conduct = .no) ∧
    (review check_9c707c404940_63 e = absent check_9c707c404940_63.mode ↔ eligible check_9c707c404940_63 e ∧
      e.confirms check_9c707c404940_63.conduct = .no ∧ e.refutes check_9c707c404940_63.conduct = .yes) ∧
    (review check_9c707c404940_63 e = .conflict ↔ eligible check_9c707c404940_63 e ∧
      e.confirms check_9c707c404940_63.conduct = .yes ∧ e.refutes check_9c707c404940_63.conduct = .yes) :=
  outcomes check_9c707c404940_63 e
example : tests check_9c707c404940_63 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第十四条（节选）　城市设计应当贯穿城市规划的各个层次。
应为事项正反记录核对
-/
def check_c9f8eb2faa87_14 : Rule :=
  ⟨"城市设计", .duty, "贯穿城市规划的各个层次"⟩
theorem rule_c9f8eb2faa87_14 (e : Evidence) :
    (review check_c9f8eb2faa87_14 e = present check_c9f8eb2faa87_14.mode ↔ eligible check_c9f8eb2faa87_14 e ∧
      e.confirms check_c9f8eb2faa87_14.conduct = .yes ∧ e.refutes check_c9f8eb2faa87_14.conduct = .no) ∧
    (review check_c9f8eb2faa87_14 e = absent check_c9f8eb2faa87_14.mode ↔ eligible check_c9f8eb2faa87_14 e ∧
      e.confirms check_c9f8eb2faa87_14.conduct = .no ∧ e.refutes check_c9f8eb2faa87_14.conduct = .yes) ∧
    (review check_c9f8eb2faa87_14 e = .conflict ↔ eligible check_c9f8eb2faa87_14 e ∧
      e.confirms check_c9f8eb2faa87_14.conduct = .yes ∧ e.refutes check_c9f8eb2faa87_14.conduct = .yes) :=
  outcomes check_c9f8eb2faa87_14 e
example : tests check_c9f8eb2faa87_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第二十一条（节选）　控制性详细规划存在明显错误或缺陷，需要更正的，组织编制机关应当对错误内容进行核实，更正后按年度向原审批机关报告。
应为事项正反记录核对
-/
def check_c9f8eb2faa87_21 : Rule :=
  ⟨"控制性详细规划存在明显错误或缺陷，需要更正的，组织编制机关", .duty, "对错误内容进行核实，更正后按年度向原审批机关报告"⟩
theorem rule_c9f8eb2faa87_21 (e : Evidence) :
    (review check_c9f8eb2faa87_21 e = present check_c9f8eb2faa87_21.mode ↔ eligible check_c9f8eb2faa87_21 e ∧
      e.confirms check_c9f8eb2faa87_21.conduct = .yes ∧ e.refutes check_c9f8eb2faa87_21.conduct = .no) ∧
    (review check_c9f8eb2faa87_21 e = absent check_c9f8eb2faa87_21.mode ↔ eligible check_c9f8eb2faa87_21 e ∧
      e.confirms check_c9f8eb2faa87_21.conduct = .no ∧ e.refutes check_c9f8eb2faa87_21.conduct = .yes) ∧
    (review check_c9f8eb2faa87_21 e = .conflict ↔ eligible check_c9f8eb2faa87_21 e ∧
      e.confirms check_c9f8eb2faa87_21.conduct = .yes ∧ e.refutes check_c9f8eb2faa87_21.conduct = .yes) :=
  outcomes check_c9f8eb2faa87_21 e
example : tests check_c9f8eb2faa87_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第十三条（节选）　新建、改建、扩建工程项目涉及城市公共供水工程的，应当由城市供水主管部门统一组织建设。
应为事项正反记录核对
-/
def check_6b8c23510926_13 : Rule :=
  ⟨"新建、改建、扩建工程项目涉及城市公共供水工程的，", .duty, "由城市供水主管部门统一组织建设"⟩
theorem rule_6b8c23510926_13 (e : Evidence) :
    (review check_6b8c23510926_13 e = present check_6b8c23510926_13.mode ↔ eligible check_6b8c23510926_13 e ∧
      e.confirms check_6b8c23510926_13.conduct = .yes ∧ e.refutes check_6b8c23510926_13.conduct = .no) ∧
    (review check_6b8c23510926_13 e = absent check_6b8c23510926_13.mode ↔ eligible check_6b8c23510926_13 e ∧
      e.confirms check_6b8c23510926_13.conduct = .no ∧ e.refutes check_6b8c23510926_13.conduct = .yes) ∧
    (review check_6b8c23510926_13 e = .conflict ↔ eligible check_6b8c23510926_13 e ∧
      e.confirms check_6b8c23510926_13.conduct = .yes ∧ e.refutes check_6b8c23510926_13.conduct = .yes) :=
  outcomes check_6b8c23510926_13 e
example : tests check_6b8c23510926_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第九条（节选）　市政工程设施管理应当贯彻统一管理、分级实施、管养并重、逐步提高的原则。
应为事项正反记录核对
-/
def check_58a254635a00_9 : Rule :=
  ⟨"市政工程设施管理", .duty, "贯彻统一管理、分级实施、管养并重、逐步提高的原则"⟩
theorem rule_58a254635a00_9 (e : Evidence) :
    (review check_58a254635a00_9 e = present check_58a254635a00_9.mode ↔ eligible check_58a254635a00_9 e ∧
      e.confirms check_58a254635a00_9.conduct = .yes ∧ e.refutes check_58a254635a00_9.conduct = .no) ∧
    (review check_58a254635a00_9 e = absent check_58a254635a00_9.mode ↔ eligible check_58a254635a00_9 e ∧
      e.confirms check_58a254635a00_9.conduct = .no ∧ e.refutes check_58a254635a00_9.conduct = .yes) ∧
    (review check_58a254635a00_9 e = .conflict ↔ eligible check_58a254635a00_9 e ∧
      e.confirms check_58a254635a00_9.conduct = .yes ∧ e.refutes check_58a254635a00_9.conduct = .yes) :=
  outcomes check_58a254635a00_9 e
example : tests check_58a254635a00_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第十四条（节选）　承担城市排水工程设计、施工和监理的单位，应当具有国家规定的相应资质，严格执行国家和本市的有关规定、规范及标准。
应为事项正反记录核对
-/
def check_8af34adee6d2_14 : Rule :=
  ⟨"承担城市排水工程设计、施工和监理的单位，", .duty, "具有国家规定的相应资质，严格执行国家和本市的有关规定、规范及标准"⟩
theorem rule_8af34adee6d2_14 (e : Evidence) :
    (review check_8af34adee6d2_14 e = present check_8af34adee6d2_14.mode ↔ eligible check_8af34adee6d2_14 e ∧
      e.confirms check_8af34adee6d2_14.conduct = .yes ∧ e.refutes check_8af34adee6d2_14.conduct = .no) ∧
    (review check_8af34adee6d2_14 e = absent check_8af34adee6d2_14.mode ↔ eligible check_8af34adee6d2_14 e ∧
      e.confirms check_8af34adee6d2_14.conduct = .no ∧ e.refutes check_8af34adee6d2_14.conduct = .yes) ∧
    (review check_8af34adee6d2_14 e = .conflict ↔ eligible check_8af34adee6d2_14 e ∧
      e.confirms check_8af34adee6d2_14.conduct = .yes ∧ e.refutes check_8af34adee6d2_14.conduct = .yes) :=
  outcomes check_8af34adee6d2_14 e
example : tests check_8af34adee6d2_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第三条（节选）　凡在本市的用人单位中以工资收入为主要生活来源的劳动者，都有依法参加和组织工会的权利，任何组织和个人不得阻挠和限制。
禁止事项正反记录核对
-/
def check_43637c5b48e4_3 : Rule :=
  ⟨"凡在本市的用人单位中以工资收入为主要生活来源的劳动者，都有依法参加和组织工会的权利，任何组织和个人", .ban, "阻挠和限制"⟩
theorem rule_43637c5b48e4_3 (e : Evidence) :
    (review check_43637c5b48e4_3 e = present check_43637c5b48e4_3.mode ↔ eligible check_43637c5b48e4_3 e ∧
      e.confirms check_43637c5b48e4_3.conduct = .yes ∧ e.refutes check_43637c5b48e4_3.conduct = .no) ∧
    (review check_43637c5b48e4_3 e = absent check_43637c5b48e4_3.mode ↔ eligible check_43637c5b48e4_3 e ∧
      e.confirms check_43637c5b48e4_3.conduct = .no ∧ e.refutes check_43637c5b48e4_3.conduct = .yes) ∧
    (review check_43637c5b48e4_3 e = .conflict ↔ eligible check_43637c5b48e4_3 e ∧
      e.confirms check_43637c5b48e4_3.conduct = .yes ∧ e.refutes check_43637c5b48e4_3.conduct = .yes) :=
  outcomes check_43637c5b48e4_3 e
example : tests check_43637c5b48e4_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第七条（节选）　教育设施规划应当与经济社会发展水平相适应、与国土空间规划相衔接，并依据行政区划、人口居住分布状况、现有教育资源和中小学、幼儿园服务半径以及有关标准，确定教育设施的布局、用地范围、用地面积等内容。
应为事项正反记录核对
-/
def check_cf6832bcf45d_7 : Rule :=
  ⟨"教育设施规划", .duty, "与经济社会发展水平相适应、与国土空间规划相衔接，并依据行政区划、人口居住分布状况、现有教育资源和中小学、幼儿园服务半径以及有关标准，确定教育设施的布局、用地范围、用地面积等内容"⟩
theorem rule_cf6832bcf45d_7 (e : Evidence) :
    (review check_cf6832bcf45d_7 e = present check_cf6832bcf45d_7.mode ↔ eligible check_cf6832bcf45d_7 e ∧
      e.confirms check_cf6832bcf45d_7.conduct = .yes ∧ e.refutes check_cf6832bcf45d_7.conduct = .no) ∧
    (review check_cf6832bcf45d_7 e = absent check_cf6832bcf45d_7.mode ↔ eligible check_cf6832bcf45d_7 e ∧
      e.confirms check_cf6832bcf45d_7.conduct = .no ∧ e.refutes check_cf6832bcf45d_7.conduct = .yes) ∧
    (review check_cf6832bcf45d_7 e = .conflict ↔ eligible check_cf6832bcf45d_7 e ∧
      e.confirms check_cf6832bcf45d_7.conduct = .yes ∧ e.refutes check_cf6832bcf45d_7.conduct = .yes) :=
  outcomes check_cf6832bcf45d_7 e
example : tests check_cf6832bcf45d_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第九条（节选）　教育设施规划应当依法报县级以上人民政府审批。
应为事项正反记录核对
-/
def check_cf6832bcf45d_9 : Rule :=
  ⟨"教育设施规划", .duty, "依法报县级以上人民政府审批"⟩
theorem rule_cf6832bcf45d_9 (e : Evidence) :
    (review check_cf6832bcf45d_9 e = present check_cf6832bcf45d_9.mode ↔ eligible check_cf6832bcf45d_9 e ∧
      e.confirms check_cf6832bcf45d_9.conduct = .yes ∧ e.refutes check_cf6832bcf45d_9.conduct = .no) ∧
    (review check_cf6832bcf45d_9 e = absent check_cf6832bcf45d_9.mode ↔ eligible check_cf6832bcf45d_9 e ∧
      e.confirms check_cf6832bcf45d_9.conduct = .no ∧ e.refutes check_cf6832bcf45d_9.conduct = .yes) ∧
    (review check_cf6832bcf45d_9 e = .conflict ↔ eligible check_cf6832bcf45d_9 e ∧
      e.confirms check_cf6832bcf45d_9.conduct = .yes ∧ e.refutes check_cf6832bcf45d_9.conduct = .yes) :=
  outcomes check_cf6832bcf45d_9 e
example : tests check_cf6832bcf45d_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第二十二条（节选）　县级以上人民政府应当根据划定的地下水不同区域实行分类管理。
应为事项正反记录核对
-/
def check_c434f227a4e4_22 : Rule :=
  ⟨"县级以上人民政府", .duty, "根据划定的地下水不同区域实行分类管理"⟩
theorem rule_c434f227a4e4_22 (e : Evidence) :
    (review check_c434f227a4e4_22 e = present check_c434f227a4e4_22.mode ↔ eligible check_c434f227a4e4_22 e ∧
      e.confirms check_c434f227a4e4_22.conduct = .yes ∧ e.refutes check_c434f227a4e4_22.conduct = .no) ∧
    (review check_c434f227a4e4_22 e = absent check_c434f227a4e4_22.mode ↔ eligible check_c434f227a4e4_22 e ∧
      e.confirms check_c434f227a4e4_22.conduct = .no ∧ e.refutes check_c434f227a4e4_22.conduct = .yes) ∧
    (review check_c434f227a4e4_22 e = .conflict ↔ eligible check_c434f227a4e4_22 e ∧
      e.confirms check_c434f227a4e4_22.conduct = .yes ∧ e.refutes check_c434f227a4e4_22.conduct = .yes) :=
  outcomes check_c434f227a4e4_22 e
example : tests check_c434f227a4e4_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第二十一条（节选）　在紧急防汛期，市、县级防汛指挥机构有权对阻碍行洪的障碍物或者工程设施依法作出紧急处置。
权利行使正反记录核对
-/
def check_9f9076951686_21 : Rule :=
  ⟨"在紧急防汛期，市、县级防汛指挥机构", .right, "对阻碍行洪的障碍物或者工程设施依法作出紧急处置"⟩
theorem rule_9f9076951686_21 (e : Evidence) :
    (review check_9f9076951686_21 e = present check_9f9076951686_21.mode ↔ eligible check_9f9076951686_21 e ∧
      e.confirms check_9f9076951686_21.conduct = .yes ∧ e.refutes check_9f9076951686_21.conduct = .no) ∧
    (review check_9f9076951686_21 e = absent check_9f9076951686_21.mode ↔ eligible check_9f9076951686_21 e ∧
      e.confirms check_9f9076951686_21.conduct = .no ∧ e.refutes check_9f9076951686_21.conduct = .yes) ∧
    (review check_9f9076951686_21 e = .conflict ↔ eligible check_9f9076951686_21 e ∧
      e.confirms check_9f9076951686_21.conduct = .yes ∧ e.refutes check_9f9076951686_21.conduct = .yes) :=
  outcomes check_9f9076951686_21 e
example : tests check_9f9076951686_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第三条（节选）　滹沱河保护应当贯彻习近平生态文明思想，坚持生态优先、绿色发展，统筹规划、协调推进，综合治理、保障安全，属地负责、协同共治的原则。
应为事项正反记录核对
-/
def check_63307f983d56_3 : Rule :=
  ⟨"滹沱河保护", .duty, "贯彻习近平生态文明思想，坚持生态优先、绿色发展，统筹规划、协调推进，综合治理、保障安全，属地负责、协同共治的原则"⟩
theorem rule_63307f983d56_3 (e : Evidence) :
    (review check_63307f983d56_3 e = present check_63307f983d56_3.mode ↔ eligible check_63307f983d56_3 e ∧
      e.confirms check_63307f983d56_3.conduct = .yes ∧ e.refutes check_63307f983d56_3.conduct = .no) ∧
    (review check_63307f983d56_3 e = absent check_63307f983d56_3.mode ↔ eligible check_63307f983d56_3 e ∧
      e.confirms check_63307f983d56_3.conduct = .no ∧ e.refutes check_63307f983d56_3.conduct = .yes) ∧
    (review check_63307f983d56_3 e = .conflict ↔ eligible check_63307f983d56_3 e ∧
      e.confirms check_63307f983d56_3.conduct = .yes ∧ e.refutes check_63307f983d56_3.conduct = .yes) :=
  outcomes check_63307f983d56_3 e
example : tests check_63307f983d56_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第十一条（节选）　滹沱河水生态保护应当坚持水岸同治、综合治理，采取控源、截污、治河、补水等系统治理措施，加大对滹沱河的水污染防治监管力度，预防、控制和减少水环境污染。
应为事项正反记录核对
-/
def check_63307f983d56_11 : Rule :=
  ⟨"滹沱河水生态保护", .duty, "坚持水岸同治、综合治理，采取控源、截污、治河、补水等系统治理措施，加大对滹沱河的水污染防治监管力度，预防、控制和减少水环境污染"⟩
theorem rule_63307f983d56_11 (e : Evidence) :
    (review check_63307f983d56_11 e = present check_63307f983d56_11.mode ↔ eligible check_63307f983d56_11 e ∧
      e.confirms check_63307f983d56_11.conduct = .yes ∧ e.refutes check_63307f983d56_11.conduct = .no) ∧
    (review check_63307f983d56_11 e = absent check_63307f983d56_11.mode ↔ eligible check_63307f983d56_11 e ∧
      e.confirms check_63307f983d56_11.conduct = .no ∧ e.refutes check_63307f983d56_11.conduct = .yes) ∧
    (review check_63307f983d56_11 e = .conflict ↔ eligible check_63307f983d56_11 e ∧
      e.confirms check_63307f983d56_11.conduct = .yes ∧ e.refutes check_63307f983d56_11.conduct = .yes) :=
  outcomes check_63307f983d56_11 e
example : tests check_63307f983d56_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第三十四条（节选）　滹沱河亲水生态岸线建设应当符合防洪要求，坚持生态、景观、文化协调统一，在强化生态功能的基础上合理布局游览景区、景点，为公众提供便捷的休闲空间。
应为事项正反记录核对
-/
def check_63307f983d56_34 : Rule :=
  ⟨"滹沱河亲水生态岸线建设", .duty, "符合防洪要求，坚持生态、景观、文化协调统一，在强化生态功能的基础上合理布局游览景区、景点，为公众提供便捷的休闲空间"⟩
theorem rule_63307f983d56_34 (e : Evidence) :
    (review check_63307f983d56_34 e = present check_63307f983d56_34.mode ↔ eligible check_63307f983d56_34 e ∧
      e.confirms check_63307f983d56_34.conduct = .yes ∧ e.refutes check_63307f983d56_34.conduct = .no) ∧
    (review check_63307f983d56_34 e = absent check_63307f983d56_34.mode ↔ eligible check_63307f983d56_34 e ∧
      e.confirms check_63307f983d56_34.conduct = .no ∧ e.refutes check_63307f983d56_34.conduct = .yes) ∧
    (review check_63307f983d56_34 e = .conflict ↔ eligible check_63307f983d56_34 e ∧
      e.confirms check_63307f983d56_34.conduct = .yes ∧ e.refutes check_63307f983d56_34.conduct = .yes) :=
  outcomes check_63307f983d56_34 e
example : tests check_63307f983d56_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068fc147e0ecf
原文节选
第三条（节选）　爱国卫生工作应当以人民健康为中心,坚持政府主导、部门协作、属地管理、预防为主、群防群控、科学治理、全民参与、共建共享、社会监督的原则。
应为事项正反记录核对
-/
def check_b79d3df4ead1_3 : Rule :=
  ⟨"爱国卫生工作", .duty, "以人民健康为中心,坚持政府主导、部门协作、属地管理、预防为主、群防群控、科学治理、全民参与、共建共享、社会监督的原则"⟩
theorem rule_b79d3df4ead1_3 (e : Evidence) :
    (review check_b79d3df4ead1_3 e = present check_b79d3df4ead1_3.mode ↔ eligible check_b79d3df4ead1_3 e ∧
      e.confirms check_b79d3df4ead1_3.conduct = .yes ∧ e.refutes check_b79d3df4ead1_3.conduct = .no) ∧
    (review check_b79d3df4ead1_3 e = absent check_b79d3df4ead1_3.mode ↔ eligible check_b79d3df4ead1_3 e ∧
      e.confirms check_b79d3df4ead1_3.conduct = .no ∧ e.refutes check_b79d3df4ead1_3.conduct = .yes) ∧
    (review check_b79d3df4ead1_3 e = .conflict ↔ eligible check_b79d3df4ead1_3 e ∧
      e.confirms check_b79d3df4ead1_3.conduct = .yes ∧ e.refutes check_b79d3df4ead1_3.conduct = .yes) :=
  outcomes check_b79d3df4ead1_3 e
example : tests check_b79d3df4ead1_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第二十八条（节选）　从事肉制品加工的单位和个人不得使用本条例第二十三条所列肉品。
禁止事项正反记录核对
-/
def check_05399d7e0318_28 : Rule :=
  ⟨"从事肉制品加工的单位和个人", .ban, "使用本条例第二十三条所列肉品"⟩
theorem rule_05399d7e0318_28 (e : Evidence) :
    (review check_05399d7e0318_28 e = present check_05399d7e0318_28.mode ↔ eligible check_05399d7e0318_28 e ∧
      e.confirms check_05399d7e0318_28.conduct = .yes ∧ e.refutes check_05399d7e0318_28.conduct = .no) ∧
    (review check_05399d7e0318_28 e = absent check_05399d7e0318_28.mode ↔ eligible check_05399d7e0318_28 e ∧
      e.confirms check_05399d7e0318_28.conduct = .no ∧ e.refutes check_05399d7e0318_28.conduct = .yes) ∧
    (review check_05399d7e0318_28 e = .conflict ↔ eligible check_05399d7e0318_28 e ∧
      e.confirms check_05399d7e0318_28.conduct = .yes ∧ e.refutes check_05399d7e0318_28.conduct = .yes) :=
  outcomes check_05399d7e0318_28 e
example : tests check_05399d7e0318_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
