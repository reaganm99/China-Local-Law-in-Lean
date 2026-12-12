import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第十四条（节选）　因公共利益需要征收中小学校、幼儿园的，应当先安置后征收，按照布局专项规划要求优先就地、就近安置，明确新校选址、建设规模、建设主体、建设周期、回迁时间，并妥善安置学生就近就学后进行征收，
并列行为核对
-/
def check_7629b2acbbe3_14 : Rule := ⟨"因公共利益需要征收中小学校、幼儿园的，", "先安置后征收，按照布局专项规划要求优先就地、就近安置，明确新校选址、建设规模、建设主体、建设周期、回迁时间", .none, "妥善安置学生就近就学后进行征收"⟩
theorem rule_7629b2acbbe3_14 (e : Evidence) :
    review check_7629b2acbbe3_14 e = .met ↔ fulfilled check_7629b2acbbe3_14 e :=
  met_iff check_7629b2acbbe3_14 e
example : tests check_7629b2acbbe3_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第二十一条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_b974e8d83f89_21 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_b974e8d83f89_21 (e : Evidence) :
    review check_b974e8d83f89_21 e = .met ↔ fulfilled check_b974e8d83f89_21 e :=
  met_iff check_b974e8d83f89_21 e
example : tests check_b974e8d83f89_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第二十四条（节选）　县级人民政府有关主管部门、乡镇人民政府应当按照科学选址、合理设计、因地制宜的原则，在中心村、农村社区综合服务中心、文化活动中心、学校、集贸市场、乡村旅游景点等人口集中区域新建、改建公共厕所，并建立健全日常管护机制。
并列行为核对
-/
def check_3599a8bb4526_24 : Rule := ⟨"县级人民政府有关主管部门、乡镇人民政府", "按照科学选址、合理设计、因地制宜的原则，在中心村、农村社区综合服务中心、文化活动中心、学校、集贸市场、乡村旅游景点等人口集中区域新建、改建公共厕所", .none, "建立健全日常管护机制"⟩
theorem rule_3599a8bb4526_24 (e : Evidence) :
    review check_3599a8bb4526_24 e = .met ↔ fulfilled check_3599a8bb4526_24 e :=
  met_iff check_3599a8bb4526_24 e
example : tests check_3599a8bb4526_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第十五条（节选）　被督导检查对象应当按照要求及时整改，并在规定时限内报告整改情况。
并列行为核对
-/
def check_76674ea6bbe2_15 : Rule := ⟨"被督导检查对象", "按照要求及时整改", .none, "在规定时限内报告整改情况"⟩
theorem rule_76674ea6bbe2_15 (e : Evidence) :
    review check_76674ea6bbe2_15 e = .met ↔ fulfilled check_76674ea6bbe2_15 e :=
  met_iff check_76674ea6bbe2_15 e
example : tests check_76674ea6bbe2_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第七条（节选）　广播、电视、报刊和网络媒体应当加强对扬尘污染防治的公益宣传，并对扬尘污染违法行为进行舆论监督。
并列行为核对
-/
def check_87d2ab12bcb9_7 : Rule := ⟨"广播、电视、报刊和网络媒体", "加强对扬尘污染防治的公益宣传", .none, "对扬尘污染违法行为进行舆论监督"⟩
theorem rule_87d2ab12bcb9_7 (e : Evidence) :
    review check_87d2ab12bcb9_7 e = .met ↔ fulfilled check_87d2ab12bcb9_7 e :=
  met_iff check_87d2ab12bcb9_7 e
example : tests check_87d2ab12bcb9_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第二十条（节选）　运输煤炭、垃圾、渣土、砂石、土方、水泥、混凝土、砂浆等易产生扬尘污染物料的车辆，应当安装定位装置、密闭运输，按照规定的路线、时间行驶，并在规定的场地倾倒，
并列行为核对
-/
def check_87d2ab12bcb9_20 : Rule := ⟨"运输煤炭、垃圾、渣土、砂石、土方、水泥、混凝土、砂浆等易产生扬尘污染物料的车辆，", "安装定位装置、密闭运输，按照规定的路线、时间行驶", .none, "在规定的场地倾倒"⟩
theorem rule_87d2ab12bcb9_20 (e : Evidence) :
    review check_87d2ab12bcb9_20 e = .met ↔ fulfilled check_87d2ab12bcb9_20 e :=
  met_iff check_87d2ab12bcb9_20 e
