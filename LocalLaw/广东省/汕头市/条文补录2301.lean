import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第十二条（节选）　听证会公告应当在本市主要报纸、电台、电视台刊播，并在常委会网站上公布。
并列行为核对
-/
def check_273e78f1c4f8_12 : Rule := ⟨"听证会公告", "在本市主要报纸、电台、电视台刊播", .none, "在常委会网站上公布"⟩
theorem rule_273e78f1c4f8_12 (e : Evidence) :
    review check_273e78f1c4f8_12 e = .met ↔ fulfilled check_273e78f1c4f8_12 e :=
  met_iff check_273e78f1c4f8_12 e
example : tests check_273e78f1c4f8_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第五条（节选）　生态环境主管部门和其他依法行使噪声监督管理权的部门、机构，应当设置噪声污染举报电话、电子邮箱，并向社会公布，
并列公开核对
-/
def check_5c10fbd45c80_5 : Rule := ⟨"生态环境主管部门和其他依法行使噪声监督管理权的部门、机构，", "设置噪声污染举报电话、电子邮箱", .audience "向社会", "公布"⟩
theorem rule_5c10fbd45c80_5 (e : Evidence) :
    review check_5c10fbd45c80_5 e = .met ↔ fulfilled check_5c10fbd45c80_5 e :=
  met_iff check_5c10fbd45c80_5 e
example : tests check_5c10fbd45c80_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第四条（节选）　城市供水应当优先满足居民生活用水，并保障城市发展的用水需求。
并列行为核对
-/
def check_1483ca679844_4 : Rule := ⟨"城市供水", "优先满足居民生活用水", .none, "保障城市发展的用水需求"⟩
theorem rule_1483ca679844_4 (e : Evidence) :
    review check_1483ca679844_4 e = .met ↔ fulfilled check_1483ca679844_4 e :=
  met_iff check_1483ca679844_4 e
example : tests check_1483ca679844_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第十二条（节选）　市、区（县）人民政府应当统筹管理基础教育学校的教师工资，依法落实教师工资福利待遇，保障教师工资按时足额发放，并逐步提高。
并列行为核对
-/
def check_807c81afc841_12 : Rule := ⟨"市、区（县）人民政府", "统筹管理基础教育学校的教师工资，依法落实教师工资福利待遇，保障教师工资按时足额发放", .none, "逐步提高"⟩
theorem rule_807c81afc841_12 (e : Evidence) :
    review check_807c81afc841_12 e = .met ↔ fulfilled check_807c81afc841_12 e :=
  met_iff check_807c81afc841_12 e
example : tests check_807c81afc841_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第二十六条（节选）　因工程建设需要拆除、迁移、改动城市排水设施的，应当经市政设施管理行政主管部门批准并组织实施，
并列行为核对
-/
def check_cd6c3d1270a5_26 : Rule := ⟨"因工程建设需要拆除、迁移、改动城市排水设施的，", "经市政设施管理行政主管部门批准", .none, "组织实施"⟩
theorem rule_cd6c3d1270a5_26 (e : Evidence) :
    review check_cd6c3d1270a5_26 e = .met ↔ fulfilled check_cd6c3d1270a5_26 e :=
  met_iff check_cd6c3d1270a5_26 e
example : tests check_cd6c3d1270a5_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第三十条（节选）　因工程建设需要拆除、迁移、改动城市道路照明设施的，应当经市政设施管理行政主管部门批准并组织实施，
并列行为核对
-/
def check_cd6c3d1270a5_30 : Rule := ⟨"因工程建设需要拆除、迁移、改动城市道路照明设施的，", "经市政设施管理行政主管部门批准", .none, "组织实施"⟩
theorem rule_cd6c3d1270a5_30 (e : Evidence) :
    review check_cd6c3d1270a5_30 e = .met ↔ fulfilled check_cd6c3d1270a5_30 e :=
  met_iff check_cd6c3d1270a5_30 e
example : tests check_cd6c3d1270a5_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第七条（节选）　旅游资源普查信息应当作为旅游资源保护、开发和制定旅游产业发展规划的依据，并向社会公布。
并列公开核对
-/
def check_80080adb45c9_7 : Rule := ⟨"旅游资源普查信息", "作为旅游资源保护、开发和制定旅游产业发展规划的依据", .audience "向社会", "公布"⟩
theorem rule_80080adb45c9_7 (e : Evidence) :
    review check_80080adb45c9_7 e = .met ↔ fulfilled check_80080adb45c9_7 e :=
  met_iff check_80080adb45c9_7 e
example : tests check_80080adb45c9_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《汕头市河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f
原文节选
第四条（节选）　市、区（县）人民政府应当加强对河长制工作的组织领导和统筹协调，将河长制工作经费纳入本级财政预算，并建立与河湖治理管护需求相适应的资金投入和保障机制。
并列行为核对
-/
def check_41ed45dc8920_4 : Rule := ⟨"市、区（县）人民政府", "加强对河长制工作的组织领导和统筹协调，将河长制工作经费纳入本级财政预算", .none, "建立与河湖治理管护需求相适应的资金投入和保障机制"⟩
theorem rule_41ed45dc8920_4 (e : Evidence) :
    review check_41ed45dc8920_4 e = .met ↔ fulfilled check_41ed45dc8920_4 e :=
  met_iff check_41ed45dc8920_4 e
