import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第七条（节选）　发展改革主管部门应当会同有关部门依托公共信用信息平台，建立健全对企业信用奖惩的跟踪、监测、统计、评估机制，及时督促检查企业信用信息记录、归集、共享和信用奖惩措施落实情况并报告本级人民政府。
并列行为核对
-/
def check_80f3ed62bca2_7 : Rule := ⟨"发展改革主管部门", "会同有关部门依托公共信用信息平台，建立健全对企业信用奖惩的跟踪、监测、统计、评估机制，及时督促检查企业信用信息记录、归集、共享和信用奖惩措施落实情况", .none, "报告本级人民政府"⟩
theorem rule_80f3ed62bca2_7 (e : Evidence) :
    review check_80f3ed62bca2_7 e = .met ↔ fulfilled check_80f3ed62bca2_7 e :=
  met_iff check_80f3ed62bca2_7 e
example : tests check_80f3ed62bca2_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第二十四条（节选）　向市人民代表大会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_689b32c685c6_24 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_689b32c685c6_24 (e : Evidence) :
    review check_689b32c685c6_24 e = .met ↔ fulfilled check_689b32c685c6_24 e :=
  met_iff check_689b32c685c6_24 e
example : tests check_689b32c685c6_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第九条（节选）　市、县级城市管理行政主管部门和有关部门应当根据本部门管理职责制定城市管理清单，明确管理主体、管理责任、管理要求、管理流程、监督方式，并向社会公布。
并列公开核对
-/
def check_a24f30ef88c4_9 : Rule := ⟨"市、县级城市管理行政主管部门和有关部门", "根据本部门管理职责制定城市管理清单，明确管理主体、管理责任、管理要求、管理流程、监督方式", .audience "向社会", "公布"⟩
theorem rule_a24f30ef88c4_9 (e : Evidence) :
    review check_a24f30ef88c4_9 e = .met ↔ fulfilled check_a24f30ef88c4_9 e :=
  met_iff check_a24f30ef88c4_9 e
example : tests check_a24f30ef88c4_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《汕尾市海砂资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
原文节选
第十三条（节选）　市、沿海县级人民政府应当保障公众亲近海洋需求，规划沙滩浴场、海滨公园等公共利用区域，配套建设公共服务设施，并向公众开放，
并列行为核对
-/
def check_6e496d53be81_13 : Rule := ⟨"市、沿海县级人民政府", "保障公众亲近海洋需求，规划沙滩浴场、海滨公园等公共利用区域，配套建设公共服务设施", .none, "向公众开放"⟩
theorem rule_6e496d53be81_13 (e : Evidence) :
    review check_6e496d53be81_13 e = .met ↔ fulfilled check_6e496d53be81_13 e :=
  met_iff check_6e496d53be81_13 e
example : tests check_6e496d53be81_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《汕尾市电力设施保护和供用电秩序保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b
原文节选
第三十三条（节选）　供电企业应当建立完善的报修服务制度，公开报修电话并保持电话畅通，
并列行为核对
-/
def check_0a0db946e73b_33 : Rule := ⟨"供电企业", "建立完善的报修服务制度，公开报修电话", .none, "保持电话畅通"⟩
theorem rule_0a0db946e73b_33 (e : Evidence) :
    review check_0a0db946e73b_33 e = .met ↔ fulfilled check_0a0db946e73b_33 e :=
  met_iff check_0a0db946e73b_33 e
example : tests check_0a0db946e73b_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
