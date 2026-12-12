import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文节选
第八条（节选）　农贸市场开办者应当加强农贸市场日常管理，建立健全市场经营秩序、食品安全、环境卫生、安全生产、突发事件应急处置等制度，并在市场显著位置公示市场管理制度、管理人员、收费标准、投诉举报方式、争议解决途径等信息。
并列行为核对
-/
def check_c26643a69b90_8 : Rule := ⟨"农贸市场开办者", "加强农贸市场日常管理，建立健全市场经营秩序、食品安全、环境卫生、安全生产、突发事件应急处置等制度", .none, "在市场显著位置公示市场管理制度、管理人员、收费标准、投诉举报方式、争议解决途径等信息"⟩
theorem rule_c26643a69b90_8 (e : Evidence) :
    review check_c26643a69b90_8 e = .met ↔ fulfilled check_c26643a69b90_8 e :=
  met_iff check_c26643a69b90_8 e
example : tests check_c26643a69b90_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《崇左市白头叶猴栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46
原文节选
第十五条（节选）　在白头叶猴栖息地范围内建设法律法规规定允许建设的项目，应当符合白头叶猴栖息地保护规划要求并依法报请批准。
并列依据核对
-/
def check_719c4c6a3d9c_15 : Rule := ⟨"在白头叶猴栖息地范围内建设法律法规规定允许建设的项目，", "符合白头叶猴栖息地保护规划要求", .legalBasis "依法", "报请批准"⟩
theorem rule_719c4c6a3d9c_15 (e : Evidence) :
    review check_719c4c6a3d9c_15 e = .met ↔ fulfilled check_719c4c6a3d9c_15 e :=
  met_iff check_719c4c6a3d9c_15 e
example : tests check_719c4c6a3d9c_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
