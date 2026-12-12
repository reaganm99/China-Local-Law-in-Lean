import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第十七条（节选）　市、县（市、区）人民政府有关部门应当推进实施村内道路硬化工程，配套建设排水、排污沟渠，并做好道路两侧的路肩铺装。
并列行为核对
-/
def check_1b4b68a579c9_17 : Rule := ⟨"市、县（市、区）人民政府有关部门", "推进实施村内道路硬化工程，配套建设排水、排污沟渠", .none, "做好道路两侧的路肩铺装"⟩
theorem rule_1b4b68a579c9_17 (e : Evidence) :
    review check_1b4b68a579c9_17 e = .met ↔ fulfilled check_1b4b68a579c9_17 e :=
  met_iff check_1b4b68a579c9_17 e
example : tests check_1b4b68a579c9_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第二十五条（节选）　县（市、区）人民政府有关部门、乡（镇）人民政府、街道办事处应当依据国土空间规划，按照科学选址、合理设计、因地制宜的原则，在中心村、农村社区综合服务中心、文化活动中心、学校、集贸市场、乡村旅游景点等人口集中区域新建、改建和配套建设公共厕所，并建立管护机制。
并列行为核对
-/
def check_1b4b68a579c9_25 : Rule := ⟨"县（市、区）人民政府有关部门、乡（镇）人民政府、街道办事处", "依据国土空间规划，按照科学选址、合理设计、因地制宜的原则，在中心村、农村社区综合服务中心、文化活动中心、学校、集贸市场、乡村旅游景点等人口集中区域新建、改建和配套建设公共厕所", .none, "建立管护机制"⟩
theorem rule_1b4b68a579c9_25 (e : Evidence) :
    review check_1b4b68a579c9_25 e = .met ↔ fulfilled check_1b4b68a579c9_25 e :=
  met_iff check_1b4b68a579c9_25 e
example : tests check_1b4b68a579c9_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第八条（节选）　城市供水工程的设计、施工、监理，建设单位应当依法委托具有相应资质的单位承担，并遵守有关技术标准和规范。
并列行为核对
-/
def check_7c72b167ed04_8 : Rule := ⟨"城市供水工程的设计、施工、监理，建设单位", "依法委托具有相应资质的单位承担", .none, "遵守有关技术标准和规范"⟩
theorem rule_7c72b167ed04_8 (e : Evidence) :
    review check_7c72b167ed04_8 e = .met ↔ fulfilled check_7c72b167ed04_8 e :=
  met_iff check_7c72b167ed04_8 e
example : tests check_7c72b167ed04_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第二十二条（节选）　实行排污许可管理的企业事业单位和其他生产经营者，应当按照国家有关规定和监测规范，对所排放的水污染物自行监测，并保存原始监测记录。
并列行为核对
-/
def check_d69535dbb2d1_22 : Rule := ⟨"实行排污许可管理的企业事业单位和其他生产经营者，", "按照国家有关规定和监测规范，对所排放的水污染物自行监测", .none, "保存原始监测记录"⟩
theorem rule_d69535dbb2d1_22 (e : Evidence) :
    review check_d69535dbb2d1_22 e = .met ↔ fulfilled check_d69535dbb2d1_22 e :=
  met_iff check_d69535dbb2d1_22 e
example : tests check_d69535dbb2d1_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
