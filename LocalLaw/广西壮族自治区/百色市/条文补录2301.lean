import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第十四条（节选）　万峰湖保护范围内国土空间开发利用活动应当符合国土空间用途管制要求，并依法办理审批手续。
并列依据核对
-/
def check_ab2bef1e2114_14 : Rule := ⟨"万峰湖保护范围内国土空间开发利用活动", "符合国土空间用途管制要求", .legalBasis "依法", "办理审批手续"⟩
theorem rule_ab2bef1e2114_14 (e : Evidence) :
    review check_ab2bef1e2114_14 e = .met ↔ fulfilled check_ab2bef1e2114_14 e :=
  met_iff check_ab2bef1e2114_14 e
example : tests check_ab2bef1e2114_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第十条（节选）　临街建筑物、构筑物外立面以及安全网、空调、太阳能设施、通讯设备、遮雨（阳）棚等附属设施应当按照城市容貌标准设置，并保持整洁、美观、完好。
并列行为核对
-/
def check_5e148edcf900_10 : Rule := ⟨"临街建筑物、构筑物外立面以及安全网、空调、太阳能设施、通讯设备、遮雨（阳）棚等附属设施", "按照城市容貌标准设置", .none, "保持整洁、美观、完好"⟩
theorem rule_5e148edcf900_10 (e : Evidence) :
    review check_5e148edcf900_10 e = .met ↔ fulfilled check_5e148edcf900_10 e :=
  met_iff check_5e148edcf900_10 e
example : tests check_5e148edcf900_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第十四条（节选）　市、县（市、区）人民政府应当根据需要划定便民摊点的经营区域（路段），并向社会公布。
并列公开核对
-/
def check_5e148edcf900_14 : Rule := ⟨"市、县（市、区）人民政府", "根据需要划定便民摊点的经营区域（路段）", .audience "向社会", "公布"⟩
theorem rule_5e148edcf900_14 (e : Evidence) :
    review check_5e148edcf900_14 e = .met ↔ fulfilled check_5e148edcf900_14 e :=
  met_iff check_5e148edcf900_14 e
example : tests check_5e148edcf900_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
