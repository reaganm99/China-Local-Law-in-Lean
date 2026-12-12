import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第八条（节选）　供热工程的勘察、设计、施工、监理，应当由具有相应资质的单位承担，并执行国家和省有关技术标准和规范。
并列行为核对
-/
def check_428261599381_8 : Rule := ⟨"供热工程的勘察、设计、施工、监理，", "由具有相应资质的单位承担", .none, "执行国家和省有关技术标准和规范"⟩
theorem rule_428261599381_8 (e : Evidence) :
    review check_428261599381_8 e = .met ↔ fulfilled check_428261599381_8 e :=
  met_iff check_428261599381_8 e
example : tests check_428261599381_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第十一条（节选）　申请在自然保护区实验区内从事生产经营性活动的单位和个人，应当预先制作生态影响专题评价报告，并按照报告中的评价结论，
并列行为核对
-/
def check_402e035083e1_11 : Rule := ⟨"申请在自然保护区实验区内从事生产经营性活动的单位和个人，", "预先制作生态影响专题评价报告", .none, "按照报告中的评价结论"⟩
theorem rule_402e035083e1_11 (e : Evidence) :
    review check_402e035083e1_11 e = .met ↔ fulfilled check_402e035083e1_11 e :=
  met_iff check_402e035083e1_11 e
example : tests check_402e035083e1_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第二十一条（节选）　因科研、教学、展出等特殊需要，确需捕捉、采集野生动植物标本的，应当向相关部门提出申请，并向自然保护区管理机构提交成果副本。
并列行为核对
-/
def check_402e035083e1_21 : Rule := ⟨"因科研、教学、展出等特殊需要，确需捕捉、采集野生动植物标本的，", "向相关部门提出申请", .none, "向自然保护区管理机构提交成果副本"⟩
theorem rule_402e035083e1_21 (e : Evidence) :
    review check_402e035083e1_21 e = .met ↔ fulfilled check_402e035083e1_21 e :=
  met_iff check_402e035083e1_21 e
example : tests check_402e035083e1_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
