import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《林芝市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8e130b17756
原文节选
第四十六条（节选）　常务委员会会议通过的地方性法规、决议、决定、人事任免事项等，应当以国家通用语言文字在《林芝报》、林芝电视台、林芝发布、林芝市人大代表之家微信公众号等媒体上公布，并在常务委员会公报上刊登。
并列行为核对
-/
def check_31051b4ec6b7_46 : Rule := ⟨"常务委员会会议通过的地方性法规、决议、决定、人事任免事项等，", "以国家通用语言文字在《林芝报》、林芝电视台、林芝发布、林芝市人大代表之家微信公众号等媒体上公布", .none, "在常务委员会公报上刊登"⟩
theorem rule_31051b4ec6b7_46 (e : Evidence) :
    review check_31051b4ec6b7_46 e = .met ↔ fulfilled check_31051b4ec6b7_46 e :=
  met_iff check_31051b4ec6b7_46 e
example : tests check_31051b4ec6b7_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第四十四条（节选）　列入市人民代表大会常务委员会会议议程的法规案，在交付表决前提案人要求撤回的，应当说明理由，经常务委员会主任会议同意，并向市人民代表大会常务委员会报告，
并列行为核对
-/
def check_50e926db5f3d_44 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的法规案，在交付表决前提案人要求撤回的，", "说明理由，经常务委员会主任会议同意", .none, "向市人民代表大会常务委员会报告"⟩
theorem rule_50e926db5f3d_44 (e : Evidence) :
    review check_50e926db5f3d_44 e = .met ↔ fulfilled check_50e926db5f3d_44 e :=
  met_iff check_50e926db5f3d_44 e
example : tests check_50e926db5f3d_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第二十二条（节选）　市、县（市、区）人民政府文化和旅游、市场监督管理、消防救援、卫生健康、生态环境等有关部门，应当依照职责对价格、消防、卫生、生态环境等实施监督检查，并建立联合检查和信息共享机制，
并列行为核对
-/
def check_1a0c1522651b_22 : Rule := ⟨"市、县（市、区）人民政府文化和旅游、市场监督管理、消防救援、卫生健康、生态环境等有关部门，", "依照职责对价格、消防、卫生、生态环境等实施监督检查", .none, "建立联合检查和信息共享机制"⟩
theorem rule_1a0c1522651b_22 (e : Evidence) :
    review check_1a0c1522651b_22 e = .met ↔ fulfilled check_1a0c1522651b_22 e :=
  met_iff check_1a0c1522651b_22 e
example : tests check_1a0c1522651b_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《林芝市生态公益林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709f938299328e
原文节选
第十九条（节选）　市、县（区）人民政府林业和草原主管部门应当对已界定的生态公益林进行登记造册，建立专门档案，并在生态公益林范围设立界标（牌），
并列行为核对
-/
def check_f5e18b26812c_19 : Rule := ⟨"市、县（区）人民政府林业和草原主管部门", "对已界定的生态公益林进行登记造册，建立专门档案", .none, "在生态公益林范围设立界标（牌）"⟩
theorem rule_f5e18b26812c_19 (e : Evidence) :
    review check_f5e18b26812c_19 e = .met ↔ fulfilled check_f5e18b26812c_19 e :=
  met_iff check_f5e18b26812c_19 e
example : tests check_f5e18b26812c_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第八条（节选）　新闻媒体应当采取多种形式开展雅鲁藏布江流域生态保护的宣传，并依法进行舆论监督。
并列依据核对
-/
def check_bca12989c8dc_8 : Rule := ⟨"新闻媒体", "采取多种形式开展雅鲁藏布江流域生态保护的宣传", .legalBasis "依法", "进行舆论监督"⟩
theorem rule_bca12989c8dc_8 (e : Evidence) :
    review check_bca12989c8dc_8 e = .met ↔ fulfilled check_bca12989c8dc_8 e :=
  met_iff check_bca12989c8dc_8 e
example : tests check_bca12989c8dc_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
