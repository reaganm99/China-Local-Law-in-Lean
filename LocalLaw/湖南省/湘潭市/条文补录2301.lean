import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第四十二条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_465b776b4f52_42 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_465b776b4f52_42 (e : Evidence) :
    review check_465b776b4f52_42 e = .met ↔ fulfilled check_465b776b4f52_42 e :=
  met_iff check_465b776b4f52_42 e
example : tests check_465b776b4f52_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第二十二条（节选）　文物保护主管部门、住房和城乡建设主管部门、韶灌局应当发掘和宣传灌溉工程建设和发展史，将具有文化、艺术、历史价值的渡槽、大坝、水闸、涵洞、隧道等水利设施和遗址遗迹纳入保护名录，设立相应标识并按照其原有的功能、建筑特点和历史风貌实施管理和保护。
并列行为核对
-/
def check_21aae30947d7_22 : Rule := ⟨"文物保护主管部门、住房和城乡建设主管部门、韶灌局", "发掘和宣传灌溉工程建设和发展史，将具有文化、艺术、历史价值的渡槽、大坝、水闸、涵洞、隧道等水利设施和遗址遗迹纳入保护名录，设立相应标识", .none, "按照其原有的功能、建筑特点和历史风貌实施管理和保护"⟩
theorem rule_21aae30947d7_22 (e : Evidence) :
    review check_21aae30947d7_22 e = .met ↔ fulfilled check_21aae30947d7_22 e :=
  met_iff check_21aae30947d7_22 e
example : tests check_21aae30947d7_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第二十八条（节选）　用水户应当按照韶灌局规定时间提交年度用水计划，并签订用水合同。
并列行为核对
-/
def check_21aae30947d7_28 : Rule := ⟨"用水户", "按照韶灌局规定时间提交年度用水计划", .none, "签订用水合同"⟩
theorem rule_21aae30947d7_28 (e : Evidence) :
    review check_21aae30947d7_28 e = .met ↔ fulfilled check_21aae30947d7_28 e :=
  met_iff check_21aae30947d7_28 e
example : tests check_21aae30947d7_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
