import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第十三条（节选）　划定的保护范围，应当向社会公布。
公示公开要求
-/
def check_6ed1ba1ef240_13 : Rule := ⟨"划定的保护范围，", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_6ed1ba1ef240_13 (e : Evidence) :
    review check_6ed1ba1ef240_13 e = .missing ↔ gap check_6ed1ba1ef240_13 e :=
  gap_iff check_6ed1ba1ef240_13 e
example : tests check_6ed1ba1ef240_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第二十二条（节选）　劳动保障主管部门在作出行政处罚、处理决定前，应当告知当事人作出行政处罚、处理决定的事实、理由、依据，
通知告知要求
-/
def check_5978dd261ea6_22 : Rule := ⟨"劳动保障主管部门在作出行政处罚、处理决定前，", none, "", none, .notify, "告知", "当事人作出行政处罚、处理决定的事实、理由、依据"⟩
theorem rule_5978dd261ea6_22 (e : Evidence) :
    review check_5978dd261ea6_22 e = .missing ↔ gap check_5978dd261ea6_22 e :=
  gap_iff check_5978dd261ea6_22 e
example : tests check_5978dd261ea6_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第三十三条（节选）　论证、听证和评估的情况，应当向常务委员会报告。
报告报送要求
-/
def check_01f462d4213f_33 : Rule := ⟨"论证、听证和评估的情况，", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_01f462d4213f_33 (e : Evidence) :
    review check_01f462d4213f_33 e = .missing ↔ gap check_01f462d4213f_33 e :=
  gap_iff check_01f462d4213f_33 e
example : tests check_01f462d4213f_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第五十八条（节选）　有关专门委员会、法制工作机构应当将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
通知告知要求
-/
def check_01f462d4213f_58 : Rule := ⟨"有关专门委员会、法制工作机构", none, "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民", none, .notify, "反馈", ""⟩
theorem rule_01f462d4213f_58 (e : Evidence) :
    review check_01f462d4213f_58 e = .missing ↔ gap check_01f462d4213f_58 e :=
  gap_iff check_01f462d4213f_58 e
example : tests check_01f462d4213f_58 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第二十八条（节选）　建设工程竣工验收后6个月内，建设单位应当向城乡规划主管部门报送齐全、准确的建设工程竣工验收资料，
报告报送要求
-/
def check_134f0ac6503e_28 : Rule := ⟨"建设工程竣工验收后6个月内，建设单位", none, "向城乡规划主管部门", none, .report, "报送", "齐全、准确的建设工程竣工验收资料"⟩
theorem rule_134f0ac6503e_28 (e : Evidence) :
    review check_134f0ac6503e_28 e = .missing ↔ gap check_134f0ac6503e_28 e :=
  gap_iff check_134f0ac6503e_28 e
example : tests check_134f0ac6503e_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第十二条（节选）　设置二次供水设施的单位和个人，应当将其设计方案、供水企业对该设计方案的意见报所在地城市供水主管部门备案，
登记备案要求
-/
def check_22bbf3183a68_12 : Rule := ⟨"设置二次供水设施的单位和个人，", none, "将其设计方案、供水企业对该设计方案的意见报所在地城市供水主管部门", none, .register, "备案", ""⟩
theorem rule_22bbf3183a68_12 (e : Evidence) :
    review check_22bbf3183a68_12 e = .missing ↔ gap check_22bbf3183a68_12 e :=
  gap_iff check_22bbf3183a68_12 e
example : tests check_22bbf3183a68_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文节选
第九条（节选）　占用时间、范围、清退期限以及环境卫生要求，应当在现场公示。
公示公开要求
-/
def check_6b2af3438952_9 : Rule := ⟨"占用时间、范围、清退期限以及环境卫生要求，", none, "在现场", none, .publish, "公示", ""⟩
theorem rule_6b2af3438952_9 (e : Evidence) :
    review check_6b2af3438952_9 e = .missing ↔ gap check_6b2af3438952_9 e :=
  gap_iff check_6b2af3438952_9 e
example : tests check_6b2af3438952_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第三十二条（节选）　依法设立的机动车排放检验机构在本市开展机动车污染物排放检验业务，应当告知市生态环境主管部门。
通知告知要求
-/
def check_660c78b131a2_32 : Rule := ⟨"依法设立的机动车排放检验机构在本市开展机动车污染物排放检验业务，", none, "", none, .notify, "告知", "市生态环境主管部门"⟩
theorem rule_660c78b131a2_32 (e : Evidence) :
    review check_660c78b131a2_32 e = .missing ↔ gap check_660c78b131a2_32 e :=
  gap_iff check_660c78b131a2_32 e
example : tests check_660c78b131a2_32 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第五条（节选）　实行劳务分包的，还应当提交劳务分包合同以及劳务企业安全生产许可证。
报告报送要求
-/
def check_922c6e07c633_5 : Rule := ⟨"实行劳务分包的，还", none, "", none, .report, "提交", "劳务分包合同以及劳务企业安全生产许可证"⟩
theorem rule_922c6e07c633_5 (e : Evidence) :
    review check_922c6e07c633_5 e = .missing ↔ gap check_922c6e07c633_5 e :=
  gap_iff check_922c6e07c633_5 e
