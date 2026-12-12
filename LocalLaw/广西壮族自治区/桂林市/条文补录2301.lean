import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第三十一条（节选）　市人民政府市容环境卫生行政主管部门应当制定生活垃圾分类的具体标准和方法、大件垃圾的处置方法，向社会公布并组织实施。
并列行为核对
-/
def check_ce749d8b58c7_31 : Rule := ⟨"市人民政府市容环境卫生行政主管部门", "制定生活垃圾分类的具体标准和方法、大件垃圾的处置方法，向社会公布", .none, "组织实施"⟩
theorem rule_ce749d8b58c7_31 (e : Evidence) :
    review check_ce749d8b58c7_31 e = .met ↔ fulfilled check_ce749d8b58c7_31 e :=
  met_iff check_ce749d8b58c7_31 e
example : tests check_ce749d8b58c7_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第三十四条（节选）　运输建筑垃圾应当随车携带建筑垃圾处置核准文件，并按照核定的路线、时间将建筑垃圾运至市容环境卫生行政主管部门确认的建筑垃圾消纳场所，
并列行为核对
-/
def check_ce749d8b58c7_34 : Rule := ⟨"运输建筑垃圾", "随车携带建筑垃圾处置核准文件", .none, "按照核定的路线、时间将建筑垃圾运至市容环境卫生行政主管部门确认的建筑垃圾消纳场所"⟩
theorem rule_ce749d8b58c7_34 (e : Evidence) :
    review check_ce749d8b58c7_34 e = .met ↔ fulfilled check_ce749d8b58c7_34 e :=
  met_iff check_ce749d8b58c7_34 e
example : tests check_ce749d8b58c7_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《桂林市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a255263835e17
原文节选
第三十五条（节选）　旅游者自发组织自驾、骑行、徒步等旅游活动的，召集者、组织者应当具备必要的导向和联络、应急和救护等工具和设备，并告知旅游活动潜在风险和注意事项。
并列行为核对
-/
def check_21f5f5333ce7_35 : Rule := ⟨"旅游者自发组织自驾、骑行、徒步等旅游活动的，召集者、组织者", "具备必要的导向和联络、应急和救护等工具和设备", .none, "告知旅游活动潜在风险和注意事项"⟩
theorem rule_21f5f5333ce7_35 (e : Evidence) :
    review check_21f5f5333ce7_35 e = .met ↔ fulfilled check_21f5f5333ce7_35 e :=
  met_iff check_21f5f5333ce7_35 e
example : tests check_21f5f5333ce7_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
