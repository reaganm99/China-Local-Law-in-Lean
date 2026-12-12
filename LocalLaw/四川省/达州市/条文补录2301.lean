import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第二十条（节选）　起草地方性法规草案应当加强调查研究，广泛听取有关机关、组织、市人民代表大会代表等各方面意见，形成需要立法规范的事项清单，并按照有关规定，
并列行为核对
-/
def check_3ff67212623f_20 : Rule := ⟨"起草地方性法规草案", "加强调查研究，广泛听取有关机关、组织、市人民代表大会代表等各方面意见，形成需要立法规范的事项清单", .none, "按照有关规定"⟩
theorem rule_3ff67212623f_20 (e : Evidence) :
    review check_3ff67212623f_20 e = .met ↔ fulfilled check_3ff67212623f_20 e :=
  met_iff check_3ff67212623f_20 e
example : tests check_3ff67212623f_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第二十二条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供论证情况、听证情况等必要的参阅材料。
并列行为核对
-/
def check_3ff67212623f_22 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供论证情况、听证情况等必要的参阅材料"⟩
theorem rule_3ff67212623f_22 (e : Evidence) :
    review check_3ff67212623f_22 e = .met ↔ fulfilled check_3ff67212623f_22 e :=
  met_iff check_3ff67212623f_22 e
example : tests check_3ff67212623f_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第三十一条（节选）　市、县级人民政府文化主管部门应当挖掘传统的民俗文化，鼓励村民开展传统民俗文化活动，并保护与之相关的空间场所和物质载体。
并列行为核对
-/
def check_d2db3588535e_31 : Rule := ⟨"市、县级人民政府文化主管部门", "挖掘传统的民俗文化，鼓励村民开展传统民俗文化活动", .none, "保护与之相关的空间场所和物质载体"⟩
theorem rule_d2db3588535e_31 (e : Evidence) :
    review check_d2db3588535e_31 e = .met ↔ fulfilled check_d2db3588535e_31 e :=
  met_iff check_d2db3588535e_31 e
example : tests check_d2db3588535e_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第八条（节选）　因城市发展和城市功能需要，确需调整城市公共汽车客运发展规划及线网规划的，市、县级人民政府交通运输主管部门应当征求社会各方面的意见，并报本级人民政府批准。
并列行为核对
-/
def check_a1349aab887a_8 : Rule := ⟨"因城市发展和城市功能需要，确需调整城市公共汽车客运发展规划及线网规划的，市、县级人民政府交通运输主管部门", "征求社会各方面的意见", .none, "报本级人民政府批准"⟩
theorem rule_a1349aab887a_8 (e : Evidence) :
    review check_a1349aab887a_8 e = .met ↔ fulfilled check_a1349aab887a_8 e :=
  met_iff check_a1349aab887a_8 e
example : tests check_a1349aab887a_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第三十八条（节选）　城市公共汽车因故不能继续运行时，驾驶员、乘务员应当向乘客说明原因，并安排免费改乘同线路同方向的城市公共汽车。
并列行为核对
-/
def check_a1349aab887a_38 : Rule := ⟨"城市公共汽车因故不能继续运行时，驾驶员、乘务员", "向乘客说明原因", .none, "安排免费改乘同线路同方向的城市公共汽车"⟩
theorem rule_a1349aab887a_38 (e : Evidence) :
    review check_a1349aab887a_38 e = .met ↔ fulfilled check_a1349aab887a_38 e :=
  met_iff check_a1349aab887a_38 e
example : tests check_a1349aab887a_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第八条（节选）　市、县级人民政府市容环境卫生主管部门应当会同自然资源和规划、住房和城乡建设等有关部门，组织编制户外广告、垃圾消纳等市容和环境卫生专项规划，报同级人民政府批准并公布实施。
并列行为核对
-/
def check_efa1d446a626_8 : Rule := ⟨"市、县级人民政府市容环境卫生主管部门", "会同自然资源和规划、住房和城乡建设等有关部门，组织编制户外广告、垃圾消纳等市容和环境卫生专项规划，报同级人民政府批准", .none, "公布实施"⟩
theorem rule_efa1d446a626_8 (e : Evidence) :
    review check_efa1d446a626_8 e = .met ↔ fulfilled check_efa1d446a626_8 e :=
  met_iff check_efa1d446a626_8 e
example : tests check_efa1d446a626_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第十五条（节选）　临街建（构）筑物外立面安装烟道、空调外机、排风扇、防护栏（网）、雨棚、遮阳帐篷等各类附属设施应当规范设置，并保持安全、整洁。
并列行为核对
-/
def check_efa1d446a626_15 : Rule := ⟨"临街建（构）筑物外立面安装烟道、空调外机、排风扇、防护栏（网）、雨棚、遮阳帐篷等各类附属设施", "规范设置", .none, "保持安全、整洁"⟩
theorem rule_efa1d446a626_15 (e : Evidence) :
    review check_efa1d446a626_15 e = .met ↔ fulfilled check_efa1d446a626_15 e :=
  met_iff check_efa1d446a626_15 e
example : tests check_efa1d446a626_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第三十条（节选）　大型户外广告设置应当经市容环境卫生主管部门批准，并符合户外广告规划和设置技术规范。
并列行为核对
-/
def check_efa1d446a626_30 : Rule := ⟨"大型户外广告设置", "经市容环境卫生主管部门批准", .none, "符合户外广告规划和设置技术规范"⟩
theorem rule_efa1d446a626_30 (e : Evidence) :
    review check_efa1d446a626_30 e = .met ↔ fulfilled check_efa1d446a626_30 e :=
  met_iff check_efa1d446a626_30 e
example : tests check_efa1d446a626_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第三十三条（节选）　物业服务企业应当根据需要在物业管理区域设置公共信息栏，并负责日常维护管理。
并列行为核对
-/
def check_efa1d446a626_33 : Rule := ⟨"物业服务企业", "根据需要在物业管理区域设置公共信息栏", .none, "负责日常维护管理"⟩
theorem rule_efa1d446a626_33 (e : Evidence) :
    review check_efa1d446a626_33 e = .met ↔ fulfilled check_efa1d446a626_33 e :=
  met_iff check_efa1d446a626_33 e
example : tests check_efa1d446a626_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第三十四条（节选）　各类照明应当符合城市容貌标准和环保、节能要求，并按照规定控制外溢光、杂散光，
并列行为核对
-/
def check_efa1d446a626_34 : Rule := ⟨"各类照明", "符合城市容貌标准和环保、节能要求", .none, "按照规定控制外溢光、杂散光"⟩
theorem rule_efa1d446a626_34 (e : Evidence) :
    review check_efa1d446a626_34 e = .met ↔ fulfilled check_efa1d446a626_34 e :=
  met_iff check_efa1d446a626_34 e
example : tests check_efa1d446a626_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《达州市莲花湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
原文节选
第二十五条（节选）　核心保护区内应当科学确定、严格控制船舶数量，并对船舶实施登记管理。
并列行为核对
-/
def check_720f7a871de1_25 : Rule := ⟨"核心保护区内", "科学确定、严格控制船舶数量", .none, "对船舶实施登记管理"⟩
theorem rule_720f7a871de1_25 (e : Evidence) :
    review check_720f7a871de1_25 e = .met ↔ fulfilled check_720f7a871de1_25 e :=
  met_iff check_720f7a871de1_25 e
example : tests check_720f7a871de1_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
