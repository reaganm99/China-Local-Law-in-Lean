import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第四十二条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_c7b1e84ae1de_42 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_c7b1e84ae1de_42 (e : Evidence) :
    review check_c7b1e84ae1de_42 e = .met ↔ fulfilled check_c7b1e84ae1de_42 e :=
  met_iff check_c7b1e84ae1de_42 e
example : tests check_c7b1e84ae1de_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第八条（节选）　对于法律法规未授权、涟源市人民政府有关行政主管部门未委托湄江风景名胜区管理机构实施行政处罚的事项，湄江风景名胜区管理机构发现相关违法行为后，应当予以劝阻并告知有关主管部门处理，
并列行为核对
-/
def check_b65071f4cc50_8 : Rule := ⟨"对于法律法规未授权、涟源市人民政府有关行政主管部门未委托湄江风景名胜区管理机构实施行政处罚的事项，湄江风景名胜区管理机构发现相关违法行为后，", "予以劝阻", .none, "告知有关主管部门处理"⟩
theorem rule_b65071f4cc50_8 (e : Evidence) :
    review check_b65071f4cc50_8 e = .met ↔ fulfilled check_b65071f4cc50_8 e :=
  met_iff check_b65071f4cc50_8 e
example : tests check_b65071f4cc50_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第八条（节选）　新闻媒体应当采取多种形式开展资江流域保护的宣传教育，并依法对违法行为进行舆论监督。
并列依据核对
-/
def check_38abec50d712_8 : Rule := ⟨"新闻媒体", "采取多种形式开展资江流域保护的宣传教育", .legalBasis "依法", "对违法行为进行舆论监督"⟩
theorem rule_38abec50d712_8 (e : Evidence) :
    review check_38abec50d712_8 e = .met ↔ fulfilled check_38abec50d712_8 e :=
  met_iff check_38abec50d712_8 e
example : tests check_38abec50d712_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