example : tests check_922c6e07c633_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第二十五条（节选）　建设单位、勘察设计单位、施工单位、监理单位的名称，应当在施工现场、建成后的建筑物、构筑物的显著位置公示。
公示公开要求
-/
def check_de214a59729b_25 : Rule := ⟨"建设单位、勘察设计单位、施工单位、监理单位的名称，", none, "在施工现场、建成后的建筑物、构筑物的显著位置", none, .publish, "公示", ""⟩
theorem rule_de214a59729b_25 (e : Evidence) :
    review check_de214a59729b_25 e = .missing ↔ gap check_de214a59729b_25 e :=
  gap_iff check_de214a59729b_25 e
example : tests check_de214a59729b_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第十二条（节选）　举行联席会议，应当通知物业所在地居（村）民委员会和房地产行政主管部门派人参加。
通知告知要求
-/
def check_749d199b07f2_12 : Rule := ⟨"举行联席会议，", none, "", none, .notify, "通知", "物业所在地居（村）民委员会和房地产行政主管部门派人参加"⟩
theorem rule_749d199b07f2_12 (e : Evidence) :
    review check_749d199b07f2_12 e = .missing ↔ gap check_749d199b07f2_12 e :=
  gap_iff check_749d199b07f2_12 e
example : tests check_749d199b07f2_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第十八条（节选）　自然资源和规划主管部门核发建设工程规划许可证时，应当通知园林绿化主管部门参加，
通知告知要求
-/
def check_43158a6b936e_18 : Rule := ⟨"自然资源和规划主管部门核发建设工程规划许可证时，", none, "", none, .notify, "通知", "园林绿化主管部门参加"⟩
theorem rule_43158a6b936e_18 (e : Evidence) :
    review check_43158a6b936e_18 e = .missing ↔ gap check_43158a6b936e_18 e :=
  gap_iff check_43158a6b936e_18 e
example : tests check_43158a6b936e_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第十一条（节选）　街道办事处应当依法公开相关政务信息，
公示公开要求
-/
def check_84d00649208b_11 : Rule := ⟨"街道办事处", some "依法", "", none, .publish, "公开", "相关政务信息"⟩
theorem rule_84d00649208b_11 (e : Evidence) :
    review check_84d00649208b_11 e = .missing ↔ gap check_84d00649208b_11 e :=
  gap_iff check_84d00649208b_11 e
example : tests check_84d00649208b_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第十三条（节选）　其行政规范性文件应当报县级人民政府司法行政主管部门和人大常委会街道工作委员会备案。
登记备案要求
-/
def check_84d00649208b_13 : Rule := ⟨"其行政规范性文件", none, "报县级人民政府司法行政主管部门和人大常委会街道工作委员会", none, .register, "备案", ""⟩
theorem rule_84d00649208b_13 (e : Evidence) :
    review check_84d00649208b_13 e = .missing ↔ gap check_84d00649208b_13 e :=
  gap_iff check_84d00649208b_13 e
example : tests check_84d00649208b_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第二十九条（节选）　街道办事处应当将处理情况及时反馈。
通知告知要求
-/
def check_84d00649208b_29 : Rule := ⟨"街道办事处", none, "将处理情况", some "及时", .notify, "反馈", ""⟩
theorem rule_84d00649208b_29 (e : Evidence) :
    review check_84d00649208b_29 e = .missing ↔ gap check_84d00649208b_29 e :=
  gap_iff check_84d00649208b_29 e
example : tests check_84d00649208b_29 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第十二条（节选）　违法建（构）筑物不能拆除的认定情况应当在县级以上人民政府门户网站公示。
公示公开要求
-/
def check_00a22f5ba829_12 : Rule := ⟨"违法建（构）筑物不能拆除的认定情况", none, "在县级以上人民政府门户网站", none, .publish, "公示", ""⟩
theorem rule_00a22f5ba829_12 (e : Evidence) :
    review check_00a22f5ba829_12 e = .missing ↔ gap check_00a22f5ba829_12 e :=
  gap_iff check_00a22f5ba829_12 e
example : tests check_00a22f5ba829_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第二十七条（节选）　收费停车泊位还应当公示经营管理单位名称、收费项目与标准、计费时段与方式、停车费减免条件和价格投诉举报电话等内容。
公示公开要求
-/
def check_ff29260a9f8b_27 : Rule := ⟨"收费停车泊位还", none, "", none, .publish, "公示", "经营管理单位名称、收费项目与标准、计费时段与方式、停车费减免条件和价格投诉举报电话等内容"⟩
theorem rule_ff29260a9f8b_27 (e : Evidence) :
    review check_ff29260a9f8b_27 e = .missing ↔ gap check_ff29260a9f8b_27 e :=
  gap_iff check_ff29260a9f8b_27 e
example : tests check_ff29260a9f8b_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
