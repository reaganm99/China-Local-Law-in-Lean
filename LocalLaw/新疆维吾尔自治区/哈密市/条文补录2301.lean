import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第十六条（节选）　立法项目建议应当采用书面形式并载明立法的必要性、可行性和主要内容。
并列行为核对
-/
def check_0e16491dc8bb_16 : Rule := ⟨"立法项目建议", "采用书面形式", .none, "载明立法的必要性、可行性和主要内容"⟩
theorem rule_0e16491dc8bb_16 (e : Evidence) :
    review check_0e16491dc8bb_16 e = .met ↔ fulfilled check_0e16491dc8bb_16 e :=
  met_iff check_0e16491dc8bb_16 e
example : tests check_0e16491dc8bb_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈密市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c
原文节选
第四十三条（节选）　常务委员会会议表决地方性法规草案，应当将表决稿印发常务委员会组成人员，并在全体会议上听取法制委员会关于地方性法规草案修改稿修改情况的报告。
并列行为核对
-/
def check_0e16491dc8bb_43 : Rule := ⟨"常务委员会会议表决地方性法规草案，", "将表决稿印发常务委员会组成人员", .none, "在全体会议上听取法制委员会关于地方性法规草案修改稿修改情况的报告"⟩
theorem rule_0e16491dc8bb_43 (e : Evidence) :
    review check_0e16491dc8bb_43 e = .met ↔ fulfilled check_0e16491dc8bb_43 e :=
  met_iff check_0e16491dc8bb_43 e
example : tests check_0e16491dc8bb_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈密市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6
原文节选
第二十四条（节选）　历史文化遗产活化利用，应当保障文物保护单位和历史建筑本体安全，并探索实施结构安全、消防安全及功能置换等相关措施。
并列行为核对
-/
def check_cf8fad24ff9a_24 : Rule := ⟨"历史文化遗产活化利用，", "保障文物保护单位和历史建筑本体安全", .none, "探索实施结构安全、消防安全及功能置换等相关措施"⟩
theorem rule_cf8fad24ff9a_24 (e : Evidence) :
    review check_cf8fad24ff9a_24 e = .met ↔ fulfilled check_cf8fad24ff9a_24 e :=
  met_iff check_cf8fad24ff9a_24 e
example : tests check_cf8fad24ff9a_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第三十一条（节选）　市、区（县）人民政府应当公布投诉电话、信箱、电子邮箱等，及时处理与居家养老服务相关的投诉、举报，并将处理情况告知投诉人、举报人。
并列行为核对
-/
def check_794d13e6434f_31 : Rule := ⟨"市、区（县）人民政府", "公布投诉电话、信箱、电子邮箱等，及时处理与居家养老服务相关的投诉、举报", .none, "将处理情况告知投诉人、举报人"⟩
theorem rule_794d13e6434f_31 (e : Evidence) :
    review check_794d13e6434f_31 e = .met ↔ fulfilled check_794d13e6434f_31 e :=
  met_iff check_794d13e6434f_31 e
example : tests check_794d13e6434f_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
