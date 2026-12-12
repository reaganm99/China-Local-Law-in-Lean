import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
原文节选
第二十一条（节选）　从事石材、木料加工等活动，应当设置封闭车间，并采取洒水、喷淋等抑尘措施。
并列行为核对
-/
def check_c17c298c4dee_21 : Rule := ⟨"从事石材、木料加工等活动，", "设置封闭车间", .none, "采取洒水、喷淋等抑尘措施"⟩
theorem rule_c17c298c4dee_21 (e : Evidence) :
    review check_c17c298c4dee_21 e = .met ↔ fulfilled check_c17c298c4dee_21 e :=
  met_iff check_c17c298c4dee_21 e
example : tests check_c17c298c4dee_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第十条（节选）　市、县（市、区）人民政府环境卫生主管部门应当按照国家和本省有关规定，结合本地实际细化生活垃圾分类收集容器、设施设置规范，并向社会公布。
并列公开核对
-/
def check_470d261d03ac_10 : Rule := ⟨"市、县（市、区）人民政府环境卫生主管部门", "按照国家和本省有关规定，结合本地实际细化生活垃圾分类收集容器、设施设置规范", .audience "向社会", "公布"⟩
theorem rule_470d261d03ac_10 (e : Evidence) :
    review check_470d261d03ac_10 e = .met ↔ fulfilled check_470d261d03ac_10 e :=
  met_iff check_470d261d03ac_10 e
example : tests check_470d261d03ac_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第九条（节选）　收到投诉、举报的部门，应当依法调查处理，并向投诉人、举报人反馈处理结果。
并列行为核对
-/
def check_749cf656eb43_9 : Rule := ⟨"收到投诉、举报的部门，", "依法调查处理", .none, "向投诉人、举报人反馈处理结果"⟩
theorem rule_749cf656eb43_9 (e : Evidence) :
    review check_749cf656eb43_9 e = .met ↔ fulfilled check_749cf656eb43_9 e :=
  met_iff check_749cf656eb43_9 e
example : tests check_749cf656eb43_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
