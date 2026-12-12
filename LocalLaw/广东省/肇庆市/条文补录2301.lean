import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第九条（节选）　养老服务设施应当设置在通行便利、通风采光良好、相对独立且便于老年人使用的位置，远离污染源、噪声源、危险品生产储运等设施，并符合无障碍设施工程建设标准和管理规定。
并列行为核对
-/
def check_f491f052fffd_9 : Rule := ⟨"养老服务设施", "设置在通行便利、通风采光良好、相对独立且便于老年人使用的位置，远离污染源、噪声源、危险品生产储运等设施", .none, "符合无障碍设施工程建设标准和管理规定"⟩
theorem rule_f491f052fffd_9 (e : Evidence) :
    review check_f491f052fffd_9 e = .met ↔ fulfilled check_f491f052fffd_9 e :=
  met_iff check_f491f052fffd_9 e
example : tests check_f491f052fffd_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第四十三条（节选）　市、县（市、区）人民政府民政、市场监督管理、卫生健康、住房和城乡建设、应急管理、金融监管、消防救援等部门应当落实跨部门的联合监督管理和联合执法机制，制定并公布养老服务监管责任清单，
并列行为核对
-/
def check_f491f052fffd_43 : Rule := ⟨"市、县（市、区）人民政府民政、市场监督管理、卫生健康、住房和城乡建设、应急管理、金融监管、消防救援等部门", "落实跨部门的联合监督管理和联合执法机制，制定", .none, "公布养老服务监管责任清单"⟩
theorem rule_f491f052fffd_43 (e : Evidence) :
    review check_f491f052fffd_43 e = .met ↔ fulfilled check_f491f052fffd_43 e :=
  met_iff check_f491f052fffd_43 e
example : tests check_f491f052fffd_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第四十七条（节选）　市、县（市、区）民政部门应当对辖区内机构、组织和个人开展的养老服务进行监督管理，并建立养老服务组织监管信息公开制度，
并列行为核对
-/
def check_f491f052fffd_47 : Rule := ⟨"市、县（市、区）民政部门", "对辖区内机构、组织和个人开展的养老服务进行监督管理", .none, "建立养老服务组织监管信息公开制度"⟩
theorem rule_f491f052fffd_47 (e : Evidence) :
    review check_f491f052fffd_47 e = .met ↔ fulfilled check_f491f052fffd_47 e :=
  met_iff check_f491f052fffd_47 e
example : tests check_f491f052fffd_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第二十六条（节选）　向市人民代表大会提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供征求意见资料及其他必要的参阅资料。
并列行为核对
-/
def check_b2c79f8cedf7_26 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供征求意见资料及其他必要的参阅资料"⟩
theorem rule_b2c79f8cedf7_26 (e : Evidence) :
    review check_b2c79f8cedf7_26 e = .met ↔ fulfilled check_b2c79f8cedf7_26 e :=
  met_iff check_b2c79f8cedf7_26 e
example : tests check_b2c79f8cedf7_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第三十九条（节选）　向常务委员会提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_b2c79f8cedf7_39 : Rule := ⟨"向常务委员会提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_b2c79f8cedf7_39 (e : Evidence) :
    review check_b2c79f8cedf7_39 e = .met ↔ fulfilled check_b2c79f8cedf7_39 e :=
  met_iff check_b2c79f8cedf7_39 e
example : tests check_b2c79f8cedf7_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第十三条（节选）　县（市、区）人民政府市容环境卫生行政主管部门应当将市容和环境卫生责任区的具体范围和责任书面告知责任人，与责任人签订市容和环境卫生管理责任书，并将责任人、责任要求、监督电话等内容在责任区范围显著位置张贴公示。
并列行为核对
-/
def check_6d9a4a2ff15a_13 : Rule := ⟨"县（市、区）人民政府市容环境卫生行政主管部门", "将市容和环境卫生责任区的具体范围和责任书面告知责任人，与责任人签订市容和环境卫生管理责任书", .none, "将责任人、责任要求、监督电话等内容在责任区范围显著位置张贴公示"⟩
theorem rule_6d9a4a2ff15a_13 (e : Evidence) :
    review check_6d9a4a2ff15a_13 e = .met ↔ fulfilled check_6d9a4a2ff15a_13 e :=
  met_iff check_6d9a4a2ff15a_13 e
example : tests check_6d9a4a2ff15a_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第三十条（节选）　在临时疏导区（点）经营的流动商贩应当按照划定的地点、时段等规范经营，并保持环境卫生整洁。
并列行为核对
-/
def check_6d9a4a2ff15a_30 : Rule := ⟨"在临时疏导区（点）经营的流动商贩", "按照划定的地点、时段等规范经营", .none, "保持环境卫生整洁"⟩
theorem rule_6d9a4a2ff15a_30 (e : Evidence) :
    review check_6d9a4a2ff15a_30 e = .met ↔ fulfilled check_6d9a4a2ff15a_30 e :=
  met_iff check_6d9a4a2ff15a_30 e
example : tests check_6d9a4a2ff15a_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第三十六条（节选）　收购废旧物品的经营者应当保持收购场所整洁，对收购的废旧物品分类整齐堆放，防止废旧物品向外散落，并采取围挡、遮盖等有效措施，
并列行为核对
-/
def check_6d9a4a2ff15a_36 : Rule := ⟨"收购废旧物品的经营者", "保持收购场所整洁，对收购的废旧物品分类整齐堆放，防止废旧物品向外散落", .none, "采取围挡、遮盖等有效措施"⟩
theorem rule_6d9a4a2ff15a_36 (e : Evidence) :
    review check_6d9a4a2ff15a_36 e = .met ↔ fulfilled check_6d9a4a2ff15a_36 e :=
  met_iff check_6d9a4a2ff15a_36 e
example : tests check_6d9a4a2ff15a_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第十六条（节选）　开采端砚石资源应当依法计提矿山环境治理恢复基金，并做好环境保护、水土保持、安全防护等工作，
并列行为核对
-/
def check_a743344a668c_16 : Rule := ⟨"开采端砚石资源", "依法计提矿山环境治理恢复基金", .none, "做好环境保护、水土保持、安全防护等工作"⟩
theorem rule_a743344a668c_16 (e : Evidence) :
    review check_a743344a668c_16 e = .met ↔ fulfilled check_a743344a668c_16 e :=
  met_iff check_a743344a668c_16 e
example : tests check_a743344a668c_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
