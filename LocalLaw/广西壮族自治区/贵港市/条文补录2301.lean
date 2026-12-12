import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第十二条（节选）　市、县（市、区）人民政府应当按照管辖范围划定城市市容和环境卫生责任区，确定责任人，并向社会公布。
并列公开核对
-/
def check_cb7414ef6d48_12 : Rule := ⟨"市、县（市、区）人民政府", "按照管辖范围划定城市市容和环境卫生责任区，确定责任人", .audience "向社会", "公布"⟩
theorem rule_cb7414ef6d48_12 (e : Evidence) :
    review check_cb7414ef6d48_12 e = .met ↔ fulfilled check_cb7414ef6d48_12 e :=
  met_iff check_cb7414ef6d48_12 e
example : tests check_cb7414ef6d48_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第十条（节选）　大型户外广告设置应当由具备相应资质的单位进行设计、施工，组织竣工验收，并做好竣工验收资料的收集和保存。
并列行为核对
-/
def check_25818a237a10_10 : Rule := ⟨"大型户外广告设置", "由具备相应资质的单位进行设计、施工，组织竣工验收", .none, "做好竣工验收资料的收集和保存"⟩
theorem rule_25818a237a10_10 (e : Evidence) :
    review check_25818a237a10_10 e = .met ↔ fulfilled check_25818a237a10_10 e :=
  met_iff check_25818a237a10_10 e
example : tests check_25818a237a10_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第二十六条（节选）　在鹏山保护范围内新建、改建、扩建的各种旅游建设项目和旅游设施以及民用建房，应当体现地方特色，并依法办理相关手续。
并列依据核对
-/
def check_9010004980d3_26 : Rule := ⟨"在鹏山保护范围内新建、改建、扩建的各种旅游建设项目和旅游设施以及民用建房，", "体现地方特色", .legalBasis "依法", "办理相关手续"⟩
theorem rule_9010004980d3_26 (e : Evidence) :
    review check_9010004980d3_26 e = .met ↔ fulfilled check_9010004980d3_26 e :=
  met_iff check_9010004980d3_26 e
example : tests check_9010004980d3_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
