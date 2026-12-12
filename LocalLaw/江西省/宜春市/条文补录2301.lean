import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第十八条（节选）　明月山管委会水行政、国土资源、环境保护主管部门应当科学制定采补平衡方案，并组织统一实施，
并列行为核对
-/
def check_5d64c4002b64_18 : Rule := ⟨"明月山管委会水行政、国土资源、环境保护主管部门", "科学制定采补平衡方案", .none, "组织统一实施"⟩
theorem rule_5d64c4002b64_18 (e : Evidence) :
    review check_5d64c4002b64_18 e = .met ↔ fulfilled check_5d64c4002b64_18 e :=
  met_iff check_5d64c4002b64_18 e
example : tests check_5d64c4002b64_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第十八条（节选）　宜春明月山管委会应当科学核定并公布景区的游览路线、环境容量和游客承载量，
并列行为核对
-/
def check_18a097ee3813_18 : Rule := ⟨"宜春明月山管委会", "科学核定", .none, "公布景区的游览路线、环境容量和游客承载量"⟩
theorem rule_18a097ee3813_18 (e : Evidence) :
    review check_18a097ee3813_18 e = .met ↔ fulfilled check_18a097ee3813_18 e :=
  met_iff check_18a097ee3813_18 e
example : tests check_18a097ee3813_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第二十四条（节选）　在宜春明月山景区内经依法批准从事游览服务的交通营运工具应当使用清洁能源，并保持车体清洁。
并列行为核对
-/
def check_18a097ee3813_24 : Rule := ⟨"在宜春明月山景区内经依法批准从事游览服务的交通营运工具", "使用清洁能源", .none, "保持车体清洁"⟩
theorem rule_18a097ee3813_24 (e : Evidence) :
    review check_18a097ee3813_24 e = .met ↔ fulfilled check_18a097ee3813_24 e :=
  met_iff check_18a097ee3813_24 e
example : tests check_18a097ee3813_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
