import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第十九条（节选）　政府投资建设的绿化工程植物栽植完成后，建设单位应当组织相关部门办理完工验收，明确养护期起止时间，并做好建设期间的绿化养护管理工作。
并列行为核对
-/
def check_e36e2f459f74_19 : Rule := ⟨"政府投资建设的绿化工程植物栽植完成后，建设单位", "组织相关部门办理完工验收，明确养护期起止时间", .none, "做好建设期间的绿化养护管理工作"⟩
theorem rule_e36e2f459f74_19 (e : Evidence) :
    review check_e36e2f459f74_19 e = .met ↔ fulfilled check_e36e2f459f74_19 e :=
  met_iff check_e36e2f459f74_19 e
example : tests check_e36e2f459f74_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第十二条（节选）　开办者应当参与农贸市场等级评定，市场监督管理部门对农贸市场进行定级并向社会公布，
并列公开核对
-/
def check_9e8259f8f749_12 : Rule := ⟨"开办者", "参与农贸市场等级评定，市场监督管理部门对农贸市场进行定级", .audience "向社会", "公布"⟩
theorem rule_9e8259f8f749_12 (e : Evidence) :
    review check_9e8259f8f749_12 e = .met ↔ fulfilled check_9e8259f8f749_12 e :=
  met_iff check_9e8259f8f749_12 e
example : tests check_9e8259f8f749_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第十六条（节选）　设立临时性经营场所，应当听取周边居民的意见并向社会公布。
并列公开核对
-/
def check_b837ab368e97_16 : Rule := ⟨"设立临时性经营场所，", "听取周边居民的意见", .audience "向社会", "公布"⟩
theorem rule_b837ab368e97_16 (e : Evidence) :
    review check_b837ab368e97_16 e = .met ↔ fulfilled check_b837ab368e97_16 e :=
  met_iff check_b837ab368e97_16 e
example : tests check_b837ab368e97_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第二十一条（节选）　对已覆盖的渠段，应当根据实际情况将暗渠恢复为明渠，并完善驳岸和沿岸绿地等建设改造。
并列行为核对
-/
def check_47ceeebc13d5_21 : Rule := ⟨"对已覆盖的渠段，", "根据实际情况将暗渠恢复为明渠", .none, "完善驳岸和沿岸绿地等建设改造"⟩
theorem rule_47ceeebc13d5_21 (e : Evidence) :
    review check_47ceeebc13d5_21 e = .met ↔ fulfilled check_47ceeebc13d5_21 e :=
  met_iff check_47ceeebc13d5_21 e
example : tests check_47ceeebc13d5_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第七条（节选）　镇人民政府、街道办事处应当依法做好本行政区域内饮用水水源保护的相关工作，指导村民委员会、居民委员会开展饮用水水源保护和宣传，帮助村民委员会、居民委员会组建和运营用水户协会等用水组织，并加强对协会管理人员的指导和培训。
并列行为核对
-/
def check_6f5d7de4f754_7 : Rule := ⟨"镇人民政府、街道办事处", "依法做好本行政区域内饮用水水源保护的相关工作，指导村民委员会、居民委员会开展饮用水水源保护和宣传，帮助村民委员会、居民委员会组建和运营用水户协会等用水组织", .none, "加强对协会管理人员的指导和培训"⟩
theorem rule_6f5d7de4f754_7 (e : Evidence) :
    review check_6f5d7de4f754_7 e = .met ↔ fulfilled check_6f5d7de4f754_7 e :=
  met_iff check_6f5d7de4f754_7 e
example : tests check_6f5d7de4f754_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
