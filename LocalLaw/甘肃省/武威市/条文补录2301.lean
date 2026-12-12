import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第二十三条（节选）　向市人民代表大会提出法规案，应当同时提出法规草案文本及其说明，并提供必要的资料。
并列行为核对
-/
def check_2655412843ea_23 : Rule := ⟨"向市人民代表大会提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的资料"⟩
theorem rule_2655412843ea_23 (e : Evidence) :
    review check_2655412843ea_23 e = .met ↔ fulfilled check_2655412843ea_23 e :=
  met_iff check_2655412843ea_23 e
example : tests check_2655412843ea_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第十三条（节选）　学校、幼儿园及其他单位使用广播、音响器材的，应当合理安排时间，并采取降低音量等措施，
并列行为核对
-/
def check_f9203c805ef7_13 : Rule := ⟨"学校、幼儿园及其他单位使用广播、音响器材的，", "合理安排时间", .none, "采取降低音量等措施"⟩
theorem rule_f9203c805ef7_13 (e : Evidence) :
    review check_f9203c805ef7_13 e = .met ↔ fulfilled check_f9203c805ef7_13 e :=
  met_iff check_f9203c805ef7_13 e
example : tests check_f9203c805ef7_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第三十六条（节选）　从事房屋建筑、市政基础设施建设、河道整治以及建筑物拆除等施工单位应当向负责监督管理扬尘污染防治的主管部门备案，并提交具体的工地扬尘污染防治实施方案，
并列行为核对
-/
def check_ded606e038a1_36 : Rule := ⟨"从事房屋建筑、市政基础设施建设、河道整治以及建筑物拆除等施工单位", "向负责监督管理扬尘污染防治的主管部门备案", .none, "提交具体的工地扬尘污染防治实施方案"⟩
theorem rule_ded606e038a1_36 (e : Evidence) :
    review check_ded606e038a1_36 e = .met ↔ fulfilled check_ded606e038a1_36 e :=
  met_iff check_ded606e038a1_36 e
example : tests check_ded606e038a1_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第十条（节选）　驾驶电动摩托车和低速电动车，年龄应当在十八周岁以上，并按照相关规定依法取得含相应准驾车型的机动车驾驶证。
并列行为核对
-/
def check_c4522fdc9e03_10 : Rule := ⟨"驾驶电动摩托车和低速电动车，年龄", "在十八周岁以上", .none, "按照相关规定依法取得含相应准驾车型的机动车驾驶证"⟩
theorem rule_c4522fdc9e03_10 (e : Evidence) :
    review check_c4522fdc9e03_10 e = .met ↔ fulfilled check_c4522fdc9e03_10 e :=
  met_iff check_c4522fdc9e03_10 e
example : tests check_c4522fdc9e03_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
