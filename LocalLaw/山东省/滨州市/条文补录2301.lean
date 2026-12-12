import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第十七条（节选）　中小学校、校外配餐机构、校外托管机构应当按照法律、法规的有关规定采购食品和原料，建立食品安全追溯体系，如实、准确、完整记录并保存食品进货查验、食品销售等信息。
并列行为核对
-/
def check_04e56690c44c_17 : Rule := ⟨"中小学校、校外配餐机构、校外托管机构", "按照法律、法规的有关规定采购食品和原料，建立食品安全追溯体系，如实、准确、完整记录", .none, "保存食品进货查验、食品销售等信息"⟩
theorem rule_04e56690c44c_17 (e : Evidence) :
    review check_04e56690c44c_17 e = .met ↔ fulfilled check_04e56690c44c_17 e :=
  met_iff check_04e56690c44c_17 e
example : tests check_04e56690c44c_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第二十四条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见。
并列行为核对
-/
def check_de3dc0281809_24 : Rule := ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", "予以说明", .none, "提出处理意见"⟩
theorem rule_de3dc0281809_24 (e : Evidence) :
    review check_de3dc0281809_24 e = .met ↔ fulfilled check_de3dc0281809_24 e :=
  met_iff check_de3dc0281809_24 e
example : tests check_de3dc0281809_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第二十三条（节选）　城区道路施工现场，应当规范设置围挡设施、安全警示标志和公告牌等，并保持周边环境卫生。
并列行为核对
-/
def check_ab4a4b09ee0a_23 : Rule := ⟨"城区道路施工现场，", "规范设置围挡设施、安全警示标志和公告牌等", .none, "保持周边环境卫生"⟩
theorem rule_ab4a4b09ee0a_23 (e : Evidence) :
    review check_ab4a4b09ee0a_23 e = .met ↔ fulfilled check_ab4a4b09ee0a_23 e :=
  met_iff check_ab4a4b09ee0a_23 e
example : tests check_ab4a4b09ee0a_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第十二条（节选）　市、县（市、区）人民政府应当根据本地景观风貌特点编制城市景观风貌保护重点地区名录，向同级人民代表大会常务委员会备案，并向社会公布。
并列公开核对
-/
def check_6b1adc7dcc75_12 : Rule := ⟨"市、县（市、区）人民政府", "根据本地景观风貌特点编制城市景观风貌保护重点地区名录，向同级人民代表大会常务委员会备案", .audience "向社会", "公布"⟩
theorem rule_6b1adc7dcc75_12 (e : Evidence) :
    review check_6b1adc7dcc75_12 e = .met ↔ fulfilled check_6b1adc7dcc75_12 e :=
  met_iff check_6b1adc7dcc75_12 e
example : tests check_6b1adc7dcc75_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第十五条（节选）　重点地区城市设计的主要景观风貌控制要求应当纳入控制性详细规划，并落实到控制性详细规划的相关指标中。
并列行为核对
-/
def check_6b1adc7dcc75_15 : Rule := ⟨"重点地区城市设计的主要景观风貌控制要求", "纳入控制性详细规划", .none, "落实到控制性详细规划的相关指标中"⟩
theorem rule_6b1adc7dcc75_15 (e : Evidence) :
    review check_6b1adc7dcc75_15 e = .met ↔ fulfilled check_6b1adc7dcc75_15 e :=
  met_iff check_6b1adc7dcc75_15 e
example : tests check_6b1adc7dcc75_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第二十条（节选）　城镇照明设施应当依据城镇照明专项规划设置，并符合城镇容貌标准和环境保护要求，
并列行为核对
-/
def check_2db1b8a357d7_20 : Rule := ⟨"城镇照明设施", "依据城镇照明专项规划设置", .none, "符合城镇容貌标准和环境保护要求"⟩
theorem rule_2db1b8a357d7_20 (e : Evidence) :
    review check_2db1b8a357d7_20 e = .met ↔ fulfilled check_2db1b8a357d7_20 e :=
  met_iff check_2db1b8a357d7_20 e
example : tests check_2db1b8a357d7_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第二十五条（节选）　再生资源回收企业和个体经营者，应当保持经营场所整洁，并采取围挡、遮盖等措施。
并列行为核对
-/
def check_2db1b8a357d7_25 : Rule := ⟨"再生资源回收企业和个体经营者，", "保持经营场所整洁", .none, "采取围挡、遮盖等措施"⟩
theorem rule_2db1b8a357d7_25 (e : Evidence) :
    review check_2db1b8a357d7_25 e = .met ↔ fulfilled check_2db1b8a357d7_25 e :=
  met_iff check_2db1b8a357d7_25 e
example : tests check_2db1b8a357d7_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第九条（节选）　建设海洋牧场应当依法取得海域使用权，并依法进行环境影响评价。
并列依据核对
-/
def check_32e6baa2528e_9 : Rule := ⟨"建设海洋牧场", "依法取得海域使用权", .legalBasis "依法", "进行环境影响评价"⟩
theorem rule_32e6baa2528e_9 (e : Evidence) :
    review check_32e6baa2528e_9 e = .met ↔ fulfilled check_32e6baa2528e_9 e :=
  met_iff check_32e6baa2528e_9 e
example : tests check_32e6baa2528e_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
