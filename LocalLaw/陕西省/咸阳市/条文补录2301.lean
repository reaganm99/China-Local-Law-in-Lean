import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第十一条（节选）　库区周边的国土空间开发利用活动应当符合国土空间用途管制要求，并依法取得规划许可。
并列依据核对
-/
def check_02bd70752234_11 : Rule := ⟨"库区周边的国土空间开发利用活动", "符合国土空间用途管制要求", .legalBasis "依法", "取得规划许可"⟩
theorem rule_02bd70752234_11 (e : Evidence) :
    review check_02bd70752234_11 e = .met ↔ fulfilled check_02bd70752234_11 e :=
  met_iff check_02bd70752234_11 e
example : tests check_02bd70752234_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第二十二条（节选）　市、库区周边县（市）人民政府应当处理好生态保护和高质量发展的关系，统筹规划建设库区周边农村污水、垃圾处理设施，并保障其正常运行，
并列行为核对
-/
def check_02bd70752234_22 : Rule := ⟨"市、库区周边县（市）人民政府", "处理好生态保护和高质量发展的关系，统筹规划建设库区周边农村污水、垃圾处理设施", .none, "保障其正常运行"⟩
theorem rule_02bd70752234_22 (e : Evidence) :
    review check_02bd70752234_22 e = .met ↔ fulfilled check_02bd70752234_22 e :=
  met_iff check_02bd70752234_22 e
example : tests check_02bd70752234_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第十二条（节选）　利用财政资金设立的科技成果转化项目的承担者，应当在项目验收时提交相关科技报告，并将科技成果和相关知识产权信息汇交到科技成果信息系统。
并列行为核对
-/
def check_736701d5a470_12 : Rule := ⟨"利用财政资金设立的科技成果转化项目的承担者，", "在项目验收时提交相关科技报告", .none, "将科技成果和相关知识产权信息汇交到科技成果信息系统"⟩
theorem rule_736701d5a470_12 (e : Evidence) :
    review check_736701d5a470_12 e = .met ↔ fulfilled check_736701d5a470_12 e :=
  met_iff check_736701d5a470_12 e
example : tests check_736701d5a470_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第四十二条（节选）　矿山、填埋场和消纳场应当实施分区作业，并采取有效措施防治扬尘污染。
并列行为核对
-/
def check_56768805f4ca_42 : Rule := ⟨"矿山、填埋场和消纳场", "实施分区作业", .none, "采取有效措施防治扬尘污染"⟩
theorem rule_56768805f4ca_42 (e : Evidence) :
    review check_56768805f4ca_42 e = .met ↔ fulfilled check_56768805f4ca_42 e :=
  met_iff check_56768805f4ca_42 e
example : tests check_56768805f4ca_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第五条（节选）　市人民政府应当根据省人民政府划定的区域和时段，结合本行政区域实际，制定具体的秸秆露天焚烧管理和综合利用实施方案并向社会公布。
并列公开核对
-/
def check_c3614a2155ae_5 : Rule := ⟨"市人民政府", "根据省人民政府划定的区域和时段，结合本行政区域实际，制定具体的秸秆露天焚烧管理和综合利用实施方案", .audience "向社会", "公布"⟩
theorem rule_c3614a2155ae_5 (e : Evidence) :
    review check_c3614a2155ae_5 e = .met ↔ fulfilled check_c3614a2155ae_5 e :=
  met_iff check_c3614a2155ae_5 e
example : tests check_c3614a2155ae_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
