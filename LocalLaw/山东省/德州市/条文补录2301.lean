import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第二十九条（节选）　市、乐陵市气象主管机构所属的气象台站应当加强气象灾害的监测，及时发布气象灾害预报预警，并向林业主管部门提供雨情、风情、旱情等监测信息。
并列行为核对
-/
def check_44f21b9e8bee_29 : Rule := ⟨"市、乐陵市气象主管机构所属的气象台站", "加强气象灾害的监测，及时发布气象灾害预报预警", .none, "向林业主管部门提供雨情、风情、旱情等监测信息"⟩
theorem rule_44f21b9e8bee_29 (e : Evidence) :
    review check_44f21b9e8bee_29 e = .met ↔ fulfilled check_44f21b9e8bee_29 e :=
  met_iff check_44f21b9e8bee_29 e
example : tests check_44f21b9e8bee_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第三十一条（节选）　基层工会应当依照工会章程组织职工开展健身活动，并按照相关规定予以资助。
并列行为核对
-/
def check_01a8c92a13f5_31 : Rule := ⟨"基层工会", "依照工会章程组织职工开展健身活动", .none, "按照相关规定予以资助"⟩
theorem rule_01a8c92a13f5_31 (e : Evidence) :
    review check_01a8c92a13f5_31 e = .met ↔ fulfilled check_01a8c92a13f5_31 e :=
  met_iff check_01a8c92a13f5_31 e
example : tests check_01a8c92a13f5_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《德州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f
原文节选
第三十二条（节选）　犬只收容场所对收容、救助的犬只应当采取必要的免疫、留检措施，并登记造册。
并列行为核对
-/
def check_8d0b85326c95_32 : Rule := ⟨"犬只收容场所对收容、救助的犬只", "采取必要的免疫、留检措施", .none, "登记造册"⟩
theorem rule_8d0b85326c95_32 (e : Evidence) :
    review check_8d0b85326c95_32 e = .met ↔ fulfilled check_8d0b85326c95_32 e :=
  met_iff check_8d0b85326c95_32 e
example : tests check_8d0b85326c95_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第五十三条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_36473c9b213a_53 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_36473c9b213a_53 (e : Evidence) :
    review check_36473c9b213a_53 e = .met ↔ fulfilled check_36473c9b213a_53 e :=
  met_iff check_36473c9b213a_53 e
example : tests check_36473c9b213a_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第十条（节选）　负有扬尘污染防治监督管理职责的市人民政府工作部门，应当依据各自职责制定扬尘污染防治导则，并向社会公布。
并列公开核对
-/
def check_0470e0d492b7_10 : Rule := ⟨"负有扬尘污染防治监督管理职责的市人民政府工作部门，", "依据各自职责制定扬尘污染防治导则", .audience "向社会", "公布"⟩
theorem rule_0470e0d492b7_10 (e : Evidence) :
    review check_0470e0d492b7_10 e = .met ↔ fulfilled check_0470e0d492b7_10 e :=
  met_iff check_0470e0d492b7_10 e
example : tests check_0470e0d492b7_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第二十二条（节选）　建筑面积超过一定规模的房屋建筑工程施工现场、大型物料堆放场、预拌混凝土和预拌砂浆生产企业，应当按照有关要求安装视频监控和颗粒物在线监测设备，并保证其正常运行和数据实时传输、真实有效。
并列行为核对
-/
def check_0470e0d492b7_22 : Rule := ⟨"建筑面积超过一定规模的房屋建筑工程施工现场、大型物料堆放场、预拌混凝土和预拌砂浆生产企业，", "按照有关要求安装视频监控和颗粒物在线监测设备", .none, "保证其正常运行和数据实时传输、真实有效"⟩
theorem rule_0470e0d492b7_22 (e : Evidence) :
    review check_0470e0d492b7_22 e = .met ↔ fulfilled check_0470e0d492b7_22 e :=
  met_iff check_0470e0d492b7_22 e
example : tests check_0470e0d492b7_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
