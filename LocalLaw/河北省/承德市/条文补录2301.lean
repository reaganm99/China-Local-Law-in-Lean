import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第十六条（节选）　提出法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_76f97ed2bf2d_16 : Rule := ⟨"提出法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_76f97ed2bf2d_16 (e : Evidence) :
    review check_76f97ed2bf2d_16 e = .met ↔ fulfilled check_76f97ed2bf2d_16 e :=
  met_iff check_76f97ed2bf2d_16 e
example : tests check_76f97ed2bf2d_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文节选
第十四条（节选）　铁路、公路、石油天然气管道以及电力、电信线路等的经营单位应当落实好防火责任，在森林、草原火灾易发地段开设防火隔离带，清除周边可燃物，并组织人员进行巡护，
并列行为核对
-/
def check_ca3c3155b874_14 : Rule := ⟨"铁路、公路、石油天然气管道以及电力、电信线路等的经营单位", "落实好防火责任，在森林、草原火灾易发地段开设防火隔离带，清除周边可燃物", .none, "组织人员进行巡护"⟩
theorem rule_ca3c3155b874_14 (e : Evidence) :
    review check_ca3c3155b874_14 e = .met ↔ fulfilled check_ca3c3155b874_14 e :=
  met_iff check_ca3c3155b874_14 e
example : tests check_ca3c3155b874_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
