import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第三条（节选）　市场主体应当遵守法律、法规，履行法定义务，恪守社会公德和商业道德，诚实守信、公平竞争，共同营造健康有序的营商环境。
应为事项正反记录核对
-/
def check_6712f5221ae7_3 : Rule :=
  ⟨"市场主体", .duty, "遵守法律、法规，履行法定义务，恪守社会公德和商业道德，诚实守信、公平竞争，共同营造健康有序的营商环境"⟩
theorem rule_6712f5221ae7_3 (e : Evidence) :
    (review check_6712f5221ae7_3 e = present check_6712f5221ae7_3.mode ↔ eligible check_6712f5221ae7_3 e ∧
      e.confirms check_6712f5221ae7_3.conduct = .yes ∧ e.refutes check_6712f5221ae7_3.conduct = .no) ∧
    (review check_6712f5221ae7_3 e = absent check_6712f5221ae7_3.mode ↔ eligible check_6712f5221ae7_3 e ∧
      e.confirms check_6712f5221ae7_3.conduct = .no ∧ e.refutes check_6712f5221ae7_3.conduct = .yes) ∧
    (review check_6712f5221ae7_3 e = .conflict ↔ eligible check_6712f5221ae7_3 e ∧
      e.confirms check_6712f5221ae7_3.conduct = .yes ∧ e.refutes check_6712f5221ae7_3.conduct = .yes) :=
  outcomes check_6712f5221ae7_3 e
example : tests check_6712f5221ae7_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第十八条（节选）　被省、市人民政府及其有关部门列入告知承诺事项清单的证明事项和涉企经营许可事项，申请人可以自主选择提供相关材料或者采用告知承诺制办理。
可选事项正反记录核对
-/
def check_6712f5221ae7_18 : Rule :=
  ⟨"被省、市人民政府及其有关部门列入告知承诺事项清单的证明事项和涉企经营许可事项，申请人", .choice, "自主选择提供相关材料或者采用告知承诺制办理"⟩
theorem rule_6712f5221ae7_18 (e : Evidence) :
    (review check_6712f5221ae7_18 e = present check_6712f5221ae7_18.mode ↔ eligible check_6712f5221ae7_18 e ∧
      e.confirms check_6712f5221ae7_18.conduct = .yes ∧ e.refutes check_6712f5221ae7_18.conduct = .no) ∧
    (review check_6712f5221ae7_18 e = absent check_6712f5221ae7_18.mode ↔ eligible check_6712f5221ae7_18 e ∧
      e.confirms check_6712f5221ae7_18.conduct = .no ∧ e.refutes check_6712f5221ae7_18.conduct = .yes) ∧
    (review check_6712f5221ae7_18 e = .conflict ↔ eligible check_6712f5221ae7_18 e ∧
      e.confirms check_6712f5221ae7_18.conduct = .yes ∧ e.refutes check_6712f5221ae7_18.conduct = .yes) :=
  outcomes check_6712f5221ae7_18 e
example : tests check_6712f5221ae7_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第九条（节选）　变电站、配电房等供电设施应当按照国家和省有关规范和技术标准设置，避免设置于地势低洼点处，并按要求安装防水排涝设施。
应为事项正反记录核对
-/
def check_0ce5bdf6fc37_9 : Rule :=
  ⟨"变电站、配电房等供电设施", .duty, "按照国家和省有关规范和技术标准设置，避免设置于地势低洼点处，并按要求安装防水排涝设施"⟩
theorem rule_0ce5bdf6fc37_9 (e : Evidence) :
    (review check_0ce5bdf6fc37_9 e = present check_0ce5bdf6fc37_9.mode ↔ eligible check_0ce5bdf6fc37_9 e ∧
      e.confirms check_0ce5bdf6fc37_9.conduct = .yes ∧ e.refutes check_0ce5bdf6fc37_9.conduct = .no) ∧
    (review check_0ce5bdf6fc37_9 e = absent check_0ce5bdf6fc37_9.mode ↔ eligible check_0ce5bdf6fc37_9 e ∧
      e.confirms check_0ce5bdf6fc37_9.conduct = .no ∧ e.refutes check_0ce5bdf6fc37_9.conduct = .yes) ∧
    (review check_0ce5bdf6fc37_9 e = .conflict ↔ eligible check_0ce5bdf6fc37_9 e ∧
      e.confirms check_0ce5bdf6fc37_9.conduct = .yes ∧ e.refutes check_0ce5bdf6fc37_9.conduct = .yes) :=
  outcomes check_0ce5bdf6fc37_9 e
