import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第十二条（节选）　因公共利益需要、国土空间规划修改等原因确需变更的，原组织编制机关应当听取相关单位、专家和公众意见，按照原审批程序报请批准和备案，并向社会公布。
并列公开核对
-/
def check_582952536ed1_12 : Rule := ⟨"因公共利益需要、国土空间规划修改等原因确需变更的，原组织编制机关", "听取相关单位、专家和公众意见，按照原审批程序报请批准和备案", .audience "向社会", "公布"⟩
theorem rule_582952536ed1_12 (e : Evidence) :
    review check_582952536ed1_12 e = .met ↔ fulfilled check_582952536ed1_12 e :=
  met_iff check_582952536ed1_12 e
example : tests check_582952536ed1_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第三十七条（节选）　运输流体、散装物料的车辆，应当采取密闭、覆盖、清洗等有效措施，防止物料遗撒造成污染，并按照规定路线行驶。
并列行为核对
-/
def check_b10c271d7b12_37 : Rule := ⟨"运输流体、散装物料的车辆，", "采取密闭、覆盖、清洗等有效措施，防止物料遗撒造成污染", .none, "按照规定路线行驶"⟩
theorem rule_b10c271d7b12_37 (e : Evidence) :
    review check_b10c271d7b12_37 e = .met ↔ fulfilled check_b10c271d7b12_37 e :=
  met_iff check_b10c271d7b12_37 e
example : tests check_b10c271d7b12_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第十六条（节选）　发掘出土的文物应当由考古发掘单位登记建档、妥善保管，并按照规定及时移交。
并列行为核对
-/
def check_76d96d07e4de_16 : Rule := ⟨"发掘出土的文物", "由考古发掘单位登记建档、妥善保管", .none, "按照规定及时移交"⟩
theorem rule_76d96d07e4de_16 (e : Evidence) :
    review check_76d96d07e4de_16 e = .met ↔ fulfilled check_76d96d07e4de_16 e :=
  met_iff check_76d96d07e4de_16 e
example : tests check_76d96d07e4de_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
