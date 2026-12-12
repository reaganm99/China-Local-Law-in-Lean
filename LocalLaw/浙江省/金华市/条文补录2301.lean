import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第十一条（节选）　地理标志产品金华火腿应当以金华两头乌及其二元猪、三元猪的后腿为原料，并符合国家标准规定的传统工艺及质量要求。
并列行为核对
-/
def check_97f0a9cbc776_11 : Rule := ⟨"地理标志产品金华火腿", "以金华两头乌及其二元猪、三元猪的后腿为原料", .none, "符合国家标准规定的传统工艺及质量要求"⟩
theorem rule_97f0a9cbc776_11 (e : Evidence) :
    review check_97f0a9cbc776_11 e = .met ↔ fulfilled check_97f0a9cbc776_11 e :=
  met_iff check_97f0a9cbc776_11 e
example : tests check_97f0a9cbc776_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第九条（节选）　市农村生活垃圾分类工作主管部门应当按照分类投放的要求，以便于识别的方式，会同有关部门制定并公布农村生活垃圾分类指南。
并列行为核对
-/
def check_d597e9f794cd_9 : Rule := ⟨"市农村生活垃圾分类工作主管部门", "按照分类投放的要求，以便于识别的方式，会同有关部门制定", .none, "公布农村生活垃圾分类指南"⟩
theorem rule_d597e9f794cd_9 (e : Evidence) :
    review check_d597e9f794cd_9 e = .met ↔ fulfilled check_d597e9f794cd_9 e :=
  met_iff check_d597e9f794cd_9 e
example : tests check_d597e9f794cd_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
