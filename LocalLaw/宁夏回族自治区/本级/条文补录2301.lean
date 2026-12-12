import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第十二条（节选）　国土空间开发利用活动应当符合国土空间用途管制要求，并依法取得规划许可。
并列依据核对
-/
def check_14ccc0c73646_12 : Rule := ⟨"国土空间开发利用活动", "符合国土空间用途管制要求", .legalBasis "依法", "取得规划许可"⟩
theorem rule_14ccc0c73646_12 (e : Evidence) :
    review check_14ccc0c73646_12 e = .met ↔ fulfilled check_14ccc0c73646_12 e :=
  met_iff check_14ccc0c73646_12 e
example : tests check_14ccc0c73646_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第四十一条（节选）　公益性岗位应当优先安置符合条件的就业救助对象，并按照规定给予社会保险补贴、岗位补贴等。
并列行为核对
-/
def check_719fa6e5c2d3_41 : Rule := ⟨"公益性岗位", "优先安置符合条件的就业救助对象", .none, "按照规定给予社会保险补贴、岗位补贴等"⟩
theorem rule_719fa6e5c2d3_41 (e : Evidence) :
    review check_719fa6e5c2d3_41 e = .met ↔ fulfilled check_719fa6e5c2d3_41 e :=
  met_iff check_719fa6e5c2d3_41 e
example : tests check_719fa6e5c2d3_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
