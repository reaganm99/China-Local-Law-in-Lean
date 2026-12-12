import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第二十八条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_ff11cf0aafc1_28 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_ff11cf0aafc1_28 (e : Evidence) :
    review check_ff11cf0aafc1_28 e = .met ↔ fulfilled check_ff11cf0aafc1_28 e :=
  met_iff check_ff11cf0aafc1_28 e
example : tests check_ff11cf0aafc1_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第十二条（节选）　居民委员会、村民委员会、物业服务企业应当协助有关部门做好养犬管理工作，在各自的公约和管理规约中对依法文明养犬作出约定，并监督实施。
并列行为核对
-/
def check_00d8551127d1_12 : Rule := ⟨"居民委员会、村民委员会、物业服务企业", "协助有关部门做好养犬管理工作，在各自的公约和管理规约中对依法文明养犬作出约定", .none, "监督实施"⟩
theorem rule_00d8551127d1_12 (e : Evidence) :
    review check_00d8551127d1_12 e = .met ↔ fulfilled check_00d8551127d1_12 e :=
  met_iff check_00d8551127d1_12 e
example : tests check_00d8551127d1_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第八条（节选）　市、县区人民政府应当每十年组织一次全市古树名木资源普查，并在普查间隔期内，
并列行为核对
-/
def check_218e73942c8d_8 : Rule := ⟨"市、县区人民政府", "每十年组织一次全市古树名木资源普查", .none, "在普查间隔期内"⟩
theorem rule_218e73942c8d_8 (e : Evidence) :
    review check_218e73942c8d_8 e = .met ↔ fulfilled check_218e73942c8d_8 e :=
  met_iff check_218e73942c8d_8 e
example : tests check_218e73942c8d_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第十六条（节选）　渭河流域国土空间开发利用活动应当符合国土空间用途管制要求，并依法取得规划许可。
并列依据核对
-/
def check_0deb042d1e21_16 : Rule := ⟨"渭河流域国土空间开发利用活动", "符合国土空间用途管制要求", .legalBasis "依法", "取得规划许可"⟩
theorem rule_0deb042d1e21_16 (e : Evidence) :
    review check_0deb042d1e21_16 e = .met ↔ fulfilled check_0deb042d1e21_16 e :=
  met_iff check_0deb042d1e21_16 e
example : tests check_0deb042d1e21_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