example : tests check_0ce5bdf6fc37_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_b2c79f8cedf7_7 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_b2c79f8cedf7_7 (e : Evidence) :
    (review check_b2c79f8cedf7_7 e = present check_b2c79f8cedf7_7.mode ↔ eligible check_b2c79f8cedf7_7 e ∧
      e.confirms check_b2c79f8cedf7_7.conduct = .yes ∧ e.refutes check_b2c79f8cedf7_7.conduct = .no) ∧
    (review check_b2c79f8cedf7_7 e = absent check_b2c79f8cedf7_7.mode ↔ eligible check_b2c79f8cedf7_7 e ∧
      e.confirms check_b2c79f8cedf7_7.conduct = .no ∧ e.refutes check_b2c79f8cedf7_7.conduct = .yes) ∧
    (review check_b2c79f8cedf7_7 e = .conflict ↔ eligible check_b2c79f8cedf7_7 e ∧
      e.confirms check_b2c79f8cedf7_7.conduct = .yes ∧ e.refutes check_b2c79f8cedf7_7.conduct = .yes) :=
  outcomes check_b2c79f8cedf7_7 e
example : tests check_b2c79f8cedf7_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第三十八条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人大代表列席会议。
应为事项正反记录核对
-/
def check_b2c79f8cedf7_38 : Rule :=
  ⟨"常务委员会会议审议地方性法规案时，", .duty, "邀请有关的市人大代表列席会议"⟩
theorem rule_b2c79f8cedf7_38 (e : Evidence) :
    (review check_b2c79f8cedf7_38 e = present check_b2c79f8cedf7_38.mode ↔ eligible check_b2c79f8cedf7_38 e ∧
      e.confirms check_b2c79f8cedf7_38.conduct = .yes ∧ e.refutes check_b2c79f8cedf7_38.conduct = .no) ∧
    (review check_b2c79f8cedf7_38 e = absent check_b2c79f8cedf7_38.mode ↔ eligible check_b2c79f8cedf7_38 e ∧
      e.confirms check_b2c79f8cedf7_38.conduct = .no ∧ e.refutes check_b2c79f8cedf7_38.conduct = .yes) ∧
    (review check_b2c79f8cedf7_38 e = .conflict ↔ eligible check_b2c79f8cedf7_38 e ∧
      e.confirms check_b2c79f8cedf7_38.conduct = .yes ∧ e.refutes check_b2c79f8cedf7_38.conduct = .yes) :=
  outcomes check_b2c79f8cedf7_38 e
example : tests check_b2c79f8cedf7_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第三十条（节选）　在不利气象条件下，施工单位应当根据当地防控要求减少或者停止产生扬尘的施工作业，或者采取增加喷淋作业等扬尘防治措施。
应为事项正反记录核对
-/
def check_7915c59f7f4d_30 : Rule :=
  ⟨"在不利气象条件下，施工单位", .duty, "根据当地防控要求减少或者停止产生扬尘的施工作业，或者采取增加喷淋作业等扬尘防治措施"⟩
theorem rule_7915c59f7f4d_30 (e : Evidence) :
    (review check_7915c59f7f4d_30 e = present check_7915c59f7f4d_30.mode ↔ eligible check_7915c59f7f4d_30 e ∧
      e.confirms check_7915c59f7f4d_30.conduct = .yes ∧ e.refutes check_7915c59f7f4d_30.conduct = .no) ∧
    (review check_7915c59f7f4d_30 e = absent check_7915c59f7f4d_30.mode ↔ eligible check_7915c59f7f4d_30 e ∧
      e.confirms check_7915c59f7f4d_30.conduct = .no ∧ e.refutes check_7915c59f7f4d_30.conduct = .yes) ∧
    (review check_7915c59f7f4d_30 e = .conflict ↔ eligible check_7915c59f7f4d_30 e ∧
      e.confirms check_7915c59f7f4d_30.conduct = .yes ∧ e.refutes check_7915c59f7f4d_30.conduct = .yes) :=
  outcomes check_7915c59f7f4d_30 e
example : tests check_7915c59f7f4d_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