example : tests check_87d2ab12bcb9_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第二十五条（节选）　生产水泥、钢铁、玻璃、不锈钢抛光等易产生粉尘的工业生产企业，应当配套建设粉尘污染处理设施，并鼓励采用先进的清洁生产工艺，
并列行为核对
-/
def check_87d2ab12bcb9_25 : Rule := ⟨"生产水泥、钢铁、玻璃、不锈钢抛光等易产生粉尘的工业生产企业，", "配套建设粉尘污染处理设施", .none, "鼓励采用先进的清洁生产工艺"⟩
theorem rule_87d2ab12bcb9_25 (e : Evidence) :
    review check_87d2ab12bcb9_25 e = .met ↔ fulfilled check_87d2ab12bcb9_25 e :=
  met_iff check_87d2ab12bcb9_25 e
example : tests check_87d2ab12bcb9_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第二十七条（节选）　市、县（区）人民政府应当对本行政区域内汀江流域水体进行排查，发现黑臭水体向社会公布，并组织住房和城乡建设、生态环境、发展和改革、水行政、农业农村、城市管理等部门按照职责分工，
并列行为核对
-/
def check_e2176cbef33e_27 : Rule := ⟨"市、县（区）人民政府", "对本行政区域内汀江流域水体进行排查，发现黑臭水体向社会公布", .none, "组织住房和城乡建设、生态环境、发展和改革、水行政、农业农村、城市管理等部门按照职责分工"⟩
theorem rule_e2176cbef33e_27 (e : Evidence) :
    review check_e2176cbef33e_27 e = .met ↔ fulfilled check_e2176cbef33e_27 e :=
  met_iff check_e2176cbef33e_27 e
example : tests check_e2176cbef33e_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第三十一条（节选）　市、县（区）人民政府应当因地制宜采取消除地质灾害隐患、土地复垦、恢复植被、防治污染等措施，加快汀江流域历史遗留矿山生态环境修复工作，并加强对在建和运行中矿山的监督管理，
并列行为核对
-/
def check_e2176cbef33e_31 : Rule := ⟨"市、县（区）人民政府", "因地制宜采取消除地质灾害隐患、土地复垦、恢复植被、防治污染等措施，加快汀江流域历史遗留矿山生态环境修复工作", .none, "加强对在建和运行中矿山的监督管理"⟩
theorem rule_e2176cbef33e_31 (e : Evidence) :
    review check_e2176cbef33e_31 e = .met ↔ fulfilled check_e2176cbef33e_31 e :=
  met_iff check_e2176cbef33e_31 e
example : tests check_e2176cbef33e_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第三十八条（节选）　历史城区应当使用绿色环保公共客运汽车，并推广使用绿色环保水上游船。
并列行为核对
-/
def check_2a2e8e301f15_38 : Rule := ⟨"历史城区", "使用绿色环保公共客运汽车", .none, "推广使用绿色环保水上游船"⟩
theorem rule_2a2e8e301f15_38 (e : Evidence) :
    review check_2a2e8e301f15_38 e = .met ↔ fulfilled check_2a2e8e301f15_38 e :=
  met_iff check_2a2e8e301f15_38 e
example : tests check_2a2e8e301f15_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第六条（节选）　水土流失区生态文明建设是全社会的共同责任，应当充分发挥社会组织、公众和市场的作用，建立公众参与制度，鼓励和引导公民、法人和其他组织积极参与水土流失区生态文明建设，并保障其享有知情权、参与权和监督权。
并列行为核对
-/
def check_02ca895d971c_6 : Rule := ⟨"水土流失区生态文明建设是全社会的共同责任，", "充分发挥社会组织、公众和市场的作用，建立公众参与制度，鼓励和引导公民、法人和其他组织积极参与水土流失区生态文明建设", .none, "保障其享有知情权、参与权和监督权"⟩
theorem rule_02ca895d971c_6 (e : Evidence) :
    review check_02ca895d971c_6 e = .met ↔ fulfilled check_02ca895d971c_6 e :=
  met_iff check_02ca895d971c_6 e
example : tests check_02ca895d971c_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第四十条（节选）　受理投诉、举报的主管部门应当实行首问责任制，及时依法处理，并在规定期限内将处理结果告知投诉举报人。
并列行为核对
-/
def check_02ca895d971c_40 : Rule := ⟨"受理投诉、举报的主管部门", "实行首问责任制，及时依法处理", .none, "在规定期限内将处理结果告知投诉举报人"⟩
theorem rule_02ca895d971c_40 (e : Evidence) :
    review check_02ca895d971c_40 e = .met ↔ fulfilled check_02ca895d971c_40 e :=
  met_iff check_02ca895d971c_40 e
example : tests check_02ca895d971c_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
