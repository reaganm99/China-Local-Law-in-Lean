import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《荆州市中心城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
原文节选
第二十一条（节选）　设置立体停车设施应当符合特种设备的规定，经特种设备检验机构检验合格后投入使用，并向市场监督管理部门申请办理使用登记，
并列行为核对
-/
def check_e7e4a3396f0b_21 : Rule := ⟨"设置立体停车设施", "符合特种设备的规定，经特种设备检验机构检验合格后投入使用", .none, "向市场监督管理部门申请办理使用登记"⟩
theorem rule_e7e4a3396f0b_21 (e : Evidence) :
    review check_e7e4a3396f0b_21 e = .met ↔ fulfilled check_e7e4a3396f0b_21 e :=
  met_iff check_e7e4a3396f0b_21 e
example : tests check_e7e4a3396f0b_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第十条（节选）　立法规划、立法计划通过后应当报省人民代表大会常务委员会备案，并组织实施。
并列行为核对
-/
def check_76a43f957cc2_10 : Rule := ⟨"立法规划、立法计划通过后", "报省人民代表大会常务委员会备案", .none, "组织实施"⟩
theorem rule_76a43f957cc2_10 (e : Evidence) :
    review check_76a43f957cc2_10 e = .met ↔ fulfilled check_76a43f957cc2_10 e :=
  met_iff check_76a43f957cc2_10 e
example : tests check_76a43f957cc2_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第十三条（节选）　法规案未能按时提请审议的，提案人应当向主任会议报告并说明情况。
并列行为核对
-/
def check_76a43f957cc2_13 : Rule := ⟨"法规案未能按时提请审议的，提案人", "向主任会议报告", .none, "说明情况"⟩
theorem rule_76a43f957cc2_13 (e : Evidence) :
    review check_76a43f957cc2_13 e = .met ↔ fulfilled check_76a43f957cc2_13 e :=
  met_iff check_76a43f957cc2_13 e
example : tests check_76a43f957cc2_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第五十三条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_76a43f957cc2_53 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_76a43f957cc2_53 (e : Evidence) :
    review check_76a43f957cc2_53 e = .met ↔ fulfilled check_76a43f957cc2_53 e :=
  met_iff check_76a43f957cc2_53 e
example : tests check_76a43f957cc2_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
