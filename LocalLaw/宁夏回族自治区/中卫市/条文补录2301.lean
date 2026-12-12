import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第十四条（节选）　提出法规案，应当同时起草法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_14fac2b78656_14 : Rule := ⟨"提出法规案，", "同时起草法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_14fac2b78656_14 (e : Evidence) :
    review check_14fac2b78656_14 e = .met ↔ fulfilled check_14fac2b78656_14 e :=
  met_iff check_14fac2b78656_14 e
example : tests check_14fac2b78656_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第十九条（节选）　市、县（区）人民政府城市管理部门应当根据道路交通状况和非机动车停车需求，在城市道路外两侧公共区域内科学合理设置非机动车停放点，并加强对非机动车停车秩序的监督管理。
并列行为核对
-/
def check_be880f346a46_19 : Rule := ⟨"市、县（区）人民政府城市管理部门", "根据道路交通状况和非机动车停车需求，在城市道路外两侧公共区域内科学合理设置非机动车停放点", .none, "加强对非机动车停车秩序的监督管理"⟩
theorem rule_be880f346a46_19 (e : Evidence) :
    review check_be880f346a46_19 e = .met ↔ fulfilled check_be880f346a46_19 e :=
  met_iff check_be880f346a46_19 e
example : tests check_be880f346a46_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
