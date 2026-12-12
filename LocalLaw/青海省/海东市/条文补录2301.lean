import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第三十九条（节选）　排放油烟的餐饮服务业经营者应当安装油烟净化、油水分离设施并保持正常使用，
并列行为核对
-/
def check_acc75c4018f7_39 : Rule := ⟨"排放油烟的餐饮服务业经营者", "安装油烟净化、油水分离设施", .none, "保持正常使用"⟩
theorem rule_acc75c4018f7_39 (e : Evidence) :
    review check_acc75c4018f7_39 e = .met ↔ fulfilled check_acc75c4018f7_39 e :=
  met_iff check_acc75c4018f7_39 e
example : tests check_acc75c4018f7_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第三十二条（节选）　河湟文化传承人应当从事河湟文化产品设计、制作和培养传承人等工作，参与河湟文化展示、调查研究及公益性宣传，并妥善保存河湟文化的相关实物、资料。
并列行为核对
-/
def check_1d37096abfea_32 : Rule := ⟨"河湟文化传承人", "从事河湟文化产品设计、制作和培养传承人等工作，参与河湟文化展示、调查研究及公益性宣传", .none, "妥善保存河湟文化的相关实物、资料"⟩
theorem rule_1d37096abfea_32 (e : Evidence) :
    review check_1d37096abfea_32 e = .met ↔ fulfilled check_1d37096abfea_32 e :=
  met_iff check_1d37096abfea_32 e
example : tests check_1d37096abfea_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第二十条（节选）　行政服务中心窗口单位应当规范提供服务并在规定期限内办结服务事项。
并列行为核对
-/
def check_bb8826a2bb84_20 : Rule := ⟨"行政服务中心窗口单位", "规范提供服务", .none, "在规定期限内办结服务事项"⟩
theorem rule_bb8826a2bb84_20 (e : Evidence) :
    review check_bb8826a2bb84_20 e = .met ↔ fulfilled check_bb8826a2bb84_20 e :=
  met_iff check_bb8826a2bb84_20 e
example : tests check_bb8826a2bb84_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第四十三条（节选）　绿色宜居城市建设信息应当纳入公共信用信息平台和企业信用信息公示系统，生态和环境违法信息记入信用档案，对严重破坏生态环境的企业事业单位和其他生产经营者列入黑名单并向社会公开。
并列公开核对
-/
def check_bb8826a2bb84_43 : Rule := ⟨"绿色宜居城市建设信息", "纳入公共信用信息平台和企业信用信息公示系统，生态和环境违法信息记入信用档案，对严重破坏生态环境的企业事业单位和其他生产经营者列入黑名单", .audience "向社会", "公开"⟩
theorem rule_bb8826a2bb84_43 (e : Evidence) :
    review check_bb8826a2bb84_43 e = .met ↔ fulfilled check_bb8826a2bb84_43 e :=
  met_iff check_bb8826a2bb84_43 e
example : tests check_bb8826a2bb84_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
