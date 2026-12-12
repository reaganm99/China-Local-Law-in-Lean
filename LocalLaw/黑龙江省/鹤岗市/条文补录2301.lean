import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第四十三条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_b2cfa1cf6481_43 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_b2cfa1cf6481_43 (e : Evidence) :
    review check_b2cfa1cf6481_43 e = .met ↔ fulfilled check_b2cfa1cf6481_43 e :=
  met_iff check_b2cfa1cf6481_43 e
example : tests check_b2cfa1cf6481_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第六条（节选）　市、县和乡、镇人民政府应当制定城乡规划编制计划并组织实施，
并列行为核对
-/
def check_f83da281729f_6 : Rule := ⟨"市、县和乡、镇人民政府", "制定城乡规划编制计划", .none, "组织实施"⟩
theorem rule_f83da281729f_6 (e : Evidence) :
    review check_f83da281729f_6 e = .met ↔ fulfilled check_f83da281729f_6 e :=
  met_iff check_f83da281729f_6 e
example : tests check_f83da281729f_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文节选
第十二条（节选）　饮用水水源二级保护区内产生的生活垃圾应当全部集中收集，并在保护区外进行无害化处置，
并列行为核对
-/
def check_3fd96715f185_12 : Rule := ⟨"饮用水水源二级保护区内产生的生活垃圾", "全部集中收集", .none, "在保护区外进行无害化处置"⟩
theorem rule_3fd96715f185_12 (e : Evidence) :
    review check_3fd96715f185_12 e = .met ↔ fulfilled check_3fd96715f185_12 e :=
  met_iff check_3fd96715f185_12 e
example : tests check_3fd96715f185_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
