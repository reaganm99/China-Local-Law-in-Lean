import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第十六条（节选）　勘察、设计单位应当按照海绵城市建设技术标准和规范进行建设项目勘察、设计，向施工单位、监理单位说明海绵城市设计意图，解释设计内容，并作出详细说明。
并列行为核对
-/
def check_fe51e9f285c0_16 : Rule := ⟨"勘察、设计单位", "按照海绵城市建设技术标准和规范进行建设项目勘察、设计，向施工单位、监理单位说明海绵城市设计意图，解释设计内容", .none, "作出详细说明"⟩
theorem rule_fe51e9f285c0_16 (e : Evidence) :
    review check_fe51e9f285c0_16 e = .met ↔ fulfilled check_fe51e9f285c0_16 e :=
  met_iff check_fe51e9f285c0_16 e
example : tests check_fe51e9f285c0_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第十七条（节选）　施工过程应当形成完整的施工技术资料，并在建设项目竣工时提交海绵城市设施建设竣工资料。
并列行为核对
-/
def check_fe51e9f285c0_17 : Rule := ⟨"施工过程", "形成完整的施工技术资料", .none, "在建设项目竣工时提交海绵城市设施建设竣工资料"⟩
theorem rule_fe51e9f285c0_17 (e : Evidence) :
    review check_fe51e9f285c0_17 e = .met ↔ fulfilled check_fe51e9f285c0_17 e :=
  met_iff check_fe51e9f285c0_17 e
example : tests check_fe51e9f285c0_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第十条（节选）　市、县级人民政府应当根据区域发展规划，将水质良好、水量稳定的水库、河流作为预留饮用水水源，并按照水功能区划、水环境功能区划确定的要求加以保护。
并列行为核对
-/
def check_a11bec652210_10 : Rule := ⟨"市、县级人民政府", "根据区域发展规划，将水质良好、水量稳定的水库、河流作为预留饮用水水源", .none, "按照水功能区划、水环境功能区划确定的要求加以保护"⟩
theorem rule_a11bec652210_10 (e : Evidence) :
    review check_a11bec652210_10 e = .met ↔ fulfilled check_a11bec652210_10 e :=
  met_iff check_a11bec652210_10 e
example : tests check_a11bec652210_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
