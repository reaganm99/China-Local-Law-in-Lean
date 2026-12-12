import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第六条（节选）　常务委员会会议的服务保障工作由常务委员会办事机构承担，
办理管理主体
-/
def check_8c9aadab148a_6 : Rule := ⟨"常务委员会会议的服务保障工作", "常务委员会办事机构", .administer, "承担", false, false⟩
theorem rule_8c9aadab148a_6 (e : Evidence) :
    review check_8c9aadab148a_6 e = .missing ↔ gap check_8c9aadab148a_6 e :=
  gap_iff check_8c9aadab148a_6 e
example : tests check_8c9aadab148a_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第九条（节选）　常务委员会会议的议程和日程，由主任会议提出草案，
制定编制主体
-/
def check_8c9aadab148a_9 : Rule := ⟨"常务委员会会议的议程和日程，", "主任会议", .prepare, "提出草案", false, false⟩
theorem rule_8c9aadab148a_9 (e : Evidence) :
    review check_8c9aadab148a_9 e = .missing ↔ gap check_8c9aadab148a_9 e :=
  gap_iff check_8c9aadab148a_9 e
example : tests check_8c9aadab148a_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第四十九条（节选）　在常务委员会会议上的发言，由常务委员会办事机构统筹安排做好会议记录。
组织实施主体
-/
def check_8c9aadab148a_49 : Rule := ⟨"在常务委员会会议上的发言，", "常务委员会办事机构", .organize, "统筹安排做好会议记录", false, false⟩
theorem rule_8c9aadab148a_49 (e : Evidence) :
    review check_8c9aadab148a_49 e = .missing ↔ gap check_8c9aadab148a_49 e :=
  gap_iff check_8c9aadab148a_49 e
example : tests check_8c9aadab148a_49 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第五十条（节选）　列入常务委员会会议议程的议案经审议后，需要交付表决的，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_8c9aadab148a_50 : Rule := ⟨"列入常务委员会会议议程的议案经审议后，需要交付表决的，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_8c9aadab148a_50 (e : Evidence) :
    review check_8c9aadab148a_50 e = .missing ↔ gap check_8c9aadab148a_50 e :=
  gap_iff check_8c9aadab148a_50 e
example : tests check_8c9aadab148a_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第二十条（节选）　全体会议设旁听席，旁听人员名单由常务委员会主任会议确定。
决定审批主体
-/
def check_7984eee300de_20 : Rule := ⟨"全体会议设旁听席，旁听人员名单", "常务委员会主任会议", .decide, "确定", false, false⟩
theorem rule_7984eee300de_20 (e : Evidence) :
    review check_7984eee300de_20 e = .missing ↔ gap check_7984eee300de_20 e :=
  gap_iff check_7984eee300de_20 e
example : tests check_7984eee300de_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第三十一条（节选）　市人民代表大会制定的法规，由大会主席团发布公告予以公布。
公告发布主体
-/
def check_d7404f1a78c8_31 : Rule := ⟨"市人民代表大会制定的法规，", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_d7404f1a78c8_31 (e : Evidence) :
    review check_d7404f1a78c8_31 e = .missing ↔ gap check_d7404f1a78c8_31 e :=
  gap_iff check_d7404f1a78c8_31 e
example : tests check_d7404f1a78c8_31 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第五十七条（节选）　市人民代表大会常务委员会制定的法规和对法规作出的立法解释，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_d7404f1a78c8_57 : Rule := ⟨"市人民代表大会常务委员会制定的法规和对法规作出的立法解释，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_d7404f1a78c8_57 (e : Evidence) :
    review check_d7404f1a78c8_57 e = .missing ↔ gap check_d7404f1a78c8_57 e :=
  gap_iff check_d7404f1a78c8_57 e
example : tests check_d7404f1a78c8_57 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第二十七条（节选）　招牌设置实行备案制，由城市管理主管部门负责。
办理管理主体
-/
def check_67704c2485db_27 : Rule := ⟨"招牌设置实行备案制，", "城市管理主管部门", .administer, "负责", false, false⟩
theorem rule_67704c2485db_27 (e : Evidence) :
    review check_67704c2485db_27 e = .missing ↔ gap check_67704c2485db_27 e :=
  gap_iff check_67704c2485db_27 e
example : tests check_67704c2485db_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第六条（节选）　县级行政区域之间长城勘界存在争议的，由市人民政府确定保护责任主体；
决定审批主体
-/
def check_b2f38f12b7e2_6 : Rule := ⟨"县级行政区域之间长城勘界存在争议的，", "市人民政府", .decide, "确定保护责任主体", false, false⟩
theorem rule_b2f38f12b7e2_6 (e : Evidence) :
    review check_b2f38f12b7e2_6 e = .missing ↔ gap check_b2f38f12b7e2_6 e :=
  gap_iff check_b2f38f12b7e2_6 e
example : tests check_b2f38f12b7e2_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