example : tests check_41ed45dc8920_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第十一条（节选）　市、区（县）人民政府文化主管部门，应当依法认定潮剧非遗项目代表性传承人，建立传承人档案，并将名单向社会公布。
并列行为核对
-/
def check_9eb90714e863_11 : Rule := ⟨"市、区（县）人民政府文化主管部门，", "依法认定潮剧非遗项目代表性传承人，建立传承人档案", .none, "将名单向社会公布"⟩
theorem rule_9eb90714e863_11 (e : Evidence) :
    review check_9eb90714e863_11 e = .met ↔ fulfilled check_9eb90714e863_11 e :=
  met_iff check_9eb90714e863_11 e
example : tests check_9eb90714e863_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第二十条（节选）　市、区（县）爱卫机构应当公开有效的投诉、举报和建议渠道，及时受理、调查投诉举报事项，及时反馈处理结果，并依法保护投诉人、举报人的相关信息。
并列依据核对
-/
def check_35bcfddca7e8_20 : Rule := ⟨"市、区（县）爱卫机构", "公开有效的投诉、举报和建议渠道，及时受理、调查投诉举报事项，及时反馈处理结果", .legalBasis "依法", "保护投诉人、举报人的相关信息"⟩
theorem rule_35bcfddca7e8_20 (e : Evidence) :
    review check_35bcfddca7e8_20 e = .met ↔ fulfilled check_35bcfddca7e8_20 e :=
  met_iff check_35bcfddca7e8_20 e
example : tests check_35bcfddca7e8_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第十三条（节选）　年度立法计划应当向社会公布，并报送广东省人民代表大会常务委员会工作机构，
并列行为核对
-/
def check_93fd6904b1ab_13 : Rule := ⟨"年度立法计划", "向社会公布", .none, "报送广东省人民代表大会常务委员会工作机构"⟩
theorem rule_93fd6904b1ab_13 (e : Evidence) :
    review check_93fd6904b1ab_13 e = .met ↔ fulfilled check_93fd6904b1ab_13 e :=
  met_iff check_93fd6904b1ab_13 e
example : tests check_93fd6904b1ab_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第十二条（节选）　市、区（县）人民政府所属行政执法监督机构，应当公开、公平、公正地对本级人民政府所属行政执法机关行政执法责任制的执行情况进行年度评议考核，并通过问卷调查、召开座谈会、定期走访等方式征求行政管理相对人的意见，
并列行为核对
-/
def check_b08768e9fe3f_12 : Rule := ⟨"市、区（县）人民政府所属行政执法监督机构，", "公开、公平、公正地对本级人民政府所属行政执法机关行政执法责任制的执行情况进行年度评议考核", .none, "通过问卷调查、召开座谈会、定期走访等方式征求行政管理相对人的意见"⟩
theorem rule_b08768e9fe3f_12 (e : Evidence) :
    review check_b08768e9fe3f_12 e = .met ↔ fulfilled check_b08768e9fe3f_12 e :=
  met_iff check_b08768e9fe3f_12 e
example : tests check_b08768e9fe3f_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第三十五条（节选）　有行政处分权的行政机关接到行政执法监督机构有关行政责任追究的建议后，应当立案调查，依法进行处理并将处理结果抄送行政执法监督机构。
并列行为核对
-/
def check_b08768e9fe3f_35 : Rule := ⟨"有行政处分权的行政机关接到行政执法监督机构有关行政责任追究的建议后，", "立案调查，依法进行处理", .none, "将处理结果抄送行政执法监督机构"⟩
theorem rule_b08768e9fe3f_35 (e : Evidence) :
    review check_b08768e9fe3f_35 e = .met ↔ fulfilled check_b08768e9fe3f_35 e :=
  met_iff check_b08768e9fe3f_35 e
example : tests check_b08768e9fe3f_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第十四条（节选）　青年志愿服务组织开展专业志愿服务活动，必须符合志愿服务的专业性要求，并向所属青年志愿者协会提供相关的专业资质证明文件。
并列行为核对
-/
def check_5c67d4ab7ea2_14 : Rule := ⟨"青年志愿服务组织开展专业志愿服务活动，", "符合志愿服务的专业性要求", .none, "向所属青年志愿者协会提供相关的专业资质证明文件"⟩
theorem rule_5c67d4ab7ea2_14 (e : Evidence) :
    review check_5c67d4ab7ea2_14 e = .met ↔ fulfilled check_5c67d4ab7ea2_14 e :=
  met_iff check_5c67d4ab7ea2_14 e
example : tests check_5c67d4ab7ea2_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
