import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第四十一条（节选）　提名人、推荐候选人的主体应当书面向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
并列行为核对
-/
def check_7984eee300de_41 : Rule := ⟨"提名人、推荐候选人的主体", "书面向会议介绍候选人的基本情况", .none, "对代表提出的问题作必要的说明"⟩
theorem rule_7984eee300de_41 (e : Evidence) :
    review check_7984eee300de_41 e = .met ↔ fulfilled check_7984eee300de_41 e :=
  met_iff check_7984eee300de_41 e
example : tests check_7984eee300de_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第十三条（节选）　编制代县历史文化名城保护规划,应当广泛听取社会各界的意见,并征求专家咨询委员会意见。
并列行为核对
-/
def check_726f3aaf580b_13 : Rule := ⟨"编制代县历史文化名城保护规划,", "广泛听取社会各界的意见,", .none, "征求专家咨询委员会意见"⟩
theorem rule_726f3aaf580b_13 (e : Evidence) :
    review check_726f3aaf580b_13 e = .met ↔ fulfilled check_726f3aaf580b_13 e :=
  met_iff check_726f3aaf580b_13 e
example : tests check_726f3aaf580b_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《忻州市佛光寺文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d
原文节选
第十一条（节选）　在佛光寺文化景观保护范围内进行大型游乐、文体、演出、会展、训练、竞赛等活动，应当依法经有关部门审核同意，并按照规定办理审批手续。
并列行为核对
-/
def check_77e73790b1e4_11 : Rule := ⟨"在佛光寺文化景观保护范围内进行大型游乐、文体、演出、会展、训练、竞赛等活动，", "依法经有关部门审核同意", .none, "按照规定办理审批手续"⟩
theorem rule_77e73790b1e4_11 (e : Evidence) :
    review check_77e73790b1e4_11 e = .met ↔ fulfilled check_77e73790b1e4_11 e :=
  met_iff check_77e73790b1e4_11 e
example : tests check_77e73790b1e4_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_d7404f1a78c8_28 : Rule := ⟨"列入市人民代表大会会议议程的法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_d7404f1a78c8_28 (e : Evidence) :
    review check_d7404f1a78c8_28 e = .met ↔ fulfilled check_d7404f1a78c8_28 e :=
  met_iff check_d7404f1a78c8_28 e
example : tests check_d7404f1a78c8_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第五十九条（节选）　市人民代表大会常务委员会应当在法规表决前，将法规草案送省人民代表大会常务委员会组成人员征求意见，并反馈采纳情况。
并列行为核对
-/
def check_d7404f1a78c8_59 : Rule := ⟨"市人民代表大会常务委员会", "在法规表决前，将法规草案送省人民代表大会常务委员会组成人员征求意见", .none, "反馈采纳情况"⟩
theorem rule_d7404f1a78c8_59 (e : Evidence) :
    review check_d7404f1a78c8_59 e = .met ↔ fulfilled check_d7404f1a78c8_59 e :=
  met_iff check_d7404f1a78c8_59 e
example : tests check_d7404f1a78c8_59 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第二条（节选）　静乐县人民政府应当划定湿地公园及其外围保护地带、周边景观控制区（以下简称保护范围），并将保护范围向社会公布，
并列行为核对
-/
def check_f2c6e0804ee0_2 : Rule := ⟨"静乐县人民政府", "划定湿地公园及其外围保护地带、周边景观控制区（以下简称保护范围）", .none, "将保护范围向社会公布"⟩
theorem rule_f2c6e0804ee0_2 (e : Evidence) :
    review check_f2c6e0804ee0_2 e = .met ↔ fulfilled check_f2c6e0804ee0_2 e :=
  met_iff check_f2c6e0804ee0_2 e
example : tests check_f2c6e0804ee0_2 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第二十二条（节选）　湿地公园内的设施、服务网点应当统一规划、合理布局、规范设置，并符合湿地生态环境保护的要求。
并列行为核对
-/
def check_f2c6e0804ee0_22 : Rule := ⟨"湿地公园内的设施、服务网点", "统一规划、合理布局、规范设置", .none, "符合湿地生态环境保护的要求"⟩
theorem rule_f2c6e0804ee0_22 (e : Evidence) :
    review check_f2c6e0804ee0_22 e = .met ↔ fulfilled check_f2c6e0804ee0_22 e :=
  met_iff check_f2c6e0804ee0_22 e
example : tests check_f2c6e0804ee0_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第二十三条（节选）　在湿地公园内举行各类活动，应当按照有关规定报批，并在指定区域内进行，
并列行为核对
-/
def check_f2c6e0804ee0_23 : Rule := ⟨"在湿地公园内举行各类活动，", "按照有关规定报批", .none, "在指定区域内进行"⟩
theorem rule_f2c6e0804ee0_23 (e : Evidence) :
    review check_f2c6e0804ee0_23 e = .met ↔ fulfilled check_f2c6e0804ee0_23 e :=
  met_iff check_f2c6e0804ee0_23 e
example : tests check_f2c6e0804ee0_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第八条（节选）　县（市、区）人民政府应当合理划定流动摊贩经营区域和时段，实行定点定时管理，并向社会公布。
并列公开核对
-/
def check_c120e6d173dc_8 : Rule := ⟨"县（市、区）人民政府", "合理划定流动摊贩经营区域和时段，实行定点定时管理", .audience "向社会", "公布"⟩
theorem rule_c120e6d173dc_8 (e : Evidence) :
    review check_c120e6d173dc_8 e = .met ↔ fulfilled check_c120e6d173dc_8 e :=
  met_iff check_c120e6d173dc_8 e
example : tests check_c120e6d173dc_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
