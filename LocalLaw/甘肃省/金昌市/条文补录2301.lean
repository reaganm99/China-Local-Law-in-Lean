import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第十二条（节选）　居（村）民委员会、小区业主委员会、物业服务人和犬业协会等组织，应当协助有关部门做好养犬管理工作，并在各自的公约、章程中对养犬规范作出约定，
并列行为核对
-/
def check_2f4a81e183ee_12 : Rule := ⟨"居（村）民委员会、小区业主委员会、物业服务人和犬业协会等组织，", "协助有关部门做好养犬管理工作", .none, "在各自的公约、章程中对养犬规范作出约定"⟩
theorem rule_2f4a81e183ee_12 (e : Evidence) :
    review check_2f4a81e183ee_12 e = .met ↔ fulfilled check_2f4a81e183ee_12 e :=
  met_iff check_2f4a81e183ee_12 e
example : tests check_2f4a81e183ee_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第三十四条（节选）　市政公用设施养护、维修主体应当建立完善的养护、维修和日常巡查制度，定期对设施的安全及完好状况进行评估，确定养护维修计划，并将养护、维修情况报市政公用设施行政主管部门备案。
并列行为核对
-/
def check_cf855e6c3864_34 : Rule := ⟨"市政公用设施养护、维修主体", "建立完善的养护、维修和日常巡查制度，定期对设施的安全及完好状况进行评估，确定养护维修计划", .none, "将养护、维修情况报市政公用设施行政主管部门备案"⟩
theorem rule_cf855e6c3864_34 (e : Evidence) :
    review check_cf855e6c3864_34 e = .met ↔ fulfilled check_cf855e6c3864_34 e :=
  met_iff check_cf855e6c3864_34 e
example : tests check_cf855e6c3864_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
