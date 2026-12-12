import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第十四条（节选）　提出法规案，应当同时起草法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_0230585ca992_14 : Rule := ⟨"提出法规案，", "同时起草法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_0230585ca992_14 (e : Evidence) :
    review check_0230585ca992_14 e = .met ↔ fulfilled check_0230585ca992_14 e :=
  met_iff check_0230585ca992_14 e
example : tests check_0230585ca992_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《石嘴山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
原文节选
第十六条（节选）　建设单位应当按照环境保护设计规范要求，在建设项目环境影响评价文件中明确工业固体废物的综合利用途径、处置方式等，并落实防治措施及投资概算；
并列行为核对
-/
def check_5a84f254ab96_16 : Rule := ⟨"建设单位", "按照环境保护设计规范要求，在建设项目环境影响评价文件中明确工业固体废物的综合利用途径、处置方式等", .none, "落实防治措施及投资概算"⟩
theorem rule_5a84f254ab96_16 (e : Evidence) :
    review check_5a84f254ab96_16 e = .met ↔ fulfilled check_5a84f254ab96_16 e :=
  met_iff check_5a84f254ab96_16 e
example : tests check_5a84f254ab96_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
