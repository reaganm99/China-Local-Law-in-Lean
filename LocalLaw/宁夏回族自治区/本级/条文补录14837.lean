import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第四十四条（节选）　供水、供电、供气、供热、通信等公用企业事业单位应当简化报装手续，优化办理流程和模式，公开服务范围、标准、资费、时限等事项，并按照公开内容提供服务，
并列行为核对
-/
def check_5c38f80eb4a8_44 : Rule := ⟨"供水、供电、供气、供热、通信等公用企业事业单位", "简化报装手续，优化办理流程和模式，公开服务范围、标准、资费、时限等事项", .none, "按照公开内容提供服务"⟩
theorem rule_5c38f80eb4a8_44 (e : Evidence) :
    review check_5c38f80eb4a8_44 e = .met ↔ fulfilled check_5c38f80eb4a8_44 e :=
  met_iff check_5c38f80eb4a8_44 e
example : tests check_5c38f80eb4a8_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第三十二条（节选）　未成年人服刑场所应当对服刑的未成年人以开展思想、法律、文化和职业技术教育为主，保证学习时间，并积极开展法律援助和心理矫治，
并列行为核对
-/
def check_73080d1649fa_32 : Rule := ⟨"未成年人服刑场所", "对服刑的未成年人以开展思想、法律、文化和职业技术教育为主，保证学习时间", .none, "积极开展法律援助和心理矫治"⟩
theorem rule_73080d1649fa_32 (e : Evidence) :
    review check_73080d1649fa_32 e = .met ↔ fulfilled check_73080d1649fa_32 e :=
  met_iff check_73080d1649fa_32 e
example : tests check_73080d1649fa_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
